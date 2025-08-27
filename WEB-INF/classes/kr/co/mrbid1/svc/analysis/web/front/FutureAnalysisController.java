package kr.co.mrbid1.svc.analysis.web.front;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.analysis.service.FutureAnalysisService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.CompanyService;
import kr.co.mrbid1.svc.organization.service.OrganizationService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/analysis")
public class FutureAnalysisController extends MrbidAbstarctController {

	@Resource(name = "futureAnalysisService")
	private FutureAnalysisService futureAnalysisService;

	@Resource(name = "companyService")
	private CompanyService companyService;

	@Resource(name = "organizationService")
	private OrganizationService organizationService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;

	/**
	 * 발주처 낙찰분석
	 * 
	 * analysisType
	 * - organ
	 * - competitor
	 * - ranking
	 * - myBidding
	 * 
	 * @param analysisType
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/{analysisType}")
	public String analysisOrgan(@PathVariable String analysisType, HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/

		// 검색 타입별 날짜 설정
		if (!paramMap.containsKey("searchTimeType")) {
			paramMap.setParameter("searchTimeType", "openBidTime");
		}
		
		// 시작시간 초기화
		Calendar calendar = Calendar.getInstance();
		
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			calendar.add(Calendar.MONTH, -3);
			paramMap.setParameter("searchTimePeriodList","3M");
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 최대 페이지 사이즈 목록
		model.addAttribute("recordCountPerMaxPageList", CodeConstants.ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST);
		
		// 검색 시간 타입 목록
		model.addAttribute("searchTimeTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST);
		// 검색 시간 주기 목록
		model.addAttribute("searchTimePeriodList", CodeConstants.ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2);
		
		// 공고 최소 사정율
		model.addAttribute("maxBidPercentList", CodeConstants.ANNOUNCEMENT_MAX_BID_PERCENT_LIST);
		// 공고 최대 사정율
		model.addAttribute("mixBidPercentList", CodeConstants.ANNOUNCEMENT_MIN_BID_PERCENT_LIST);
		
		// 발주처 목록
		List<CommonCode> organList = selectBoxHelper.getOrganizationList();
		organList.add(0, new CommonCode("", "전체"));
		model.addAttribute("organList", organList);
		
		// 종목 목록
		List<CommonCode> licenseList = selectBoxHelper.getLicenseList(LicensePartType.facilities);
		licenseList.add(0, new CommonCode("", "전체"));
		model.addAttribute("licenseList", licenseList);
		
		// 지역1 목록
		List<CommonCode> local1List = selectBoxHelper.getLocalSidoList();
		local1List.add(0, new CommonCode("", "전체"));
		model.addAttribute("local1List", local1List);
		
		// 지역으로 조회한 값이 있는 경우
		if (StringUtils.isNotEmpty(paramMap.getString("local1"))) {

			String sido = StringUtils.substring(paramMap.getString("local1"), 0, 2);
			
			// 전국이 아닌 경우
			if (!StringUtils.equals(sido, "00")) {

				// 지역2 목록
				List<CommonCode> local2List = selectBoxHelper.getLocalSigunguList(sido);
				local2List.add(0, new CommonCode("", "전체"));
				model.addAttribute("local2List", local2List);
			}
		}
		
		model.addAttribute("analysisType", analysisType);
		
		if(paramMap.get("licenseCode")!=null){
			paramMap.setParameter("license",paramMap.getString("licenseCode").split("\\|")[0]);
			paramMap.setParameter("licenseCode",null);
		}
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/front/analysis/analysis");
	}

	/**
	 * 기본 결과 보기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/result/basic")
	public String analysisResultBasic(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		paramMap.put("recordCountPerPage", paramMap.getInteger("recordCountPerPage"));
		
		// 검색 타입별 날짜 설정
		if (!paramMap.containsKey("searchTimeType")) {
			paramMap.setParameter("searchTimeType", "openBidTime");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -3);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		String analysisNumber = paramMap.getParameter("analysisNumber");
		paramMap.setParameter("analysisNumber","");
		
		ResultDataList resultList = futureAnalysisService.getBasicAnalysisList(paramMap);
		model.addAttribute("basicAnalysisList", resultList);
		
		model.addAttribute("totalCount", futureAnalysisService.getBasicAnalysisListTotalCount(paramMap));
		
		// 파라미터맵 설정
		paramMap.setParameter("analysisNumber",analysisNumber);
		model.addAttribute("paramMap", paramMap);
		
		if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			return processResultHelper.send(model, "/front/analysis/excel/analysisResultBasicExcel");
		} else {
			return processResultHelper.send(model, "/front/analysis/ajax/analysisResultBasicAjax");
		}
		
	}

	/**
	 * 예가 결과 보기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/result/preprice")
	public String analysisResultPrePrice(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		paramMap.put("recordCountPerPage", paramMap.getInteger("recordCountPerPage"));

		// 검색 타입별 날짜 설정
		if (!paramMap.containsKey("searchTimeType")) {
			paramMap.setParameter("searchTimeType", "openBidTime");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -3);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		String[] numberList = paramMap.getParameter("analysisNumber").split(",");
		paramMap.put("numberList", numberList);
		model.addAttribute("prePriceAnalysisInfo", futureAnalysisService.getPrePriceAnalysisInfo(paramMap));
		
		model.addAttribute("totalCount", futureAnalysisService.getBasicAnalysisListTotalCount(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/front/analysis/ajax/analysisResultPrePriceAjax");
	}

	/**
	 * 그래프 결과 보기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/result/graph")
	public String analysisResultGraph(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		paramMap.put("recordCountPerPage", paramMap.getInteger("recordCountPerPage"));

		// 검색 타입별 날짜 설정
		if (!paramMap.containsKey("searchTimeType")) {
			paramMap.setParameter("searchTimeType", "openBidTime");
		}
		
		paramMap.setParameter("searchTimeType", paramMap.getParameter("searchTimeType")+"ASC");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -3);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		String[] numberList = paramMap.getParameter("analysisNumber").split(",");
		paramMap.put("numberList", numberList);
		model.addAttribute("basicAnalysisList", futureAnalysisService.getBasicAnalysisList(paramMap));
		
		model.addAttribute("totalCount", futureAnalysisService.getBasicAnalysisListTotalCount(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/front/analysis/ajax/analysisResultGraphAjax");
	}

	/**
	 * 전체 결과 보기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/result/all")
	public String analysisResultAll(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		paramMap.put("recordCountPerPage", paramMap.getInteger("recordCountPerPage"));

		// 검색 타입별 날짜 설정
		if (!paramMap.containsKey("searchTimeType")) {
			paramMap.setParameter("searchTimeType", "openBidTime");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -3);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		String[] numberList = paramMap.getParameter("analysisNumber").split(",");
		paramMap.put("numberList", numberList);
		model.addAttribute("totalAnalysisInfo", futureAnalysisService.getTotalAnalysisInfo(paramMap));
		
		model.addAttribute("totalCount", futureAnalysisService.getBasicAnalysisListTotalCount(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/front/analysis/ajax/analysisResultAllAjax");
	}
	
	/**
	 * 발주처 찾기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/search/organ")
	public String searchOrgan(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 검색어가 있는 경우에만 조회
		if (StringUtils.isNotEmpty(paramMap.getString("searchType"))
				&& StringUtils.isNotEmpty(paramMap.getString("searchKeyword"))) {
			
			// 목록 데이터 조회
			ResultDataList organizationSubList = organizationService.getNoticeOrganSubList(paramMap);
			// 총 개수 조회
			int organizationSubListTotalCount = organizationService.getNoticeOrganSubListTotalCount(paramMap);
			
			// 총 개수 설정
			paginationInfo.setTotalRecordCount(organizationSubListTotalCount);
			
			// 입찰 목록
			model.addAttribute("organizationSubList", organizationSubList);
			
			// 페이지 정보
			model.addAttribute("paginationInfo", paginationInfo);
			
		}
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/front/analysis/popup/organSearchPopup");
	}

	/**
	 * 경쟁사 찾기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/search/competitor")
	public String searchCompetitor(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 검색어가 있는 경우에만 조회
		if (StringUtils.isNotEmpty(paramMap.getString("searchType"))
				&& StringUtils.isNotEmpty(paramMap.getString("searchKeyword"))) {
			
			// 목록 데이터 조회
			ResultDataList companyList = companyService.getCompanyList(paramMap);
			// 총 개수 조회
			int companyListTotalCount = companyService.getCompanyListTotalCount(paramMap);
			
			// 총 개수 설정
			paginationInfo.setTotalRecordCount(companyListTotalCount);
			
			// 입찰 목록
			model.addAttribute("companyList", companyList);
			
			// 페이지 정보
			model.addAttribute("paginationInfo", paginationInfo);
			
		}

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/		
		// 검색 타입 목록
		List<CommonCode> searchTypeList = new ArrayList<CommonCode>();
		/*searchTypeList.add(new CommonCode("companyName", "업체명"));
		searchTypeList.add(new CommonCode("companyNumber", "사업자번호"));
		searchTypeList.add(new CommonCode("personName", "대표자명"));*/
		
		searchTypeList.add(new CommonCode("mp_c_name", "업체명"));
		searchTypeList.add(new CommonCode("mp_busy_num", "사업자번호"));
		searchTypeList.add(new CommonCode("mp_president", "대표자명"));
		
		model.addAttribute("searchTypeList", searchTypeList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/front/analysis/popup/competitorSearchPopup");
	}
}
