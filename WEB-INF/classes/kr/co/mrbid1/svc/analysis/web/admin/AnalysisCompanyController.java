package kr.co.mrbid1.svc.analysis.web.admin;

import java.text.DecimalFormat;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisCompanyService;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.MemberService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessDataDuplicateException;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 관리자 분석 업체 관리 Controller
 * 
 * @author Administrator
 *
 */
@Controller
@RequestMapping("/admin/analysis/company")
public class AnalysisCompanyController extends MrbidAbstarctController {

	@Resource(name = "announcementService")
	private AnnouncementService announcementService;
	
	@Resource(name = "analysisCompanyService")
	private AnalysisCompanyService analysisCompanyService;

	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	
	@Resource(name = "memberService")
	private MemberService memberService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;
	
	@Resource(name = "pointService")
	private PointService pointService;

	/**
	 * 관리 업체 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping({"/manage","/soon/manage.do"})
	public String analysisCompanyManageList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		String callUrl = request.getRequestURI();
		paramMap.setParameter("action",callUrl);
		
		//종료예정업체로 들어왔을 경우
		if(StringUtils.equals("/admin/analysis/company/soon/manage.do", callUrl)){
			paramMap.setParameter("mpEndYn","Y");
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		paramMap.setParameter("searchDateType", "inputTime");
		
		Calendar calendar = Calendar.getInstance();
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
//			calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
//			calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		int searchMpbidinManagerIdx = adminStaff.getInteger("idx");
//		logger.debug("========================= Session Idx :"+searchMpbidinManagerIdx);
//		logger.debug("========================= analysisManagerIdx Idx :"+paramMap.getParameter("analysisManagerIdx"));
//		logger.debug("=========================================================");
		// 분석담당자 목록 - 담당자 지정용
		List<CommonCode> analysisManagerSelectList = selectBoxHelper.getAnalysisManagerList();
		/*
		if(StringUtils.isEmpty(paramMap.getParameter("analysisManagerIdx"))){
			for(CommonCode  list : analysisManagerSelectList){
				logger.debug("Session Idx : "+searchMpbidinManagerIdx+"ListIdx : "+list.getCode());
				if(list.getCode().equals(String.valueOf(searchMpbidinManagerIdx))){
					paramMap.setParameter("analysisManagerIdx",searchMpbidinManagerIdx);
				}
			}
		}
		*/
		
//		if(StringUtils.isBlank(paramMap.getString("analysisManagerIdx"))){
//			paramMap.setParameter("analysisManagerIdx",searchMpbidinManagerIdx);
//		}
		
		if(request.getParameter("analysisManagerIdx") == null){
			paramMap.setParameter("analysisManagerIdx",searchMpbidinManagerIdx);
		}
		
		analysisManagerSelectList.add(0, new CommonCode("all", "선택"));
		model.addAttribute("analysisManagerSelectList", analysisManagerSelectList);
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
//		if(StringUtils.isEmpty(paramMap.getParameter("server_seq"))){
//			paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
//		}
		
		// 목록 데이터 조회
		ResultDataList manageCompanyList = analysisCompanyService.getAnalysisCompanyManageList(paramMap);
		// 총 개수 조회
		int totalCount = analysisCompanyService.getAnalysisCompanyManageListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		for (ResultDataMap resultMap : manageCompanyList) {
			 paramMap.setParameter("mpNum",resultMap.getString("mpNum"));
			 //투찰율-전달기준
		    ResultDataList fullList = pointService.getFulFillList3(paramMap);
		  
		    int t_cnt = fullList.size(); //총공고수
		    int t_yes = 0;
		    int t_rate = 0;
		    for (ResultDataMap fullMap : fullList) {
	    		if(fullMap.getString("tfl_fulfill_chk").equals("2")){
	    			t_yes = t_yes+1;
	    		}
	    	}
		    
		    t_rate = (int)Math.floor(((float)t_yes / (float)t_cnt)  * 100);
		    
		    resultMap.put("t_rate", t_rate);
		    
		    ResultDataList hstList = memberService.getClientHstCount(paramMap);
		    for (ResultDataMap hstMap : hstList) {
		    	resultMap.put("count_r", hstMap.get("countR"));
		    }
		}
		
		// 입찰 목록
		model.addAttribute("manageCompanyList", manageCompanyList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		model.addAttribute("clientLevelList", CodeConstants.CLIENT_MP_LEVEL_LIST);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 기초 데이터 세팅
		setAnnouncementSearchComboList(paramMap, model);
		// 상품 목록
		List<CommonCode> productList = selectBoxHelper.getProductList();
		productList.add(0, new CommonCode("", "전체"));
		model.addAttribute("productList", productList);
		// 분석 업체 상태 목록
		model.addAttribute("companyStatusList", CodeConstants.ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST);
		// 기간 타입 목록
		model.addAttribute("searchDateTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST);
		// 기간 조회 조건 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST);
		

		if (StringUtils.equals(paramMap.getString("mediaType"), "excel")
				|| StringUtils.equals(paramMap.getString("mediaType"), "word")) {
			return processResultHelper.send(model, "/admin/analysis/excel/AnalysisCompanyManageListExcel");
		} else {
			return processResultHelper.send(model, "/admin/analysis/AnalysisCompanyManageList");
		}
		
	}
	
	/**
	 * 신규 업체 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/new")
	public String analysisCompanyNewList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		paramMap.setParameter("searchDateType", "inputTime");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
//			calendar.add(Calendar.DATE, -7);
			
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
		// 목록 데이터 조회
		ResultDataList newCompanyList = analysisCompanyService.getAnalysisCompanyNewList(paramMap);
		// 총 개수 조회
		int totalCount = analysisCompanyService.getAnalysisCompanyNewListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("newCompanyList", newCompanyList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 기초 데이터 세팅
		setAnnouncementSearchComboList(paramMap, model);
		// 상품 목록
		List<CommonCode> productList = selectBoxHelper.getProductList();
		productList.add(0, new CommonCode("", "전체"));
		model.addAttribute("productList", productList);
		// 기간 타입 목록
		model.addAttribute("searchDateTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST);
		// 기간 조회 조건 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST);
		// 분석담당자 목록 - 담당자 지정용
		List<CommonCode> analysisManagerSelectList = selectBoxHelper.getAnalysisManagerList();
		analysisManagerSelectList.add(0, new CommonCode("", "선택"));
		model.addAttribute("analysisManagerSelectList", analysisManagerSelectList);

		if (StringUtils.equals(paramMap.getString("mediaType"), "excel")
				|| StringUtils.equals(paramMap.getString("mediaType"), "word")) {
			return processResultHelper.send(model, "/admin/analysis/excel/AnalysisCompanyNewListExcel");
		} else {
			return processResultHelper.send(model, "/admin/analysis/AnalysisCompanyNewList");
		}
	}
	
	/**
	 * 분석 업체 분석 담당자 변경
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/manager/analysis/update")
	public String analysisCompanyAnalysisManagerUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateMyAnalysisCompany(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
	}
	
	/**
	 * 업체 상세 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/{companyType}/detail")
	public String analysisCompanyManageDetail(HttpServletRequest request
			, Model model
			, @PathVariable String companyType) {
		
		ParamMap paramMap = new ParamMap(request);

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		
		// 회원 기본 정보 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		/*if (StringUtils.isEmpty(paramMap.getParameter("serverSeq"))) {
			paramMap.setParameter("serverSeq",adminStaff.getString("serverSeq"));
		}*/
		ResultDataMap member = memberService.getMember(paramMap);
		model.addAttribute("member", member);

		// Key 정보 세팅
		paramMap.put("mpNum", member.getInteger("mpNum"));
		paramMap.put("mpId", member.getString("mpId"));
		paramMap.put("memberIdx", member.getString("mpId"));
		
		// 분석 업체 서비스 정보 조회
		model.addAttribute("analysisService", analysisCompanyService.getAnalysisService(paramMap));
		
		// 분석 업체 결제 정보 조회
		model.addAttribute("analysisPayInfo", analysisCompanyService.getAnalysisNewPayInfo(paramMap));
		
		// 분석 업체 자산 정보 조회(경영상태)
		model.addAttribute("companyAsset", analysisCompanyService.getAnalysisCompanyAsset(paramMap));

		// 분석 업체 년도별실적(직전5년간실적)
		model.addAttribute("companyResult", analysisCompanyService.getAnalysisCompanyResult(paramMap, -5));

		// 분석 업체 계약 목록 조회
		model.addAttribute("contractList", analysisCompanyService.getAnalysisCompanyContractList(paramMap));

		// 분석 업체 종목 목록 조회
		model.addAttribute("licenseInfoList", analysisCompanyService.getAnalysisCompanyLicenseInfoList(paramMap));
		
		// 분석 업체 면허 목록 조회
		model.addAttribute("licenseList", analysisCompanyService.getAnalysisCompanyLicenseList(paramMap));

		// 분석 업체 미낙찰 목록 조회
		model.addAttribute("bidNotList", analysisCompanyService.getAnalysisCompanyBidNotList(paramMap));
		paramMap.setParameter("bidNotTotalPrice",analysisCompanyService.getAnalysisCompanyBidNotListTotalPrice(paramMap));
		
		// 분석 업체 낙찰 목록 조회
		//model.addAttribute("bidList", analysisCompanyService.getAnalysisCompanyBidList(paramMap));
		ParamMap successBidparamMap = new ParamMap();
		successBidparamMap.setParameter("mpNum", member.getInteger("mpNum"));
		successBidparamMap.setParameter("noPage","Y");
		model.addAttribute("bidList", analysisMngService.getAnalysisSuccessBidStatusList(successBidparamMap));
		
		paramMap.setParameter("bidTotalPrice",analysisMngService.getAnalysisSuccessBidStatusListTotalPrice(successBidparamMap));
		
		// 분석 업체 분석부 메모 조회
		model.addAttribute("analysisMemoList", memberService.getAnalysisMemoList(paramMap));
		
		// 분석 업체 영업부 메모 조회
		model.addAttribute("businessMemoList", memberService.getBusinessMemoList(paramMap));
		
		// 업체 메모(관리부) 조회
		model.addAttribute("exeMemoList", memberService.getExeMemoList(paramMap));

		// 전화번호 목록 조회
		model.addAttribute("phoneList", memberService.getPhoneList(paramMap));
		
		// 업체 타입 설정
		model.addAttribute("companyType", companyType);
		
		model.addAttribute("paramMap",paramMap);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 분석 업체 면허 타입 목록
		model.addAttribute("licenseTypeList", CodeConstants.ADMIN_ANALYSIS_COMPANY_LICENSE_TYPE_LIST);
		
		// 종목 목록
		model.addAttribute("licenseCodeList", selectBoxHelper.getLicenseDetailList(LicensePartType.facilities));
		
		// 상품 목록
		model.addAttribute("productList", selectBoxHelper.getProductList());
		
		// 분석 업체 상태 목록
		model.addAttribute("companyStatusList", CodeConstants.ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST);
		
		// 분석 업체 상품 상태 목록
		model.addAttribute("productStatusList", CodeConstants.ADMIN_ANALYSIS_COMPANY_PRODUCT_STATUS_LIST);
		
		// 분석 업체 상품 상태 목록
		model.addAttribute("productPerList", CodeConstants.ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST);
		
		// 업태 목록
		model.addAttribute("partCodeList", CodeConstants.PART);
		
		// 분석 업체 면허 목록
		model.addAttribute("licenseServiceList", CodeConstants.ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST);
		
		// 분석 업체 절삭 설정 목록
		model.addAttribute("cutConfigList", CodeConstants.ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST);
		
		// 분석 업체 마이박스 사용자설정 목록
		model.addAttribute("myBoxConfigList", CodeConstants.ADMIN_ANALYSIS_COMPANY_MYBOX_CONFIG_LIST);
		
		// 분석 업체 면허 기준년도 목록
		model.addAttribute("licenseStandardYearList", CodeConstants.ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST);
		
		return "/admin/analysis/AnalysisCompanyDetail";
	}
	
	/**
	 * 업체 상세 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/tooltip")
	public String analysisCompanyTooltip(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = new ParamMap(request);

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 회원 기본 정보 조회
		ResultDataMap member = memberService.getMember(paramMap);
		model.addAttribute("member", member);

		// Key 정보 세팅
		paramMap.put("mpNum", member.getInteger("mpNum"));
		paramMap.put("mpId", member.getString("mpId"));
		paramMap.put("memberIdx", member.getString("mpId"));
		paramMap.put("serverSeq", member.getString("serverSeq"));
		
		// 업체 정보 조회
		model.addAttribute("member", memberService.getMember(paramMap));
		
		// 분석 업체 서비스 정보 조회
		ResultDataMap analysisService = analysisCompanyService.getAnalysisService(paramMap);
		model.addAttribute("analysisService", analysisService);

		// 분석 업체 종목 목록 조회
		model.addAttribute("licenseInfoList", analysisCompanyService.getAnalysisCompanyLicenseInfoList(paramMap));
		
		// 분석 공고 지역 제한에 포함되는지 여부
		if(analysisService!=null){
		paramMap.put("local1", analysisService.getString("sido"));
		paramMap.put("local2", analysisService.getString("gugun"));
		}
		model.addAttribute("localLimitYn", analysisMngService.getAnalysisHasLocalLimitYn(paramMap));
		
		return "/admin/analysis/ajax/AnalysisCompanyTooltipAjax";
	}
	
	/**
	 * 분석 업체 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/companyinfo/update")
	public String analysisCompanyInfoUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyInfo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 계약 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/contract/insert")
	public String analysisCompanyContractInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.insertAnalysisCompanyContract(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 계약 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/contract/update")
	public String analysisCompanyContractUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyContract(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 계약 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/contract/delete")
	public String analysisCompanyContractDelete(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.deleteAnalysisCompanyContract(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 경영상태 및 년도별실적 업데이트
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/companyasset/update")
	public String analysisCompanyAssetUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyAsset(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 종목 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/licenseinfo/insert")
	public String analysisCompanyLicenseInfoInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.insertAnalysisCompanyLicenseInfo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 종목 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/licenseinfo/update")
	public String analysisCompanyLicenseInfoUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyLicenseInfo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 종목 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/licenseinfo/delete")
	public String analysisCompanyLicenseInfoDelete(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.deleteAnalysisCompanyLicenseInfo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 면허 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/license/insert")
	public String analysisCompanyLicenseInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.insertAnalysisCompanyLicense(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 면허 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/license/update")
	public String analysisCompanyLicenseUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyLicense(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 면허 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/license/delete")
	public String analysisCompanyLicenseDelete(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.deleteAnalysisCompanyLicense(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 미낙찰 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidnot/insert")
	public String analysisCompanyBidNotInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.insertAnalysisCompanyBidNot(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 미낙찰 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidnot/update")
	public String analysisCompanyBidNotUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyBidNot(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 미낙찰 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidnot/delete")
	public String analysisCompanyBidNotDelete(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.deleteAnalysisCompanyBidNot(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 낙찰 정보 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bid/insert")
	public String analysisCompanyBidInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.insertAnalysisCompanyBid(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 낙찰 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bid/update")
	public String analysisCompanyBidUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.updateAnalysisCompanyBid(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 업체 낙찰 정보 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bid/delete")
	public String analysisCompanyBidDelete(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.deleteAnalysisCompanyBid(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 경쟁사 관리 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/competitors")
	public String analysisCompetitorsList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		paramMap.setParameter("searchDateType", "inputTime");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
//			calendar.add(Calendar.DATE, -7);
			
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
		// 목록 데이터 조회
		ResultDataList competitorsList = analysisCompanyService.getAnalysisCompetitorsList(paramMap);
		// 총 개수 조회
		int totalCount = analysisCompanyService.getAnalysisCompetitorsListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("competitorsList", competitorsList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 기초 데이터 세팅
		setAnnouncementSearchComboList(paramMap, model);
		// 기간 타입 목록
		model.addAttribute("searchDateTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST);
		// 기간 조회 조건 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisCompanyCompetitorsList");
	}
	
	/**
	 * 통화 이력 등록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/call/insert")
	public String insertCallHistory(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);

		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisCompanyService.insertCallHistory(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/payment/salesPayList.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
	}
}
