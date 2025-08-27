package kr.co.mrbid1.svc.announcement.batch;

import java.io.BufferedInputStream;
import java.net.URL;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.LinkedList;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementMngService;
import kr.co.mrbid1.svc.announcement.service.ApiService;
import kr.co.mrbid1.svc.member.service.RivalMemberService;

import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserFactory;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

/**
 * OPEN API 개찰 수집 스케쥴러실행
 *
 * @author PHJ
 * @since 2019.5.3
 * @version 1.0
 * @see
 */
@Controller
public class OpenAPIBaseResultJobBean extends QuartzJobBean {
	protected Logger logger = LogManager.getLogger(getClass());
	
    public static String PHARM_URL = ""; 
    public static String PHARM_DATA = "";
    public static String KEY = "Bt%2F7L%2FZHfSJZHJLxIFBo88RVoaxy2MmDfOl5Xw0%2Bjx851MAq17BRGuDKB%2FduRcCAXGiA4WB2YtWyc5KX7k2Oyg%3D%3D";
	
	private ApiService apiService;
	private AnnouncementMngService announcementMngService;
	
	public static String startDt = "";
	public static String endDt = "";
	public static int resultCnt = 0; //개찰등록 성공
	public static int finalCnt = 0; //최종낙찰 성공
	public static int errorCnt = 0; //오류건수
	
	String debug=""; //기본값:"", 테스트:Y
	String testTable=""; //기본값:"", 테스트 테이블사용:Y
	String testbidNtceNo = "";

	@Override
	protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
		logger.info("나라장터 API 개찰정보 시작: " + new Timestamp( System.currentTimeMillis() ));
		
		Calendar calendar = Calendar.getInstance();
		endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -2);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	int hour = calendar.get(Calendar.HOUR_OF_DAY);
    	
    	logger.info("나라장터 검색기간: " + startDt+"~"+endDt);
    	
    	//나라장터 개찰정보서비스
    	try {
    		getOpengResultListInfoCnstwk("cn"); //개찰결과공사 목록 조회
    		
    		if(hour==9 && calendar.get(Calendar.DAY_OF_WEEK)==4){ //수(6개월)
    			getScsbidListSttusCnstwk("Ser");
    		}else{
    			getScsbidListSttusCnstwk("cn"); //최종낙찰정보
    		}
    		
    		
    		apiService.insertServiceLog("OAB개찰");//실행시간 등록
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
		logger.info("API 개찰정보(공사) 등록건수 : " + resultCnt);
		logger.info("API 개찰정보(공사) 오류건수 : " + errorCnt);
		logger.info("API 최종낙찰(공사) 등록건수 : " + finalCnt);
		logger.info("나라장터 API 개찰정보 종료: " + new Timestamp( System.currentTimeMillis() ));
		logger.info("========================================================");
	}
	
    @Autowired
	public void setAnnouncementMngService(AnnouncementMngService announcementMngService) {
		this.announcementMngService = announcementMngService;
	}
    
    @Autowired
	public void setApiService(ApiService apiService) {
		this.apiService = apiService;
	}
    
    /**
     * 공고별 개찰 1순위 등록
     * @param request
     */
    @RequestMapping("/testResult")
	public void testResult(HttpServletRequest request) {
		String num = request.getParameter("num");
		String st = request.getParameter("st");
		String et = request.getParameter("et");
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("startDt",st);
		paramMap.setParameter("endDt",et);
		announcementMngService.updateNoticePriceList(paramMap);
    }
    
    @RequestMapping("/apiParam3")
   	public void apiParam3(HttpServletRequest request) throws Exception {
   		String code = request.getParameter("c");
   		String st = request.getParameter("st");
   		
   		Calendar calendar = Calendar.getInstance();
   		calendar.add(Calendar.MONTH, -1);
   		endDt = DateFormatUtils.format(calendar, "yyyyMMdd2359");
       	calendar.add(Calendar.MONTH, -6);
   		startDt = DateFormatUtils.format(calendar, "yyyyMMdd0000");
   		
   		if(st!=null){
   			startDt = st;
   			endDt = st;
   		}
   		
   		
   		logger.info("최종낙찰정보 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
   		logger.info("검색기간 : " + startDt +"-"+endDt);
   		
   		//getOpengResultListInfoCnstwk("cn"); //개찰결과공사 목록 조회
   		getScsbidListSttusCnstwk("Ser"); //최종낙찰정보
   		
   		
   		logger.info("최종낙찰정보 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
   		logger.info("============================================================================");
   	}
    
    /**
     * 개찰결과 테스트
     * @param request
     * @throws Exception
     */
    @RequestMapping("/apiParam2")
	public void autoParam2(HttpServletRequest request) throws Exception {
		String code = request.getParameter("c");
		String st = request.getParameter("st");
		
		Calendar calendar = Calendar.getInstance();
		endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -6);
		startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
		
		if(st!=null){
			startDt = st;
			endDt = st;
		}
		
		logger.info("나라장터 낙찰 API 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("검색기간 : " + startDt +"-"+endDt);
		
		getOpengResultListInfoCnstwk("cn"); //개찰결과공사 목록 조회
		
		//getScsbidListSttusCnstwk(code); //최종낙찰정보
		
		
		logger.info("API 낙찰정보(공사) 등록건수 : " + resultCnt);
		logger.info("API 낙찰정보(공사) 오류건수 : " + errorCnt);
		logger.info("나라장터 낙찰 API 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
    
    @RequestMapping("/autoParamNm")
    public void autoParamNm(HttpServletRequest request) throws Exception {
		String code = request.getParameter("c");
		testbidNtceNo = request.getParameter("nm");
		
		Calendar calendar = Calendar.getInstance();
		endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -10);
		startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
		
		logger.info("나라장터 낙찰 API 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("검색기간 : " + startDt +"-"+endDt);
		
		getOpengResultListInfoCnstwk(code); //개찰결과공사 목록 조회
		
		
		logger.info("API 낙찰정보(공사) 등록건수 : " + resultCnt);
		logger.info("API 낙찰정보(공사) 오류건수 : " + errorCnt);
		logger.info("나라장터 낙찰 API 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
    
    /**
     * 복수예가
     * 조회구분:입력일시
     * @param code
     * @throws Exception
     */
    public ParamMap getOpengResultListInfoCnstwkPreparPcDetail(ParamMap paramMap,String code) throws Exception {
    	ParamMap inputMap = new ParamMap();
    	
    	int pageNo = 1;
    	for (int i = 1; i <= pageNo; i++) {
    		PHARM_URL = "http://apis.data.go.kr/1230000/ScsbidInfoService/getOpengResultListInfoCnstwkPreparPcDetail"; 
            PHARM_DATA = "inqryDiv=2&bidNtceNo="+paramMap.getString("bidNtceNo")+"&numOfRows=100&pageNo="+i;
	        
	        URL url = new URL(getURLParam(null));
	        
	 
	        XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
	        factory.setNamespaceAware(true);
	        XmlPullParser xpp = factory.newPullParser();
	        BufferedInputStream bis = new BufferedInputStream(url.openStream());
	        xpp.setInput(bis, "utf-8");
	        
	        String tag = null;
	        int event_type = xpp.getEventType();
	        ParamMap paramMap2 = new ParamMap();
	        
	        
	        double totalCount = 0;
	        while (event_type != XmlPullParser.END_DOCUMENT) {
	            if (event_type == XmlPullParser.START_TAG) {
	                tag = xpp.getName();
	            } else if (event_type == XmlPullParser.TEXT) {
	                
	                if(tag.equals("totalCount")){
	                	totalCount = Double.parseDouble(xpp.getText())/100;
	                	pageNo = (int) Math.ceil(totalCount);
	                }
	                
	                paramMap2.addParameter(tag, xpp.getText());
	              //  System.out.println(xpp.getText());
	            } else if (event_type == XmlPullParser.END_TAG) {
	                tag = xpp.getName();
	                
	                if (tag.equals("item")) {
	                	int k = paramMap2.getInteger("compnoRsrvtnPrceSno");
//	                	inputMap.setParameter("noticeNumber",paramMap2.getString("bidNtceNo"));
	                	inputMap.setParameter("BasePrice",paramMap2.getLong("bssamt"));
	                	inputMap.setParameter("PrePrice",paramMap2.getLong("plnprc"));
	                	inputMap.setParameter("price"+k,paramMap2.getLong("bsisPlnprc"));
	                	inputMap.setParameter("count"+k,paramMap2.getInteger("drwtNum"));	
		           		paramMap2 = new ParamMap();
	                }
	            }
	 
	            event_type = xpp.next();
	        }
		}
    	
    	return inputMap;
    }
    
    /**
     * 낙찰정보 - 업체목록 포함
     * @param code
     * @throws Exception
     */
    public void getOpengResultListInfoCnstwk(String code) throws Exception {
    	int pageNo = 1;
    	for (int i = 1; i <= pageNo; i++) {
	    	if(code.equals("cn")){
	    		//입찰공고(T:api_BidPublicInfoService)
	    		PHARM_URL = "http://apis.data.go.kr/1230000/ScsbidInfoService/getOpengResultListInfoCnstwk"; 
	            
	            if(testbidNtceNo.equals("")){
	            	PHARM_DATA = "inqryDiv=1&inqryBgnDt="+startDt+"0000&inqryEndDt="+endDt+"2359&numOfRows=100&pageNo="+i;
	            }else{
	            	PHARM_DATA = "inqryDiv=4&bidNtceNo="+testbidNtceNo+"&numOfRows=100&pageNo="+i;
	            }
	    	}
	        
	    	try {
				
		        URL url = new URL(getURLParam(null));
		        
		        LinkedHashMap<String, String> paramMap = new LinkedHashMap<String, String>();
		 
		        XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
		        factory.setNamespaceAware(true);
		        XmlPullParser xpp = factory.newPullParser();
		        BufferedInputStream bis = new BufferedInputStream(url.openStream());
		        xpp.setInput(bis, "utf-8");
		        
		        String tag = null;
		        int event_type = xpp.getEventType();
		        
		        ArrayList<String> list = new ArrayList<String>();
		        ParamMap paramMap2 = new ParamMap();
		        
		        double totalCount = 0;
		        while (event_type != XmlPullParser.END_DOCUMENT) {
		            if (event_type == XmlPullParser.START_TAG) {
		                tag = xpp.getName();
		                //System.out.println("if1===>"+tag);
		            } else if (event_type == XmlPullParser.TEXT) {
		                
		                if(tag.equals("totalCount")){
		                	totalCount = Double.parseDouble(xpp.getText())/100;
		                	pageNo = (int) Math.ceil(totalCount);
		                	//System.out.println("if3===>"+tag);
		                	//System.out.println(pageNo);
		                	
		                }
		                
		                paramMap.put(tag, xpp.getText());
		                paramMap2.addParameter(tag, xpp.getText());
		                
		              //  System.out.println(xpp.getText());
		            } else if (event_type == XmlPullParser.END_TAG) {
		                tag = xpp.getName();
		                
		                if (tag.equals("item")) {
		                	paramMap = new LinkedHashMap<String, String>();
		                	
		                	paramMap2.setParameter("code",code);
		                	paramMap2.setParameter("url",getURLParam(null));
		                	
		                	try {
		                		if(testbidNtceNo.equals("")){
		                			paramMap2.setParameter("isResult","N");
		                		}
		                		
		                		//참여업체, 예가데이터 없는 공고 확인
		                		ResultDataList resultList = apiService.isDuplicationResultPK2(paramMap2);
		                		
		                		if(!testbidNtceNo.equals("")){
		                			paramMap2.setParameter("isResult","");
		                			resultList = apiService.isDuplicationResultPK(paramMap2);
		                		}
		                		
		        	        	
		        	        	for (ResultDataMap map : resultList) {
		        	        		if("개찰완료".equals(paramMap2.getParameter("progrsDivCdNm"))){
		    	                		//개찰결과 개찰완료 목록 조회 - 참가업체목록
		    	                		String rankList = getOpengResultListInfoOpengCompt(paramMap2,code);
		    	                		paramMap2.setParameter("rankList",rankList); //참여업체
		    	                	}
		    	                	
		    	                	//복수예가
		    	                	ParamMap resultMap =  getOpengResultListInfoCnstwkPreparPcDetail(paramMap2,code);
		    	                	paramMap2.putAll(resultMap);
		    	                	
		                			paramMap2.setParameter("number",map.getString("number"));
		                			paramMap2.setParameter("anaAdminName","API");
		                			paramMap2.setParameter("resultKey",paramMap2.getParameter("progrsDivCdNm")); //유찰,재입찰
		                			paramMap2.setParameter("orderName","");
		                			paramMap2.setParameter("basePrice",paramMap2.getLong("BasePrice"));
		                			paramMap2.setParameter("prePrice",paramMap2.getLong("PrePrice"));
		                			paramMap2.setParameter("BasePrice","");
		                			paramMap2.setParameter("debug",debug);
		                			
		                			if(map.getString("isResult").equals("Y")){
		                				//재입찰후 개찰완료건 확인하고 등록
		                				if("개찰완료".equals(paramMap2.getParameter("progrsDivCdNm"))){
		                					if (announcementMngService.updateSuccessBidInfoAPINew(paramMap2)) {
		    				           			if(code.equals("cn")) {
		    				           				resultCnt++;
		    				           				logger.info("낙찰정보==>공고번호:"+paramMap2.getParameter("noticeNumber")+" 공고차수:"+paramMap2.getString("noticeChasu"));
		    				           			}
		    				       	 		}
		                				}
		                			}else if (announcementMngService.updateSuccessBidInfoAPINew(paramMap2)) {
					           			if(code.equals("cn")) {
					           				resultCnt++;
					           				logger.info("낙찰정보==>공고번호:"+paramMap2.getParameter("noticeNumber")+" 공고차수:"+paramMap2.getString("noticeChasu"));
					           			}
					       	 		}
		                		}
		        	        	
		        	        	//참여업체 빠지는 경우 재확인 등록, 2023.06.28
		        	        	//참여업체, 예가데이터 없는 공고 확인
		                		ResultDataList resultList2 = apiService.isDuplicationResultPK3(paramMap2);
		        	        	for (ResultDataMap map : resultList2) {
		        	        		if("개찰완료".equals(paramMap2.getParameter("progrsDivCdNm"))){
		    	                		//개찰결과 개찰완료 목록 조회 - 참가업체목록
		    	                		String rankList = getOpengResultListInfoOpengCompt(paramMap2,code);
		    	                		paramMap2.setParameter("rankList",rankList); //참여업체
		    	                	}
		    	                	
		    	                	//복수예가
		    	                	ParamMap resultMap =  getOpengResultListInfoCnstwkPreparPcDetail(paramMap2,code);
		    	                	paramMap2.putAll(resultMap);
		    	                	
		                			paramMap2.setParameter("number",map.getString("number"));
		                			paramMap2.setParameter("anaAdminName","API");
		                			paramMap2.setParameter("resultKey",paramMap2.getParameter("progrsDivCdNm")); //유찰,재입찰
		                			paramMap2.setParameter("orderName","");
		                			paramMap2.setParameter("basePrice",paramMap2.getLong("BasePrice"));
		                			paramMap2.setParameter("prePrice",paramMap2.getLong("PrePrice"));
		                			paramMap2.setParameter("BasePrice","");
		                			paramMap2.setParameter("debug",debug);
		                			
		                			if(map.getString("isResult").equals("Y")){
		                				//재입찰후 개찰완료건 확인하고 등록
		                				if("개찰완료".equals(paramMap2.getParameter("progrsDivCdNm"))){
		                					if (announcementMngService.updateSuccessBidInfoAPINew(paramMap2)) {
		    				           			if(code.equals("cn")) {
		    				           				resultCnt++;
		    				           				logger.info("낙찰정보==>공고번호:"+paramMap2.getParameter("noticeNumber")+" 공고차수:"+paramMap2.getString("noticeChasu"));
		    				           			}
		    				       	 		}
		                				}
		                			}else if (announcementMngService.updateSuccessBidInfoAPINew(paramMap2)) {
					           			if(code.equals("cn")) {
					           				resultCnt++;
					           				logger.info("낙찰정보==>공고번호:"+paramMap2.getParameter("noticeNumber")+" 공고차수:"+paramMap2.getString("noticeChasu"));
					           			}
					       	 		}
		                		}
							} catch (Exception e) {
								// TODO: handle exception
								if(code.equals("cn")) {
									errorCnt++;
									//logger.error("낙찰정보==>공고번호:"+paramMap2.getParameter("noticeNumber")+" 공고차수:"+paramMap2.getString("noticeChasu"));
								}
							}
			           		
			           		
			           		paramMap2 = new ParamMap();
		                }
		            }
		 
		            event_type = xpp.next();
		        }
    	
	    	} catch (Exception e) {
				// TODO: handle exception
	    		System.out.println(e.getMessage());
			}
		}
    }
    
    
    
    /**
     * 개찰완료 - 참가업체목록
     * @param paramMap
     * @throws Exception
     */
    public String getOpengResultListInfoOpengCompt(ParamMap paramMap,String code) throws Exception {
    	int pageNo = 1;
    	int rankCount = 1;
    	String rank = "";
    	StringBuilder buffer = new StringBuilder(rank); 
    	
    	for (int i = 1; i <= pageNo; i++) {
    		String bidNtceNo = paramMap.getString("bidNtceNo");
    		String bidNtceOrd = paramMap.getString("bidNtceOrd");
    		String rbidNo = paramMap.getString("rbidNo"); //재입찰번호
    		
	    	if(code.equals("cn")){
	    		PHARM_URL = "http://apis.data.go.kr/1230000/ScsbidInfoService/getOpengResultListInfoOpengCompt"; 
	            PHARM_DATA = "bidNtceNo="+bidNtceNo+"&bidNtceOrd="+bidNtceOrd+"&rbidNo="+rbidNo+"&numOfRows=100&pageNo="+i;
	    	}
	        
	        URL url = new URL(getURLParam(null));
	        
	        XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
	        factory.setNamespaceAware(true);
	        XmlPullParser xpp = factory.newPullParser();
	        BufferedInputStream bis = new BufferedInputStream(url.openStream());
	        xpp.setInput(bis, "utf-8");
	        
	        String tag = null;
	        int event_type = xpp.getEventType();
	        
	        ArrayList<String> list = new ArrayList<String>();
	        LinkedList<LinkedHashMap> resultList = new LinkedList<LinkedHashMap>();
	        ParamMap paramMap2 = new ParamMap();
	        
	        double totalCount = 0;
	        while (event_type != XmlPullParser.END_DOCUMENT) {
	            if (event_type == XmlPullParser.START_TAG) {
	                tag = xpp.getName();
	                //System.out.println("if1===>"+tag);
	            } else if (event_type == XmlPullParser.TEXT) {
	                
	                if(tag.equals("totalCount")){
	                	totalCount = Double.parseDouble(xpp.getText())/100;
	                	pageNo = (int) Math.ceil(totalCount);
	                	//System.out.println("if3===>"+tag);
	                	//System.out.println(pageNo);
	                	
	                }
	                
	                paramMap2.addParameter(tag, xpp.getText());
	                
	              //  System.out.println(xpp.getText());
	            } else if (event_type == XmlPullParser.END_TAG) {
	                tag = xpp.getName();
	                
	                if (tag.equals("item")) {
	                	try {
	                		/*rank
							// [0] 등급 opengRank
							// [1] 사업자 번호 prcbdrBizno
							// [2] 업체명 prcbdrNm
							// [3] 대표자명 prcbdrCeoNm
							// [4] 투찰금액 bidprcAmt
							// [5] 예가대비 투찰율 bidprcrt
							// [6] 추첨 번호 drwtNo1 drwtNo2
							// [7] 투찰 연도 bidprcDt
							// [8] 투찰 월
							// [9] 투찰 일 시간
							// [10] 비고			    	 
							*/
	                		/*if(rankCount==80){
	                			System.out.println(rankCount);
	                		}*/
	                		buffer.append(paramMap2.getParameter("opengRank") == null ? rankCount:paramMap2.getParameter("opengRank"));
	                		buffer.append("|");
	                		buffer.append(paramMap2.getParameter("prcbdrBizno").concat("|"));
	                		buffer.append(paramMap2.getParameter("prcbdrNm").concat("|"));
	                		buffer.append(paramMap2.getParameter("prcbdrCeoNm").concat("|"));
	                		buffer.append(paramMap2.getParameter("bidprcAmt") == null ? "|":paramMap2.getParameter("bidprcAmt").concat("|"));
	                		buffer.append(paramMap2.getParameter("bidprcrt") == null ? "|":paramMap2.getParameter("bidprcrt").concat("|"));
	                		buffer.append(paramMap2.getParameter("drwtNo1") == null ? "|":paramMap2.getParameter("drwtNo1").trim().concat(" ")+paramMap2.getParameter("drwtNo2").trim().concat("|"));
	                		String[] tempDate = paramMap2.getParameter("bidprcDt").split("-");
	                		buffer.append(tempDate[0].concat("|"));
	                		buffer.append(tempDate[1].concat("|"));
	                		buffer.append(tempDate[2].concat("|"));
	                		if(paramMap2.getParameter("rmrk") != null){
	                			buffer.append(paramMap2.getParameter("rmrk").concat("|"));
	                		}
	                		buffer.append("\t");
	                		
	                		rankCount++;
	                		
						} catch (Exception e) {
							// TODO: handle exception
						}
		           		
		           		
		           		paramMap2 = new ParamMap();
	                }
	            }
	 
	            event_type = xpp.next();
	        }
		}
    	
    	return rank=buffer.toString();
    }
    
    /**
     * 최종낙찰자 목록 (개찰일 기준 검색)
     * @param code
     * @return
     * @throws Exception
     */
    public String getScsbidListSttusCnstwk(String code) throws Exception {
    	Calendar calendar = Calendar.getInstance();
		endDt = DateFormatUtils.format(calendar, "yyyyMMdd2359");
    	if(code.equals("Ser")){
    		//수동실행시
    		calendar.add(Calendar.MONTH, -6);
    		code = "cn";
    	}else{
    		calendar.add(Calendar.MONTH, -1);
    	}
		
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd0000");
    	
    	
    	logger.info("최종낙찰검색기간 : " + startDt +"-"+endDt);
    	
    	int pageNo = 1;
    	String rank = "";
    	
    	for (int i = 1; i <= pageNo; i++) {
	    	if(code.equals("cn")){
	    		PHARM_URL = "http://apis.data.go.kr/1230000/ScsbidInfoService/getScsbidListSttusCnstwk"; 
	            PHARM_DATA = "inqryDiv=3&inqryBgnDt="+startDt+"&inqryEndDt="+endDt+"&numOfRows=100&pageNo="+i;
	    	}
	        
	        URL url = new URL(getURLParam(null));
	        
	        XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
	        factory.setNamespaceAware(true);
	        XmlPullParser xpp = factory.newPullParser();
	        BufferedInputStream bis = new BufferedInputStream(url.openStream());
	        xpp.setInput(bis, "utf-8");
	        
	        String tag = null;
	        int event_type = xpp.getEventType();
	        
	        ArrayList<String> list = new ArrayList<String>();
	        ParamMap paramMap2 = new ParamMap();
	        
	        double totalCount = 0;
	        while (event_type != XmlPullParser.END_DOCUMENT) {
	            if (event_type == XmlPullParser.START_TAG) {
	                tag = xpp.getName();
	               // System.out.println("if1===>"+tag);
	            } else if (event_type == XmlPullParser.TEXT) {
	                
	                if(tag.equals("totalCount")){
	                	totalCount = Double.parseDouble(xpp.getText())/100;
	                	pageNo = (int) Math.ceil(totalCount);
	                	
	                }
	                
	                paramMap2.addParameter(tag, xpp.getText());
	                
	            } else if (event_type == XmlPullParser.END_TAG) {
	                tag = xpp.getName();
	                
	                if (tag.equals("item")) {
	                	try {
	        	        	
	        	        	if(announcementMngService.insertNoticeBaseFinal(paramMap2)>0) {
			           			if(code.equals("cn")) {
			           				finalCnt++;
			           			}
			       	          //System.out.println("success!");
			       	 		}
	                		
						} catch (Exception e) {
							// TODO: handle exception
						}
		           		
		           		
		           		paramMap2 = new ParamMap();
	                }
	            }
	 
	            event_type = xpp.next();
	        }
		}
    	
    	return rank;
    }
    
    private String getURLParam(String search){
        String url = PHARM_URL+"?"+PHARM_DATA+"&ServiceKey=Bt%2F7L%2FZHfSJZHJLxIFBo88RVoaxy2MmDfOl5Xw0%2Bjx851MAq17BRGuDKB%2FduRcCAXGiA4WB2YtWyc5KX7k2Oyg%3D%3D";
        if(search != null){
        url = url+"&yadmNm"+search;
        }
        
        //System.out.println(url);
        return url;
    }
}
