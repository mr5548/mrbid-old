package kr.co.mrbid1.svc.point.web.admin;

import java.text.DecimalFormat;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisCompanyService;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.announcement.service.ApiService;
import kr.co.mrbid1.svc.announcement.service.MyBoxService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.member.service.MemberService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.IpUtil;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 관리자 포인트 컨트롤러 
 * 인수인계 정보 없슴...asp로 개발된 코드 참조 작업
 * 기존 룰 그대로 적용.
 * @author PHJ
 * @since 2015. 10. 05.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일       수정자           수정내용
 *  -------      --------    ---------------------------
 * </pre>
 */
@Controller
public class PointController extends MrbidAbstarctController {

	@Resource(name = "memberService")
	private MemberService memberService;
 
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "localInfoService")
	private LocalInfoService localInfoService;

	@Resource(name = "licenseService")
	private LicenseService licenseService;
	
	@Resource(name = "analysisCompanyService")
	private AnalysisCompanyService analysisCompanyService;
	
	@Resource(name = "pointService")
	private PointService pointService;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	@Resource(name = "myBoxService")
	private MyBoxService myBoxService;
	
	@Resource(name = "apiService")
	private ApiService apiService;
	
	/**
	 * 포인트상세목록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/admin/point/pointList","/myPointList"})
    public String pointListLayer( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		// 목록 데이터 조회
		if("/myPointList.do".equals(request.getRequestURI())){
			ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
			paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
			
			if(paramMap.getParameter("searchTpl_category")!=null){
				paramMap.setParameter("searchTplType","");
				if(paramMap.getParameter("searchTpl_category").equals("전체")){
					paramMap.setParameter("searchTpl_category","");
				}
			}
		    //model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(paramMap));
		}
		
		if("/admin/point/pointList.do".equals(request.getRequestURI())){
			//서브리스트화면에서 페이징 사용못함..검색조건 유지 조건때문에...
			paramMap.setParameter("countYN","Y");
		}
		
		ResultDataList resultList = pointService.getPointList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = pointService.getPointList(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		// 포인트 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		if("/myPointList.do".equals(request.getRequestURI())){
			if("Y".equals(paramMap.getString("excelYn"))){
				return processResultHelper.send(model, "/front/point/excel/myPointListExcel");
			}else{
				return processResultHelper.send(model, "/front/point/myPointList");
			}
		}else{
			return processResultHelper.send(model, "/admin/point/pointList");
		}
		
    }

	/**
	 * 사용자>포인트조회Mng
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/myPointMng"})
    public String myPointMng( HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
		model.addAttribute("search", paramMap);
	    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(paramMap));
		return processResultHelper.send(model, "/front/point/myPointMng");
    }
	
	/**
	 * 입찰교육센터
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/myPointMng2"})
    public String myPointMng2( HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
		model.addAttribute("search", paramMap);
	    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(paramMap));
		return processResultHelper.send(model, "/front/point/myPointMng2");
    }
	
	@RequestMapping(value={"/myPointInfo"})
    public String myPointInfo( HttpServletRequest request, Model model) {
		return processResultHelper.send(model, "/front/point/myPointInfo");
	}
	
	@RequestMapping(value={"/myMallMain"})
    public String myMallMain( HttpServletRequest request, Model model) {
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataList resultList = pointService.getMallList(paramMap);
		
		//카테고리
		model.addAttribute("mallCodeList", CodeConstants.MALL_CODE_LIST);
		
		// 상품 목록
		model.addAttribute("resultList", resultList);
		model.addAttribute("paramMap", paramMap);
		return processResultHelper.send(model, "/front/point/myMallMain");
	}
	
	/*
	@RequestMapping(value={"/myMallView"})
    public String myMallView( HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		ResultDataMap resultMap = pointService.getMallView(paramMap);
		model.addAttribute("resultMap", resultMap);
		return processResultHelper.send(model, "/front/point/myMallView");
	}*/
	
	/**
	 * 사용자>출석체크
	 * 2021.08.26
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/myPointDay"})
    public String myPointDay( HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
		
		// 날짜 정보 조회
		ResultDataMap dailyInfo = pointService.getMyPointDay(paramMap);
		model.addAttribute("dailyInfo", dailyInfo);
				
	    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(paramMap));
		return processResultHelper.send(model, "/front/point/myPointDay");
    }
	
	/**
	 * 출석체크, 카카오채널포인트
	 * @param request
	 * @param model
	 * @return
	 */
	@Value("${kakao.number}")
	private String kakaoNumber;
	
	@RequestMapping(value={"myPontDayinsert","kakaoPoint"})
	public String myPontDayinsert(HttpServletRequest request, Model model) {
		String action = request.getRequestURI() ;
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		Integer mpNum = frontUser.getInteger("mpNum");
		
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
		
		String tpl_category = "출석";
		String tpl_point_send = "100";		
		
		//카카오채널 포인트
		if(StringUtils.equals("/kakaoPoint.json" , action)){
			if(kakaoNumber.equals(paramMap.getParameter("kakaoNum"))){
				tpl_category = "카카오채널";
				tpl_point_send = "1000";
				
			}else{
				processResultData.setMessage("쿠폰번호를 다시 확인해주세요.");
				tpl_point_send = "0";
			}
		}

		int tpl_point_send_db = Integer.parseInt(tpl_point_send);
		if(tpl_point_send_db>0){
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
	        
	        if (pointService.insertPointList(paramMap)) {
	        	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
				
	        	if (pointService.updatePointInfo2(paramMap)) {
					processResultData.setMessage("포인트지급이 완료되었습니다.");
				} else {
					processResultData.setMessage("포인트지급이 실패하였습니다.");
				}
	        	
			} else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
			}
		}
    	
    	return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 포인트관리,포인트현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/admin/point/pointListFull", "/admin/point/pointCategory*"})
    public String pointListFull( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		String returnURL = "/admin/point/pointCategory"; 
				
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		if("/admin/point/pointListFull.do".equals(request.getRequestURI())){
			returnURL = "/admin/point/pointListFull"; 
		}else if("/admin/point/pointCategory4.do".equals(request.getRequestURI())){
			returnURL = "/admin/point/pointCategory4"; 
			
			if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
				List<String> chkReloadList = paramMap.getStringList("chkReload");
				if(chkReloadList!=null){
					paramMap.setParameter("chkReloadList",chkReloadList);
				}
				returnURL = "/admin/point/excel/pointCategory4Excel"; 
			}
		}
		
		model.addAttribute("resultUrl", request.getRequestURI()); //포인트현황에서 사용.

		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		ResultDataMap resultMap = pointService.getMemberInfoCount(paramMap);
		model.addAttribute("resultMap", resultMap);
		
		ResultDataList resultList = pointService.pointListFull(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = pointService.pointListFull(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		//누적포인트계산용
		model.addAttribute("resultListTotal", resultListTotal);
		
		// 포인트 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, returnURL);
    }
	
	/**
	 * 룰렛당첨현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/admin/point/pointListR"})
    public String pointListR( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		String returnURL = "/admin/point/pointCategory9"; 
				
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		ResultDataMap resultMap = pointService.getMemberInfoCount(paramMap);
		model.addAttribute("resultMap", resultMap);
		
		ResultDataList resultList = pointService.adminEventWinList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = pointService.adminEventWinList(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		// 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, returnURL);
    }
	
	/**
	 * 포인트누적현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/admin/point/pointSumList"})
    public String pointSumList( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		String returnURL = "/admin/point/pointSumList"; 
				
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		ResultDataList resultList = pointService.pointSumList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = pointService.pointSumList(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		//누적포인트계산용
		model.addAttribute("resultListTotal", resultListTotal);
		
		// 포인트 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, returnURL);
    }
	
	@RequestMapping(value={"/admin/point/pointMallList"})
    public String pointMallList( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
				
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		ResultDataMap resultMap = pointService.getMemberInfoCount(paramMap);
		model.addAttribute("resultMap", resultMap);
		
		ResultDataList resultList = pointService.adminEventMallList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = pointService.adminEventMallList(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		// 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		//카테고리
		model.addAttribute("mallCodeList", CodeConstants.MALL_CODE_LIST);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, "/admin/point/pointMallList");
    }
	
	/**
	 * 쇼핑몰 상품관리 관리자
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/admin/point/pointMallInsert")
	public String pointMallInsert(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 관리자 로그인 된 상태인 경우
		if(adminStaff!=null){
			paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		}

		ProcessResultData processResultData = new ProcessResultData();
		
		if(paramMap.getString("runIndex").equals("I")){
			if (pointService.adminEventMallInsert(paramMap)) {
	        	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			} else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
			}
		}else{
			if (pointService.adminEventMallUpdate(paramMap)) {
				processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			}else{
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
			}
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 사용자 포인트사용하기, 쇼핑몰 상세정보
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/mySendList","/myMallView"})
    public String mySendList( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		String returnURL = "/front/point/mySendList"; 

		ResultDataMap userInfo = loginUserHelper.getFrontUserInfo();
		paramMap.setParameter("mpNum",userInfo.getString("mpNum"));
	    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(paramMap));
	    
	    //사용가능조건- 투찰율 70%, 가입일 30일 이상 업체
	    ResultDataList fullList = pointService.getFulFillList2(paramMap);
	    
	    int t_cnt = fullList.size(); //총공고수
	    int t_yes = 0;
	    int t_rate = 0;
	    for (ResultDataMap fullMap : fullList) {
    		if(fullMap.getString("tfl_fulfill_chk").equals("2")){
    			t_yes = t_yes+1;
    		}
    	}
	    
	    t_rate = (int)Math.floor(((float)t_yes / (float)t_cnt)  * 100);
		
	    if (t_rate >= 70){
	    	model.addAttribute("pointYn", "Y"); //신청가능
	    }else{
	    	model.addAttribute("pointYn", "N"); //신청불가
	    }
	    
	    //수수료할인화면 - 미수금내역
	    if("1".equals(paramMap.getString("sendSub"))){
			model.addAttribute("payList", pointService.getPointPayList(paramMap));
	    }
	    
	    if("/myMallView.do".equals(request.getRequestURI())){
	    	ResultDataMap resultMap = pointService.getMallView(paramMap);
			model.addAttribute("resultMap", resultMap);
			returnURL = "/front/point/myMallView"; 
	    }
	    
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, returnURL);
    }
	
	@RequestMapping(value="/admin/point/pointSmsSend")
	public String pointSmsSend(HttpServletRequest request, Model model) {
		ParamMap insertMap = getParamMap(request);
		ProcessResultData processResultData = new ProcessResultData();
		
		
		try {
			String name = insertMap.getParameter("name"); //신청자명
			String hp = insertMap.getParameter("hp"); //핸드폰번호
			String addr = insertMap.getParameter("addr"); //주소
			String addr2 = insertMap.getParameter("addr2"); //주소
			String ea = insertMap.getParameter("ea"); //주문정보
			String trMsg = "";
			for (int i = 0; i < 2; i++) {
				trMsg = name.concat(hp).concat(" 상품:"+ea.replace("_", " "));
				
				if(i==1){
					trMsg = addr.concat(" "+addr2);
				}
				
				insertMap.setParameter("trMsg",trMsg);
	    		insertMap.setParameter("trCallback","0314848878");
	    		insertMap.setParameter("trPhone","01039462506"); //판매자 이경두
	    		apiService.logSmsSend(insertMap);
			}
    		
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		} catch (Exception e) {
			// TODO: handle exception
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
        
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 포인트변경
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/admin/point/pointUpdate")
	public String pointUpdate(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 관리자 로그인 된 상태인 경우
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		ResultDataMap pointInfo = pointService.getPointInfo(paramMap);
		ResultDataMap pointList = pointService.getBidpointList(paramMap);
		
		int tmi_tpoint = 0;
		int tmi_point = 0;
		int tmi_spoint = 0;
		int tpl_point = 0;
		String tmi_id = "";
		
		if(pointInfo!=null){
			tmi_id = pointInfo.getString("tmi_id");
			tmi_tpoint = pointInfo.getInteger("tmi_tpoint");
			tmi_point = pointInfo.getInteger("tmi_point"); 
			tmi_spoint = pointInfo.getInteger("tmi_spoint");
			paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트(2021.09.02)
			paramMap.setParameter("mpNum",pointInfo.getString("fk_tmi_mpNum"));
		}
		
		String tpl_type = "";
		String tpl_state2 = ""; //변경전 상태값
		String tpl_category = "";
		int tpl_ea = 0;
		if(pointList!=null){
			tpl_type = pointList.getString("tpl_type");
			tpl_state2 = pointList.getString("tpl_state"); //변경전 상태값
			tpl_category = pointList.getString("tpl_category");
			tpl_point = pointList.getInteger("tpl_point");  
			
			if(tpl_category.equals("응모권"))
			tpl_ea = pointList.getInteger("tpl_ea");
		}
		
		String tpl_point_send = "0";
		if(StringUtils.isNotEmpty(paramMap.getString("tpl_point_send"))){
			tpl_point_send = paramMap.getString("tpl_point_send");
		}
		int tpl_point_send_db = Integer.parseInt(tpl_point_send);
		String tpl_state = paramMap.getString("tpl_state");  //update 상태값
		String send_type = paramMap.getString("send_type");  //처리요청 구분값
		String tpl_state_str = "";
		
	    if (tpl_state.equals("0")) tpl_state_str = "사용신청이";
        else if (tpl_state.equals("1")) tpl_state_str = "처리중상태변경이";
        else if (tpl_state.equals("2")) tpl_state_str = "처리완료가";
        else if (tpl_state.equals("3")) tpl_state_str = "취소신청이";
	    
        if (send_type.equals("3")) tpl_state_str = "삭제처리가";
        
        if(paramMap.getString("tpl_category")!=null && !paramMap.getString("tpl_category").equals("")){
        tpl_category = paramMap.getString("tpl_category");
        }

        DecimalFormat df = new DecimalFormat("###,###");
        if (send_type.equals("1")) { //지급처리
            tmi_tpoint = tmi_tpoint + tpl_point_send_db;
            tmi_point = tmi_point + tpl_point_send_db;
            
            paramMap.setParameter("tmi_tpoint",tmi_tpoint);
            paramMap.setParameter("tmi_point",tmi_point);
            paramMap.setParameter("tmi_id",tmi_id);
            paramMap.setParameter("tpl_txt",tpl_category + " " + df.format(tpl_point_send_db).toString() + "포인트");
        	paramMap.setParameter("tpl_point",tpl_point_send_db);
        	paramMap.setParameter("tpl_type","1");
        	paramMap.setParameter("tpl_type2","");
    		/*System.out.println(IpUtil.getIpFromRequest(request));
    		System.out.println(request.getRemoteAddr());
    		System.out.println(request.getRemoteHost());
    		System.out.println(request.getRemotePort());*/
    		
    		paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
            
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
        }else if(send_type.equals("2")){
			//수정처리
			//처리상태변경확인
            //취소신청시에는 리스트포인트 상태값만 변경처리하고,  포인트등은 변경없음 --> 처리완료시 변경처리함.
			if (tpl_state2.equals("2")&&(tpl_state.equals("0")||tpl_state.equals("1")||tpl_state.equals("3"))){
				processResultData.setMessage("처리완료상태에서, 해당 포인트 " + tpl_state_str + " 되지않습니다.");
	        }else{
	        	if (tpl_state.equals("0")||tpl_state.equals("1")||tpl_state.equals("3")||(tpl_state.equals("2")&&tpl_state2.equals("1"))||(tpl_state.equals("2")&&tpl_state2.equals("0"))){
	        		if (pointService.updatePoint(paramMap)) {
	        			processResultData.setMessage("포인트 " + tpl_state_str + " 완료되었습니다.");
	        		} else {
	        			processResultData.setMessage("포인트 " + tpl_state_str + " 실패하였습니다.");
	        		}
	        	}else{
	        		//처리완료
	        		if (tpl_state.equals("2")&&tpl_state2.equals("3")){ //취소처리완료 차감포인트복원
	        			tmi_point = tmi_point + tpl_point;
                        tmi_spoint = tmi_spoint - tpl_point;
                        
                        pointService.deletePoint(paramMap); 
        				
                        paramMap.setParameter("tmi_point",tmi_point);
                    	paramMap.setParameter("tmi_spoint",tmi_spoint);
        				if (pointService.updatePointInfo(paramMap)) {
        					processResultData.setMessage("포인트 " + tpl_state_str + " 완료되었습니다.");
    	        		} else {
    	        			processResultData.setMessage("포인트 " + tpl_state_str + " 실패하였습니다.");
    	        		}
	        		} else if ((tpl_point != tpl_point_send_db) && (tpl_point_send_db != 0)){
	        			String tpl_succes = "Y";    //치리가능상태값 :Y 처리가능
	        			//지급상태에 대한 금액변경임.                                                
                        //tpl_point 이전포인트
                        //tpl_point_send_db 변경포인트
                        if (tpl_point < tpl_point_send_db){ //포인트지급이 더 커질경우,
                            //지급처리하면됨.                                                                    
                            tpl_point_send_db = tpl_point_send_db - tpl_point; //포인트증감분
                            tmi_point = tmi_point + tpl_point_send_db;
                            tmi_tpoint = tmi_tpoint + tpl_point_send_db;
                            tpl_point = Integer.parseInt(tpl_point_send);
                        }else{
                           //실질적으로 포인트차감처리.                                                                    
                            tpl_point_send_db = tpl_point - tpl_point_send_db; //포인트차감
                            tmi_point = tmi_point - tpl_point_send_db;
                            if (tmi_point > 0) {  //포인트차감가능
                                tmi_tpoint = tmi_tpoint - tpl_point_send_db;
                                tpl_point = Integer.parseInt(tpl_point_send);
                            }else{ 
                              //처리불가능
                                tpl_succes = "N";
                                processResultData.setMessage("포인트가 부족하여 " + tpl_state_str + " 실패하였습니다");
                            }
                        }
                        
                        if (tpl_succes == "Y"){  //update처리
                        	tpl_point_send = df.format(tpl_point).toString();


                        	paramMap.setParameter("tpl_point",tpl_point);
                        	paramMap.setParameter("tpl_txt",tpl_category + " " + tpl_point_send + "포인트");
//                        	paramMap.setParameter("tpl_cash",tpl_cash);
//                        	paramMap.setParameter("tpl_rate",tpl_rate);
//                        	paramMap.setParameter("tpl_record_memo",tpl_record_memo);
                        	if (pointService.updatePointList(paramMap)) {
                        		processResultData.setMessage("포인트 " + tpl_state_str + " 완료되었습니다.");
                        	}else {
                        		processResultData.setMessage("포인트 " + tpl_state_str + " 실패하였습니다.");
        	        		}
                        	
                        	paramMap.setParameter("tmi_point",tmi_point);
                        	paramMap.setParameter("tmi_tpoint",tmi_tpoint);
                        	if (pointService.updatePointInfo2(paramMap)) {
                        		processResultData.setMessage("포인트 " + tpl_state_str + " 완료되었습니다.");
                        	}else {
                        		processResultData.setMessage("포인트 " + tpl_state_str + " 실패하였습니다.");
        	        		}
                        }
                    }else{
                    	processResultData.setMessage("포인트 " + tpl_state_str + " 실패하였습니다.");
                    }
	        	}
	        }
		}//end if 수정
		else if(send_type.equals("3")){ //삭제처리
			//tpl_type 1:지급, 2:차감
		    if(tpl_type.equals("1")){
                tmi_point -= tpl_point;
                tmi_tpoint -= tpl_point; //누적포인트가 차감됨         
            }else{
                tmi_point += tpl_point;
                tmi_spoint -= tpl_point; //사용포인트가 차감됨
            }
		    
		    if ((tmi_tpoint >= 0) && (tmi_point >= 0)){
		    	if(tpl_category.equals("응모권")){
	    			//응모권삭제
		    		int tempInt = pointService.getEventCount(paramMap);
		    		if(tempInt<tpl_ea){
		    			processResultData.setMessage("사용한 응모권이 있습니다. 삭제하실수 없습니다.");
		    			return processResultHelper.send(model, processResultData);
		    		}else{
		    			//응모권 삭제 처리
		    			pointService.deleteEventPoint(paramMap); 
		    		}
	    		}else if(tpl_category.equals("VIP낙찰사정율")){
	    			processResultData.setMessage("VIP낙찰사정율 신청건은 삭제하실수 없습니다.");
	    			return processResultHelper.send(model, processResultData);
	    		}
		    	
		    	//삭제처리
		    	pointService.deletePoint(paramMap); 
		    	
		    	paramMap.setParameter("tmi_point",tmi_point);
		    	paramMap.setParameter("tmi_spoint",tmi_spoint);
		    	paramMap.setParameter("tmi_tpoint",tmi_tpoint);
		    	if (pointService.updatePointInfo3(paramMap)) {
		    		
		    		
            		processResultData.setMessage("포인트 " + tpl_state_str + " 완료되었습니다.");
            	}else {
            		processResultData.setMessage("포인트 " + tpl_state_str + " 실패하였습니다.");
        		}
		    }else{
		    	//처리불가상태
		    	processResultData.setMessage("포인트가 부족하여 " + tpl_state_str + " 실패하였습니다");
		    }

		}//end if 삭제
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 이행률조회
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/admin/point/fulfillList")
    public String fulfillList( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("cd","3");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("fullstartTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -1);
			paramMap.setParameter("fullstartTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("fullendTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("fullendTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}

		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		//목록조회
		ResultDataList resultList = pointService.pointListFull(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y"); 
		ResultDataList resultListSize = pointService.pointListFull(paramMap);
		model.addAttribute("resultListTotal", resultListSize);
		
		int resultListTotalCount = resultListSize.size();
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotalCount);
		
		// 포인트 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		if(StringUtils.isBlank(paramMap.getString("excelYn"))){
			return processResultHelper.send(model, "/admin/point/fulfillList");
		}else{
			return processResultHelper.send(model, "/admin/point/excel/fulfillList");
		}
    }
	
	/**
	 * 이행율 상세조회 목록 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/admin/point/manage.do","/myboxManage.do"})
	public String analysisBiddingManageList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		//sub layout으로 변경 필요함.
		if("/admin/point/manage.do".equals(request.getRequestURI())){
			if (!paramMap.containsKey("subpageIndex")) {
				paramMap.put("subpageIndex", 1);
			}
			
			if (!paramMap.containsKey("subrecordCountPerPage")) {
				paramMap.put("subrecordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_DEFAULT);
				paramMap.put("recordCountPerPage",Constants.RECORD_COUNT_PER_PAGE_DEFAULT);
			}
			
			paramMap.put("pageIndex",paramMap.getInteger("subpageIndex"));
			paramMap.put("recordCountPerPage",paramMap.getInteger("subrecordCountPerPage"));
			
			//포인트 건수
			paramMap.setParameter("countYN","Y");
			paramMap.setParameter("searchName",paramMap.getString("searchKeyword"));
			ResultDataList resultList = pointService.getFulfillList(paramMap);
			model.addAttribute("resultList", resultList);
		}
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			if("/myboxManage.do".equals(request.getRequestURI())){
				calendar.add(Calendar.MONTH, -1);
			}
			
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
		//paramMap.setParameter("mysearchType","companyName");
		paramMap.setParameter("mysearchType","mpNum");
		paramMap.setParameter("mysearchKeyword",paramMap.getString("searchKeyword")); //admin에서 업체명으로 변경처리
		
		
		// 등급이 없을 경우 세팅
		if (StringUtils.isEmpty(paramMap.getString("position"))) {
			paramMap.setParameter("position", 5);
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		paramMap.setParameter("countView","Y");
		
		if("/myboxManage.do".equals(request.getRequestURI())){
			ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
			//paramMap.setParameter("mysearchKeyword",frontUser.getString("mpCName"));
			paramMap.setParameter("mysearchKeyword",frontUser.getString("mpNum"));
		}
		
		ResultDataList biddingManageList = analysisMngService.getAnalysisBiddingManageList(paramMap);
		
		
		//ResultDataList biddingManageList2 = analysisMngService.getAnalysisBiddingManageList(paramMap);
		// 총 개수 조회
		int totalCount = analysisMngService.getAnalysisBiddingManageListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("biddingManageList", biddingManageList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		paramMap.setParameter("startTimeInfo",paramMap.getParameter("startTimeInfo"));
		paramMap.setParameter("endTimeInfo",paramMap.getParameter("endTimeInfo"));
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
		
		if("/myboxManage.do".equals(request.getRequestURI())){
		// 검색 타입 목록
		model.addAttribute("searchTypeList", CodeConstants.ANNOUNCEMENT_SEARCH_TYPE_LIST);
		}
		
		String returnUrl = "/admin/point/AnalysisBiddingManageList";
		ResultDataList biddingManageTab1 = new ResultDataList();
		ResultDataList biddingManageTab2 = new ResultDataList();
		ResultDataList biddingManageTab1Cnt = new ResultDataList();
		ResultDataList biddingManageTab2Cnt = new ResultDataList();
		if (biddingManageList != null) {
			int i=0,j=0,p1=0,p2=0;
			for (ResultDataMap map : biddingManageList) {
				
				String mbPrice = map.getString("mbPrice");
				String bidPrice = map.getString("bidPrice");
				String mbMemo = map.getString("mbMemo");
				String fulfill_chk="";
				
				if(mbPrice.equals("0") && (bidPrice.equals("0")||bidPrice.equals(""))){
					if(!mbMemo.equals("")){
						fulfill_chk="3"; //참가불가
					}else{
						fulfill_chk="4"; //미제시
					}
				}else if(!mbPrice.equals("") && !mbPrice.equals("0") && !bidPrice.equals("")){
					if(Long.parseLong(bidPrice)-Long.parseLong(mbPrice) >= 1000){
						fulfill_chk="1"; //제시가불투찰
					}else if(Long.parseLong(bidPrice)-Long.parseLong(mbPrice) <= -1000){
						fulfill_chk="1"; //제시가불투찰
					}else{
						fulfill_chk="2"; //투찰
					}
				}else if(!mbPrice.equals("") && !mbPrice.equals("0") && bidPrice.equals("")){
					fulfill_chk="0"; //미투찰
				}else if((mbPrice.equals("")||mbPrice.equals("0")) && !bidPrice.equals("")){
					fulfill_chk="5"; //임의투찰
				}else{
					fulfill_chk="4"; //미제시
				}
				
				//대상목록
				if(fulfill_chk.equals("0") || fulfill_chk.equals("1") || fulfill_chk.equals("2")){
					biddingManageTab1Cnt.add(map);
					
					if(paramMap.getInteger("limitFirst")<=i && p1<paramMap.getInteger("recordCountPerPage")){
						biddingManageTab1.add(map);
						p1++;
					}
					
					i++;
				}else{
					//기타목록
					biddingManageTab2Cnt.add(map);
					
					if(paramMap.getInteger("limitFirst")<=j && p2<=paramMap.getInteger("recordCountPerPage")){
						biddingManageTab2.add(map);
						p2++;
					}
					
					j++;
				}
				
				
			}
		}
		
		PaginationInfo paginationInfoTab1 = pageHelper.getPaginationInfo(paramMap);
		paginationInfoTab1.setTotalRecordCount(biddingManageTab1Cnt.size()); // 총 개수 설정
		model.addAttribute("paginationInfoTab1", paginationInfoTab1); // 페이지 정보
		model.addAttribute("biddingManageTab1", biddingManageTab1);
		
		PaginationInfo paginationInfoTab2 = pageHelper.getPaginationInfo(paramMap);
		paginationInfoTab2.setTotalRecordCount(biddingManageTab2Cnt.size()); // 총 개수 설정
		model.addAttribute("paginationInfoTab2", paginationInfoTab2); // 페이지 정보
		model.addAttribute("biddingManageTab2", biddingManageTab2);
		
		if("/admin/point/manage.do".equals(request.getRequestURI())){
			paramMap.setParameter("pageIndex",request.getParameter("pageIndex"));
			paramMap.setParameter("recordCountPerPage",request.getParameter("recordCountPerPage"));
		}
		
		if("/myboxManage.do".equals(request.getRequestURI())){
			if (StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
				returnUrl = "/front/bidding/excel/myFullfillListExcel";
			}else{
				returnUrl = "/front/bidding/myFullfillList";
			}
		}
		
		return processResultHelper.send(model, returnUrl);
	}
	
	/**
	 * 사용자 > 포인트사용
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/point/send")
    public String userPointSend( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		ResultDataMap userInfo = loginUserHelper.getFrontUserInfo();
		ParamMap map = new ParamMap();
		map.setParameter("mpNum",userInfo.getString("mpNum"));
	    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(map));
	    
		return processResultHelper.send(model, "/point/send");
    }
	
	/**
	 * 포인트사용신청하기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/point/pointWrite")
	public String pointWrite(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 관리자 로그인 된 상태인 경우
		if(adminStaff!=null){
			paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		}

		ProcessResultData processResultData = new ProcessResultData();
		
		ResultDataMap pointInfo = pointService.getPointInfo(paramMap);
		
		int tmi_point = 0;
		int tmi_spoint = 0;
		int tpl_point = 0;
		
		if(pointInfo!=null){
			tmi_point = pointInfo.getInteger("tmi_point");  
			tmi_spoint = pointInfo.getInteger("tmi_spoint");
			paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트(2021.09.02)
			paramMap.setParameter("tmi_idx",pointInfo.getString("tmi_idx"));
			paramMap.setParameter("mpNum",pointInfo.getString("fk_tmi_mpNum"));
			paramMap.setParameter("tmi_id",paramMap.getString("lid"));	
			paramMap.setParameter("fk_tmi_mpNum",pointInfo.getString("fk_tmi_mpNum"));
			paramMap.setParameter("fk_tpl_tmi_id",paramMap.getString("lid"));
			paramMap.setParameter("tpl_record_hp",paramMap.getString("tpl_record_hp1") +"-"+ paramMap.getString("tpl_record_hp2") +"-"+ paramMap.getString("tpl_record_hp3"));
		}
		
		String tpl_type2 = paramMap.getString("tpl_type2"); //포인트신청구분 (1:할인, 2:상품권.응모권, 3:기프티콘, 4:쇼핑몰)
		String img_idx = paramMap.getString("img_idx"); //포인트신청구분(응모권교환3 추가)
		int tmi_point2 = 0;
		if(tpl_type2.equals("1")){
			//수수료할인
			int tpl_point_send1 = paramMap.getInteger("tpl_point_send1");
			if(tmi_point >= tpl_point_send1){
				tmi_point2 = tmi_point - tpl_point_send1;
				paramMap.setParameter("tmi_point",tmi_point2);
				paramMap.setParameter("tmi_spoint",tmi_spoint + tpl_point_send1);
                paramMap.setParameter("tpl_point",tpl_point_send1);
                paramMap.setParameter("tpl_category","수수료할인");
                paramMap.setParameter("tpl_type","2");
                paramMap.setParameter("tpl_type2",tpl_type2);
                paramMap.setParameter("tpl_state","0");
                paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
                
                DecimalFormat df = new DecimalFormat("###,###");
                paramMap.setParameter("tpl_txt","수수료할인 " + df.format(tpl_point_send1).toString() + " 포인트");
			}
		}else if(tpl_type2.equals("3")){
			//기프티콘 추가, 2021-10-14
			String giftNum = ""; //선택상품번호: 1-커피(4500), 2-치킨(20000), 3-피자(26100) //_수량
			int tpl_point_send1 = 0; //금액
			
			if(paramMap.getInteger("gift_check1")>0){
				giftNum += "1_"+paramMap.getInteger("gift_check1")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check1")*paramMap.getInteger("gift_check1_price"));
			}
			
			if(paramMap.getInteger("gift_check2")>0){
				giftNum += "2_"+paramMap.getInteger("gift_check2")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check2")*paramMap.getInteger("gift_check2_price"));
			}
			
			if(paramMap.getInteger("gift_check3")>0){
				giftNum += "3_"+paramMap.getInteger("gift_check3")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check3")*paramMap.getInteger("gift_check3_price"));
			}
			
			if(paramMap.getInteger("gift_check4")>0){
				giftNum += "4_"+paramMap.getInteger("gift_check4")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check4")*paramMap.getInteger("gift_check4_price"));
			}
			
			if(paramMap.getInteger("gift_check5")>0){
				giftNum += "5_"+paramMap.getInteger("gift_check5")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check5")*paramMap.getInteger("gift_check5_price"));
			}
			
			if(paramMap.getInteger("gift_check6")>0){
				giftNum += "6_"+paramMap.getInteger("gift_check6")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check6")*paramMap.getInteger("gift_check6_price"));
			}
			
			if(paramMap.getInteger("gift_check7")>0){
				giftNum += "7_"+paramMap.getInteger("gift_check7")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check7")*paramMap.getInteger("gift_check7_price"));
			}
			
			if(paramMap.getInteger("gift_check8")>0){
				giftNum += "8_"+paramMap.getInteger("gift_check8")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check8")*paramMap.getInteger("gift_check8_price"));
			}
			
			if(paramMap.getInteger("gift_check9")>0){
				giftNum += "9_"+paramMap.getInteger("gift_check9")+",";
				tpl_point_send1 += (paramMap.getInteger("gift_check9")*paramMap.getInteger("gift_check9_price"));
			}
				
			if(tmi_point >= tpl_point_send1){
				tmi_point2 = tmi_point - tpl_point_send1;
				paramMap.setParameter("tmi_point",tmi_point2);
				paramMap.setParameter("tmi_spoint",tmi_spoint + tpl_point_send1);
                paramMap.setParameter("tpl_point",tpl_point_send1);
                paramMap.setParameter("tpl_category","기프티콘");
                paramMap.setParameter("tpl_type","2");
                paramMap.setParameter("tpl_type2",tpl_type2);
                paramMap.setParameter("tpl_state","0");
                paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
                paramMap.setParameter("tpl_ea",giftNum); //기프티콘정보
                
                DecimalFormat df = new DecimalFormat("###,###");
                paramMap.setParameter("tpl_txt","기프티콘 " + df.format(tpl_point_send1).toString() + " 포인트");
			}
			
		}else if(tpl_type2.equals("4")){
			//쇼핑몰 추가, 2021-11-19
			int tpl_point_send1 = paramMap.getInteger("tpl_point_send1"); //주문금액
			String color_option = paramMap.getString("color_option"); //옵션
			if(tmi_point >= tpl_point_send1){
				tmi_point2 = tmi_point - tpl_point_send1;
				paramMap.setParameter("tmi_point",tmi_point2);
				paramMap.setParameter("tmi_spoint",tmi_spoint + tpl_point_send1);
                paramMap.setParameter("tpl_point",tpl_point_send1);
                paramMap.setParameter("tpl_category","쇼핑몰");
                paramMap.setParameter("tpl_type","2");
                paramMap.setParameter("tpl_type2",tpl_type2);
                paramMap.setParameter("tpl_state","0");
                paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
                paramMap.setParameter("tpl_ea",paramMap.getString("tpl_ea")+"_"+paramMap.getString("tpl_point_send2")+"_"+paramMap.getString("color_option")); //쇼핑몰 상품명_수량_옵션
                
                DecimalFormat df = new DecimalFormat("###,###");
                paramMap.setParameter("tpl_txt","쇼핑몰 " + df.format(tpl_point_send1).toString() + " 포인트");
			}
			
		}else{
			if(img_idx.equals("3")){
				//응모권
				int tpl_point_send3 = paramMap.getInteger("tpl_point_send3");
				if (tmi_point >= (tpl_point_send3 * 1000)){
					tmi_point2 = tmi_point - (tpl_point_send3 * 1000);
	                tpl_point = tpl_point_send3 * 1000;
	                tmi_spoint = tmi_spoint + (tpl_point_send3 * 1000);
	                
	                paramMap.setParameter("tmi_point",tmi_point2);
					paramMap.setParameter("tmi_spoint",tmi_spoint);
	                paramMap.setParameter("tpl_point",tpl_point);
	                paramMap.setParameter("tpl_category","응모권");
	                paramMap.setParameter("tpl_type","2");
	                paramMap.setParameter("tpl_type2",tpl_type2);
	                paramMap.setParameter("tpl_state","2"); //처리완료
	                paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
	                paramMap.setParameter("tpl_ea",tpl_point_send3); //응모권매수
	                
	                DecimalFormat df = new DecimalFormat("###,###");
	                paramMap.setParameter("tpl_txt","응모권 " + df.format(tpl_point).toString() + " 포인트");
				}
			}else{
				//상품권
				int tpl_point_send2 = paramMap.getInteger("tpl_point_send2");
				int vat = tpl_point_send2*1000; //배송료, 1장당 1000
				if (tmi_point >= (tpl_point_send2 * 10000 + vat)){
					tmi_point2 = tmi_point - (tpl_point_send2 * 10000 + vat);
	                tpl_point = tpl_point_send2 * 10000 + vat;
	                tmi_spoint = tmi_spoint + (tpl_point_send2 * 10000 + vat);
	                
	                paramMap.setParameter("tmi_point",tmi_point2);
					paramMap.setParameter("tmi_spoint",tmi_spoint);
	                paramMap.setParameter("tpl_point",tpl_point);
	                paramMap.setParameter("tpl_category","상품권");
	                paramMap.setParameter("tpl_type","2");
	                paramMap.setParameter("tpl_type2",tpl_type2);
	                paramMap.setParameter("tpl_state","0");
	                paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
	                paramMap.setParameter("tpl_ea",tpl_point_send2); //상품권매수
	                
	                DecimalFormat df = new DecimalFormat("###,###");
	                paramMap.setParameter("tpl_txt","상품권 " + df.format(tpl_point).toString() + " 포인트");
				}
			}
		}
		
		if (tmi_point2 > 0){
			if (pointService.insertPointList(paramMap)) {
	        	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			} else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
			}
	        
	        if (pointService.updatePointInfo4(paramMap)) {
	        	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
	        	if(img_idx.equals("3")){
	        		int eventCnt = paramMap.getInteger("tpl_ea");
	        		for (int i=0; i<eventCnt; i++) {
	        			if (myBoxService.eventInsert2(paramMap)) {
		        			processResultData.setMessage("응모권이 발급 되었습니다");
		        		}
					}
	        	}else{
	        		processResultData.setMessage("사용신청이 완료되었습니다");
	        	}
			} else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
				processResultData.setMessage("사용신청이 실패하였습니다.");
			}
		}else{
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setMessage("사용가능한 포인트가 부족합니다. 다시확인 후, 이용해주시기 바랍니다.");
		}
		
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * vip 유료 포인트 결제하기
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/point/vipInsert")
	public String vipInsert(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 관리자 로그인 된 상태인 경우
		if(adminStaff!=null){
			paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		}

		ProcessResultData processResultData = new ProcessResultData();
		
		ResultDataMap pointInfo = pointService.getPointInfo(paramMap);
		
		int tmi_point = 0;
		int tmi_spoint = 0;
		int tpl_point = 0;
		
		if(pointInfo!=null){
			tmi_point = pointInfo.getInteger("tmi_point");  //잔여포인트
			tmi_spoint = pointInfo.getInteger("tmi_spoint"); //사용포인트 합계
			paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트(2021.09.02)
			paramMap.setParameter("tmi_idx",pointInfo.getString("tmi_idx"));
			paramMap.setParameter("mpNum",pointInfo.getString("fk_tmi_mpNum"));
			paramMap.setParameter("tmi_id",paramMap.getString("lid"));	
			paramMap.setParameter("fk_tmi_mpNum",pointInfo.getString("fk_tmi_mpNum"));
			paramMap.setParameter("fk_tpl_tmi_id",paramMap.getString("lid"));
		}
		
		int tmi_point2 = 0;
		int tpl_point_send1 = paramMap.getInteger("tpl_point_send1"); //차감포인트
		if(tmi_point >= tpl_point_send1){
			tmi_point2 = tmi_point - tpl_point_send1;
			paramMap.setParameter("tmi_point",tmi_point2);
			paramMap.setParameter("tmi_spoint",tmi_spoint + tpl_point_send1);
            paramMap.setParameter("tpl_point",tpl_point_send1);
            paramMap.setParameter("tpl_category","VIP낙찰사정율");
            paramMap.setParameter("tpl_type","2"); //사용
            paramMap.setParameter("tpl_state","2"); //처리완료 
            paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
            
            DecimalFormat df = new DecimalFormat("###,###");
            paramMap.setParameter("tpl_txt","VIP낙찰사정율 " + df.format(tpl_point_send1).toString() + " 포인트");
            
            Calendar calendar = Calendar.getInstance();
    		calendar.add(Calendar.DATE, 1);
    		paramMap.setParameter("tpl_etc", DateFormatUtils.format(calendar, "yyyy-MM-dd HH:mm:ss")); //종료일자
		}
		
		if (tmi_point2 >= 0){
			if (pointService.insertPointList(paramMap)) {
	        	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			} else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
			}
	        
	        if (pointService.updatePointInfo4(paramMap)) {
	        	
	        	//회원정보변경
	        	memberService.updateClientVip(paramMap);
	        	processResultData.setResultCodeType(ResultCodeType.SUCCESS);
				processResultData.setMessage("사용신청이 완료되었습니다");
			} else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
				processResultData.setMessage("사용신청이 실패하였습니다.");
			}
		}else{
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setMessage("사용가능한 포인트가 부족합니다. 다시확인 후, 이용해주시기 바랍니다.");
		}
		
		
		return processResultHelper.send(model, processResultData);
	}
	
	
}
