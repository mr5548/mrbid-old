package kr.co.mrbid1.svc.announcement.batch;

import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.analysis.service.FutureAnalysisService;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.announcement.service.MyBoxJobService;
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
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

import com.sun.jmx.snmp.Timestamp;

import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * vip 자동금액 스케쥴러
 * @author user
 *
 */
@Controller 
public class MyBoxJobBean extends QuartzJobBean {
	private static final String String = null;

	protected Logger logger = LogManager.getLogger(getClass());
	
	private MyBoxJobService myBoxJobService; 
	private AnalysisMngService analysisMngService;
	private AnnouncementService announcementService; //복수예가 조회로 추가함.2016-09-05
	private FutureAnalysisService futureAnalysisService; //예가 추첨빈도 조회. 2017-10-10
	
	public static String debug = ""; //테스트용
	public static String testdual = "Y"; //다중 테스트 'Y'(기본값:Y) 시작 (2018-12-31)
	public static String testdebug = ""; //다중 테스트 디버깅(개찰완료 체크 안하도록 함,기본값:"") 
	public static String selectAutoDt = ""; 
	public static String selectAutoDt2 = ""; 
	public static int allNoticeSum = 0; //검색공고수All
	public static int noticeSum = 0; //공고수
	public static int compSum = 0; //업체수
	public static int resultSum = 0; //성공건수
	public static int errorSum = 0; //오류건수
	ResultDataList allPriceCaseList = new ResultDataList();
	ResultDataList allPriceCaseList2 = new ResultDataList();
	
	@Override
	protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
		logger.info("자동금액 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		Calendar now = Calendar.getInstance();
		int hour = now.get(Calendar.HOUR_OF_DAY);
		
    	///admin/analysis/announcement/mybox/Tupdate.json
    	/*
    	comMap -> 	mbNum : mbNum, basePrice :basePrice, noticeLowLimit :noticeLowLimit, keyBaseTable :keyBaseTable
    	priceMap ->	percent : percent,	mbPrice : mbPrice
    	
    	추가 배열 : tempComp , tempPrice
    	등록 결과 YN : succesYN
    	사용 테이블 : BP_mybox_vip
    	오류 테이블 : BP_mybox_vip_Log
		*/
		
    	try {
    		if(hour==1){
    			//알파원신규 사용 데이터 db 처리(2019.5.22)
    			autoResultA1();
    			autoResultA1Code(); //알파원v3 통계 자료
    			//deleteRivalMemo(); //경쟁사관리 메모 삭제(한달후 정보 자동삭제)
    		}else if(hour==2 || hour==4 || hour==22){
    			if(hour==2){
    				autoPrice("T", "A1Ck"); //2023.3.8 통계생성
    			}else if(hour==4){
	    			//오전 9시 30분 가상분석금액 자동입력 -> 오후 10시로 변경
	    	    	//autoPrice("T","B"); //관내공고 2016-12-22부터 적용시작,//TODO:2018-2-9 관내 경쟁률대비 테스트 시작=>2018-3-16 관내 사장님 방법 테스트 적용,2018-3-26 관내-이
	    	    	//autoPrice("T","A1"); //2018-4-30 알파원 테스트 진행
	    			autoPrice("T","A2"); //2018-10-15 알파원 테스트 진행 ,2018-10-31 미래 알파원 테스트 진행
	    			autoPrice("T","V2"); //2018-10-15 알파원 테스트 진행 ,2018-10-31 미래 알파원 테스트 진행
	    			autoPrice("T","A1"); //2023-03-10
	    	    	//autoPrice("T","A3"); //알파원v3 2019-11-07 중단
	    	    	//autoPrice("T","N"); 
	    	    	//autoPrice("T","P"); //예가 공개 발주처처리 
	//    	    	autoPrePrice(); //예가 공개 발주처처리 
	    			autoPrice("T","CN"); //지역별 최다낙찰업체 2023-06-01
    			}else if (hour==22){
    	    		//sortPrePriceList(); //예가 추첨빈도 등록
    	    		firstTestList(); //알파비 테스트 제시가 1순위 등록
    	    		
    	    	}
    	    	
    	    	testdual = "";
    	    	autoPrice("T","V2"); //2018-10-15 알파원 테스트 진행 ,2018-10-31 미래 알파원 테스트 진행
    	    	autoPrice("T","A2");
    	    	autoPrice("T","V3");
    	    	//autoPrice("T","L5"); //2022-08-05 고액 세이버 테스트
    	    	autoPrice("T","A1");
    	    	//autoPrice("T","P");
    		}else{
    			//30 7,9,11,14,16,19,22 분석금액 자동입력
//    			autoPriceReal();
    			//autoPrice("R","A1"); //2018-5-8 비드먼저 알파원 진행, 2018-7-27 중단
    			//autoPrice("R","B"); //관내공고 2016-12-29부터 적용시작 //TODO:2018-3-13 관내 경쟁률대비 적용 //2018-3-26,2시30분 부터 사장님 방법 적용
    			//autoPrice("R","N");
    			//autoPrice("R","V2"); //2018-6-11 관내(관리자선택),기본 방법 통합 처리  //2019-02-19 4시30분 중지
    			//autoPrice("R","A2"); //2018-11-19 알파원 신규 모두 적용함  //2019-02-19 4시30분 중지
    			
    			//2019-03-28 자동금액 전체 중단처리-사장님 요청
    			autoPrice("R","All"); //2019-02-01 관리자 방법선택 처리 //2019-02-19 Real 적용 4시30분
    			//autoPrice("R","P");
    			
    			
    			if(hour==19){
        			sortPrePriceList(); //예가 추첨빈도 등록
        		}
    		}
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
    	
    	logger.info("공고수 : "+noticeSum+" 업체수 : "+compSum+" 성공건수 : "+resultSum+" 오류건수 : "+errorSum);
    	logger.info("selectDt:"+selectAutoDt+" ~ selectDt2:"+selectAutoDt2);
		logger.info("자동금액 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
    @Autowired
	public void setAnalysisMngService(AnalysisMngService analysisMngService) {
		this.analysisMngService = analysisMngService;
	}
    
    @Autowired
	public void setAnnouncementService(AnnouncementService announcementService) {
		this.announcementService = announcementService;
	}
    
    @Autowired
    public void setFutureAnalysisService(FutureAnalysisService futureAnalysisService) {
		this.futureAnalysisService = futureAnalysisService;
	}
    
    @Autowired
	public void setMyBoxJobService(MyBoxJobService myBoxJobService) {
		this.myBoxJobService = myBoxJobService;
	}

	@RequestMapping("/testRun")
	public void testRun(HttpServletRequest request) {
		autoResultA1();
		autoResultA1Code(); //알파원v3 통계 자료
	}
	
	@RequestMapping("/testAll")
	public void testAll() {
		/*autoPrice("T","V2"); //2018-10-15 알파원 테스트 진행 ,2018-10-31 미래 알파원 테스트 진행
    	autoPrice("T","A2"); //2018-10-15 알파원 테스트 진행 ,2018-10-31 미래 알파원 테스트 진행
    	autoPrice("T","P"); //예가 공개 발주처처리 
*/    	testdual = "";
    	/*autoPrice("T","V2"); //2018-10-15 알파원 테스트 진행 ,2018-10-31 미래 알파원 테스트 진행
    	autoPrice("T","A2");
    	autoPrice("T","P");
    	autoPrice("T","CN"); 
    	*/
	}
	
	/**
	 * 단위 테스트용 메소드
	 * 2023-09-11
	 * 쿼리 값 받아오려면 analysisMngService.getTestString 수정하여 사용
	 */
	@RequestMapping("/hjTest")
	public void hjTest(){
		/*String testArr = "01072076424,01094853887,01031702476,01036615246,01022759587";
		String[] phoneArr = null;
		phoneArr = testArr.split(",");
		String[] newArr = new String[phoneArr.length+1];
		System.arraycopy(phoneArr, 0, newArr, 0, phoneArr.length);
		ParamMap paramMap = new ParamMap();
		paramMap.put("name", null);
		
		newArr[phoneArr.length] = analysisMngService.getTestString(paramMap);
		System.out.println("============================================================================");
		for(String phoneStr : newArr){
			System.out.println("hjTest - "+phoneStr);
		}*/
		
		List<Map<String,String>> testArr = new ArrayList<Map<String,String>>();
		Map<String,String> hjMap = null;
		
		for(int i = 1 ;  i <= 5 ; ++i){
			hjMap = new HashMap<String,String>();
			hjMap.put("test"+i,"hj"+i);
			testArr.add(hjMap);
		}
		
		for(Map<String,String> temp : testArr){
			temp.put("newValue", "hj");
		}
		
		for(Map<String,String> printTemp : testArr){
			Iterator<String> keys = printTemp.keySet().iterator();
			while(keys.hasNext()){
				System.out.println(keys.next());
			}
			
		}
		
	
	}
	
	
	/**
	 * 회원사 개찰 순위 정보 저장-통계에서 사용
	 * 2018-11-01
	 * +- 10순위 데이터 등록, 세이버매트릭스 사용 - (2021-06-11)
	 * @param request
	 */
	@RequestMapping("/joinRank")
	public void joinRank(HttpServletRequest request) {
		String startTimeInfo = request.getParameter("s");
		String endTimeInfo = request.getParameter("e");
		
		//String startTimeInfo = "2021-07-02";
		//String endTimeInfo = "2021-07-12";
		//String noticeNumber = "E012105487";

		// 시작시간 설정
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("startTime", startTimeInfo);
		paramMap.setParameter("endTime", endTimeInfo);
		//paramMap.setParameter("noticeNumber",noticeNumber);
		
		//ResultDataList approxBoxList = analysisMngService.getAnalysisApproxBoxListJob(paramMap);
		
		ResultDataList approxBoxList = announcementService.getAnalysisBoxListJob(paramMap);
	}
	
	@RequestMapping("/autoParam")
	public void autoParam(HttpServletRequest request) {
		String testType = request.getParameter("t");
		String preType = request.getParameter("p");
		autoPrice(testType, preType);
	}
	
	@RequestMapping("/autoPriceA1Cnt2023")
	//알파원 예가선택번호 통계 개선, 2023.02.01
	//cd=20230201 
	//매월초 한번  실행
	public void autoPriceA1Cnt2023(HttpServletRequest request){
	   ParamMap allMap = new ParamMap();
	   allMap.setParameter("currentdate", request.getParameter("cd"));
	   allMap.setParameter("tempmon", "1");
	   //allMap.setParameter("subCode", request.getParameter("cd2")); //S1~S4
	   
	   try {
		    
		    allMap.setParameter("subCode", "S1"); //S1~S4
		    announcementService.insertAutoPrePriceA1Cnt(allMap);
		    
		    allMap.setParameter("subCode", "S2"); //S1~S4
		    announcementService.insertAutoPrePriceA1Cnt(allMap);
		    
		    allMap.setParameter("subCode", "S3"); //S1~S4
		    announcementService.insertAutoPrePriceA1Cnt(allMap);
		    
		    allMap.setParameter("subCode", "S4"); //S1~S4
		    announcementService.insertAutoPrePriceA1Cnt(allMap);
		    
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
		
	@RequestMapping("/autoPriceA12023")
	//알파원 예가통계 개선, 2023.02.01
	public void autoPriceA12023(HttpServletRequest request){
	   ParamMap allMap = new ParamMap();
	   allMap.setParameter("currentdate", request.getParameter("cd"));
	   allMap.setParameter("tempmon", "1");
	   //allMap.setParameter("subCode", request.getParameter("cd2")); //NS1~NS4
	   
	   try {
		    allMap.setParameter("subCode", request.getParameter("NS1")); //NS1~NS4
		    announcementService.insertAutoPrePriceA1(allMap);
		    
		    allMap.setParameter("subCode", request.getParameter("NS2")); //NS1~NS4
		    announcementService.insertAutoPrePriceA1(allMap);
		    
		    allMap.setParameter("subCode", request.getParameter("NS3")); //NS1~NS4
		    announcementService.insertAutoPrePriceA1(allMap);
		    
		    allMap.setParameter("subCode", request.getParameter("NS4")); //NS1~NS4
		    announcementService.insertAutoPrePriceA1(allMap);		   
		    
		} catch (Exception e) {
			// TODO: handle exception
		}
	 }
	
	/**
	 * @param testType : T(테스트), R(리얼 분석담당자-테스트)
	 * @param preType : N(통계자료사용), P(예가 통계자료사용), B(관내공고 계산)
	 * @return
	 */
	public String autoPrice(String testType, String preType) {
		ParamMap paramMap = new ParamMap();
		
		Calendar calendar = Calendar.getInstance();
		
//		if(testType.equals("R")){
		// TODO 나라장터(+2), 기타발주처(+3) 검색종료일자 다르게함.
		// TODO !수정 :: 2016.09.23 변경사항 : 서버실행 다음날 데이터를 대상으로함.예)서버실행 9/23이면 공휴일 제외하고 9/26일
		// TODO !수정 :: 공고 추정가격 10억이상이면 발주처통계 사용, 기타 전체통계 사용
			
			for(int k=0; k<1; k++){
				paramMap = new ParamMap();
				calendar = Calendar.getInstance();
				
				paramMap.setParameter("dayRun",k); //실행간격
				paramMap.setParameter("searchTime", "CloseBidTime");
				paramMap.setParameter("testdebug", testdebug);
				
				if(testType.equals("R")){
					paramMap.setParameter("testType", "real");
				}else{
					paramMap.setParameter("testType", "test");
				}
				
				//2016.10.28 변경사항 : 화,목 마감공고 건만 등록함.
				if(debug.equals("")){
					if(k==0){
						//2018-5-2 공휴일 중지 처리 안하도록 이차장 요청
						/*if("2018-05-01".equals(DateFormatUtils.format(calendar, Constants.DATE_FORMAT))||"2018-05-07".equals(DateFormatUtils.format(calendar, Constants.DATE_FORMAT))||"2018-05-22".equals(DateFormatUtils.format(calendar, Constants.DATE_FORMAT))||"2018-06-06".equals(DateFormatUtils.format(calendar, Constants.DATE_FORMAT))||"2018-06-13".equals(DateFormatUtils.format(calendar, Constants.DATE_FORMAT))){
							break;
						}*/
						
						if(calendar.get(Calendar.DAY_OF_WEEK)==7){ //토
							//토,일은 실행 안함
							//break;
							//2018-3-26 토,일도 실행 되도록 이차장 요청
							calendar.add(Calendar.DATE, 4); 
						}else if(calendar.get(Calendar.DAY_OF_WEEK)==2||calendar.get(Calendar.DAY_OF_WEEK)==3||calendar.get(Calendar.DAY_OF_WEEK)==1){//월,화,일
							calendar.add(Calendar.DATE, 3);  
						}/*else if(calendar.get(Calendar.DAY_OF_WEEK)==5 || calendar.get(Calendar.DAY_OF_WEEK)==6){ //목,금요일
							//다음주 월,화로 재설정
							calendar.add(Calendar.DATE, 5);  
						}*/else{
							calendar.add(Calendar.DATE, 5);
						}
					}else{
						break;
					}
				}//end if
				
				Calendar calendar2 = Calendar.getInstance();
				paramMap.setParameter("selectDt", DateFormatUtils.format(calendar2, Constants.DATE_FORMAT));
				paramMap.setParameter("selectDt2", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
				
				//현재날짜 기준 - 실행기간 재설정
				//!근로자의 날은 공휴일 아니여도 날짜는 조정함...(2018-05-02 이차장 요청)
				//중간에 쉬는날 포함도 재설정(2018-5-3)
				String[] selectDtArr = {"2019-09-11","2019-09-12","2019-09-13"};
				for (String string : selectDtArr) {
					if(string.equals(DateFormatUtils.format(calendar2, Constants.DATE_FORMAT))){
						paramMap.setParameter("selectDt2", "2019-09-18");
						break;
					}
				}
				
				//시작일 확인후 종료일 재설정
				String[] selectDtArr2 = {"2023-09-25","2023-09-26","2023-09-27","2023-10-04","2023-10-05","2023-10-06"};
				String[] selectDtArr3 = {"2023-10-04","2023-10-05","2023-10-06","2023-10-10","2023-10-11","2023-10-12"};
				for (int i = 0; i < selectDtArr2.length; i++) {
					if(selectDtArr2[i].equals(DateFormatUtils.format(calendar2, Constants.DATE_FORMAT))){
						paramMap.setParameter("selectDt2", selectDtArr3[i]);
						break;
					}
				}
				//==============================================================================
				//TEST
				//paramMap.setParameter("testNoticeNumber","20230243232"); //테스트용 공고번호,수동처리
				/*paramMap.setParameter("selectDt", "2023-11-10");
				paramMap.setParameter("selectDt2", "2023-11-12");*/
				//==============================================================================
				
				//paramMap.setParameter("InputType",String.valueOf(k)); //나라장터0, 기타발주처:1
				
				//logger.info("k:"+k);
				logger.info("selectDt:"+paramMap.getParameter("selectDt")+" selectDt2:"+paramMap.getParameter("selectDt2"));
				selectAutoDt = paramMap.getParameter("selectDt");
				selectAutoDt2 = paramMap.getParameter("selectDt2");
				
				paramMap.setParameter("testdual",testdual);
				paramMap.setParameter("debug",debug);
				
				//==============================================================================
				//TEST
				/*paramMap.setParameter("runcaseCodeCheck","AOP");
				myBoxJobService.runPrePriceA2(paramMap, testType);*/
				//==============================================================================
				
				if(preType.equals("N")){
					runPrice(paramMap, testType); //제시가격 등록처리(기본통계)
				}else if(preType.equals("P")){
					runPrePrice(paramMap, testType); //제시가격 등록처리(예가통계)
				}else if(preType.equals("B")){
					runBoundPrice(paramMap, testType); //제시가격 등록처리(관내공고)
				}else if(preType.equals("A1Ck")){
					runPrePriceA1Check(paramMap); //선택공고 예가통계
				}else if(preType.equals("A1")){
					//runPrePriceA1(paramMap, testType); //비드컨트롤용-알파원
					myBoxJobService.runPrePriceA1V2(paramMap, testType); //비드컨트롤용-알파원, 2023.02.22 수정
				}else if(preType.equals("V2")){
					myBoxJobService.runPriceV2(paramMap, testType); //알파비-제시가격 통합(기본,관내)
				}else if(preType.equals("V3")){
					myBoxJobService.runPriceV3(paramMap, testType); //알파비 v3(2019-10-30) 우선순위 무시 최종값 랜덤 처리
				}else if(preType.equals("A2")){
					myBoxJobService.runPrePriceA2(paramMap, testType); //비드컨트롤용-알파원(현이사님) 낙찰률 count사용
				}else if(preType.equals("All")){
					myBoxJobService.runPriceAll(paramMap, testType); //관리자 방법 선택 처리(2019-01-28)
				}else if(preType.equals("A3")){
					myBoxJobService.runPrePriceA3(paramMap, testType); //알파원 v3(2019-10-04) 조달청,행정안전부 낙찰률 count사용
				}else if(preType.equals("TT")){
					runPriceTT(paramMap, testType); //사정율 지정 테스트,2020-08-25
				}else if(preType.equals("CN")){
					myBoxJobService.runPriceCN(paramMap, testType); //최다낙찰업체,2022-01-26
				}else if(preType.equals("L5")){
					myBoxJobService.runPriceL5(paramMap, testType); //세이버 고액현황 기준, 김지현과장 방법, 2022-07-28
				}
			}//end for
//		}//end if testType(R)
		/*else if(testType.equals("T")){
			if(preType.equals("N")){
				runPrice(paramMap, testType); //제시가격 등록처리(기본통계)
			}else if(preType.equals("P")){
				runPrePrice(paramMap, testType); //제시가격 등록처리(예가통계)
			}else if(preType.equals("B")){
				runBoundPrice(paramMap, testType); //제시가격 등록처리(관내공고)
			}
		}*///end if testType(T)
		
		return "/sample/emptyLayout";
	}
	
	//제시가격 등록처리
	public void runPrice(ParamMap paramMap, String testType){
		logger.info("runPrice 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,12 발주처 실행안함
			if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}
			
			//리얼 검수있는 공고만 확인
			if(testType.equals("R")){
				if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
						continue;
				}
			}
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=5000;
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
		    inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			// *** 1,2주 낙찰사정율~ 10억이상사정율로 자동등록 ***
			//추정가격 확인(10억이상인지)->3억이상으로 변경->10억이상변경(2017.11.14)
			inputMap.setParameter("largeYn","N");
			inputMap.setParameter("case_code","NA");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//공고 사정율 검색조건으로 전달
			if(tempNotice.getDouble("perLowLimit") == 97.5){
				inputMap.setParameter("base1",98.5);
			}else{
				inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
			}
			
			if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
				inputMap.setParameter("base1",98.7);
				inputMap.setParameter("base2",101.5);
			}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
				inputMap.setParameter("base1",98.8);
				inputMap.setParameter("base2",101.2);
			}else{
				inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
			}
			
			
			inputMap.setParameter("NoticeOrgan",NoticeOrgan);
			
			inputMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
			inputMap.setParameter("localName",tempNotice.getString("localName")); //지역
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","N");
			
			//업체정보 조회
			//TODO : Call >> 업체정보 조회
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//전국,관내,도내 구분하기
			//전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
			String[] nlocCode1 = (tempNotice.getString("nlocCode1")).split("\\|"); //지역1 코드
			String[] nlocCode2 = (tempNotice.getString("nlocCode2")).split("\\|"); //지역2 코드
			String localCheck = "";
			double dSpace = 0.00494;
			
			nlocCode1_loop:
			if(nlocCode1.length>0){
				for(int i=0;i<nlocCode1.length;i++){
					if(Integer.parseInt(nlocCode1[i])==0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LA"; //전국
						minus = 50000;
						dSpace = 0.03;
						
						//2018-4-5, 상.하수도설비공사업-전국 5억이상 30만원 차감
						if((tempNotice.getString("licenseName2").trim()).equals("상.하수도설비공사업")){
							if(500000000<=tempNotice.getDouble("assumPrice")){
								minus = 300000;
							}
						}
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode2[i])>0){
						localCheck = "LJ"; //관내
						inputMap.setParameter("base2",102); //2018.2.13
						dSpace = 0.2;
						minus = minusPrice("LJ",(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LP"; //도내
						dSpace = 0.03;
						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}
				}
			}
			
			ResultDataList tempPriceList = new ResultDataList();
			ResultDataList tempVipList = new ResultDataList();
			
			//한국전력공사 - 발주처별 통계 사용
			/*if("3".equals(tempNotice.getString("noticeOrgan"))){
				inputMap.setParameter("code","O");
				inputMap.setParameter("case_code","O");
				
				//vip 사정율, 제시금액
				tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
			}*/
			
			//추정가격 10억이상 자동금액,2017-01-17
			if("Y".equals(inputMap.getParameter("largeYn"))){
				//10억이상 자동금액
				//2018-4-2 발주처,지역+발주처,지역 순으로 변경
				tempPriceList.addAll(analysisMngService.getAnalyzeLarge(inputMap));
				inputMap.setParameter("case_code","NL");
				
				//2018-4-5 적용,전국 10억이상 -30만원 차감처리
				if(localCheck.equals("LA")){
					minus = 300000; 
				}
			}else{
				//화요일 공고건은 10억이상 데이터로 먼저 입력하기(2017.09.05 현이사님 요청, 2017.09.08부터 실행시작.)
				String weekDay = tempNotice.getString("closeBidTime");
				Calendar calendar = Calendar.getInstance();
				calendar.set(Integer.parseInt(weekDay.split("-")[0]), Integer.parseInt(weekDay.split("-")[1]) - 1, Integer.parseInt(weekDay.split("-")[2]), Calendar.AM, 0, 0);
				
				//2017.12.26 (+,-) 신규데이터 사용
				/*
				   전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
				   프로시져 최종 결과 테이블에 등록 PRO_ANALYZE_LOCAL_LA,PRO_ANALYZE_LOCAL_LJ,PRO_ANALYZE_LOCAL_LP
				 */
				/*if(testType.equals("T")){
					if(localCheck.equals("LA")){
						inputMap.setParameter("code","LA"); //전국
						inputMap.setParameter("case_code","LA");
					}else if(localCheck.equals("LP")){
						inputMap.setParameter("code","LP"); //도내
						inputMap.setParameter("case_code","LP");
					}
					
					if(!localCheck.equals("LJ")){
						tempPriceList.addAll(analysisMngService.getLocalCodeList(inputMap));
					}
				}*/
				
				//관내 공고 방법 변경,2018-1-9
				/*if(testType.equals("R")){
					if(localCheck.equals("LJ")){
						inputMap.setParameter("code","LJ"); //관내
						inputMap.setParameter("case_code","LJ");
						tempPriceList.addAll(analysisMngService.getLocalCodeList(inputMap));
					}
				}*/
				
				//2018-02-09, 관내 공고 참가업체(경쟁률 방법-이현희)
				//PRO_ANALYZE_LOCAL2 , BP_analyze_local2
				//2018-03-13 관내 공고 참가업체(경쟁률 방법-이현희) Real 적용시작
				//2018-03-16 관내 공고 Real(이현희차장 방법), Test(사장님 방법) 적용시작
				//2018-03-26 오후2시30분 부터 관내 공고 Real(사장님), Test(이차장) 적용시작
				/*if(testType.equals("T")){
					if(localCheck.equals("LJ")){
						inputMap.setParameter("code","L2"); //관내
						inputMap.setParameter("case_code","L2");
						tempPriceList.addAll(analysisMngService.getAnalyzeLocal2(inputMap));
					}
				}*/
				
				
				//월,목-전체통합, 화,금-전체기본, 수-예가 추첨빈도
		    	//if(testType.equals("T") || calendar.get(Calendar.DAY_OF_WEEK) == 3){
	    		/*inputMap.setParameter("largeYn","Y");
				tempPriceList.addAll(analysisMngService.getAnalyzeLarge(inputMap));
				inputMap.setParameter("case_code","L");
				inputMap.setParameter("largeYn","N");*/
				
				//예가 추첨빈도로 산출(Test 먼저 시작), 2017-10-20
				//수요일 사용,2017-11-30
				/*if(calendar.get(Calendar.DAY_OF_WEEK) == 4){ 
					tempPriceList.addAll(analysisMngService.getAnalyzePrice(inputMap));
					inputMap.setParameter("case_code","AP");
				}*/
				
				// 월,목요일 사용, 2017-11-30
				// 수,목요일 사용, 2017-12-05
				// start >> *** 2016.11.18 vip 결과 병합해서 새로운값 생성 ***
				//if(calendar.get(Calendar.DAY_OF_WEEK) == 4||calendar.get(Calendar.DAY_OF_WEEK) == 5){ 
				
				//2018.2.13 관내건 > 입력값 부족할 경우 사용
				/*if(testType.equals("R")){
					if(localCheck.equals("LJ")){
						inputMap.setParameter("case_code","AC");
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
					}
				}*/
					
				// end >> *** 2016.11.18 vip 결과 병합해서 새로운값 생성 ***
//				}
				
				// *** 3,4주 자동등록 ***
				//국방부, 한국전력은 공고 사정율로 검색조건.
				//!수정 :: 2016.09.23 변경사항 :공고 추정가격 10억이상이면 발주처통계 사용, 기타 전체통계 사용
				/*if(1000000000<=tempNotice.getDouble("assumPrice")){
					inputMap.setParameter("code","O");
					inputMap.setParameter("case_code","O");
					inputMap.setParameter("largeYn","N");
					//inputMap.setParameter("NoticeOrgan",NoticeOrgan);
					if(!NoticeOrgan.equals("3")&&!NoticeOrgan.equals("4")){
						inputMap.setParameter("base1","");
						inputMap.setParameter("base2","");
					}
				}*/
				
				//화3,수4,금6 요일 사용, 2017-11-30
				//월2,화3,금6 요일 사용, 2017-12-05
				//모든 요일 사용,2018-01-19
//				if(calendar.get(Calendar.DAY_OF_WEEK) == 2||calendar.get(Calendar.DAY_OF_WEEK) == 3||calendar.get(Calendar.DAY_OF_WEEK) == 6){ 
					//vip 사정율, 제시금액
					if(!"3".equals(tempNotice.getString("noticeOrgan"))){
						tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
					}
//				}
			}
			
			//업체별로 자동금액 확인해서 중복안되도록 저장 처리
			for(ResultDataMap tempComp : sortComList){
				ParamMap updateParamMap = new ParamMap();
				String adminIdx = tempComp.getString("adminIdx"); //담당분석관
				String adminCheck = "";
				String caseCodeCheck = "";
				
				//분석관별 자동금액 검수완료한 공고만 등록함.2016-10-28 추가
				if(testType.equals("R")){
					//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
					if(autoCheckStr.length>0){
						boolean autoCheck = false;
						for(int i=0;i<autoCheckStr.length;i++){
							if(autoCheckStr[i].length()>0){
								adminCheck = autoCheckStr[i].split("\\^")[0];
								caseCodeCheck = autoCheckStr[i].split("\\^")[1];
								if(adminIdx.equals(adminCheck)){
									autoCheck = true;
									break;
								}
							}
						}
						
						if(autoCheck==false){
							continue;
						}
					}
				}
				
				//(리얼)기타발주처이면 등록안함(분석담당자:테스트는 제외) 
				if(testType.equals("R")&&("1".equals(paramMap.getString("InputType")))&&(!adminIdx.equals("223"))){
//					System.out.println("기타발주처 처리 안함......"+tempNotice.getString("noticeOrgan"));
					continue;
				}
				
				//(리얼)추정가격 10억이상은 등록안함(분석담당자:테스트는 제외). 2016-10-18 -> 2016.10.28 조건 삭제요청
//				if(testType.equals("R")&&(1000000000<=tempNotice.getDouble("assumPrice"))&&(!adminIdx.equals("223"))){
//					continue;
//				}
				
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
				ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
				
				//중복확인:공고기준 등록된 금액,사정율 조회하기
				if(testType.equals("R")){
					//분석담당자 지정해서 처리함
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
				}else{
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
				}
				
				//중복확인:회원사기준 등록된 금액,사정율 조회하기
				//회원사 금액 소숫점 2째 자리로 확인,2018-1-10
				ParamMap memberMap = new ParamMap();
				memberMap.setParameter("localCheck",localCheck);
				memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
				memberMap.put("selectDt", paramMap.getString("selectDt"));
				myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
				
				//제시금액 찾기
				if(tempPriceList!=null){
					for (int i = 0; i < tempPriceList.size(); i++) {
						ResultDataMap tempPrice = tempPriceList.get(i);
						String mbPercent = tempPrice.getString("average2");
						Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
						Long mbOrgPrice = mbPrice;
						String overlap="N";//중복확인(중복되면 Y 로 변경)
						
						//테스트,관내 경쟁률대비 방법 참가업체수 간격변경,2018-2-9
						//2018-3-26 테스트로 변경처리
						/*if(testType.equals("T")){
							if(localCheck.equals("LJ")){
								tempPrice.put("vipDetail", tempPrice.getString("vipDetail")+"_"+tempPrice.getString("groupJoiner"));
								if(tempPrice.getString("groupJoiner") != null){
									if("G3".equals(tempPrice.getString("groupJoiner"))){
										dSpace = 0.05;
									}else{
										dSpace = 0.1;
									}
								}
							}
						}*/
						
						loop:
						if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
							//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
							//전국,도내,관내 별로 간격 조정,2018-1-9
							float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+dSpace);
							float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-dSpace);
							
							//공고기준 중복금액 확인
							if(myboxList!=null){
								for(ResultDataMap mybox : myboxList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
									    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
									
								}//end for
							}//end if
							
							//회원사기준 중복금액 확인
							if(myboxMemberList!=null){
								for(ResultDataMap mybox : myboxMemberList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
										if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
								}//end if
							}//end if
						}//end if : loop
						
						if(overlap.equals("N") && mbPrice > 0){
							//mbPrice = mbPrice-1100; //제시가격에서 -1100변경처리,2017-04-18
							//mbPrice = mbPrice-5000; //제시가격에서 -5000변경처리,2017-11-27
							
							//기초금액 3천만원 이상만 금액 조정,2018-1-8
							if(basePrice>30000000){
								Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
								
								//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함,2018-1-9
								if(inputMap.getDouble("base1")<=tempRate){
									mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
								}
							}
												
							//변경전 금액 절삭
							String tempOrgStr = String.valueOf(mbOrgPrice);
							
							if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
								if("1".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-1);
									tempOrgStr = tempOrgStr.concat("0");
								}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
									tempOrgStr = tempOrgStr.concat("00");
								}else if("4".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-3);
									tempOrgStr = tempOrgStr.concat("000");
								}
							}else{
								tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
								tempOrgStr = tempOrgStr.concat("00");
							}
							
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
							
							updateParamMap.put("mbOrgPrice", tempOrgStr); //차감전 제시금액
							updateParamMap.put("mbPrice", tempStr);
							updateParamMap.put("confirmRate", mbPercent);
							updateParamMap.put("step", tempPrice.getString("step"));
							updateParamMap.put("auto", "Y");
							updateParamMap.put("case_code", inputMap.getString("case_code"));
							updateParamMap.put("vip_idx", i);
							updateParamMap.put("step_idx", tempPrice.getInteger("rownum")); //step별 위치
							updateParamMap.put("vip_detail", tempPrice.getString("vipDetail")); //선점 상세정보
							updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
							
							break;
						}
					}//end for
				}//end if(tempPriceList)
				
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					Calendar calendar = Calendar.getInstance();
//					updateParamMap.setParameter("nowDt", DateFormatUtils.format(calendar, "yyyy-MM-dd hh:mm:ss")); //입력일자
					
					updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							if(testType.equals("R")){
								//BP_mybox_auto_hst
								analysisMngService.updateMyBoxVipReal(updateParamMap);
								
								//테스트 테이블 같이 등록함
								//TODO:관내 경쟁률대비 테스트 기간동안 관내건은 리얼값 저장안함.2018-2-9
								if(!localCheck.equals("LJ")){
									if("1".equals(tempComp.getString("serverSeq"))){
										//2018-4-30, 미래입찰 등록인 경우만 테스트값 같이 저장함.
										analysisMngService.updateMyBoxVip(updateParamMap);
									}
								}
								
							}else{
								if(testdual.equals("Y")){
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
								}else{
									analysisMngService.updateMyBoxVip(updateParamMap);
								}
							}
							
							resultCnt++;
						}else{
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
							}
							errorCnt++;
						}
					} catch (Exception e) {
						// TODO: 오류건 등록
						if(testType.equals("T")){
							analysisMngService.insertMyBoxVipErr(updateParamMap);
						}			
						errorCnt++;
					}
				}
				
			}//업체정보 for end
			
			resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
			resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
			resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
			resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
			resultMap.setParameter("compCnt",sortComList.size()); //업체수
			resultMap.setParameter("resultCnt",resultCnt); //성공건수
			resultMap.setParameter("errorCnt",errorCnt); //오류건수
			
			//등록결과
			if(debug.equals("")){
				if(testType.equals("T")){
					Calendar calendar = Calendar.getInstance();
//					resultMap.setParameter("nowDt", DateFormatUtils.format(calendar, "yyyy-MM-dd hh:mm:ss")); //입력일자
					
					resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						analysisMngService.insertMyBoxVipResult(resultMap); 
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			
			noticeSum += announcementList.size();
			compSum += sortComList.size();
			resultSum += resultCnt;
			errorSum += errorCnt;
		}
		
		logger.info("공고수 : "+noticeSum);
		logger.info("업체수 : "+compSum);
		logger.info("runPrice 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	/**
	 * 사정율 지정 테스트
	 * 2020-08-25
	 * @param paramMap
	 * @param testType
	 */
	public void runPriceTT(ParamMap paramMap, String testType){
		logger.info("runPrice 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=0;
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
		    inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			if(500000000<=basePrice){
				inputMap.setParameter("case_code","T1");
			}
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","T1");
			
			//업체정보 조회
			//TODO : Call >> 업체정보 조회
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//업체별로 자동금액 확인해서 중복안되도록 저장 처리
			int i = 0;
			for(ResultDataMap tempComp : sortComList){
				if(i==1){
					continue;
				}
				
				ParamMap updateParamMap = new ParamMap();
			
				String mbPercent = "99.9375";
				Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
				
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				updateParamMap.put("mbOrgPrice", String.valueOf(mbPrice)); //차감전 제시금액
				updateParamMap.put("mbPrice", String.valueOf(mbPrice));
				updateParamMap.put("confirmRate", mbPercent);
				updateParamMap.put("auto", "Y");
				updateParamMap.put("case_code", inputMap.getString("case_code"));
				updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
					
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					Calendar calendar = Calendar.getInstance();
					updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
					} catch (Exception e) {
						System.out.println(e.getMessage());
					}
				}
				
				i = 1;
			}//업체정보 for end
			
		}
		
		logger.info("runPrice 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	/**
	 * 분석관 선택 방법 적용
	 * 2019.1.2
	 * 2019.2.19 오후 4시30분 부터 사용함
	 * @param paramMap
	 * @param testType
	 */
	/*public void runPriceAll(ParamMap paramMap, String testType){
		logger.info("********************************************************************************");
		logger.info("runPriceAll 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		allNoticeSum =  announcementList.size();
		
		//알파원신규 > 낙찰사정율 count
		ParamMap allMap = new ParamMap();
		allPriceCaseList = announcementService.getAnalysisAdminResultAllA1(allMap);
		
		//알파원신규 추정금액 10억이상 낙찰사정율 count 
		allMap.setParameter("largeYn","Y");
		allPriceCaseList2 = announcementService.getAnalysisAdminResultAllA1(allMap);
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				String NoticeOrgan = tempNotice.getString("noticeOrgan");
				String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
				
				//7,11,12 발주처 실행안함
				if("7".equals(tempNotice.getString("noticeOrgan"))||"11".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
					System.out.println(tempNotice.getString("noticeOrgan"));
					continue;
				}
				
				//입력할 공고번호
				paramMap.put("searchNoticeNumber", tempNotice.getString("noticeNumber"));
				
				//리얼 검수있는 공고만 확인
				if(testType.equals("R")){
					if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
							continue;
					}
					
					if(autoCheckStr.length>0){
						String adminCheck = ""; //admin idx
						String runcaseCodeCheck = "";
						for(int i=0;i<autoCheckStr.length;i++){
							if(autoCheckStr[i].length()>0){
								adminCheck = autoCheckStr[i].split("\\^")[0];
								runcaseCodeCheck = autoCheckStr[i].split("\\^")[2];
								
								paramMap.put("searchAdminIdx", adminCheck);
								if(runcaseCodeCheck.equals("AO")){
									//알파원
									myBoxJobService.runPrePriceA2(paramMap,testType);
								}else{
									//알파비
									myBoxJobService.runPriceV2(paramMap,testType);
								}
								
							}
						}
					}
				}
				
			}catch (Exception e) {
				// TODO: handle exception
			}
		}
		
		logger.info("runPriceAll 종료 시간 : ("+testType+")"+ new Timestamp( System.currentTimeMillis() ));
		logger.info("********************************************************************************");
	}*/
	
	/**
	 * 제시가격 통합용
	 * 2018.5.21
	 * @param paramMap
	 * @param testType
	 * 
	 */
	/*public void runPriceV2(ParamMap paramMap, String testType){
		logger.info("runPriceV2 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,11,12 발주처 실행안함
			if("7".equals(tempNotice.getString("noticeOrgan"))||"11".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}
			
			//리얼 검수있는 공고만 확인
			if(testType.equals("R")){
				if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
						continue;
				}
			}
			
			//관리자 방법선택인 경우는 아래 조건 제외(2019-01-28)
			if(paramMap.getParameter("searchAdminIdx") == null){
				//추정가격 1억미만 공고만 사용(1억이상은 프로그램 중단),2018-12-14
				if((testType.equals("R") || testdual.equals("")) && 100000000<=tempNotice.getDouble("assumPrice")){
					continue;
				}
			}
			
			//한전단가는 처리 안함. 2018-10-05
			String noticeNameStr = tempNotice.getString("noticeName");
			noticeNameStr = noticeNameStr.replaceAll("\\s","");
			   
		   if("3".equals(tempNotice.getString("noticeOrgan")) && (noticeNameStr.indexOf("저압공사")>-1 || noticeNameStr.indexOf("저압A공사")>-1 || noticeNameStr.indexOf("저압B공사")>-1|| noticeNameStr.indexOf("저압C공사")>-1
				   || noticeNameStr.indexOf("고압공사")>-1|| noticeNameStr.indexOf("고압A공사")>-1|| noticeNameStr.indexOf("고압B공사")>-1|| noticeNameStr.indexOf("고압C공사")>-1
				   || noticeNameStr.indexOf("고압D공사")>-1 || noticeNameStr.indexOf("고압E공사")>-1 || noticeNameStr.indexOf("고압F공사")>-1
				   || noticeNameStr.indexOf("지중공사")>-1 || noticeNameStr.indexOf("지중A공사")>-1|| noticeNameStr.indexOf("지중B공사")>-1)){
			   System.out.println("한전단가");
			   continue;
		   }
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=2000; //2019-3-22 -2000차감으로 변경함
			
			if(tempNotice.getString("localName").trim().equals("경기")){
				minus=0;
			}
			
			//=================================================================================
			//전국,관내,도내 구분하기
			//전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
			//=================================================================================
			String[] nlocCode1 = null;
			if(tempNotice.getString("nlocCode1").length()>0){
				nlocCode1 = (tempNotice.getString("nlocCode1")).split("\\|"); //지역1 코드
			}
			String[] nlocCode2 = null;
			if(tempNotice.getString("nlocCode2").length()>0){
				nlocCode2 = (tempNotice.getString("nlocCode2")).split("\\|"); //지역2 코드
			}
			String localCheck = "";
			double dSpace = 0.00494;

			nlocCode1_loop:
			if(nlocCode1!=null && nlocCode1.length>0){
				for(int i=0;i<nlocCode1.length;i++){
					if(Integer.parseInt(nlocCode1[i])==0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LA"; //전국
						dSpace = 0.03;
//						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode2[i])>0){
						localCheck = "LJ"; //관내
						inputMap.setParameter("base2",102); //2018.2.13
						dSpace = 0.2;
//						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LP"; //도내
						dSpace = 0.03;
//						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}
				}
			}
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
		    inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			// *** 1,2주 낙찰사정율~ 10억이상사정율로 자동등록 ***
			//추정가격 확인(10억이상인지)->3억이상으로 변경->10억이상변경(2017.11.14)
			inputMap.setParameter("largeYn","N");
			inputMap.setParameter("case_code","A");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//=================================================================================
			//업체정보 조회
			//TODO : Call >> 업체정보 조회
			//=================================================================================
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","AB");
			String licenseCodes = tempNotice.getString("licenseCode");
			
			//2019.1.21 분석관별 방법 선택된 경우는 admin 체크 하도록함.
			inputMap.setParameter("searchAdminIdx",paramMap.getParameter("searchAdminIdx"));
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//=================================================================================
			//공고 사정율 검색조건으로 전달
			//=================================================================================
			if(localCheck.equals("LJ")){
				//관내공고는 상한율 제한 없도록 함.2017-12-05
				//2019-03-26 이사님 요청[97-98 사이값은 모두 98.8로 변경]
				if(tempNotice.getDouble("perLowLimit") == 97.5 || tempNotice.getDouble("perLowLimit") == 97.0){
					inputMap.setParameter("base1",98.8);
				}else if(tempNotice.getDouble("perLowLimit") == 98.0){
					inputMap.setParameter("base1",98.8);	
				}else{
					inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
				}
				
				String licenseCode = (tempNotice.getString("licenseCode")).replaceAll("\\|", ",");
				inputMap.setParameter("licenseCode",licenseCode);
				inputMap.setParameter("nlocCode1",(tempNotice.getString("nlocCode1")).replaceAll("\\|", ","));
				inputMap.setParameter("nlocCode2",(tempNotice.getString("nlocCode2")).replaceAll("\\|", ","));
				inputMap.setParameter("noticeOrgan",NoticeOrgan);
			}else{
				if(tempNotice.getDouble("perLowLimit") == 97.5){
					inputMap.setParameter("base1",98.8);
				}else{
					inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
				}
				
				if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
					inputMap.setParameter("base1",98.8);
					inputMap.setParameter("base2",101.5);
				}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
					inputMap.setParameter("base1",98.8);
					inputMap.setParameter("base2",101.2);
				}else{
					inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
				}
				
				inputMap.setParameter("NoticeOrgan",NoticeOrgan);
				inputMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
				inputMap.setParameter("localName",tempNotice.getString("localName")); //지역
			}
			
			ResultDataList tempPriceList = new ResultDataList();
			ResultDataList tempVipList = new ResultDataList();
			
			ResultDataList priceBPList = new ResultDataList(); //관내BP
			ResultDataList priceL2List = new ResultDataList(); //관내L2
			//=================================================================================
			//제시가격 방법 분기
			//=================================================================================
			if(localCheck.equals("LJ")){
				//관내:웹관리자에서 설정된 값에 따라 관내방법 선택 
				//case_code:BP(기본)
				
				//가격 편차 설정
//				minus = minusPrice("LJ",(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
				
				//제시금액
				ArrayList<Float> tempBpList = new ArrayList<Float>();
				
				//2018-6-8 다수업체(6개) 간격 조정
				if(sortComList.size()>6){
					priceBPList = runPriceV2Sub(inputMap,"BP",sortComList.size());
				}else{
					//2019-1-11 기존 관내방법 수정 (+- 교체 되도록 값 구해서 사용)
					tempBpList = boundListNew(inputMap);
					if(tempBpList!=null){
						for(Float tempPrice : tempBpList){
							ResultDataMap tempMap = new ResultDataMap();
							tempMap.addParameter("average2", tempPrice);
							priceBPList.add(tempMap);
						}
					}
				}
				
				//관내 경쟁률대비 방법 참가업체수 간격변경,2018-2-9
				//case_code:L2(신규-이차장)
				inputMap.setParameter("code","L2"); //관내
				inputMap.setParameter("case_code","L2");
				inputMap.setParameter("NoticeOrgan",NoticeOrgan);
				inputMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
				inputMap.setParameter("localName",tempNotice.getString("localName")); //지역
				
				//다수업체(6개이상)
				if(sortComList.size()>6){
					priceL2List = runPriceV2Sub(inputMap,"L2",sortComList.size());
				}else{
					priceL2List.addAll(analysisMngService.getAnalyzeLocal2(inputMap));
				}
				
			}else{
				//=================================================================================
				//한국전력공사 - 발주처별 통계 사용
				//=================================================================================
				if("3".equals(tempNotice.getString("noticeOrgan"))){
					inputMap.setParameter("code","O");
					inputMap.setParameter("case_code","O");
					
					//vip 사정율, 제시금액
					tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
				}
				
				//추정가격 10억이상 자동금액,2017-01-17
				if("Y".equals(inputMap.getParameter("largeYn"))){
					//10억이상 자동금액
					//2018-4-2 발주처,지역+발주처,지역 순으로 변경
					//2018-10-31 지역
					tempPriceList.addAll(analysisMngService.getAnalyzeLarge(inputMap));
					inputMap.setParameter("case_code","L");
					
					//2018-4-5 적용,전국 10억이상 -30만원 차감처리
					if(localCheck.equals("LA")){
						//minus = 300000; 
					}
				}else{
					//화요일 공고건은 10억이상 데이터로 먼저 입력하기(2017.09.05 현이사님 요청, 2017.09.08부터 실행시작.)
					String weekDay = tempNotice.getString("closeBidTime");
					Calendar calendar = Calendar.getInstance();
					calendar.set(Integer.parseInt(weekDay.split("-")[0]), Integer.parseInt(weekDay.split("-")[1]) - 1, Integer.parseInt(weekDay.split("-")[2]), Calendar.AM, 0, 0);
					
					//2017.12.26 (+,-) 신규데이터 사용
					
					  //전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
					  //프로시져 최종 결과 테이블에 등록 PRO_ANALYZE_LOCAL_LA,PRO_ANALYZE_LOCAL_LJ,PRO_ANALYZE_LOCAL_LP
					 
					if(testType.equals("T")){
						if(localCheck.equals("LA")){
							inputMap.setParameter("code","LA"); //전국
							inputMap.setParameter("case_code","LA");
//						}else if(localCheck.equals("LJ")){
//							inputMap.setParameter("code","LJ"); //관내
//							inputMap.setParameter("case_code","LJ");
						}else if(localCheck.equals("LP")){
							inputMap.setParameter("code","LP"); //도내
							inputMap.setParameter("case_code","LP");
						}
						
						if(!localCheck.equals("LJ")){
							tempPriceList.addAll(analysisMngService.getLocalCodeList(inputMap));
						}
					}
					
					//vip 사정율, 제시금액
					if(!"3".equals(tempNotice.getString("noticeOrgan"))){
						//다수업체(6개이상)
						if(sortComList.size()>6){
							tempPriceList.addAll(runPriceV2Sub(inputMap,"A",sortComList.size()));
						}else{
							tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
						}
					}
				}
			}
			
			//=================================================================================
			//업체별로 자동금액 확인해서 중복안되도록 저장 처리
			//=================================================================================
			for(ResultDataMap tempComp : sortComList){
				ParamMap updateParamMap = new ParamMap();
				String adminIdx = tempComp.getString("adminIdx"); //담당분석관
				String adminCheck = "";
				String caseCodeCheck = "";
				
				//분석관별 자동금액 검수완료한 공고만 등록함.2016-10-28 추가
				if(testType.equals("R")){
					//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
					if(autoCheckStr.length>0){
						boolean autoCheck = false;
						for(int i=0;i<autoCheckStr.length;i++){
							if(autoCheckStr[i].length()>0){
								adminCheck = autoCheckStr[i].split("\\^")[0];
								caseCodeCheck = autoCheckStr[i].split("\\^")[1];
								if(adminIdx.equals(adminCheck)){
									autoCheck = true;
									break;
								}
							}
						}
						
						if(autoCheck==false){
							continue;
						}
					}
				}
				
//				System.out.println(adminIdx);
//				System.out.println(caseCodeCheck);
				//관내방법 선택값 확인후 최종방법 결정.
				if(localCheck.equals("LJ")){
					if(caseCodeCheck.equals("L2")) {
						inputMap.setParameter("case_code","L2");
						tempPriceList.addAll(priceL2List);
					}else{
						inputMap.setParameter("case_code","BP");
						tempPriceList.addAll(priceBPList);
					}
				}
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
				ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
				
				//중복확인:공고기준 등록된 금액,사정율 조회하기
				if(testType.equals("R")){
					//분석담당자 지정해서 처리함
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
				}else{
					//다중 테스트 테이블로 변경,2018.12.07
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
				}
				
				//중복확인:회원사기준 등록된 금액,사정율 조회하기
				//회원사 금액 소숫점 2째 자리로 확인,2018-1-10
				ParamMap memberMap = new ParamMap();
				memberMap.setParameter("localCheck",localCheck);
				memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
				memberMap.put("selectDt", paramMap.getString("selectDt"));
				myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
				
				//제시금액 찾기
				if(tempPriceList!=null){
					for (int i = 0; i < tempPriceList.size(); i++) {
						ResultDataMap tempPrice = tempPriceList.get(i);
						String mbPercent = tempPrice.getString("average2");
						Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
						Long mbOrgPrice = mbPrice;
						String overlap="N";//중복확인(중복되면 Y 로 변경)
						
						//테스트,관내 경쟁률대비 방법 참가업체수 간격변경,2018-2-9
						if(localCheck.equals("LJ")&&"L2".equals(inputMap.getString("case_code"))){
							tempPrice.put("vipDetail", tempPrice.getString("vipDetail")+"_"+tempPrice.getString("groupJoiner"));
							if(tempPrice.getString("groupJoiner") != null){
								if("G3".equals(tempPrice.getString("groupJoiner"))){
									dSpace = 0.05;
								}else{
									dSpace = 0.1;
								}
							}
						}
						
						loop:
						if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
							//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
							//전국,도내,관내 별로 간격 조정,2018-1-9
							float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+dSpace);
							float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-dSpace);
							
							//공고기준 중복금액 확인
							if(myboxList!=null){
								for(ResultDataMap mybox : myboxList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
									    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
									
								}//end for
							}//end if
							
							//회원사기준 중복금액 확인
							if(myboxMemberList!=null){
								for(ResultDataMap mybox : myboxMemberList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
										if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
								}//end if
							}//end if
						}//end if : loop
						
						if(overlap.equals("N") && mbPrice > 0){
							//mbPrice = mbPrice-1100; //제시가격에서 -1100변경처리,2017-04-18
							//mbPrice = mbPrice-5000; //제시가격에서 -5000변경처리,2017-11-27
							
							//기초금액 3천만원 이상만 금액 조정,2018-1-8
							if(basePrice>30000000){
								Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
								
								//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함,2018-1-9
								if(inputMap.getDouble("base1")<=tempRate){
									mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
								}
							}
												
							//변경전 금액 절삭
							String tempOrgStr = String.valueOf(mbOrgPrice);
							
							if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
								if("1".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-1);
									tempOrgStr = tempOrgStr.concat("0");
								}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
									tempOrgStr = tempOrgStr.concat("00");
								}else if("4".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-3);
									tempOrgStr = tempOrgStr.concat("000");
								}
							}else{
								tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
								tempOrgStr = tempOrgStr.concat("00");
							}
							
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
							
							updateParamMap.put("mbOrgPrice", tempOrgStr); //차감전 제시금액
							updateParamMap.put("mbPrice", tempStr);
							updateParamMap.put("confirmRate", mbPercent);
							updateParamMap.put("step", tempPrice.getString("step"));
							updateParamMap.put("auto", "Y");
							updateParamMap.put("case_code", inputMap.getString("case_code"));
							updateParamMap.put("vip_idx", i);
							updateParamMap.put("step_idx", tempPrice.getInteger("rownum")); //step별 위치
							updateParamMap.put("vip_detail", tempPrice.getString("vipDetail")); //선점 상세정보
							updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
							
							System.out.println(inputMap.getString("case_code"));
							System.out.println(tempPrice.getString("vipDetail"));
							
							break;
						}
					}//end for
				}//end if(tempPriceList)
				
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					Calendar calendar = Calendar.getInstance();
//					updateParamMap.setParameter("nowDt", DateFormatUtils.format(calendar, "yyyy-MM-dd hh:mm:ss")); //입력일자
					
					updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							if(testType.equals("R")){
								//BP_mybox_auto_hst
								analysisMngService.updateMyBoxVipReal(updateParamMap);
								analysisMngService.updateMyBoxVip(updateParamMap);
								analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
								//미래업체 or 관내 = 리얼,테스트값 동일하게 등록
								//2018-10-31 테스트는 알파원으로 진행함
								if("1".equals(tempComp.getString("serverSeq")) || localCheck.equals("LJ")){
									analysisMngService.updateMyBoxVip(updateParamMap);
								}
							}else{ 
								if(testdual.equals("Y")){
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
								}else{
									analysisMngService.updateMyBoxVip(updateParamMap);
								}
							}
							
							resultCnt++;
						}else{
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
							}
							errorCnt++;
						}
					} catch (Exception e) {
						// TODO: 오류건 등록
						if(testType.equals("T")){
							analysisMngService.insertMyBoxVipErr(updateParamMap);
						}			
						errorCnt++;
					}
				}
				
			}//업체정보 for end
			
			resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
			resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
			resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
			resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
			resultMap.setParameter("compCnt",sortComList.size()); //업체수
			resultMap.setParameter("resultCnt",resultCnt); //성공건수
			resultMap.setParameter("errorCnt",errorCnt); //오류건수
			
			//등록결과
			if(debug.equals("")){
				if(testType.equals("T")){
					Calendar calendar = Calendar.getInstance();
					resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						analysisMngService.insertMyBoxVipResult(resultMap); 
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			
			noticeSum += announcementList.size();
			compSum += sortComList.size();
			resultSum += resultCnt;
			errorSum += errorCnt;
			} catch (Exception e) {
				// TODO: handle exception
			}
		}
		
		logger.info("처리대상 공고수 : "+allNoticeSum+" 공고수 : "+noticeSum+" 업체수 : "+compSum+" 성공건수 : "+resultSum+" 오류건수 : "+errorSum);
		logger.info("runPriceV2 종료 시간 : ("+testType+")"+ new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	
	}*/
	
	/**
	 * 다수업체(6개이상) 데이터 추출
	 * @param inputMap
	 * @param caseCode
	 * @param compSize
	 * @return
	 */
	public ResultDataList runPriceV2Sub(ParamMap inputMap, String caseCode, int compSize){
		int base1 = inputMap.getInteger("base1");
		int base2 = inputMap.getInteger("base2");
		double gap = ((double)(base2-base1)-1)/4;
		
		double changeBase11 = (base1+1);
		double changeBase12 = (changeBase11+gap)-0.0001;
		
		double changeBase31 = changeBase12+0.0001;
		double changeBase32 = (changeBase31+gap)-0.0001;
		
		double changeBase21 = changeBase32+0.0001;
		double changeBase22 = (changeBase21+gap)-0.0001;
		
		double changeBase41 = changeBase22+0.0001;
		double changeBase42 = (changeBase41+gap)-0.0001;
		
		double changeBase51 = inputMap.getDouble("base1");
		double changeBase52 = base1+0.9999;
		
		double changeBase61 = changeBase42+0.0001;
		double changeBase62 = inputMap.getDouble("base2");
		
		ResultDataList tempPriceList = new ResultDataList();
		
		ParamMap inputMap1 = new ParamMap();
		ParamMap inputMap2 = new ParamMap();
		ParamMap inputMap3 = new ParamMap();
		ParamMap inputMap4 = new ParamMap();
		ParamMap inputMap5 = new ParamMap();
		ParamMap inputMap6 = new ParamMap();
		
		inputMap1.putAll(inputMap);
		inputMap1.setParameter("base1",changeBase11);
		inputMap1.setParameter("base2",changeBase12);
		
		inputMap2.putAll(inputMap);
		inputMap2.setParameter("base1",changeBase21);
		inputMap2.setParameter("base2",changeBase22);
		
		inputMap3.putAll(inputMap);
		inputMap3.setParameter("base1",changeBase31);
		inputMap3.setParameter("base2",changeBase32);
		
		inputMap4.putAll(inputMap);
		inputMap4.setParameter("base1",changeBase41);
		inputMap4.setParameter("base2",changeBase42);
		
		inputMap5.putAll(inputMap);
		inputMap5.setParameter("base1",changeBase51);
		inputMap5.setParameter("base2",changeBase52);
		
		inputMap6.putAll(inputMap);
		inputMap6.setParameter("base1",changeBase61);
		inputMap6.setParameter("base2",changeBase62);
		
		int count=0,count1=0,count2=0,count3=0,count4=0,count5=0;
		if(caseCode.equals("BP")){
			//제시금액
			ArrayList<Float> tempBpList1 = new ArrayList<Float>();
			ArrayList<Float> tempBpList2 = new ArrayList<Float>();
			ArrayList<Float> tempBpList3 = new ArrayList<Float>();
			ArrayList<Float> tempBpList4 = new ArrayList<Float>();
			ArrayList<Float> tempBpList5 = new ArrayList<Float>();
			ArrayList<Float> tempBpList6 = new ArrayList<Float>();
			
			tempBpList1 = boundListNew(inputMap1);
			tempBpList2 = boundListNew(inputMap2);
			tempBpList3 = boundListNew(inputMap3);
			tempBpList4 = boundListNew(inputMap4);
			tempBpList5 = boundListNew(inputMap5);
			tempBpList6 = boundListNew(inputMap6);
			
			//다수업체(6개이상) 구간 조정,2018-6-11
			for(int i=0; i<compSize*6;i++){
				int GN = i%6;
				
				ResultDataMap tempMap = new ResultDataMap();
				if(GN==0&&tempBpList1.size()>count) {
					tempMap.addParameter("average2", tempBpList1.get(count));
					tempPriceList.add(tempMap);
					count++;
				}else if(GN==1&&tempBpList2.size()>count1){
					tempMap.addParameter("average2", tempBpList2.get(count1));
					tempPriceList.add(tempMap);
					count1++;
				}else if(GN==2&&tempBpList3.size()>count2){
					tempMap.addParameter("average2", tempBpList3.get(count2));
					tempPriceList.add(tempMap);
					count2++;
				}else if(GN==3&&tempBpList4.size()>count3){
					tempMap.addParameter("average2", tempBpList4.get(count3));
					tempPriceList.add(tempMap);
					count3++;
				}else if(GN==4&&tempBpList5.size()>count4){
					tempMap.addParameter("average2", tempBpList5.get(count4));
					tempPriceList.add(tempMap);
					count4++;
				}else if(GN==5&&tempBpList6.size()>count5){
					tempMap.addParameter("average2", tempBpList6.get(count5));
					tempPriceList.add(tempMap);
					count5++;
				}
			}
			
		}else if(caseCode.equals("L2")){
			ResultDataList tempL2List1 = new ResultDataList(); 
			ResultDataList tempL2List2 = new ResultDataList();
			ResultDataList tempL2List3 = new ResultDataList();
			ResultDataList tempL2List4 = new ResultDataList();
			ResultDataList tempL2List5 = new ResultDataList();
			ResultDataList tempL2List6 = new ResultDataList();
			
			tempL2List1 = analysisMngService.getAnalyzeLocal2(inputMap1);
			tempL2List2 = analysisMngService.getAnalyzeLocal2(inputMap2);
			tempL2List3 = analysisMngService.getAnalyzeLocal2(inputMap3);
			tempL2List4 = analysisMngService.getAnalyzeLocal2(inputMap4);
			tempL2List5 = analysisMngService.getAnalyzeLocal2(inputMap5);
			tempL2List6 = analysisMngService.getAnalyzeLocal2(inputMap6);
			
			for(int i=0; i<compSize*6;i++){
				int GN = i%6;
				
				if(GN==0&&tempL2List1.size()>count) {
					tempPriceList.add(tempL2List1.get(count));
					count++;
				}else if(GN==1&&tempL2List2.size()>count1){
					tempPriceList.add(tempL2List2.get(count1));
					count1++;
				}else if(GN==2&&tempL2List3.size()>count2){
					tempPriceList.add(tempL2List3.get(count2));
					count2++;
				}else if(GN==3&&tempL2List4.size()>count3){
					tempPriceList.add(tempL2List4.get(count3));
					count3++;
				}else if(GN==4&&tempL2List5.size()>count4){
					tempPriceList.add(tempL2List5.get(count4));
					count4++;
				}else if(GN==5&&tempL2List6.size()>count5){
					tempPriceList.add(tempL2List6.get(count5));
					count5++;
				}
			}
			
		}else if(caseCode.equals("A")){
			ResultDataList tempAList1 = new ResultDataList(); 
			ResultDataList tempAList2 = new ResultDataList();
			ResultDataList tempAList3 = new ResultDataList();
			ResultDataList tempAList4 = new ResultDataList();
			ResultDataList tempAList5 = new ResultDataList();
			ResultDataList tempAList6 = new ResultDataList();
			
			tempAList1 = analysisMngService.getTempVipList(inputMap1);
			tempAList2 = analysisMngService.getTempVipList(inputMap2);
			tempAList3 = analysisMngService.getTempVipList(inputMap3);
			tempAList4 = analysisMngService.getTempVipList(inputMap4);
			tempAList5 = analysisMngService.getTempVipList(inputMap5);
			tempAList6 = analysisMngService.getTempVipList(inputMap6);
			
			for(int i=0; i<compSize*6;i++){
				int GN = i%6;
				
				if(GN==0&&tempAList1.size()>count) {
					tempPriceList.add(tempAList1.get(count));
					count++;
				}else if(GN==1&&tempAList2.size()>count1){
					tempPriceList.add(tempAList2.get(count1));
					count1++;
				}else if(GN==2&&tempAList3.size()>count2){
					tempPriceList.add(tempAList3.get(count2));
					count2++;
				}else if(GN==3&&tempAList4.size()>count3){
					tempPriceList.add(tempAList4.get(count3));
					count3++;
				}else if(GN==4&&tempAList5.size()>count4){
					tempPriceList.add(tempAList5.get(count4));
					count4++;
				}else if(GN==5&&tempAList6.size()>count5){
					tempPriceList.add(tempAList6.get(count5));
					count5++;
				}
			}
		}
	
		return tempPriceList;
	}
	
	/**
	 * 제시가격 등록(예가통계사용)
	 * @param paramMap
	 * @param testType
	 */
	public void runPrePrice(ParamMap paramMap, String testType){
		logger.info("runPrePrice 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
			try {
				
			
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//2개 발주처만 처리함-기타 발주처는 실행안함
			if(!("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan")))){
				continue;
			}
			
			//리얼 검수있는 공고만 확인
			if(testType.equals("R")){
				if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
						continue;
				}
			}
			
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
			
			//공고 사정율 검색조건으로 전달,2018-04-17 
			//2018-4-26 상하한선 조정 안됨:복수예가 결정이 되있어서...수동으로 변경하면 번호 조합 못함
			//2019-03-26 이사님 요청으로 다시 추가함
			if(tempNotice.getDouble("perLowLimit") == 97.5){
				paramMap.setParameter("userLowLimit",98.8);
			}else{
				paramMap.setParameter("userLowLimit",tempNotice.getDouble("perLowLimit"));
			}
			
			if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
				paramMap.setParameter("userLowLimit",98.8);
				paramMap.setParameter("userHighLimit",101.5);
			}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
				paramMap.setParameter("userLowLimit",98.8);
				paramMap.setParameter("userHighLimit",101.2);
			}else{
				paramMap.setParameter("userHighLimit",tempNotice.getDouble("perHighLimit"));
			}
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			
			paramMap.setParameter("basePrice",basePrice);
			paramMap.setParameter("noticeLowLimit",noticeLowLimit);
			ResultDataMap calDataMap = announcementService.getCalculateResult(paramMap);
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0;
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			// *** 1,2주 낙찰사정율~ 10억이상사정율로 자동등록 ***
			//추정가격 확인(10억이상인지)
			inputMap.setParameter("largeYn","N");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//공고 사정율 검색조건으로 전달
			inputMap.setParameter("base1",paramMap.getDouble("userLowLimit"));
			inputMap.setParameter("base2",paramMap.getDouble("userHighLimit"));
			inputMap.setParameter("case_code","PP");
			
			//3) 업체정보 조회
			//TODO : Call >> 업체정보 조회
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","PP");
			
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//4) vip 사정율, 제시금액
			ResultDataList tempPriceList = analysisMngService.getTempVipCaseList(inputMap);
			
			//5) 업체별로 자동금액 확인해서 중복안되도록 저장 처리
			for(ResultDataMap tempComp : sortComList){
				ParamMap updateParamMap = new ParamMap();
				
				String adminIdx = tempComp.getString("adminIdx"); //담당분석관
				String adminCheck = "";
				String caseCodeCheck = "";
				
				//분석관별 자동금액 검수완료한 공고만 등록함.2016-10-28 추가
				if(testType.equals("R")){
					//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
					if(autoCheckStr.length>0){
						boolean autoCheck = false;
						for(int i=0;i<autoCheckStr.length;i++){
							if(autoCheckStr[i].length()>0){
								adminCheck = autoCheckStr[i].split("\\^")[0];
								caseCodeCheck = autoCheckStr[i].split("\\^")[1];
								if(adminIdx.equals(adminCheck)){
									autoCheck = true;
									break;
								}
							}
						}
						
						if(autoCheck==false){
							continue;
						}
					}
				}
				
				//(리얼)공고기관 3,4 이면 등록안함(분석담당자:테스트는 제외)
				/*if(testType.equals("R")&&(("3".equals(NoticeOrgan)||"4".equals(NoticeOrgan)))&&(!adminIdx.equals("223"))){
//					System.out.println(adminIdx);
//					System.out.println("국방부3, 한전4 처리 안함......"+tempNotice.getString("noticeOrgan"));
					continue;
				}*/
				
				//(리얼)기타발주처이면 등록안함(분석담당자:테스트는 제외) 
				if(testType.equals("R")&&("1".equals(paramMap.getString("InputType")))&&(!adminIdx.equals("223"))){
//					System.out.println("기타발주처 처리 안함......"+tempNotice.getString("noticeOrgan"));
					continue;
				}
				
				//(리얼)추정가격 10억이상은 등록안함(분석담당자:테스트는 제외). 2016-10-18 -> 2016.10.28 조건 삭제요청
//				if(testType.equals("R")&&(1000000000<=tempNotice.getDouble("assumPrice"))&&(!adminIdx.equals("223"))){
//					continue;
//				}
				
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
				ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
				
				//6) 중복확인:공고기준 등록된 금액,사정율 조회하기
				if(testType.equals("R")){
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
				}else{
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
				}
				
				//중복확인:회원사기준 등록된 금액,사정율 조회하기
				ParamMap memberMap = new ParamMap();
				memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
				memberMap.put("selectDt", paramMap.getString("selectDt"));
				myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
				
				//7) Vip 결과 4개선택값으로 재정렬
				ResultDataList totalResultList = new ResultDataList(); //4개씩 재정렬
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
				
				//8) 선택값 확인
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
							//2019-3-26 하한율 변경으로 해당되는 값만 사용하도록 수정
							if(compareYn.equals("YYYY") && (paramMap.getDouble("userLowLimit")<=preivewResult.getDouble("previewRate") && paramMap.getDouble("userHighLimit")>=preivewResult.getDouble("previewRate"))){
								/*System.out.println(preivewResult.get("previewRate"));
								System.out.println(preivewResult.get("previewPrice"));
								System.out.println((number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));*/
								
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
											if(testType.equals("R")){
												confirmRate = mybox.getString("confirmRate");
											}else{
												confirmRate = mybox.getString("mbvConfirmRate");
											}
											
											if(StringUtils.isNotBlank(confirmRate)){
											    float tempPercent = Float.parseFloat(confirmRate);
											    //float checkPercent = Float.parseFloat((String.format("%.2f", tempPercent)));
											    double checkPercent = (int)(tempPercent*100)/100.0;
											    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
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
											if(testType.equals("R")){
												confirmRate = mybox.getString("confirmRate");
											}else{
												confirmRate = mybox.getString("mbvConfirmRate");
											}
											
											if(StringUtils.isNotBlank(confirmRate)){
											    float tempPercent = Float.parseFloat(confirmRate);
											    double checkPercent = (int)(tempPercent*100)/100.0;
											    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
													    overlap="Y";
														break loopif;
												}//end if
											}//end if
										}//end if
									}//end if
								}//end if : loopif
								
								if(overlap.equals("N")){
									//100원 절삭
									String tempStr = String.valueOf(mbPrice);
									updateParamMap.put("mbPrice", tempStr);
									updateParamMap.put("confirmRate", mbPercent);
									updateParamMap.put("auto", "Y");
									updateParamMap.put("case_code", inputMap.getString("case_code"));
									updateParamMap.put("step", "1");
									updateParamMap.put("vip_idx", i);
									
									//선택 상세정보 저장 필요함
									updateParamMap.put("vip_detail", vip_detail); //vip 선택 정보 문자열
									updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
									
									break loops;
								}
							}
						}
					}//end for(totalResultList)
				}//end if(totalResultList)
				
				//9) 업체 제시가 등록처리
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					Calendar calendar = Calendar.getInstance();
					
					updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							if(testType.equals("R")){
								//BP_mybox_auto_hst
								analysisMngService.updateMyBoxVipReal(updateParamMap);
								analysisMngService.updateMyBoxVip(updateParamMap);
								analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
							}else{
								if(testdual.equals("Y")){
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
								}else{
									analysisMngService.updateMyBoxVip(updateParamMap);
								}
							}
							
							resultCnt++;
						}else{
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
							}
							errorCnt++;
						}
					} catch (Exception e) {
						// TODO: 오류건 등록
						if(testType.equals("T")){
							analysisMngService.insertMyBoxVipErr(updateParamMap);
						}
						errorCnt++;
					}
				}
			}//end for 업체정보
			
			resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
			resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
			resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
			resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
			resultMap.setParameter("compCnt",sortComList.size()); //업체수
			resultMap.setParameter("resultCnt",resultCnt); //성공건수
			resultMap.setParameter("errorCnt",errorCnt); //오류건수
			
			if(debug.equals("")){
				if(testType.equals("T")){
					Calendar calendar = Calendar.getInstance();
//					resultMap.setParameter("nowDt", DateFormatUtils.format(calendar, "yyyy-MM-dd hh:mm:ss")); //입력일자
					
					resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					// TODO : 등록결과
					try {
						analysisMngService.insertMyBoxVipResult(resultMap); 
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			
			noticeSum += announcementList.size();
			compSum += sortComList.size();
			resultSum += resultCnt;
			errorSum += errorCnt;
			
			} catch (Exception e) {
				// TODO: handle exception
			}
		}//공고조회 for end
		
		logger.info("공고수 : "+noticeSum+" 업체수 : "+compSum);
		logger.info("runPrePrice 종료 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	/**
	 * 관내공고 자동금액
	 * 2016.12.01
	 * @param paramMap
	 * @param testType
	 */
	public void runBoundPrice(ParamMap paramMap, String testType){
		logger.info("runBoundPrice 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		ResultDataList announcementList = analysisMngService.getNoticeInfoBoundList(paramMap);
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				
			
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
				
			//3(한국전력공사),7,12 발주처 실행안함
			if("3".equals(tempNotice.getString("noticeOrgan"))||"7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=10000;
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime"));
			
			String licenseCode = (tempNotice.getString("licenseCode")).replaceAll("\\|", ",");
			String nlocCode1 = (tempNotice.getString("nlocCode1")).replaceAll("\\|", ","); //지역1 코드
			String nlocCode2 = (tempNotice.getString("nlocCode2")).replaceAll("\\|", ","); //지역2 코드
			
			//추정가격 확인(10억이상인지)
			inputMap.setParameter("largeYn","N");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//공고 사정율 검색조건으로 전달
			//관내공고는 상한율 제한 없도록 함.2017-12-05
			if(tempNotice.getDouble("perLowLimit") == 97.5 || tempNotice.getDouble("perLowLimit") == 97.0){
				inputMap.setParameter("base1",98.5);
			}else if(tempNotice.getDouble("perLowLimit") == 98.0){
				inputMap.setParameter("base1",98.7);	
			}else{
				inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
			}
			
			inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
			//inputMap.setParameter("base2",102);
			inputMap.setParameter("licenseCode",licenseCode);
			inputMap.setParameter("nlocCode1",nlocCode1);
			inputMap.setParameter("nlocCode2",nlocCode2);
			inputMap.setParameter("noticeOrgan",NoticeOrgan);
			
			//업체정보 조회
			//TODO : Call >> 업체정보 조회
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(debug.equals("")){
				if(sortComList.size()==0){
					continue;
				}
			}
			
			//가격 편차 설정
			minus = minusPrice("LJ",(tempNotice.getString("licenseName")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
			
			//제시금액
			ArrayList<Float> tempPriceList = new ArrayList<Float>();
			
//			tempPriceList = boundList(inputMap);
			//2019-1-11 기존 관내방법 수정 (+- 교체 되도록 값 구해서 사용)
			tempPriceList = boundListNew(inputMap);
			
			//업체별로 자동금액 확인해서 중복안되도록 저장 처리
			for(ResultDataMap tempComp : sortComList){
				ParamMap updateParamMap = new ParamMap();
				String adminIdx = tempComp.getString("adminIdx"); //담당분석관
				String adminCheck = "";
				String caseCodeCheck = "";
				
				//분석관별 자동금액 검수완료한 공고만 등록함.2016-10-28 추가
				if(testType.equals("R")){
					/*if(!((adminIdx.equals("32")&&autoCheckYn2.equals("Y")) || (adminIdx.equals("246")&&autoCheckYn246.equals("Y")) || (adminIdx.equals("4")&&autoCheckYn5.equals("Y")) 
							|| (adminIdx.equals("3")&&autoCheckYn6.equals("Y")) || (adminIdx.equals("253")&&autoCheckYn219.equals("Y")) || (adminIdx.equals("227")&&autoCheckYn227.equals("Y"))
							|| (adminIdx.equals("239")&&autoCheckYn239.equals("Y"))
							|| (adminIdx.equals("242")&&autoCheckYn242.equals("Y"))|| (adminIdx.equals("243")&&autoCheckYn243.equals("Y"))
							|| (adminIdx.equals("250")&&autoCheckYn244.equals("Y")))){
//						System.out.println("처리안함");
						continue;
					}*/
					//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
					if(autoCheckStr.length>0){
						boolean autoCheck = false;
						for(int i=0;i<autoCheckStr.length;i++){
							if(autoCheckStr[i].length()>0){
								adminCheck = autoCheckStr[i].split("\\^")[0];
								caseCodeCheck = autoCheckStr[i].split("\\^")[1];
								if(adminIdx.equals(adminCheck)){
									autoCheck = true;
									break;
								}
							}
						}
						
						if(autoCheck==false){
							continue;
						}
					}
				}
				
				//(리얼)기타발주처이면 등록안함(분석담당자:테스트는 제외) 
				if(testType.equals("R")&&("1".equals(paramMap.getString("InputType")))&&(!adminIdx.equals("223"))){
					continue;
				}
				
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				//중복확인:공고기준 등록된 금액,사정율 조회하기
				ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
				ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
				if(testType.equals("R")){
					//분석담당자 지정해서 처리함
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
				}else{
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
				}
				
				//중복확인:회원사기준 등록된 금액,사정율 조회하기
				ParamMap memberMap = new ParamMap();
				memberMap.setParameter("localCheck","LJ");
				memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
				memberMap.put("selectDt", paramMap.getString("selectDt"));
				myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
				
				//제시금액 찾기
				if(tempPriceList!=null){
					for(Float tempPrice : tempPriceList){
						String mbPercent = String.valueOf(tempPrice);
						Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
						Long mbOrgPrice = mbPrice; 
						String overlap="N";//중복확인(중복되면 Y 로 변경)
						
						loop:
						if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
							//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
							//+- 0.2 사이에 있는경우, 동일한 사정률이있는지 체크,2018-1-9
							float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.2);
							float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.2);
							
							//공고기준 중복금액 확인
							if(myboxList!=null){
								for(ResultDataMap mybox : myboxList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
									    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
								}//end if
							}//end if
							
							//회원사기준 중복금액 확인
							if(myboxMemberList!=null){
								for(ResultDataMap mybox : myboxMemberList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
									    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
											    break loop;
										}//end if
									}//end if
								}//end if
							}//end if
							
						}//end if:loop
						
						if(overlap.equals("N") && mbPrice > 0){
							//mbPrice = mbPrice-1100; //제시가격에서 -1100변경처리,2017-04-18
							
							//기초금액 3천만원 이상만 금액 조정,2018-1-8
							if(basePrice>30000000){
								//mbPrice = mbPrice-10000; //제시가격에서 -10000변경처리,2017-11-27
								
								Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
								
								//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함,2018-1-9
								if(inputMap.getDouble("base1")<=tempRate){
									mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
								}
							}
							
							//변경전 금액 절삭
							String tempOrgStr = String.valueOf(mbOrgPrice);
							
							if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
								if("1".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-1);
									tempOrgStr = tempOrgStr.concat("0");
								}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
									tempOrgStr = tempOrgStr.concat("00");
								}else if("4".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-3);
									tempOrgStr = tempOrgStr.concat("000");
								}
							}else{
								tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
								tempOrgStr = tempOrgStr.concat("00");
							}
							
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
							
							updateParamMap.put("mbOrgPrice", tempOrgStr); //차감전 제시금액
							updateParamMap.put("mbPrice", tempStr);
							updateParamMap.put("confirmRate", mbPercent);
							updateParamMap.put("auto", "Y");
							updateParamMap.put("step", "1");
							updateParamMap.put("case_code", "BP"); //관내공고
							
							break;
						}
					}//end for
				}//end if(tempPriceList)
				
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							if(testType.equals("R")){
								//BP_mybox_auto_hst
								analysisMngService.updateMyBoxVipReal(updateParamMap);
								
								//테스트 등록함
								//TODO:관내 경쟁률대비 테스트 기간동안 관내건은 리얼값 저장안함.2018-2-23
								//analysisMngService.updateMyBoxVip(updateParamMap);
							}else{
								analysisMngService.updateMyBoxVip(updateParamMap);
							}
							
							resultCnt++;
						}else{
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
							}
							errorCnt++;
						}
					} catch (Exception e) {
						// TODO: 오류건 등록
						if(testType.equals("T")){
							analysisMngService.insertMyBoxVipErr(updateParamMap);
						}			
						errorCnt++;
					}
				}
			}//업체정보 for end
			
			resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
			resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
			resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
			resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
			resultMap.setParameter("compCnt",sortComList.size()); //업체수
			resultMap.setParameter("resultCnt",resultCnt); //성공건수
			resultMap.setParameter("errorCnt",errorCnt); //오류건수
			
			//등록결과
			if(debug.equals("")){
				if(testType.equals("T")){
					Calendar calendar = Calendar.getInstance();
//					resultMap.setParameter("nowDt", DateFormatUtils.format(calendar, "yyyy-MM-dd hh:mm:ss")); //입력일자
					
					resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						analysisMngService.insertMyBoxVipResult(resultMap); 
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			
			noticeSum += announcementList.size();
			compSum += sortComList.size();
			resultSum += resultCnt;
			errorSum += errorCnt;
			} catch (Exception e) {
				// TODO: handle exception
			}
		}
		
		logger.info("공고수 : "+noticeSum);
		logger.info("업체수 : "+compSum);
		logger.info("runBoundPrice 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	/**
	 * 선택공고 예가 생성
	 * @param paramMap
	 */
	public void runPrePriceA1Check(ParamMap paramMap){
		//ResultDataList announcementList = analysisMngService.getAutoPriceNumber(paramMap);
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
			try {
				//10억이상 공고는 사용안함
				if(1000000000<=tempNotice.getDouble("assumPrice")){
					continue;
				}
				
				//=================================================================================
				//전국,관내,도내 구분하기
				//전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
				//=================================================================================
				String[] nlocCode1 = null;
				if(tempNotice.getString("nlocCode1").length()>0){
					nlocCode1 = (tempNotice.getString("nlocCode1")).split("\\|"); //지역1 코드
				}
				String[] nlocCode2 = null;
				if(tempNotice.getString("nlocCode2").length()>0){
					nlocCode2 = (tempNotice.getString("nlocCode2")).split("\\|"); //지역2 코드
				}
				String localCheck="";
				nlocCode1_loop:
				if(nlocCode1!=null && nlocCode1.length>0){
					for(int i=0;i<nlocCode1.length;i++){
						if(Integer.parseInt(nlocCode1[i])==0 && Integer.parseInt(nlocCode2[i])==0){
							localCheck = "LA"; //전국
							break nlocCode1_loop;
						}else if(Integer.parseInt(nlocCode2[i])>0){
							localCheck = "LJ"; //관내
							break nlocCode1_loop;
						}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
							localCheck = "LP"; //도내
							break nlocCode1_loop;
						}
					}
				}
				
				//관내는 사용안함,2018-7-12			
				if(localCheck.equals("LJ")){
					continue;
				}
				
				List<Double> previewPrice = new ArrayList<Double>();
				List<Double> previewRateList = new ArrayList<Double>();
				
				paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
				paramMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
				paramMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
				paramMap.setParameter("localName",tempNotice.getString("localName")); //지역
				paramMap.setParameter("NoticeOrgan",tempNotice.getString("noticeOrgan")); //공고기관
				
				Double basePrice = tempNotice.getDouble("basePrice");
				Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
				
				paramMap.setParameter("basePrice",basePrice);
				paramMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				//공고 사정율 검색조건으로 전달,2018-04-17
				if(tempNotice.getDouble("perLowLimit") == 97.5){
					paramMap.setParameter("userLowLimit",98.5);
				}else{
					paramMap.setParameter("userLowLimit",tempNotice.getDouble("perLowLimit"));
				}
				
				if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
					paramMap.setParameter("userLowLimit",98.7);
					paramMap.setParameter("userHighLimit",101.5);
				}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
					paramMap.setParameter("userLowLimit",98.8);
					paramMap.setParameter("userHighLimit",101.2);
				}else{
					paramMap.setParameter("userHighLimit",tempNotice.getDouble("perHighLimit"));
				}
				
				//2)예가 15개 공고번호 기준으로 이력 확인
				Boolean isDuplication = analysisMngService.isDuplicationNoticePriceV2(paramMap);
				if(!isDuplication){
					//새로운 복수예가 정보 조회(15개 사용)
					ParamMap subParamMap = runPrePriceA1SubV2(paramMap); 
					previewRateList = subParamMap.getDoubleList("previewRateList");
					previewPrice = subParamMap.getDoubleList("previewPrice");
					
					//사용하는 예가 이력 등록하기
					if(previewRateList.size()==15){
						ParamMap preview = new ParamMap();
						for (int i = 0; i < previewPrice.size() && i < 15; i++) {
							Double prePrice = previewPrice.get(i);
							Double preRate = previewRateList.get(i);
							
							preview.put("Notice_Number",tempNotice.getString("noticeNumber"));
							preview.put("Price"+(i+1), prePrice);
							preview.put("Percentage"+(i+1), preRate);
							preview.put("PrePrice",tempNotice.getDouble("prePrice"));
							preview.put("BasePrice",basePrice);
						}
						
						//System.out.println(preview.get("preRate"));
						analysisMngService.insertPriceA1V2(preview);
					}
				}
				
			} catch (Exception e) {
				// TODO: handle exception
			}
		}//end for(공고조회)
	}
	
	/**
	 * 알파원 - 비드컨트롤 전용
	 * 모든 발주처 예가 통계 사용
	 * TPrePrice_alpha1 : 기본 통계 데이터 (S1-발주처,지역,면허/S2-발주처,지역/S3-발주처,면허/S4-발주처)
	 * 예외처리 사정율 적용함
	 * 금액 차감은 안함(2018-05-03,사장님)
	 * @param paramMap
	 * @param testType
	 */
	public void runPrePriceA1(ParamMap paramMap, String testType){
		logger.info("runPrePriceA1 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		//paramMap.setParameter("serverSeq","4");
		//paramMap.setParameter("debug","Y"); //전체테스트용으로 사용할때 개찰완료 확인 안하도록함
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
			try {
				
			
			//10억이상 공고는 사용안함
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				continue;
			}
			
			//=================================================================================
			//전국,관내,도내 구분하기
			//전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
			//=================================================================================
			String[] nlocCode1 = null;
			if(tempNotice.getString("nlocCode1").length()>0){
				nlocCode1 = (tempNotice.getString("nlocCode1")).split("\\|"); //지역1 코드
			}
			String[] nlocCode2 = null;
			if(tempNotice.getString("nlocCode2").length()>0){
				nlocCode2 = (tempNotice.getString("nlocCode2")).split("\\|"); //지역2 코드
			}
			String localCheck="";
			nlocCode1_loop:
			if(nlocCode1!=null && nlocCode1.length>0){
				for(int i=0;i<nlocCode1.length;i++){
					if(Integer.parseInt(nlocCode1[i])==0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LA"; //전국
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode2[i])>0){
						localCheck = "LJ"; //관내
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LP"; //도내
						break nlocCode1_loop;
					}
				}
			}
			
			//관내는 사용안함,2018-7-12			
			if(localCheck.equals("LJ")){
				continue;
			}
			
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			List<Double> previewPrice = new ArrayList<Double>();
			List<Double> previewRateList = new ArrayList<Double>();
			
			paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			paramMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			paramMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
			paramMap.setParameter("localName",tempNotice.getString("localName")); //지역
			paramMap.setParameter("NoticeOrgan",tempNotice.getString("noticeOrgan")); //공고기관
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			
			paramMap.setParameter("basePrice",basePrice);
			paramMap.setParameter("noticeLowLimit",noticeLowLimit);
			
			//공고 사정율 검색조건으로 전달,2018-04-17
			if(tempNotice.getDouble("perLowLimit") == 97.5){
				paramMap.setParameter("userLowLimit",98.5);
			}else{
				paramMap.setParameter("userLowLimit",tempNotice.getDouble("perLowLimit"));
			}
			
			if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
				paramMap.setParameter("userLowLimit",98.7);
				paramMap.setParameter("userHighLimit",101.5);
			}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
				paramMap.setParameter("userLowLimit",98.8);
				paramMap.setParameter("userHighLimit",101.2);
			}else{
				paramMap.setParameter("userHighLimit",tempNotice.getDouble("perHighLimit"));
			}
			
			ParamMap inputMap = new ParamMap();
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("serverSeq",paramMap.getString("serverSeq"));
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//알파원은 1번만 사용..
			Integer A1Cnt = analysisMngService.isDuplicationA1(inputMap);
		    /*if(A1Cnt != null && A1Cnt > 0){
		    	continue;
		    }*/
			
			//가격조정 확인
			int minus=0,plus=0;
			HashMap<String,Integer> has = minusPriceA1((tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
			Set<String> set = has.keySet();
			Iterator<String> it = set.iterator();
			while(it.hasNext()){
				String key = it.next();
				if(key.equals("P")) plus = has.get(key);
				else minus = has.get(key);
			}
			
			//2)예가 15개 공고번호 기준으로 이력 확인
			Boolean isDuplication = analysisMngService.isDuplicationNoticePrice(paramMap);
			
			//2-1)등록된 예가 15개 있으면...재사용
			if(isDuplication){
				//공고번호로 예가 15개 입력 완료된 경우, 조회값으로 예가 재사용
				ResultDataMap tempPrePrice = announcementService.getPrePriceA1(paramMap);
		        for (int i = 1; i <= 15; i++) {
					if (tempPrePrice != null && (tempPrePrice.get("price" + i) != null)) {
						previewPrice.add(tempPrePrice.getDouble("price" + i));
						previewRateList.add(tempPrePrice.getDouble("percentage" + i));
					}
		        }
			}else{
				//새로운 복수예가 정보 조회(15개 사용)
				ParamMap subParamMap = runPrePriceA1SubV2(paramMap); 
				previewRateList = subParamMap.getDoubleList("previewRateList");
				previewPrice = subParamMap.getDoubleList("previewPrice");
				
				//사용하는 예가 이력 등록하기
				if(previewRateList.size()==15){
					ParamMap preview = new ParamMap();
					for (int i = 0; i < previewPrice.size() && i < 15; i++) {
						Double prePrice = previewPrice.get(i);
						Double preRate = previewRateList.get(i);
						
						preview.put("Notice_Number",tempNotice.getString("noticeNumber"));
						preview.put("Price"+(i+1), prePrice);
						preview.put("Percentage"+(i+1), preRate);
						preview.put("PrePrice",tempNotice.getDouble("prePrice"));
						preview.put("BasePrice",basePrice);
					}
					
					analysisMngService.insertPriceA1(preview);
				}
			}
			
			//예가 15개 입력 완료
			if(previewRateList.size()==15){
				//3) 1365 복수예가 조회
				paramMap.setParameter("previewPrice",previewPrice); 
		        paramMap.setParameter("previewRate",previewRateList);
				paramMap.setParameter("applyCount","15");
				paramMap.setParameter("selectCount","4");
				paramMap.setParameter("calType","ceil");
				paramMap.setParameter("Rrandom","Y");
				paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
				
				ResultDataMap calDataMap = announcementService.getCalculateResult(paramMap);
				
				ParamMap resultMap = new ParamMap(); //등록결과 저장용
				int resultCnt =0, errorCnt=0;
				
				inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
//				inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
				inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
				
				//공고 사정율 검색조건으로 전달
				inputMap.setParameter("base1",paramMap.getDouble("userLowLimit"));
				inputMap.setParameter("base2",paramMap.getDouble("userHighLimit"));
				inputMap.setParameter("case_code","A1"); //알파원 예가방법
				
				//5)알파원 자동금액 정렬
				ResultDataList tempPriceList = new ResultDataList(); 
				
				//5-1) 예가선택번호
				ResultDataList tempPriceCaseList = announcementService.getPrePriceCaseList(paramMap);
				
				//5-1-1) 예가선택번호 4개선택값으로 재정렬
				ResultDataList totalResultList = new ResultDataList(); //4개씩 재정렬
				if(tempPriceCaseList!=null){
					ResultDataList tempResultList = new ResultDataList();
					ResultDataMap tempResult = new ResultDataMap();
					
					for (int k = 0; k < tempPriceCaseList.size(); k++) {
						int z = k%4;
						
						ResultDataMap tempPrice = tempPriceCaseList.get(k);
						
						tempResult = new ResultDataMap();
						tempResult.put("base",tempPrice.getInteger("base"));
						tempResult.put("cnt",tempPrice.getInteger("cnt"));
						tempResult.put("code",tempPrice.getString("code"));
						
						tempResultList.add(tempResult);
						
						if(z==3){
							ResultDataMap tempResultMap = new ResultDataMap();
							tempResultMap.put("result", tempResultList);
							totalResultList.add(tempResultMap);
							tempResultList = new ResultDataList(); 
						}
					}
				}//end if 예가선택번호 재정렬
				
				//5-1-2) 예가선택번호 4개 확인
				if(totalResultList!=null){
					for (int i = 0; i < totalResultList.size(); i++) {
						ResultDataMap tempResultMap = totalResultList.get(i);
						ResultDataList tempResultList = (ResultDataList)tempResultMap.get("result");
						
						int[] preArray = new int[4]; 
						String vip_detail = "";
						for (int j = 0; j < tempResultList.size(); j++) {
							ResultDataMap resultDataMap  = tempResultList.get(j);
							preArray[j] = resultDataMap.getInteger("base");
							vip_detail += resultDataMap.getInteger("cnt")+","
									+ resultDataMap.getInteger("base")+","+resultDataMap.getString("code");
							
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
								//System.out.println(preivewResult.get("previewRate")+"^"+preivewResult.get("previewPrice"));
								//System.out.println((number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));
								
								ResultDataMap tempPriceMap = new ResultDataMap();
								tempPriceMap.put("previewRate", preivewResult.get("previewRate"));
								tempPriceMap.put("previewPrice", preivewResult.get("previewPrice"));
								tempPriceMap.put("vipDetail", (number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));
								tempPriceList.add(tempPriceMap);
							}
						}
					}//end for(예가선택번호 totalResultList)
				}//end if(예가선택번호 totalResultList)
				
				//5-2) 1365 랜덤 입력값 정렬
		        for(int i=0; i<1365; i++){
		        	int m = making_number();
		            //System.out.println(i+"번째: "+m);
		            ResultDataList previewResultList = (ResultDataList) calDataMap.get("previewResultList");
					if(previewResultList.size()>=1365) {
						ResultDataMap preivewResult = previewResultList.get(m);
						ResultDataMap tempPriceMap = new ResultDataMap();
						int[] number = (int[]) preivewResult.get("number");
						tempPriceMap.put("previewRate", preivewResult.get("previewRate"));
						tempPriceMap.put("previewPrice", preivewResult.get("previewPrice"));
						tempPriceMap.put("vipDetail", (number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));
						tempPriceList.add(tempPriceMap);
					}
		        }
		        
				//6)업체별로 자동금액 확인해서 중복안되도록 저장 처리
		        //int userCnt = 0;
				for(ResultDataMap tempComp : sortComList){
					//userCnt++;
					
					ParamMap updateParamMap = new ParamMap();
					String adminIdx = tempComp.getString("adminIdx"); //담당분석관
					String adminCheck = "";
					String caseCodeCheck = "";
					
					//분석관별 자동금액 검수완료한 공고만 등록함
					if(testType.equals("R")){
						//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
						if(autoCheckStr.length>0){
							boolean autoCheck = false;
							for(int i=0;i<autoCheckStr.length;i++){
								if(autoCheckStr[i].length()>0){
									adminCheck = autoCheckStr[i].split("\\^")[0];
									caseCodeCheck = autoCheckStr[i].split("\\^")[1];
									if(adminIdx.equals(adminCheck)){
										autoCheck = true;
										break;
									}
								}
							}
							
							if(autoCheck==false){
								continue;
							}
						}
					}
					
					updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
					updateParamMap.setParameter("basePrice",basePrice);
					updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
					
					//2018-6-8 2개업체부터 처리안함
					/*if(userCnt==2){
						continue;
					}*/
					
					ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
					ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
					
					//중복확인:공고기준 등록된 금액,사정율 조회하기
					if(testType.equals("R")){
						//분석담당자 지정해서 처리함
						myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
					}else{
						myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
					}
					
					//중복확인:회원사기준 등록된 금액,사정율 조회하기
					//회원사 금액 소숫점 2째 자리로 확인,2018-1-10
					ParamMap memberMap = new ParamMap();
					memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
					memberMap.put("selectDt", paramMap.getString("selectDt"));
					myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
					
					//제시금액 찾기
					if(tempPriceList!=null){
						for (int i = 0; i < tempPriceList.size(); i++) {
							ResultDataMap tempPrice = tempPriceList.get(i);
							//System.out.println(tempPrice.get("previewRate")+"^"+tempPrice.get("previewPrice"));
							
							String mbPercent = tempPrice.getString("previewRate");
							Long mbPrice = (Long) tempPrice.get("previewPrice");
							Long mbOrgPrice = mbPrice;
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loopif :
								if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
									//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
									//+- 0.05 확인,2018-5-9
									float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.05);
									float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.05);
									
									//공고기준 중복금액 확인
									if(myboxList!=null){
										for(ResultDataMap mybox : myboxList){
											String confirmRate = "";
											if(testType.equals("R")){
												confirmRate = mybox.getString("confirmRate");
											}else{
												confirmRate = mybox.getString("mbvConfirmRate");
											}
											
											if(StringUtils.isNotBlank(confirmRate)){
											    float tempPercent = Float.parseFloat(confirmRate);
											    double checkPercent = (int)(tempPercent*100)/100.0;
											    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    	//System.out.println("공고기준 overlap:"+checkPercent);    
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
											if(testType.equals("R")){
												confirmRate = mybox.getString("confirmRate");
											}else{
												confirmRate = mybox.getString("mbvConfirmRate");
											}
											
											if(StringUtils.isNotBlank(confirmRate)){
											    float tempPercent = Float.parseFloat(confirmRate);
											    double checkPercent = (int)(tempPercent*100)/100.0;
											    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
													//System.out.println("회원사기준 overlap:"+checkPercent);    
											    	overlap="Y";
														break loopif;
												}//end if
											}//end if
										}//end if
									}//end if
								}//end if : loopif
							
							//디버깅...
							if(overlap.equals("N")){
								//System.out.println(mbPrice);
							}
							
							if(overlap.equals("N") && mbPrice > 0){
								//기초금액 3천만원 이상만 금액 조정,2018-7-4
								if(minus>0 && basePrice>30000000){
									Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
									
									//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
									if(inputMap.getDouble("base1")<=tempRate){
										mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
									}
								}else if(plus>0){
									Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
									//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
									if(inputMap.getDouble("base2")>=tempRate){
										mbPrice = mbPrice+plus;
									}
								}
								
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
								
								updateParamMap.put("mbOrgPrice", mbOrgPrice);
								updateParamMap.put("mbPrice", tempStr);
								updateParamMap.put("confirmRate", mbPercent);
								updateParamMap.put("step", tempPrice.getString("step"));
								updateParamMap.put("auto", "Y");
								updateParamMap.put("case_code", inputMap.getString("case_code"));
								updateParamMap.put("vip_idx", i);
								if(A1Cnt==0){
									updateParamMap.put("step_idx", 1); //사용자 순번
								}else{
									updateParamMap.put("step_idx", 0); //사용자 순번(기본)
								}
								
								updateParamMap.put("vip_detail", tempPrice.getString("vipDetail")); //선점 상세정보
								
								break;
							}
						}//end for
					}//end if(tempPriceList)
					
					// *** 자동 등록 처리 ***
					if(debug.equals("")){
						Calendar calendar = Calendar.getInstance();
						updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						try {
							if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
								if(testType.equals("R")){
									//BP_mybox_auto_hst
									analysisMngService.updateMyBoxVipReal(updateParamMap);
									analysisMngService.updateMyBoxVip(updateParamMap);
								}else{
									analysisMngService.updateMyBoxVip(updateParamMap);
								}
								
								resultCnt++;
							}else{
								if(testType.equals("T")){
									analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
								}
								errorCnt++;
							}
						} catch (Exception e) {
							// TODO: 오류건 등록
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap);
							}			
							errorCnt++;
						}
					}else{
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							System.out.println("A1Cnt 순번:"+A1Cnt);
							System.out.println("디버깅 제시가격:"+updateParamMap);
						}
					}
				}//업체정보 for end
				
				resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
				resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
				resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
				resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
				resultMap.setParameter("compCnt",sortComList.size()); //업체수
				resultMap.setParameter("resultCnt",resultCnt); //성공건수
				resultMap.setParameter("errorCnt",errorCnt); //오류건수
				
				if(debug.equals("")){
					if(testType.equals("T")){
						Calendar calendar = Calendar.getInstance();
						resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						// TODO : 등록결과
						try {
							analysisMngService.insertMyBoxVipResult(resultMap); 
						} catch (Exception e) {
							e.printStackTrace();
						}
					}
				}
				
				noticeSum += announcementList.size();
				compSum += sortComList.size();
				resultSum += resultCnt;
				errorSum += errorCnt;
				
			}//end if (예가 15개)
			} catch (Exception e) {
				// TODO: handle exception
			}
		}//end for(공고조회)
		
		logger.info("공고수 : "+noticeSum);
		logger.info("업체수 : "+compSum);
		logger.info("runPrePriceA1 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	/**
	 * 알파원(현이사님) - 비드컨트롤 전용 Ver.2
	 * 분석공고>나라장터 공고 통계 활용
	 * 
	 * @param paramMap
	 * @param testType
	 */
	/*public void runPrePriceA2(ParamMap paramMap, String testType){
		logger.info("runPrePriceA2 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		
		//2018-10-31 미래,비드 테스트 진행
		//paramMap.setParameter("serverSeq","4"); 
		//paramMap.setParameter("debug","Y"); //전체테스트용으로 사용할때 개찰완료 확인 안하도록함
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		ResultDataList tempPriceCaseList = new ResultDataList();
		ResultDataList tempPriceCaseList2 = new ResultDataList();
		
		//관리자 방법선택인 경우는 조회된 정보 사용,속도 개선(2019-02-19)
		if(paramMap.getParameter("searchAdminIdx") != null){
			tempPriceCaseList.addAll(allPriceCaseList);
			tempPriceCaseList2.addAll(allPriceCaseList2);
		}else{
			//5-1) 분석공고 > 낙찰사정율 count
			tempPriceCaseList = announcementService.getAnalysisAdminResultAllA1(paramMap);
			
			//추정금액 10억이상 낙찰사정율 count (2018-12-03)
			paramMap.setParameter("largeYn","Y");
			tempPriceCaseList2 = announcementService.getAnalysisAdminResultAllA1(paramMap);
		}
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
		  try {
			  	//관리자 방법선택인 경우는 아래 조건 제외(2019-01-28)
				if(paramMap.getParameter("searchAdminIdx") == null){
					//추정가격 1억이상 공고만 사용(1억미만은 프로그램 중단),2018-12-14
					if((testType.equals("R") || testdual.equals("")) && 100000000>tempNotice.getDouble("assumPrice")){
						continue;
					}
				}
				
			//=================================================================================
			//전국,관내,도내 구분하기
			//전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
			//=================================================================================
			String[] nlocCode1 = null;
			if(tempNotice.getString("nlocCode1").length()>0){
				nlocCode1 = (tempNotice.getString("nlocCode1")).split("\\|"); //지역1 코드
			}
			String[] nlocCode2 = null;
			if(tempNotice.getString("nlocCode2").length()>0){
				nlocCode2 = (tempNotice.getString("nlocCode2")).split("\\|"); //지역2 코드
			}
			String localCheck="";
			nlocCode1_loop:
			if(nlocCode1!=null && nlocCode1.length>0){
				for(int i=0;i<nlocCode1.length;i++){
					if(Integer.parseInt(nlocCode1[i])==0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LA"; //전국
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode2[i])>0){
						localCheck = "LJ"; //관내
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LP"; //도내
						break nlocCode1_loop;
					}
				}
			}
			
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,11,12 발주처 실행안함
			if("7".equals(tempNotice.getString("noticeOrgan"))||"11".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
//				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}
			
			//리얼 검수있는 공고만 확인
			if(testType.equals("R")){
				if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
						continue;
				}
			}
			
			List<Double> previewPrice = new ArrayList<Double>();
			List<Double> previewRateList = new ArrayList<Double>();
			
			paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			paramMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			paramMap.setParameter("licenseName",tempNotice.getString("licenseName")); //면허
			paramMap.setParameter("localName",tempNotice.getString("localName")); //지역
			paramMap.setParameter("NoticeOrgan",tempNotice.getString("noticeOrgan")); //공고기관
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			
			paramMap.setParameter("basePrice",basePrice);
			paramMap.setParameter("noticeLowLimit",noticeLowLimit);
			
			//공고 사정율 검색조건으로 전달,2018-04-17
			if(tempNotice.getDouble("perLowLimit") == 97.5){
				paramMap.setParameter("userLowLimit",98.8);
			}else{
				paramMap.setParameter("userLowLimit",tempNotice.getDouble("perLowLimit"));
			}
			
			if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
				paramMap.setParameter("userLowLimit",98.8);
				paramMap.setParameter("userHighLimit",101.5);
			}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
				paramMap.setParameter("userLowLimit",98.8);
				paramMap.setParameter("userHighLimit",101.2);
			}else{
				paramMap.setParameter("userHighLimit",tempNotice.getDouble("perHighLimit"));
			}
			
			ParamMap inputMap = new ParamMap();
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("serverSeq",paramMap.getString("serverSeq"));
			inputMap.setParameter("case_code","A2"); //알파원(현이사님) 예가방법
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","AO");
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//추정금액 10억이상 낙찰사정율 count (2018-12-03)
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				tempPriceCaseList.clear();
				tempPriceCaseList.addAll(tempPriceCaseList2);
				inputMap.setParameter("case_code","AL"); //알파원(현이사님) 10억이상
			}
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//가격조정 확인
			int minus=0,plus=0;
			
			//2018-11-14, 1억 이상 +7000, 미만 +2000
			//2018-12-10 금액 조정 삭제
			if(100000000<=tempNotice.getDouble("assumPrice")){
				plus=7000;
			}else{
				plus=2000;
			}
			
			//2019-03-22 금액 조정 추가
			//2019-04-09 금액 조정 안함
			if(100000000<=tempNotice.getDouble("assumPrice") && 300000000>tempNotice.getDouble("assumPrice")){
				plus=5000;
			}else if(300000000<=tempNotice.getDouble("assumPrice") && 500000000>tempNotice.getDouble("assumPrice")){
				plus=10000;
			}else if(500000000<=tempNotice.getDouble("assumPrice") && 1000000000>tempNotice.getDouble("assumPrice")){
				plus=20000;
			}
			
			if(tempNotice.getString("localName").trim().equals("경기")){
				plus=0;
			}
			
			//2)예가 15개 공고번호 기준으로 이력 확인
			Boolean isDuplication = analysisMngService.isDuplicationNoticePrice(paramMap);
			
			//2-1)등록된 예가 15개 있으면...재사용
			if(isDuplication){
				//공고번호로 예가 15개 입력 완료된 경우, 조회값으로 예가 재사용
				ResultDataMap tempPrePrice = announcementService.getPrePriceA1(paramMap);
		        for (int i = 1; i <= 15; i++) {
					if (tempPrePrice != null && (tempPrePrice.get("price" + i) != null)) {
						previewPrice.add(tempPrePrice.getDouble("price" + i));
						previewRateList.add(tempPrePrice.getDouble("percentage" + i));
					}
		        }
			}else{
				//새로운 복수예가 정보 조회(15개 사용)
				ParamMap subParamMap = runPrePriceA1Sub(paramMap);
				previewRateList = subParamMap.getDoubleList("previewRateList");
				previewPrice = subParamMap.getDoubleList("previewPrice");
				
				//사용하는 예가 이력 등록하기
				if(previewRateList.size()==15){
					ParamMap preview = new ParamMap();
					for (int i = 0; i < previewPrice.size() && i < 15; i++) {
						Double prePrice = previewPrice.get(i);
						Double preRate = previewRateList.get(i);
						
						preview.put("Notice_Number",tempNotice.getString("noticeNumber"));
						preview.put("Price"+(i+1), prePrice);
						preview.put("Percentage"+(i+1), preRate);
						preview.put("PrePrice",tempNotice.getDouble("prePrice"));
						preview.put("BasePrice",basePrice);
					}
					
					analysisMngService.insertPriceA1(preview);
				}
			}
			
			//예가 15개 입력 완료
			if(previewRateList.size()==15){
				//3) 1365 복수예가 조회
				paramMap.setParameter("previewPrice",previewPrice); 
		        paramMap.setParameter("previewRate",previewRateList);
				paramMap.setParameter("applyCount","15");
				paramMap.setParameter("selectCount","4");
				paramMap.setParameter("calType","ceil");
				paramMap.setParameter("Rrandom","Y");
				paramMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
				
				ResultDataMap calDataMap = announcementService.getCalculateResult(paramMap);
				
				ParamMap resultMap = new ParamMap(); //등록결과 저장용
				int resultCnt =0, errorCnt=0;
				
				inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
				inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
				
				//공고 사정율 검색조건으로 전달
				inputMap.setParameter("base1",paramMap.getDouble("userLowLimit"));
				inputMap.setParameter("base2",paramMap.getDouble("userHighLimit"));
				
				//5)알파원 자동금액 정렬
				ResultDataList tempPriceList = new ResultDataList(); 
				
				//5-1) 분석공고 > 낙찰사정율 count
//				ResultDataList tempPriceCaseList = announcementService.getAnalysisAdminResultAllA1(paramMap);
				
				if(tempPriceCaseList!=null){
					for (int k = 0; k < tempPriceCaseList.size(); k++) {
						ResultDataMap txtRateMap = tempPriceCaseList.get(k);
						double txtRate = txtRateMap.getDouble("txtRate"); //우선순위 사정율
						
						ResultDataList shufflePriceList = new ResultDataList(); //선택된 값 랜덤처리함
						//1365결과 비교....
						ResultDataList previewResultList = (ResultDataList) calDataMap.get("previewResultList");
						for (int m = 0; m < previewResultList.size(); m++) {
							ResultDataMap preivewResult = previewResultList.get(m);
							double previewRate = (int)(preivewResult.getDouble("previewRate")*10)/10.0;
							
							//그룹별..분기처리 필요함..2018-11-20
							if((txtRate==101.6 && 101.6<=previewRate) || (txtRate==101.1 && 101.1 <= previewRate && previewRate <= 101.5)){
								int[] number = (int[]) preivewResult.get("number");
								
								ResultDataMap tempPriceMap = new ResultDataMap();
								tempPriceMap.put("previewRate", preivewResult.get("previewRate"));
								tempPriceMap.put("previewPrice", preivewResult.get("previewPrice"));
								tempPriceMap.put("vipDetail", (number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));
								shufflePriceList.add(tempPriceMap);
							}else if((txtRate==98.9 && 98.9 <= previewRate && previewRate <= 99.0) || (txtRate==98.5 && 98.5 <= previewRate && previewRate <= 98.8 ) 
									|| (txtRate==98.4 && 98.4 >= previewRate)){
								int[] number = (int[]) preivewResult.get("number");
								
								ResultDataMap tempPriceMap = new ResultDataMap();
								tempPriceMap.put("previewRate", preivewResult.get("previewRate"));
								tempPriceMap.put("previewPrice", preivewResult.get("previewPrice"));
								tempPriceMap.put("vipDetail", (number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));
								shufflePriceList.add(tempPriceMap);
							}else {
								if(txtRate==previewRate){
									int[] number = (int[]) preivewResult.get("number");
									
									ResultDataMap tempPriceMap = new ResultDataMap();
									tempPriceMap.put("previewRate", preivewResult.get("previewRate"));
									tempPriceMap.put("previewPrice", preivewResult.get("previewPrice"));
									tempPriceMap.put("vipDetail", (number[0]+1)+" "+(number[1]+1)+" "+(number[2]+1)+" "+(number[3]+1));
									shufflePriceList.add(tempPriceMap);
								}
							}
							
						}//end for - previewResultList
						
						//다음 순위 사정율 처리전에 현재값 랜덤처리
						Collections.shuffle(shufflePriceList);
						tempPriceList.addAll(shufflePriceList);
						
					}//end for - tempPriceCaseList
				}//end if - tempPriceCaseList
				
				//6)업체별로 자동금액 확인해서 중복안되도록 저장 처리
				for(ResultDataMap tempComp : sortComList){
					ParamMap updateParamMap = new ParamMap();
					String adminIdx = tempComp.getString("adminIdx"); //담당분석관
					String adminCheck = "";
					String caseCodeCheck = "";
					
					//분석관별 자동금액 검수완료한 공고만 등록함
					if(testType.equals("R")){
						//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
						if(autoCheckStr.length>0){
							boolean autoCheck = false;
							for(int i=0;i<autoCheckStr.length;i++){
								if(autoCheckStr[i].length()>0){
									adminCheck = autoCheckStr[i].split("\\^")[0];
									caseCodeCheck = autoCheckStr[i].split("\\^")[1];
									if(adminIdx.equals(adminCheck)){
										autoCheck = true;
										break;
									}
								}
							}
							
							if(autoCheck==false){
								continue;
							}
						}
					}
					
					updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
					updateParamMap.setParameter("basePrice",basePrice);
					updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
					
					ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
					ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
					
					//중복확인:공고기준 등록된 금액,사정율 조회하기
					if(testType.equals("R")){
						//분석담당자 지정해서 처리함
						myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
					}else{
						myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
					}
					
					//중복확인:회원사기준 등록된 금액,사정율 조회하기
					//회원사 금액 소숫점 2째 자리로 확인,2018-1-10
					ParamMap memberMap = new ParamMap();
					memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
					memberMap.put("selectDt", paramMap.getString("selectDt"));
					myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
					
					//제시금액 찾기
					if(tempPriceList!=null){
						for (int i = 0; i < tempPriceList.size(); i++) {
							ResultDataMap tempPrice = tempPriceList.get(i);
							//System.out.println(tempPrice.get("previewRate")+"^"+tempPrice.get("previewPrice"));
							
							String mbPercent = tempPrice.getString("previewRate");
							Long mbPrice = (Long) tempPrice.get("previewPrice");
							Long mbOrgPrice = mbPrice;
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loopif :
								if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
									//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
									//+- 0.05 확인,2018-5-9
									float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.05);
									float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.05);
									
									//공고기준 중복금액 확인
									if(myboxList!=null){
										for(ResultDataMap mybox : myboxList){
											String confirmRate = "";
											if(testType.equals("R")){
												confirmRate = mybox.getString("confirmRate");
											}else{
												confirmRate = mybox.getString("mbvConfirmRate");
											}
											
											if(StringUtils.isNotBlank(confirmRate)){
											    float tempPercent = Float.parseFloat(confirmRate);
											    double checkPercent = (int)(tempPercent*100)/100.0;
											    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    	//System.out.println("공고기준 overlap:"+checkPercent);    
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
											if(testType.equals("R")){
												confirmRate = mybox.getString("confirmRate");
											}else{
												confirmRate = mybox.getString("mbvConfirmRate");
											}
											
											if(StringUtils.isNotBlank(confirmRate)){
											    float tempPercent = Float.parseFloat(confirmRate);
											    double checkPercent = (int)(tempPercent*100)/100.0;
											    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
													//System.out.println("회원사기준 overlap:"+checkPercent);    
											    	overlap="Y";
														break loopif;
												}//end if
											}//end if
										}//end if
									}//end if
								}//end if : loopif
							
							//디버깅...
							if(overlap.equals("N")){
								System.out.println(mbPrice);
							}
							
							if(overlap.equals("N") && mbPrice > 0){
								//기초금액 3천만원 이상만 금액 조정,2018-7-4
								if(minus>0 && basePrice>30000000){
									Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
									
									//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
									if(inputMap.getDouble("base1")<=tempRate){
										mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
									}
								}else if(plus>0){
									Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
									//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
									if(inputMap.getDouble("base2")>=tempRate){
										mbPrice = mbPrice+plus;
									}
								}
								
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
								
								updateParamMap.put("mbOrgPrice", mbOrgPrice);
								updateParamMap.put("mbPrice", tempStr);
								updateParamMap.put("confirmRate", mbPercent);
								updateParamMap.put("step", tempPrice.getString("step"));
								updateParamMap.put("auto", "Y");
								updateParamMap.put("case_code", inputMap.getString("case_code"));
								updateParamMap.put("vip_idx", i);
								updateParamMap.put("step_idx", 0); //사용자 순번(기본)
								updateParamMap.put("vip_detail", tempPrice.getString("vipDetail")); //선점 상세정보
								updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
								
								break;
							}
						}//end for
					}//end if(tempPriceList)
					
					// *** 자동 등록 처리 ***
					if(debug.equals("")){
						Calendar calendar = Calendar.getInstance();
						updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						try {
							if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
								if(testType.equals("R")){
									//BP_mybox_auto_hst
									analysisMngService.updateMyBoxVipReal(updateParamMap);
									analysisMngService.updateMyBoxVip(updateParamMap);
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
								}else{
									if(testdual.equals("Y")){
										analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									}else{
										analysisMngService.updateMyBoxVip(updateParamMap);
									}
								}
								
								resultCnt++;
							}else{
								if(testType.equals("T")){
									analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
								}
								errorCnt++;
							}
						} catch (Exception e) {
							// TODO: 오류건 등록
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap);
							}			
							errorCnt++;
						}
					}else{
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							System.out.println("디버깅 제시가격:"+updateParamMap);
						}
					}
				}//업체정보 for end
				
				resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
				resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
				resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
				resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
				resultMap.setParameter("compCnt",sortComList.size()); //업체수
				resultMap.setParameter("resultCnt",resultCnt); //성공건수
				resultMap.setParameter("errorCnt",errorCnt); //오류건수
				
				if(debug.equals("")){
					if(testType.equals("T")){
						Calendar calendar = Calendar.getInstance();
						resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						// TODO : 등록결과
						try {
							analysisMngService.insertMyBoxVipResult(resultMap); 
						} catch (Exception e) {
							e.printStackTrace();
						}
					}
				}
				
				noticeSum += announcementList.size();
				compSum += sortComList.size();
				resultSum += resultCnt;
				errorSum += errorCnt;
				
			}//end if (예가 15개)
			} catch (Exception e) {
				// TODO: handle exception
			}
		}//end for(공고조회)
		
		logger.info("처리대상 공고수 : "+allNoticeSum+" 공고수 : "+noticeSum+" 업체수 : "+compSum+" 성공건수 : "+resultSum+" 오류건수 : "+errorSum);
		logger.info("runPrePriceA2 종료 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}*/
	
	/**
	 * 알파원 예가생성
	 * 2023.02.15 변경사항 : 분석공고에서 검수완료 정보만 예가생성
	 * @param paramMap
	 * @return
	 */
	public ParamMap runPrePriceA1SubV2(ParamMap paramMap){
		String NoticeOrgan = paramMap.getParameter("NoticeOrgan");
		Double basePrice = paramMap.getDouble("basePrice");
		
		List<Double> previewPrice = new ArrayList<Double>();
		List<Double> previewRateList = new ArrayList<Double>();
		
		//예비가격 basePrice * previewRate * 0.01 (ceil절상)
		paramMap.setParameter("paramMonth",2); //2023.3.31 1->3 변경요청, 2023.4.19 3->2 변경요청
		paramMap.setParameter("priceSort","p");
		ResultDataList tempPrePricePlusList = announcementService.getPrePriceListV2(paramMap);
		
		paramMap.setParameter("priceSort","m");
		ResultDataList tempPrePriceMinusList = announcementService.getPrePriceListV2(paramMap);
		
		//공고기관 : 행정안전부 외 8개는 -8개 +7개 , 나머지는 -7개 +8개 (2018-4-24 주간회의에서 결정함)
		int plusInt, minusInt;
		if(NoticeOrgan.equals("2")||NoticeOrgan.equals("6")||NoticeOrgan.equals("4")||NoticeOrgan.equals("11")||NoticeOrgan.equals("9")
				||NoticeOrgan.equals("10")||NoticeOrgan.equals("12")||NoticeOrgan.equals("15")||NoticeOrgan.equals("7")){
			plusInt = 7; minusInt = 8;
		}else{
			plusInt = 8; minusInt = 7;
		}
		
		if(tempPrePricePlusList.size()>plusInt){
			for (int i = 0; i < plusInt; i++) {
				ResultDataMap tempPrePrice=(ResultDataMap)tempPrePricePlusList.get(i);
				previewPrice.add(tempPrePrice.getDouble("previewPrice"));
				previewRateList.add(tempPrePrice.getDouble("percentage"));
			}
		}else{
			for (int i = 0; i < tempPrePricePlusList.size(); i++) {
				ResultDataMap tempPrePrice=(ResultDataMap)tempPrePricePlusList.get(i);
				previewPrice.add(tempPrePrice.getDouble("previewPrice"));
				previewRateList.add(tempPrePrice.getDouble("percentage"));
			}
		}
		
		//예외처리: 상한율이 100인 경우가 보임. 플러스값이 부족해서 마이너스값을 그만큼 더 사용하도록 함.
		if(previewRateList.size()!=plusInt){
			minusInt = minusInt + (plusInt-previewRateList.size());
		}
		
		if(tempPrePriceMinusList.size()>minusInt){
			for (int i = 0; i < minusInt; i++) {
				ResultDataMap tempPrePrice=(ResultDataMap)tempPrePriceMinusList.get(i);
				previewPrice.add(tempPrePrice.getDouble("previewPrice"));
				previewRateList.add(tempPrePrice.getDouble("percentage"));
			}
		}else{
			for (int i = 0; i < tempPrePriceMinusList.size(); i++) {
				ResultDataMap tempPrePrice=(ResultDataMap)tempPrePriceMinusList.get(i);
				previewPrice.add(tempPrePrice.getDouble("previewPrice"));
				previewRateList.add(tempPrePrice.getDouble("percentage"));
			}
		}
		
		//예가 15개 부족한 경우(랜덤생성)
		if(previewRateList.size()<15){
			previewPrice = new ArrayList<Double>();
			previewRateList = new ArrayList<Double>();
			
			float perLowLimit=paramMap.getFloat("userLowLimit");
			float perHighLimit=paramMap.getFloat("userHighLimit");
			double perHighLimitInterval=perHighLimit - perLowLimit;
			int applyCount=15;

			for(int i=0;i<applyCount;i++){
				double division = perHighLimitInterval / applyCount;
				double random = (double) ((Math.random() * 100) % division);
				
				// 사정율 설정
				double previewRate = (float) (Math.round((perLowLimit + (random + (division * i))) * 10000) / 10000.0);
				
				// 예비가격 설정
				double previewPriceNew = basePrice * previewRate * 0.01;
				
				//절상
				previewPriceNew=Math.ceil(previewPriceNew);
				
				previewPrice.add(previewPriceNew);
				previewRateList.add(previewRate);
				
			}
		}
		
		paramMap.setParameter("previewPrice",previewPrice); 
        paramMap.setParameter("previewRateList",previewRateList);
		
		return paramMap;
		
	}
	
	/**
	 * 한전배전단가
	 * 2018-09-20
	 * @param paramMap
	 * @param testType
	 */
	public void runPriceOrg3(ParamMap paramMap, String testType){
		logger.info("runPriceOrg3 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		paramMap.put("runcode", "runPriceOrg3");
		
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,11,12 발주처 실행안함
			if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=5000; 
			
			//=================================================================================
			//전국,관내,도내 구분하기
			//전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
			//=================================================================================
			String[] nlocCode1 = (tempNotice.getString("nlocCode1")).split("\\|"); //지역1 코드
			String[] nlocCode2 = (tempNotice.getString("nlocCode2")).split("\\|"); //지역2 코드
			String localCheck = "";
			double dSpace = 0.00494;

			nlocCode1_loop:
			if(nlocCode1.length>0){
				for(int i=0;i<nlocCode1.length;i++){
					if(Integer.parseInt(nlocCode1[i])==0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LA"; //전국
						dSpace = 0.03;
						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode2[i])>0){
						localCheck = "LJ"; //관내
						inputMap.setParameter("base2",102); //2018.2.13
						dSpace = 0.2;
						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LP"; //도내
						dSpace = 0.03;
						minus = minusPrice(localCheck,(tempNotice.getString("licenseName2")).trim(), (tempNotice.getString("localName")).trim(),tempNotice.getDouble("assumPrice"));
						break nlocCode1_loop;
					}
				}
			}
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
		    inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			// *** 1,2주 낙찰사정율~ 10억이상사정율로 자동등록 ***
			//추정가격 확인(10억이상인지)->3억이상으로 변경->10억이상변경(2017.11.14)
			inputMap.setParameter("largeYn","N");
			inputMap.setParameter("case_code","A");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//=================================================================================
			//업체정보 조회
			//TODO : Call >> 업체정보 조회
			//=================================================================================
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//=================================================================================
			//공고 사정율 검색조건으로 전달
			//=================================================================================
			if(localCheck.equals("LJ")){
				//관내공고는 상한율 제한 없도록 함.2017-12-05
				if(tempNotice.getDouble("perLowLimit") == 97.5 || tempNotice.getDouble("perLowLimit") == 97.0){
					inputMap.setParameter("base1",98.5);
				}else if(tempNotice.getDouble("perLowLimit") == 98.0){
					inputMap.setParameter("base1",98.7);	
				}else{
					inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
				}
				
				String licenseCode = (tempNotice.getString("licenseCode")).replaceAll("\\|", ",");
				inputMap.setParameter("licenseCode",licenseCode);
				inputMap.setParameter("nlocCode1",(tempNotice.getString("nlocCode1")).replaceAll("\\|", ","));
				inputMap.setParameter("nlocCode2",(tempNotice.getString("nlocCode2")).replaceAll("\\|", ","));
				inputMap.setParameter("noticeOrgan",NoticeOrgan);
			}else{
				if(tempNotice.getDouble("perLowLimit") == 97.5){
					inputMap.setParameter("base1",98.5);
				}else{
					inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
				}
				
				if(tempNotice.getDouble("perLowLimit") == 97.0 && tempNotice.getDouble("perHighLimit") == 103.0){
					inputMap.setParameter("base1",98.7);
					inputMap.setParameter("base2",101.5);
				}else if(tempNotice.getDouble("perLowLimit") == 98.0 && tempNotice.getDouble("perHighLimit") == 102.0){
					inputMap.setParameter("base1",98.8);
					inputMap.setParameter("base2",101.2);
				}else{
					inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
				}
				
				inputMap.setParameter("NoticeOrgan",NoticeOrgan);
				inputMap.setParameter("localName",tempNotice.getString("localName")); //지역
			}
			
			ResultDataList tempPriceList = new ResultDataList();
			ResultDataList tempVipList = new ResultDataList();
			
			//한전배전단가
			inputMap.setParameter("code","O3");
			inputMap.setParameter("case_code","O3");
			
			//vip 사정율, 제시금액
			tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
	
			//=================================================================================
			//업체별로 자동금액 확인해서 중복안되도록 저장 처리
			//=================================================================================
			for(ResultDataMap tempComp : sortComList){
				ParamMap updateParamMap = new ParamMap();
				String adminIdx = tempComp.getString("adminIdx"); //담당분석관
				String adminCheck = "";
				String caseCodeCheck = "";
				
				//분석관별 자동금액 검수완료한 공고만 등록함.2016-10-28 추가
				if(testType.equals("R")){
					//TODO:분석관별 자동금액 검수완료한 공고만 등록함.2018-03-29
					if(autoCheckStr.length>0){
						boolean autoCheck = false;
						for(int i=0;i<autoCheckStr.length;i++){
							if(autoCheckStr[i].length()>0){
								adminCheck = autoCheckStr[i].split("\\^")[0];
								caseCodeCheck = autoCheckStr[i].split("\\^")[1];
								if(adminIdx.equals(adminCheck)){
									autoCheck = true;
									break;
								}
							}
						}
						
						if(autoCheck==false){
							continue;
						}
					}
				}
				
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				ResultDataList myboxList = null; //(공고기준)등록된 제시금액 조회
				ResultDataList myboxMemberList = null; //(회원사기준)등록된 제시금액 조회
				
				//중복확인:공고기준 등록된 금액,사정율 조회하기
				if(testType.equals("R")){
					//분석담당자 지정해서 처리함
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListAuto(inputMap,basePrice,noticeLowLimit);
				}else{
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxListT(inputMap,basePrice,noticeLowLimit);
				}
				
				//중복확인:회원사기준 등록된 금액,사정율 조회하기
				//회원사 금액 소숫점 2째 자리로 확인,2018-1-10
				ParamMap memberMap = new ParamMap();
				memberMap.setParameter("localCheck",localCheck);
				memberMap.put("mbUserNum", tempComp.getString("mbUserNum"));
				memberMap.put("selectDt", paramMap.getString("selectDt"));
				myboxMemberList = analysisMngService.getMyBoxMemberList(memberMap,basePrice,noticeLowLimit,testType);
				
				//제시금액 찾기
				if(tempPriceList!=null){
					for (int i = 0; i < tempPriceList.size(); i++) {
						ResultDataMap tempPrice = tempPriceList.get(i);
						String mbPercent = tempPrice.getString("average2");
						Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
						Long mbOrgPrice = mbPrice;
						String overlap="N";//중복확인(중복되면 Y 로 변경)
						
						loop:
						if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
							//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
							//전국,도내,관내 별로 간격 조정,2018-1-9
							float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+dSpace);
							float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-dSpace);
							
							//공고기준 중복금액 확인
							if(myboxList!=null){
								for(ResultDataMap mybox : myboxList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
									    if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
									
								}//end for
							}//end if
							
							//회원사기준 중복금액 확인
							if(myboxMemberList!=null){
								for(ResultDataMap mybox : myboxMemberList){
									String confirmRate = "";
									if(testType.equals("R")){
										confirmRate = mybox.getString("confirmRate");
									}else{
										confirmRate = mybox.getString("mbvConfirmRate");
									}
									
									if(StringUtils.isNotBlank(confirmRate)){
									    float tempPercent = Float.parseFloat(confirmRate);
									    double checkPercent = (int)(tempPercent*100)/100.0;
										if((int)(tempMbPercent1*100)/100.0>=checkPercent && (int)(tempMbPercent2*100)/100.0<=checkPercent){
											    overlap="Y";
												break loop;
										}//end if
									}//end if
								}//end if
							}//end if
						}//end if : loop
						
						if(overlap.equals("N") && mbPrice > 0){
							//mbPrice = mbPrice-1100; //제시가격에서 -1100변경처리,2017-04-18
							//mbPrice = mbPrice-5000; //제시가격에서 -5000변경처리,2017-11-27
							
							//기초금액 3천만원 이상만 금액 조정,2018-1-8
							if(basePrice>30000000){
								Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
								
								//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함,2018-1-9
								if(inputMap.getDouble("base1")<=tempRate){
									mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
								}
							}
												
							//변경전 금액 절삭
							String tempOrgStr = String.valueOf(mbOrgPrice);
							
							if(StringUtils.isNotBlank(tempComp.getString("cutConfigType"))){
								if("1".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-1);
									tempOrgStr = tempOrgStr.concat("0");
								}else if("2".equals(tempComp.getString("cutConfigType"))||"3".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
									tempOrgStr = tempOrgStr.concat("00");
								}else if("4".equals(tempComp.getString("cutConfigType"))){
									tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-3);
									tempOrgStr = tempOrgStr.concat("000");
								}
							}else{
								tempOrgStr = tempOrgStr.substring(0, tempOrgStr.length()-2);
								tempOrgStr = tempOrgStr.concat("00");
							}
							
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
							
							updateParamMap.put("mbOrgPrice", tempOrgStr); //차감전 제시금액
							updateParamMap.put("mbPrice", tempStr);
							updateParamMap.put("confirmRate", mbPercent);
							updateParamMap.put("step", tempPrice.getString("step"));
							updateParamMap.put("auto", "Y");
							updateParamMap.put("case_code", inputMap.getString("case_code"));
							updateParamMap.put("vip_idx", i);
							updateParamMap.put("step_idx", tempPrice.getInteger("rownum")); //step별 위치
							updateParamMap.put("vip_detail", tempPrice.getString("vipDetail")); //선점 상세정보
							
							break;
						}
					}//end for
				}//end if(tempPriceList)
				
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					Calendar calendar = Calendar.getInstance();
					
					updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
							if(testType.equals("R")){
								//BP_mybox_auto_hst
								analysisMngService.updateMyBoxVipReal(updateParamMap);
								
								//미래업체 or 관내 = 리얼,테스트값 동일하게 등록
								if("1".equals(tempComp.getString("serverSeq")) || localCheck.equals("LJ")){
									analysisMngService.updateMyBoxVip(updateParamMap);
								}
							}else if(testType.equals("T")){
								analysisMngService.updateMyBoxVip(updateParamMap);
							}
							
							resultCnt++;
						}else{
							if(testType.equals("T")){
								analysisMngService.insertMyBoxVipErr(updateParamMap); //오류건 등록
							}
							errorCnt++;
						}
					} catch (Exception e) {
						// TODO: 오류건 등록
						if(testType.equals("T")){
							analysisMngService.insertMyBoxVipErr(updateParamMap);
						}			
						errorCnt++;
					}
				}
				
			}//업체정보 for end
			
			resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
			resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
			resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
			resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
			resultMap.setParameter("compCnt",sortComList.size()); //업체수
			resultMap.setParameter("resultCnt",resultCnt); //성공건수
			resultMap.setParameter("errorCnt",errorCnt); //오류건수
			
			//등록결과
			if(debug.equals("")){
				if(testType.equals("T")){
					Calendar calendar = Calendar.getInstance();
					resultMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
					
					try {
						analysisMngService.insertMyBoxVipResult(resultMap); 
					} catch (Exception e) {
						e.printStackTrace();
					}
				}
			}
			
			noticeSum += announcementList.size();
			compSum += sortComList.size();
			resultSum += resultCnt;
			errorSum += errorCnt;
		}
		
		logger.info("공고수 : "+noticeSum);
		logger.info("업체수 : "+compSum);
		logger.info("runPriceOrg3 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	@RequestMapping("/tempList")
	public void tempList(ParamMap paramMap, String testType){
		ParamMap allMap = new ParamMap();
		//5-1) 분석공고 > 낙찰사정율 count
		allPriceCaseList = announcementService.getAnalysisAdminResultAllA1(allMap);
		
		//추정금액 10억이상 낙찰사정율 count (2018-12-03)
		allMap.setParameter("largeYn","Y");
		allPriceCaseList2 = announcementService.getAnalysisAdminResultAllA1(allMap);
		
		paramMap.put("searchAdminIdx", "1");
		
		for (int i = 0; i < 2; i++) {
			tempListSub(paramMap);
		}
	}
	
	public void tempListSub(ParamMap paramMap){
		ResultDataList tempPriceCaseList = new ResultDataList();
		ResultDataList tempPriceCaseList2 = new ResultDataList();
		
		//관리자 방법선택인 경우는 조회된 정보 사용,속도 개선(2019-02-19)
		if(paramMap.getParameter("searchAdminIdx") != null){
			
			tempPriceCaseList = allPriceCaseList;
			tempPriceCaseList2.addAll(allPriceCaseList2);
			
		}
	}
   
   /**
    * vip 금액 확인용    
    * @return
    */
   @RequestMapping("/vipList")
	public String vipList() {
		ParamMap paramMap = new ParamMap();
		
		//공고정보 조회
//		paramMap.setParameter("testNoticeNumber","20161206040"); //테스트용 공고번호,수동처리
		
		Calendar calendar = Calendar.getInstance();
		paramMap.setParameter("searchTime", "CloseBidTime");
		paramMap.setParameter("selectDt", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		paramMap.setParameter("selectDt2", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		
//		paramMap.setParameter("InputType",0); 
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); //분석담당자:테스트
		
		paramMap.setParameter("dayRun",1); //2일처리
		
		for(ResultDataMap tempNotice : announcementList){
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0;
			
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			//2016-10-25, 실행기간 구분값 추가
			String localName = tempNotice.getString("localName");
			if("1".equals(paramMap.getString("dayRun"))){
				//3일처리 - 이하 조건 공고만 처리함.
				if(!(localName.matches(".*전국.*") || "3".equals(NoticeOrgan) || "4".equals(NoticeOrgan) || "11".equals(NoticeOrgan) || "12".equals(NoticeOrgan))){
					continue;
				}
			}else{
				//2일처리 - 이하 조건 공고는 처리안함
				if(localName.matches(".*전국.*") || "3".equals(NoticeOrgan) || "4".equals(NoticeOrgan) || "11".equals(NoticeOrgan) || "12".equals(NoticeOrgan)){
					continue;
				}
			}
			
			// *** 1,2주 낙찰사정율~ 10억이상사정율로 자동등록 ***
			//추정가격 확인(10억이상인지)
			inputMap.setParameter("largeYn","N");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//공고 사정율 검색조건으로 전달
			inputMap.setParameter("NoticeOrgan",NoticeOrgan);
			inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
			inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
			inputMap.setParameter("case_code","A");
			
			//vip 사정율, 제시금액
//			inputMap.setParameter("base1",""); //테스트
//			inputMap.setParameter("base2",""); //테스트
			ResultDataList tempPriceList = new ResultDataList();
			ResultDataList tempVipList = new ResultDataList();
			
			inputMap.setParameter("param_step","step1"); 
			tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step1, 새로운 값(2016.11.18)
			
			
			/*tempVipList = analysisMngService.getSumTempVipList(inputMap); //vip 병합step1, 새로운 값(2016.11.14)
			
			for(ResultDataMap vipMap : tempVipList){
				if("2".equals(vipMap.getString("idx"))){
					inputMap.setParameter("inLen","3");
					inputMap.setParameter("outLen","4");
					inputMap.setParameter("param_base",vipMap.getFloat("average2"));
					ResultDataMap calBaseMap = analysisMngService.getSumTempVipListSub(inputMap);
					
					if(calBaseMap.getFloat("calBase") != null){
						vipMap.put("average2", String.format("%.4f",vipMap.getFloat("average2") + calBaseMap.getFloat("calBase")));
					}else{
						vipMap.put("average2","0");
					}
				}else if("3".equals(vipMap.getString("idx"))){
					inputMap.setParameter("inLen","2");
					inputMap.setParameter("outLen","3");
					inputMap.setParameter("param_base",vipMap.getFloat("average2"));
					ResultDataMap calBaseMap = analysisMngService.getSumTempVipListSub(inputMap);
					
					inputMap.setParameter("outLen","4");
					ResultDataMap calBaseMap2 = analysisMngService.getSumTempVipListSub(inputMap);
					
					if(calBaseMap.getFloat("calBase") != null && calBaseMap2.getFloat("calBase") != null){
						vipMap.put("average2", String.format("%.4f",vipMap.getFloat("average2") + calBaseMap.getFloat("calBase") + calBaseMap2.getFloat("calBase")));
					}else{
						vipMap.put("average2","0");
					}
				}else if("4".equals(vipMap.getString("idx"))){
					inputMap.setParameter("inLen","1");
					inputMap.setParameter("outLen","2");
					inputMap.setParameter("param_base",vipMap.getFloat("average2"));
					ResultDataMap calBaseMap = analysisMngService.getSumTempVipListSub(inputMap);
					
					inputMap.setParameter("outLen","3");
					ResultDataMap calBaseMap2 = analysisMngService.getSumTempVipListSub(inputMap);
					
					inputMap.setParameter("outLen","4");
					ResultDataMap calBaseMap3 = analysisMngService.getSumTempVipListSub(inputMap);
					
					if(calBaseMap.getFloat("calBase") != null && calBaseMap2.getFloat("calBase") != null && calBaseMap3.getFloat("calBase") != null){
						vipMap.put("average2", String.format("%.4f",vipMap.getFloat("average2") + calBaseMap.getFloat("calBase") 
								+ calBaseMap2.getFloat("calBase") + calBaseMap3.getFloat("calBase")));
					}else{
						vipMap.put("average2","0");
					}
				}
			}*/
			
			tempPriceList.addAll(tempVipList);
			/*tempPriceList.addAll(analysisMngService.getSumTempVipList(inputMap)); //vip 병합step1, 새로운 값(2016.11.14)
			inputMap.setParameter("param_step","step2");
			tempPriceList.addAll(analysisMngService.getSumTempVipList(inputMap)); //vip 병합step2, 새로운 값(2016.11.14)
			inputMap.setParameter("param_step","step3");
			tempPriceList.addAll(analysisMngService.getSumTempVipList(inputMap)); //vip 병합step3, 새로운 값(2016.11.14)
			inputMap.setParameter("param_step","step4");
			tempPriceList.addAll(analysisMngService.getSumTempVipList(inputMap)); //vip 병합step4, 새로운 값(2016.11.14)
*/			
			
			inputMap.setParameter("param_step","step2"); 
			tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step2, 새로운 값(2016.11.18)
			tempPriceList.addAll(tempVipList);
			inputMap.setParameter("param_step","step3"); 
			tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step3, 새로운 값(2016.11.18)
			tempPriceList.addAll(tempVipList);
			inputMap.setParameter("param_step","step4"); 
			tempVipList = analysisMngService.getTotalVipList(inputMap); //vip 병합 > 통계 step4, 새로운 값(2016.11.18)
			tempPriceList.addAll(tempVipList);
			
			inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
			inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
//			tempPriceList = analysisMngService.getTempVipList(inputMap);
			
			tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
			
			//TODO : Call >> 업체정보 조회
			String licenseCodes = tempNotice.getString("licenseCode");
			String testType = "T";
			ResultDataList sortComList = new ResultDataList();
			
//			if(debug.equals("")){
//				sortComList = sortCompList(inputMap, testType, licenseCodes);
//			}else{
//				sortComList = analysisMngService.getTempMyboxListDebug(inputMap); //디버깅용
//			}
			
			int comInt = 0; //자동금액 정상등록된 경우 증가시킴
			ResultDataList myboxList = null; //등록된 제시금액 조회
			String keyBaseTable = ""; 

			//업체별로 자동금액 확인해서 중복안되도록 저장 처리
			for(ResultDataMap tempComp : sortComList){
				ParamMap updateParamMap = new ParamMap();
				//정상0-신규1-경영4-임의3-정지2
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				
				//등록된 정보조회, 중복되는 값있는지 확인용.
				if(keyBaseTable.equals("") || !keyBaseTable.equals(inputMap.getString("keyBaseTable"))){
					keyBaseTable = inputMap.getString("keyBaseTable");
					myboxList = analysisMngService.getAnalysisAnnouncementMyBoxList(inputMap,basePrice,noticeLowLimit);
				}
				
				if(tempPriceList!=null){
					loops:
					for (int i = comInt; i < tempPriceList.size(); i++) {
						ResultDataMap tempPrice = tempPriceList.get(i);
						tempPrice.getString("step");
						String mbNum = tempPrice.getString("mbNum");
						String mbPercent = tempPrice.getString("average2");
						Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
						String overlap="N";//중복확인(중복되면 Y 로 변경)
						comInt++;
						
						if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
							//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
							float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.00494);
							float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.00494);
							
							if(myboxList!=null){
								for(ResultDataMap mybox : myboxList){
									if(StringUtils.isNotBlank(mybox.getString("confirmRate"))){
									    float tempPercent = Float.parseFloat(mybox.getString("confirmRate"));
										if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
												comInt--;
												break loops;
										}
									}
								}
							}
						}
						
						//100원 절삭
						String tempStr = String.valueOf(mbPrice);
						tempStr = tempStr.substring(0, tempStr.length()-2);
						tempStr = tempStr.concat("00");
						updateParamMap.put("mbPrice", tempStr);
						updateParamMap.put("confirmRate", mbPercent);
						updateParamMap.put("step", tempPrice.getString("step"));
						updateParamMap.put("auto", "Y");
						updateParamMap.put("case_code", inputMap.getString("case_code"));
						updateParamMap.put("vip_idx", i); //전체결과 위치
						updateParamMap.put("step_idx", tempPrice.getInteger("rownum")); //step별 위치
						
						break loops;
					}//end for
				}//end if(tempPriceList)
				
				// *** 자동 등록 처리 ***
			}
			
		}//공고조회 for end
		
		return "/sample/emptyLayout";
	}
   
   
   @RequestMapping("/vipList2")
	public String vipList2() {
	   String tempStr = "테스트 저압B 공사";
	   tempStr = tempStr.replaceAll("\\s","");
	   
	   if(tempStr.indexOf("저압공사")>-1 || tempStr.indexOf("저압A공사")>-1 || tempStr.indexOf("저압B공사")>-1|| tempStr.indexOf("저압C공사")>-1
			   || tempStr.indexOf("고압공사")>-1|| tempStr.indexOf("고압A공사")>-1|| tempStr.indexOf("고압B공사")>-1|| tempStr.indexOf("고압C공사")>-1
			   || tempStr.indexOf("고압D공사")>-1 || tempStr.indexOf("고압E공사")>-1 || tempStr.indexOf("고압F공사")>-1
			   || tempStr.indexOf("지중공사")>-1 || tempStr.indexOf("지중A공사")>-1|| tempStr.indexOf("지중B공사")>-1){
		   
	   }
	   
	   
	   return "/sample/emptyLayout";
   }
   
   /**
    * 관내공고 자동금액
    * @return
    */
   @RequestMapping("/boundList")
   public ArrayList<Float> boundList(ParamMap inputMap) {
        ArrayList<Float> resultList = new ArrayList<Float>();
		
		//참가업체 50개 미만, (+,-)건수 확인, 100.0부터:+
		inputMap.setParameter("joiner","49");
		ResultDataList boundCount = analysisMngService.getBoundCount(inputMap);
		if(boundCount!=null){
			for(ResultDataMap tempBound : boundCount){
				int smValue = tempBound.getInteger("smValue");
				int spValue = tempBound.getInteger("spValue");
				int valueCnt = smValue+spValue;
				
				//4개미만은 현이사님 방법으로 금액 제시
				if(valueCnt<4){
					resultList = boundList2(inputMap);
				}else{
					String check = "";
					
					if(smValue>spValue) check = "m";
					else if(smValue<spValue) check = "p";
					
					//최근 공고에서 빈구간 찾기
					//소수점 둘째자리만 변경해서 사용
					ResultDataList boundList = analysisMngService.getBoundList(inputMap);
					
					//같은 수 나올 경우는 최근 공고의 반대값으로 정함
					if(smValue==spValue) {
						if(boundList!=null){
							if(100<=boundList.get(0).getDouble("base")){
								check = "m";
							}else{
								check = "p";
							}
						}
					}
					
					for(ResultDataMap tempBoundList : boundList){
						ParamMap boundMap = new ParamMap();
						boundMap.setParameter("noticeNumber",tempBoundList.getString("noticeNumber"));
						boundMap.setParameter("number",tempBoundList.getString("number"));
						
						// 참여 업체 목록 조회
						ResultDataList joinCompanyList = announcementService.getJoinCompanyList(boundMap);
						ResultDataList joinNewList = new ResultDataList();
						/*Float minBase = 98.5f;
						Float maxBase = 101.5f;
						
						//조달청 +-3 으로함.
						if((inputMap.getString("noticeOrgan")).equals("1")){
							minBase = 97f;
							maxBase = 103f;
						}*/
						
						//공고의 사정율로 조회해야 한다고 생각함...입력범위대로..
						Float minBase = inputMap.getFloat("base1");
						Float maxBase = inputMap.getFloat("base2");
						
						for(ResultDataMap tempJoin : joinCompanyList){
							Double rotRateByBase = tempJoin.getDouble("rotRateByBase");
							ResultDataMap companyMap = new ResultDataMap(); 
							if(rotRateByBase>=minBase && rotRateByBase<=maxBase){
								if(check.equals("m")){
									if(rotRateByBase>=minBase && rotRateByBase<100){
										companyMap.put("rotRateByBase",rotRateByBase);
										joinNewList.add(companyMap);
									}
								}else if(check.equals("p")){
									if(rotRateByBase>=100 && rotRateByBase<=maxBase){
										companyMap.put("rotRateByBase",rotRateByBase);
										joinNewList.add(companyMap);
									}
								}
							}
						}//end for
						
						//사정율 범위에 드는 값만 다시 넣기
						for(int i=0; i<joinNewList.size();i++){
							if((i+1) == joinNewList.size()){
								continue;
							}
							
							Float rate1 = (joinNewList.get(i)).getFloat("rotRateByBase");
							Float rate2 = (joinNewList.get(i+1)).getFloat("rotRateByBase");
							
							if((int)(rate1*10)!=(int)(rate2*10)){
								if((int)(rate1*10)%10==0){
									//소수 첫째자리 0이면 변경없이 사용
									resultList.add(rate1);
								}else{
									resultList.add(Float.parseFloat(String.format("%.4f",rate1-0.01)));
								}
								
							}
						}//end for
						
					}//end for - 최근공고에서 빈구간 찾기
				}//end else
			}//end for - 참가업체 50개미만
		}else{
			//참가업체 50개 이상, 현이사님 방법
			//resultList = boundList2(inputMap);
			
			//관내 통계, +- 교차값 사용,2018-1-9
			resultList = boundList3(inputMap);
		}
		
		//자동금액 사정율
		for(Float resultValue : resultList){
			System.out.println(resultValue);
		}
			
	    return resultList;
   }
   
   //참가업체 50개 이상, 현이사님 방법
   //현이사님 요청사항 100기준으로 +,- count
   public ArrayList<Float> boundList2(ParamMap inputMap){
	   ArrayList<Float> resultList = new ArrayList<Float>();
	   ResultDataList tempDataList = new ResultDataList();
	   
	   int mCnt = 0;
	   int pCnt = 0;
	   
	   //+,- 건수 비교
	   ResultDataList baseCntList = analysisMngService.getBaseValueCnt(inputMap);
	   
	   for(ResultDataMap tempBase : baseCntList){
		   int baseValue = 9;
		   if(null!=tempBase.getInteger("baseValue")){
			   baseValue = tempBase.getInteger("baseValue");
		   }
		  
		   if(baseValue==0){
			   mCnt = tempBase.getInteger("baseValueCnt");
		   }else if(baseValue==1){
			   pCnt = tempBase.getInteger("baseValueCnt");
		   }
	   }
	   
	   
	   if(mCnt<pCnt){
		   inputMap.setParameter("base1",100);
	   }else{
		   inputMap.setParameter("base2",99.9);
	   }
	   
	   tempDataList = analysisMngService.getTempVipList(inputMap);
	   
	   for(ResultDataMap tempMap : tempDataList){
		   resultList.add(tempMap.getFloat("average2"));
	   }
	   
	   return resultList;
   }
   
   @RequestMapping("/boundListNew")
   /**
    * 관내 자동금액 변경, +,- 교차 등록되도록 분할 처리
    * 2019.01.11
    * @param inputMap
    * @return
    */
   public ArrayList<Float> boundListNew(ParamMap inputMap) {
        ArrayList<Float> resultList = new ArrayList<Float>();
		
		//참가업체 50개 미만, (+,-)건수 확인, 100.0부터:+
		inputMap.setParameter("joiner","49");
		ResultDataList boundCount = analysisMngService.getBoundCount(inputMap);
		if(boundCount!=null){
			for(ResultDataMap tempBound : boundCount){
				int smValue = tempBound.getInteger("smValue");
				int spValue = tempBound.getInteger("spValue");
				int valueCnt = smValue+spValue;
				
				//4개미만은 관내 발주처 기준 (교차방법) 금액 제시
				if(valueCnt<4){
					resultList = boundList3(inputMap);
				}else{
					String check = "";
					
					if(smValue>spValue) check = "m";
					else if(smValue<spValue) check = "p";
					
					//최근 공고에서 빈구간 찾기
					//소수점 둘째자리만 변경해서 사용
					ResultDataList boundList = analysisMngService.getBoundList(inputMap);
					
					for(ResultDataMap tempBoundList : boundList){
						ParamMap boundMap = new ParamMap();
						boundMap.setParameter("noticeNumber",tempBoundList.getString("noticeNumber"));
						boundMap.setParameter("number",tempBoundList.getString("number"));
						
						// 참여 업체 목록 조회
						ResultDataList joinCompanyList = announcementService.getJoinCompanyList(boundMap);
						ResultDataList joinNewListM = new ResultDataList(); //(-)
						ResultDataList joinNewListP= new ResultDataList(); //(+)
						
						//공고의 사정율로 조회해야 한다고 생각함...입력범위대로..
						Float minBase = inputMap.getFloat("base1");
						Float maxBase = inputMap.getFloat("base2");
						
						for(ResultDataMap tempJoin : joinCompanyList){
							Double rotRateByBase = tempJoin.getDouble("rotRateByBase");
							ResultDataMap companyMap = new ResultDataMap(); 
							if(rotRateByBase>=minBase && rotRateByBase<=maxBase){
								if(rotRateByBase>=minBase && rotRateByBase<100){
									companyMap.put("rotRateByBase",rotRateByBase);
									joinNewListM.add(companyMap);
								}
								
								if(rotRateByBase>=100 && rotRateByBase<=maxBase){
									companyMap.put("rotRateByBase",rotRateByBase);
									joinNewListP.add(companyMap);
								}
							}
						}//end for
						
						//사정율 범위에 드는 값만 다시 넣기(-) 
						ArrayList<Float> resultListM = new ArrayList<Float>();
						for(int i=0; i<joinNewListM.size();i++){
							if((i+1) == joinNewListM.size()){
								continue;
							}
							
							Float rate1 = (joinNewListM.get(i)).getFloat("rotRateByBase");
							Float rate2 = (joinNewListM.get(i+1)).getFloat("rotRateByBase");
							
							if((int)(rate1*10)!=(int)(rate2*10)){
								if((int)(rate1*10)%10==0){
									//소수 첫째자리 0이면 변경없이 사용
									resultListM.add(rate1);
								}else{
									resultListM.add(Float.parseFloat(String.format("%.4f",rate1-0.01)));
								}
							}
						}//end for
						
						ArrayList<Float> resultListP = new ArrayList<Float>();
						for(int i=0; i<joinNewListP.size();i++){
							if((i+1) == joinNewListP.size()){
								continue;
							}
							
							Float rateP1 = (joinNewListP.get(i)).getFloat("rotRateByBase");
							Float rateP2 = (joinNewListP.get(i+1)).getFloat("rotRateByBase");
							
							if((int)(rateP1*10)!=(int)(rateP2*10)){
								if((int)(rateP1*10)%10==0){
									//소수 첫째자리 0이면 변경없이 사용
									resultListP.add(rateP1);
								}else{
									resultListP.add(Float.parseFloat(String.format("%.4f",rateP1-0.01)));
								}
							}
						}//end for
						
						int forSize = 0;
						if(resultListM.size()>=resultListP.size()){
							forSize = resultListM.size();
						}else{
							forSize = resultListP.size();
						}
						
						for(int i=0; i<forSize;i++){
							if(i<resultListM.size()){
								resultList.add(resultListM.get(i));
							}
							
							if(i<resultListP.size()){
								resultList.add(resultListP.get(i));
							}
						}
						
					}//end for - 최근공고에서 빈구간 찾기
				}//end else
			}//end for - 참가업체 50개미만
		}else{
			//관내 통계, +- 교차값 사용,2018-1-9
			resultList = boundList3(inputMap);
		}
		
		//자동금액 사정율
		/*for(Float resultValue : resultList){
			System.out.println(resultValue);
		}*/
			
	    return resultList;
   }
   
   /**
    * 관내 +- 교차 값 사용,2018-1-9
    * @param inputMap
    * @return
    */
   public ArrayList<Float> boundList3(ParamMap inputMap){
	   ArrayList<Float> resultList = new ArrayList<Float>();
	   ResultDataList tempDataList = new ResultDataList();
	   
	   inputMap.setParameter("code","LJ"); //관내
	   inputMap.setParameter("case_code","LJ");
	   inputMap.setParameter("NoticeOrgan",inputMap.getParameter("noticeOrgan"));
	   tempDataList = analysisMngService.getLocalCodeList(inputMap);
	   
	   for(ResultDataMap tempMap : tempDataList){
		   resultList.add(tempMap.getFloat("average2"));
	   }
	   
	   return resultList;
   }
   
   /**
    * 예가 추첨 정보 기본데이터 등록
    * @param inputMap
    * @param testType
    * @param licenseCodes
    * functions : get_average_price, get_average_price_license, get_average_price_local, get_average_price_org
    * Procedures : PRO_ANALYZE_PRICE, PRO_ANALYZE_PRICE_LICENSE, PRO_ANALYZE_PRICE_LOCAL, PRO_ANALYZE_PRICE_ORG
    * Table : BP_analyze_daily_rate_case [CODE : AP-추첨전체, ALO-추첨 지역, ALI-추첨 면허,AO-추첨 발주처]
    * @return
    */
   @RequestMapping("/sortPrePriceList")
   public void sortPrePriceList(){
	   ParamMap paramMap = new ParamMap();
	   
	   paramMap.setParameter("searchTimeType", "openBidTime");
	   
	   // 시작시간 초기화
	   Calendar calendar = Calendar.getInstance();
	   paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
	   paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
	   
	   //test
		/*paramMap.setParameter("startTimeInfo","2017-11-15");
		paramMap.setParameter("endTimeInfo","2017-11-15");*/

		String startTimeInfo = paramMap.getParameter("startTimeInfo");
		String endTimeInfo = paramMap.getParameter("endTimeInfo");
			
		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
	   
	   paramMap.setParameter("recordCountPerPage",0);
	   
	   ResultDataMap tempPriceMap = futureAnalysisService.getPrePriceAnalysisInfo(paramMap);
	   
	   ResultDataMap averageInfoMap = (ResultDataMap) tempPriceMap.get("averageInfo");
	   HashMap<String, Double> tempComMap = new HashMap<String, Double>(); //추첨빈도
	   List<Double> list = averageInfoMap.getDoubleList("rotteryRateList");
	   
	   for (int i=0; i<list.size();i++) {
		   tempComMap.put("no"+(i), list.get(i));
	   }
	   
	   TreeMap<String, Double> sortedMap = sortMapByValue(tempComMap); 
	   ArrayList<Integer> setNum= new ArrayList<Integer>();
	   for (Map.Entry<String, Double> e:sortedMap.entrySet()) {
			setNum.add(Integer.parseInt(e.getKey().replace("no","")));
	   }
	   
	   //추첨빈도 순으로 해당번호 추첨 사정율 사용함.
	   ResultDataList tempComList = (ResultDataList) tempPriceMap.get("prePriceAnalysisList");
	   
	   for (ResultDataMap analysis : tempComList) {
		   ParamMap updateParamMap = new ParamMap();
		   
		   updateParamMap.put("NoticeNumber", analysis.get("noticeNumber"));
		   updateParamMap.put("OpenBidTime", DateFormatUtils.format((Long)analysis.get("openBidTime") * 1000, Constants.DATE_FORMAT));
		   updateParamMap.put("NoticeOrgan", analysis.get("noticeOrgan"));
		   updateParamMap.put("licenseName", analysis.get("licenseName"));
		   updateParamMap.put("localName", analysis.get("localName"));
		   updateParamMap.put("organOrder", analysis.get("organOrder"));
		   
			ResultDataList prePriceList = (ResultDataList)analysis.get("prePriceList");
			
			//선택된 추첨 확인
			for(ResultDataMap tempComp : prePriceList){
				if(tempComp.get("rottery") != null && (Boolean) tempComp.get("rottery")){
					//빈도 4개 해당되는 추첨 번호만 사용
					for(int j=0; j<4;j++){
						if(tempComp.getInteger("number") == (setNum.get(j)+1)){
							//TPrePrice_analyze 등록하기
							updateParamMap.put("Percentage", tempComp.getString("percentage"));
							analysisMngService.insertPrePrice(updateParamMap);
						}
					}
				}
			}
	   }
   }
   
   @RequestMapping("/autoResultA1")
   public void autoResultA1(){
	   //알파원신규 > 낙찰사정율 count
	   ParamMap allMap = new ParamMap();
	   
	   try {
		   int resultInt = announcementService.deleteAutoResultA1(allMap);
		   logger.info("autoResultA1 삭제완료");
		   
		   allMap.setParameter("largeYn","N");
		   resultInt = announcementService.insertAutoResultA1(allMap);
		   logger.info("autoResultA1 (largeYn=N) 저장완료");
		 		
		   //알파원신규 추정금액 10억이상 낙찰사정율 count 
		   allMap.setParameter("largeYn","Y");
		   resultInt = announcementService.insertAutoResultA1(allMap);
		   logger.info("autoResultA1 (largeYn=Y) 저장완료");
		} catch (Exception e) {
			// TODO: handle exception
			logger.info("autoResultA1 오류....");
		}
   }
   
   /**
    * 공고기관:조달철,행정안전부 기준, 알파원신규 > 낙찰사정율 count
    */
   @RequestMapping("/autoResultA1Code")
   public void autoResultA1Code(){
	   
	   ParamMap allMap = new ParamMap();
	   
	   try {
		   int resultInt = announcementService.deleteAutoResultA1Code(allMap);
		   logger.info("autoResultA1Code 삭제완료");
		   
		   //조달청
		   allMap.setParameter("largeYn","N");
		   allMap.setParameter("noticeOrgan","1");
		   resultInt = announcementService.insertAutoResultA1Code(allMap);
		   logger.info("autoResultA1Code (largeYn=N) 저장완료");
		 		
		   //알파원신규 추정금액 10억이상 낙찰사정율 count 
		   allMap.setParameter("largeYn","Y");
		   resultInt = announcementService.insertAutoResultA1Code(allMap);
		   logger.info("autoResultA1Code (largeYn=Y) 저장완료");
		   
		   //행정안전부
		   allMap.setParameter("largeYn","N");
		   allMap.setParameter("noticeOrgan","2");
		   resultInt = announcementService.insertAutoResultA1Code(allMap);
		   logger.info("autoResultA1Code (largeYn=N) 저장완료");
		 		
		   //알파원신규 추정금액 10억이상 낙찰사정율 count 
		   allMap.setParameter("largeYn","Y");
		   resultInt = announcementService.insertAutoResultA1Code(allMap);
		   logger.info("autoResultA1Code (largeYn=Y) 저장완료");
		} catch (Exception e) {
			// TODO: handle exception
			logger.info("autoResultA1Code 오류....");
		}
   }
   
   /**
    * 경쟁사관리 메모 한달후 삭제
    */
   public void deleteRivalMemo(){
	   try {
		   int resultInt = announcementService.deleteRivalMemo();
		   logger.info("경쟁사관리 메모 삭제완료");
		} catch (Exception e) {
			// TODO: handle exception
			logger.info("deleteRivalMemo 오류....");
		}
   }
   
   @RequestMapping(value={"/firstTest"})
   /**
    * 2017.11.30
    * 알파비 테스트 1순위 목록 저장, 통계 사용예정
    * 사용테이블 :Test_bid_nakchal
    * @return
    */
   public void firstTestList() {

		ParamMap paramMap = new ParamMap();
		
		// 시작시간 초기화
		Calendar calendar = Calendar.getInstance();
		//calendar.add(Calendar.DATE, -1);
		
		String startTimeInfo = DateFormatUtils.format(calendar, Constants.DATE_FORMAT);
		String endTimeInfo = DateFormatUtils.format(calendar, Constants.DATE_FORMAT);
		
		// 시작시간 설정
		paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
		paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));

		//분석담당자:테스트
		paramMap.setParameter("vipTest","vipTest");
		
		// 등급이 없을 경우 세팅
		paramMap.setParameter("position", 1);
		paramMap.setParameter("searchGrade","1"); //제시가순위
		//근사치 없을경우 100,0000 세팅
		paramMap.setParameter("approxResultPrice", 1000000);
		//최저하한가 없을경우 0 세팅
		paramMap.setParameter("lowResultPrice", 0);

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList firstApproxList = analysisMngService.getAnalysisFirstApproxList(paramMap);
		for(ResultDataMap tempApprox : firstApproxList){
			ParamMap inputMap = new ParamMap();
			
			inputMap.setParameter("mpNum",tempApprox.getString("mpNum"));
			inputMap.setParameter("mpCName",tempApprox.getString("mpCName"));
			inputMap.setParameter("licenseName",tempApprox.getString("licenseName"));
			inputMap.setParameter("localName",tempApprox.getString("localName"));
			inputMap.setParameter("openBidTime",tempApprox.getString("openBidTime"));
			inputMap.setParameter("noticeNumber",tempApprox.getString("noticeNumber"));
			inputMap.setParameter("mbTprice",tempApprox.getString("mbTprice"));
			inputMap.setParameter("confirmRate",tempApprox.getString("confirmRate"));
			inputMap.setParameter("number",tempApprox.getString("number"));
			inputMap.setParameter("analysisManagerName",tempApprox.getString("analysisManagerName"));
			inputMap.setParameter("salesManagerName",tempApprox.getString("salesManagerName"));
			inputMap.setParameter("serverSeq",tempApprox.getString("serverSeq"));
			inputMap.setParameter("myboxNum",tempApprox.getString("myboxNum"));
			
			//제시가1순위 등록
			analysisMngService.insertTestBidNakchal(inputMap);
		}
	}
   
   
   /**
    * 가격 편차 설정
    * 2018.1.4
    * @param localIdx
    * @param licenseName
    * @param localName
    * @param assumPrice
    * @return
    */
   public int minusPrice(String localIdx,String licenseName, String localName, Double assumPrice){
	   int minusReturn = 0;
	   
	   local_break:
		   
	   //관내
	   if(localIdx.equals("LJ")){
		   minusReturn = 10000;
		   if(licenseName.equals("금속구조물.창호공사업")){
			   if(localName.equals("전남 여수시")) minusReturn = 100000;
		   }else if(licenseName.equals("전기공사업")){
			   if(localName.equals("강원 홍천군")) minusReturn = 20000;
		   }else if(licenseName.equals("철근.콘크리트공사업")){
			   if(localName.equals("경북 포항시")) minusReturn = 100000;
			   else if(localName.equals("전북 장수군")) minusReturn = 50000;
			   else if(localName.equals("충남 서천군")) minusReturn = 20000;
			   else if(localName.equals("전남 무안군")) minusReturn = 13000;
		   }else if(licenseName.equals("토공사업")){
			   if(localName.equals("충남 천안시")) minusReturn = 30000;
		   }else if(licenseName.equals("포장공사업")){
			   if(localName.equals("경북 구미시")) minusReturn = 100000;
		   }if(licenseName.equals("상.하수도설비공사업")){
			   if(localName.equals("경기 화성시")) minusReturn = 12000;
		   }
	   }
	   //도내
	   else if(localIdx.equals("LP")){
		   minusReturn = 5000;
		   String local5[] = null;
		   String local10[] = null;
		   String local50[] = null;
		   if(licenseName.equals("건축공사업|토목건축공사업")){
			   minusReturn = 100000;
			   
			   //2018-07-04
			   if(1000000000<=assumPrice){
				   minusReturn = 500000;
			   }
		   }else if(licenseName.equals("금속구조물.창호공사업")){
			   String tempLocal5[] = {"경기","경북","대구","부산","서울 |경기"}; 
			   String tempLocal50[] = {"강원","경남","대전","서울","울산","인천","전남","충남"}; 
			   local5 = tempLocal5;
			   local50 = tempLocal50;
		   }else if(licenseName.equals("기계설비공사업")){
			   String tempLocal5[] = {"경남","서울 |경기"}; 
			   String tempLocal10[] = {"대전","서울"}; 
			   local5 = tempLocal5;
			   local10 = tempLocal10;
			   
			   
			   //2018-07-04
			   if(100000000<=assumPrice){
				   String tempLocal50[] = {"인천","제주"}; 
				   local50 = tempLocal50;
			   }
		   }else if(licenseName.equals("도장공사업")){
			   String tempLocal10[] = {"부산","서울"}; 
			   String tempLocal50[] = {"경기","경남","대구"}; 
			   local10 = tempLocal10;
			   local50 = tempLocal50;
		   }else if(licenseName.equals("상.하수도설비공사업")){
			   String tempLocal10[]  = {"강원","경기","부산","충북","서울"}; 
			   String tempLocal50[] = {"경북"}; 
			   local10 = tempLocal10;
			   local50 = tempLocal50;
		   }else if(licenseName.equals("석공사업")||licenseName.equals("토공사업")){
			   minusReturn = 50000;
		   }else if(licenseName.equals("포장공사업")&&1000000000<=assumPrice){
			   minusReturn = 50000;
		   }else if(licenseName.equals("시설물유지관리업")){
			   String tempLocal5[] = {"경기","서울","전남"}; 
			   String tempLocal10[] = {"인천"}; 
			   String tempLocal50[] = {"경북"}; 
			   local5 = tempLocal5;
			   local10 = tempLocal10;
			   local50 = tempLocal50;
		   }else if(licenseName.equals("정보통신공사업")){
			   minusReturn = 0;
		   }
		   
		   if(local5!=null){
			   for(int i=0;i<local5.length;i++){
				   if(localName.equals(local5[i])){
					   minusReturn = 5000;
					   break local_break;
				   }
			   }
		   }
		   
		   if(local10!=null){
			   for(int i=0;i<local10.length;i++){
				   if(localName.equals(local10[i])){
					   minusReturn = 10000;
					   break local_break;
				   }
			   }
		   }
		   
		   if(local50!=null){
			   for(int i=0;i<local50.length;i++){
				   if(localName.equals(local50[i])){
					   minusReturn = 50000;
					   break local_break;
				   }
			   }
		   }
	   }///*전국
	   else if(localIdx.equals("LA")){
		   minusReturn = 50000;
	   
		   //2018-4-5, 5억이상
		   if(licenseName.equals("상.하수도설비공사업")){
			   if(500000000<=assumPrice){
				   minusReturn = 300000;
			   }
		   }
	   }//*/
	   
	   //2018-7-4
	   if(licenseName.equals("전기공사업")&&localName.equals("서울")){
		   minusReturn = 0;
	   }
	   
	   return minusReturn;
	   
   }
   
   /**
    * 2018.07.04
    * 알파원 금액 조정
    * @param licenseName
    * @param localName
    * @param assumPrice
    * @return
    */
   public HashMap<String,Integer> minusPriceA1(String licenseName, String localName, Double assumPrice){
	   HashMap<String,Integer> returnHas = new HashMap<String, Integer>();
	   
	   if(licenseName.equals("전기공사업")){
		   if(localName.equals("경기")){
			   if(100000000<=assumPrice){
				   returnHas.put("M",5000);//차감
			   }else{
				   returnHas.put("P",3000);//증가
			   }
		   }
	   }else if(licenseName.equals("금속구조물.창호공사업")){
		   if(localName.equals("경기")){
			   returnHas.put("P",5000);//증가
		   }
	   }
	   
	   return returnHas;
	   
   }
   
   
   //업체 재정렬 처리
    public ResultDataList sortCompList(ParamMap inputMap, String testType,String licenseCodes){
		ResultDataList tempComList = new ResultDataList();
		if(testType.equals("R")){
			//업체정보 조회(금액,메모 둘다 없는 업체만 등록함) 
//			ResultDataList tempComList = analysisMngService.getRealMyboxList(inputMap);
			//분석담당자
			tempComList = analysisMngService.getRealMyboxListTest(inputMap);
		}else{
			//테스트용, Real 분석금액 들어간 건만 처리함...테스트 비율 비슷하도록...
			//2018.12.07 다중 테스트 테이블로 변경
			tempComList = analysisMngService.getTempMyboxList(inputMap);			
		}
		
		//디버깅용으로 사용
		if(debug.equals("Y")){
			tempComList = analysisMngService.getTempMyboxListDebug(inputMap);
		}
		
		//업체재정렬,2016-10-20
		HashMap<String, Double> tempComMap0 = new HashMap<String, Double>(); //정상
		HashMap<String, Double> tempComMap1 = new HashMap<String, Double>(); //신규
		HashMap<String, Double> tempComMap4 = new HashMap<String, Double>(); //경영
		HashMap<String, Double> tempComMap3 = new HashMap<String, Double>(); //임의
		HashMap<String, Double> tempComMap2 = new HashMap<String, Double>(); //정지
		HashMap<String, Double> tempComMap5 = new HashMap<String, Double>(); //진행(관리)업체,2020-7-6추가
		
//		System.out.println(tempComList.size());
		
		for(ResultDataMap tempComp : tempComList){
			String mpFlag = tempComp.getString("mpFlag");
			
			LinkedHashMap<String, String> tempMap = new LinkedHashMap<String, String>(); //업체별 최고금액
			
			//1)업체 맞춤설정 면허정보, 맞춤정보1에서 면허, 금액 파싱
			String checkYn = "N";
			String myInfo1 = tempComp.getString("myInfo1");
			String[] myInfo1Arr = StringUtils.splitPreserveAllTokens(myInfo1, ":");
			String[] licenseArr = null;
			if(myInfo1Arr.length>4) licenseArr = StringUtils.split(myInfo1Arr[3], "/"); //면허
			String[] licensePriceArr = null;
			if(myInfo1Arr.length>6) licensePriceArr = StringUtils.splitPreserveAllTokens(myInfo1Arr[5], "/"); //면허최고금액

			//2)공고면허 와 업체 맞춤정보 비교하기
			String[] licenseCodeArr = StringUtils.split(licenseCodes, "|"); //공고면허
			LinkedList<Double> tempList = new LinkedList<Double>();
			double price = 0;
			
			if (licenseCodeArr != null) {
				for (String licenseCode : licenseCodeArr) {
					if (licenseArr != null) {
						for (int i = 0; i < licenseArr.length; i++) {
							if(licenseArr[i].equals(licenseCode)){
								if(licensePriceArr[i].equals("")){
									tempList.add((double) 0);
								}else{
									tempList.add(Double.parseDouble(licensePriceArr[i]));
								}
								
								checkYn = "Y";
							}
						}
					}
				}

				//sort in descending order
				if(checkYn.equals("Y")){
					Collections.sort(tempList, Collections.reverseOrder());
					price = tempList.get(0);
				}
			}//end if
			
			if(mpFlag.equals("0")){
				tempComMap0.put(tempComp.getString("mbNum")+"^"+tempComp.getString("adminIdx")+"^"+tempComp.getString("mbUserNum")+"^"+tempComp.getString("cutConfigType")+"^"+tempComp.getString("serverSeq"), price);
			}else if(mpFlag.equals("1")){
				tempComMap1.put(tempComp.getString("mbNum")+"^"+tempComp.getString("adminIdx")+"^"+tempComp.getString("mbUserNum")+"^"+tempComp.getString("cutConfigType")+"^"+tempComp.getString("serverSeq"), price);
			}else if(mpFlag.equals("5")){
				tempComMap5.put(tempComp.getString("mbNum")+"^"+tempComp.getString("adminIdx")+"^"+tempComp.getString("mbUserNum")+"^"+tempComp.getString("cutConfigType")+"^"+tempComp.getString("serverSeq"), price);
			}else if(mpFlag.equals("4")){
				tempComMap4.put(tempComp.getString("mbNum")+"^"+tempComp.getString("adminIdx")+"^"+tempComp.getString("mbUserNum")+"^"+tempComp.getString("cutConfigType")+"^"+tempComp.getString("serverSeq"), price);
			}else if(mpFlag.equals("3")){
				tempComMap3.put(tempComp.getString("mbNum")+"^"+tempComp.getString("adminIdx")+"^"+tempComp.getString("mbUserNum")+"^"+tempComp.getString("cutConfigType")+"^"+tempComp.getString("serverSeq"), price);
			}else if(mpFlag.equals("2")){
				tempComMap2.put(tempComp.getString("mbNum")+"^"+tempComp.getString("adminIdx")+"^"+tempComp.getString("mbUserNum")+"^"+tempComp.getString("cutConfigType")+"^"+tempComp.getString("serverSeq"), price);
			}
		}//end for
		
		//업체 재정렬 하기
		TreeMap<String, Double> sortedMap0 = sortMapByValue(tempComMap0);  
		TreeMap<String, Double> sortedMap1 = sortMapByValue(tempComMap1); 
		TreeMap<String, Double> sortedMap5 = sortMapByValue(tempComMap5); 
		TreeMap<String, Double> sortedMap4 = sortMapByValue(tempComMap4); 
		TreeMap<String, Double> sortedMap3 = sortMapByValue(tempComMap3); 
		TreeMap<String, Double> sortedMap2 = sortMapByValue(tempComMap2); 
		ResultDataList sortComList = new ResultDataList();
		
//		System.out.println("=====================================0");
		for (Map.Entry<String, Double> e:sortedMap0.entrySet()) {
			ResultDataMap tempMap = new ResultDataMap();
			String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
			tempMap.addParameter("mbNum", tempArr[0]);
			tempMap.addParameter("adminIdx", tempArr[1]);
			tempMap.addParameter("mbUserNum", tempArr[2]);
			tempMap.addParameter("cutConfigType", tempArr[3]);
			tempMap.addParameter("serverSeq", tempArr[4]);
//			System.out.println(e.getKey()+"\t:"+e.getValue());
			sortComList.add(tempMap);
		}
		
//		System.out.println("=====================================1");
		for (Map.Entry<String, Double> e:sortedMap1.entrySet()) {
			ResultDataMap tempMap = new ResultDataMap();
			String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
			tempMap.addParameter("mbNum", tempArr[0]);
			tempMap.addParameter("adminIdx", tempArr[1]);
			tempMap.addParameter("mbUserNum", tempArr[2]);
			tempMap.addParameter("cutConfigType", tempArr[3]);
			tempMap.addParameter("serverSeq", tempArr[4]);
//			System.out.println(e.getKey()+"\t:"+e.getValue());
			sortComList.add(tempMap);
		}
		
		for (Map.Entry<String, Double> e:sortedMap5.entrySet()) {
			ResultDataMap tempMap = new ResultDataMap();
			String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
			tempMap.addParameter("mbNum", tempArr[0]);
			tempMap.addParameter("adminIdx", tempArr[1]);
			tempMap.addParameter("mbUserNum", tempArr[2]);
			tempMap.addParameter("cutConfigType", tempArr[3]);
			tempMap.addParameter("serverSeq", tempArr[4]);
//			System.out.println(e.getKey()+"\t:"+e.getValue());
			sortComList.add(tempMap);
		}
		
//		System.out.println("=====================================4");
		for (Map.Entry<String, Double> e:sortedMap4.entrySet()) {
			ResultDataMap tempMap = new ResultDataMap();
			String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
			tempMap.addParameter("mbNum", tempArr[0]);
			tempMap.addParameter("adminIdx", tempArr[1]);
			tempMap.addParameter("mbUserNum", tempArr[2]);
			tempMap.addParameter("cutConfigType", tempArr[3]);
			tempMap.addParameter("serverSeq", tempArr[4]);
//			System.out.println(e.getKey()+"\t:"+e.getValue());
			sortComList.add(tempMap);
		}
		
//		System.out.println("=====================================3");
		for (Map.Entry<String, Double> e:sortedMap3.entrySet()) {
			ResultDataMap tempMap = new ResultDataMap();
			String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
			tempMap.addParameter("mbNum", tempArr[0]);
			tempMap.addParameter("adminIdx", tempArr[1]);
			tempMap.addParameter("mbUserNum", tempArr[2]);
			tempMap.addParameter("cutConfigType", tempArr[3]);
			tempMap.addParameter("serverSeq", tempArr[4]);
//			System.out.println(e.getKey()+"\t:"+e.getValue());
			sortComList.add(tempMap);
		}
		
//		System.out.println("=====================================2");
		for (Map.Entry<String, Double> e:sortedMap2.entrySet()) {
			ResultDataMap tempMap = new ResultDataMap();
			String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
			tempMap.addParameter("mbNum", tempArr[0]);
			tempMap.addParameter("adminIdx", tempArr[1]);
			tempMap.addParameter("mbUserNum", tempArr[2]);
			tempMap.addParameter("cutConfigType", tempArr[3]);
			tempMap.addParameter("serverSeq", tempArr[4]);
//			System.out.println(e.getKey()+"\t:"+e.getValue());
			sortComList.add(tempMap);
		}
		
		return sortComList;
    }
   
    public static TreeMap<String, Double> sortMapByValue(HashMap<String, Double> map){
		Comparator<String> comparator = new ValueComparator(map);
		//TreeMap is a map sorted by its keys. 
		//The comparator is used to sort the TreeMap by keys. 
		TreeMap<String, Double> result = new TreeMap<String, Double>(comparator);
		result.putAll(map);
		return result;
	}
    
    static int making_number(){
        Set<Integer>set = new HashSet<Integer>();
        
        while(set.size() != 1){
            set.add((int)(Math.random() * 1364 + 1));
        }
        
        // 정렬
        List<Integer> list = new ArrayList<Integer>(set);
        Collections.sort(list);
         
        return list.get(0);
    }

	public void runAutoPriceForRange() {
		LocalDate start = LocalDate.of(2025, 2, 13);
		LocalDate end = LocalDate.of(2025, 6, 10);

		while (!start.isAfter(end)) {
			Calendar calendar = Calendar.getInstance();
			calendar.set(start.getYear(), start.getMonthValue() - 1, start.getDayOfMonth());

			ParamMap paramMap = new ParamMap();
			paramMap.setParameter("selectDt", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
			paramMap.setParameter("selectDt2", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
			paramMap.setParameter("testType", "real"); // 실제 데이터 반영
			paramMap.setParameter("testdebug", "");
			paramMap.setParameter("debug", "");
			paramMap.setParameter("searchTime", "CloseBidTime");
			paramMap.setParameter("dayRun", 0);
			paramMap.setParameter("testdual", "");

			// 로그 찍기
//			logger.info("[수동실행] autoPrice for date: " + paramMap.getParameter("selectDt"));

			try {
				// 기존 로직과 동일하게 실행
				myBoxJobService.runPriceAll(paramMap, "R");
			} catch (Exception e) {
//				logger.error("autoPrice 실행 중 오류: " + e.getMessage(), e);
			}

			// 다음 날로 증가
			start = start.plusDays(1);
		}

//		logger.info("빈 기간 동안 autoPrice 실행 완료.");
	}


}

class ValueComparator implements Comparator<String>{
	 
	HashMap<String, Double> map = new HashMap<String, Double>();
 
	public ValueComparator(HashMap<String, Double> map){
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
