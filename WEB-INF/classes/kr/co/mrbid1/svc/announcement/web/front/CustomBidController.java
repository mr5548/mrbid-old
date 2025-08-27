package kr.co.mrbid1.svc.announcement.web.front;

import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.service.CustomAnnouncementService;
import kr.co.mrbid1.svc.announcement.service.MyInfoService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.organization.service.OrganCodeService;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.DateUtil;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/custom")
public class CustomBidController extends MrbidAbstarctController {

	@Resource(name = "customAnnouncementService")
	private CustomAnnouncementService customAnnouncementService;

	@Resource(name = "myInfoService")
	protected MyInfoService myInfoService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	@Resource(name = "licenseService")
	protected LicenseService licenseService;

	@Resource(name = "organCodeService")
	private OrganCodeService organCodeService;

	/**
	 * 맞춤 정보 입찰 목록 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping("/bidding")
	public String customBidList(HttpServletRequest request, Model model) {
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);
		// 정렬 타입 목록
		model.addAttribute("orderTypeList", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_LIST);
		// 환경설정 타입 목록
		model.addAttribute("configTypeList", CodeConstants.ANNOUNCEMENT_CONFIG_TYPE_LIST);

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		Calendar calendar = Calendar.getInstance();

		//Long startTime = DateUtil.getTimeMinSeconds(calendar.get(Calendar.YEAR), calendar.get(Calendar.MONTH) + 1, calendar.get(Calendar.DATE));
		Long startTime = DateUtil.millisToSeconds(Long.valueOf(System.currentTimeMillis())) ;
//		Long startTime = 1425135600L;
		
		paramMap.put("startTime", startTime);
		paramMap.put("searchTimeType", "closeBidTime");

		paramMap.put("userNum", loginUserHelper.getFrontUserInfo().getString("mpNum"));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 맞춤 정보 조회
		Integer configType = paramMap.getInteger("configType", 1);
		ResultDataMap myInfo = myInfoService.getMyInfoListByNumber(paramMap, configType);
		model.addAttribute("myInfo", myInfo);
		
		// 라이센스 코드 목록
		if (myInfo != null) {
			List<String> licenseList = (List<String>) myInfo.get("licenseList");
			model.addAttribute("licenseCodeList", customAnnouncementService.getSelectedLicenseCodeList(licenseList));
			model.addAttribute("licenseDetailList", licenseService.getLicenseDetailListByPart(LicensePartType.facilities));
		}
		// 지역 코드 목록
		if (myInfo != null) {
			List<String> localList = (List<String>) myInfo.get("localList");
			model.addAttribute("localCodeList", customAnnouncementService.getSelectedLocalCodeInfoList(localList));
		}
		// 발주처 코드 목록
		if (myInfo != null) {
			List<String> organList = (List<String>) myInfo.get("organList");
			model.addAttribute("organCodeList", customAnnouncementService.getSelectedOrganCodeListInfoList(organList));
		}

		
		// 목록 데이터 조회
		ResultDataList biddingList = customAnnouncementService.getCustomBiddingList(paramMap, myInfo);
		// 총 개수 조회
		int biddingListTotalCount = customAnnouncementService.getCustomBiddingListTotalCount(paramMap, myInfo);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(biddingListTotalCount);
		
		// 입찰 목록
		model.addAttribute("biddingList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			return processResultHelper.send(model, "/front/bidding/excel/customBiddingListExcel");
		} else {
			return processResultHelper.send("/front/bidding/customBiddingList");
		}
	}

	/**
	 * 맞춤 정보 낙찰 목록 조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@SuppressWarnings("unchecked")
	@RequestMapping("/successbid")
	public String customSuccessBidList(HttpServletRequest request, Model model) {
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);
		// 정렬 타입 목록
		model.addAttribute("orderTypeList", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_LIST);
		// 환경설정 타입 목록
		model.addAttribute("configTypeList", CodeConstants.ANNOUNCEMENT_CONFIG_TYPE_LIST);


		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		Calendar calendar = Calendar.getInstance();

		Long endTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());
//		calendar.add(Calendar.YEAR, -3);
		calendar.add(Calendar.MONDAY, -1);
		Long startTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());
		
		paramMap.setParameter("startTime", startTime);
		paramMap.setParameter("endTime", endTime);
		paramMap.setParameter("searchTimeType", "closeBidTime");

		paramMap.put("userNum", loginUserHelper.getFrontUserInfo().getString("mpNum"));
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 맞춤 정보 조회
		Integer configType = paramMap.getInteger("configType", 1);
		ResultDataMap myInfo = myInfoService.getMyInfoListByNumber(paramMap, configType);

		model.addAttribute("myInfo", myInfo);
		
		// 라이센스 코드 목록
		if (myInfo != null) {
			List<String> licenseList = (List<String>) myInfo.get("licenseList");
			model.addAttribute("licenseCodeList", customAnnouncementService.getSelectedLicenseCodeList(licenseList));
			model.addAttribute("licenseDetailList", licenseService.getLicenseDetailListByPart(LicensePartType.facilities));
		}
		// 지역 코드 목록
		if (myInfo != null) {
			List<String> localList = (List<String>) myInfo.get("localList");
			model.addAttribute("localCodeList", customAnnouncementService.getSelectedLocalCodeInfoList(localList));
		}
		
		if (myInfo != null) {
			// 발주처 코드 목록
			List<String> organList = (List<String>) myInfo.get("organList");
			model.addAttribute("organCodeList", customAnnouncementService.getSelectedOrganCodeListInfoList(organList));
		}

		// 목록 데이터 조회
		ResultDataList successBidList = customAnnouncementService.getCustomSuccessBidList(paramMap, myInfo);
		// 총 개수 조회
		int successBidListTotalCount = customAnnouncementService.getCustomSuccessBidListTotalCount(paramMap, myInfo);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(successBidListTotalCount);
		
		// 입찰 목록
		model.addAttribute("successBidList", successBidList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			return processResultHelper.send(model, "/front/bidding/excel/customSuccessBidListExcel");
		} else {
			return processResultHelper.send("/front/bidding/customSuccessBidList");
		}
	}

	/**
	 * 맞춤 정보 설정 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/config")
	public String customBidConfig(HttpServletRequest request, Model model) {
		//비트컨트롤에서는 사용자가 설정함
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		if(!"4".equals(frontUser.get("serverSeq"))){
			// 관리자 회원이 로그인 된 상태가 아니면 메인으로 리턴
			if (!loginUserHelper.isAdminLogin()) {
				return "redirect:/";
			}
		}
		
		ParamMap paramMap = getParamMap(request);
		
		// 환경설정 타입 목록
		model.addAttribute("configTypeList", CodeConstants.ANNOUNCEMENT_CONFIG_TYPE_LIST);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send("/front/bidding/customBidConfig");
	}
	
	/**
	 * 맞춤 정보 설정 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/config/register")
	public String customBidConfigRegister(HttpServletRequest request, Model model) {

		//비트컨트롤에서는 사용자가 설정함
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		if(!"4".equals(frontUser.get("serverSeq"))){
			// 관리자 회원이 로그인 된 상태가 아니면 메인으로 리턴
			if (!loginUserHelper.isAdminLogin()) {
				return "redirect:/";
			}
		}
		
		ParamMap paramMap = getParamMap(request);
		
		paramMap.put("userNum", frontUser.getInteger("mpNum"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (myInfoService.myInfoInsert(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/custom/config.do");
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 맞춤 정보 설정 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/config/myinfo")
	public String customBidConfigMyInfo(HttpServletRequest request, Model model) {

		//비트컨트롤에서는 사용자가 설정함
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		if(!"4".equals(frontUser.get("serverSeq"))){
			// 관리자 회원이 로그인 된 상태가 아니면 메인으로 리턴
			if (!loginUserHelper.isAdminLogin()) {
				return "redirect:/";
			}
		}
		
		ParamMap paramMap = getParamMap(request);
		
		paramMap.put("userNum", frontUser.getInteger("mpNum"));
		
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);
		// 검색 타입 목록
		model.addAttribute("orderTypeList", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_LIST);
		// 검색 타입 목록
		model.addAttribute("configTypeList", CodeConstants.ANNOUNCEMENT_CONFIG_TYPE_LIST);
		
		// 라이센스 코드 목록
//		model.addAttribute("licenseCodeList", CodeConstants.LICENSE_CODE_LIST);
		model.addAttribute("licenseDetailList", licenseService.getLicenseDetailListByPart(LicensePartType.facilities));
		
		// 라이센스 코드 목록
		model.addAttribute("localSidoList", selectBoxHelper.getLocalSidoList());
		
		//발주처 목록
		model.addAttribute("organList", organCodeService.getOrganList(paramMap));
		

		// 맞춤 정보 조회
		Integer configType = paramMap.getInteger("configType", 1);
		ResultDataMap myInfo = myInfoService.getMyInfoListByNumber(paramMap, configType);
		
		model.addAttribute("myInfo", myInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send("/front/bidding/ajax/customBidConfigMyInfoAjax");
	}

	/**
	 * 맞춤 정보 설정 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/config/myinfo/sigungu")
	public String customBidConfigMyInfoSigungu(HttpServletRequest request, Model model) {

		//비트컨트롤에서는 사용자가 설정함
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		if(!"4".equals(frontUser.get("serverSeq"))){
			// 관리자 회원이 로그인 된 상태가 아니면 메인으로 리턴
			if (!loginUserHelper.isAdminLogin()) {
				return "redirect:/";
			}
		}
		
		ParamMap paramMap = getParamMap(request);
		paramMap.put("userNum", frontUser.getInteger("mpNum"));

		// 맞춤 정보 조회
		Integer configType = paramMap.getInteger("configType", 1);
		ResultDataMap myInfo = myInfoService.getMyInfoListByNumber(paramMap, configType);

		model.addAttribute("myInfo", myInfo);
		
		// 시군구 정보 조회
		model.addAttribute("localSigunguList", selectBoxHelper.getLocalSigunguList(paramMap.getString("sidoCode")));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send("/front/bidding/ajax/customBidConfigMyInfoSigunguAjax");
	}
	
}
