package kr.co.mrbid1.svc.payment.batch;

import java.sql.Timestamp;
import java.text.DecimalFormat;
import java.util.Calendar;

import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.IpUtil;

/**
 * 이행률 기초자료 생성을 위한 스케쥴러실행
 * 매일 자정에 이행률 등록 처리
 * 매월 1일 자정에 이행률에 따른 포인트 지급 처리
 *
 * @author PHJ
 * @since 2016.01.22
 * @version 1.0
 * @see
 */
@Controller
public class PointStatisticsJobBean extends QuartzJobBean {
	protected Logger logger = LogManager.getLogger(getClass());
	
	private PointService pointService;
	private AnalysisMngService analysisMngService;

	@Override
	protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
		logger.info("이행률 기초데이터 start 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		String currentTime=DateFormatUtils.format(Calendar.getInstance(), "yyyy-MM-dd HH:mm:ss");
		String currentDay="";
		
		String[] startTimeArr = StringUtils.split(currentTime, " ");
		if (startTimeArr != null && startTimeArr.length == 2){
			String[] startDayArr = StringUtils.split(startTimeArr[0], "-");
			currentDay=startDayArr[2];
		}
		
		//이행률 등록
		pointRatePro();
		logger.info("이행률 기초데이터 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		//2018-11 지급 중지-사장님 지시사항
		/*if(currentDay.equals("01")){
			//매월 1일 포인트지급
			pointRatePro2();
		}*/
	}

    @Autowired
	public void setPointService(PointService pointService) {
		this.pointService = pointService;
	}
    
    @Autowired
	public void setAnalysisMngService(AnalysisMngService analysisMngService) {
		this.analysisMngService = analysisMngService;
	}
    
    
    /**
	 * 이행률통계 매일 자정
	 * @param request
	 * @param model
	 * @return
	 */
    @RequestMapping("/pointRateProRun")
    public void pointRatePro(){
		//파라메터세팅
		ParamMap paramMap = new ParamMap();
		//paramMap.put("limitFirst", 0);
		//paramMap.put("recordCountPerPage", 1000);
		paramMap.put("countView", "Y");
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.DATE, -3);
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
		/*paramMap.setParameter("searchType","companyName");
		paramMap.setParameter("searchKeyword","(주)행산건설");
		startTimeInfo = "2022-06-28";
		endTimeInfo = "2022-06-30";*/
			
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
				if("1".equals(map.getString("serverSeq"))){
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
		                	}
		                }
					}
				}//end if 미래회원 포인트 지급
			}//end for
		}//end if
    }
    
    /**
     * 이행율 포인트 지급, 매월1일 자정
     * @param HttpServletRequest 
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/pointRatePro2Run")
    public void pointRatePro2(){
    	String currentTime=DateFormatUtils.format(Calendar.getInstance(), "yyyy-MM-dd HH:mm:ss");
    	logger.info(String.format("이행률 1일 포인트지급 start 시간 : [WAKE-UP] --> ORACLE TIME : %s ",currentTime));
		//파라메터세팅
		ParamMap paramMap = new ParamMap();
		
		//해당월에 대한, 이행율 대상 조회
		Calendar calendar = Calendar.getInstance();
		calendar.add(Calendar.MONTH, -1);
		paramMap.setParameter("gonMonth",DateFormatUtils.format(calendar, "yyyyMM"));
		
		calendar = Calendar.getInstance();
		calendar.add(Calendar.MONTH, -2);
		String preMonth = DateFormatUtils.format(calendar, "yyyyMM");
		
		//테스트==================================================================
		/*paramMap.setParameter("gonMonth","201707");
		preMonth = "201706";*/
		//paramMap.setParameter("fk_tmi_mpNum", "2993");
		//========================================================================
		ResultDataList resultList = pointService.getPointRatePro3(paramMap);
		
		if (resultList != null) {
			for (ResultDataMap map : resultList) {
				if("1".equals(map.getString("serverSeq"))){
					String fk_tmi_mpNum = map.getString("fkTflMpNum");
	                int tmi_tpoint = map.getInteger("tmiTpoint");
	                int tmi_point = map.getInteger("tmiPoint");
	                paramMap.setParameter("tmi_prePoint",tmi_point);
	                
	                String tpl_category = "";
	                String tpl_txt;
	                paramMap.setParameter("fk_tmi_mpNum", fk_tmi_mpNum);
	                
					//이전달공고수
	                paramMap.setParameter("preMonth",preMonth);
	                ResultDataMap resultInfo = pointService.getPointRatePro4(paramMap);
	                
	                //이전달 공고수 10 미만인 경우 계산에 포함시킴.
	                if(resultInfo.getInteger("cnt")<10){
	                	//이전달 포인트 지급 확인(10 미만건 중복되지 않도록)
	                	tpl_category = "이행율 " + paramMap.getString("preMonth");
		                paramMap.setParameter("tpl_category",tpl_category);
		                paramMap.setParameter("mpNum",fk_tmi_mpNum);
		                ResultDataMap preCount = pointService.getBidpointCount(paramMap);
		                
		                if((preCount.getInteger("cnt"))>0){
		                	paramMap.setParameter("preMonth","");
		                }
	                }else{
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
	            	
	            	//총합계 10 이상인 경우만 지급
	            	if(t_cnt >= 10){
	            		t_rate = (int)Math.floor(((float)t_yes / (float)t_cnt)  * 100);
	
	                    /*if (t_rate >= 100){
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
	                    }*/
	                    
	                    if (t_rate >= 90){
	                        t_rate_str = "90%이상";
	                        send_point = 1000;
	                    }
	            	}
	            	
	            	
	            	if (send_point >= 1000)  //포인트지급처리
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
		                    
		                    paramMap.setParameter("tpl_ip","");
		                    
		                    if(!pointService.insertPointList(paramMap)){
		                    	logger.info("insertPointList(error):"+paramMap);
		                    }
	                    }
	                }
				}//end if
			}//end for
		}//end if
    }
}
