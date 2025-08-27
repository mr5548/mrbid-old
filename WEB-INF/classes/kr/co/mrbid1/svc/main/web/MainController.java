package kr.co.mrbid1.svc.main.web;

import java.io.UnsupportedEncodingException;
import java.net.*;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Enumeration;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.hj.svc.api.service.ApiService;
import kr.co.mrbid1.svc.announcement.service.MyBoxService;
import kr.co.mrbid1.svc.board.service.BoardService;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.member.service.MemberService;
import kr.co.mrbid1.svc.member.service.MemberService2;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import sun.security.jca.GetInstance;
import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.DateUtil;
import anselm.core.util.IpUtil;
import anselm.core.util.JavaScriptUtil;
import anselm.spring.security.servlet.HttpServletHolder;

/**
 * 메인 컨트롤러 기능을 정의한다.
 * @author 안셈 개발팀 김태현
 * @since 2014.07.02
 * @version 1.0
 * @see 
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014.07.02  김태현          최초 생성
 * 
 * </pre>
 */
@Controller
public class MainController extends MrbidAbstarctController {
	@Value("${db.debug}")
	private String DebugMode;
	
	@Resource(name = "announcementService")
	private AnnouncementService announcementService;

	@Resource(name = "boardService")
	private BoardService boardService;
	
	@Resource(name = "pointService")
	private PointService pointService;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	@Resource(name = "myBoxService")
	private MyBoxService myBoxService;
	
	@Resource(name = "memberService")
	private MemberService memberService;
	
	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	/**
	 * 로그인 정보 조회
	 */
	@Resource(name = "loginUserHelper")
	protected LoginUserHelper loginUserHelper;
	
	/**
	 * 메인 화면을 정의 한다.
	 * 
	 * @return
	 */
	@RequestMapping("/main")
	public String frontMain(HttpServletRequest request, Model model) {
		//HttpServletRequest request = HttpServletHolder.getHttpServletRequest();
		String serverIp = request.getServerName()+":"+request.getServerPort();
		logger.debug("SERVER-IP : " + serverIp);
		ResultDataMap userInfo = loginUserHelper.getFrontUserInfo();
		
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			if(userInfo==null){
				return processResultHelper.send(model, "/front/login/frontLogin");
			}
			
			//비드컨트롤 유료기간 확인후 결제페이지로 이동시킴
			/*if("N".equals(userInfo.getString("use_yn"))){
				return processResultHelper.send(model, "/front/main/cardPayment");
			}*/
		}
		
//		System.out.println("DebugMode:"+DebugMode);
		Calendar calendar = Calendar.getInstance();
		Long endTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());

//		calendar.add(Calendar.YEAR, -1);
		calendar.add(Calendar.DATE, -7);
		Long startTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());
		
		// 최신 입찰 목록 조회
		ParamMap biddingParamMap = getParamMap(request);
		biddingParamMap.setParameter("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_MAIN_BIDDING);
		biddingParamMap.setParameter("searchTimeType", "inputTime");
		biddingParamMap.setParameter("orderType", "inputTime");
		
		biddingParamMap.setParameter("startTime", startTime);
		biddingParamMap.setParameter("endTime", endTime);
		biddingParamMap.setParameter("isResult", "N");
		
		pageHelper.getPaginationInfo(biddingParamMap);
		ResultDataList biddingList = announcementService.getBiddingAnnouncementList(biddingParamMap);
		model.addAttribute("biddingList", biddingList);
		
		//이벤트 당첨 팝업,2016.01.11
		model.addAttribute("eventInfo", myBoxService.getEventPopup(null));
		
		//포인트응모권 당첨 팝업, 2016.04,28
		model.addAttribute("eventPointInfo", myBoxService.getEventPointPopup(null));
		
		//포인트 정보 조회, 2015.10.05
		if(userInfo!=null){
			ParamMap map = new ParamMap();
			map.setParameter("mpNum",userInfo.getString("mpNum"));
		    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(map));
		}
		
		// 낙찰 목록 조회
		ParamMap successBidParamMap = getParamMap(request);
		Calendar calendar2 = Calendar.getInstance();
		Long endTime2 = DateUtil.millisToSeconds(calendar2.getTimeInMillis());
		calendar2.add(Calendar.DATE, -14);
		Long startTime2 = DateUtil.millisToSeconds(calendar2.getTimeInMillis());
		
		successBidParamMap.setParameter("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_MAIN_SUCCESS_BID);
		successBidParamMap.setParameter("searchTimeType", "openBidTime");
		successBidParamMap.setParameter("orderType", "openBidTime");
		successBidParamMap.setParameter("startTime", startTime2);
		successBidParamMap.setParameter("endTime", endTime2);
		successBidParamMap.setParameter("isResult", "Y");

		pageHelper.getPaginationInfo(successBidParamMap);
		ResultDataList successBidList = announcementService.getSuccessBidAnnouncementList(successBidParamMap);
		model.addAttribute("successBidList", successBidList);

		//공지사항 목록 조회
		ParamMap boardParamMap = getParamMap(request);
		ParamMap popupParamMap = getParamMap(request);
		
		boardParamMap.setParameter("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_MAIN_BOARD);
		boardParamMap.setParameter("limitFirst",0);
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			boardParamMap.put("server_seq","4"); //비드컨트롤
			popupParamMap.put("serverSeq","4"); //비드컨트롤
		}else{
			boardParamMap.put("server_seq","1"); //미래입찰연구소
			popupParamMap.put("serverSeq","1"); //미래입찰연구소
		}
		ResultDataList boardList = boardService.selectBoardNotiList(boardParamMap);
		model.addAttribute("boardList", boardList);
		
		//팝업목록조회
		
		popupParamMap.setParameter("searchMain","Y");
		model.addAttribute("popupList", boardService.getPopupList(popupParamMap));
		
		return processResultHelper.send(model, "/front/main/frontMain");
	}
	
	@RequestMapping("/main2")
	public String frontMain2(HttpServletRequest request, Model model) {
		//HttpServletRequest request = HttpServletHolder.getHttpServletRequest();
		String serverIp = request.getServerName()+":"+request.getServerPort();
		logger.debug("SERVER-IP : " + serverIp);
		ResultDataMap userInfo = loginUserHelper.getFrontUserInfo();
		
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			if(userInfo==null){
				return processResultHelper.send(model, "/front/login/frontLogin");
			}
			
			//비드컨트롤 유료기간 확인후 결제페이지로 이동시킴
			/*if("N".equals(userInfo.getString("use_yn"))){
				return processResultHelper.send(model, "/front/main/cardPayment");
			}*/
		}
		
//		System.out.println("DebugMode:"+DebugMode);
		Calendar calendar = Calendar.getInstance();
		Long endTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());

//		calendar.add(Calendar.YEAR, -1);
		calendar.add(Calendar.DATE, -7);
		Long startTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());
		
		// 최신 입찰 목록 조회
		ParamMap biddingParamMap = getParamMap(request);
		biddingParamMap.setParameter("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_MAIN_BIDDING);
		biddingParamMap.setParameter("searchTimeType", "inputTime");
		biddingParamMap.setParameter("orderType", "inputTime");
		
		biddingParamMap.setParameter("startTime", startTime);
		biddingParamMap.setParameter("endTime", endTime);
		biddingParamMap.setParameter("isResult", "N");
		
		pageHelper.getPaginationInfo(biddingParamMap);
		ResultDataList biddingList = announcementService.getBiddingAnnouncementList(biddingParamMap);
		model.addAttribute("biddingList", biddingList);
		
		//이벤트 당첨 팝업,2016.01.11
		model.addAttribute("eventInfo", myBoxService.getEventPopup(null));
		
		//포인트응모권 당첨 팝업, 2016.04,28
		model.addAttribute("eventPointInfo", myBoxService.getEventPointPopup(null));
		
		//포인트 정보 조회, 2015.10.05
		if(userInfo!=null){
			ParamMap map = new ParamMap();
			map.setParameter("mpNum",userInfo.getString("mpNum"));
		    model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(map));
		}
		
		// 낙찰 목록 조회
		ParamMap successBidParamMap = getParamMap(request);
		Calendar calendar2 = Calendar.getInstance();
		Long endTime2 = DateUtil.millisToSeconds(calendar2.getTimeInMillis());
		calendar2.add(Calendar.DATE, -14);
		Long startTime2 = DateUtil.millisToSeconds(calendar2.getTimeInMillis());
		
		successBidParamMap.setParameter("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_MAIN_SUCCESS_BID);
		successBidParamMap.setParameter("searchTimeType", "openBidTime");
		successBidParamMap.setParameter("orderType", "openBidTime");
		successBidParamMap.setParameter("startTime", startTime2);
		successBidParamMap.setParameter("endTime", endTime2);
		successBidParamMap.setParameter("isResult", "Y");

		pageHelper.getPaginationInfo(successBidParamMap);
		ResultDataList successBidList = announcementService.getSuccessBidAnnouncementList(successBidParamMap);
		model.addAttribute("successBidList", successBidList);

		//공지사항 목록 조회
		ParamMap boardParamMap = getParamMap(request);
		ParamMap popupParamMap = getParamMap(request);
		
		boardParamMap.setParameter("recordCountPerPage", Constants.RECORD_COUNT_PER_PAGE_MAIN_BOARD);
		boardParamMap.setParameter("limitFirst",0);
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			boardParamMap.put("server_seq","4"); //비드컨트롤
			popupParamMap.put("serverSeq","4"); //비드컨트롤
		}else{
			boardParamMap.put("server_seq","1"); //미래입찰연구소
			popupParamMap.put("serverSeq","1"); //미래입찰연구소
		}
		ResultDataList boardList = boardService.selectBoardNotiList(boardParamMap);
		model.addAttribute("boardList", boardList);
		
		//팝업목록조회
		
		popupParamMap.setParameter("searchMain","Y");
		model.addAttribute("popupList", boardService.getPopupList(popupParamMap));
        
		return processResultHelper.send(model, "/front/main/frontMainNew");
	}
	
	/**
	 * 비드컨트롤 유료상품 PG결제
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/cardPayment")
	public String cardPayment(HttpServletRequest request, Model model) {
		String serverIp = request.getServerName()+":"+request.getServerPort();
		ResultDataMap userInfo = loginUserHelper.getFrontUserInfo();
		
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			if(userInfo==null){
				return processResultHelper.send(model, "/front/login/frontLogin");
			}
		}
		
		/*Calendar calendar = Calendar.getInstance();
		Long endTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());

		calendar.add(Calendar.DATE, -7);
		Long startTime = DateUtil.millisToSeconds(calendar.getTimeInMillis());*/
		

		return processResultHelper.send(model, "/front/main/cardPayment");
	}
	
	@RequestMapping("/cardInsert")
	public boolean cardInsert(HttpServletRequest request) {
		
		ParamMap paramMap = getParamMap(request);
		
		try {
			request.setCharacterEncoding("EUC-KR");
		
		ProcessResultData processResultData = new ProcessResultData();
		
		paramMap.setParameter("userid",paramMap.getString("USERID"));
		paramMap.setParameter("mp_num",paramMap.getString("RESERVEDINDEX1"));
		paramMap.setParameter("productname",new String(request.getParameter("PRODUCTNAME").getBytes("8859_1"),"EUC-KR"));
		paramMap.setParameter("mp_level",paramMap.getString("PRODUCTCODE"));
		paramMap.setParameter("daoutrx",paramMap.getString("DAOUTRX"));
		paramMap.setParameter("orderno",paramMap.getString("ORDERNO"));
		paramMap.setParameter("amount",paramMap.getString("AMOUNT"));
		paramMap.setParameter("settdate",paramMap.getString("SETTDATE"));
		paramMap.setParameter("authno",paramMap.getString("AUTHNO"));
		paramMap.setParameter("cardcode",paramMap.getString("CARDCODE"));
		paramMap.setParameter("cardname",new String(request.getParameter("CARDNAME").getBytes("8859_1"),"EUC-KR"));
		paramMap.setParameter("mp_pay_end_dt",paramMap.getString("RESERVEDSTRING"));
		paramMap.setParameter("mp_pay_start_dt",paramMap.getString("RESERVEDINDEX2"));
		
		} catch (UnsupportedEncodingException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		try {
			MemberService2 memberService2 = new MemberService2();
			return memberService2.cardInsert(paramMap);
			
			//processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (Exception pre) {
			return false;
		}
		
		//return processResultHelper.send(model, processResultData);
		//return processResultHelper.send(model, "/front/login/frontLogin");
	}
	
	/**
	 * 미래입찰연구소 기업광고 팝업
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/main/advertisement")
	public String mrbidAdvertisementPopup(HttpServletRequest request, Model model) {
		return processResultHelper.send(model, "/front/main/popup/mrbidCorporateAdvertisementPopup");
	}

	/**
	 * 메인 화면을 정의 한다.
	 * 
	 * @return
	 */
	@RequestMapping("/admin/main")
	public String adminMain(HttpServletRequest request, Model model) {
		System.out.println("DebugMode:"+DebugMode);
		
		//팝업목록조회
		ParamMap popupParamMap = getParamMap(request);
		popupParamMap.setParameter("searchMain","Y");
		popupParamMap.setParameter("auth","A");
		
		//영업자 통화메모 있는 경우만 팝업, 2023-07-20
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("adminIdx", adminStaff.getString("idx"));
		int resultInt = adminStaffService.getCountCallPopup(paramMap);
		
		model.addAttribute("resultInt",resultInt);
		model.addAttribute("popupList", boardService.getPopupList(popupParamMap));
		
		
		
		return processResultHelper.send(model, "/admin/main/adminMain");
//		return "redirect:/admin/analysis/announcement.do";
	}
	
	/**
	 * 이행률통계 매일 자정 - 중지
	 * @param request
	 * @param model
	 * @return
	 */
    public void pointRatePro( HttpServletRequest request, Model model){

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		paramMap.put("limitFirst", 0);
		paramMap.put("recordCountPerPage", 1000);
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.DATE, -1);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
			
		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");
		
		//테스트용===================================================================
//		paramMap.setParameter("searchType","companyName");
//		paramMap.setParameter("searchKeyword","제세산업(주)");
//		startTimeInfo = "2015-11-01";
//		endTimeInfo = "2015-11-30";		
		//테스트용===================================================================

		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
			
		ResultDataList resultList = analysisMngService.getAnalysisBiddingManageList(paramMap);
			
		String gongonum = "";
        String gongocha = "";
        String com_idx = "";
        String tfl_gonmonth = ""; //입찰월
	        
		if (resultList != null) {
			for (ResultDataMap map : resultList) {
				String fulfill_chk = ""; //CodeConstants.ADMIN_FULLFILL_CONFIG_LIST
				String mbPrice = map.getString("mbPrice");
				String bidPrice = map.getString("bidPrice");
				String openBidTime = map.getString("openBidTime");
				String mbMemo = map.getString("mbMemo");
				gongonum = map.getString("noticeNumber");
                gongocha = map.getString("noticeChasu");
                com_idx = map.getString("mpNum");
                tfl_gonmonth = DateFormatUtils.format(Long.valueOf(openBidTime) * 1000, "yyyyMM");
				
				//금액제시된건만 대상
				if(!mbPrice.equals("") && !mbPrice.equals("0") && !bidPrice.equals("")){
					if(Long.parseLong(bidPrice)-Long.parseLong(mbPrice) >= 1000){
						fulfill_chk="1"; //제시가불투찰
					}else if(Long.parseLong(bidPrice)-Long.parseLong(mbPrice) <= -1000){
						fulfill_chk="1"; //제시가불투찰
					}else{
						fulfill_chk="2"; //투찰
					}
				}else if(!mbPrice.equals("") && !mbPrice.equals("0") && bidPrice.equals("")){
					fulfill_chk="0"; //미투찰
				}
				
				//비교하여, 저장처리
				if(!fulfill_chk.equals("")){
					paramMap.setParameter("gongo_num",gongonum);
	                paramMap.setParameter("com_idx",com_idx);
	                
	                ResultDataList resultList2 = pointService.getPointRatePro2(paramMap);
	                
	                if(resultList2!=null){
	                	paramMap.setParameter("tfl_gonnum",gongonum);
	                	paramMap.setParameter("tfl_goncha",gongocha);
	                	paramMap.setParameter("fk_tfl_mpNum",com_idx);
	                	paramMap.setParameter("tfl_fulfill_chk",fulfill_chk);
	                	paramMap.setParameter("tfl_gonmonth",tfl_gonmonth);
	                	
	                	
	                	if(!pointService.insertFulFill(paramMap)){
	                		logger.info("insertFulFill(error):"+paramMap);
	                	}/*else{
	                		logger.info("insertFulFill(success):"+paramMap);
	                	}*/
	                }
				}
			}//end for
		}//end if
    }
    
    /**
     * 이행율 포인트 지급, 매월1일 자정
     * @param request
     * @param model
     * @return
     */
    @RequestMapping(value="/pointRatePro2")
    public void pointRatePro2( HttpServletRequest request, Model model){
    	String currentTime=DateFormatUtils.format(Calendar.getInstance(), "yyyy-MM-dd HH:mm:ss");
    	logger.info(String.format("이행률 1일 포인트지급 start 시간 : [WAKE-UP] --> ORACLE TIME : %s ",currentTime));
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		//해당월에 대한, 이행율 대상 조회
		Calendar calendar = Calendar.getInstance();
		calendar.add(Calendar.MONTH, -1);
		paramMap.setParameter("gonMonth",DateFormatUtils.format(calendar, "yyyyMM"));
		
		calendar = Calendar.getInstance();
		calendar.add(Calendar.MONTH, -2);
		String preMonth = DateFormatUtils.format(calendar, "yyyyMM");
		
		//테스트==================================================================
//		paramMap.setParameter("gonMonth","201509");
//		preMonth = "201508";
//		paramMap.setParameter("fk_tmi_mpNum", "867");
		//========================================================================
		ResultDataList resultList = pointService.getPointRatePro3(paramMap);
		
		if (resultList != null) {
			for (ResultDataMap map : resultList) {
				String fk_tmi_mpNum = map.getString("fkTflMpNum");
                int tmi_tpoint = map.getInteger("tmiTpoint");
                int tmi_point = map.getInteger("tmiPoint");
                paramMap.setParameter("tmi_prePoint",tmi_point); //변경전 포인트(2021.09.02)
                
                String tpl_category = "";
                String tpl_txt;
                paramMap.setParameter("fk_tmi_mpNum", fk_tmi_mpNum);
                
				//이전달공고수
                paramMap.setParameter("preMonth",preMonth);
                ResultDataMap resultInfo = pointService.getPointRatePro4(paramMap);
                
                //당월 적용
                if(resultInfo.getInteger("cnt")>=5){
                	paramMap.setParameter("preMonth","");
                }
                
                //이행율계산
                ResultDataList fullList = pointService.getFulFillList(paramMap);
                int t_cnt = 0;
                int fullfill0 = 0;
                int fullfill1 = 0;
        		int t_yes = 0;
        		int t_rate = 0;
        		String t_rate_str = "";
        		int send_point = 0;
        		
            	for (ResultDataMap fullMap : fullList) {
            		t_cnt += fullMap.getInteger("cnt"); //총공고수
            		
            		if(fullMap.getString("tfl_fulfill_chk").equals("0")){
            			fullfill0 += fullMap.getInteger("cnt");
            		}else if(fullMap.getString("tfl_fulfill_chk").equals("1")){
            			fullfill1 += fullMap.getInteger("cnt");
            		}else if(fullMap.getString("tfl_fulfill_chk").equals("2")){
            			t_yes += fullMap.getInteger("cnt");
            		}
            	}
            	
            	t_rate = (int)Math.floor(((float)t_yes / (float)t_cnt)  * 100);

                if (t_rate >= 100){
                    t_rate_str = "100%";
                    send_point = 3000;
                }else if (t_rate >= 90 && t_rate < 100){
                    t_rate_str = "90%이상";
                    send_point = 2000;
                }else if (t_rate >= 80 && t_rate < 90){
                    t_rate_str = "80%이상";
                    send_point = 1000;
                }else if (t_rate >= 70 && t_rate < 80){
                    t_rate_str = "70%이상";
                    send_point = 500;
                }
            	
            	if (send_point >= 500)  //포인트지급처리
                {
                    //회원포인트update
                    tmi_tpoint = tmi_tpoint + send_point;
                    tmi_point = tmi_point + send_point;
                    tpl_category = "이행율 " + paramMap.getString("gonMonth");
                    DecimalFormat df = new DecimalFormat("###,###");
                    tpl_txt = "이행율 " + t_rate_str + "으로 " + df.format(send_point).toString() + " 포인트";
                    //fk_tmi_mpNum
                    
                    paramMap.setParameter("tmi_point",tmi_point);
                    paramMap.setParameter("tmi_tpoint",tmi_tpoint);
                    paramMap.setParameter("mpNum",fk_tmi_mpNum);
                    paramMap.setParameter("tpl_category",tpl_category);
                    
                    //중복확인
                    ResultDataMap resultCount = pointService.getBidpointCount(paramMap);
                    
                    if((resultCount.getInteger("cnt"))==0){
	                    if(!pointService.updatePointInfo2(paramMap)){
	                    	logger.info("updatePointInfo2(error):"+paramMap);
	                    }
	
	                    //포인트insert
	                    paramMap.setParameter("tmi_id",map.getString("tmiId"));
	                    paramMap.setParameter("tpl_txt",tpl_txt);
	                    paramMap.setParameter("tpl_point",send_point);
	                    paramMap.setParameter("tpl_type","1");
	                    paramMap.setParameter("tpl_type2","");
	                    paramMap.setParameter("tpl_state","2");
	                    paramMap.setParameter("fulfillCnt",t_cnt);
	                    paramMap.setParameter("fulfill0",fullfill0);
	                    paramMap.setParameter("fulfill1",fullfill1);
	                    paramMap.setParameter("fulfill2",t_yes);
	                    paramMap.setParameter("tpl_ea",t_rate);
	                    
	                    paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
	                    
	                    if(!pointService.insertPointList(paramMap)){
	                    	logger.info("insertPointList(error):"+paramMap);
	                    }/*else{
	                    	logger.info("insertPointList(success):"+paramMap);
	                    }*/
                    }
                }
			}//end for
		}//end if
    }
	
   /**
    * 이행율통계
    * @param request
    * @param model
    */
	@RequestMapping(value="/pointRateMain")
	public void pointRateMain(HttpServletRequest request, Model model){
		while(true) { 
			String currentTime=DateFormatUtils.format(Calendar.getInstance(), "yyyy-MM-dd HH:mm:ss");
			String currentDay="";
			String currentHour="";
			long interval=0;
			
			String[] startTimeArr = StringUtils.split(currentTime, " ");
			if (startTimeArr != null && startTimeArr.length == 2){
				String[] startDayArr = StringUtils.split(startTimeArr[0], "-");
				String[] startTimeArr2 = StringUtils.split(startTimeArr[1], ":");
				currentDay=startDayArr[2];
				currentHour=startTimeArr2[0];
			}
			
			//매일 자정
			if(currentHour.equals("00")){
				logger.info(String.format("이행률 포인트 start 시간 : [WAKE-UP] --> ORACLE TIME : %s ",currentTime));
				
				pointRatePro(request, model);
				
				if(currentDay.equals("01")){
					//매월 1일 포인트지급, 테스트로 일자변경 13일
					pointRatePro2(request, model);
				}
				
				interval = 23*60*60*1000; //23시간마다
			}else{
				interval = 23-Long.parseLong(currentHour);
				interval = interval*60*60*1000;
				System.out.println(interval);
			}
			
			try {
				Thread.currentThread().sleep(interval);
			} catch (InterruptedException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			} 
		}
    }
	
	/* 공인 및 프록시 */
	@RequestMapping(value="/getClientIP")
    public String getClientIP(HttpServletRequest request) {
        String ip = request.getHeader("확인 X-FORWARDED-FOR");
        
        if(ip == null || ip.length() == 0) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if(ip == null || ip.length() == 0) {
            ip = request.getHeader("WL-Proxy-Client-IP");  // 웹로직
        }
        if(ip == null || ip.length() == 0) {
            ip = request.getRemoteAddr();
        }
        
        System.out.println(ip);
        
        return ip;
    }
	
	/* 만약 공인 IP없으면 내부 IP 가져오도록 처리 */
	@RequestMapping(value="/getCurrentEnvironmentNetworkIp")
	public static String getCurrentEnvironmentNetworkIp(){
	    Enumeration netInterfaces = null;
	 
	    try {
	        netInterfaces = NetworkInterface.getNetworkInterfaces();
	    } catch (SocketException e) {
	        return getLocalIp();
	    }
	 
	    while (netInterfaces.hasMoreElements()) {
	        NetworkInterface ni = (NetworkInterface)netInterfaces.nextElement();
	        Enumeration address = ni.getInetAddresses();
	 
	        if (address == null) {
	            return getLocalIp();
	        }
	 
	        while (address.hasMoreElements()) {
	            InetAddress addr = (InetAddress)address.nextElement();
	            
	            if (!addr.isLoopbackAddress() && !addr.isSiteLocalAddress() && !addr.isAnyLocalAddress() ) {
	                String ip = addr.getHostAddress();
	                
	                if( ip.indexOf(".") != -1 && ip.indexOf(":") == -1 ){
	                	System.out.println(ip);
	                	return ip;
	                }
	            }
	        }
	    }
	 
	    return getLocalIp();
	}
	 
	public static String getLocalIp(){
	    try {
	    	System.out.println(InetAddress.getLocalHost().getHostAddress());
	        return InetAddress.getLocalHost().getHostAddress();
	    } catch (UnknownHostException e) {
	        return null;
	    }
	}

}
