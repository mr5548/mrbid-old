package kr.co.mrbid1.svc.announcement.web.front;

import java.text.DecimalFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Random;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.announcement.service.CustomAnnouncementService;
import kr.co.mrbid1.svc.announcement.service.MyBoxService;
import kr.co.mrbid1.svc.announcement.service.MyInfoService;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.IpUtil;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
@RequestMapping("/mybox")
public class MyBoxController extends MrbidAbstarctController {

	@Resource(name = "customAnnouncementService")
	private CustomAnnouncementService customAnnouncementService;
	
	@Resource(name = "myBoxService")
	private MyBoxService myBoxService;
	
	@Resource(name = "myInfoService")
	protected MyInfoService myInfoService;
	
	@Resource(name = "licenseService")
	protected LicenseService licenseService;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	@Resource(name = "pointService")
	private PointService pointService;

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "announcementService")
	private AnnouncementService announcementService; //복수예가 조회로 추가함
	
	/**
	 * 내 입찰실
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("bidroom")
	public String bidroom(HttpServletRequest request, Model model) {

		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		
		Integer mpNum = frontUser.getInteger("mpNum");
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		ParamMap calParamMap = new ParamMap();
		
		if (!paramMap.containsKey("recordCountPerPage")) {
			paramMap.put("recordCountPerPage", 30);
		}
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		Long millis = System.currentTimeMillis();
		
		model.addAttribute("nowtime", (Long)millis/1000);
		// 연도 초기화
		if (StringUtils.isEmpty(paramMap.getString("year"))) {
			paramMap.setParameter("year", DateFormatUtils.format(millis, "yyyy"));
			calParamMap.setParameter("code", "init");
		}
		
		// 월 초기화
		if (StringUtils.isEmpty(paramMap.getString("month"))) {
			paramMap.setParameter("month", DateFormatUtils.format(millis, "MM"));
		}
		
		// biddingType
		if (StringUtils.isEmpty(paramMap.getString("biddingType"))) {
			paramMap.setParameter("biddingType", "closeBid");
		}
		
		calParamMap.setParameter("year", paramMap.getInteger("year"));
		calParamMap.setParameter("month", paramMap.getInteger("month"));
		
		// 사용자 설정
		paramMap.setParameter("mbUserNum", mpNum);
		calParamMap.setParameter("mbUserNum", mpNum);
		
		//금액보기 또는 메모보기 sorting
		if(StringUtils.isBlank(paramMap.getString("isMemo"))){
			paramMap.setParameter("isMemo", "price");
		}
		

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 날짜 정보 조회
		ResultDataMap dailyInfo = myBoxService.getMyBoxMonthCountInfo(calParamMap);
		
		model.addAttribute("dailyInfo", dailyInfo);
		
		// 목록 데이터 조회
		List<String> chkReloadList = paramMap.getStringList("chkReload");
		if(chkReloadList!=null){
			paramMap.setParameter("chkReloadList",chkReloadList);
		}
		
		ResultDataList biddingList = myBoxService.getMyBoxBiddingList(paramMap);
		// 총 개수 조회
		//int biddingListTotalCount = myBoxService.getMyBoxBiddingListTotalCount(paramMap);
		paramMap.setParameter("countYN","Y");
		int biddingListTotalCount = myBoxService.getMyBoxBiddingList(paramMap).size();
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(biddingListTotalCount);
		
		/*if("Y".equals(paramMap.getString("excelYn"))||"Y".equals(paramMap.getString("printYn"))){
			paginationInfo.setTotalRecordCount(biddingList.size());
		}*/
		
		// 맞춤 정보 조회
		paramMap.put("userNum", loginUserHelper.getFrontUserInfo().getString("mpNum"));
		Integer configType = paramMap.getInteger("configType", 1);
		ResultDataMap myInfo = myInfoService.getMyInfoListByNumber(paramMap, configType);
		model.addAttribute("myInfo", myInfo);
		
		// 라이센스 코드 목록
		if (myInfo != null) {
			List<String> licenseList = (List<String>) myInfo.get("licenseList");
			
			paramMap.setParameter("licenseCodeArr",licenseList);
			model.addAttribute("licenseDetailList", myInfoService.getMyLicenseList(paramMap));
		}
				
		// 입찰 목록
		model.addAttribute("biddingList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 업무 담당자 정보 설정
		model.addAttribute("managerInfo", adminStaffService.getAnalysisManagerInfoByMemberNumber(mpNum));
		
		// 기초 데이터 세팅
		setAnnouncementSearchComboList(paramMap, model);
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 정렬 타입 목록
//		model.addAttribute("orderTypeList", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_LIST);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			return processResultHelper.send(model, "/front/bidding/excel/myBidRoomExcel");
		} else {
			return processResultHelper.send(model, "/front/bidding/myBidRoom");
		}
		
	}

	/**
	 * 내 입찰 결과
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/result")
	public String myBidResult(HttpServletRequest request, Model model) {

		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		
		Integer mpNum = frontUser.getInteger("mpNum");

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		if (StringUtils.isEmpty(paramMap.getString("searchTimeType"))) {
			paramMap.setParameter("searchTimeType", "closeBidTime");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))
				|| StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			
			Calendar calendar = Calendar.getInstance();

			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));

			//calendar.add(Calendar.DATE, -7);
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 사용자 설정
		paramMap.setParameter("mbUserNum", mpNum);
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		List<String> chkReloadList = paramMap.getStringList("chkReload");
		if(chkReloadList!=null){
			paramMap.setParameter("chkReloadList",chkReloadList);
		}
		
		ResultDataList biddingList = myBoxService.getMyBoxSuccessBidList(paramMap);
		// 총 개수 조회
		int biddingListTotalCount = myBoxService.getMyBoxSuccessBidListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(biddingListTotalCount);
		
		if("Y".equals(paramMap.getString("excelYn"))||"Y".equals(paramMap.getString("printYn"))){
			paginationInfo.setTotalRecordCount(biddingList.size());
		}
		
		// 입찰 목록
		model.addAttribute("successBidList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 시간 타입 목록
		model.addAttribute("searchTimeTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST);
		// 검색 시간 주기 목록
		model.addAttribute("searchTimePeriodList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);

		if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			return processResultHelper.send(model, "/front/bidding/excel/myBidResultListExcel");
		} else {
			return processResultHelper.send(model, "/front/bidding/myBidResultList");
		}
	}
	
	/**
	 * 낙찰현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/myboxNakchal")
	public String myboxNakchal(HttpServletRequest request, Model model) {

		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");

		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("mpNum", mpNum);
		paramMap.setParameter("noPage","Y");
		model.addAttribute("bidList", analysisMngService.getAnalysisSuccessBidStatusList(paramMap));
		
		paramMap.setParameter("bidTotalPrice",analysisMngService.getAnalysisSuccessBidStatusListTotalPrice(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "/front/bidding/myBidNakchalList");
	}
	
	/**
	 * 내서류함 > 제시가결과
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/resultFirst")
	public String myBidResultFirst(HttpServletRequest request, Model model) {

		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		
		Integer mpNum = frontUser.getInteger("mpNum");

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 검색 타입별 날짜 설정
		if (StringUtils.isEmpty(paramMap.getString("searchTimeType"))) {
			paramMap.setParameter("searchTimeType", "closeBidTime");
		}
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))
				|| StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			
			Calendar calendar = Calendar.getInstance();

			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));

			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
		
		// 사용자 설정
		paramMap.setParameter("mbUserNum", mpNum);
		
		// 등급이 없을 경우 세팅
		paramMap.setParameter("position", 1);
		paramMap.setParameter("searchGrade", 1);
		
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
		/*List<String> chkReloadList = paramMap.getStringList("chkReload");
		if(chkReloadList!=null){
			paramMap.setParameter("chkReloadList",chkReloadList);
		}*/
		
		paramMap.setParameter("server_seq","4");
		
		//ResultDataList biddingList = myBoxService.getMyBoxSuccessBidList(paramMap);
		ResultDataList biddingList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		
		// 총 개수 조회
		//int biddingListTotalCount = myBoxService.getMyBoxSuccessBidListTotalCount(paramMap);
		
		// 총 개수 조회
		paramMap.put("countYN", "Y"); 
		ResultDataList countList = new ResultDataList();
		countList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		int totalCount = countList.size();
		
		// 총 개수 설정
		//paginationInfo.setTotalRecordCount(biddingListTotalCount);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("successBidList", biddingList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		// 검색 시간 타입 목록
		model.addAttribute("searchTimeTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST);
		// 검색 시간 주기 목록
		model.addAttribute("searchTimePeriodList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);

		return processResultHelper.send(model, "/front/bidding/myBidResultFirstList");
	}
	
	/**
	 * 투찰 오류시 해결 방법
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/browser")
	public String browserErrorNoticePopup(HttpServletRequest request, Model model) {
		
		return processResultHelper.send(model, "/front/bidding/popup/browserErrorNoticePopup");
	}

	/**
	 * 투찰실 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/insert")
	public String insertMyBox(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		
		paramMap.setParameter("mbUserNum", frontUser.getInteger("mpNum"));
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			ResultDataMap result = myBoxService.insertMyBoxMultiple(paramMap);
			
			model.addAttribute("totalCount", result.getInteger("totalCount", 0)); // 총개수
			model.addAttribute("duplicationCount", result.getInteger("duplicationCount", 0)); // 중복 개수
			model.addAttribute("numberCount", result.getInteger("numberCount", 0)); // 등록 대상 개수
			model.addAttribute("resultCount", result.getInteger("resultCount", 0)); // 처리 개수
			
			// 리턴된 메시지가 있을 경우 메시지 설정
			if (StringUtils.isNotEmpty(result.getString("message"))) {
				processResultData.setMessage(result.getString("message"));
			}
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
	}
	/**
	 * 분석제시 가격 확인
	 * 
	 * @param request
	 * @param model
	 * @return
	*/ 
	/*@RequestMapping("/checkPrice")
	public String checkPrice(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			 myBoxService.checkPrice(paramMap);
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
	}*/
	
	
	/**
	 * 분석제시 가격 확인, 포인트 지급 추가
	 * 2021.09.13
	 * @param request
	 * @param model
	 * @return
	*/
	@RequestMapping("/checkPrice")
	public String checkPriceNew(HttpServletRequest request, Model model) {
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
		paramMap.setParameter("lid",frontUser.getString("mpId"));
		ProcessResultData processResultData = new ProcessResultData();
		DecimalFormat df = new DecimalFormat("###,###");
		
		ResultDataMap pointInfo = pointService.getPointInfo(paramMap);
		
		int tmi_tpoint = 0;
		int tmi_point = 0;
		String tmi_id = "";
		
		if(pointInfo!=null){
			tmi_id = pointInfo.getString("tmi_id");
			tmi_tpoint = pointInfo.getInteger("tmi_tpoint");
			tmi_point = pointInfo.getInteger("tmi_point");  
			paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트
		}
		
		String tpl_category = "분석금액";
		String tpl_point_send = "10";		
		int tpl_point_send_db = Integer.parseInt(tpl_point_send);
		tmi_tpoint = tmi_tpoint + tpl_point_send_db;
        tmi_point = tmi_point + tpl_point_send_db;
        
        paramMap.setParameter("tmi_tpoint",tmi_tpoint);
        paramMap.setParameter("tmi_point",tmi_point);
        paramMap.setParameter("tmi_id",tmi_id);
        paramMap.setParameter("tpl_txt",tpl_category + " " + df.format(tpl_point_send_db).toString() + "포인트");
    	paramMap.setParameter("tpl_point",tpl_point_send_db);
    	paramMap.setParameter("tpl_type","1"); //지급
    	paramMap.setParameter("tpl_state","2");
    	paramMap.setParameter("tpl_category",tpl_category);
		paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
		
		SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMdd");
		try {
				Calendar calendar = Calendar.getInstance();
				String toDate = DateFormatUtils.format(calendar, "yyyyMMdd");
				calendar.setTime(formatter.parse(toDate));
		
				Calendar calendar2 = Calendar.getInstance();
				calendar2.setTime(formatter.parse("20211101"));
		        
		        int result1 = calendar.compareTo(calendar2);

		        if(result1>=0){
		        	//2021-11-01 부터 시작
		        	if (pointService.insertPointList(paramMap)) {
		            	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		    		} else {
		    			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
		    			processResultData.setCallback(JavaScriptUtil.historyBack());
		    		}
		            
		            if (pointService.updatePointInfo2(paramMap)) {
		    			processResultData.setMessage("포인트지급이 완료되었습니다.");
		    		} else {
		    			processResultData.setMessage("포인트지급이 실패하였습니다.");
		    		}
		        }
		        
		        //금액 확인시간
		        //hojin
		        myBoxService.checkPrice(paramMap);
		} catch (ParseException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		//hojin
		//model.addAttribute("tester", "hojin");
		
        return processResultHelper.send(model, processResultData);
	}
	 
	/**
	 * 유료회원 분석금액 산출
	 * 2017.03.14
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/autoAlphaB")
	public String autoAlphaB(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			//===============================================================
			//1) 공고 상세정보
			//===============================================================
			ResultDataList announcementList = analysisMngService.getMyboxNoticeBase(paramMap);
			for(ResultDataMap tempNotice : announcementList){
				String NoticeOrgan = tempNotice.getString("noticeOrgan");
				Double basePrice = tempNotice.getDouble("basePrice");
				Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
				
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
				inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime"));
				
				//추정가격 확인(10억이상인지)
				inputMap.setParameter("largeYn","N");
				inputMap.setParameter("case_code","A");
				if(1000000000<=tempNotice.getDouble("assumPrice")){
					inputMap.setParameter("largeYn","Y");
				}
				
				//공고 사정율 검색조건으로 전달
				inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
				inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
				inputMap.setParameter("NoticeOrgan",NoticeOrgan);
				inputMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
				inputMap.setParameter("localName",tempNotice.getString("localName")); //지역
				
				//===============================================================
				//2) 업체정보 조회
				//===============================================================
				
				ResultDataList tempPriceList = new ResultDataList();
				ResultDataList tempVipList = new ResultDataList();
				
				//===============================================================
				//3) 분석금액 산출
				//===============================================================
				
				//3-1) 관내공고 방법...보류
				
				//3-2) vip 통계 방법
				//한국전력공사 - 발주처별 통계 사용
				if("3".equals(tempNotice.getString("noticeOrgan"))){
					inputMap.setParameter("code","O");
					inputMap.setParameter("case_code","O");
					
					//vip 사정율, 제시금액
					tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
				}
				
				//3-3)복수예가 사용방법
				//Vip 결과 4개선택값으로 재정렬
				ResultDataList totalResultList = new ResultDataList(); //4개씩 재정렬
				ResultDataMap calDataMap = new ResultDataMap();
				if("7".equals(NoticeOrgan)||"11".equals(NoticeOrgan)||"12".equals(NoticeOrgan)){
					//예가결과 > 예비가격,사정율 List
					//복수예가 정보 조회
					List<Double> previewPrice = new ArrayList<Double>();
					List<Double> previewRateList = new ArrayList<Double>();
					paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
					ResultDataMap tempPrePrice = announcementService.getPrePrice(paramMap);
			        for (int i = 1; i <= 15; i++) {
						if (tempPrePrice != null && (tempPrePrice.get("price" + i) != null)) {
							previewPrice.add(tempPrePrice.getDouble("price" + i));
							previewRateList.add(tempPrePrice.getDouble("percentage" + i));
						}
			        }
			        
			        paramMap.setParameter("previewPrice",previewPrice); 
			        paramMap.setParameter("previewRate",previewRateList);
			        
					//2) 1365 복수예가 조회
					paramMap.setParameter("applyCount","15");
					paramMap.setParameter("selectCount","4");
					paramMap.setParameter("calType","ceil");
					paramMap.setParameter("Rrandom","Y");
					paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
					paramMap.setParameter("userLowLimit",tempNotice.getDouble("perLowLimit")); //사정율하한
					paramMap.setParameter("userHighLimit",tempNotice.getDouble("perHighLimit")); //사정율상한
					
					basePrice = tempNotice.getDouble("basePrice");
					noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
					
					paramMap.setParameter("basePrice",basePrice);
					paramMap.setParameter("noticeLowLimit",noticeLowLimit);
					calDataMap = announcementService.getCalculateResult(paramMap);
					
					inputMap.setParameter("case_code","PP");
					
					//예가사용 vip 사정율, 제시금액
					tempPriceList = analysisMngService.getTempVipCaseList(inputMap);
					
					if(tempPriceList!=null){
						ResultDataList tempResultList = new ResultDataList();
						ResultDataMap tempResult = new ResultDataMap();
						
						for (int k = 0; k < tempPriceList.size(); k++) {
							int z = k%4;
							
							ResultDataMap tempPrice = tempPriceList.get(k);
							
							tempResult = new ResultDataMap();
							tempResult.put("rownum",tempPrice.getInteger("rownum"));
							tempResult.put("base",tempPrice.getInteger("base"));
							tempResult.put("cnt",tempPrice.getInteger("cnt"));
							tempResult.put("step",tempPrice.getString("step"));
							
							tempResultList.add(tempResult);
							
							if(z==3){
								ResultDataMap tempResultMap = new ResultDataMap();
								tempResultMap.put("result", tempResultList);
								totalResultList.add(tempResultMap);
								tempResultList = new ResultDataList(); 
							}
						}
					}//end if VIP 결과 재정렬
				}else{
					//3-2) vip 통계 방법
					//추정가격 10억이상 자동금액,2017-01-17
					if("Y".equals(inputMap.getParameter("largeYn"))){
						//10억이상 자동금액
						tempPriceList.addAll(analysisMngService.getAnalyzeLarge(inputMap));
						inputMap.setParameter("case_code","L");
					}else{
						// start >> *** 2016.11.18 vip 결과 병합해서 새로운값 생성 ***
						inputMap.setParameter("param_step","step1"); 
						tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step1, 새로운 값(2016.11.18)
						tempPriceList.addAll(tempVipList);
						inputMap.setParameter("param_step","step2"); 
						tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step2, 새로운 값(2016.11.18)
						tempPriceList.addAll(tempVipList);
						inputMap.setParameter("param_step","step3"); 
						tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step3, 새로운 값(2016.11.18)
						tempPriceList.addAll(tempVipList);
						inputMap.setParameter("param_step","step4"); 
						tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step4, 새로운 값(2016.11.18)
						tempPriceList.addAll(tempVipList);
						// end >> *** 2016.11.18 vip 결과 병합해서 새로운값 생성 ***
						
						//vip 사정율, 제시금액
						if(!"3".equals(tempNotice.getString("noticeOrgan"))){
							tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
						}
					}//end else
				}
				
				
				
				//===============================================================
				//4)업체별로 자동금액 확인해서 중복안되도록 저장 처리
				//===============================================================
				ResultDataMap tempComp = new ResultDataMap();
				ParamMap updateParamMap = new ParamMap();
				
				updateParamMap.setParameter("mbNum",paramMap.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
				ResultDataList myboxMemberList = null; //(알파비기준)등록된 제시금액 조회
				
				//4-1)중복확인:공고기준 등록된 금액,사정율 조회하기
				myboxList = analysisMngService.getAnalysisAnnouncementMyBoxList2(inputMap,basePrice,noticeLowLimit);
				
				//4-2)중복확인:자동금액 3일전~현재까지 등록된 금액,사정율 조회하기
				myboxMemberList = analysisMngService.getMyBoxMemberList2(basePrice,noticeLowLimit);
				
				//===============================================================
				//5) 제시금액 찾기
				//===============================================================
				if("7".equals(NoticeOrgan)||"11".equals(NoticeOrgan)||"12".equals(NoticeOrgan)){
					//예가기준 선택값 확인
					if(totalResultList!=null){
						loops:
						for (int i = 0; i < totalResultList.size(); i++) {
							ResultDataMap tempResultMap = totalResultList.get(i);
							ResultDataList tempResultList = (ResultDataList)tempResultMap.get("result");
							
							int[] preArray = new int[4]; 
							String vip_detail = "";
							for (int j = 0; j < tempResultList.size(); j++) {
								ResultDataMap resultDataMap  = tempResultList.get(j);
								preArray[j] = resultDataMap.getInteger("base");
								vip_detail += resultDataMap.getInteger("rownum")+","+resultDataMap.getInteger("cnt")+","
										+ resultDataMap.getInteger("base")+","+resultDataMap.getString("step");
								
								if(j<tempResultList.size()-1){
									vip_detail += "^";
								}
							}
							
							Arrays.sort(preArray);  //정렬처리
							
							//1365결과 비교....
							ResultDataList previewResultList = (ResultDataList) calDataMap.get("previewResultList");
							for (int m = 0; m < previewResultList.size(); m++) {
								
								ResultDataMap preivewResult = previewResultList.get(m);
								int[] number = (int[]) preivewResult.get("number");
								
								String compareYn = "";
								for (int j = 0; j < number.length; j++) {
									if((number[j]+1)==preArray[j]) compareYn += "Y";
									else compareYn += "N";
								}
								
								//4자리수 값이 동일한 경우 찾기
								if(compareYn.equals("YYYY")){
									String mbPercent = preivewResult.getString("previewRate");
									Long mbPrice = (Long) preivewResult.get("previewPrice");
									String overlap="N";//중복확인(중복되면 Y 로 변경)
									
									loopif :
									if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
										//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
										float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.00494);
										float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.00494);
										
										//공고기준 중복금액 확인
										if(myboxList!=null){
											for(ResultDataMap mybox : myboxList){
												String confirmRate = "";
												confirmRate = mybox.getString("confirmRate");
												
												if(StringUtils.isNotBlank(confirmRate)){
												    float tempPercent = Float.parseFloat(confirmRate);
													if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
														    overlap="Y";
															break loopif;
													}
												}
											}
										}
										
										//회원사기준 중복금액 확인
										if(myboxMemberList!=null){
											for(ResultDataMap mybox : myboxMemberList){
												String confirmRate = "";
												confirmRate = mybox.getString("confirmRate");
												
												if(StringUtils.isNotBlank(confirmRate)){
												    float tempPercent = Float.parseFloat(confirmRate);
													if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
														    overlap="Y";
															break ;
													}//end if
												}//end if
											}//end if
										}//end if
									}//end if : loopif
									
									if(overlap.equals("N")){
										//100원 절삭
										String tempStr = String.valueOf(mbPrice);
										if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
											if("1".equals(tempComp.getString("cutConfigType"))){
												tempStr = tempStr.substring(0, tempStr.length()-1);
												tempStr = tempStr.concat("0");
											}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
												tempStr = tempStr.substring(0, tempStr.length()-2);
												tempStr = tempStr.concat("00");
											}else if("4".equals(tempComp.getString("cutConfigType"))){
												tempStr = tempStr.substring(0, tempStr.length()-3);
												tempStr = tempStr.concat("000");
											}
										}else{
											tempStr = tempStr.substring(0, tempStr.length()-2);
											tempStr = tempStr.concat("00");
										}
										updateParamMap.put("mbPrice", tempStr);
										updateParamMap.put("confirmRate", mbPercent);
										updateParamMap.put("auto", "Y");
										updateParamMap.put("case_code", inputMap.getString("case_code"));
										updateParamMap.put("step", "1");
										updateParamMap.put("vip_idx", i);
										
										//선택 상세정보 저장 필요함
										updateParamMap.put("vip_detail", vip_detail); //vip 선택 정보 문자열
										
										break loops;
									}
								}
							}
						}//end for(totalResultList)
					}//end if(totalResultList)
				}else{
					if(tempPriceList!=null){
						for (int i = 0; i < tempPriceList.size(); i++) {
							ResultDataMap tempPrice = tempPriceList.get(i);
							String mbPercent = tempPrice.getString("average2");
							Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loop:
							if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
								//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
								float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.00494);
								float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.00494);
								
								if(myboxList!=null){
									for(ResultDataMap mybox : myboxList){
										String confirmRate = "";
										confirmRate = mybox.getString("confirmRate");
										
										if(StringUtils.isNotBlank(confirmRate)){
										    float tempPercent = Float.parseFloat(confirmRate);
											if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
												    overlap="Y";
													break loop;
											}//end if
										}//end if
									}//end for
								}//end if
								
								//알파비기준 중복금액 확인
								if(myboxMemberList!=null){
									for(ResultDataMap mybox : myboxMemberList){
										String confirmRate = "";
										confirmRate = mybox.getString("confirmRate");
										
										if(StringUtils.isNotBlank(confirmRate)){
										    float tempPercent = Float.parseFloat(confirmRate);
											if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
												    overlap="Y";
													break ;
											}//end if
										}//end if
									}//end for
								}//end if
								
							}//end if:loop
							
							if(overlap.equals("N") && mbPrice > 0){
								//100원 절삭
								String tempStr = String.valueOf(mbPrice);
								
								if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
									if("1".equals(tempComp.getString("cutConfigType"))){
										tempStr = tempStr.substring(0, tempStr.length()-1);
										tempStr = tempStr.concat("0");
									}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
										tempStr = tempStr.substring(0, tempStr.length()-2);
										tempStr = tempStr.concat("00");
									}else if("4".equals(tempComp.getString("cutConfigType"))){
										tempStr = tempStr.substring(0, tempStr.length()-3);
										tempStr = tempStr.concat("000");
									}
								}else{
									tempStr = tempStr.substring(0, tempStr.length()-2);
									tempStr = tempStr.concat("00");
								}
								
								updateParamMap.put("mbPrice", tempStr);
								updateParamMap.put("confirmRate", mbPercent);
								updateParamMap.put("step", tempPrice.getString("step"));
								updateParamMap.put("auto", "Y");
								updateParamMap.put("case_code", inputMap.getString("case_code"));
								updateParamMap.put("vip_idx", i);
								updateParamMap.put("step_idx", tempPrice.getInteger("rownum")); //step별 위치
								
								break;
							}
							
						}//end for
					}//end if,제시금액찾기
				}
				
				
				//5-1)제시금액 부족한 경우 예외처리(산출된 사정률 변경처리해서 값 생성시킴)
				if(updateParamMap.get("confirmRate") == null || updateParamMap.get("confirmRate").equals("")){
					ArrayList<Float> resultList = new ArrayList<Float>();
					if(tempPriceList!=null){
						for (int i = 0; i < tempPriceList.size(); i++) {
							ResultDataMap tempPrice = tempPriceList.get(i);
							Float mbPercent = tempPrice.getFloat("average2");
							resultList.add(Float.parseFloat(String.format("%.4f",mbPercent-0.01)));
							resultList.add(Float.parseFloat(String.format("%.4f",mbPercent-0.02)));
						}//end for
					}//end if
					
					if(resultList!=null){
						for(Float tempPrice : resultList){
							String mbPercent = String.valueOf(tempPrice);
							Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loop2:
							if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
								//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
								float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.00494);
								float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.00494);
								
								if(myboxList!=null){
									for(ResultDataMap mybox : myboxList){
										String confirmRate = "";
										confirmRate = mybox.getString("confirmRate");
										
										if(StringUtils.isNotBlank(confirmRate)){
										    float tempPercent = Float.parseFloat(confirmRate);
											if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
												    overlap="Y";
													break loop2;
											}//end if
										}//end if
									}//end for
								}//end if
								
								//회원사기준 중복금액 확인
								if(myboxMemberList!=null){
									for(ResultDataMap mybox : myboxMemberList){
										String confirmRate = "";
										confirmRate = mybox.getString("confirmRate");
										
										if(StringUtils.isNotBlank(confirmRate)){
										    float tempPercent = Float.parseFloat(confirmRate);
											if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
												    overlap="Y";
													break ;
											}//end if
										}//end if
									}//end if
								}//end if
								
							}//end if:loop
							
							if(overlap.equals("N") && mbPrice > 0){
								//100원 절삭
								String tempStr = String.valueOf(mbPrice);
								
								if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
									if("1".equals(tempComp.getString("cutConfigType"))){
										tempStr = tempStr.substring(0, tempStr.length()-1);
										tempStr = tempStr.concat("0");
									}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
										tempStr = tempStr.substring(0, tempStr.length()-2);
										tempStr = tempStr.concat("00");
									}else if("4".equals(tempComp.getString("cutConfigType"))){
										tempStr = tempStr.substring(0, tempStr.length()-3);
										tempStr = tempStr.concat("000");
									}
								}else{
									tempStr = tempStr.substring(0, tempStr.length()-2);
									tempStr = tempStr.concat("00");
								}
								
								updateParamMap.put("mbPrice", tempStr);
								updateParamMap.put("confirmRate", mbPercent);
								updateParamMap.put("step", "");
								updateParamMap.put("auto", "Y");
								updateParamMap.put("case_code", inputMap.getString("case_code"));
								updateParamMap.put("vip_idx", "");
								updateParamMap.put("step_idx", ""); //step별 위치
								
								break;
							}
							
						}//end for
					}//end if,제시금액 소수점 둘째짜리 변경
				}//end if
				
				Calendar calendar = Calendar.getInstance();
				updateParamMap.setParameter("nowDt", DateFormatUtils.format(calendar, "yyyy-MM-dd hh:mm:ss")); //입력일자
//				updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
				
				try {
					if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
						analysisMngService.updateMyBoxVipReal(updateParamMap);
						myBoxService.checkPrice(paramMap);
					}else{
						updateParamMap.put("run_code", "AR");
						analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
					}
				} catch (Exception e) {
					updateParamMap.put("run_code", "AR");
					analysisMngService.insertMyBoxVipErr(updateParamMap);
				}
				
			}//end for (공고정보)
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 분석제시 가격 확인
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/mbResult")
	public String mbResult(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			 myBoxService.updateMbResult(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 이벤트 > 응모권 생성
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/mbEvent")
	public String mbEvent(HttpServletRequest request, Model model) {
		
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
		ParamMap paramMap = getParamMap(request);
			
		Calendar calendar = Calendar.getInstance();

		paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		
		paramMap.setParameter("mbUserNum",mpNum);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		//3일전(주말제외) 데이터 조회
		int tempInt = 0;
		int runInt = 3; //체크날짜수 1/11:0, 1/12:1, 1/13:2
		if(CommonUtil.getStartTime("2016-01-11").equals(CommonUtil.getStartTime(startTimeInfo))){
			runInt = 0;
			processResultData.setMessage("2016.01.11 개찰마감일로 부터 3일까지 응모권이 발급됩니다.");
		}else if(CommonUtil.getStartTime("2016-01-12").equals(CommonUtil.getStartTime(startTimeInfo))){
			runInt = 1;
		}else if(CommonUtil.getStartTime("2016-01-13").equals(CommonUtil.getStartTime(startTimeInfo))){
			runInt = 2;
		}
		
		String[] tempArray = new String[runInt];
		String[] altHoliday = new String[] {"2016-02-08", "2016-02-09", "2016-02-10"}; 
				
		while(tempInt<runInt){
			calendar.add(Calendar.DATE, -1);
			String tempDate = DateFormatUtils.format(calendar, Constants.DATE_FORMAT);
			
			if(!(calendar.get(Calendar.DAY_OF_WEEK)==Calendar.SUNDAY) && !(calendar.get(Calendar.DAY_OF_WEEK)==Calendar.SATURDAY)){
				//공휴일이 아니면 포함시킴
				if(!Arrays.asList(altHoliday).contains(tempDate)){
					tempArray[tempInt++] = tempDate;
				}; 
			}
		}
		
		//종료일 예외처리
		if(CommonUtil.getStartTime("2016-02-15").equals(CommonUtil.getStartTime(startTimeInfo))){
			runInt = 2;
			tempArray = new String[] {"2016-02-11", "2016-02-12"}; 
		}else if(CommonUtil.getStartTime("2016-02-17").equals(CommonUtil.getStartTime(startTimeInfo))){
			runInt = 1;
			tempArray = new String[] {"2016-02-12"}; 
		}
		
		for (int i = 0; i < tempArray.length; i++) {
			paramMap.setParameter("startTimeInfo", tempArray[i]);

			startTimeInfo = paramMap.getParameter("startTimeInfo");
			
			// 시간 설정
			paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
			paramMap.setParameter("endTime", CommonUtil.getEndTime(startTimeInfo));
			
			// 투찰대상개수 조회
			int biddingListTotalCount1 = 0;
			ResultDataMap biddingListTotalMap = myBoxService.getMyBoxAnalysisNoticeCountByDaily1(paramMap);
			if(biddingListTotalMap!=null){
				biddingListTotalCount1 = biddingListTotalMap.getInteger("analysisCount");
			}
			// 투찰실행개수 조회
			int biddingListTotalCount2 = myBoxService.getMyBoxAnalysisNoticeCountByDaily2(paramMap);
			
			//투찰율 확인
			Float analysisCount = (float) 0;
			if(biddingListTotalCount1>0){
				analysisCount = (float) ((biddingListTotalCount2/biddingListTotalCount1)*100);
			}
			
			//응모권지급
			if(analysisCount>=100){
				paramMap.setParameter("analysisCount","100");
				myBoxService.eventInsert(paramMap);
				processResultData.setMessage("입찰공고 제시금액 100% 이행! 응모권이 발급되었습니다.");
			}else{
				processResultData.setMessage("입찰공고 제시금액 100% 이행시 응모권이 발급됩니다.");
			}
		}
		
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 사용자 > 이벤트 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"event","eventPoint"})
	public String event(HttpServletRequest request, Model model) {
		String action = request.getRequestURI() ;
		String jspPath = "/front/bidding/myEvent2021";
		String sec = "";
		
		if(StringUtils.equals("/mybox/eventPoint.do" , action)){
			jspPath = "/front/bidding/myEventPoint";
			sec = "point";
		}

		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		
		Integer mpNum = frontUser.getInteger("mpNum");
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 사용자 설정
		paramMap.setParameter("mbUserNum", mpNum);
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		ResultDataMap eventMap = myBoxService.getEventUserTrxCount(paramMap,sec);
		
		// 응모권 수량 정보
		model.addAttribute("eventMap", eventMap);
		
		// 응모권 사용 횟수(1일 10장 제한)
		int useCouponCnt = myBoxService.getEventUserTrxCount2(paramMap);
		
		// 응모권 수량 정보
		model.addAttribute("useCouponCnt", useCouponCnt);
		
		//당첨 정보
		ResultDataList eventWinList = myBoxService.getEventWinList(paramMap,sec);
		model.addAttribute("eventWinList", eventWinList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, jspPath);
		
	}
	
	@RequestMapping("/testEventRun")
	public void testEventRun(HttpServletRequest request) {
		ResultDataList mstList = myBoxService.getEventMst(null,"");
		ArrayList<Integer> dataList1 = new ArrayList<Integer>(); //룰렛정보입력
		
		int k = 0;
		for (ResultDataMap resultDataMap : mstList) {
			int ea = resultDataMap.getInteger("giveEa")-resultDataMap.getInteger("winEa");
			
			if(ea>0){
				for (int i = 0; i < ea; i++) {
					dataList1.add(resultDataMap.getInteger("realAngle"));
				}
			}
		}
		
		Collections.shuffle(dataList1); 
	}
	
	/**
	 * 사용자 > 룰렛 랜덤값 
	 * 2021.10.26 주식
	 * @param request
	 * @param model
	 * @return
	 */
	@SuppressWarnings("null")
	@RequestMapping(value={"/runEvent","/runEventPoint"})
	public String runEvent(HttpServletRequest request, Model model) {
		String action = request.getRequestURI() ;
		String sec = "";
		int rank=0; //우선순위 적용시(투찰응모권:5)
		int notRank=7; //특정순위 이후로 상품 적용시(투찰응모권:5등이후로 셋팅||포인트응모권:7등 이후로 셋팅,상품중복없슴:0)
		
		if(StringUtils.equals("/mybox/runEventPoint.json" , action)){
			sec = "point";
		}
		
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 사용자 설정
		paramMap.setParameter("mbUserNum", mpNum);
		
		/************************************************************************************************
		 * 데이터 처리
		 * 1) 순위에 있는 당첨자 중복안되도록 5등이후로 랜덤처리
		 * 2) 상품 수량 확인- 수량있는 상품만 경품대상으로.
		 ************************************************************************************************/
		//1) 당첨가능 상품정보
		ResultDataList mstList = myBoxService.getEventMst(paramMap,sec);
		//int[] setArray = new int[mstList.size()];
		ArrayList<Integer> dataList1 = new ArrayList<Integer>(); //룰렛정보입력
		
		int k = 0;
		for (ResultDataMap resultDataMap : mstList) {
			int ea = resultDataMap.getInteger("giveEa")-resultDataMap.getInteger("winEa");
			
			if(ea>0){
				//setArray[k++] = resultDataMap.getInteger("realAngle");
				/*for (int i = 0; i < ea; i++) {
					dataList1.add(resultDataMap.getInteger("realAngle"));
				}*/
				dataList1.add(resultDataMap.getInteger("realAngle"));
			}
		}
		
		//예외) 우선순위 업체 - 상품정보 다시 setting, 설정된 상품 반드시 있어야함.
		/*if(StringUtils.isNotEmpty(paramMap.getParameter("temp_data"))){
			String[] tempData = paramMap.getParameter("temp_data").split(",");
			
			for(int i=0; i<tempData.length; i++){
				String tempNum = tempData[i].split(":")[0]; //회원고유번호
				String tempIdx = tempData[i].split(":")[1]; //순위
				
				//우선순위 회원사 응모권 1개 남았을때 당첨시킴.
				ResultDataMap couponMap = myBoxService.getEventUserTrxCount(paramMap,sec);
				int couponCnt = 0;
				if(couponMap!=null){
					couponCnt = couponMap.getInteger("coupon");
				}
					
				if(couponCnt==1&&tempNum.equals(mpNum.toString())){
					k = 0;
					setArray = new int[mstList.size()];
					for (ResultDataMap resultDataMap : mstList) {
						int ea = resultDataMap.getInteger("giveEa")-resultDataMap.getInteger("winEa");
						
						if(ea>0){
							//우선순위인 경우 셋팅
							if(Integer.parseInt(tempIdx)==rank){
								if(resultDataMap.getInteger("keyIdx")<rank){
									setArray[k++] = resultDataMap.getInteger("realAngle");
								}
							}else{
								//상품 결정된 경우
								if(resultDataMap.getInteger("keyIdx")==Integer.parseInt(tempIdx)){
									setArray[k++] = resultDataMap.getInteger("realAngle");
									break;
								}
							}
							
						}
					}
					
					break;
				}else{
					//우선순위 아닌경우(jsp설정값 없어야함)
					k = 0;
					setArray = new int[mstList.size()];
					for (ResultDataMap resultDataMap : mstList) {
						int ea = resultDataMap.getInteger("giveEa")-resultDataMap.getInteger("winEa");
						
						if(ea>0){
							if(resultDataMap.getInteger("keyIdx")>=notRank){
								setArray[k++] = resultDataMap.getInteger("realAngle");
							}
						}
					}
				}
			}
		}*/
		
		//2) 당첨결과 있는지 확인sec
		paramMap.setParameter("notRank",notRank);
		int winCnt = myBoxService.getEventUserTrx3(paramMap,sec);
//		if(winCnt>0){
//			//5등 이후로 상품 조회 랜덤처리
//			paramMap.setParameter("setEvent","Y");
//			ResultDataList mstList5 = myBoxService.getEventMst(paramMap,sec);
//			setArray = new int[mstList5.size()]; //상품 배열 초기화
//			int n = 0;
//			for (ResultDataMap resultDataMap : mstList5) {
//				int ea = resultDataMap.getInteger("giveEa")-resultDataMap.getInteger("winEa");
//				
//				if(ea>0){
//					setArray[n++] = resultDataMap.getInteger("realAngle");
//				}
//			}
//		}
		
		/*if(winCnt>0){
			//상품정보 초기화
			//우선순위 아닌경우(jsp설정값 없어야함)
			k = 0;
			setArray = new int[mstList.size()];
			for (ResultDataMap resultDataMap : mstList) {
				int ea = resultDataMap.getInteger("giveEa")-resultDataMap.getInteger("winEa");
				
				if(ea>0){
					if(resultDataMap.getInteger("keyIdx")>=notRank){
						setArray[k++] = resultDataMap.getInteger("realAngle");
					}
				}
			}
		}*/
		
		/*int noZero = 0;
		for (int i = 0; i < setArray.length; i++) {
			if(setArray[i]>0) noZero++;
		}
		
		int i=noZero; 
		int temp = 115; //맨마지막 좌표(꽝)
		
		//경품 1개 예외처리
		if(i==1){
			temp=setArray[0];
		}
		
		//경품 1개 이상
		while(1<=--i){
			int j=(int) Math.floor(Math.random()*(i+1));
			temp=setArray[j]; setArray[j]=setArray[i]; setArray[i]=temp;
		}*/
		
		ProcessResultData processResultData = new ProcessResultData();
		int temp = 0; //룰렛좌표
		if(winCnt>0){
			processResultData.setMessage("응모권이 부족합니다.");
		}else{
			Collections.shuffle(dataList1); 
			temp = dataList1.get(0);
		}
		
		//dev test
		if(paramMap.getParameter("devSetValue")!=null){
			temp = paramMap.getInteger("devSetValue");
		}
		
		model.addAttribute("setArray",temp);

        processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
		
	}
	
	/**
	 * 사용자 > 룰렛 랜덤값 (2021.10.05)
	 * @param request
	 * @param model
	 * @return
	 */
	@SuppressWarnings("null")
	@RequestMapping("/runEventPoint2")
	public String runEventPoint2(HttpServletRequest request, Model model) {
		Calendar today = Calendar.getInstance(); 
		int weekToday = today.get(Calendar.WEEK_OF_MONTH);
		
		String action = request.getRequestURI() ;
		String sec = "point";
		
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
		
		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		// 사용자 설정
		paramMap.setParameter("mbUserNum", mpNum);
		
		/************************************************************************************************
		 * 데이터 처리
		 * 1) 월 50만원 한도
		 * 2) 5만원 - 월1번, 기프티콘(2만5천) - 월2번 , 1만원 - 월3번, 5천 - 1주에 1번, 1천 - 하루 10번
		 ************************************************************************************************/
		//1) 월 50만원 한도
		int winAmt = myBoxService.getEventUserTrxPointAmt(paramMap);
		//상품정보
		ResultDataList mstList = myBoxService.getEventMst(paramMap,sec);
		
		// 1일 당첨건수 확인
		paramMap.setParameter("useSucCnt","Y");
		int useSucCnt = myBoxService.getEventUserTrxCount2(paramMap);
		
		ArrayList<Integer> dataList1 = new ArrayList<Integer>(); //룰렛정보입력
		if(winAmt<500000){
			//회원사별 1일 당첨건수 제한
			if(useSucCnt==0 || mpNum == 3766){
				//월간상품
				ResultDataList mstListM = myBoxService.getEventMstM(paramMap,sec);
				//주간상품
				ResultDataList mstListW = myBoxService.getEventMstW(paramMap,sec);
				//매일상품
				ResultDataList mstListD = myBoxService.getEventMstD(paramMap,sec);
				boolean perWin = false;
				
				//상품정보
				for (ResultDataMap resultDataMap2 : mstList) {
					int keyIdx = resultDataMap2.getInteger("keyIdx");
					int giveEa = resultDataMap2.getInteger("giveEa");
					
					//월간상품
					if(mstListM.size()==0 && "M".equals(resultDataMap2.getString("searchDt"))){
						dataList1.add(resultDataMap2.getInteger("realAngle"));
					}
					
					for (ResultDataMap resultDataMap : mstListM) {
						int ea = giveEa-resultDataMap.getInteger("cnt");
						
						if(keyIdx==resultDataMap.getInteger("eventIdx") && ea>0){
							dataList1.add(resultDataMap.getInteger("realAngle"));
						}
					}
					
					//주간상품
					if(mstListW.size()==0 && "W".equals(resultDataMap2.getString("searchDt"))){
						for (int i = 0; i < 6; i++) {
							dataList1.add(resultDataMap2.getInteger("realAngle"));
						}
					}
														
					for (ResultDataMap resultDataMap : mstListW) {
						int ea = giveEa-resultDataMap.getInteger("cnt");
						if(keyIdx==resultDataMap.getInteger("eventIdx") && ea>0){
							for (int i = 0; i < 6; i++) {
								dataList1.add(resultDataMap.getInteger("realAngle"));
							}
						}
					}
					
					//매일상품
					if(mstListD.size()==0 && "D".equals(resultDataMap2.getString("searchDt"))){
						for (int i = 0; i < 9; i++) {
							dataList1.add(resultDataMap2.getInteger("realAngle"));
						}
					}
					
					for (ResultDataMap resultDataMap : mstListD) {
						int ea = giveEa-resultDataMap.getInteger("cnt");
						if(keyIdx==resultDataMap.getInteger("eventIdx") && ea>0){
							for (int i = 0; i < 9; i++) {
								dataList1.add(resultDataMap.getInteger("realAngle"));
							}
						}
					}
					
					/*//월간상품, 1번
					perWin = isPercentWin(weekToday); //확률
					if(perWin){
						if(mstListM.size()==0 && "M".equals(resultDataMap2.getString("searchDt"))){
							dataList1.add(resultDataMap2.getInteger("realAngle"));
						}
						
						for (ResultDataMap resultDataMap : mstListM) {
							if(keyIdx==resultDataMap.getInteger("eventIdx") && giveEa < resultDataMap.getInteger("cnt")){
								dataList1.add(resultDataMap.getInteger("realAngle"));
							}
						}
					}
					
					//주간상품, 4번
					perWin = isPercentWin(20); //확률
					if(perWin){
						if(mstListW.size()==0 && "W".equals(resultDataMap2.getString("searchDt"))){
							dataList1.add(resultDataMap2.getInteger("realAngle"));
						}
						
						for (ResultDataMap resultDataMap : mstListW) {
							if(keyIdx==resultDataMap.getInteger("eventIdx") && giveEa < resultDataMap.getInteger("cnt")){
								dataList1.add(resultDataMap.getInteger("realAngle"));
							}
						}
					}
					
					//매일상품
					if(mstListD.size()==0 && "D".equals(resultDataMap2.getString("searchDt"))){
						dataList1.add(resultDataMap2.getInteger("realAngle"));
					}
					
					for (ResultDataMap resultDataMap : mstListD) {
						if(keyIdx==resultDataMap.getInteger("eventIdx") && giveEa < resultDataMap.getInteger("cnt")){
							dataList1.add(resultDataMap.getInteger("realAngle"));
						}
					}*/
				}//end for
			}//end if
		}
		
		//꽝
		for (int i = 0; i < 12; i++) {
			dataList1.add(25);
			dataList1.add(155);
			dataList1.add(295);
		}
								
		int temp = 0; //룰렛좌표
		Collections.shuffle(dataList1); 
		temp = dataList1.get(0);
		
		//dev test
		if(paramMap.getParameter("devSetValue")!=null){
			temp = paramMap.getInteger("devSetValue");
		}
		
		ProcessResultData processResultData = new ProcessResultData();
		model.addAttribute("setArray",temp);

        processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
		
	}
	

	/**
	 * 퍼센트 확률에 당첨여부 반환(1~99 %)
	 */
	public static boolean isPercentWin(int percentNum){
		boolean result = false;
		
		List<Integer> arrPick = getScopeList(1, 100);
		int pickNum = getRandom(1,100);								//백분율, 1 ~ 100개 숫자중 택1(이 숫자가 확률배열에 포함여부 체크)
		
		if( 0 < percentNum && percentNum < 100 ){
			Collections.shuffle(arrPick);
			
			for(int i = 1;i<=percentNum;i++) {
				if( arrPick.get(i-1) == pickNum ){
					result = true;
					break;
				}
			}
		} else if ( percentNum >= 100 ) {
			result = true;
		}
		
		return result;
	}
	
	/**
	 * 범위 숫자 리스트 반환
	 */
	public static List<Integer> getScopeList(int pstart, int pend){
		List<Integer> list = new ArrayList<Integer>();
		
		for(int i = pstart;i<=pend;i++) {
			list.add(i);
		}

		return list;
	}

	public static int getRandom(int p_start,int p_end){
		Random rnd = new Random();
		if(p_start >= p_end){
			return 0;
		}else{
			return rnd.nextInt(p_end-p_start+1)+p_start;
		}
	}
	
	/**
	 * 이벤트 > 응모권사용 등록
	 * 2021.10.26 => 주식룰렛
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/winEvent")
	public String winEvent(HttpServletRequest request, Model model) {
		//1.상품키정보, 쿠폰사용,당첨일,where mp_num, coupon_yn='N' limit 1
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("mbUserNum",mpNum);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		if(StringUtils.isNotEmpty(paramMap.getString("event_idx"))){
			//응모권사용 등록
			ResultDataMap eventMap = myBoxService.getEventUserTrx1(paramMap);
			paramMap.setParameter("user_idx",eventMap.getInteger("idx"));
			paramMap.setParameter("close_bid_dt", eventMap.getString("closeBidDt"));
			
			paramMap.setParameter("real_angle",paramMap.getString("event_idx"));
			paramMap.setParameter("mstCode","E");
			ResultDataMap eventMstMap = myBoxService.getEventMst2(paramMap);
			paramMap.setParameter("event_idx",eventMstMap.getInteger("keyIdx")); 
			model.addAttribute("giveaway",eventMstMap.getString("giveaway"));
			myBoxService.eventUpdate(paramMap);
			
			//상품 사용 개수 등록
			myBoxService.eventMstUpdate(paramMap);
			/*	
			//=====================================================================
			//5,6,행운상 포인트 적립처리
			int send_point = 0;
			String tpl_txt = "";
			if(paramMap.getParameter("event_idx").equals("5")){
				send_point = 10000;
				tpl_txt = "경품당첨 10,000 포인트";
			}else if(paramMap.getParameter("event_idx").equals("6")){
				send_point = 5000;
				tpl_txt = "경품당첨 5,000 포인트";
			}else if(paramMap.getParameter("event_idx").equals("7")||paramMap.getParameter("event_idx").equals("8")||paramMap.getParameter("event_idx").equals("9")){
				send_point = 1000;
				tpl_txt = "경품당첨 1,000 포인트";
			}else if(paramMap.getParameter("event_idx").equals("10")||paramMap.getParameter("event_idx").equals("11")||paramMap.getParameter("event_idx").equals("12")){
				send_point = 1000;
				tpl_txt = "경품당첨 1,000 포인트";
			}
			
			if(send_point>0){
				ParamMap pointMap = new ParamMap();
				pointMap.setParameter("tpl_category","경품당첨");
				pointMap.setParameter("mpNum",mpNum);
				ResultDataMap resultPoint = pointService.select_tb_bidmember_info(pointMap);
				
				int tmiTpoint = 0;
				int tmiPoint = 0;
				String tmi_id = "";
				
				if(resultPoint!=null){
					tmiTpoint = resultPoint.getInteger("tmi_tpoint");
					tmiPoint = resultPoint.getInteger("tmi_point");
					tmi_id = resultPoint.getString("tmi_id");
					pointMap.setParameter("tmi_prePoint",tmiPoint); //변경전 포인트 (2021.09.02)
				}
				
            	tmiTpoint = tmiTpoint + send_point;
            	tmiPoint = tmiPoint + send_point;
                
            	pointMap.setParameter("tmi_tpoint",tmiTpoint);
            	pointMap.setParameter("tmi_point",tmiPoint);
            	
                if(!pointService.updatePointInfo2(pointMap)){
                	logger.error("event-updatePointInfo2(error):"+pointMap);
                }

                //포인트insert
                pointMap.setParameter("tmi_id",tmi_id);
                pointMap.setParameter("tpl_txt",tpl_txt);
                pointMap.setParameter("tpl_point",send_point);
                pointMap.setParameter("tpl_type","1");
                pointMap.setParameter("tpl_type2","");
                pointMap.setParameter("tpl_state","2");
                pointMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
                pointMap.setParameter("tpl_etc",paramMap.getParameter("close_bid_dt")); //개찰마감일
                
                if(!pointService.insertPointList(pointMap)){
                	logger.error("event-insertPointList(error):"+pointMap);
                }
		         
			}*/
		}
		
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 포인트 응모권 당첨등록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/winEventPoint")
	public String winEventPoint(HttpServletRequest request, Model model) {
		//1.상품키정보, 쿠폰사용,당첨일,where mp_num, coupon_yn='N' limit 1
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("mbUserNum",mpNum);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		if(StringUtils.isNotEmpty(paramMap.getString("event_idx"))){
			//응모권사용 등록
			ResultDataMap eventMap = myBoxService.getEventPointTrx1(paramMap);
			paramMap.setParameter("user_idx",eventMap.getInteger("idx"));
			
			if("25,155,295".indexOf(paramMap.getString("event_idx"))>-1){
				//꽝
				paramMap.setParameter("real_angle","0");
			}else{
				paramMap.setParameter("real_angle",paramMap.getString("event_idx"));
			}
			
			paramMap.setParameter("mstCode","P");
			ResultDataMap eventMstMap = myBoxService.getEventMst2(paramMap);
			paramMap.setParameter("event_idx",eventMstMap.getInteger("keyIdx"));
			model.addAttribute("giveaway",eventMstMap.getString("giveaway"));
			myBoxService.eventPointUpdate(paramMap);
			
			//상품 사용 개수 등록
			myBoxService.eventMstUpdate(paramMap);
		}
		
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 룰렛메뉴, 2021.10.07
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/winEventPointR")
	public String winEventPointR(HttpServletRequest request, Model model) {
		//1.상품키정보, 쿠폰사용,당첨일,where mp_num, coupon_yn='N' limit 1
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("mbUserNum",mpNum);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		if(StringUtils.isNotEmpty(paramMap.getString("event_idx"))){
			//응모권사용 등록
			ResultDataMap eventMap = myBoxService.getEventPointTrx1(paramMap);
			paramMap.setParameter("user_idx",eventMap.getInteger("idx"));
			
			if("25,155,295".indexOf(paramMap.getString("event_idx"))>-1){
				//꽝
				paramMap.setParameter("real_angle","0");
			}else{
				paramMap.setParameter("real_angle",paramMap.getString("event_idx"));
			}
			
			paramMap.setParameter("mstCode","P");
			ResultDataMap eventMstMap = myBoxService.getEventMst2(paramMap);
			paramMap.setParameter("event_idx",eventMstMap.getInteger("keyIdx"));
			paramMap.setParameter("give_amt",eventMstMap.getInteger("giveAmt"));
			model.addAttribute("giveaway",eventMstMap.getString("giveaway"));
			myBoxService.eventPointUpdateR(paramMap);
			
			//상품 사용 개수 등록
			myBoxService.eventMstUpdate(paramMap);
			
			//포인트 당첨인 경우 포인트 데이터 update
			if(eventMstMap.getInteger("keyIdx")==4 || eventMstMap.getInteger("keyIdx")==5){
				ResultDataMap pointInfo = pointService.getPointInfo(paramMap);
				
				int tmi_point = 0;
				int tmi_spoint = 0;
				int tmi_tpoint = 0;
				
				if(pointInfo!=null){
					tmi_tpoint = pointInfo.getInteger("tmi_tpoint");  
					tmi_point = pointInfo.getInteger("tmi_point");  
					tmi_spoint = pointInfo.getInteger("tmi_spoint");
					paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트(2021.09.02)
					paramMap.setParameter("tmi_idx",pointInfo.getString("tmi_idx"));
					paramMap.setParameter("mpNum",pointInfo.getString("fk_tmi_mpNum"));
					paramMap.setParameter("tmi_id",paramMap.getString("lid"));	
					paramMap.setParameter("fk_tmi_mpNum",pointInfo.getString("fk_tmi_mpNum"));
					paramMap.setParameter("fk_tpl_tmi_id",paramMap.getString("lid"));
				}
				
				DecimalFormat df = new DecimalFormat("###,###");
		        paramMap.setParameter("tpl_txt","룰렛 " + df.format(eventMstMap.getInteger("giveAmt")).toString() + " 포인트");
		        paramMap.setParameter("tpl_point",eventMstMap.getInteger("giveAmt"));
		        paramMap.setParameter("tpl_type","1"); //지급+
		        paramMap.setParameter("tpl_state","2");
		        paramMap.setParameter("tpl_category","룰렛");
		        paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
		        
		        paramMap.setParameter("tmi_tpoint",tmi_tpoint+eventMstMap.getInteger("giveAmt")); //총누적포인트(+)
				paramMap.setParameter("tmi_point",tmi_point+eventMstMap.getInteger("giveAmt")); //현재포인트(+)
				paramMap.setParameter("tmi_spoint",tmi_spoint); //사용포인트 변경x
				paramMap.setParameter("tmi_prePoint",tmi_point); //변경전포인트
	            
	            
	           
				if (pointService.insertPointList(paramMap)) {
					if(pointService.updatePointInfo2(paramMap)){
						processResultData.setResultCodeType(ResultCodeType.SUCCESS);
					}else {
						processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
						processResultData.setCallback(JavaScriptUtil.historyBack());
					}
				} else {
					processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
					processResultData.setCallback(JavaScriptUtil.historyBack());
				}
			}
		}
		
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 배송지등록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/updateEventTrx3","/updateEventPointTrx3"})
	public String updateEventPointTrx3(HttpServletRequest request, Model model) {
				
		ParamMap paramMap = getParamMap(request);
		String action = request.getRequestURI() ;
		
		paramMap.setParameter("sec","");
		
		if(StringUtils.equals("/mybox/updateEventPointTrx3.json" , action)){
			paramMap.setParameter("sec","point");
		}
				
		ProcessResultData processResultData = new ProcessResultData();
		
		myBoxService.updateEventPointTrx3(paramMap);
		
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
    	
    	return processResultHelper.send(model, processResultData);
	}
}
