package kr.co.mrbid1.svc.announcement.web.admin;

import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.announcement.service.AnnouncementMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.http.HttpHeaders;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import anselm.spring.mvc.collection.MultipartFileParamMap;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/admin/announcement/bidding")
public class BiddingAnnouncementController extends MrbidAbstarctController {
	
    @Resource(name = "announcementService")
	private AnnouncementService announcementService;
	
	@Resource(name = "announcementMngService")
	private AnnouncementMngService announcementMngService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	/**
	 * 입찰 공고 목록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("")
	public String biddingAnnouncementList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		paramMap.setParameter("searchTimeType", "closeBidTime");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -1);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList biddingList = announcementService.getBiddingAnnouncementMngList(paramMap);
		// 총 개수 조회
		int biddingListTotalCount = announcementService.getBiddingAnnouncementMngListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(biddingListTotalCount);
		
		// 입찰 목록
		model.addAttribute("biddingList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검수 구분 목록
		model.addAttribute("noticeCheckYnList", CodeConstants.ADMIN_ANNOUNCEMENT_NOTICE_CHECK_YN_LIST);
		// 검수 타입 목록
		model.addAttribute("inspectionTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST);
		// 기간 타입 목록
		model.addAttribute("searchDateTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST2);
		// 기간 조회 조건 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST);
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
		
		if (StringUtils.equals(paramMap.getString("mediaType"), "excel")
				|| StringUtils.equals(paramMap.getString("mediaType"), "word")) {
			return processResultHelper.send(model, "/admin/announcement/excel/biddingAnnouncementListExcel");
		} else {
			return processResultHelper.send(model, "/admin/announcement/biddingAnnouncementList");
		}
	}

	/**
	 * 입찰 공고 입력 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/form")
	public String biddingAnnouncementForm(HttpServletRequest request, Model model, ParamMap paramMap) {
		
		ResultDataMap noticeBase = null;

		String formMethod = "insert";
		
		if (paramMap.containsKey("number")) {
			noticeBase = announcementService.getNoticeBaseInfo(paramMap);
			
			if (noticeBase != null) {

				/************************************************************************************************
				 * ParamMap 세팅
				 ************************************************************************************************/
				// form method 변경
				formMethod = "update";
				
				model.addAttribute("noticeBase",noticeBase);
				
				// 공고 번호 설정
				paramMap.setParameter("noticeNumber", noticeBase.getString("noticeNumber"));
				
				// contractMethod 설정
				paramMap.setParameter("contractMethod", noticeBase.getInteger("contractMethod"));
				
				// keyBaseTable 설정
				paramMap.setParameter("keyBaseTable", noticeBase.getInteger("number"));
				
				/************************************************************************************************
				 * 데이터 처리
				 ************************************************************************************************/
				// 공고 계약 타입 조회
				model.addAttribute("contractMethod", announcementService.getContractMethod(paramMap));
				// 공고 지역 제한 목록 조회
				model.addAttribute("noticeLimitLocalList", announcementService.getNoticeLimitLocalList(paramMap));
				// 공고 업종 제한 목록 조회
				model.addAttribute("noticeLimitLicenseList", announcementService.getNoticeLimitLicenseList(paramMap));
				// 공고 파일 목록 조회
				model.addAttribute("noticeFileList", announcementService.getNoticeFileList(paramMap));
				// 예가 정보 조회
				model.addAttribute("prePrice", announcementService.getPrePrice(paramMap));
				// 공고 원문 조회
				model.addAttribute("manual", announcementService.getNoticeDetailManual(paramMap));
				// 공고 원문 - 추가 조회
				model.addAttribute("original", announcementService.getNoticeOriginal(paramMap));
				
				// 연관 공고 조회
				ParamMap relNoticeParamMap = new ParamMap();
				relNoticeParamMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
				
				ResultDataList relationAnnouncementMngList = announcementService.getRelationAnnouncementMngList(relNoticeParamMap);
				
				model.addAttribute("relationAnnouncementMngList", relationAnnouncementMngList);
			}
		}

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 입찰분류 참여방법
		model.addAttribute("bidTypeList", CodeConstants.ANNOUNCEMENT_BID_TYPE_LIST);
		// 입찰분류
		model.addAttribute("statusTypeList", CodeConstants.ANNOUNCEMENT_STATUS_TYPE_LIST);
		// 계약종류
		model.addAttribute("contractMethodList", CodeConstants.ANNOUNCEMENT_CONTRACT_METHOD_LIST);
		// 원문 검수 확인
		model.addAttribute("sourceCheckList", CodeConstants.ANNOUNCEMENT_SOURCE_CHECK_LIST);
		// 발주처 목록
		model.addAttribute("organList", selectBoxHelper.getOrganizationList());
		
		model.addAttribute("formMethod", formMethod);
		
		model.addAttribute("paramMap",paramMap);

		// 접근성1 목록
		List<CommonCode> area1List = selectBoxHelper.getLocalSidoList();
		model.addAttribute("area1List", area1List);
		
		// 접근성 값이 있는 경우
		if (noticeBase != null && StringUtils.isNotEmpty(noticeBase.getString("areaCode"))) {

			String sido = StringUtils.substring(noticeBase.getString("areaCode"), 0, 2);
			String sigungu = StringUtils.substring(noticeBase.getString("areaCode"), 2);
			
			logger.debug("sido : " + sido);
			logger.debug("sigungu : " + sigungu);
			
			// 전국이 아닌 경우
			if (!StringUtils.equals(sido, "00")) {

				// 지역2 목록
				List<CommonCode> area2List = selectBoxHelper.getLocalSigunguList(sido);
				area2List.add(0, new CommonCode("", "전체"));
				model.addAttribute("area2List", area2List);
			}
			
			// 접근성1 값 세팅
			model.addAttribute("areaCode1", sido + "00");
			
			// 접근성2 값 세팅
			model.addAttribute("areaCode2", sido + sigungu);
		}
		
		return processResultHelper.send(model, "/admin/announcement/biddingAnnouncementForm");
	}

	/**
	 * 입찰 공고 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/insert")
	public String biddingAnnouncementInsert(HttpServletRequest request, Model model, MultipartFileParamMap paramMap) {
		
		ProcessResultData processResultData = new ProcessResultData();
		
		//목록검색조건 유지시킴.
		String dataParam = "snoticeCheckYn="+paramMap.getString("snoticeCheckYn");
		dataParam = dataParam.concat("&inspectionType="+paramMap.getString("inspectionType"));
		dataParam = dataParam.concat("&snoticeOrgan="+paramMap.getString("snoticeOrgan"));
		dataParam = dataParam.concat("&license="+paramMap.getString("license"));
		dataParam = dataParam.concat("&local1="+paramMap.getString("local1"));
		dataParam = dataParam.concat("&local2="+paramMap.getString("local2"));
		dataParam = dataParam.concat("&searchTime="+paramMap.getString("searchTime"));
		dataParam = dataParam.concat("&startTimeInfo="+paramMap.getString("startTimeInfo"));
		dataParam = dataParam.concat("&endTimeInfo="+paramMap.getString("endTimeInfo"));
		dataParam = dataParam.concat("&searchType="+paramMap.getString("searchType"));
		dataParam = dataParam.concat("&searchKeyword="+paramMap.getString("searchKeyword"));
		dataParam = dataParam.concat("&searchDateType="+paramMap.getString("searchDateType"));
		
		try {
			announcementMngService.insertBiddingInfo(paramMap);
			dataParam = dataParam.concat("&number="+paramMap.getInteger("number"));
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/announcement/bidding/form.do?"+dataParam);
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 입찰 공고 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/update")
	public String biddingAnnouncementUpdate(HttpServletRequest request, Model model, MultipartFileParamMap paramMap) {
		ProcessResultData processResultData = new ProcessResultData();
		
		String noticeStatus = paramMap.getString("noticeStatus");
		
		//목록검색조건 유지시킴.
		String dataParam = "snoticeCheckYn="+paramMap.getString("snoticeCheckYn");
		dataParam = dataParam.concat("&inspectionType="+paramMap.getString("inspectionType"));
		dataParam = dataParam.concat("&snoticeOrgan="+paramMap.getString("snoticeOrgan"));
		dataParam = dataParam.concat("&license="+paramMap.getString("license"));
		dataParam = dataParam.concat("&local1="+paramMap.getString("local1"));
		dataParam = dataParam.concat("&local2="+paramMap.getString("local2"));
		dataParam = dataParam.concat("&searchTime="+paramMap.getString("searchTime"));
		dataParam = dataParam.concat("&startTimeInfo="+paramMap.getString("startTimeInfo"));
		dataParam = dataParam.concat("&endTimeInfo="+paramMap.getString("endTimeInfo"));
		dataParam = dataParam.concat("&searchType="+paramMap.getString("searchType"));
		dataParam = dataParam.concat("&searchKeyword="+paramMap.getString("searchKeyword"));
		dataParam = dataParam.concat("&number="+paramMap.getInteger("number"));
		dataParam = dataParam.concat("&searchDateType="+paramMap.getString("searchDateType"));
		
		try {
			announcementMngService.updateBiddingInfo(paramMap);
	
			if("(재입찰)".equals(noticeStatus)){
				announcementMngService.updateSuccessBidStatusForMybox(paramMap);
			}
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/announcement/bidding/form.do?"+dataParam);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 입찰 공고 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/delete")
	public String biddingAnnouncementDelete(HttpServletRequest request, Model model, ParamMap paramMap) {

		ProcessResultData processResultData = new ProcessResultData();

		try {
			announcementMngService.deleteBiddingInfo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/announcement/bidding.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 공고 중복 확인
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/valid/noticenumber")
	public String noticeNumberDuplicationCheck(HttpServletRequest request, Model model, ParamMap paramMap) {
		
		Boolean isDuplication = announcementMngService.isDuplicationNoticeNumber(paramMap);
		
		model.addAttribute("isDuplication", isDuplication);
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
	
	/**
	 * 제한 라이센스 찾기 팝업
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/search/license")
	public String licenseSearchLayerPopup(HttpServletRequest request, Model model) {
		return processResultHelper.send(model, "/admin/announcement/ajax/licenseSearchLayerPopup");
	}
	
	/**
	 * 제한 지역 찾기 팝업
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/search/local")
	public String localSearchLayerPopup(HttpServletRequest request, Model model) {
		return processResultHelper.send(model, "admin/announcement/ajax/localSearchLayerPopup");
	}
	
	/**
	 * 기초금액확인 팝업
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/baseprice")
	public String basePriceCheckPopup(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/

		// 기초 금액 체크 구분 초기값 설정
		if (StringUtils.isEmpty(paramMap.getString("basePriceCheckType"))) {
			paramMap.put("basePriceCheckType", "basePrice");
		}
		
		// 시간 설청
		Calendar calendar = Calendar.getInstance();
		paramMap.setParameter("startTime", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		//calendar.add(Calendar.DATE, -7);
		paramMap.setParameter("endTime", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList basePriceCheckList = announcementService.getBasePriceCheckList(paramMap);
		
		model.addAttribute("basePriceCheckList", basePriceCheckList);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 기초 금액 체크 구분
		model.addAttribute("basePriceCheckTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_BASE_PRICE_CHECK_TYPE_LIST);

		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/announcement/popup/basePriceCheckPopup");
	}

	@Resource(name = "myBoxJobBean")
	private MyBoxJobBean myBoxJobBean;

	@RequestMapping("/runRange.json")
	@ResponseBody
	public String runAutoPriceRange() {
		try {
			myBoxJobBean.runAutoPriceForRange();
			return "✅ 빈 기간 자동금액 계산 완료 (2025-02-13 ~ 2025-06-10)";
		} catch (Exception e) {
			e.printStackTrace();
			return "❌ 실행 중 오류 발생: " + e.getMessage();
		}
	}
}
