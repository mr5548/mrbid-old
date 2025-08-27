package kr.co.mrbid1.svc.announcement.batch;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Calendar;

import kr.co.mrbid1.svc.announcement.service.ApiService;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

/**
 * 모니터링
 * @author user
 *
 */
@Controller
public class LogJobBean extends QuartzJobBean {
	protected Logger logger = LogManager.getLogger(getClass());
	private ApiService apiService;
	

	@Override
	protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
		Calendar now = Calendar.getInstance();
		int hour = now.get(Calendar.HOUR_OF_DAY);
		int min = now.get(Calendar.MINUTE);
		
    	try {
    		logger.info("모니터링 ing...: " + new Timestamp( System.currentTimeMillis() ));
    		
			LogJobMain();
    		
			//분석실 조회 기본 테이블
    		//개찰일: 당일 기준 데이터 등록
    		if(hour==20){
    			insertNoticeCopy();
    		}
    		
    		//if((hour==9&&min==0)||(hour==12&&min==0)||(hour==15&&min==0)){
    		if(hour==12&&min==0){
    			//결재건 문자
    			LogAppMain();
    		}
    		
    		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
    
    @Autowired
	public void setApiService(ApiService apiService) {
		this.apiService = apiService;
	}
    
    @RequestMapping("/logmain")
	public void LogJobMain() throws Exception {
    	try {
    		
    		
    		Boolean isBoolean =apiService.isServiceLog("OAB");//실행시간 확인
    		
    		if(!isBoolean){
    			ParamMap insertMap = new ParamMap();
        		insertMap.setParameter("trMsg","OAB 서버 오류");
        		insertMap.setParameter("trCallback","0314848878");
        		insertMap.setParameter("trPhone","");
        		//apiService.logSmsSend(insertMap);
    		}
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    }
    
    @RequestMapping("/logApp")
    /**
     * 전자결재 문자
     * @throws Exception
     */
	public void LogAppMain() throws Exception {
    	try {
			ArrayList<String> arrList = new ArrayList<String>();
			
    		ResultDataList resultDataList = apiService.isAppLog("");
    		
    		for (ResultDataMap resultDataMap : resultDataList) {
        		if("1".equals(resultDataMap.getString("confirmYn"))){
        			String confirm1 = resultDataMap.getString("confirm1");
        			
        			if(confirm1.equals("조효성")) { 
        				arrList.add("01041294506");
        			}else if(confirm1.equals("이하연")) { 
        				arrList.add("01027536652");
        			}else if(confirm1.equals("김지현")) { 
        				arrList.add("01031702476");
        			}else if(confirm1.equals("조화영")) { 
        				arrList.add("01031248390");
        			}
        			
        		}else if("2".equals(resultDataMap.getString("confirmYn"))){
        			//System.out.println("부");
        			arrList.add("01036615246");
        		}else if("3".equals(resultDataMap.getString("confirmYn"))){
        			//System.out.println("이");
        			arrList.add("01072076424");
        		}
			}
    		
    		ArrayList<String> phoneList = new ArrayList<String>();
    		for (String a : arrList) {
				if(!phoneList.contains(a)){
					phoneList.add(a);
				}
			}
    		
    		for (String a : phoneList) {
    			ParamMap insertMap = new ParamMap();
        		insertMap.setParameter("trMsg","미승인 결재건 있습니다.");
        		insertMap.setParameter("trCallback","0314848878");
    			insertMap.setParameter("trPhone",a);
        		apiService.logSmsSend(insertMap);
    		}
    		
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    }
    
    /**
     * 개찰있는 공고 복사-분석실 관리자 사용
     * 
     * @throws Exception
     */
    @RequestMapping("/noticeCopy")
	public void insertNoticeCopy() throws Exception {
    	try {
        	apiService.insertNoticeCopy();
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    }
}
