package kr.co.mrbid1.svc.analysis.web.admin;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.analysis.service.FutureAnalysisService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.announcement.service.ApiService;
import kr.co.mrbid1.svc.announcement.service.MyBoxJobService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.organization.service.OrganizationService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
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
import anselm.core.process.exception.ProcessDataEmptyException;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 관리자 분석 관리 Controller
 * 
 * @author Administrator
 *
 */
@Controller
@RequestMapping("/admin/analysis")
public class AnalysisMngController extends MrbidAbstarctController {

	@Resource(name = "announcementService")
	private AnnouncementService announcementService;
	
	@Resource(name = "announcementMngService")
	private AnnouncementMngService announcementMngService;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	@Resource(name = "myBoxJobService")
	private MyBoxJobService myBoxJobService;
	
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;
	
	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "futureAnalysisService")
	private FutureAnalysisService futureAnalysisService;
	
	@Resource(name = "organizationService")
	private OrganizationService organizationService;
	
	@Resource(name = "pointService")
	private PointService pointService;
	
	@Resource(name = "selectBoxHelper")
	protected SelectBoxHelper selectBoxHelper;
	
	/**
	 * 분석 공고 목록 화면
	 * 테스트페이지 추가(Tannouncement)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping({"/announcement","/Tannouncement"})
	public String analysisAnnouncementList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = new ParamMap(request);
		
		String callUrl = request.getRequestURI();
		if(StringUtils.equals("/admin/analysis/Tannouncement.do", callUrl)){
			paramMap.setParameter("vipTest","vipTest");
			
			//자동등록결과
			model.addAttribute("myboxResultList", analysisMngService.getMyboxVipResultList(paramMap));
		}
		
		if (!paramMap.containsKey("pageIndex")) {
			paramMap.put("pageIndex", 1);
		}
		if (!paramMap.containsKey("recordCountPerPage")) {
			paramMap.put("recordCountPerPage", 100);
		}
		
		//paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		// 검색 타입별 날짜 설정
		if (StringUtils.isEmpty(paramMap.getString("searchDateType"))) {
			paramMap.setParameter("searchDateType", "closeBidTime");
		}
		// 검색 타입별 order by 설정
		if (StringUtils.isEmpty(paramMap.getString("orderType"))) {
			paramMap.setParameter("orderType", "closeBidTimeAsc");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
		
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		//관리자옵션을 체크한경우는 분석담당자 별로 검색가능
		//관리자옵션을 체크하지 않은경우는 로그인한 본인 자료만 볼수 있다.
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
//		paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		paramMap.setParameter("admin_idx", adminStaff.getInteger("idx"));
		if(!StringUtils.equals(paramMap.getString("master"), "Y")){
			paramMap.setParameter("analysisManagerIdx", adminStaff.getInteger("idx"));
			
			if("0927".equals(adminStaff.getString("idNum"))){
				paramMap.setParameter("master","Y");
				paramMap.setParameter("analysisManagerIdx", "");
			}
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList announcementList = analysisMngService.getAnalysisAnnouncementList(paramMap);
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisAnnouncementListTotalCount(paramMap);
		
		//총건수 옆에 나오는 정보
		model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCount(paramMap));
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("announcementList", announcementList);
		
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
		model.addAttribute("searchDateTypeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3);
		// 기간 조회 조건 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisAnnouncementList");
	}
	
	/**
	 * 분석 공고 상세 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping({"/announcement/detail","/announcement/Tdetail"})
	public String analysisAnnouncementDetail(HttpServletRequest request, Model model) {
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		String callUrl = request.getRequestURI();
		ParamMap paramMap = getParamMap(request);
		paramMap.put("adminIdx", adminStaff.getString("idx"));
		paramMap.put("keyBaseTable", paramMap.getInteger("number"));
		
		//공고상세
		ResultDataMap noticeBase = announcementService.getNoticeBase(paramMap);
		
		Double basePrice = noticeBase.getDouble("basePrice");
		Double noticeLowLimit = noticeBase.getDouble("noticeLowLimit");
		paramMap.put("aPrice",noticeBase.getDouble("aPrice"));
		paramMap.put("costPrice",noticeBase.getDouble("costPrice"));
		
		//대표면허,지역,공고기관
		model.addAttribute("saberLicenseList", CodeConstants.SABER_LICENSE_CODE_LIST);
		model.addAttribute("saberLocalList", CodeConstants.SABER_LOCAL_CODE_LIST);
		model.addAttribute("saberOrgList", CodeConstants.SABER_ORG_CODE_LIST);
		
		//관내 주력면허
		model.addAttribute("viewLicense", announcementService.getLicenseList2(paramMap)); 
		
		// 공고 파일 목록 조회
		model.addAttribute("noticeFileList", announcementService.getNoticeFileList(paramMap));
		
		// 공고정보
		model.addAttribute("noticeBase", noticeBase);

		// 공고 목록 조회
		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		ResultDataList correctionnAnnouncementList = announcementService.getCorrectionnAnnouncementList(paramMap);
		
		model.addAttribute("correctionnAnnouncementList", correctionnAnnouncementList);
		
		//관리자옵션을 체크하지 않은경우는 로그인한 본인 자료만 볼수 있다.
		//paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		if(StringUtils.equals(paramMap.getString("master"), "Y")){
			//mybox
			if(StringUtils.equals("/admin/analysis/announcement/Tdetail.do", callUrl)){
				//vip테스트용
				model.addAttribute("myBoxList", analysisMngService.getAnalysisAnnouncementMyBoxListT(paramMap, basePrice, noticeLowLimit));
			}else{
				model.addAttribute("myBoxList", analysisMngService.getAnalysisAnnouncementMyBoxList(paramMap, basePrice, noticeLowLimit));
			}
			
		}else{
			//관리자 옵션 체크하지 않았을 경우는 본인업체리스트와 타 담당자 리스트를 분리한다. 
			paramMap.setParameter("analysisManagerIdx", adminStaff.getInteger("idx"));

			//others mybox
			paramMap.setParameter("ohterCheck","Y");
			if(StringUtils.equals("/admin/analysis/announcement/Tdetail.do", callUrl)){
				//vip테스트용
				model.addAttribute("othersMyBoxList", analysisMngService.getAnalysisAnnouncementMyBoxListT(paramMap, basePrice, noticeLowLimit));
			}else{
				model.addAttribute("othersMyBoxList", analysisMngService.getAnalysisAnnouncementMyBoxList(paramMap, basePrice, noticeLowLimit));
			}
			
			
			//only mybox 
			paramMap.setParameter("ohterCheck","N");
			if(StringUtils.equals("/admin/analysis/announcement/Tdetail.do", callUrl)){
				//vip테스트용
				model.addAttribute("myBoxList", analysisMngService.getAnalysisAnnouncementMyBoxListT(paramMap, basePrice, noticeLowLimit));
			}else{
				model.addAttribute("myBoxList", analysisMngService.getAnalysisAnnouncementMyBoxList(paramMap, basePrice, noticeLowLimit));
			}
		}
		
		//알파원 예가 이력확인
		Boolean isDuplication = analysisMngService.isDuplicationNoticePrice(paramMap);
		model.addAttribute("isDuplication",isDuplication);

		// 원문 검수 확인
		model.addAttribute("sourceCheckList", CodeConstants.ANNOUNCEMENT_SOURCE_CHECK_LIST);
		
		String returnURL = "/admin/analysis/popup/AnalysisAnnouncementDetailPopup";
		
		//vip 테스트용
		if(StringUtils.equals("/admin/analysis/announcement/Tdetail.do", callUrl)){
			returnURL = "/admin/analysis/popup/TAnalysisAnnouncementDetailPopup";
		}
		
		return returnURL;
	}
	
	/**
	 * 분석 공고 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/update")
	public String analysisAnnouncementUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			if(StringUtils.isEmpty(paramMap.getString("requestYN"))){
				paramMap.setParameter("requestYN","N");
			}
			analysisMngService.updateAnalysisAnnouncement(paramMap);
			
			analysisMngService.insertTNoticeSaber(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 자동금액 검수여부 저장
	 * 로그인한 분석관별로 입력요청
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/update2")
	public String analysisAnnouncementUpdate2(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			analysisMngService.updateAnalysisAnnouncement2(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 웹사이트에서 실행 > 자동금액 입력
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/updateAutoPrice")
	public String announcementUpdateAutoPrice(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			analysisMngService.updateAnalysisAnnouncement2(paramMap);
			
			//웹에서 실행되는 경우 필수값:searchAdminIdx,searchNoticeNumber
			paramMap.setParameter("searchNumber", paramMap.getString("number"));
			paramMap.setParameter("searchAdminIdx", adminStaff.getInteger("idx"));
			myBoxJobService.runPriceAll(paramMap, "R");

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 미투찰 관리 상세 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/importance/update")
	public String analysisAnnouncementFavorite(HttpServletRequest request, Model model) {


		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			announcementMngService.updateIsImportance(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석공고 화면에서 기초금액 변경이력 확인
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/isBasePriceUpdateList")
	public String isBasePriceUpdateList(HttpServletRequest request, Model model) {


		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			if(announcementMngService.isBasePriceUpdate(paramMap)){
				processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			}else{
				processResultData.setResultCodeType(ResultCodeType.ERROR_DATA_EMPTY);
			}
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 공고 마이박스 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/update")
	public String analysisAnnouncementMyBoxUpdate(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
			analysisMngService.analysisAnnouncementMyBoxUpdate(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA);
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * vip테스트 > 분석 공고 마이박스 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/Tupdate")
	public String analysisAnnouncementMyBoxUpdateT(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			analysisMngService.analysisAnnouncementMyBoxUpdateT(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA);
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 공고 마이박스 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/copy")
	public String analysisAnnouncementMyBoxCopy(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			analysisMngService.analysisAnnouncementMyBoxCopy(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA);
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 공고 마이박스 SMS 발송
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/sms")
	public String analysisAnnouncementMyBoxSmsSend(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			analysisMngService.analysisAnnouncementMyBoxSmsSend(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 공고 마이박스 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/delete")
	public String analysisAnnouncementMyBoxDelete(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			analysisMngService.analysisAnnouncementMyBoxDelete(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 공고 마이박스 선택 삭제
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/deleteList")
	public String analysisAnnouncementMyBoxDeleteList(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			analysisMngService.analysisAnnouncementMyBoxDeleteList(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 분석 공고 메모 일괄 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/announcement/mybox/memo/update")
	public String analysisAnnouncementMyBoxMemoUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			//관리자옵션을 체크한경우는 분석담당자 별로 검색가능
			//관리자옵션을 체크하지 않은경우는 로그인한 본인 자료만 볼수 있다.
			if(!StringUtils.equals(paramMap.getString("master"), "Y")){
				paramMap.put("analysisManagerIdx", adminStaff.getInteger("idx"));
			}
			
			//paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
			analysisMngService.updateAnalysisAnnouncementMyBoxMemo(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 낙찰 관리 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/manage")
	public String analysisSuccessBidManageList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
//			calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		
		ResultDataList successBidManageList = analysisMngService.getAnalysisSuccessBidManageList(paramMap);
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisSuccessBidManageListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("successBidManageList", successBidManageList);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisSuccessBidManageList");
	}
	
	/**
	 * 낙찰 현황 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/successbid/status", "/successbid/Tstatus"})
	public String analysisSuccessBidStatusList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
        String callUrl = request.getRequestURI();
		
		//vip 자동금액 (분석담당자:회원관리자로 고정) - 2016.08.22 추가
		if(StringUtils.equals("/admin/analysis/successbid/Tstatus.do", callUrl)){
			paramMap.setParameter("vipTest","vipTest");
			paramMap.setParameter("analysisManagerNm","테스트");
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		//회원이름변경시 조회할수 있도록(3자리기준)
		String analysisManagerNm = paramMap.getString("analysisManagerNm");
		String businessManagerNm = paramMap.getString("businessManagerNm");
		if(paramMap.getString("analysisManagerNm").length()>3){
		paramMap.setParameter("analysisManagerNm",paramMap.getString("analysisManagerNm").substring(0,3));
		}
		
		//비드 분석담당자 구분
		if(analysisManagerNm.startsWith("bid")&&analysisManagerNm.length()>3){
			paramMap.setParameter("analysisManagerNm",analysisManagerNm.replace("bid","").trim());
		}
		
		if(paramMap.getString("businessManagerNm").length()>3){
		paramMap.setParameter("businessManagerNm",paramMap.getString("businessManagerNm").substring(0,3));
		}
		
		//사원목록
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		//paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		ResultDataList successBidStatusList = analysisMngService.getAnalysisSuccessBidStatusList(paramMap);
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisSuccessBidStatusListTotalCount(paramMap);
		
		// 전체 개수 조회
		int allCount = analysisMngService.getAnalysisSuccessBidStatusListAllCount(paramMap);
				
		// 총 금액 조회
		String totalPrice = analysisMngService.getAnalysisSuccessBidStatusListTotalPrice(paramMap);
		
		paramMap.setParameter("autoPrice","Y");
		String autoPrice = analysisMngService.getAnalysisSuccessBidStatusListTotalPrice2(paramMap);
		String autoPriceCnt = analysisMngService.getAnalysisSuccessBidStatusListTotalPrice3(paramMap);
		
		paramMap.setParameter("autoPrice","N");
		String adminPrice = analysisMngService.getAnalysisSuccessBidStatusListTotalPrice2(paramMap);
		String adminPriceCnt = analysisMngService.getAnalysisSuccessBidStatusListTotalPrice3(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		paramMap.setParameter("allCount", allCount);
		paramMap.setParameter("autoPriceCnt", autoPriceCnt);
		paramMap.setParameter("adminPriceCnt", adminPriceCnt);
		
		paramMap.setParameter("totalPrice", totalPrice);
		paramMap.setParameter("autoPrice", autoPrice);
		paramMap.setParameter("adminPrice", adminPrice);
		
		// 입찰 목록
		model.addAttribute("successBidStatusList", successBidStatusList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		paramMap.setParameter("analysisManagerNm",analysisManagerNm);
		paramMap.setParameter("businessManagerNm",businessManagerNm);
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_SUCCESS_BID_STATUS_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisSuccessBidStatusList");
		
	}
	
	/**
	 * 낙찰 통계 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/nakchalList")
	public String nakchalList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		//기간 초기화
		if(StringUtils.isEmpty(paramMap.getParameter("report_cd"))){
			paramMap.setParameter("report_cd","D");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			calendar.add(Calendar.DATE, -7);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList nakChalList = analysisMngService.getNakchalDayList(paramMap);
		ResultDataList nakChalLIList = analysisMngService.getNakchalDayLIList(paramMap);
		ResultDataList nakChalLOList = analysisMngService.getNakchalDayLOList(paramMap);
		
		// 입찰 목록
		model.addAttribute("nakChalList", nakChalList);
		
		// 면허별 목록
		model.addAttribute("nakChalLIList", nakChalLIList);
		
		// 지역별 목록
		model.addAttribute("nakChalLOList", nakChalLOList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		String returnURL = "/admin/analysis/NakchalList";
		if("Y".equals(paramMap.getParameter("excelYn"))){
			returnURL = "/admin/analysis/NakchalListExcel";
		}
		
		return processResultHelper.send(model, returnURL);
	}
	
	/**
	 * 세이버 매트릭스
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/nakchalList2")
	public String nakchalList2(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 기간검색 초기화
		int interval = 12;
		if (StringUtils.isEmpty(paramMap.getParameter("searchMonth"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("searchMonth", DateFormatUtils.format(calendar, "yyyy-MM"));
			paramMap.setParameter("interval",interval);
		}else{
			interval = paramMap.getInteger("interval");
		}		
		
		Calendar calendar = Calendar.getInstance();
		String searchMonth = paramMap.getString("searchMonth");
		calendar.set(Integer.parseInt(searchMonth.split("-")[0]),Integer.parseInt(searchMonth.split("-")[1]),0);
		paramMap.setParameter("searchYear", DateFormatUtils.format(calendar, "yyyy"));
		calendar.add(Calendar.MONTH, -interval);
		paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM"));
		
		ArrayList<String> monList = new ArrayList<String>();
		monList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
		for(int i=0; i<interval; i++){
			calendar.add(Calendar.MONTH, 1);
			monList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
		}
		
		//분석관 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("managerName"))) {
			if(adminStaff.getString("idx").equals("199")){
				paramMap.setParameter("managerName","김지현");
			}else{
				String name = adminStaff.getString("name");
				if(name.length()>3){
					name = adminStaff.getString("name").substring(1, 4);
				}
				
				paramMap.setParameter("managerName",name);
			}
		}

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList nakChalList = analysisMngService.getNakchalDayList2(paramMap);
		if (nakChalList != null) {
			for (ResultDataMap tempMap : nakChalList) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",tempMap.getString("bidManagerNm"));
				inputMap.setParameter("startTimeInfo",paramMap.getString("startTimeInfo"));
				inputMap.setParameter("searchMonth",paramMap.getString("searchMonth"));
				ResultDataList getNakchalDayListAll = analysisMngService.getNakchalDayListAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakchalDayListAll",getNakchalDayListAll);
			}
		}
		
		ResultDataList nakChalLIListY = analysisMngService.getNakchalDayLIListY(paramMap);
		ResultDataList nakChalLIListS = analysisMngService.getNakchalDayLIListS(paramMap); //연간-면허
		if (nakChalLIListS != null) {
			for (ResultDataMap tempMap : nakChalLIListS) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("searchYear",paramMap.getString("searchYear"));
				inputMap.setParameter("license",tempMap.getString("license"));
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		
		ResultDataList nakChalLIList = analysisMngService.getNakchalDayLIList2(paramMap); //월별-면허
		if (nakChalLIList != null) {
			for (ResultDataMap tempMap : nakChalLIList) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("nakchalDate",tempMap.getString("nakchalDate"));
				inputMap.setParameter("license",tempMap.getString("license"));
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		
		ResultDataList nakChalLOListY = analysisMngService.getNakchalDayLOList2Y(paramMap);
		ResultDataList nakChalLOListS = analysisMngService.getNakchalDayLOList2S(paramMap); //연간-지역
		if (nakChalLOListS != null) {
			for (ResultDataMap tempMap : nakChalLOListS) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("searchYear",paramMap.getString("searchYear"));
				inputMap.setParameter("local",tempMap.getString("local"));
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		ResultDataList nakChalLOList = analysisMngService.getNakchalDayLOList2(paramMap); //월별-지역
		if (nakChalLOList != null) {
			for (ResultDataMap tempMap : nakChalLOList) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("nakchalDate",tempMap.getString("nakchalDate"));
				inputMap.setParameter("local",tempMap.getString("local"));
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		
		ResultDataList nakChalOrganNameY = analysisMngService.getNakchalOrganNameY(paramMap);
		ResultDataList nakChalOrganNameS = analysisMngService.getNakchalOrganNameS(paramMap); //연간-공고기관
		if (nakChalOrganNameS != null) {
			for (ResultDataMap tempMap : nakChalOrganNameS) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("searchYear",paramMap.getString("searchYear"));
				inputMap.setParameter("organName",tempMap.getString("organName"));
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		
		ResultDataList nakChalOrganNameList = analysisMngService.getNakchalOrganNameList(paramMap); //월별-공고기관
		if (nakChalOrganNameList != null) {
			for (ResultDataMap tempMap : nakChalOrganNameList) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("nakchalDate",tempMap.getString("nakchalDate"));
				inputMap.setParameter("organName",tempMap.getString("organName"));
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		
		ResultDataList nakChalCaseListS = analysisMngService.getNakChalCaseListS(paramMap); //연간-분석방법
		ResultDataList nakChalCaseList = analysisMngService.getNakChalCaseList(paramMap);
		
		ResultDataList nakChalCaseListTestS = analysisMngService.getNakChalCaseListTestS(paramMap); //연간-분석방법(테스트)
		ResultDataList nakChalCaseListTest = analysisMngService.getNakChalCaseListTest(paramMap);
			
	
		/*Map<String, Integer> nakChalLICountMap = new HashMap<String, Integer>();
		if (nakChalLIList != null) {
			for (ResultDataMap tempDataMap : nakChalLIList) {
				String key = tempDataMap.getString("nakchalDate");
				if (nakChalLICountMap.containsKey(key)) {
					nakChalLICountMap.put(key, nakChalLICountMap.get(key) + 1);
				} else {
					nakChalLICountMap.put(key, 1);
				}
			}
		}
		
		Map<String, Integer> treeMap = new TreeMap<String, Integer>(nakChalLICountMap);
        printMap(treeMap);*/
		
		// 입찰 목록
		model.addAttribute("nakChalList", nakChalList);
		
		//면허목록
		model.addAttribute("nakChalLIListY", nakChalLIListY);
		
		// 면허별(연간) 목록
		model.addAttribute("nakChalLIListS", nakChalLIListS);
		// 면허별 목록
		model.addAttribute("nakChalLIList", nakChalLIList);
		
		// 지역 목록
		model.addAttribute("nakChalLOListY", nakChalLOListY);
		
		// 지역별(연간) 목록
		model.addAttribute("nakChalLOListS", nakChalLOListS);
		// 지역별 목록
		model.addAttribute("nakChalLOList", nakChalLOList);
		
		// 공고기관 목록
		model.addAttribute("nakChalOrganNameY", nakChalOrganNameY);
		
		// 공고기관 목록(연간)
		model.addAttribute("nakChalOrganNameS", nakChalOrganNameS);
		
		// 공고기관별 목록
		model.addAttribute("nakChalOrganNameList", nakChalOrganNameList);
		
		// 분석방법별 목록(연간)
		model.addAttribute("nakChalCaseListS", nakChalCaseListS);
		// 분석방법별 목록
		model.addAttribute("nakChalCaseList", nakChalCaseList);
		
		// 테스트 분석방법별 목록(연간)
		model.addAttribute("nakChalCaseListTestS", nakChalCaseListTestS);
		// 테스트 분석방법별 목록
		model.addAttribute("nakChalCaseListTest", nakChalCaseListTest);
				
		model.addAttribute("monList", monList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		String returnURL = "/admin/analysis/NakchalList2";
				
		return processResultHelper.send(model, returnURL);
	}
	
	/**
	 * 세이버매트릭스>참여업체현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/successbid/nakchalList2Ajax")
	public String nakchalList2Ajax(HttpServletRequest request, Model model){
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 기간검색 초기화
		int interval = 12;
		if (StringUtils.isEmpty(paramMap.getParameter("searchMonth"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("searchMonth", DateFormatUtils.format(calendar, "yyyy-MM"));
			paramMap.setParameter("interval",interval);
		}else{
			interval = paramMap.getInteger("interval");
		}		
		
		Calendar calendar = Calendar.getInstance();
		String searchMonth = paramMap.getString("searchMonth");
		calendar.set(Integer.parseInt(searchMonth.split("-")[0]),Integer.parseInt(searchMonth.split("-")[1]),0);
		paramMap.setParameter("searchYear", DateFormatUtils.format(calendar, "yyyy"));
		calendar.add(Calendar.MONTH, -interval);
		paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM"));
		
		ArrayList<String> monList = new ArrayList<String>();
		monList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
		for(int i=0; i<interval; i++){
			calendar.add(Calendar.MONTH, 1);
			monList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
		}
		
		//분석관 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("managerName"))) {
			if(adminStaff.getString("idx").equals("199")){
				paramMap.setParameter("managerName","김지현");
			}else{
				String name = adminStaff.getString("name");
				if(name.length()>3){
					name = adminStaff.getString("name").substring(1, 4);
				}
				
				paramMap.setParameter("managerName",name);
			}
		}

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList nakChalLIListY = analysisMngService.getNakchalDayLIListY(paramMap);				
		ResultDataList nakChalJoinListS = analysisMngService.getNakchalDayJoinListS(paramMap); //연간-참여업체
		if (nakChalJoinListS != null) {
			for (ResultDataMap tempMap : nakChalJoinListS) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("searchYear",paramMap.getString("searchYear"));
				inputMap.setParameter("license",tempMap.getString("licenseStr"));
				inputMap.setParameter("joinlocal","Y");
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll2(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		
		ResultDataList nakChalJoinList = analysisMngService.getNakchalDayJoinList(paramMap); //월별-참여업체
		if (nakChalJoinList != null) {
			for (ResultDataMap tempMap : nakChalJoinList) {
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("managerName",paramMap.getString("managerName"));
				inputMap.setParameter("nakchalDate",tempMap.getString("ym"));
				inputMap.setParameter("license",tempMap.getString("licenseStr"));
				inputMap.setParameter("joinlocal","Y");
				ResultDataList getNakChalCaseAll = analysisMngService.getNakChalCaseAll2(inputMap); //건수별 분석방법 상세
				tempMap.addParameter("getNakChalCaseAll",getNakChalCaseAll);
			}
		}
		//면허목록
		model.addAttribute("nakChalLIListY", nakChalLIListY);
		
		// 참여업체(연간) 목록
		model.addAttribute("nakChalJoinListS", nakChalJoinListS);
		// 참여업체별 목록
		model.addAttribute("nakChalJoinList", nakChalJoinList);
		
		model.addAttribute("monList", monList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send( "/admin/analysis/ajax/NakchalList2Ajax");
		
	}
	
	//pretty print a map
    public static <K, V> void printMap(Map<K, V> map) {
        for (Map.Entry<K, V> entry : map.entrySet()) {
            System.out.println("Key : " + entry.getKey() 
                + " Value : " + entry.getValue());
        }
    }
    
    @RequestMapping("/successbid/nakchalList3")
	public String nakchalList3(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 기간검색 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
		}	
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		
		if("4".equals(paramMap.getString("noticeOrgan"))){
			paramMap.setParameter("listIdx","1"); //+-2 ( 98.0-102.0)
		}
		
		ResultDataList nakChalList = analysisMngService.getNakchalDayList3(paramMap);
		
		// 입찰 목록
		model.addAttribute("nakChalList", nakChalList);
				
		if("4".equals(paramMap.getString("noticeOrgan"))){
			paramMap.setParameter("listIdx","2"); //-2 (98.0-100.0)
			ResultDataList nakChalList2 = analysisMngService.getNakchalDayList3(paramMap);
			model.addAttribute("nakChalList2", nakChalList2);
			
			paramMap.setParameter("listIdx","3"); //기타
			ResultDataList nakChalList3 = analysisMngService.getNakchalDayList3(paramMap);
			model.addAttribute("nakChalList3", nakChalList3);
		}
		
		// 종목 목록
		model.addAttribute("licenseCodeList", selectBoxHelper.getLicenseDetailList2(LicensePartType.facilities));
		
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
				List<CommonCode> local2List = selectBoxHelper.getLocalSigunguList2(sido);
				local2List.add(0, new CommonCode("", "전체"));
				model.addAttribute("local2List", local2List);
			}
		}
		
		// 발주처 목록
		List<CommonCode> organList = selectBoxHelper.getOrganizationList();
		organList.add(0, new CommonCode("", "전체"));
		model.addAttribute("organList", organList);
		
		//전국-관내까지 검색
		List<CommonCode> localCodeList= new ArrayList<CommonCode>();
		localCodeList.add(0, new CommonCode("", "전체"));
		localCodeList.add(1, new CommonCode("1", "전국"));
		localCodeList.add(2, new CommonCode("2", "도내"));
		localCodeList.add(3, new CommonCode("3", "관내"));
		model.addAttribute("localCodeList", localCodeList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		return processResultHelper.send(model, "/admin/analysis/NakchalList3");
	}
    
    /**
     * 세이버 매트릭스(근사치현황)
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/successbid/nakchalList4")
	public String nakchalList4(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 기간검색 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
		}	
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		
		if("4".equals(paramMap.getString("noticeOrgan"))){
			paramMap.setParameter("listIdx","1"); //+-2 ( 98.0-102.0)
		}
		
		ResultDataList nakChalList = analysisMngService.getNakchalDayList4(paramMap);
		
		// 입찰 목록
		model.addAttribute("nakChalList", nakChalList);
				
		if("4".equals(paramMap.getString("noticeOrgan"))){
			paramMap.setParameter("listIdx","2"); //-2 (98.0-100.0)
			ResultDataList nakChalList2 = analysisMngService.getNakchalDayList4(paramMap);
			model.addAttribute("nakChalList2", nakChalList2);
			
			paramMap.setParameter("listIdx","3"); //기타
			ResultDataList nakChalList3 = analysisMngService.getNakchalDayList4(paramMap);
			model.addAttribute("nakChalList3", nakChalList3);
		}
		
		// 종목 목록
		model.addAttribute("licenseCodeList", selectBoxHelper.getLicenseDetailList2(LicensePartType.facilities));
		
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
				List<CommonCode> local2List = selectBoxHelper.getLocalSigunguList2(sido);
				local2List.add(0, new CommonCode("", "전체"));
				model.addAttribute("local2List", local2List);
			}
		}
		
		// 발주처 목록
		List<CommonCode> organList = selectBoxHelper.getOrganizationList();
		organList.add(0, new CommonCode("", "전체"));
		model.addAttribute("organList", organList);
		
		//전국-관내까지 검색
		List<CommonCode> localCodeList= new ArrayList<CommonCode>();
		localCodeList.add(0, new CommonCode("", "전체"));
		localCodeList.add(1, new CommonCode("1", "전국"));
		localCodeList.add(2, new CommonCode("2", "도내"));
		localCodeList.add(3, new CommonCode("3", "관내"));
		model.addAttribute("localCodeList", localCodeList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		return processResultHelper.send(model, "/admin/analysis/NakchalList4");
	}
    
    /**
     * 세이버 매트릭스 고액
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/successbid/nakchalList5")
	public String nakchalList5(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 기간검색 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
		}	
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		
		if("4".equals(paramMap.getString("noticeOrgan"))){
			paramMap.setParameter("listIdx","1"); //+-2 ( 98.0-102.0)
		}
		
		ResultDataList nakChalList = analysisMngService.getNakchalDayList5(paramMap);
		
		// 입찰 목록
		model.addAttribute("nakChalList", nakChalList);
				
		if("4".equals(paramMap.getString("noticeOrgan"))){
			paramMap.setParameter("listIdx","2"); //-2 (98.0-100.0)
			ResultDataList nakChalList2 = analysisMngService.getNakchalDayList5(paramMap);
			model.addAttribute("nakChalList2", nakChalList2);
			
			paramMap.setParameter("listIdx","3"); //기타
			ResultDataList nakChalList3 = analysisMngService.getNakchalDayList5(paramMap);
			model.addAttribute("nakChalList3", nakChalList3);
		}
		
		// 종목 목록
		model.addAttribute("licenseCodeList", CodeConstants.SABER_LICENSE_CODE_LIST);
		
		// 지역 목록
		model.addAttribute("localCodeList", CodeConstants.SABER_LOCAL_CODE_LIST);
		
		// 발주처 목록
		model.addAttribute("organList", CodeConstants.SABER_ORG_CODE_LIST);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		return processResultHelper.send(model, "/admin/analysis/NakchalList5");
	}
	
	/**
	 * 낙찰 현황 등록시 공고번호 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/status/notice")
	public String getNoticeInfo(HttpServletRequest request, Model model) {

		ProcessResultData processResultData = new ProcessResultData();

		try {
			ParamMap paramMap = getParamMap(request);
			model.addAttribute("result",  analysisMngService.getNoticeInfo(paramMap));

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessDataEmptyException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 관리자 > 분석공고 > 사정율 통계
	 * @param request
	 * @param model
	 * @param paramMap
	 * @return
	 */
	@RequestMapping("/all")
	public String analysisAdminResultAll(HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startAjax"))) {
			Calendar calendar = Calendar.getInstance();
			if(calendar.get(Calendar.DAY_OF_WEEK)==2){
				calendar.add(Calendar.DATE, -3);
			}else{
				calendar.add(Calendar.DATE, -1);
			}
			
			paramMap.setParameter("startAjax", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			paramMap.setParameter("endAjax", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		String startAjax = paramMap.getParameter("startAjax");
		String endAjax = paramMap.getParameter("endAjax");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startAjax));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endAjax));
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("serverSeq",adminStaff.getString("serverSeq"));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		ResultDataList totalAnalysisInfo = analysisMngService.analysisAdminResultAll(paramMap);
		ArrayList<Integer> list = new ArrayList<Integer>();
		for(ResultDataMap map:totalAnalysisInfo){
			list.add(map.getInteger("tdetail"));
			list.add(map.getInteger("t1016"));
			list.add(map.getInteger("t1010"));
			list.add(map.getInteger("t985"));
			list.add(map.getInteger("t984"));
		}
		
		int sumCount=0;
		for(int count:list){
			sumCount+=count;
		}
		
		//중복제거
		HashSet<Integer> hs = new HashSet();
		hs.addAll(list);
		list.clear();
		list.addAll(hs);
		
		//정렬(내림)
		Collections.sort(list);
		Collections.reverse(list);
		
		int end = list.size();
		for(int i=5; i<end; i++){
			list.remove((int)5);
		}
		
		model.addAttribute("sumCount", sumCount);
		model.addAttribute("topList", list);
		model.addAttribute("totalAnalysisInfo", totalAnalysisInfo);
		
		//개찰일 기준 합계
		ResultDataList totalAnalysisOpen = analysisMngService.analysisAdminOpenList(paramMap);
		model.addAttribute("totalAnalysisOpen", totalAnalysisOpen);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/admin/analysis/ajax/analysisResultAllAjax");
	}

	/**
	 * 낙찰 현황 상세 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/status/form")
	public String analysisSuccessBidStatusDetail(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap successBidStatus = analysisMngService.getAnalysisSuccessBidStatus(paramMap);
		
		model.addAttribute("successBidStatus", successBidStatus);
		model.addAttribute("paramMap", paramMap);
		
		//return "/admin/analysis/popup/AnalysisSuccessBidStatusFormPopup";
		return "/admin/analysis/AnalysisSuccessBidStatusForm";
	}
	
	/**
	 * 낙찰 현황 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/status/update")
	public String analysisSuccessBidStatusUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisMngService.updateAnalysisSuccessBidStatus(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
//			processResultData.setReturnUrl("/admin/announcement/bidding.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	
	/**
	 * 낙찰 현황 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/status/insert")
	public String analysisSuccessBidStatusInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
	
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisMngService.insertAnalysisSuccessBidStatus(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
//			processResultData.setReturnUrl("/admin/announcement/bidding.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 낙찰 현황 등록(수동)
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/status/insert2")
	public String analysisSuccessBidStatusInsert2(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
	
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisMngService.insertAnalysisSuccessBidStatus2(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
//			processResultData.setReturnUrl("/admin/announcement/bidding.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 미낙찰 등록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbidno/status/insert")
	public String analysisSuccessBidNoStatusInsert(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
	
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisMngService.insertAnalysisSuccessBidNoStatus(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 낙찰 현황 삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/successbid/status/delete")
	public String analysisSuccessBidStatusDelete(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		logger.debug("paramMap : " + paramMap);
		
		ProcessResultData processResultData = new ProcessResultData();

		try {
			analysisMngService.deleteAnalysisSuccessBidStatus(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
//			processResultData.setReturnUrl("/admin/announcement/bidding.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 1순위 투찰가 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping({"/bidprice/first","/bidprice/Tfirst"})
	public String analysisFirstBidPriceList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		String callUrl = request.getRequestURI();
		if(StringUtils.equals("/admin/analysis/bidprice/Tfirst.do", callUrl)){
			paramMap.setParameter("vipTest","vipTest");
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}


		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		//paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		
		// 목록 데이터 조회
		ResultDataList firstBidPriceList = analysisMngService.getAnalysisFirstBidPriceList(paramMap);
		for (ResultDataMap resultDataMap : firstBidPriceList) {
			resultDataMap.put("nakCnt", analysisMngService.getNakChalCount(resultDataMap));
			resultDataMap.get("nakCnt");
		}
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList listSize = analysisMngService.getAnalysisFirstBidPriceList(paramMap);
		//int totalCount = analysisMngService.getAnalysisFirstBidPriceListTotalCount(paramMap);
		
		int totalCount = listSize.size();
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("firstBidPriceList", firstBidPriceList);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisBidPriceFirstList");
	}
	
	/**
	 * 1순위 근사치 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/approx/first", "/approx/my/first"})
	public String analysisFirstApproxList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		//근사치 없을경우 10,000 세팅
		if (StringUtils.isEmpty(paramMap.getString("approxResultPrice"))) {
			paramMap.setParameter("approxResultPrice", 10000);
		}
		
		//최저하한가 없을경우 0 세팅
		if (StringUtils.isEmpty(paramMap.getString("lowResultPrice"))) {
			paramMap.setParameter("lowResultPrice", 0);
		}

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		//paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		//서버정보
//		if (StringUtils.isEmpty(paramMap.getString("serverSeq"))) {
//			paramMap.setParameter("serverSeq",adminStaff.getString("serverSeq"));
//		}
		
		paramMap.setParameter("server_seq",paramMap.getString("serverSeq"));
		ResultDataList firstApproxList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		
		// 총 개수 조회
//		int totalCount = analysisMngService.getAnalysisFirstApproxListTotalCount(paramMap);
		
		//등록공고수/금액등록업체수
		paramMap.setParameter("searchDateType","openBidTime");
//		model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCountReal(paramMap));
		model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCount(paramMap));
		
		// 입찰 목록
		model.addAttribute("firstApproxList", firstApproxList);
		
		// 총 개수 조회,2016-10-14
		paramMap.put("countYN", "Y"); 
		ResultDataList countList = new ResultDataList();
		countList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		int totalCount = countList.size();
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisApproxFirstList");
	}
	
	/**
	 * 자동금액(Real) > 1순위투찰가
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/approx/firstReal"})
	public String analysisFirstApproxListVipReal(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");
		
		//분석담당자:테스트
//		paramMap.setParameter("analysisManagerIdx","223");
		paramMap.setParameter("vipReal","vipReal");
		
		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		//근사치 없을경우 10,000 세팅
		if (StringUtils.isEmpty(paramMap.getString("approxResultPrice"))) {
			paramMap.setParameter("approxResultPrice", 10000);
		}
		
		//최저하한가 없을경우 0 세팅
		if (StringUtils.isEmpty(paramMap.getString("lowResultPrice"))) {
			paramMap.setParameter("lowResultPrice", 0);
		}

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		//서버정보
		if (StringUtils.isEmpty(paramMap.getString("server_seq"))) {
			paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		}
		
		ResultDataList firstApproxList = analysisMngService.getAnalysisFirstApproxListReal(paramMap);
		
		//등록공고수/금액등록업체수
		paramMap.setParameter("searchDateType","openBidTime");
		model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCountReal(paramMap));
		
		// 총 개수 조회
//		int totalCount = analysisMngService.getAnalysisFirstApproxListTotalCount(paramMap);
		paramMap.put("countYN", "Y"); 
		ResultDataList countList = new ResultDataList();
		countList = analysisMngService.getAnalysisFirstApproxListReal(paramMap);
		int totalCount = countList.size();
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("firstApproxList", firstApproxList);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisApproxFirstListReal");
	}
	
	/**
	 * vip 결과보기> 1순위 근사치 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/approx/Tfirst","/approx/TfirstAll"})
	public String analysisFirstApproxListVip(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("vipTest","vipTest");
		
		String callUrl = request.getRequestURI();
		
		//mybox에 분석금액이 들어간 공고만 보이도록함 - 2016.08.09 추가
		if(StringUtils.equals("/admin/analysis/approx/Tfirst.do", callUrl)){
			paramMap.setParameter("searchAll","N");
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		//테스트 방법 초기화,2018-12-14
		if(StringUtils.isEmpty(paramMap.getString("testType"))) {
			paramMap.setParameter("testType","R");
		}

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		//근사치 없을경우 10,000 세팅
		if (StringUtils.isEmpty(paramMap.getString("approxResultPrice"))) {
			paramMap.setParameter("approxResultPrice", 10000);
		}
		
		//최저하한가 없을경우 0 세팅
		if (StringUtils.isEmpty(paramMap.getString("lowResultPrice"))) {
			paramMap.setParameter("lowResultPrice", 0);
		}
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		//서버정보
		/*if (StringUtils.isEmpty(paramMap.getString("serverSeq"))) {
			paramMap.setParameter("serverSeq",adminStaff.getString("serverSeq"));
		}*/

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList firstApproxList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		
		//등록공고수/금액등록업체수
		//mybox에 분석금액이 들어간 공고만 보이도록함 - 2016.08.09 추가
		if(StringUtils.equals("/admin/analysis/approx/Tfirst.do", callUrl)){
			paramMap.setParameter("searchDateType","openBidTime");
//			model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCountReal(paramMap));
			model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCount(paramMap));
			model.addAttribute("myboxTestCount", analysisMngService.getAnalysisAnnouncementMyBoxTestCount(paramMap));
		}else{
			paramMap.setParameter("searchDateType","openBidTime");
			model.addAttribute("myboxTotalCount", analysisMngService.getAnalysisAnnouncementMyBoxTotalCountVip(paramMap));
		}
		
		// 입찰 목록
		model.addAttribute("firstApproxList", firstApproxList);
				
		// 총 개수 조회
		paramMap.put("countYN", "Y"); 
		ResultDataList countList = new ResultDataList();
		countList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		int totalCount = countList.size();
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST);
		
		if(StringUtils.isBlank(paramMap.getString("excelYn"))){
			return processResultHelper.send(model, "/admin/analysis/AnalysisApproxFirstList");
		}else{
			return processResultHelper.send(model, "/admin/analysis/excel/AnalysisApproxFirstList");
		}
	}
	/**
	 * 근사치 대기함 목록 화면
	 * 내업체관리 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/approx/box", "/approx/my/box", "/approx/Tbox"})
	public String analysisApproxBoxList(HttpServletRequest request, Model model) {

		String action = request.getRequestURI();

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("action", action);
		
		if(StringUtils.equals("/admin/analysis/approx/Tbox.do", action)){
			paramMap.setParameter("vipTest","vipTest");
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		/*if (StringUtils.isEmpty(paramMap.getString("server_seq"))) {
			paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		}*/
		
		//내업체 정보로 들어왔을 경우
		if(StringUtils.equals("/admin/analysis/approx/my/box.do", action)){
			
			//영업담당자
			if(StringUtils.equals(adminStaff.getString("partNum"), "12")){
				paramMap.setParameter("businessManagerIdx", adminStaff.getString("idx"));
			}
			//분석담당자
			if(StringUtils.equals(adminStaff.getString("partNum"), "2")){
				paramMap.setParameter("analysisManagerIdx", adminStaff.getString("idx"));
			}
		}
		
		//근사치대기함 > 분석담당자:테스트 제외시킴
		if(StringUtils.equals("/admin/analysis/approx/box.do", action)){
			paramMap.setParameter("notIdx", "Y");
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList approxBoxList = analysisMngService.getAnalysisApproxBoxList(paramMap);
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisApproxBoxListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("approxBoxList", approxBoxList);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST);
		// 
		model.addAttribute("searchRankList", CodeConstants.ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisApproxBoxList");
	}
	
	/**
	 * 투찰 관리 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidding/manage")
	public String analysisBiddingManageList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}


		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
//		paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		ResultDataList biddingManageList = analysisMngService.getAnalysisBiddingManageList(paramMap);
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisBiddingManageListTotalCount(paramMap);
		
		// 투찰통계조회-전체탭에서만 조회
		if(StringUtils.isBlank(paramMap.getString("biddingType"))){
			ResultDataMap biddingManageCountInfo = analysisMngService.getAnalysisBiddingManageCountInfo(paramMap);
			model.addAttribute("biddingManageCountInfo", biddingManageCountInfo);
		}
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("biddingManageList", biddingManageList);
		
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
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_BIDDING_MNG_SEARCH_TYPE_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisBiddingManageList");
	}
	
	/**
	 * 투찰 관리 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidding/manage/count")
	public String analysisBiddingManageCount(HttpServletRequest request, Model model) {
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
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
		// 투찰 관리 개수 정보 조회
		ResultDataMap biddingManageCountInfo = analysisMngService.getAnalysisBiddingManageCountInfo(paramMap);
		
		model.addAttribute("searchMap", paramMap);
		model.addAttribute("biddingManageCountInfo", biddingManageCountInfo);
		
		return processResultHelper.send(model, "/admin/analysis/ajax/AnalysisBiddingManageCountInfoAjax");
	}
	
	/**
	 * 미투찰 관리 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidding/not")
	public String analysisBiddingNotList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		//관리자옵션을 체크한경우는 분석담당자 별로 검색가능
		//관리자옵션을 체크하지 않은경우는 로그인한 본인 자료만 볼수 있다.
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		if(!StringUtils.equals(paramMap.getString("master"), "Y")){
			paramMap.setParameter("analysisManagerIdx", adminStaff.getInteger("idx"));
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			//calendar.add(Calendar.DATE, -7);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");
		Integer searchTimeHour = paramMap.getInteger("searchTimeHour");

		// 시작시간 설정
		searchTimeHour = null;
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo, searchTimeHour));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo, searchTimeHour));
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		
//		paramMap.setParameter("serverSeq",adminStaff.getString("serverSeq"));
		// 목록 데이터 조회
		ResultDataList biddingNotList = analysisMngService.getAnalysisBiddingNotList(paramMap);
		
		//투찰율, 2022-06-20 
		for (ResultDataMap resultMap : biddingNotList) {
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
		 }
		
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisBiddingNotListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("biddingNotList", biddingNotList);
		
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
		// 시간 조회 조건 목록
		model.addAttribute("searchTimeHourList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST);
		// 입찰공고 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ADMIN_ANALYSIS_BIDDING_NOT_SEARCH_TYPE_LIST);
		// 금액 수준 분류 목록
		model.addAttribute("priceLevelList", CodeConstants.ANNOUNCEMENT_PRICE_LEVEL_LIST);
		
		return processResultHelper.send(model, "/admin/analysis/AnalysisBiddingNotList");
	}
	
	/**
	 * 미투찰 관리 상세 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/bidding/not/detail")
	public String analysisBiddingNotDetail(HttpServletRequest request, Model model) {
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
	
		ParamMap paramMap = getParamMap(request);
		paramMap.put("mpUserNum", paramMap.getInteger("mpNum"));
		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");
		Integer searchTimeHour = paramMap.getInteger("searchTimeHour");

		// 시작시간 설정
		searchTimeHour = null;
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo, searchTimeHour));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo, searchTimeHour));
		
		model.addAttribute("biddingNotDetailList", analysisMngService.getAnalysisBiddingNotDetailList(paramMap));
		model.addAttribute("admin_part",adminStaff.get("partNum"));
		
		return "/admin/analysis/ajax/AnalysisBiddingNotDetailAjax";
	}
	
	/**
	 * 알파원 복수예가 산출 팝업
	 * rd
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/calculate")
	public String calculate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		// 공고 상세 정보 조회
		ResultDataMap noticeBase = announcementService.getNoticeBaseInfo(paramMap);

		// 공고 번호 재설정
		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		
		model.addAttribute("noticeBase", noticeBase);
		
		// 복수예가 정보 조회
		model.addAttribute("prePriceInfo", announcementService.getPrePriceInfoA1(paramMap));
		
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/bidding/popup/calculatePopup");
	}
	
	/**
	 * 알파원 복수예가 결과
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/calculate/result")
	public String calculateResult(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		// 공고 상세 정보 조회
		//model.addAttribute("noticeBase", announcementService.getNoticeBaseInfo(paramMap));
		model.addAttribute("caseA1Result", announcementService.getPrePriceA1HstList(paramMap));
		
		// 복수예가 계산 결과 조회
		model.addAttribute("calculateResult", announcementService.getCalculateResult(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/bidding/ajax/calculateResultAjax");
	}
	
	/**
	 * 2020.5.22 관리자용 분리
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
			calendar.add(Calendar.MONTH, -12);
			paramMap.setParameter("searchTimePeriodList","12M");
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
		
		return processResultHelper.send(model, "/admin/analysis/analysis");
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

		return processResultHelper.send(model, "/admin/analysis/popup/organSearchPopup");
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
			calendar.add(Calendar.MONTH, -12);
			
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
		
		//ResultDataList resultList = futureAnalysisService.getBasicAnalysisList(paramMap);
		ResultDataList resultList = futureAnalysisService.getAdminBasicAnalysisList(paramMap);
		model.addAttribute("basicAnalysisList", resultList);
		
		//model.addAttribute("totalCount", futureAnalysisService.getAdminBasicAnalysisListTotalCount(paramMap));
		
		// 파라미터맵 설정
		paramMap.setParameter("analysisNumber",analysisNumber);
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/admin/analysis/ajax/analysisResultBasicAjax");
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
		//paramMap.put("recordCountPerPage", paramMap.getInteger("recordCountPerPage"));
		
		if (!paramMap.containsKey("pageIndex")) {
			paramMap.put("pageIndex", 1);
		}
		
		paramMap.put("recordCountPerPage", 40);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		if (!paramMap.containsKey("searchTimeType")) {
			paramMap.setParameter("searchTimeType", "openBidTime");
		}
		
		paramMap.setParameter("searchTimeType", paramMap.getParameter("searchTimeType")+"ASC");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -12);
			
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
		
		ResultDataList basicAnalysisList = futureAnalysisService.getAdminBasicAnalysisList(paramMap);
		model.addAttribute("basicAnalysisList", basicAnalysisList);
		
		int totalCount = futureAnalysisService.getAdminBasicAnalysisListTotalCount(paramMap);
		
		model.addAttribute("totalCount", totalCount);
		
		HashMap<String, Integer> duplicate_count = new HashMap<String, Integer>();
		
		for(ResultDataMap company : basicAnalysisList){
			company.put("confirmRateStr2",  String.format("%.1f",company.getDouble("confirmRateStr")));
		//for(int i = 0 ; i < tempList.size() ; i++){ 
		    if (duplicate_count.containsKey(company.getString("confirmRateStr2"))) { 
		        duplicate_count.put((String) company.getString("confirmRateStr2"), duplicate_count.get(company.getString("confirmRateStr2"))  + 1);  
		    } else { // key값이 존재하지 않으면
		        duplicate_count.put((String) company.getString("confirmRateStr2"), 1); // key 값을 생성후 value를 1로 초기화
		    }
		}
		//System.out.println(duplicate_count);
		
		TreeMap<String, Integer> sortedMap = sortMapByValue(duplicate_count);
		model.addAttribute("sortedMap", sortedMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/admin/analysis/ajax/analysisResultGraphAjax");
	}
	
	public static TreeMap<String, Integer> sortMapByValue(HashMap<String, Integer> map){
		Comparator<String> comparator = new ValueComparator(map);
		//TreeMap is a map sorted by its keys. 
		//The comparator is used to sort the TreeMap by keys. 
		TreeMap<String, Integer> result = new TreeMap<String, Integer>(comparator);
		result.putAll(map);
		return result;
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
			calendar.add(Calendar.MONTH, -12);
			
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
		paramMap.put("searchCode", "admin");
		model.addAttribute("totalAnalysisInfo", futureAnalysisService.getTotalAnalysisInfo(paramMap));
		
		//model.addAttribute("totalCount", futureAnalysisService.getBasicAnalysisListTotalCount(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/admin/analysis/ajax/analysisAllAjax");
	}
}

class ValueComparator implements Comparator<String>{
	 
	HashMap<String, Integer> map = new HashMap<String, Integer>();
 
	public ValueComparator(HashMap<String, Integer> map){
		this.map.putAll(map);
	}
 
	@Override
	public int compare(String s1, String s2) {
		if(map.get(s1) >= map.get(s2)){
			return -1;
		}else{
			return 1;
		}	
	}
}
