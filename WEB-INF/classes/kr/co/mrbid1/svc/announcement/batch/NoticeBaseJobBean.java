package kr.co.mrbid1.svc.announcement.batch;

import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.URL;
import java.net.URLConnection;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;
import java.util.Set;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.svc.announcement.service.AnnouncementMngService;
import kr.co.mrbid1.svc.announcement.service.ApiService;
import kr.co.mrbid1.svc.member.service.RivalMemberService;

import org.apache.commons.collections.map.LinkedMap;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.http.HttpResponse;
import org.apache.http.NameValuePair;
import org.apache.http.client.HttpClient;
import org.apache.http.client.entity.UrlEncodedFormEntity;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.message.BasicNameValuePair;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;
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
 * 기타발주처 공고 수집 스케쥴러실행
 *
 * @author PHJ
 * @since 2016.01.22
 * @version 1.0
 * @see
 */
@Controller
public class NoticeBaseJobBean extends QuartzJobBean {
	protected Logger logger = LogManager.getLogger(getClass());
	
	//국방부 시설 경쟁입찰공고 목록
    public static String PHARM_URL = ""; 
    public static String PHARM_DATA = "";
//    public static String KEY = "ahy2jeesQPj%2FU58va0GKMSMp9sK6LpX9sPhgW%2BJJyXD33sQr2s0xcPe7Az3HT1MH4XOo63DywC6RBVR8O1LUgQ%3D%3D";
    public static String KEY = "Bt%2F7L%2FZHfSJZHJLxIFBo88RVoaxy2MmDfOl5Xw0%2Bjx851MAq17BRGuDKB%2FduRcCAXGiA4WB2YtWyc5KX7k2Oyg%3D%3D";
	
	private ApiService apiService;
	private AnnouncementMngService announcementMngService;
	private RivalMemberService rivalMemberService;
	
	public static String startDt = "";
	public static String endDt = "";
	public static int insertCmCnt = 0; //시설 경쟁 입찰
	public static int insertOtCnt = 0; //시설 공개수의협상계획 입찰
	public static int resultCnt = 0; //개찰정보

	@Override
	protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
		logger.info("국방부 입찰공고 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		Calendar calendar = Calendar.getInstance();
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//calendar.add(Calendar.DATE, 7);
    	calendar.add(Calendar.MONTH,1);
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//국방부 시설경쟁입찰공고 목록
    	/*try {
			getBidPblancInfoService("cm");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}*/
    	
    	//국방부 시설 공개수의협상계획 목록
    	try {
			getBidPblancInfoService("ot");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    	//국방부 시설경쟁입찰공고 상세정보
    	/*try {
			selectBidPblancInfoService("cm");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}*/
    	
    	
    	//국방부 시설 공개수의협상계획 상세정보
    	try {
			selectBidPblancInfoService("ot");
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
		try {
			setTNoticeBase();
		} catch (Exception e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		} //공고정보
		
		//setTNoticeResult(); //입찰결과, 302 Found 중지처리
		
		logger.info("국방부 시설경쟁입찰공고 등록건수 : " + insertCmCnt);
		logger.info("국방부 공개수의협상계획 등록건수 : " + insertOtCnt);
		logger.info("국방부 개찰정보 등록건수 : " + resultCnt);
		logger.info("국방부 입찰공고 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
		
		logger.info("한국도로공사 자동수집 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		try {
			//getEbid(); //한국도로공사 입찰, 2023.07.10 404오류 확인, 주석처리
			//getEbidResult(); //한국도로공사 개찰
			//getEbidKra(); //한국마사회 입찰
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		logger.info("한국도로공사 자동수집 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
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
     * 국방부 > 시설 입찰공고 목록 API
     * @throws Exception
     */
    @RequestMapping(value="/getBidPblancInfoService")
    public void getBidPblancInfoService(String code) throws Exception {
    	code = "ot";
    	Calendar calendar = Calendar.getInstance();
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//calendar.add(Calendar.DATE, 7);
    	calendar.add(Calendar.MONTH,1);
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	int pageNo = 1;
    	for (int i = 1; i <= pageNo; i++) {
    		if(code.equals("cm")){
        		//시설 경쟁입찰공고
        		PHARM_URL = "http://openapi.d2b.go.kr/openapi/service/BidPblancInfoService/getFcltyCmpetBidPblancList"; 
                PHARM_DATA = "opengDateBegin="+startDt+"&opengDateEnd="+endDt+"&numOfRows=1000";
        	}else if(code.equals("ot")){
        		//시설 공개수의협상계획
        		PHARM_URL = "http://openapi.d2b.go.kr/openapi/service/BidPblancInfoService/getFcltyOthbcVltrnNtatPlanList"; 
                //PHARM_DATA = "ntatComptDateBegin="+startDt+"&ntatComptDateEnd="+endDt+"&numOfRows=1000&pageNo="+i;
                PHARM_DATA = "prqudoPresentnClosDateBegin="+startDt+"&prqudoPresentnClosDateEnd="+endDt+"&numOfRows=1000&pageNo="+i;
        	}
            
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
            LinkedList<LinkedHashMap> resultList = new LinkedList<LinkedHashMap>();
            ParamMap paramMap2 = new ParamMap();
            
            double totalCount = 0;
            String addr = null;
            while (event_type != XmlPullParser.END_DOCUMENT) {
                if (event_type == XmlPullParser.START_TAG) {
                    tag = xpp.getName();
                    //System.out.println("if1===>"+tag);
                } else if (event_type == XmlPullParser.TEXT) {
                	if(tag.equals("totalCount")){
	                	totalCount = Double.parseDouble(xpp.getText())/1000;
	                	pageNo = (int) Math.ceil(totalCount);
	                }
                    
                    if(tag.equals("lnmAdres")){
                        addr = xpp.getText();
                    }
                    
                    paramMap.put(tag, xpp.getText());
                    paramMap2.addParameter(tag, xpp.getText());
                    
                  //  System.out.println(xpp.getText());
                } else if (event_type == XmlPullParser.END_TAG) {
                    tag = xpp.getName();
                 //   System.out.println(tag);
                    if (tag.equals("item")) {
                       // list.add(addr);
                    	resultList.add(paramMap);
                    	paramMap = new LinkedHashMap<String, String>();
                    	
                    	paramMap2.setParameter("code",code);
                    	paramMap2.setParameter("url",getURLParam(null));
    	           		if (apiService.insertBidPblancInfoService(paramMap2)) {
    	           			if(code.equals("cm")) insertCmCnt++;
    	           			else insertOtCnt++;
    	       	          //System.out.println("success!");
    	       	 		} 
    	           		
    	           		paramMap2 = new ParamMap();
                    }
                }
     
                event_type = xpp.next();
            }
    	}
    }
    
    /**
     * 국방부 > 입찰공고정보서비스 상세조회 입력
     * 1) 입찰정보 db 조회
     * 2) 상세정보 API
     * @return
     * @throws Exception 
     */
    public void selectBidPblancInfoService(String code) throws Exception {
    	if(code.equals("cm")){
    		PHARM_URL = "http://openapi.d2b.go.kr/openapi/service/BidPblancInfoService/getFcltyCmpetBidPblancDetail";
    	}else if(code.equals("ot")){
    		PHARM_URL = "http://openapi.d2b.go.kr/openapi/service/BidPblancInfoService/getFcltyOthbcVltrnNtatPlanDetail";
    	}
    	
		ParamMap paramMap = new ParamMap();

		//입찰정보 db 조회
		paramMap.setParameter("code", code);
		ResultDataList resultList = apiService.selectBidPblancInfoService(paramMap); 
		for (ResultDataMap map : resultList) {
			ParamMap tempMap = new ParamMap();
			Set<Entry<String, Object>> set = map.entrySet();
			Iterator<Entry<String, Object>> it = set.iterator();
			
			while (it.hasNext()) {
				Entry<String, Object> e = (Map.Entry<String, Object>)it.next();
				tempMap.addParameter(e.getKey(), e.getValue());
			}
			
			PHARM_DATA = tempMap.toString();
			updateBidPblancInfoService(); //상세정보 update
		}
    }
    
    /**
     * 국방부 시설경쟁입찰공고 상세 update
     * @throws Exception
     */
    public void updateBidPblancInfoService() throws Exception {
        URL url = new URL(getURLParam(null));
        
        XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
        factory.setNamespaceAware(true);
        XmlPullParser xpp = factory.newPullParser();
        BufferedInputStream bis = new BufferedInputStream(url.openStream());
        xpp.setInput(bis, "utf-8");
        
        String tag = null;
        int event_type = xpp.getEventType();
        String[] data = {"pblictInstt", "cntrwkSe", "cntrwkSumry","budgetAmount","scale","lc","cntrwkPd","bidMth","preaudtTrgetAt","sucbidrDecsnMth",
        		"copertnOutsrcFlflMthd","preaudtClosDt","bidPartcptReqstClosDt","bidPlace","registJdgmnPnttm","sptDcMeetngDt","sptDcMeetngPlace",
        		"chargerNm", "chargerCttpc","areaLmttList","lcnsLmttList","pblancNo","pblancOdr",
        		"demandYear","prqudoPresentnClosDt","ntatPlace","ntatStle","bsisPreparPc","asessRtLwlt","asessRtUplmt","scsbidLwltRt"};
       
        ParamMap paramMap = new ParamMap();
        paramMap.put("detailUrl", getURLParam(null));
        
        while (event_type != XmlPullParser.END_DOCUMENT) {
            if (event_type == XmlPullParser.START_TAG) {
                tag = xpp.getName();
            } else if (event_type == XmlPullParser.TEXT) {
                for(String tempArray : data){
                	if(tempArray.equals(tag)){
                		 paramMap.put(tag, xpp.getText());
                	}
                }
            } else if (event_type == XmlPullParser.END_TAG) {
                tag = xpp.getName();
                if (tag.equals("item")) {
                	try {
                		if (apiService.updateBidPblancInfoService(paramMap)) {
      	       	          System.out.println("success!");
      	       	 		}
					} catch (Exception e) {
						// TODO: handle exception
					}
	           		
	           		paramMap = new ParamMap();
                }
            }
 
            event_type = xpp.next();
            
        }
    }
    
    /**
     * 한국도로공사 > 입찰공고 목록 API(공고일 검색)
     * @throws Exception
     */
    @RequestMapping(value="/getEbid")
    public void getEbid() throws Exception {
    	String debug = ""; //테스트 Y
    	
    	Calendar calendar = Calendar.getInstance();
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -30);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//전체페이지수 확인
    	String paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidNoti/bidNotiCompanyList.jsp?status=Z&s_noti_date="+startDt+"&e_noti_date="+endDt;
        Document doc = Jsoup.connect(paramURL).get();
    	
    	Elements titlesPage = doc.select("div.totalCount_001");
    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
    	int totalPage = Integer.parseInt(tempStr.substring(tempStr.lastIndexOf("/")+1,tempStr.length()-1));
    	
    	//페이지수만큼 목록정보 가져오기
    	for(int pageNo=1;pageNo<=totalPage; pageNo++){
            doc = Jsoup.connect(paramURL+"&page="+pageNo+"&startnum="+((pageNo*10)-9)+"&endnum="+(pageNo*10)).get();
            Elements titles = doc.select("table.table_common_hover");
            for(Element e:titles){
        		Iterator<Element> iterElem = e.getElementsByTag("tbody").iterator();
        		
        		while(iterElem.hasNext()){
        			Elements titles2 = iterElem.next().getAllElements();
        			
        			//공고번호 
        			String noticeNumberOrg = (titles2.get(3).getElementsByTag("td").text());
        			String noticeNumber = (titles2.get(3).getElementsByTag("td").text()).replace("-", "");
        			
        			//상태(취소공고,공고중,정정공고중)
        			String status = titles2.get(12).getElementsByTag("td").text();
        			
        			//공고번호 중복 검색
        			ParamMap isMap = new ParamMap();
        			isMap.setParameter("noticeNumber",noticeNumberOrg);
        	    	Boolean isDuplication = announcementMngService.isDuplicationNoticeNumber(isMap);
        	    	
        	    	//계약방법
        			ParamMap paramMap = new ParamMap();
        			paramMap.setParameter("cntrctMth",titles2.get(10).getElementsByTag("td").text());
        			ResultDataMap resultMap = apiService.getContractMethod(paramMap);
					if(resultMap != null){
						isMap.put("contractMethod", resultMap.getString("number"));
					}
					
					//공고기관-한국도로공사
					isMap.put("noticeOrgan", "7");
					
					//발주공고기관
					isMap.put("organOrder", "한국도로공사");
					
					//실수요기관
					isMap.put("organReal", "한국도로공사 "+titles2.get(4).getElementsByTag("td").text());
        	    	
        			if(status.equals("취소공고")){
        				
        				isMap.put("noticeChasu", announcementMngService.getNoticeChasu(isMap)+1);
        				isMap.put("noticeType", "2");
        				
        				try {
    	    				//취소공고는 update 처리함
    						announcementMngService.updateBiddingInfoAPI(isMap);
    	    				logger.info("한국도로공사 취소update==>공고번호:"+isMap.getParameter("noticeNumber"));
    					} catch (Exception ex) {
    						// TODO: handle exception
    						logger.info("한국도로공사 취소등록오류==>공고번호:"+isMap.getParameter("noticeNumber"));
    					}
        			}else{
        				isMap.put("noticeType", "0"); 
        				int chasu = 1;
        				
        				if(status.equals("정정공고중")){
            				//2016.10.06 이민재 부장님 요청 사항
            				isMap.put("noticeType", ""); //중복제거에서 조건 예외처리하도록 추가..
            				chasu = announcementMngService.getNoticeChasu(isMap)+1;
            				isMap.put("noticeChasu", chasu);
            				
            				//차수증가값으로 중복확인
            				isDuplication = announcementMngService.isDuplicationNoticeNumber(isMap);
            				
            				isMap.put("noticeType", "1");
        				}
        				
            	    	if(debug.equals("Y")){ //테스트용
            	    		isDuplication = false;
            	    	}
            	    	
            	    	if(!isDuplication){
            	    		isMap.putAll(getEbidSub(noticeNumber, chasu)); //넘겨받은 값 저장
            	    		isMap.put("noticeLowLimit","0");
            	    		isMap.put("perLowLimit","0");
            	    		isMap.put("perHighLimit","0");
            	    		isMap.setParameter("debug",debug); //테스트용
            	    		//==========================================================
                			// 공고 기본 정보 insert
                			//==========================================================
                			try {
                				announcementMngService.insertServerAPI(isMap);
                				logger.info("한국도로공사 등록==>공고번호:"+isMap.getParameter("noticeNumber"));
            				} catch (Exception ex) {
            					// TODO: handle exception
            					logger.info("한국도로공사 등록오류==>공고번호:"+isMap.getParameter("noticeNumber"));
            				}
            	    	}//end if
        			}//end else
        		}//end while
            }//end for
    	}//end for 목록
    }
    
    /**
     * 한국도로공사 입찰공고 상세정보
     * @param code
     * @throws Exception
     */
    public ParamMap getEbidSub(String noticeNumber, int chasu) throws Exception {
    	ParamMap rateMap = new ParamMap();
    	
    	//상세정보
    	String paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidNoti/bidNotiCompanyRead.jsp?notino="+noticeNumber+"&bidno=1&bidseq="+chasu;
    	Document doc = Jsoup.connect(paramURL).get();
    	Elements titles = doc.select("div.content_areas");
        for(Element e:titles){
    		Iterator<Element> iterElem = e.getElementsByTag("table").iterator();
    		
    		while(iterElem.hasNext()){
    			Elements titles2 = iterElem.next().getAllElements();
    			
    			if("입찰 개요".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//공고명
    				rateMap.put("noticeName", titles2.get(11).getElementsByTag("td").text());
    			}else if("입찰 구분".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//전자입찰
    				if("전자입찰".equals(titles2.get(10).getElementsByTag("td").text())){
    					rateMap.put("bidType", "0");
    				}else{
    					rateMap.put("bidType", "1");
					}
    				
    				//기초금액(설계금액)
    				rateMap.put("basePrice", (titles2.get(20).getElementsByTag("td").text()).replace("원", "").replace(",", "").trim());
    			}else if("복수예비가격".equals(titles2.get(1).getElementsByTag("caption").text())){
    				String price1 = titles2.get(6).getElementsByTag("td").text();
    				rateMap.setParameter("price1",price1.replace(",", "").trim());
    				String price2 = titles2.get(7).getElementsByTag("td").text();
    				rateMap.setParameter("price2",price2.replace(",", "").trim());
    				String price3 = titles2.get(8).getElementsByTag("td").text();
    				rateMap.setParameter("price3",price3.replace(",", "").trim());
    				String price4 = titles2.get(9).getElementsByTag("td").text();
    				rateMap.setParameter("price4",price4.replace(",", "").trim());
    				String price5 = titles2.get(10).getElementsByTag("td").text();
    				rateMap.setParameter("price5",price5.replace(",", "").trim());
    				String price6 = titles2.get(12).getElementsByTag("td").text();
    				rateMap.setParameter("price6",price6.replace(",", "").trim());
    				String price7 = titles2.get(13).getElementsByTag("td").text();
    				rateMap.setParameter("price7",price7.replace(",", "").trim());
    				String price8 = titles2.get(14).getElementsByTag("td").text();
    				rateMap.setParameter("price8",price8.replace(",", "").trim());
    				String price9 = titles2.get(15).getElementsByTag("td").text();
    				rateMap.setParameter("price9",price9.replace(",", "").trim());
    				String price10 = titles2.get(16).getElementsByTag("td").text();
    				rateMap.setParameter("price10",price10.replace(",", "").trim());
    				String price11 = titles2.get(18).getElementsByTag("td").text();
    				rateMap.setParameter("price11",price11.replace(",", "").trim());
    				String price12 = titles2.get(19).getElementsByTag("td").text();
    				rateMap.setParameter("price12",price12.replace(",", "").trim());
    				String price13 = titles2.get(20).getElementsByTag("td").text();
    				rateMap.setParameter("price13",price13.replace(",", "").trim());
    				String price14 = titles2.get(21).getElementsByTag("td").text();
    				rateMap.setParameter("price14",price14.replace(",", "").trim());
    				String price15 = titles2.get(22).getElementsByTag("td").text();
    				rateMap.setParameter("price15",price15.replace(",", "").trim());
    			}else if("입찰진행순서".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//입찰참가자격 등록마감일시
					String bidPartcptRegistClosDt = titles2.get(5).getElementsByTag("td").text();
					bidPartcptRegistClosDt = bidPartcptRegistClosDt.split("~")[1].trim();
					rateMap.put("bidJoinFinishTimeDate", bidPartcptRegistClosDt.substring(0, 10));
					rateMap.put("bidJoinFinishTimeHour", bidPartcptRegistClosDt.substring(11, 13));
					rateMap.put("bidJoinFinishTimeMin", bidPartcptRegistClosDt.substring(14, 16));
					
					//입찰개시일시
					String startBidTime = titles2.get(8).getElementsByTag("td").text();
					startBidTime = startBidTime.split("~")[0].trim();
					rateMap.put("startBidTimeDate", startBidTime.substring(0, 10));
					rateMap.put("startBidTimeHour", startBidTime.substring(11, 13));
					rateMap.put("startBidTimeMin", startBidTime.substring(14, 16));
					
					//투찰마감일시
					String closeBidTime = titles2.get(8).getElementsByTag("td").text();
					closeBidTime = closeBidTime.split("~")[1].trim();
					rateMap.put("closeBidTimeDate", closeBidTime.substring(0, 10));
					rateMap.put("closeBidTimeHour", closeBidTime.substring(11, 13));
					rateMap.put("closeBidTimeMin", closeBidTime.substring(14, 16));
					
    				//개찰일시
    				String opengDt = (titles2.get(11).getElementsByTag("td").text()).trim();
    				rateMap.put("openBidTimeDate", opengDt.substring(0, 10));
    				rateMap.put("openBidTimeHour", opengDt.substring(11, 13));
    				rateMap.put("openBidTimeMin", opengDt.substring(14, 16));
    				
    				//기타발주처 : 1
    				rateMap.put("inputType","1");
    				
    				//접근성
    				rateMap.put("area1","00");
    				
    				//자체 검수 여부
    				rateMap.put("noticeCheckYn","N");
    			}
    		}
        }
        
        return rateMap;
    }
    
    /**
     * 한국도로공사 개찰정보
     * @param code
     * @throws Exception
     */
    @RequestMapping(value="/getEbidResult")
    public void getEbidResult() throws Exception {
    	String debug = ""; //테스트 Y
    	
    	Calendar calendar = Calendar.getInstance();
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -7);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//전체페이지수 확인
    	String paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidResult/bidResultList.jsp?status=Z&s_noti_date="+startDt+"&e_noti_date="+endDt;
        Document doc = Jsoup.connect(paramURL).get();
    	
    	Elements titlesPage = doc.select("div.totalCount_001");
    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
    	int totalPage = Integer.parseInt(tempStr.substring(tempStr.lastIndexOf("/")+1,tempStr.length()-1));
    	//TEST 데이터
    	/*ParamMap isMap = new ParamMap();
    	isMap.setParameter("noticeNumber","2018-10055");
    	ResultDataMap noticeMap = announcementMngService.getNoticeInfo(isMap);
		if(noticeMap!=null){
			String number = noticeMap.getString("number");
			String noticeNumber = "201810055";//테스트
			isMap.putAll(getEbidSubResult(noticeNumber)); //넘겨받은 값 저장
			//개찰정보 등록
			isMap.put("anaAdminName", "server");
			isMap.put("number", number);
	    	//announcementMngService.updateSuccessBidInfo(isMap);
		}*/
		
    	
    	//페이지수만큼 목록정보 가져오기
    	int startnum=1;
    	for(int pageNo=1;pageNo<=totalPage; pageNo++){
    		if(pageNo>1) startnum=startnum+10;
    		int endnum=10*pageNo;
            doc = Jsoup.connect(paramURL+"&page="+pageNo+"&startnum="+startnum+"&endnum="+endnum).get();
            Elements titles = doc.select("table.table_common_hover");
            for(Element e:titles){
        		Iterator<Element> iterElem = e.getElementsByTag("tbody").iterator();
        		
        		while(iterElem.hasNext()){
        			Elements titles2 = iterElem.next().getAllElements();
        			
        			//공고번호 중복 검색
        			ParamMap isMap = new ParamMap();
        			isMap.setParameter("noticeNumber",titles2.get(3).getElementsByTag("td").text());
        			ResultDataMap noticeMap = announcementMngService.getNoticeInfo(isMap);
        			if(noticeMap!=null){
        				String isResult = noticeMap.getString("isResult"); //개찰결과
            			String number = noticeMap.getString("number");
            			
            			isMap.put("number", number);
            			
            			if(isResult.equals("N")){
            				//공고번호 
            				String noticeNumber = (titles2.get(3).getElementsByTag("td").text()).replace("-", "");
            				isMap.putAll(getEbidSubResult(noticeNumber)); //넘겨받은 값 저장
                			
                			//개찰정보 등록
                			isMap.put("anaAdminName", "server");
            				
            		    	announcementMngService.updateSuccessBidInfo(isMap);
            			}
        			}
        		}//end while
            }//end for
    	}//end for 목록
    	
    }
    
    /**
     * 한국도로공사 개찰정보 상세
     * @param noticeNumber
     * @return
     * @throws Exception
     */
    public ParamMap getEbidSubResult(String noticeNumber) throws Exception {
    	ParamMap rateMap = new ParamMap();
    	
    	//상세정보
    	String paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidResult/bidResultDetail.jsp?notino="+noticeNumber+"&bidno=1&bidseq=1";
    	Document doc = Jsoup.connect(paramURL).get();
    	Elements titles = doc.select("div.content_areas");
    	LinkedList<LinkedHashMap> resultList1 = new LinkedList<LinkedHashMap>();
    	LinkedList<LinkedHashMap> resultList2 = new LinkedList<LinkedHashMap>();
        for(Element e:titles){
    		Iterator<Element> iterElem = e.getElementsByTag("table").iterator();
    		
    		while(iterElem.hasNext()){
    			Elements titles2 = iterElem.next().getAllElements();
    			
    			if("입찰정보".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//기초금액(설계가격)
    				rateMap.setParameter("BasePrice",titles2.get(5).getElementsByTag("td").text().replace(",",""));
    				//예정가격
    				rateMap.setParameter("PrePrice",titles2.get(15).getElementsByTag("td").text().replace(",",""));
    				
    				//추첨예가 update
    				String ckPrice1 = titles2.get(9).getElementsByTag("td").text().replace(",","");
    				String ckPrice2 = titles2.get(10).getElementsByTag("td").text().replace(",","");
    				String ckPrice3 = titles2.get(11).getElementsByTag("td").text().replace(",","");
    				String ckPrice4 = titles2.get(12).getElementsByTag("td").text().replace(",","");
    				
    				ParamMap paramMap = new ParamMap();
    				paramMap.setParameter("noticeNumber",noticeNumber);
    				ResultDataMap prePrice =apiService.getPrePrice(paramMap);
    				if(prePrice!=null){
    					paramMap.putAll(prePrice);
        				
        				for (String price : prePrice.keySet()) {
        					if(price.startsWith("price")){
        						if(ckPrice1.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}else if(ckPrice2.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}else if(ckPrice3.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}else if(ckPrice4.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}
        					}
    					}
        				
        				rateMap.putAll(paramMap); //복수예가 업데이트
    				}
    			}else if("입찰업체".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//1순위 확인
    				String ckValue0 = titles2.get(12).getElementsByTag("td").text(); //업체명
    				String ckValue1 = titles2.get(13).getElementsByTag("td").text(); //대표자
    				String ckValue2 = titles2.get(14).getElementsByTag("td").text().replace(",","").trim(); //투찰금액
    				
    				//투찰업체현황
    				paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidResult/bidResult.jsp?p_notino="+noticeNumber+"&p_bidno=1&p_bidseq=1";
    				doc = Jsoup.connect(paramURL).get();
    		    	
    		    	Elements titlesPage = doc.select("div.totalCount_001");
    		    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
    		    	int totalPage = Integer.parseInt(tempStr.replace("총","").replace("건","").trim());
    		    	int startnum=1;
    		    	
    		    	ParamMap tempMap1 = new ParamMap(); //1순위 업체부터 이후 업체 등록
    		    	ParamMap tempMap2 = new ParamMap(); 
    		    	String tempMapSet = "N"; //1순위 업체 등록 시작
    		    	for(int i=1; i<=Math.ceil((double)totalPage/10);i++){
    		    		if(i>1) startnum=startnum+10;
    		    		int endnum=10*i;
    		    		
    		    		paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidResult/bidResult.jsp?p_notino="+noticeNumber+"&p_bidno=1&p_bidseq=1&page="+i+"&startnum="+startnum+"&endnum="+endnum;
    		    		doc = Jsoup.connect(paramURL).get();
    		    		Elements subElm = doc.select("tr");
    		    		for(Element el:subElm){
    		    			Elements tdEl = el.getAllElements();
    		    			//회사명
    		    			String mp_c_name = tdEl.get(2).getElementsByTag("td").text();
    		    			//대표자
    		    			String mp_president = tdEl.get(3).getElementsByTag("td").text();
    		    			//사업자번호
    		    			String mp_busy_num = tdEl.get(4).getElementsByTag("td").text().replace("-","").trim();
    		    			//투찰금액
    		    			String tempCkValue2 = tdEl.get(5).getElementsByTag("td").text().replace(",","").trim();
    		    			
    		    			if(StringUtils.isNotEmpty(tempCkValue2)){
    		    				LinkedHashMap tempMap = new LinkedHashMap(); 
        		    			tempMap.addParameter("mp_c_name", mp_c_name);
    		    				tempMap.addParameter("mp_president", mp_president);
    		    				tempMap.addParameter("mp_busy_num", mp_busy_num);
    		    				tempMap.addParameter("tempCkValue2", tempCkValue2);
    		    				
        		    			if(tempMapSet.equals("N")){
        		    				//1순위 업체인지 확인
            		    			if(ckValue2.equals(tempCkValue2)){
            		    				//1순위 업체부터 이후 업체 등록
            		    				tempMapSet="Y";
            		    				resultList1.add(tempMap);
            		    			}else{
            		    				resultList2.add(tempMap);
            		    			}
        		    			}else{
        		    				resultList1.add(tempMap);
        		    			}
    		    			}
    		    		}//end for
    		    	}//end for
    			}
    		}
        }
        
        //참가업체 문자열 만들기
        StringBuffer rankList = new StringBuffer();
        int i=1;
        for (LinkedHashMap linkedHashMap : resultList1) {
        	String tempStr = i+"|"+linkedHashMap.get("mp_busy_num")+"|"+linkedHashMap.get("mp_c_name")+"|"+linkedHashMap.get("mp_president");
        	
        	if(StringUtils.isEmpty((String)linkedHashMap.get("tempCkValue2"))){
        		tempStr = tempStr.concat("||");
        	}else{
        		Double preRate = ((Double.parseDouble((String) linkedHashMap.get("tempCkValue2"))/rateMap.getDouble("PrePrice"))*100);
            	String rate = String.format("%.4f", preRate);
            	tempStr = tempStr.concat("|"+linkedHashMap.get("tempCkValue2")+"|"+rate);
        	}
        	
        	tempStr = tempStr.concat("|||||\t");
        	
        	rankList.append(tempStr);
        	i++;
		}
        
        for (LinkedHashMap linkedHashMap : resultList2) {
        	String tempStr = i+"|"+linkedHashMap.get("mp_busy_num")+"|"+linkedHashMap.get("mp_c_name")+"|"+linkedHashMap.get("mp_president");
        	
        	if(StringUtils.isEmpty((String)linkedHashMap.get("tempCkValue2"))){
        		tempStr = tempStr.concat("||");
        	}else{
        		Double preRate = ((Double.parseDouble((String) linkedHashMap.get("tempCkValue2"))/rateMap.getDouble("PrePrice"))*100);
            	String rate = String.format("%.4f", preRate);
            	tempStr = tempStr.concat("|"+linkedHashMap.get("tempCkValue2")+"|"+rate);
        	}
        	
        	tempStr = tempStr.concat("|||||\t");
        	
        	rankList.append(tempStr);
        	i++;
		}
        
        rateMap.setParameter("rankList",rankList.toString());
        return rateMap;
    }
    
    private String getURLParam(String search){
        String url = PHARM_URL+"?"+PHARM_DATA+"&ServiceKey="+KEY;
        if(search != null){
        url = url+"&yadmNm"+search;
        }
        
        return url;
    }
    
    @RequestMapping(value="/setTNoticeBase")
    public void setTNoticeBase() throws Exception {
    	selectBidPblancInfoService("ot");
    	
    	int noticeCnt = 0; //등록건수
		// TODO Auto-generated method stub
    	ParamMap paramMap = new ParamMap();
//    	paramMap.setParameter("g2bPblancNo","2016HCM00142016-03977"); //G2b공고번호
//    	paramMap.setParameter("g2bPblancOdr","01"); //G2b공고차수
//    	paramMap.setParameter("cntrwkNo","2016-09353"); //수의계약 번호
    	String debug = ""; //테스트 Y
    	String docTest = ""; //테스트 문서등록
    	
    	logger.info("국방부 웹DB 이관 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
    	
    	Calendar calendar = Calendar.getInstance();
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//calendar.add(Calendar.DATE, 7);
    	calendar.add(Calendar.MONTH,1);
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//개찰일자로 조회
    	if(!debug.equals("Y")){
    	paramMap.setParameter("opengDateBegin",startDt);
    	paramMap.setParameter("opengDateEnd",endDt);
    	paramMap.setParameter("webYN","N");
    	paramMap.setParameter("updateYN","Y");
    	}
    	paramMap.setParameter("code","ot"); //수의만 등록
    	
		ResultDataList resultList = apiService.getBidPblancInfoService(paramMap);
		for (ResultDataMap map : resultList) {
			ParamMap tempMap = new ParamMap();
			
			ParamMap isMap = new ParamMap();
			String code = map.getString("code");
			//2021-05-12 김지현 과장 요청 - 수의 공고만 수집되도록 함
			/*if(code.equals("cm")){
				//경쟁입찰
				isMap.setParameter("noticeNumber",map.getString("g2bPblancNo"));
				isMap.setParameter("noticeChasu",map.getString("g2bPblancOdr"));
				
				//취소공고는 차수가 변경되지 않고 오기때문에 확인후 업데이트 처리함
				if((map.getString("pblancSe")).equals("취소공고")){
					isMap.setParameter("noticeType","2");
					
					try {
	    				//취소공고는 update 처리함
						isMap.setParameter("code",map.getString("code"));
						isMap.setParameter("g2bPblancNo",map.getString("g2bPblancNo"));
						isMap.setParameter("g2bPblancOdr",map.getString("g2bPblancOdr"));
						
						if(!debug.equals("Y")){
						announcementMngService.updateBiddingInfoAPI(isMap);
	    				logger.info("취소update==>공고번호:"+isMap.getParameter("noticeNumber")+" 공고차수:"+isMap.getParameter("noticeChasu"));
	    				noticeCnt++;
						}
					} catch (Exception e) {
						// TODO: handle exception
						System.out.println(e);
						logger.info("취소등록오류==>공고번호:"+isMap.getParameter("noticeNumber")+" 공고차수:"+isMap.getParameter("noticeChasu"));
					}
				}
			}else{
				//공개수의
				isMap.setParameter("noticeNumber",map.getString("cntrwkNo"));
			}*/
			
			if(code.equals("cm")){
				continue;
			}else{
				//공개수의
				isMap.setParameter("noticeNumber",map.getString("cntrwkNo"));
			}
			
			//공고번호 중복 검색
	    	Boolean isDuplication = announcementMngService.isDuplicationNoticeNumber(isMap);
	    	
	    	if(debug.equals("Y")){ //테스트용
	    		isDuplication = false;
	    	}
	    	
	    	if(!isDuplication){
	    		Set<Entry<String, Object>> set = map.entrySet();
    			Iterator<Entry<String, Object>> it = set.iterator();
    			
    			while (it.hasNext()) {
    				Entry<String, Object> e = (Map.Entry<String, Object>)it.next();
    				
    				//공고번호
					tempMap.addParameter("noticeNumber", isMap.getParameter("noticeNumber"));
					//공고차수
					tempMap.addParameter("noticeChasu", isMap.getParameter("noticeChasu"));
					
					//2021-05-12 김지현 과장 요청 - 수의 공고만 수집되도록 함
					/*if(code.equals("cm")){
						if(e.getKey().equals("bidStle")){
	    					//BidType              -- 입찰분류(0=>전자, 1=>방문)
	    					if((((String)e.getValue()).trim()).equals("전자입찰")){
	    						tempMap.addParameter("bidType", "0");
	    					}else{
	    						tempMap.addParameter("bidType", "1");
	    					}
	    				}else if(e.getKey().equals("baseAmnt")){
	    					//기초금액
	    					tempMap.addParameter("basePrice", e.getValue());
	    				}else if(e.getKey().equals("bidPartcptRegistClosDt")){
	    					//입찰참가자격등록마감일시
	    					String bidPartcptRegistClosDt = (String) e.getValue();
	    					tempMap.addParameter("bidJoinFinishTimeDate", bidPartcptRegistClosDt.substring(0, 4)+"-"+bidPartcptRegistClosDt.substring(4, 6)+"-"+bidPartcptRegistClosDt.substring(6, 8));
	    					tempMap.addParameter("bidJoinFinishTimeHour", bidPartcptRegistClosDt.substring(8, 10));
	    					tempMap.addParameter("bidJoinFinishTimeMin", bidPartcptRegistClosDt.substring(10, 12));
	    				}else if(e.getKey().equals("biddocPresentnClosDt")){
	    					//입찰마감일시
	    					String biddocPresentnClosDt = (String) e.getValue();
	    					tempMap.addParameter("closeBidTimeDate", biddocPresentnClosDt.substring(0, 4)+"-"+biddocPresentnClosDt.substring(4, 6)+"-"+biddocPresentnClosDt.substring(6, 8));
	    					tempMap.addParameter("closeBidTimeHour", biddocPresentnClosDt.substring(8, 10));
	    					tempMap.addParameter("closeBidTimeMin", biddocPresentnClosDt.substring(10, 12));
	    				}
    				}*/
					
					//수의공고만 수집
					if(!code.equals("cm")){
    					if(e.getKey().equals("ntatStle")){
	    					//BidType              -- 입찰분류(0=>전자협상, 1=>방문)
	    					if((((String)e.getValue()).trim()).equals("전자협상")){
	    						tempMap.addParameter("bidType", "0");
	    					}else{
	    						tempMap.addParameter("bidType", "1");
	    					}
	    				}else if(e.getKey().equals("bsisPreparPc")){
	    					//기초금액
	    					tempMap.addParameter("basePrice", e.getValue());
	    				}else if(e.getKey().equals("prqudoPresentnClosDt")){
	    					//입찰참가자격등록마감일시
	    					String bidPartcptRegistClosDt = (String) e.getValue();
	    					tempMap.addParameter("bidJoinFinishTimeDate", bidPartcptRegistClosDt.substring(0, 4)+"-"+bidPartcptRegistClosDt.substring(4, 6)+"-"+bidPartcptRegistClosDt.substring(6, 8));
	    					tempMap.addParameter("bidJoinFinishTimeHour", bidPartcptRegistClosDt.substring(8, 10));
	    					tempMap.addParameter("bidJoinFinishTimeMin", bidPartcptRegistClosDt.substring(10, 12));
	    					
	    					//입찰마감일시
	    					String biddocPresentnClosDt = (String) e.getValue();
	    					tempMap.addParameter("closeBidTimeDate", biddocPresentnClosDt.substring(0, 4)+"-"+biddocPresentnClosDt.substring(4, 6)+"-"+biddocPresentnClosDt.substring(6, 8));
	    					tempMap.addParameter("closeBidTimeHour", biddocPresentnClosDt.substring(8, 10));
	    					tempMap.addParameter("closeBidTimeMin", biddocPresentnClosDt.substring(10, 12));
	    				}
    					 
    					tempMap.addParameter("noticeType", "0"); //입찰분류
    					tempMap.addParameter("contractMethod", "22"); //계약방법(수의)
    				}
    				
    				if(e.getKey().equals("pblancSe")){
    					//NoticeType           -- 입찰분류2(0:일반, 1:정정, 2:취소)
    					if((((String)e.getValue()).trim()).equals("정정공고")||(((String)e.getValue()).trim()).equals("재공고")){
    						tempMap.addParameter("noticeType", "1");
    					}else if((((String)e.getValue()).trim()).equals("취소공고")){
    						tempMap.addParameter("noticeType", "2");
    					}else{
    						tempMap.addParameter("noticeType", "0");
    					}
    				}else if(e.getKey().equals("cntrctMth")){
    					//TContractMethod 의 Number 값 (1등급… 7등급…취소…일괄…지명…제한경쟁) 계약방법
    					paramMap.setParameter("cntrctMth",e.getValue());
    					ResultDataMap resultMap = apiService.getContractMethod(paramMap);
    					if(resultMap != null){
    						tempMap.addParameter("contractMethod", resultMap.getString("number"));
    					}
    				}else if(e.getKey().equals("ornt")){
    					//공고기관
    					paramMap.setParameter("organName",e.getValue());
    					ResultDataMap resultMap = apiService.selectNoticeOrganSub(paramMap);
    					if(resultMap!=null && StringUtils.isNotEmpty(resultMap.getString("organKey"))){
    						tempMap.addParameter("noticeOrgan", resultMap.getString("organKey"));
    					}else{
    						tempMap.addParameter("noticeOrgan", "4");
    					}
    					
    					//발주공고기관
    					tempMap.addParameter("organOrder", e.getValue());
    					
    					//실수요기관
    					tempMap.addParameter("organReal", e.getValue());
    				}else if(e.getKey().equals("cntrwkNm")){
    					//공고이름
    					tempMap.addParameter("noticeName", e.getValue());
    				}else if(e.getKey().equals("opengDt")){
    					//개찰일시
    					String opengDt = (String) e.getValue();
    					tempMap.addParameter("openBidTimeDate", opengDt.substring(0, 4)+"-"+opengDt.substring(4, 6)+"-"+opengDt.substring(6, 8));
    					tempMap.addParameter("openBidTimeHour", opengDt.substring(8, 10));
    					tempMap.addParameter("openBidTimeMin", opengDt.substring(10, 12));
    				}else if(e.getKey().equals("sptDcMeetngDt")){
    					//현장설명회일시
    					String sptDcMeetngDt = (String) e.getValue();
    					tempMap.addParameter("explainTimeDate", sptDcMeetngDt.substring(0, 4)+"-"+sptDcMeetngDt.substring(4, 6)+"-"+sptDcMeetngDt.substring(6, 8));
    					tempMap.addParameter("explainTimeHour", sptDcMeetngDt.substring(8, 10));
    					tempMap.addParameter("explainTimeMin", sptDcMeetngDt.substring(10, 12));
    					
    					//현필여부(0->아님,1->현필)
    					tempMap.addParameter("explainLimit", "1");
    				}else if(e.getKey().equals("sptDcMeetngPlace")){
    					//현장설명회장소
    					tempMap.addParameter("explainPlace", e.getValue());
    				}else if(e.getKey().equals("lc")){
    					//위치
    					tempMap.addParameter("explainPlaceAddr", e.getValue());
    				}/*else if(e.getKey().equals("budgetAmount")){
    					//추정가격
    					tempMap.addParameter("assumPrice", e.getValue());
    				}*/
    				
    				//추정가격 2019-10-07 분석팀요청
					tempMap.addParameter("assumPrice", "0");
    				
    				//기타발주처 : 1
    				tempMap.addParameter("inputType","1");
    				
    				//접근성
    				tempMap.addParameter("area1","00");
    				
    				//자체 검수 여부
    				tempMap.addParameter("noticeCheckYn","N");
    				
    				tempMap.setParameter("noticeLowLimit","87.745");
					tempMap.setParameter("perLowLimit",0);
					tempMap.setParameter("perHighLimit",0);
    				
    				tempMap.addParameter(e.getKey(), e.getValue());
    			}
    			
    			//국방부 사이트에서 하한율 확인
    			/*String opengDt = tempMap.getString("opengDt").substring(0,8);
    			String paramURL = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=421&cfn=HI_PEB_PrePrice_Inf"
    					+ "&hidOrdrYear="+tempMap.getString("pblancYear")
    					+ "&hidDprtCode="+tempMap.getString("orntCode")
    					+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    					+ "&hidAnmtDivs="+tempMap.getString("pblancSeCode")
    					+ "&hidAnmtNumb="+tempMap.getString("pblancNo")
    					+ "&hidProgStat=25"
    					+ "&hidBidxDate="+opengDt
    					+ "&hidContMthd=C"
    					+ "&hidPdgnYsno=N"
    					+ "&hidBidxDateFrom="+opengDt
    					+ "&hidBidxDateTo="+opengDt
    					+ "&hidBidxQlfy=Y"
    					+ "&hidRqstDegr=1"
    					+ "&hidAnmtCncl=N"
    					+ "&hidBidmDivs=E"
    					+ "&hidBidxClse="+tempMap.getString("bidPartcptRegistClosDt");
    			
    			String paramFile = "";
    			try {
    				if(code.equals("cm")){
    					ParamMap rateMap = getD2bDetail(paramURL);
        				tempMap.setParameter("noticeLowLimit",rateMap.getString("noticeLowLimit"));
        				tempMap.setParameter("perLowLimit",100-Math.abs(rateMap.getDouble("perLowLimit")));
        				tempMap.setParameter("perHighLimit",100+Math.abs(rateMap.getDouble("perHighLimit")));
        				
        				//국방부 파일정보
        				paramFile = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=421&cfn=HI_PEB_Announce_Inf"
            					+ "&hidOrdrYear="+tempMap.getString("pblancYear")
            					+ "&hidDprtCode="+tempMap.getString("orntCode")
            					+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
            					+ "&hidBidxDate="+opengDt
            					+ "&hidAnmtDivs="+tempMap.getString("pblancSeCode")
            					+ "&hidAnmtNumb="+tempMap.getString("pblancNo")
            					+ "&hidRqstDegr=1"
            					+ "&hidDcsnNumb="+tempMap.getString("cntrwkNo");
    				}else{
    					//수의 하한율
    					if(tempMap.getString("scsbidLwltRt") != null && !(tempMap.getString("scsbidLwltRt")).equals("")){
    						tempMap.setParameter("noticeLowLimit",tempMap.getString("scsbidLwltRt"));
    					}else{
    						tempMap.setParameter("noticeLowLimit",0);
    					}
    					
    					if(tempMap.getDouble("asessRtLwlt") != null && !(tempMap.getString("asessRtLwlt")).equals("")){
    						tempMap.setParameter("perLowLimit",100-Math.abs(tempMap.getDouble("asessRtLwlt")));
    					}else{
    						tempMap.setParameter("perLowLimit",0);
    					}
    					
    					if(tempMap.getDouble("asessRtUplmt") != null && !(tempMap.getString("asessRtUplmt")).equals("")){
    						tempMap.setParameter("perHighLimit",100+Math.abs(tempMap.getDouble("asessRtUplmt")));
    					}else{
    						tempMap.setParameter("perHighLimit",0);
    					}
    					
    					if(tempMap.getParameter("noticeLowLimit")==null){
    						tempMap.setParameter("noticeLowLimit","87.745");
    						tempMap.setParameter("perLowLimit",0);
    						tempMap.setParameter("perHighLimit",0);
    					}
    					
    					//국방부 파일정보
    					paramFile = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=441&cfn=HI_PEB_OpenNego_Inf"
    			    			+ "&idOrdrYear="+tempMap.getString("pblancYear")
    			    			+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    			    			+ "&hidDprtCode="+tempMap.getString("orntCode")
    			    			+ "&hidNegnPldt="+opengDt
    			    			+ "&hidNegnDegr=1"
    			    			+ "&hidAnmtNumb="+tempMap.getString("pblancNo");
    				}
    				
    				tempMap.setParameter("NoticeDocument",getDocument(paramFile));
    			} catch (Exception e) {
    				// TODO Auto-generated catch block
    				e.printStackTrace();
    			}*/
    			
    			//==========================================================
    			// 공고 기본 정보 insert
    			//==========================================================
    			try {
    				tempMap.setParameter("debug",debug); //테스트용
    				tempMap.setParameter("docTest",docTest); //테스트용 문서등록
    				announcementMngService.insertServerAPI(tempMap);
    				logger.info("등록==>공고번호:"+tempMap.getParameter("noticeNumber")+" 공고차수:"+tempMap.getString("noticeChasu"));
    				noticeCnt++;
				} catch (Exception e) {
					// TODO: handle exception
					System.out.println(e);
					logger.info("등록오류==>공고번호:"+tempMap.getParameter("noticeNumber")+" 공고차수:"+tempMap.getString("noticeChasu"));
				}
	    	}//end if
	    	else{
	    		//중복건이면 국방부 data update webYN = R
	    		//국방부 공고 원데이터 이관 완료 처리
	    		tempMap.setParameter("webYN","R");
	    		tempMap.setParameter("pblancNo",map.getString("pblancNo"));
	    		tempMap.setParameter("pblancOdr",map.getString("pblancOdr"));
	    		tempMap.setParameter("code",map.getString("code"));
	    		tempMap.setParameter("g2bPblancNo",map.getString("g2bPblancNo"));
	    		tempMap.setParameter("g2bPblancOdr",map.getString("g2bPblancOdr"));
	    		
	    		if(!debug.equals("Y")){
	    			announcementMngService.updateBidPblancInfoServiceWeb(tempMap);
	    		}
	    	}
		}//end for
		
		if(!debug.equals("Y")){
		logger.info("국방부 웹DB 이관 등록건수 : " + noticeCnt);
		logger.info("국방부 웹DB 이관 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		}
	}
    
    /**
     * 국방부 사이트 하한율 확인
     * @throws Exception
     */
    public ParamMap getD2bDetail(String paramURL) throws Exception {
        URL url = new URL(paramURL);
        
        BufferedReader in = new BufferedReader(new InputStreamReader(url.openStream(), "EUC-KR"));
        String readHtml = "";
        String inputLine;
        while ((inputLine = in.readLine()) != null) {
            readHtml += inputLine;
        }         
        
        int searchSeq = 0;
	    String searchKey = "";
	    String searchValue = "";
	    ParamMap rateMap = new ParamMap();
	    
	    searchSeq = readHtml.indexOf("하한(%)");
	    searchKey= readHtml.substring(searchSeq,searchSeq+30);
	    searchValue = searchKey.split("<td>")[1];
	    searchValue = searchValue.substring(0,searchValue.indexOf("</"));
	    rateMap.put("perLowLimit", searchValue); //사정율(낮은값)
	    
	    searchSeq = readHtml.indexOf("상한(%)");
	    searchKey= readHtml.substring(searchSeq,searchSeq+30);
	    searchValue = searchKey.split("<td>")[1];
	    searchValue = searchValue.substring(0,searchValue.indexOf("</"));
	    rateMap.put("perHighLimit", searchValue); //사정율(높은값)
	    
	    searchSeq = readHtml.indexOf("낙찰하한율(%)");
	    searchKey= readHtml.substring(searchSeq,searchSeq+30);
	    searchValue = searchKey.split("<td>")[1];
	    if(searchValue.indexOf("</")!=-1) searchValue = searchValue.substring(0,searchValue.indexOf("</"));
	    if(searchValue.equals("없음")) searchValue = "0";
	    rateMap.put("noticeLowLimit", searchValue); //하한율
        
	    
		return rateMap;
    }
    
    /**
     * 개찰결과 등록 URL 처리로...정확성 떨어짐
     */
    @RequestMapping(value="/setTNoticeResult")
    public void setTNoticeResult() {
    	int noticeCnt = 0; //등록건수
		// TODO Auto-generated method stub
    	ParamMap paramMap = new ParamMap();
//    	paramMap.setParameter("g2bPblancNo","2016MDS00092016-04369"); //G2b공고번호
//    	paramMap.setParameter("g2bPblancOdr","01"); //G2b공고차수
//    	paramMap.setParameter("cntrwkNo","2016-04933"); //수의계약 번호
    	String debug = ""; //테스트 Y
    	
    	//logger.info("국방부 개찰결과 URL 이관 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
    	
    	Calendar calendar = Calendar.getInstance();
    	
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -7);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//개찰일자로 조회
    	if(!debug.equals("Y")){
	    	paramMap.setParameter("opengDateBegin",startDt);
	    	paramMap.setParameter("opengDateEnd",endDt);
	    	paramMap.setParameter("resultYN","N");
    	}else{
    		paramMap.setParameter("opengDateBegin",startDt);
        	paramMap.setParameter("opengDateEnd",endDt);
        	paramMap.setParameter("code","ot");
        	paramMap.setParameter("resultYN","Y");
    	}
    	
		ResultDataList resultList = apiService.getBidPblancInfoService(paramMap);
		for (ResultDataMap map : resultList) {
			ParamMap tempMap = new ParamMap();
			
			ParamMap isMap = new ParamMap();
			String code = map.getString("code");
			
			if(code.equals("cm")){
				//경쟁입찰
				isMap.setParameter("noticeNumber",map.getString("g2bPblancNo"));
				isMap.setParameter("noticeChasu",map.getString("g2bPblancOdr"));
			}else{
				//공개수의
				isMap.setParameter("noticeNumber",map.getString("cntrwkNo"));
			}
			
			//공고번호 중복 검색
			isMap.setParameter("isResult","N");
	    	Boolean isDuplication = announcementMngService.isDuplicationNoticeNumber(isMap);
	    	
	    	if(debug.equals("Y")){ //테스트용
	    		isDuplication = true;
	    	}
	    	
	    	if(isDuplication){
	    		Set<Entry<String, Object>> set = map.entrySet();
    			Iterator<Entry<String, Object>> it = set.iterator();
    			
    			while (it.hasNext()) {
    				Entry<String, Object> e = (Map.Entry<String, Object>)it.next();
    				
    				//공고번호
    				tempMap.addParameter("noticeNumber", isMap.getParameter("noticeNumber"));
    				//공고차수
    				tempMap.addParameter("noticeChasu", isMap.getParameter("noticeChasu"));
    				
    				tempMap.addParameter(e.getKey(), e.getValue());
    			}
    			
    			//국방부 사이트에서 하한율 확인
    			String opengDt = tempMap.getString("opengDt").substring(0,8);
    			
    			String paramURL = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_BidResult_Inf"
    					+ "&hidDprtCode="+tempMap.getString("orntCode")
    					+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    					+ "&hidAnmtNumb="+tempMap.getString("pblancNo")
    					+ "&hidRqstDegr=1"
    					+ "&hidBenfDegr=1"
    					+ "&hidBenfPldt="+opengDt
    					+ "&hidBidxDate="+opengDt
    					+ "&hidBidxQlfy=Y"
    					+ "&hidBidxStat=2"
    					+ "&hidIsRefresh=Y"
    					+ "&pageNo=";

    			String paramURL2 = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_MultiPrePrice_Inf"
    					+ "&hidDprtCode="+tempMap.getString("orntCode")
    					+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    					+ "&hidAnmtNumb="+tempMap.getString("pblancNo")
    					+ "&hidRqstDegr=1"
    					+ "&hidBenfDegr=1"
    					+ "&hidBenfPldt="+opengDt
    					+ "&hidBidxDate="+opengDt
    					+ "&hidBidxQlfy=Y"
    					+ "&hidBidxStat=2"
    					+ "&hidIsRefresh=Y"
    					+ "&pageNo=";
    			
    			//공개수의협상 개찰
    			if(code.equals("ot")){
    				paramURL = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=443&cfn=HI_PEB_OpenNegoResult_Inf"
    						+"&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    						+"&hidDprtCode="+tempMap.getString("orntCode")
    						+"&hidNegnPldt="+opengDt
    						+"&hidNegnDegr=1"
    				        +"&pageNo=";
    				
    				paramURL2 = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=443&cfn=HI_PEB_OpenNegoMultiPrePrice_Inf1"
    						+"&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    						+"&hidDprtCode="+tempMap.getString("orntCode")
    						+"&hidNegnPldt="+opengDt
    						+"&hidNegnDegr=1"
    				        +"&pageNo=";
    			}
    			
    			try {
    				ParamMap rateMap = getBidResultMnufMain(paramURL,paramURL2,1,code);
    				//공고 등록 number
    				rateMap.setParameter("number",announcementMngService.getNoticeNumber(isMap));
    				rateMap.put("anaAdminName", "server");
    				rateMap.put("code", code);
    				rateMap.put("g2bPblancNo", tempMap.getString("g2bPblancNo"));
    				rateMap.put("g2bPblancOdr", tempMap.getString("g2bPblancOdr"));
    				rateMap.put("pblancNo", tempMap.getString("pblancNo"));
    				rateMap.put("pblancOdr", tempMap.getString("pblancOdr"));
    				
    		    	announcementMngService.updateSuccessBidInfo(rateMap);
        	    	resultCnt++;
    			} catch (Exception e) {
    				// TODO Auto-generated catch block
    				e.printStackTrace();
    			}
	    	}//end if
		}//end for
		
		logger.info("국방부 개찰 이관 등록건수 : " + resultCnt);
		logger.info("국방부 개찰 이관 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
//		return "/sample/emptyLayout";
	}
    
    /**
     * 개찰정보 테스트용
     * @param request
     */
    @RequestMapping(value="/setTNoticeResultTest")
    public void setTNoticeResultTest(HttpServletRequest request) {
    	int noticeCnt = 0; //등록건수
		// TODO Auto-generated method stub
    	ParamMap paramMap = new ParamMap();
//    	paramMap.setParameter("g2bPblancNo","2016MDS00092016-04369"); //G2b공고번호
//    	paramMap.setParameter("g2bPblancOdr","01"); //G2b공고차수
    	paramMap.setParameter("cntrwkNo","2016-04933"); //수의계약 번호
    	
    	if(!StringUtils.isEmpty(request.getParameter("cntrwkNo"))){
    		paramMap.setParameter("cntrwkNo",request.getParameter("cntrwkNo")); //수의계약 번호
    	}
    	
    	String debug = "Y"; //테스트 Y
    	
    	logger.info("국방부 개찰결과 URL 이관 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
    	
    	Calendar calendar = Calendar.getInstance();
    	
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -60);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//개찰일자로 조회
    	if(!debug.equals("Y")){
	    	paramMap.setParameter("opengDateBegin",startDt);
	    	paramMap.setParameter("opengDateEnd",endDt);
	    	paramMap.setParameter("resultYN","N");
    	}else{
    		paramMap.setParameter("opengDateBegin",startDt);
        	paramMap.setParameter("opengDateEnd",endDt);
        	paramMap.setParameter("code","ot");
        	paramMap.setParameter("resultYN","Y");
    	}
    	
		ResultDataList resultList = apiService.getBidPblancInfoService(paramMap);
		for (ResultDataMap map : resultList) {
			ParamMap tempMap = new ParamMap();
			
			ParamMap isMap = new ParamMap();
			String code = map.getString("code");
			
			if(code.equals("cm")){
				//경쟁입찰
				isMap.setParameter("noticeNumber",map.getString("g2bPblancNo"));
				isMap.setParameter("noticeChasu",map.getString("g2bPblancOdr"));
			}else{
				//공개수의
				isMap.setParameter("noticeNumber",map.getString("cntrwkNo"));
			}
			
			//공고번호 중복 검색
			isMap.setParameter("isResult","N");
	    	Boolean isDuplication = announcementMngService.isDuplicationNoticeNumber(isMap);
	    	
	    	if(debug.equals("Y")){ //테스트용
	    		isDuplication = true;
	    	}
	    	
	    	if(isDuplication){
	    		Set<Entry<String, Object>> set = map.entrySet();
    			Iterator<Entry<String, Object>> it = set.iterator();
    			
    			while (it.hasNext()) {
    				Entry<String, Object> e = (Map.Entry<String, Object>)it.next();
    				
    				//공고번호
    				tempMap.addParameter("noticeNumber", isMap.getParameter("noticeNumber"));
    				//공고차수
    				tempMap.addParameter("noticeChasu", isMap.getParameter("noticeChasu"));
    				
    				tempMap.addParameter(e.getKey(), e.getValue());
    			}
    			
    			//국방부 사이트에서 하한율 확인
    			String opengDt = tempMap.getString("opengDt").substring(0,8);
    			
    			String paramURL = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_BidResult_Inf"
    					+ "&hidDprtCode="+tempMap.getString("orntCode")
    					+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    					+ "&hidAnmtNumb="+tempMap.getString("pblancNo")
    					+ "&hidRqstDegr=1"
    					+ "&hidBenfDegr=1"
    					+ "&hidBenfPldt="+opengDt
    					+ "&hidBidxDate="+opengDt
    					+ "&hidBidxQlfy=Y"
    					+ "&hidBidxStat=2"
    					+ "&hidIsRefresh=Y"
    					+ "&pageNo=";

    			String paramURL2 = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_MultiPrePrice_Inf"
    					+ "&hidDprtCode="+tempMap.getString("orntCode")
    					+ "&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    					+ "&hidAnmtNumb="+tempMap.getString("pblancNo")
    					+ "&hidRqstDegr=1"
    					+ "&hidBenfDegr=1"
    					+ "&hidBenfPldt="+opengDt
    					+ "&hidBidxDate="+opengDt
    					+ "&hidBidxQlfy=Y"
    					+ "&hidBidxStat=2"
    					+ "&hidIsRefresh=Y"
    					+ "&pageNo=";
    			
    			//공개수의협상 개찰
    			if(code.equals("ot")){
    				paramURL = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=443&cfn=HI_PEB_OpenNegoResult_Inf"
    						+"&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    						+"&hidDprtCode="+tempMap.getString("orntCode")
    						+"&hidNegnPldt="+opengDt
    						+"&hidNegnDegr=1"
    				        +"&pageNo=";
    				
    				paramURL2 = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=443&cfn=HI_PEB_OpenNegoMultiPrePrice_Inf1"
    						+"&hidCsrtNumb="+tempMap.getString("cntrwkNo")
    						+"&hidDprtCode="+tempMap.getString("orntCode")
    						+"&hidNegnPldt="+opengDt
    						+"&hidNegnDegr=1"
    				        +"&pageNo=";
    			}
    			
    			try {
    				ParamMap rateMap = getBidResultMnufMain(paramURL,paramURL2,1,code);
    				//공고 등록 number
    				rateMap.setParameter("number",announcementMngService.getNoticeNumber(isMap));
    				rateMap.put("anaAdminName", "server");
    				rateMap.put("code", code);
    				rateMap.put("g2bPblancNo", tempMap.getString("g2bPblancNo"));
    				rateMap.put("g2bPblancOdr", tempMap.getString("g2bPblancOdr"));
    				rateMap.put("pblancNo", tempMap.getString("pblancNo"));
    				rateMap.put("pblancOdr", tempMap.getString("pblancOdr"));
    				
    		    	announcementMngService.updateSuccessBidInfo(rateMap);
        	    	resultCnt++;
    			} catch (Exception e) {
    				// TODO Auto-generated catch block
    				e.printStackTrace();
    			}
	    	}//end if
		}//end for
		
		logger.info("국방부 개찰 이관 등록건수 : " + resultCnt);
		logger.info("국방부 개찰 이관 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
//		return "/sample/emptyLayout";
	}
    
    @RequestMapping(value="/getBidResultMnufListTest")
    public String getBidResultMnufListTest() throws Exception{
    	
    	//초기값, 페이지수 파싱후 Looping
    	String paramURL = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_BidResult_Inf&hidDprtCode=SCH&hidCsrtNumb=2016-00736&hidAnmtNumb=SCH0006&hidRqstDegr=1&hidBenfDegr=1&hidBenfPldt=20160219&hidBidxDate=20160219&hidBidxQlfy=Y&hidBidxStat=2&hidIsRefresh=Y"
    			+ "&pageNo=";
    	
    	String paramURL2 = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_MultiPrePrice_Inf&hidDprtCode=SCH&hidCsrtNumb=2016-00736&hidAnmtNumb=SCH0006&hidRqstDegr=1&hidBenfDegr=1&hidBenfPldt=20160219&hidBidxDate=20160219&hidBidxQlfy=Y&hidBidxStat=2&hidIsRefresh=Y"
    			+ "&pageNo=";
    	
    	//한국도로공사
    	//paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidNoti/bidNotiCompanyList.jsp?s_noti_date=20160520&e_noti_date=20160520";
    	paramURL = "http://www.igunsul.net/login/login_process?status=login&url2=common&url=/bid&login_page_value=1&id=mr5548&pw=미래입찰1^^";	
    	
    	//수자원공사 결과-참가업체
    	String paramURL3 = "http://ebid.kwater.or.kr/SrcWeb/BD/FZBD3030.asp?BidNo=2016-3475";
    	
    	//국방부 파일정보
    	String paramURL4 = "http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=441&cfn=HI_PEB_OpenNego_Inf&idOrdrYear=2016&hidCsrtNumb=2016-04140&hidDprtCode=LHC&hidNegnPldt=20160425&hidNegnDegr=1"
    			+"&hidAnmtNumb=LHC0008&hidNegnEnd=201604251000&hidBidxEnd=201604251030&hidBidxPrmt=2&hidMnufCont=0&hidNegnRslt=2&hidNegnStat=1&hidAnmtCncl=N&hidNegnYsno=&hidBidxStat=&hidNegnCanc=&";
    	
    	//토지공사
    	//입찰목록
    	//http://ebid.lh.or.kr/ebid.et.tp.cmd.BidMasterListCmd.dev?s_cstrtnJobGbCd=10&s_tndrdocAcptOpenDtm=2016/04/15&s_tndrdocAcptEndDtm=2016/06/15
    	
    	//입찰상세
    	//http://ebid.lh.or.kr/ebid.et.tp.cmd.BidConstructDetailListCmd.dev?bidNum=1600749&bidDegree=00&cstrtnJobGbCd=10&emrgncyOrder=N
    	
//    	getHtml(paramURL4);
    	URL url = new URL(paramURL);
        URLConnection con = url.openConnection();
        Map<String, List<String>> header = con.getHeaderFields();
        Set<String> key = header.keySet();

        for(String keyString : key){
               System.out.println("속성 : "+keyString+" , 값 : "+header.get(keyString));
        }

        
    	
    	Document doc = Jsoup.connect(paramURL).get();
    	
    	Elements titlesPage = doc.select("div.totalCount_001");
    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
    	int pageNo = Integer.parseInt(tempStr.substring(tempStr.lastIndexOf("/")+1,tempStr.length()-1));
    	//페이지수만큼 정보 가져오기
    	
        Elements titles = doc.select("table.table_common_hover");
        for(Element e:titles){
    		Iterator<Element> iterElem = e.getElementsByTag("tbody").iterator();
    		
    		while(iterElem.hasNext()){
    			Elements titles2 = iterElem.next().getAllElements();
    			
    			//공고번호 titles2.get(3).getElementsByTag("td").text();
    			//계약방법 titles2.get(10).getElementsByTag("td").text();
    			
    		}
        }
    	
//    	getDocument(paramURL4);
    	//복수예가
//    	getBidResultMnufPriceList(paramURL2); 
    	
    	/*
    	//1번째 페이지부터 파싱처리
    	ParamMap rateMap = getBidResultMnufList(paramURL,1); 
    	
    	//개찰정보 등록
    	StringBuffer rankList = new StringBuffer();
	    ParamMap isMap = new ParamMap();
		isMap.setParameter("noticeNumber","2016-00736");
		isMap.setParameter("noticeChasu","1");
		
	    //2번째 페이지부터 파싱처리
    	if(rateMap!=null){
    		rankList.append(rateMap.getParameter("rankList"));
    		
    		int pageMax = rateMap.getInteger("pageNo");
    		for(int i=2; i<pageMax; i++){
    			ParamMap rateMap2 = getBidResultMnufList(paramURL,i); 
    			if(rateMap2!=null){
    				rankList.append(rateMap2.getParameter("rankList"));
    			}
    		}
    	}
    	
    	//공고 등록 number
	    ParamMap paramMap = new ParamMap();
	    paramMap.setParameter("number",announcementMngService.getNoticeNumber(isMap));
    	paramMap.setParameter("rankList",rankList.toString());
    	announcementMngService.updateSuccessBidInfoAPI(paramMap);
    	*/
    	
    	return "/sample/emptyLayout";
    }
    
    @RequestMapping(value="/getPost")
    public String getPost() throws Exception{
    	HttpClient client = new DefaultHttpClient();
	    HttpPost post = new HttpPost("http://www.igunsul.net/login/login_process");

	    try {

	      List<NameValuePair> nameValuePairs = new ArrayList<NameValuePair>(1);
	      nameValuePairs.add(new BasicNameValuePair("status", "login"));
	      nameValuePairs.add(new BasicNameValuePair("url2", "common"));
	      nameValuePairs.add(new BasicNameValuePair("url", "/bid"));
	      nameValuePairs.add(new BasicNameValuePair("login_page_value", "1"));
	      nameValuePairs.add(new BasicNameValuePair("id", "mr5548"));
	      nameValuePairs.add(new BasicNameValuePair("pw", "alfodlqckf1^^"));

	      post.setEntity(new UrlEncodedFormEntity(nameValuePairs));
	      HttpResponse response = client.execute(post);
	      BufferedReader rd = new BufferedReader(new InputStreamReader(response.getEntity().getContent()));

	      String line = "";
	      while ((line = rd.readLine()) != null) {
	        if (line.startsWith("Auth=")) {
	          String key = line.substring(5);
	          // Do something with the key
	        }

	      }
	    } catch (IOException e) {
	      e.printStackTrace();
	    }

    	
    	return "/sample/emptyLayout";
    }
    
    /**
     * 개찰결과(경쟁입찰,공개수의협상)
     * @param paramURL
     * @return
     * @throws Exception
     * http://www.d2b.go.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_BidResult_Inf&hidDprtCode=LMD&hidCsrtNumb=2016-00516&hidAnmtNumb=LMD0083&hidRqstDegr=1&hidBenfDegr=1&hidBenfPldt=20160212&hidBidxDate=20160212&hidBidxQlfy=Y&hidBidxStat=2&hidIsRefresh=Y&pageNo=2
     * 
		hidDprtCode='orntCode'
		hidCsrtNumb='cntrwkNo'
		hidAnmtNumb='pblancNo'
		hidBidxDate='opengDt'
     */
    public ParamMap getBidResultMnufMain(String paramURL, String paramURL2, int pageNo, String code) throws Exception{
	    ParamMap rateMap = new ParamMap();
	    StringBuffer rankList = new StringBuffer();
	    
	    //페이지수 확인(참여업체정보는 페이징 처리 되어있슴)
	    if(pageNo==1){
	    	ParamMap companyMap = getBidResultMnufList(paramURL,pageNo,code);
	    	
	    	//유찰, 재입찰 처리
	    	String noticeStatus = companyMap.getString("resultKey");
	    	if("유찰".equals(noticeStatus)||"재입찰".equals(noticeStatus)){
	    		return companyMap;
	    	}
	    	
	    	rankList.append(companyMap.getString("rankList"));
	    	pageNo = companyMap.getInteger("pageNo");
	    	rateMap.putAll(companyMap);
	    }
	    
	    //페이지수만큼  참여업체 가져오기
	    for(int i=2; i<=pageNo; i++){
	    	//참여업체
		    ParamMap companyMap = getBidResultMnufList(paramURL,i,code);
		    rankList.append(companyMap.getString("rankList"));
	    }
	    
	    rateMap.setParameter("rankList",rankList.toString());
	    
    	//복수예가
    	ParamMap resultMap = getBidResultMnufPriceList(paramURL2); 
	    rateMap.putAll(resultMap);
	    System.out.println("end................");
	    
	    return rateMap;
    }
    
    /**
     * 참가업체 
     * @param paramURL
     * @param pageNo
     * @param code
     * @return
     * @throws Exception
     */
    public ParamMap getBidResultMnufList(String paramURL, int pageNo,String code) throws Exception{
    	//초기값, 페이지수 파싱후 Looping
        URL url = new URL(paramURL+pageNo);
        
        BufferedReader in = new BufferedReader(new InputStreamReader(url.openStream(), "EUC-KR"));
        String readHtml = "";
        String inputLine;
//        String addLine = "N";
        while ((inputLine = in.readLine()) != null) {
        	inputLine = inputLine.trim();
//        	if(inputLine.equals("<th scope=\"col\">순번</th>")) addLine="Y";
//        	else if(inputLine.equals("<!-- 페이지 처리 -->")) addLine="N";
//        	System.out.println(inputLine);
        	
        	readHtml += inputLine;
        }         
        
        int searchSeq = 0;
	    String searchKey = "";
	    String searchValue = "";
	    ParamMap rateMap = new ParamMap();
	    
	    //페이지수 확인(참여업체정보는 페이징 처리 되어있슴)
	    if(pageNo==1){
	    	//유찰, 재입찰 확인
	    	int pageStart = readHtml.indexOf("가격평가비중(%)");
	    	if(pageStart>-1){
		    	searchKey= readHtml.substring(pageStart,pageStart+30);
		    	searchKey=searchKey.substring(0,searchKey.indexOf("</td>"));
		    	searchKey=searchKey.replace("가격평가비중(%)</th><td>","");
		    	rateMap.setParameter("resultKey",searchKey.trim());
		    	
		    	if("유찰".equals(searchKey.trim())||"재입찰".equals(searchKey.trim())){
		    		return rateMap;
		    	}
	    	}
	    	
	    	pageStart = readHtml.indexOf("전체 페이지");
	    	searchKey= readHtml.substring(pageStart,pageStart+20);
	    	searchKey=searchKey.substring(0,searchKey.indexOf("</span>"));
	    	searchKey=searchKey.replace("전체 페이지 :","");
	    	rateMap.setParameter("pageNo",searchKey.trim());
	    	
	    	searchSeq = readHtml.indexOf("발주기관</th>");
		    searchKey= readHtml.substring(searchSeq,searchSeq+30);
		    searchValue = searchKey.split("<td>")[1];
		    searchValue = searchValue.substring(0,searchValue.indexOf("</"));
		    rateMap.setParameter("orderName",searchValue); //기초금액
	    	
	    	searchSeq = readHtml.indexOf("기초예비가격</th>");
		    searchKey= readHtml.substring(searchSeq,searchSeq+30);
		    searchValue = searchKey.split("<td>")[1];
		    if(searchValue.indexOf("</")!=-1){
		    	searchValue = searchValue.substring(0,searchValue.indexOf("</"));
		    }else{
		    	searchValue = searchValue.substring(0,searchValue.indexOf("<"));
		    }
		    rateMap.setParameter("basePrice",searchValue.replace("원", "").replace(",", "")); //기초금액
		    
		    searchSeq = readHtml.indexOf("낙찰하한율(%)</th>");
		    searchKey= readHtml.substring(searchSeq,searchSeq+30);
		    searchValue = searchKey.split("<td>")[1];
		    searchValue = searchValue.substring(0,searchValue.indexOf("</"));
		    rateMap.setParameter("lowLimit",searchValue); //하한율
		    
		    searchSeq = readHtml.indexOf("예정가격</th>");
		    searchKey= readHtml.substring(searchSeq,searchSeq+30);
		    searchValue = searchKey.split("<td>")[1];
		    if(searchValue.indexOf("</")!=-1){
		    	searchValue = searchValue.substring(0,searchValue.indexOf("</"));
		    }else{
		    	searchValue = searchValue.substring(0,searchValue.indexOf("<"));
		    }
		    rateMap.setParameter("prePrice",searchValue.replace("원", "").replace(",", "")); //예정가격
	    }
	    
	    int startNum = readHtml.indexOf("입찰결과조회목록");
	    
	    //공개수의협상 시작위치
	    int otRank = 1;
	    if(code.equals("ot")){
	    	startNum = readHtml.indexOf("투찰일시");
	    	if(pageNo>1) otRank = (30*(pageNo-1)) + 1;
	    }
	    
	    int endNum = readHtml.indexOf("paging");
	    searchKey= readHtml.substring(startNum,endNum);
	    
	    //1순위부터
	    searchKey= searchKey.substring(searchKey.indexOf("<tbody>"),searchKey.indexOf("</tbody>"));
	    
//	    System.out.println(searchKey);
	   
	    String[] searchArr = searchKey.split("<tr>");
//	    String[] searchArr = {"<td >2</td><td >BCF82<br />4108181169</td><td >중앙건설(주)</td><td >김성운</td><td class='al-rt'>169,816,000원</td><td class='al-rt'>87.767</td><td class='al-c'>-</td><td class='al-c'>2순위<br />2016/02/17 19:18:10</td></tr>"};
	    
	    StringBuffer rankList = new StringBuffer();
	    for (String string : searchArr) {
	    	string = string.replace("</tr>", "");
	    	string = string.replace("<td class='ft-st03'>", "<td>").replace("<td class='ft-st03 al-rt'>", "<td>").replace("<td class='ft-st03 al-c'>", "<td>");
	    	string = string.replace("<td >", "<td>").replace("<td class='al-rt'>", "<td>").replace("<td class='al-c'>", "<td>");
	    	
	    	//공개수의협상
	    	if(code.equals("ot")){
	    		string = string.replace("<td class='al-lt'>", "<td>").replace("<td class='ft-st03 al-lt'>", "<td>");
	    		if(string.length()>7) string = string.substring(0,string.indexOf("<input"));
	    	}
	    	
			String[] subArr = string.split("<td>");
			String tempStr = "";
			for(int i=1; i<subArr.length; i++){
				String sub = subArr[i];
				sub = sub.replace("</td>", "");
				
				if(i==1 && code.equals("ot")) sub = Integer.toString(otRank++);
//				System.out.println(sub);
				
				if(i==2){
					//사업자번호
					String[] arr2 = sub.split("<br />");
					if(arr2.length>0) sub = arr2[1];
					else sub = "";
				}else if(i==5){
					//투찰금액
					sub = sub.replace("원", "").replace(",", "");
				}else if(i==7){
					if(code.equals("ot")){
						//투찰시간 정보
						String[] arr2 = sub.split("<br />");
						if(arr2.length>0) {
							//투찰시간
							String dt = arr2[1].replace("/", "|");
							sub =  dt.substring(0,dt.length()-3);
							
							//비고
							if(arr2[0].equals("낙찰")) sub += "|낙찰\t";
							else if(arr2[0].equals("낙찰하한가미만")) sub += "|낙찰하한가미만\t";
							else sub += "|\t";
						}
					}else{
						sub = "";
					}
				}else if(i==8){
					String[] arr2 = sub.split("<br />");
					if(arr2.length>0) {
						//투찰시간
						String dt = arr2[1].replace("/", "|");
						sub =  dt.substring(0,dt.length()-3);
						
						//비고
						if(subArr[1].equals("1")) sub += "|낙찰\t";
						else if(arr2[0].equals("낙찰하한가미만")) sub += "|낙찰하한가미만\t";
						else sub += "|\t";
					}
				}
				
				if(code.equals("ot")){
					if(i==7) tempStr += sub;
					else tempStr += sub+"|";
				}else{
					if(i==8) tempStr += sub;
					else tempStr += sub+"|";
				}
			}
			
//			System.out.println(tempStr);
			rankList.append(tempStr);
		}
    	
//    	rankList.append("1|6098132216|주식회사 다원|박권희|169794900|87.756||2016|02|12 09:09|낙찰\t");
//    	rankList.append("2|4108181169|중앙건설(주)|김성운|169816000|87.767||2016|02|17 19:18|\t");
    	
	    rateMap.setParameter("rankList",rankList.toString());
	    
	    return rateMap;
    }
    
    /**
     * 복수예가 정보
     * @param paramURL
     * @param pageNo
     * @return
     * @throws Exception
     */
    public ParamMap getBidResultMnufPriceList(String paramURL) throws Exception{
        Document doc = Jsoup.connect(paramURL).get();
        Elements titles = doc.select("table.tbl-enquiry tbody");
        String[] items = new String[] { "번호", "금액", "회수"};
        ParamMap tempMap = new ParamMap();
        int i=0;
        for(Element e:titles){
        	
        	if(i++ == 1){
        		Iterator<Element> iterElem = e.getElementsByTag("tr").iterator();
        		
        		int k=0;
        		while(iterElem.hasNext()){
        			String tempStr = iterElem.next().text();
        			String[] tempArr = tempStr.split(" ");
        			if(tempArr.length>0){
        				switch(k){
	        				case 0 : 
		        				tempMap.setParameter("price1",tempArr[1].replace("원", "").replace(",", ""));
		        				tempMap.setParameter("count1",tempArr[2]);
		        				tempMap.setParameter("price6",tempArr[4].replace("원", "").replace(",", ""));
		        				tempMap.setParameter("count6",tempArr[5]);
		        				tempMap.setParameter("price11",tempArr[7].replace("원", "").replace(",", ""));
		        				tempMap.setParameter("count11",tempArr[8]);
		        				break;
	        				case 1 :
	        					tempMap.setParameter("price2",tempArr[1].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count2",tempArr[2]);
	            				tempMap.setParameter("price7",tempArr[4].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count7",tempArr[5]);
	            				tempMap.setParameter("price12",tempArr[7].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count12",tempArr[8]);
	            				break;
	        				case 2 :
	        					tempMap.setParameter("price3",tempArr[1].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count3",tempArr[2]);
	            				tempMap.setParameter("price8",tempArr[4].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count8",tempArr[5]);
	            				tempMap.setParameter("price13",tempArr[7].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count13",tempArr[8]);
	            				break;
	        				case 3 :
	        					tempMap.setParameter("price4",tempArr[1].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count4",tempArr[2]);
	            				tempMap.setParameter("price9",tempArr[4].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count9",tempArr[5]);
	            				tempMap.setParameter("price14",tempArr[7].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count14",tempArr[8]);
	            				break;
	        				case 4 :
	        					tempMap.setParameter("price5",tempArr[1].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count5",tempArr[2]);
	            				tempMap.setParameter("price10",tempArr[4].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count10",tempArr[5]);
	            				tempMap.setParameter("price15",tempArr[7].replace("원", "").replace(",", ""));
	            				tempMap.setParameter("count15",tempArr[8]);
	            				break;
        				}
        				
        				k++;
        			}
        		}
        		
        	}
        }
	   
	    return tempMap; 
    }
    
    /**
     * 첨부파일
     * @param paramURL
     * @param code
     * @return
     * @throws Exception
     */
    public String getDocument(String paramURL) throws Exception{
    	StringBuffer NoticeDocument = new StringBuffer();
    	Document doc = Jsoup.connect(paramURL).get();
        Elements titles = doc.select("table.tbl-enquiry tbody");
        for(Element e:titles){
//    		Iterator<Element> iterElem = e.getElementsByTag("tr").iterator();
    		Iterator<Element> iterElem = e.getElementsByTag("td").iterator();
    		
    		while(iterElem.hasNext()){
    			String tempStr = iterElem.next().text();
    			
    			if(tempStr.equals("입찰공고문안")){
    				Elements titles2 = iterElem.next().getAllElements();
//    				System.out.println(titles2.get(1).select("a").attr("href"));
//    				System.out.println(titles2.get(1).select("a").text());
    				NoticeDocument.append(titles2.get(1).select("a").attr("href")+"^"+titles2.get(1).select("a").text());
    			}else if(tempStr.equals("입찰공고문")){
    				System.out.println(iterElem.next());
    			}else if(tempStr.equals("시방서")){
    				Elements titles2 = iterElem.next().getAllElements();
    				if(NoticeDocument.length()>0){NoticeDocument.append("|");}
    				NoticeDocument.append(titles2.get(1).select("a").attr("href")+"^"+titles2.get(1).select("a").text());
    			}else if(tempStr.equals("적격심사 기준")){
    				Elements titles2 = iterElem.next().getAllElements();
    				if(NoticeDocument.length()>0){NoticeDocument.append("|");}
    				NoticeDocument.append(titles2.get(1).select("a").attr("href")+"^"+titles2.get(1).select("a").text());
    			}else if(tempStr.equals("시설공사특수조건")){
    				System.out.println(iterElem.next());
    			}
    			//System.out.println(tempStr);
    		}
        }
        
        return NoticeDocument.toString();
    }
    
    public void getHtml(String paramURL) throws Exception{
    	//초기값, 페이지수 파싱후 Looping
        /*URL url = new URL(paramURL);
        
        BufferedReader in = new BufferedReader(new InputStreamReader(url.openStream(), "EUC-KR"));
        String readHtml = "";
        String inputLine;
        String addLine = "N";
        while ((inputLine = in.readLine()) != null) {
        	inputLine = inputLine.trim();
        	if(inputLine.equals("<th scope=\"col\">순번</th>")) addLine="Y";
        	else if(inputLine.equals("<!-- 페이지 처리 -->")) addLine="N";
        	System.out.println(inputLine);
        	
        		
        	readHtml += inputLine;
        }*/
    	
    	Document doc = Jsoup.connect(paramURL).get();
        Elements titles = doc.select("table.tbl-enquiry tbody");
        for(Element e:titles){
//    		Iterator<Element> iterElem = e.getElementsByTag("tr").iterator();
    		Iterator<Element> iterElem = e.getElementsByTag("td").iterator();
    		
    		while(iterElem.hasNext()){
    			String tempStr = iterElem.next().text();
    			
    			if(tempStr.equals("입찰공고문안")){
    				Elements titles2 = iterElem.next().getAllElements();
    				System.out.println(titles2.get(1).select("a").attr("href"));
    				System.out.println(titles2.get(1).select("a").text());
    				
    				System.out.println(iterElem.next());
    			}else if(tempStr.equals("입찰공고문")){
    				System.out.println(iterElem.next());
    			}else if(tempStr.equals("산출내역서")){
    				System.out.println(iterElem.next());
    			}else if(tempStr.equals("시설공사특수조건")){
    				System.out.println(iterElem.next());
    			}
    			//System.out.println(tempStr);
    		}
        }
    }
    
    
    /**
     * TODO : 한국마사회 > 입찰공고 목록 API(공고일 검색)
     * @throws Exception
     */
    @RequestMapping(value="/getEbidKra")
    public void getEbidKra() throws Exception {
    	String debug = ""; //테스트 Y
    	
    	Calendar calendar = Calendar.getInstance();
    	calendar.add(Calendar.MONTH, 1);
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	calendar.add(Calendar.MONTH, -2);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//전체페이지수 확인
    	String paramURL = "http://ebid.kra.co.kr/bid/notice/cons/list.do";
        Document doc = Jsoup.connect(paramURL).get();
    	
//    	Elements titlesPage = doc.select("div.totalCount_001");
//    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
//    	int totalPage = Integer.parseInt(tempStr.substring(tempStr.lastIndexOf("/")+1,tempStr.length()-1));
        int totalPage = 1; //페이지 정보가 없어서 고정값
    	
    	//페이지수만큼 목록정보 가져오기
    	for(int pageNo=1;pageNo<=totalPage; pageNo++){
            doc = Jsoup.connect(paramURL+"?page="+pageNo).get();
            Elements titles = doc.select("div.bid_table tbody");
            for(Element e:titles){
        		Iterator<Element> iterElem = e.getElementsByTag("tr").iterator();
        		
        		while(iterElem.hasNext()){
        			Elements titles2 = iterElem.next().getAllElements();
        			ParamMap isMap = new ParamMap();
        			
        			//공고번호 
        			String noticeNumberOrg = (titles2.get(2).getElementsByTag("td").text());
        			String noticeNumber = (titles2.get(2).getElementsByTag("td").text()).replace("-", "");
        			
        			String bCode = (titles2.get(2).getElementsByTag("td").text()).replace("KRA", "");
        			
        			//공고명
        			String noticeName = titles2.get(5).getElementsByTag("a").text();
        			isMap.put("noticeName",noticeName);
        			
        			//상태(취소공고,공고중)
        			String status = titles2.get(10).getElementsByTag("td").text();
        			
        			//공고번호 중복 검색
        			isMap.setParameter("noticeNumber",noticeNumberOrg);
        	    	Boolean isDuplication = announcementMngService.isDuplicationNoticeNumber(isMap);
        	    	
        	    	//계약방법
        			ParamMap paramMap = new ParamMap();
        			paramMap.setParameter("cntrctMth",titles2.get(6).getElementsByTag("td").text());
        			ResultDataMap resultMap = apiService.getContractMethod(paramMap);
					if(resultMap != null){
						isMap.put("contractMethod", resultMap.getString("number"));
					}
					
					//공고기관-한국마사회
					isMap.put("noticeOrgan", "9");
					
					//발주공고기관
					isMap.put("organOrder", "한국마사회");
					
					//중복값 확인후 상세정보 url
        			doc = Jsoup.connect("http://ebid.kra.co.kr/bid/notice/cons/view.do?bCode="+bCode+"&b_code="+bCode).get();
        			StringBuffer NoticeDocument = new StringBuffer();
        			
        			Elements subEle = doc.select("div.raise1 tbody");
        			for(Element se:subEle){
        				Iterator<Element> iterElemSub = se.getElementsByTag("tbody").iterator();
        				while(iterElemSub.hasNext()){
        					Elements detailEle = iterElemSub.next().getAllElements();
        					
        					if("공고건명".equals(detailEle.get(3).getElementsByTag("span").text())){
        						//공고일자->입찰개시일시
        						String startBidTime = detailEle.get(11).getElementsByTag("td").text();
        						isMap.put("startBidTimeDate", startBidTime.substring(0, 10));
        						isMap.put("startBidTimeHour", startBidTime.substring(11, 13));
        						isMap.put("startBidTimeMin", startBidTime.substring(14, 16));
            					
        						if("전자입찰".equals(detailEle.get(26).getElementsByTag("td").text())){
                					isMap.put("bidType", "0");
                				}else{
                					isMap.put("bidType", "1");
                				}
            					
            					//공동도급
            					detailEle.get(30).getElementsByTag("td").text();
            					//실수요기관
            					isMap.put("organReal", detailEle.get(37).getElementsByTag("td").text());
        					}else if("참가자격내용".equals(detailEle.get(3).getElementsByTag("span").text())){
        						//지역제한
            					if("해당지역".equals(detailEle.get(11).getElementsByTag("span").text())){
            						detailEle.get(12).getElementsByTag("td").text();
            						isMap.put("areaLmttList",detailEle.get(12).getElementsByTag("td").text());
            					}
        					}else if("예정가격방식".equals(detailEle.get(3).getElementsByTag("span").text())){
        						//기초금액
        						isMap.put("basePrice", (detailEle.get(12).getElementsByTag("td").text()).replace("원", "").replace(",", "").trim());
        					}else if("현설일시".equals(detailEle.get(3).getElementsByTag("span").text())){
        						//입찰참가신청마감일->등록마감일시
        						String bidPartcptRegistClosDt = detailEle.get(16).getElementsByTag("td").text();
        						if(bidPartcptRegistClosDt.length()==16){
        						isMap.put("bidJoinFinishTimeDate", bidPartcptRegistClosDt.substring(0, 10));
        						isMap.put("bidJoinFinishTimeHour", bidPartcptRegistClosDt.substring(11, 13));
        						isMap.put("bidJoinFinishTimeMin", bidPartcptRegistClosDt.substring(14, 16));
        						}
        						
        						//입찰마감일->투찰마감일시
        						String closeBidTime = detailEle.get(19).getElementsByTag("td").text(); 
        						if(closeBidTime.length()==16){
        						isMap.put("closeBidTimeDate", closeBidTime.substring(0, 10));
        						isMap.put("closeBidTimeHour", closeBidTime.substring(11, 13));
        						isMap.put("closeBidTimeMin", closeBidTime.substring(14, 16));
        						}
        						
        						//개찰일시->개찰입찰일시
        						String openBidTimeDate = detailEle.get(23).getElementsByTag("td").text();
        						if(openBidTimeDate.length()==16){
        						isMap.put("openBidTimeDate", openBidTimeDate.substring(0, 10));
        						isMap.put("openBidTimeHour", openBidTimeDate.substring(11, 13));
        						isMap.put("openBidTimeMin", openBidTimeDate.substring(14, 16));
        						}
        					}else if("공고전문".equals(detailEle.get(3).getElementsByTag("span").text())){
        						//공고전문
        						NoticeDocument.append("http://ebid.kra.co.kr"+detailEle.get(6).getElementsByTag("a").attr("href")+"^"+detailEle.get(6).getElementsByTag("a").text());
        						
        						//내역서
        						if(NoticeDocument.length()>0){NoticeDocument.append("|");}
        						NoticeDocument.append("http://ebid.kra.co.kr"+detailEle.get(12).getElementsByTag("a").attr("href")+"^"+detailEle.get(12).getElementsByTag("a").text());
        						
        						//기타서류
        						if(NoticeDocument.length()>0){NoticeDocument.append("|");}
        						NoticeDocument.append("http://ebid.kra.co.kr"+detailEle.get(18).getElementsByTag("a").attr("href")+"^"+detailEle.get(18).getElementsByTag("a").text());
        						if(NoticeDocument.length()>0){NoticeDocument.append("|");}
        						NoticeDocument.append("http://ebid.kra.co.kr"+detailEle.get(24).getElementsByTag("a").attr("href")+"^"+detailEle.get(24).getElementsByTag("a").text());
        						if(NoticeDocument.length()>0){NoticeDocument.append("|");}
        						NoticeDocument.append("http://ebid.kra.co.kr"+detailEle.get(30).getElementsByTag("a").attr("href")+"^"+detailEle.get(30).getElementsByTag("a").text());
        						
        						if(detailEle.size()>=36){
        							if(NoticeDocument.length()>0){NoticeDocument.append("|");}
        							NoticeDocument.append("http://ebid.kra.co.kr"+detailEle.get(36).getElementsByTag("a").attr("href")+"^"+detailEle.get(36).getElementsByTag("a").text());
        						}
        						
        						isMap.setParameter("NoticeDocument",NoticeDocument.toString());
        					}else if("평가업종".equals(detailEle.get(3).getElementsByTag("span").text())){
        						//면허제한
        						String lname = detailEle.get(4).getElementsByTag("td").text();
        						lname = lname.split(" ")[1];
        						if(lname.equals("전기")) lname = "전기공사업";
        						
        						paramMap = new ParamMap();
        						paramMap.setParameter("lname",lname);
        						paramMap.setParameter("part","0");
        	        			ResultDataMap resultMap2 = apiService.getLicense(paramMap); 
        	        			if(resultMap2 != null){
        	        				isMap.put("lcnsLmttList", resultMap2.getString("code"));
        						}
        						
        						//낙찰하한율
        						isMap.put("noticeLowLimit",(detailEle.get(7).getElementsByTag("td").text().replace("%","")).trim());
        					}
        					
        					//낙찰하한율 null 예외처리
        					if(isMap.get("noticeLowLimit")==null){
        						isMap.put("noticeLowLimit",0);
        					}
        					
        					//기타발주처 : 1
        					isMap.put("inputType","1");
            				
            				//접근성
        					isMap.put("area1","00");
            				
        					
            				//자체 검수 여부
        					isMap.put("noticeCheckYn","N");
        				}
        			}//end for
        			
        			if(status.equals("취소공고")){
        				/*isMap.put("noticeType", "2");
        				
        				try {
    	    				//취소공고는 update 처리함
    						announcementMngService.updateBiddingInfoAPI(isMap);
    	    				logger.info("한국도로공사 취소update==>공고번호:"+isMap.getParameter("noticeNumber"));
    					} catch (Exception ex) {
    						// TODO: handle exception
    						System.out.println(ex);
    						logger.info("한국도로공사 취소등록오류==>공고번호:"+isMap.getParameter("noticeNumber"));
    					}*/
        			}else{
        				isMap.put("noticeType", "0"); //입찰분류:일반
        				
        				if(status.equals("정정공고")){
        					isMap.put("noticeType", "1"); //입찰분류:정정
        				}
        				
            	    	if(debug.equals("Y")){ //테스트용
            	    		isDuplication = false;
            	    	}
            	    	
            	    	if(!isDuplication){
            	    		isMap.put("perLowLimit","0");
            	    		isMap.put("perHighLimit","0");
            	    		isMap.setParameter("debug",debug); //테스트용
            	    		//==========================================================
                			// 공고 기본 정보 insert
                			//==========================================================
                			try {
                				announcementMngService.insertServerAPI(isMap);
                				logger.info("한국마사회 등록==>공고번호:"+isMap.getParameter("noticeNumber"));
            				} catch (Exception ex) {
            					// TODO: handle exception
            					System.out.println(ex);
            					logger.info("한국마사회 등록오류==>공고번호:"+isMap.getParameter("noticeNumber"));
            				}
            	    	}//end if
        			}//end else
        		}//end while
            }//end for
    	}//end for 목록
    }
    
    /**
     * 한국마사회 개찰정보
     * @throws Exception
     */
    @RequestMapping(value="/getEbidKraResult")
    public void getEbidKraResult() throws Exception {
    	String debug = ""; //테스트 Y
    	
    	Calendar calendar = Calendar.getInstance();
    	endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, -7);
    	startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	
    	//전체페이지수 확인
    	String paramURL = "http://ebid.kra.co.kr/res/cons/list.do?open_date_from="+startDt+"&open_date_to="+endDt;
        Document doc = Jsoup.connect(paramURL).get();
    	
//    	Elements titlesPage = doc.select("a");
//    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
//    	int totalPage = Integer.parseInt(tempStr.substring(tempStr.lastIndexOf("/")+1,tempStr.length()-1));
        
        int totalPage = 1;
    	
    	//페이지수만큼 목록정보 가져오기
    	int startnum=1;
    	for(int pageNo=1;pageNo<=totalPage; pageNo++){
    		if(pageNo>1) startnum=startnum+10;
    		int endnum=10*pageNo;
            doc = Jsoup.connect(paramURL+"&page="+pageNo+"&startnum="+startnum+"&endnum="+endnum).get();
            Elements titles = doc.select("table");
            Element e = titles.get(1);
            //for(Element e){
        		Iterator<Element> iterElem = e.getElementsByTag("tr").iterator();
        		
        		while(iterElem.hasNext()){
        			Elements titles2 = iterElem.next().getAllElements();
        			
        			//공고번호 중복 검색
        			ParamMap isMap = new ParamMap();
        			if((titles2.get(2).getElementsByTag("td").text()).length() > 0){
        				
	        			isMap.setParameter("noticeNumber",titles2.get(2).getElementsByTag("td").text());
	//        			System.out.println(titles2.get(3).getElementsByTag("td").text());
	        			ResultDataMap noticeMap = announcementMngService.getNoticeInfo(isMap);
	        			if(noticeMap!=null){
	        				String isResult = noticeMap.getString("isResult"); //개찰결과
	            			String number = noticeMap.getString("number");
	            			
	            			isMap.put("number", number);
	            			
	            			if(isResult.equals("N")){
	            				//공고번호 
	            				String noticeNumber = (titles2.get(3).getElementsByTag("td").text()).replace("-", "");
	            				isMap.putAll(getEbidKraSubResult(noticeNumber)); //넘겨받은 값 저장
	                			
	                			//개찰정보 등록
	                			isMap.put("anaAdminName", "server");
	            				
	//            		    	announcementMngService.updateSuccessBidInfo(isMap);
	            			}
	        			}
        			}
        		}//end while
           // }//end for
    	}//end for 목록
    	
    }
    
    /**
     * 한국마사회 개찰 상세정보
     * @param noticeNumber
     * @return
     * @throws Exception
     */
    public ParamMap getEbidKraSubResult(String noticeNumber) throws Exception {
    	ParamMap rateMap = new ParamMap();
    	
    	//상세정보
    	String paramURL = "http://ebid.kra.co.kr/res/cons/view.do?b_code="+noticeNumber+"&b_type=1";
    	//업체정보 
//    	paramURL = "http://ebid.kra.co.kr/res/result/bd_list_result_company_1.do?page=1&b_code=2016090630&select_method=11";
    	Document doc = Jsoup.connect(paramURL).get();
    	Elements titles = doc.select("div.content_areas");
    	LinkedList<LinkedHashMap> resultList1 = new LinkedList<LinkedHashMap>();
    	LinkedList<LinkedHashMap> resultList2 = new LinkedList<LinkedHashMap>();
        for(Element e:titles){
    		Iterator<Element> iterElem = e.getElementsByTag("table").iterator();
    		
    		while(iterElem.hasNext()){
    			Elements titles2 = iterElem.next().getAllElements();
    			
    			if("입찰정보".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//기초금액(예비가격기초금액)
    				rateMap.setParameter("BasePrice",titles2.get(5).getElementsByTag("td").text().replace(",",""));
    				//예정가격
    				rateMap.setParameter("PrePrice",titles2.get(15).getElementsByTag("td").text().replace(",",""));
    				
    				//추첨예가 update
    				String ckPrice1 = titles2.get(9).getElementsByTag("td").text().replace(",","");
    				String ckPrice2 = titles2.get(10).getElementsByTag("td").text().replace(",","");
    				String ckPrice3 = titles2.get(11).getElementsByTag("td").text().replace(",","");
    				String ckPrice4 = titles2.get(12).getElementsByTag("td").text().replace(",","");
    				
    				ParamMap paramMap = new ParamMap();
    				paramMap.setParameter("noticeNumber",noticeNumber);
    				ResultDataMap prePrice =apiService.getPrePrice(paramMap);
    				if(prePrice!=null){
    					paramMap.putAll(prePrice);
        				
        				for (String price : prePrice.keySet()) {
        					if(price.startsWith("price")){
        						if(ckPrice1.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}else if(ckPrice2.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}else if(ckPrice3.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}else if(ckPrice4.equals(prePrice.getString(price))){
        							String count = price.replace("price", "");
        							paramMap.put("count"+count, "1");
        						}
        					}
    					}
        				
        				rateMap.putAll(paramMap); //복수예가 업데이트
    				}
    			}else if("입찰업체".equals(titles2.get(1).getElementsByTag("caption").text())){
    				//1순위 확인
    				String ckValue0 = titles2.get(12).getElementsByTag("td").text(); //업체명
    				String ckValue1 = titles2.get(13).getElementsByTag("td").text(); //대표자
    				String ckValue2 = titles2.get(14).getElementsByTag("td").text().replace(",","").trim(); //투찰금액
    				
    				//투찰업체현황
    				paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidResult/bidResult.jsp?p_notino="+noticeNumber+"&p_bidno=1&p_bidseq=1";
    				doc = Jsoup.connect(paramURL).get();
    		    	
    		    	Elements titlesPage = doc.select("div.totalCount_001");
    		    	String tempStr = titlesPage.get(0).getElementsByTag("div").text();
    		    	int totalPage = Integer.parseInt(tempStr.replace("총","").replace("건","").trim());
    		    	int startnum=1;
    		    	
    		    	ParamMap tempMap1 = new ParamMap(); //1순위 업체부터 이후 업체 등록
    		    	ParamMap tempMap2 = new ParamMap(); 
    		    	String tempMapSet = "N"; //1순위 업체 등록 시작
    		    	for(int i=1; i<=Math.ceil((double)totalPage/10);i++){
    		    		if(i>1) startnum=startnum+10;
    		    		int endnum=10*i;
    		    		
    		    		paramURL = "http://ebid.ex.co.kr/ebid/jsps/ebid/const/bidResult/bidResult.jsp?p_notino="+noticeNumber+"&p_bidno=1&p_bidseq=1&page="+i+"&startnum="+startnum+"&endnum="+endnum;
    		    		doc = Jsoup.connect(paramURL).get();
    		    		Elements subElm = doc.select("tr");
    		    		for(Element el:subElm){
    		    			Elements tdEl = el.getAllElements();
    		    			//회사명
    		    			String mp_c_name = tdEl.get(2).getElementsByTag("td").text();
    		    			//대표자
    		    			String mp_president = tdEl.get(3).getElementsByTag("td").text();
    		    			//사업자번호
    		    			String mp_busy_num = tdEl.get(4).getElementsByTag("td").text().replace("-","").trim();
    		    			//투찰금액
    		    			String tempCkValue2 = tdEl.get(5).getElementsByTag("td").text().replace(",","").trim();
    		    			
    		    			if(StringUtils.isNotEmpty(tempCkValue2)){
    		    				LinkedHashMap tempMap = new LinkedHashMap(); 
        		    			tempMap.addParameter("mp_c_name", mp_c_name);
    		    				tempMap.addParameter("mp_president", mp_president);
    		    				tempMap.addParameter("mp_busy_num", mp_busy_num);
    		    				tempMap.addParameter("tempCkValue2", tempCkValue2);
    		    				
        		    			if(tempMapSet.equals("N")){
        		    				//1순위 업체인지 확인
            		    			if(ckValue2.equals(tempCkValue2)){
            		    				//1순위 업체부터 이후 업체 등록
            		    				tempMapSet="Y";
            		    				resultList1.add(tempMap);
            		    			}else{
            		    				resultList2.add(tempMap);
            		    			}
        		    			}else{
        		    				resultList1.add(tempMap);
        		    			}
    		    			}
    		    		}//end for
    		    	}//end for
    			}
    		}
        }
        
        //참가업체 문자열 만들기
        StringBuffer rankList = new StringBuffer();
        int i=1;
        for (LinkedHashMap linkedHashMap : resultList1) {
        	String tempStr = i+"|"+linkedHashMap.get("mp_busy_num")+"|"+linkedHashMap.get("mp_c_name")+"|"+linkedHashMap.get("mp_president");
        	
        	if(StringUtils.isEmpty((String)linkedHashMap.get("tempCkValue2"))){
        		tempStr = tempStr.concat("||");
        	}else{
        		Double preRate = ((Double.parseDouble((String) linkedHashMap.get("tempCkValue2"))/rateMap.getDouble("PrePrice"))*100);
            	String rate = String.format("%.4f", preRate);
            	tempStr = tempStr.concat("|"+linkedHashMap.get("tempCkValue2")+"|"+rate);
        	}
        	
        	tempStr = tempStr.concat("|||||\t");
        	
        	rankList.append(tempStr);
        	i++;
		}
        
        for (LinkedHashMap linkedHashMap : resultList2) {
        	String tempStr = i+"|"+linkedHashMap.get("mp_busy_num")+"|"+linkedHashMap.get("mp_c_name")+"|"+linkedHashMap.get("mp_president");
        	
        	if(StringUtils.isEmpty((String)linkedHashMap.get("tempCkValue2"))){
        		tempStr = tempStr.concat("||");
        	}else{
        		Double preRate = ((Double.parseDouble((String) linkedHashMap.get("tempCkValue2"))/rateMap.getDouble("PrePrice"))*100);
            	String rate = String.format("%.4f", preRate);
            	tempStr = tempStr.concat("|"+linkedHashMap.get("tempCkValue2")+"|"+rate);
        	}
        	
        	tempStr = tempStr.concat("|||||\t");
        	
        	rankList.append(tempStr);
        	i++;
		}
        
        rateMap.setParameter("rankList",rankList.toString());
        return rateMap;
    }
    
//    public static void main(String[] args) {
//    	new NoticeBaseJobBean();
//
//    }
}
