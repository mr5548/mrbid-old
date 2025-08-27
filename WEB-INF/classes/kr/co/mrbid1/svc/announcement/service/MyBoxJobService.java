package kr.co.mrbid1.svc.announcement.service;

import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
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

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.analysis.service.FutureAnalysisService;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

import com.sun.jmx.snmp.Timestamp;

@Service("myBoxJobService")
public class MyBoxJobService extends MrbidAbstractService {

	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	@Resource(name = "announcementService")
	private AnnouncementService announcementService; //복수예가 조회로 추가함.2016-09-05
	
	@Resource(name = "futureAnalysisService")
	private FutureAnalysisService futureAnalysisService; //예가 추첨빈도 조회. 2017-10-10
	
	public static String debug = ""; //테스트용
	public static String testdual = "Y"; //다중 테스트 'Y'(기본값:Y) 시작 (2018-12-31)
	public static String testdebug = ""; //다중 테스트 디버깅(개찰완료 체크 안하도록 함,기본값:"")
	public static int allNoticeSum = 0; //검색공고수All
	public static int noticeSum = 0; //공고수
	public static int compSum = 0; //업체수
	public static int resultSum = 0; //성공건수
	public static int errorSum = 0; //오류건수
	
	ResultDataList allPriceCaseList = new ResultDataList();
	ResultDataList allPriceCaseList2 = new ResultDataList();
	
	ResultDataList allPlusPriceCaseList = new ResultDataList();
	ResultDataList allPlusPriceCaseList2 = new ResultDataList();
	ResultDataList allMinusPriceCaseList = new ResultDataList();
	ResultDataList allMinusPriceCaseList2 = new ResultDataList();
	
	ResultDataList allPlusAN1CaseList = new ResultDataList(); //조달청 통계, (+) 우선순위
	ResultDataList allPlusAN1CaseList2 = new ResultDataList(); //조달청 통계, (+) 우선순위, 10억 이상
	ResultDataList allMinusAN2CaseList = new ResultDataList(); //행정안전부 통계, (-) 우선순위
	ResultDataList allMinusAN2CaseList2 = new ResultDataList(); //행정안전부 통계, (-) 우선순위, 10억 이상
	
	/**
	 * (공통)알파원 신규 > 낙찰사정율 count 
	 * 2019.07.24 
	 * @param paramMap
	 * @param testType
	 */
	public void allPriceCase(){
		//-값 우선순위 교차사용 먼저 사용함
		ParamMap allMap = new ParamMap();
		allMap.setParameter("largeYn","N");
		//allMap.setParameter("sortStr","desc");
		allPriceCaseList = announcementService.getAutoResultA1(allMap);
		
		//알파원신규 추정금액 10억이상
		allMap.setParameter("largeYn","Y");
		allPriceCaseList2 = announcementService.getAutoResultA1(allMap);
		
		//알파원(-) AOM
		allMap.setParameter("runcaseCodeCheck","AOM");
		allMap.setParameter("largeYn","N");
		allMinusPriceCaseList = announcementService.getAutoResultA1(allMap);
		
		//알파원신규 추정금액 10억이상 낙찰사정율 count (-)
		allMap.setParameter("largeYn","Y");
		allMinusPriceCaseList2 = announcementService.getAutoResultA1(allMap);
		
		//알파원(+) AOP
		allMap.setParameter("runcaseCodeCheck","AOP");
		allMap.setParameter("largeYn","N");
		allPlusPriceCaseList = announcementService.getAutoResultA1(allMap);
		
		//알파원신규 추정금액 10억이상 낙찰사정율 count (+)
		allMap.setParameter("largeYn","Y");
		allPlusPriceCaseList2 = announcementService.getAutoResultA1(allMap);
	}
	
	/**
	 * (공고기관 2개기준)알파원 신규 > 낙찰사정율 count 
	 * 2019.10.14
	 * @param paramMap
	 * @param testType
	 */
	public void allPriceCaseA3(){
		ParamMap allMap = new ParamMap();
		
		//조달청 낙찰사정율 count (+)
		allMap.setParameter("noticeOrgan","1");
		allMap.setParameter("largeYn","N");
		allPlusAN1CaseList = announcementService.getAutoResultA1Code(allMap);
		
		//조달청 10억이상 낙찰사정율 count (+)
		allMap.setParameter("largeYn","Y");
		allPlusAN1CaseList2 = announcementService.getAutoResultA1Code(allMap);
		
		//행정안전부 낙찰사정율 count (-)
		allMap.setParameter("noticeOrgan","2");
		allMap.setParameter("largeYn","N");
		allMinusAN2CaseList = announcementService.getAutoResultA1Code(allMap);
		
		//행정안전부 10억이상 낙찰사정율 count (-)
		allMap.setParameter("largeYn","Y");
		allMinusAN2CaseList2 = announcementService.getAutoResultA1Code(allMap);	
	}
	
	/**
	 * 분석관 선택 방법 적용
	 * 2019.1.2
	 * 2019.2.19 오후 4시30분 부터 사용함
	 * 2019.4.17 웹에서 사용 추가
	 * @param paramMap
	 * @param testType
	 * AO-알파원(-) AOP-알파원(+) AB-알파비 , A3(알파원v3), BPN(알파비-주력 기본관내,2022-04-05), L5(고액세이버, 2022-08-04)
	 * CN-최다낙찰업체 (2022.1.25)
	 * A1-예가통계(개선, 2023.03.03)
	 */
	public void runPriceAll(ParamMap paramMap, String testType){
		logger.info("********************************************************************************");
		logger.info("runPriceAll 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		Calendar calendar2 = Calendar.getInstance();
		testdual = paramMap.getParameter("testdual");
		if(paramMap.getParameter("debug")!=null) {
			debug = paramMap.getParameter("debug");
		}else{
			paramMap.setParameter("debug",debug);
		}
		
		paramMap.setParameter("testdebug",testdebug);
		
		//웹에서 실행되는 경우 필수값:searchAdminIdx,searchNumber
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		allNoticeSum =  announcementList.size();
		
		//알파원신규 > 낙찰사정율 count
		allPriceCase();
		allPriceCaseA3();
		
		paramMap.setParameter("selectDt", DateFormatUtils.format(calendar2, Constants.DATE_FORMAT));
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				String NoticeOrgan = tempNotice.getString("noticeOrgan");
				String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
				
				//7,12 발주처 실행안함
//				if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
//					//System.out.println(tempNotice.getString("noticeOrgan"));
//					continue;
//				}
				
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
								paramMap.setParameter("runcaseCodeCheck",runcaseCodeCheck);
								
								if(runcaseCodeCheck.equals("AO")||runcaseCodeCheck.equals("AOP")||runcaseCodeCheck.equals("AOM")){
									//알파원
									runPrePriceA2(paramMap,testType);
								}else if(runcaseCodeCheck.equals("A3")){
									//알파원V3-사용중지
									runPrePriceA3(paramMap,testType);
								}else if(runcaseCodeCheck.equals("CN")){
									//최다낙찰
									runPriceCN(paramMap,testType);
								}else if(runcaseCodeCheck.equals("L5")){
									//고액세이버
									runPriceL5(paramMap,testType);
								}else if(runcaseCodeCheck.equals("A1")){
									//예가통계(개선)
									runPrePriceA1V2(paramMap, testType);
								}else{
									//알파비
									runPriceV2(paramMap,testType);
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
		return;
	}
	
	/**
	 * 알파원 - 비드컨트롤 전용
	 * 모든 발주처 예가 통계 사용
	 * TPrePrice_alpha1 : 기본 통계 데이터 (S1-발주처,지역,면허/S2-발주처,지역/S3-발주처,면허/S4-발주처)
	 * 예외처리 사정율 적용함
	 * 금액 차감은 안함(2018-05-03,사장님)
	 * runPrePriceA1-> runPrePriceA1V2 이름변경
	 * 2023.2.1 김지현과장 개선
	 * @param paramMap
	 * @param testType
	 */
	public void runPrePriceA1V2(ParamMap paramMap, String testType){
		logger.info("runPrePriceA1V2 시작 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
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
			Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
			Double costPrice = tempNotice.getDouble("costPrice"); //순공사원가
			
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
			
			//다중 테스트 추가(2023-03-08)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","A1");
			
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//가격조정 확인
			int minus=0,plus=0;
						
			//2)예가 15개 공고번호 기준으로 이력 확인
			//Boolean isDuplication = analysisMngService.isDuplicationNoticePrice(paramMap);
			Boolean isDuplication = analysisMngService.isDuplicationNoticePriceV2(paramMap);
			
			//2-1)등록된 예가 15개 있으면...재사용
			if(isDuplication){
				//공고번호로 예가 15개 입력 완료된 경우, 조회값으로 예가 재사용
				ResultDataMap tempPrePrice = announcementService.getPrePriceA1V2(paramMap);
		        for (int i = 1; i <= 15; i++) {
					if (tempPrePrice != null && (tempPrePrice.get("price" + i) != null)) {
						previewPrice.add(tempPrePrice.getDouble("price" + i));
						previewRateList.add(tempPrePrice.getDouble("percentage" + i));
					}
		        }
			}else{
				//예가 없으면 사용안함
				continue;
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
							
							String mbPercent = tempPrice.getString("previewRate");
							Long mbPrice = (Long) tempPrice.get("previewPrice");
							updateParamMap.put("costPriceYn", "N");
							
							//A값 확인후 산식 적용
							if(aPrice>0){
								Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
								Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
								
								mbPercent = String.valueOf(mbAPercent);
								mbPrice = Math.round(mbAPrice);
								
								updateParamMap.put("mbPriceTmp", Math.round(mbAPrice));
							}
							
							//순공사원가 산식 적용
							if(costPrice>0){
								Double mbCostPrice = ((costPrice * (Double.parseDouble(mbPercent) * 0.01))  * 0.98);
								Double mbCostPercent = ((mbCostPrice/costPrice)/0.98)*100;
								
								updateParamMap.put("costPriceTmp", Math.round(mbCostPrice));
								
								//분석금액 비교(큰값사용)
								if(mbCostPrice>mbPrice){
									mbPercent = String.valueOf(mbCostPercent);
									mbPrice = Math.round(mbCostPrice);
									updateParamMap.put("costPriceYn", "Y");
								}
							}
							
							Long mbOrgPrice = mbPrice;
							
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loopif :
								if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
									//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
									//+- 0.05 확인,2018-5-9
									//+- 0.1, 2019-9-25 사장님 요청
									float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.1);
									float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.1);
									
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
								if("N".equals(updateParamMap.getString("costPriceYn"))){
									//기초금액 3천만원 이상만 금액 조정,2018-7-4
									if(minus>0 && basePrice>30000000){
										Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0){
											tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
										if(inputMap.getDouble("base1")<=tempRate){
											mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
										}
									}else if(plus>0){
										Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0){
											tempRate = ((((mbPrice+plus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
										if(inputMap.getDouble("base2")>=tempRate){
											mbPrice = mbPrice+plus;
										}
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
						logger.info("runPrePriceA1V2 - (Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
						
						Calendar calendar = Calendar.getInstance();
						updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						try {
							if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
								if(testType.equals("R")){
									//BP_mybox_auto_hst
									analysisMngService.updateMyBoxVipReal(updateParamMap);
									analysisMngService.updateMyBoxVip(updateParamMap);
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									
									//순공사원가 분석금액 사용
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										updateParamMap.setParameter("keyBaseTable",inputMap.getString("keyBaseTable"));
										analysisMngService.updateMyboxPrice(updateParamMap);
										analysisMngService.updateMyboxPriceTest(updateParamMap);
										inputMap.put("costPriceYn", "Y");
									}
								}else{
									if(testdual.equals("Y")){
										analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									}else{
										analysisMngService.updateMyBoxVip(updateParamMap);
									}
									
									//순공사원가 분석금액 사용,2020-06-22
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										updateParamMap.setParameter("keyBaseTable",inputMap.getString("keyBaseTable"));
										analysisMngService.updateMyboxPriceTest(updateParamMap);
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
				
				//순공사원가 분석금액 확인(사용업체 있으면 공고정보에 등록)
				if("Y".equals(inputMap.getString("costPriceYn"))){
					Integer costCnt = analysisMngService.isCostPrice(inputMap); 
					
					if(costCnt>0){
						inputMap.setParameter("costPrice_yn","Y");
						mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
					}else{
						inputMap.setParameter("costPrice_yn","N");
						mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
					}
				}
				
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
		logger.info("runPrePriceA1V2 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
	}
	
	/**
	 * 알파원(현이사님) - 비드컨트롤 전용 Ver.2
	 * 분석공고>나라장터 공고 통계 활용
	 * +(AOP),-(AOM) 값 관리자 설정 조건 적용 - 2019.07.15
	 * 순공사원가 산식 적용 - 2020.06.23
	 * @param paramMap
	 * @param testType
	 */
	public void runPrePriceA2(ParamMap paramMap, String testType){
		logger.info("runPrePriceA2 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		testdual = paramMap.getString("testdual");
		debug = paramMap.getString("debug");
		
		//2018-10-31 미래,비드 테스트 진행
		//paramMap.setParameter("serverSeq","4"); 
		//paramMap.setParameter("debug","Y"); //전체테스트용으로 사용할때 개찰완료 확인 안하도록함
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		ResultDataList tempPriceCaseList = new ResultDataList();
		ResultDataList tempPriceCaseList2 = new ResultDataList();
		
		//관리자 방법선택인 경우는 조회된 정보 사용,속도 개선(2019-02-19)
		/*if(paramMap.getParameter("searchAdminIdx") != null){
			tempPriceCaseList.addAll(allPriceCaseList);
			tempPriceCaseList2.addAll(allPriceCaseList2);
		}else{
			//5-1) 분석공고 > 낙찰사정율 count
			//tempPriceCaseList = announcementService.getAnalysisAdminResultAllA1(paramMap);
			if("AOP".equals(paramMap.getParameter("runcaseCodeCheck"))){
				//+값 사용하려면
				paramMap.setParameter("sortStr","desc");
			}
			
			paramMap.setParameter("largeYn","N");
			tempPriceCaseList = announcementService.getAutoResultA1(paramMap);
			
			//추정금액 10억이상 낙찰사정율 count (2018-12-03)
			paramMap.setParameter("largeYn","Y");
			
			//tempPriceCaseList2 = announcementService.getAnalysisAdminResultAllA1(paramMap);
			tempPriceCaseList2 = announcementService.getAutoResultA1(paramMap);
		}*/
		
		if(testType.equals("T")){
			//알파원신규 > 낙찰사정율 count
			allPriceCase();
		}
		
		if("AOP".equals(paramMap.getParameter("runcaseCodeCheck"))){
			//+값 사용하려면
			tempPriceCaseList.addAll(allPlusPriceCaseList);
			tempPriceCaseList2.addAll(allPlusPriceCaseList2);
		}else if("AOM".equals(paramMap.getParameter("runcaseCodeCheck"))){
			//-값 사용하려면
			tempPriceCaseList.addAll(allMinusPriceCaseList);
			tempPriceCaseList2.addAll(allMinusPriceCaseList2);
		}else{
			//기존 -우선순위 교차값
			tempPriceCaseList.addAll(allPriceCaseList);
			tempPriceCaseList2.addAll(allPriceCaseList2);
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
			
			//7,12 발주처 실행안함
			/*if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
//				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}*/
			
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
			Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
			Double costPrice = tempNotice.getDouble("costPrice"); //순공사원가
			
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
			inputMap.setParameter("aPrice",aPrice);
			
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
			/*if(100000000<=tempNotice.getDouble("assumPrice")){
				plus=7000;
			}else{
				plus=2000;
			}*/
			
			//2019-03-22 금액 조정 추가
			//2019-04-09 금액 조정 안함
			/*if(100000000<=tempNotice.getDouble("assumPrice") && 300000000>tempNotice.getDouble("assumPrice")){
				plus=5000;
			}else if(300000000<=tempNotice.getDouble("assumPrice") && 500000000>tempNotice.getDouble("assumPrice")){
				plus=10000;
			}else if(500000000<=tempNotice.getDouble("assumPrice") && 1000000000>tempNotice.getDouble("assumPrice")){
				plus=20000;
			}
			
			if(tempNotice.getString("localName").trim().equals("경기")){
				plus=0;
			}*/
			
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
							updateParamMap.put("costPriceYn", "N");
							
							//A값 확인후 산식 적용
							if(aPrice>0){
								Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
								Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
								
								mbPercent = String.valueOf(mbAPercent);
								mbPrice = Math.round(mbAPrice);
								
								updateParamMap.put("mbPriceTmp", Math.round(mbAPrice));
							}
							
							//순공사원가 산식 적용
							if(costPrice>0){
								Double mbCostPrice = ((costPrice * (Double.parseDouble(mbPercent) * 0.01))  * 0.98);
								Double mbCostPercent = ((mbCostPrice/costPrice)/0.98)*100;
								
								updateParamMap.put("costPriceTmp", Math.round(mbCostPrice));
								
								//분석금액 비교(큰값사용)
								if(mbCostPrice>mbPrice){
									mbPercent = String.valueOf(mbCostPercent);
									mbPrice = Math.round(mbCostPrice);
									updateParamMap.put("costPriceYn", "Y");
								}
							}
							
							Long mbOrgPrice = mbPrice;
							
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loopif :
								if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
									//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
									//+- 0.05 확인,2018-5-9
									//+- 0.1, 2019-9-25 사장님 요청
									float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.1);
									float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.1);
									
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
								if("N".equals(updateParamMap.getString("costPriceYn"))){
									//기초금액 3천만원 이상만 금액 조정,2018-7-4
									if(minus>0 && basePrice>30000000){
										Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0){
											tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
										if(inputMap.getDouble("base1")<=tempRate){
											mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
										}
									}else if(plus>0){
										Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0){
											tempRate = ((((mbPrice+plus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
										if(inputMap.getDouble("base2")>=tempRate){
											mbPrice = mbPrice+plus;
										}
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
						logger.info("runPrePriceA2 - (Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
						
						Calendar calendar = Calendar.getInstance();
						updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						try {
							if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
								if(testType.equals("R")){
									//BP_mybox_auto_hst
									analysisMngService.updateMyBoxVipReal(updateParamMap);
									analysisMngService.updateMyBoxVip(updateParamMap);
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									
									//순공사원가 분석금액 사용
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										updateParamMap.setParameter("keyBaseTable",inputMap.getString("keyBaseTable"));
										analysisMngService.updateMyboxPrice(updateParamMap);
										analysisMngService.updateMyboxPriceTest(updateParamMap);
										inputMap.put("costPriceYn", "Y");
									}
								}else{
									if(testdual.equals("Y")){
										analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									}else{
										analysisMngService.updateMyBoxVip(updateParamMap);
									}
									
									//순공사원가 분석금액 사용,2020-06-22
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										updateParamMap.setParameter("keyBaseTable",inputMap.getString("keyBaseTable"));
										analysisMngService.updateMyboxPriceTest(updateParamMap);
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
				
				//순공사원가 분석금액 확인(사용업체 있으면 공고정보에 등록)
				if("Y".equals(inputMap.getString("costPriceYn"))){
					Integer costCnt = analysisMngService.isCostPrice(inputMap); 
					
					if(costCnt>0){
						inputMap.setParameter("costPrice_yn","Y");
						mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
					}else{
						inputMap.setParameter("costPrice_yn","N");
						mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
					}
				}
				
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
		
		return;
	}
	
	/**
	 * 2022.01.25
	 * 최다낙찰업체 기준 - 2건이상
	 * 공고기관, 사정율 범위 값 확인
	 * @param paramMap
	 * @param testType
	 */
	public void runPriceCN(ParamMap paramMap, String testType){
		logger.info("runPrePriceCN 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		testdual = paramMap.getString("testdual");
		debug = paramMap.getString("debug");
				
		//paramMap.setParameter("debug","Y"); //전체테스트용으로 사용할때 개찰완료 확인 안하도록함
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
		  try {
			    String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
				//리얼 검수있는 공고만 확인
				if(testType.equals("R")){
					if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
							continue;
					}
				}
			
				Double basePrice = tempNotice.getDouble("basePrice");
				Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
				Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
				Double costPrice = tempNotice.getDouble("costPrice"); //순공사원가
			
				ParamMap inputMap = new ParamMap();
				inputMap.setParameter("base1",tempNotice.getDouble("perLowLimit"));
				inputMap.setParameter("base2",tempNotice.getDouble("perHighLimit"));
				
				inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
				inputMap.setParameter("serverSeq",paramMap.getString("serverSeq"));
				inputMap.setParameter("case_code","CN");
				inputMap.setParameter("aPrice",aPrice);
			
				//다중 테스트 추가(2018-12-14)
				inputMap.setParameter("testdual",testdual);
				inputMap.setParameter("testCasecode","CN");
				String licenseCodes = tempNotice.getString("licenseCode");
				ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
				//등록할 업체 없으면 종료..
				if(sortComList.size()==0){
					continue;
				}
			
				//가격조정 확인
				int minus=0,plus=0;
				
				ParamMap resultMap = new ParamMap(); //등록결과 저장용
				int resultCnt =0, errorCnt=0;
				
				inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
				inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
				
				//공고 사정율 검색조건으로 전달
				inputMap.setParameter("NoticeOrgan",tempNotice.getString("noticeOrgan")); //공고기관
				
				//5)알파원 자동금액 정렬
				ResultDataList tempPriceList = new ResultDataList(); 
				
				//지역별 낙찰 업체 번호
				inputMap.setParameter("localName",tempNotice.getString("localName"));
				ResultDataMap companyMap = analysisMngService.getCompanyResultListNew1(inputMap);
				inputMap.setParameter("numberStr",companyMap.getString("numberStr"));
				
				//소수점 2번째
				ResultDataMap rateMap = analysisMngService.getCompanyResultListNew2(inputMap);
				inputMap.setParameter("rateStr",rateMap.getString("rateStr"));
				
				//제시금액( 6개월전 부터 검색,2022-03-28)
				//tempPriceList.addAll(analysisMngService.getCompanyResultList(inputMap));
				tempPriceList.addAll(analysisMngService.getCompanyResultListNew3(inputMap));
				
				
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
							
							String mbPercent = tempPrice.getString("resultRate");
							Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
							updateParamMap.put("costPriceYn", "N");
							
							//A값 확인후 산식 적용
							if(aPrice>0){
								Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
								Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
							
								mbPercent = String.valueOf(mbAPercent);
								mbPrice = Math.round(mbAPrice);
								updateParamMap.put("mbPriceTmp", Math.round(mbAPrice));
							}
							
							//순공사원가 산식 적용
							if(costPrice>0){
								Double mbCostPrice = ((costPrice * (Double.parseDouble(mbPercent) * 0.01))  * 0.98);
								Double mbCostPercent = ((mbCostPrice/costPrice)/0.98)*100;
								
								updateParamMap.put("costPriceTmp", Math.round(mbCostPrice));
								
								//분석금액 비교(큰값사용)
								if(mbCostPrice>mbPrice){
									mbPercent = String.valueOf(mbCostPercent);
									mbPrice = Math.round(mbCostPrice);
									updateParamMap.put("costPriceYn", "Y");
								}
							}
							
							Long mbOrgPrice = mbPrice;
							
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loopif :
								if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
									//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
									//+- 0.05 확인,2018-5-9
									//+- 0.1, 2019-9-25 사장님 요청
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
							
							//디버깅...
							if(overlap.equals("N")){
								System.out.println(mbPrice);
							}
							
							if(overlap.equals("N") && mbPrice > 0){
								if("N".equals(updateParamMap.getString("costPriceYn"))){
									//기초금액 3천만원 이상만 금액 조정,2018-7-4
									if(minus>0 && basePrice>30000000){
										Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0){
											tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
										if(inputMap.getDouble("base1")<=tempRate){
											mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
										}
									}else if(plus>0){
										Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0 && "N".equals(updateParamMap.getString("costPriceYn"))){
											tempRate = ((((mbPrice+plus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
										if(inputMap.getDouble("base2")>=tempRate){
											mbPrice = mbPrice+plus;
										}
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
								updateParamMap.put("vip_detail", tempPrice.getString("companyNumber")); //선점 상세정보
								updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
								
								break;
							}
						}//end for
					}//end if(tempPriceList)
					
					// *** 자동 등록 처리 ***
					if(debug.equals("")){
						logger.info("runPrePriceCN - (Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
						
						Calendar calendar = Calendar.getInstance();
						updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						try {
							if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
								if(testType.equals("R")){
									//BP_mybox_auto_hst
									analysisMngService.updateMyBoxVipReal(updateParamMap);
									analysisMngService.updateMyBoxVip(updateParamMap);
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트
									
									//순공사원가 분석금액 사용
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										analysisMngService.updateMyboxPrice(updateParamMap);
										analysisMngService.updateMyboxPriceTest(updateParamMap);
										inputMap.put("costPriceYn", "Y");
									}
								}else{
									if(testdual.equals("Y")){
										analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트
									}else{
										analysisMngService.updateMyBoxVip(updateParamMap);
									}
									
									//순공사원가 분석금액 사용
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										analysisMngService.updateMyboxPriceTest(updateParamMap);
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
				
				if(debug.equals("")){
					//순공사원가 분석금액 확인(사용업체 있으면 공고정보에 등록)
					if("Y".equals(inputMap.getString("costPriceYn"))){
						Integer costCnt = analysisMngService.isCostPrice(inputMap); 
						
						if(costCnt>0){
							inputMap.setParameter("costPrice_yn","Y");
							mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
						}else{
							inputMap.setParameter("costPrice_yn","N");
							mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
						}
					}
					
					resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
					resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
					resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
					resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
					resultMap.setParameter("compCnt",sortComList.size()); //업체수
					resultMap.setParameter("resultCnt",resultCnt); //성공건수
					resultMap.setParameter("errorCnt",errorCnt); //오류건수
					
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
				
			} catch (Exception e) {
				// TODO: handle exception
			}
		}//end for(공고조회)
		
		logger.info("처리대상 공고수 : "+allNoticeSum+" 공고수 : "+noticeSum+" 업체수 : "+compSum+" 성공건수 : "+resultSum+" 오류건수 : "+errorSum);
		logger.info("runPrePriceCN 종료 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
		
		return;
	}
	
	/**
	 * 세이버 고액현황기준 - 자동금액(김지현과장 방법)
	 * 2022.07.28
	 * @param paramMap
	 * @param testType
	 */
	public void runPriceL5Test(ParamMap paramMap, String testType){
		Calendar calendar = Calendar.getInstance();
		paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		calendar.add(Calendar.MONTH,-12);
		paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		for(ResultDataMap tempNotice : announcementList){
			String lname = tempNotice.getString("saberLicense");
			String local1 = tempNotice.getString("saberLocal");
			String saberOrg = tempNotice.getString("saberOrg");
			
			//대표정보 필수
			if(StringUtils.isNotBlank(lname) && StringUtils.isNotBlank(local1) && StringUtils.isNotBlank(saberOrg)){
				paramMap.setParameter("lname",lname);
				paramMap.setParameter("local1",local1);
				paramMap.setParameter("saberOrg",saberOrg);
				
				ResultDataList tempPriceList = analysisMngService.getNakchalDayList5Auto(paramMap);
				List<Double> previewRateList = new ArrayList<Double>();
				
				for(ResultDataMap tempPrice: tempPriceList){
					String[] base = (tempPrice.getString("base")).split("\\|");
					String[] baseList1 = (tempPrice.getString("baseList1")).split("\\|");
					
					for (int i = 0; i < base.length; i++) {
						Double sumPrice = (double) 0;
						Double avgLen = (double) 0;
						for (int j = 0; j < baseList1.length; j++) {
							DecimalFormat form = new DecimalFormat("#.##");
							BigDecimal data = new BigDecimal(Double.parseDouble(baseList1[j]));    
							data = data.setScale(2, BigDecimal.ROUND_DOWN);
							
							if(base[i].equals(form.format(data))){
								avgLen++;
								sumPrice += Double.parseDouble(baseList1[j]);
							}
						}
						
						previewRateList.add(sumPrice/avgLen);
					}
				}//금액 for end
			}
			
		}//공고 for end
		
		
	}
	
	public void runPriceL5(ParamMap paramMap, String testType){
		logger.info("runPriceL5 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		testdual = paramMap.getString("testdual");
		debug = paramMap.getString("debug");
		
		Calendar calendar = Calendar.getInstance();
		paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		calendar.add(Calendar.MONTH,-12);
		paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
		  try {
			  	String lname = tempNotice.getString("saberLicense");
				String local1 = tempNotice.getString("saberLocal");
				String saberOrg = tempNotice.getString("saberOrg");
				
				//대표정보 필수
				if(StringUtils.isNotBlank(lname) && StringUtils.isNotBlank(local1) && StringUtils.isNotBlank(saberOrg)){
				    String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
				
					//리얼 검수있는 공고만 확인
					if(testType.equals("R")){
						if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
								continue;
						}
					}
				
					Double basePrice = tempNotice.getDouble("basePrice");
					Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
					Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
					Double costPrice = tempNotice.getDouble("costPrice"); //순공사원가
			
					ParamMap inputMap = new ParamMap();
					inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
					inputMap.setParameter("serverSeq",paramMap.getString("serverSeq"));
					inputMap.setParameter("case_code","L5");
					inputMap.setParameter("aPrice",aPrice);
				
					//다중 테스트 추가(2018-12-14)
					inputMap.setParameter("testdual",testdual);
					inputMap.setParameter("testCasecode","L5");
					String licenseCodes = tempNotice.getString("licenseCode");
					ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);	
			
					//등록할 업체 없으면 종료..
					if(sortComList.size()==0){
						continue;
					}
				
					//가격조정 확인
					int minus=0,plus=0;
				
					ParamMap resultMap = new ParamMap(); //등록결과 저장용
					int resultCnt =0, errorCnt=0;
					
					//세이버 고액 사정율 확인
					ResultDataList tempPriceList = new ResultDataList(); //최종 산출 사정율
					paramMap.setParameter("lname",lname);
					paramMap.setParameter("local1",local1);
					paramMap.setParameter("saberOrg",saberOrg);
					
					ResultDataList tempPriceList2 = analysisMngService.getNakchalDayList5Auto(paramMap);
				
					for(ResultDataMap tempPrice: tempPriceList2){
						String[] base = (tempPrice.getString("base")).split("\\|");
						String[] baseList1 = (tempPrice.getString("baseList1")).split("\\|");
						
						for (int i = 0; i < base.length; i++) {
							Double sumPrice = (double) 0;
							Double avgLen = (double) 0;
							for (int j = 0; j < baseList1.length; j++) {
								DecimalFormat form = new DecimalFormat("#.##");
								BigDecimal data = new BigDecimal(Double.parseDouble(baseList1[j]));    
								data = data.setScale(2, BigDecimal.ROUND_DOWN);
								
								if(base[i].equals(form.format(data))){
									avgLen++;
									sumPrice += Double.parseDouble(baseList1[j]);
								}
							}
							
							tempPrice.put("resultRate", String.format("%.4f", sumPrice/avgLen));
							tempPriceList.add(tempPrice);
							
						}
					}//금액 for end
				
					//업체별로 자동금액 확인해서 중복안되도록 저장 처리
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
								
								String mbPercent = tempPrice.getString("resultRate");
								Long mbPrice = (long) (basePrice*noticeLowLimit*0.01*Float.parseFloat(mbPercent)*0.01);
								updateParamMap.put("costPriceYn", "N");
								
								//A값 확인후 산식 적용
								if(aPrice>0){
									Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
									Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
								
									mbPercent = String.valueOf(mbAPercent);
									mbPrice = Math.round(mbAPrice);
									updateParamMap.put("mbPriceTmp", Math.round(mbAPrice));
								}
								
								//순공사원가 산식 적용
								if(costPrice>0){
									Double mbCostPrice = ((costPrice * (Double.parseDouble(mbPercent) * 0.01))  * 0.98);
									Double mbCostPercent = ((mbCostPrice/costPrice)/0.98)*100;
									
									updateParamMap.put("costPriceTmp", Math.round(mbCostPrice));
									
									//분석금액 비교(큰값사용)
									if(mbCostPrice>mbPrice){
										mbPercent = String.valueOf(mbCostPercent);
										mbPrice = Math.round(mbCostPrice);
										updateParamMap.put("costPriceYn", "Y");
									}
								}
								
								Long mbOrgPrice = mbPrice;
								
								String overlap="N";//중복확인(중복되면 Y 로 변경)
								
								loopif :
									if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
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
								
								//디버깅...
								if(overlap.equals("N")){
									System.out.println(mbPrice);
								}
								
								if(overlap.equals("N") && mbPrice > 0){
									if("N".equals(updateParamMap.getString("costPriceYn"))){
										//기초금액 3천만원 이상만 금액 조정,2018-7-4
										if(minus>0 && basePrice>30000000){
											Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
											
											//A값 확인후 산식 적용
											if(aPrice>0){
												tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
											}
											
											//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
											if(inputMap.getDouble("base1")<=tempRate){
												mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
											}
										}else if(plus>0){
											Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
											
											//A값 확인후 산식 적용
											if(aPrice>0 && "N".equals(updateParamMap.getString("costPriceYn"))){
												tempRate = ((((mbPrice+plus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
											}
											
											//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
											if(inputMap.getDouble("base2")>=tempRate){
												mbPrice = mbPrice+plus;
											}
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
									updateParamMap.put("vip_detail", tempPrice.getString("companyNumber")); //선점 상세정보
									updateParamMap.put("close_bid_time", inputMap.getString("searchDate")); //다중 테스트 에서 사용
									
									break;
								}
							}//end for
						}//end if(tempPriceList)
						
						// *** 자동 등록 처리 ***
						if(debug.equals("")){
							logger.info("runPriceL5 - (Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
							
							calendar = Calendar.getInstance();
							updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
							
							try {
								if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
									if(testType.equals("R")){
										//BP_mybox_auto_hst
										analysisMngService.updateMyBoxVipReal(updateParamMap);
										analysisMngService.updateMyBoxVip(updateParamMap);
										analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트
										
										//순공사원가 분석금액 사용
										if((updateParamMap.getString("costPriceYn")).equals("Y")){
											analysisMngService.updateMyboxPrice(updateParamMap);
											analysisMngService.updateMyboxPriceTest(updateParamMap);
											inputMap.put("costPriceYn", "Y");
										}
									}else{
										if(testdual.equals("Y")){
											analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트
										}else{
											analysisMngService.updateMyBoxVip(updateParamMap);
										}
										
										//순공사원가 분석금액 사용
										if((updateParamMap.getString("costPriceYn")).equals("Y")){
											analysisMngService.updateMyboxPriceTest(updateParamMap);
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
					
					//순공사원가 분석금액 확인(사용업체 있으면 공고정보에 등록)
					if("Y".equals(inputMap.getString("costPriceYn"))){
						Integer costCnt = analysisMngService.isCostPrice(inputMap); 
						
						if(costCnt>0){
							inputMap.setParameter("costPrice_yn","Y");
							mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
						}else{
							inputMap.setParameter("costPrice_yn","N");
							mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
						}
					}
					
					resultMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber")); //공고번호
					resultMap.setParameter("noticeChasu",tempNotice.getString("noticeChasu")); //공고차수 
					resultMap.setParameter("noticeName",tempNotice.getString("noticeName")); //공고명
					resultMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable")); //공고PK
					resultMap.setParameter("compCnt",sortComList.size()); //업체수
					resultMap.setParameter("resultCnt",resultCnt); //성공건수
					resultMap.setParameter("errorCnt",errorCnt); //오류건수
					
					if(debug.equals("")){
						if(testType.equals("T")){
							calendar = Calendar.getInstance();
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
			  	}//대표값 if end
			} catch (Exception e) {
				// TODO: handle exception
			}
		}//end for(공고조회)
		
		logger.info("처리대상 공고수 : "+allNoticeSum+" 공고수 : "+noticeSum+" 업체수 : "+compSum+" 성공건수 : "+resultSum+" 오류건수 : "+errorSum);
		logger.info("runPriceL5 종료 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
		
		return;
	}
	
	/**
	 * 2019-10-04
	 * 알파원ver.3(case_code:A3)
	 * 1)조달청,행정안전부 공고별로 통계처리
	 * 2)행정안전부 (-) 우선순위로 사용
	 * 3)이외 모든 공고는 (+) 우선순위로 사용
	 * 순공사원가 산식 적용 - 2020.06.23
	 * @param paramMap
	 * @param testType
	 */
	public void runPrePriceA3(ParamMap paramMap, String testType){
		logger.info("runPrePriceA3 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		testdual = paramMap.getString("testdual");
		debug = paramMap.getString("debug");
				
		//paramMap.setParameter("debug","Y"); //전체테스트용으로 사용할때 개찰완료 확인 안하도록함
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap);
		
		ResultDataList tempPriceCaseList = new ResultDataList();
		ResultDataList tempPriceCaseList2 = new ResultDataList();
						
		if(testType.equals("T")){
			//알파원신규 > 낙찰사정율 count
			allPriceCaseA3();
		}
		
		//1) 공고 정보 조회
		for(ResultDataMap tempNotice : announcementList){
		  try {
			    String NoticeOrgan = tempNotice.getString("noticeOrgan");
				
			    if("2".equals(NoticeOrgan)){
					//행정안전부 -값 사용
					tempPriceCaseList.addAll(allMinusAN2CaseList);
					tempPriceCaseList2.addAll(allMinusAN2CaseList2);
				}else{
					//+값 사용하려면
					tempPriceCaseList.addAll(allPlusAN1CaseList);
					tempPriceCaseList2.addAll(allPlusAN1CaseList2);
				}
			  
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
			
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,12 발주처 실행안함
			/*if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
//				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}*/
			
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
			Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
			Double costPrice = tempNotice.getDouble("costPrice"); //순공사원가
			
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
			inputMap.setParameter("case_code","A3"); //공고기관2개 사용
			inputMap.setParameter("aPrice",aPrice);
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","A3");
			String licenseCodes = tempNotice.getString("licenseCode");
			ResultDataList sortComList = sortCompList(inputMap, testType, licenseCodes);
			
			//추정금액 10억이상 낙찰사정율 count
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				tempPriceCaseList.clear();
				tempPriceCaseList.addAll(tempPriceCaseList2);
			}
			
			//등록할 업체 없으면 종료..
			if(sortComList.size()==0){
				continue;
			}
			
			//가격조정 확인
			int minus=0,plus=0;
			
			//2018-11-14, 1억 이상 +7000, 미만 +2000
			//2018-12-10 금액 조정 삭제
			/*if(100000000<=tempNotice.getDouble("assumPrice")){
				plus=7000;
			}else{
				plus=2000;
			}*/
			
			//2019-03-22 금액 조정 추가
			//2019-04-09 금액 조정 안함
			/*if(100000000<=tempNotice.getDouble("assumPrice") && 300000000>tempNotice.getDouble("assumPrice")){
				plus=5000;
			}else if(300000000<=tempNotice.getDouble("assumPrice") && 500000000>tempNotice.getDouble("assumPrice")){
				plus=10000;
			}else if(500000000<=tempNotice.getDouble("assumPrice") && 1000000000>tempNotice.getDouble("assumPrice")){
				plus=20000;
			}
			
			if(tempNotice.getString("localName").trim().equals("경기")){
				plus=0;
			}*/
			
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
							
							String mbPercent = tempPrice.getString("previewRate");
							Long mbPrice = (Long) tempPrice.get("previewPrice");
							updateParamMap.put("costPriceYn", "N");
							
							//A값 확인후 산식 적용
							if(aPrice>0){
								Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
								Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
							
								mbPercent = String.valueOf(mbAPercent);
								mbPrice = Math.round(mbAPrice);
								updateParamMap.put("mbPriceTmp", Math.round(mbAPrice));
							}
							
							//순공사원가 산식 적용
							if(costPrice>0){
								Double mbCostPrice = ((costPrice * (Double.parseDouble(mbPercent) * 0.01))  * 0.98);
								Double mbCostPercent = ((mbCostPrice/costPrice)/0.98)*100;
								
								updateParamMap.put("costPriceTmp", Math.round(mbCostPrice));
								
								//분석금액 비교(큰값사용)
								if(mbCostPrice>mbPrice){
									mbPercent = String.valueOf(mbCostPercent);
									mbPrice = Math.round(mbCostPrice);
									updateParamMap.put("costPriceYn", "Y");
								}
							}
							
							Long mbOrgPrice = mbPrice;
							
							String overlap="N";//중복확인(중복되면 Y 로 변경)
							
							loopif :
								if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
									//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
									//+- 0.05 확인,2018-5-9
									//+- 0.1, 2019-9-25 사장님 요청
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
							
							//디버깅...
							if(overlap.equals("N")){
								System.out.println(mbPrice);
							}
							
							if(overlap.equals("N") && mbPrice > 0){
								if("N".equals(updateParamMap.getString("costPriceYn"))){
									//기초금액 3천만원 이상만 금액 조정,2018-7-4
									if(minus>0 && basePrice>30000000){
										Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0){
											tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함
										if(inputMap.getDouble("base1")<=tempRate){
											mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
										}
									}else if(plus>0){
										Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
										
										//A값 확인후 산식 적용
										if(aPrice>0 && "N".equals(updateParamMap.getString("costPriceYn"))){
											tempRate = ((((mbPrice+plus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
										}
										
										//변경된 금액으로 사정율 재계산 상한율보다 크면 변경 안함
										if(inputMap.getDouble("base2")>=tempRate){
											mbPrice = mbPrice+plus;
										}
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
						logger.info("runPrePriceA3 - (Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
						
						Calendar calendar = Calendar.getInstance();
						updateParamMap.setParameter("nowDt", paramMap.getString("selectDt")); //입력일자
						
						try {
							if(StringUtils.isNotBlank(updateParamMap.getString("mbPrice"))){
								if(testType.equals("R")){
									//BP_mybox_auto_hst
									analysisMngService.updateMyBoxVipReal(updateParamMap);
									analysisMngService.updateMyBoxVip(updateParamMap);
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									
									//순공사원가 분석금액 사용
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										analysisMngService.updateMyboxPrice(updateParamMap);
										analysisMngService.updateMyboxPriceTest(updateParamMap);
										inputMap.put("costPriceYn", "Y");
									}
								}else{
									if(testdual.equals("Y")){
										analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
									}else{
										analysisMngService.updateMyBoxVip(updateParamMap);
									}
									
									//순공사원가 분석금액 사용,2020-06-23
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										analysisMngService.updateMyboxPriceTest(updateParamMap);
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
				
				//순공사원가 분석금액 확인(사용업체 있으면 공고정보에 등록)
				if("Y".equals(inputMap.getString("costPriceYn"))){
					Integer costCnt = analysisMngService.isCostPrice(inputMap); 
					
					if(costCnt>0){
						inputMap.setParameter("costPrice_yn","Y");
						mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
					}else{
						inputMap.setParameter("costPrice_yn","N");
						mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
					}
				}
				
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
		logger.info("runPrePriceA3 종료 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
		
		return;
	}
	
	public ParamMap runPrePriceA1Sub(ParamMap paramMap){
		String NoticeOrgan = paramMap.getParameter("NoticeOrgan");
		Double basePrice = paramMap.getDouble("basePrice");
		
		List<Double> previewPrice = new ArrayList<Double>();
		List<Double> previewRateList = new ArrayList<Double>();
		
		//예비가격 basePrice * previewRate * 0.01 (ceil절상)
		paramMap.setParameter("paramMonth",6);
		paramMap.setParameter("priceSort","p");
		ResultDataList tempPrePricePlusList = announcementService.getPrePriceList(paramMap);
		
		paramMap.setParameter("priceSort","m");
		ResultDataList tempPrePriceMinusList = announcementService.getPrePriceList(paramMap);
		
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
				
//				System.out.println(i+"번째:"+previewRate+"% /"+previewPriceNew);
			}
		}
		
		paramMap.setParameter("previewPrice",previewPrice); 
        paramMap.setParameter("previewRateList",previewRateList);
		
		return paramMap;
		
	}
	
	/**
	 * (알파비)제시가격 통합용
	 * 2018.5.21
	 * 순공사원가 산식 적용 - 2020.06.22
	 * 최종금액 전기 +5000 - 2020.7.21
	 * @param paramMap
	 * @param testType
	 * 
	 */
	public void runPriceV2(ParamMap paramMap, String testType){
		logger.info("runPriceV2 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		testdual = paramMap.getString("testdual");
		debug = paramMap.getString("debug");
		
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,12 발주처 실행안함
			/*if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}*/
			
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
			/*String noticeNameStr = tempNotice.getString("noticeName");
			noticeNameStr = noticeNameStr.replaceAll("\\s","");
			   
		   if("3".equals(tempNotice.getString("noticeOrgan")) && (noticeNameStr.indexOf("저압공사")>-1 || noticeNameStr.indexOf("저압A공사")>-1 || noticeNameStr.indexOf("저압B공사")>-1|| noticeNameStr.indexOf("저압C공사")>-1
				   || noticeNameStr.indexOf("고압공사")>-1|| noticeNameStr.indexOf("고압A공사")>-1|| noticeNameStr.indexOf("고압B공사")>-1|| noticeNameStr.indexOf("고압C공사")>-1
				   || noticeNameStr.indexOf("고압D공사")>-1 || noticeNameStr.indexOf("고압E공사")>-1 || noticeNameStr.indexOf("고압F공사")>-1
				   || noticeNameStr.indexOf("지중공사")>-1 || noticeNameStr.indexOf("지중A공사")>-1|| noticeNameStr.indexOf("지중B공사")>-1)){
			   System.out.println("한전단가");
			   continue;
		   }*/
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=2000, plus=0; //2019-3-22 -2000차감으로 변경함
			
			if(tempNotice.getString("localName").trim().equals("경기")){
				minus=0;
			}
			
			if(tempNotice.getString("licenseName").trim().equals("전기")){ //2020-07-21
				plus = 5000;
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
			inputMap.setParameter("noticeMemo",tempNotice.getString("noticeMemo")); //주력면허(2022.04.14)
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
			Double costPrice = tempNotice.getDouble("costPrice"); //순공사원가
			
			inputMap.setParameter("aPrice",aPrice);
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
			ResultDataList priceBPNList = new ResultDataList(); //관내BPN(주력면허) 2022.04.01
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
				
				//TODO: 관내BPN(주력면허) TEST
				priceBPNList = runPriceV2Sub(inputMap,"BPN",sortComList.size()); //관내BPN(주력면허) 2022.4.26
				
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
					/*
					   전국 LA (code1=0,code2=0), 관내 LJ (code2>0), 도내 LP (code1>0,code2=0)
					   프로시져 최종 결과 테이블에 등록 PRO_ANALYZE_LOCAL_LA,PRO_ANALYZE_LOCAL_LJ,PRO_ANALYZE_LOCAL_LP
					 */
					/*if(testType.equals("T")){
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
					}*/
					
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
					}else if(caseCodeCheck.equals("BPN")){ //2022.04.01, 분석팀 김과장 요청(웹에서 주력 등록된 경우만 사용)
						inputMap.setParameter("case_code","BPN");
						tempPriceList.addAll(priceBPNList);
					}else{
						inputMap.setParameter("case_code","BP");
						tempPriceList.addAll(priceBPList);
					}
				}
				updateParamMap.setParameter("mbNum",tempComp.getString("mbNum"));
				updateParamMap.setParameter("basePrice",basePrice);
				updateParamMap.setParameter("noticeLowLimit",noticeLowLimit);
				updateParamMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
				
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
						updateParamMap.put("costPriceYn", "N");
						
						//A값 확인후 산식 적용
						if(aPrice>0){
							Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
							Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
						
							mbPercent = String.valueOf(mbAPercent);
							mbPrice = Math.round(mbAPrice);
							updateParamMap.put("mbPriceTmp", Math.round(mbAPrice));
						}
						
						//순공사원가 산식 적용
						if(costPrice>0){
							Double mbCostPrice = ((costPrice * (Double.parseDouble(mbPercent) * 0.01))  * 0.98);
							Double mbCostPercent = ((mbCostPrice/costPrice)/0.98)*100;
							
							updateParamMap.put("costPriceTmp", Math.round(mbCostPrice));
							
							//분석금액 비교(큰값사용)
							if(mbCostPrice>mbPrice){
								mbPercent = String.valueOf(mbCostPercent);
								mbPrice = Math.round(mbCostPrice);
								updateParamMap.put("costPriceYn", "Y");
							}
						}
						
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
							
							if("N".equals(updateParamMap.getString("costPriceYn"))){
								//기초금액 3천만원 이상만 금액 조정,2018-1-8
								/*if(basePrice>30000000){
									Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
									
									//A값 확인후 산식 적용
									if(aPrice>0){
										tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
									}
									
									//변경된 금액으로 사정율 재계산 하한율보다 낮으면 변경 안함,2018-1-9
									if(inputMap.getDouble("base1")<=tempRate){
										mbPrice = mbPrice-minus; //제시가격에서 조건대로 금액 마이너스 처리,2018-1-2
									}
								}*/
								
								//1억이상 금액 조정,2020-7-21
								if(basePrice>=100000000 && plus>0){
									Double tempRate = (mbPrice+plus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
									
									//A값 확인후 산식 적용
									if(aPrice>0){
										tempRate = ((((mbPrice+plus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
									}
									
									//순공사원가
									if(costPrice>0){
										if(updateParamMap.get("costPriceYn").equals("Y")){
											tempRate = ((mbPrice+plus/costPrice)/0.98)*100;
										}
									}
									
									if(inputMap.getDouble("base2")>=tempRate){
										mbPrice = mbPrice+plus; 
									}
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
							
							/*System.out.println(inputMap.getString("case_code"));
							System.out.println(tempPrice.getString("vipDetail"));*/
							
							break;
						}
					}//end for
				}//end if(tempPriceList)
				
				// *** 자동 등록 처리 ***
				if(debug.equals("")){
					logger.info("runPriceV2-(Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
					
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
								
								//순공사원가 분석금액 사용
								if((updateParamMap.getString("costPriceYn")).equals("Y")){
									updateParamMap.setParameter("keyBaseTable",inputMap.getString("keyBaseTable"));
									analysisMngService.updateMyboxPrice(updateParamMap);
									analysisMngService.updateMyboxPriceTest(updateParamMap);
									inputMap.put("costPriceYn", "Y");
								}
							}else{ 
								if(testdual.equals("Y")){
									analysisMngService.insertMyBoxVipMul(updateParamMap); //다중 테스트,2018.12.07
								}else{
									analysisMngService.updateMyBoxVip(updateParamMap);
									
									//순공사원가 분석금액 사용,2020-06-22
									if((updateParamMap.getString("costPriceYn")).equals("Y")){
										updateParamMap.setParameter("keyBaseTable",inputMap.getString("keyBaseTable"));
										analysisMngService.updateMyboxPriceTest(updateParamMap);
									}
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
			
			//순공사원가 분석금액 확인(사용업체 있으면 공고정보에 등록)
			if("Y".equals(inputMap.getString("costPriceYn"))){
				Integer costCnt = analysisMngService.isCostPrice(inputMap); 
				
				if(costCnt>0){
					inputMap.setParameter("costPrice_yn","Y");
					mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
				}else{
					inputMap.setParameter("costPrice_yn","N");
					mrbidSql.update("AnalysisMng.updateCostBaseCon", inputMap);
				}
			}
			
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
		return;
	}
	
	/**
	 * 알파비.v3(case_code:V3)
	 * 2019-10-21
	 * 입력값은 우선순위 무시하고 랜덤 정렬해서 사용하도록 함.
	 * @param paramMap
	 * @param testType
	 */
	public void runPriceV3(ParamMap paramMap, String testType){
		logger.info("runPriceV3 시작 시간 : ("+testType+")" + new Timestamp( System.currentTimeMillis() ));
		testdual = paramMap.getString("testdual");
		debug = paramMap.getString("debug");
		
		ResultDataList announcementList = analysisMngService.getAnnouncementList(paramMap); 
		
		for(ResultDataMap tempNotice : announcementList){
			try {
				
			String NoticeOrgan = tempNotice.getString("noticeOrgan");
			String[] autoCheckStr = (tempNotice.getString("autoCheckStr")).split("\\|"); //자동금액 설정 분석관 번호
			
			//7,12 발주처 실행안함
			/*if("7".equals(tempNotice.getString("noticeOrgan"))||"12".equals(tempNotice.getString("noticeOrgan"))){
				System.out.println(tempNotice.getString("noticeOrgan"));
				continue;
			}*/
			
			//리얼 검수있는 공고만 확인
			if(testType.equals("R")){
				if(autoCheckStr!=null &&autoCheckStr[0].length()<=0){
						continue;
				}
			}
			
			ParamMap resultMap = new ParamMap(); //등록결과 저장용
			ParamMap inputMap = new ParamMap();
			int resultCnt =0, errorCnt=0, minus=0; 
			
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
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode2[i])>0){
						localCheck = "LJ"; //관내
						inputMap.setParameter("base2",102); //2018.2.13
						dSpace = 0.2;
						break nlocCode1_loop;
					}else if(Integer.parseInt(nlocCode1[i])>0 && Integer.parseInt(nlocCode2[i])==0){
						localCheck = "LP"; //도내
						dSpace = 0.03;
						break nlocCode1_loop;
					}
				}
			}
			
			inputMap.setParameter("noticeNumber",tempNotice.getString("noticeNumber"));
			inputMap.setParameter("keyBaseTable",tempNotice.getString("keyBaseTable"));
			inputMap.setParameter("organOrder",tempNotice.getString("organOrder")); //발주처
			
			Double basePrice = tempNotice.getDouble("basePrice");
			Double noticeLowLimit = tempNotice.getDouble("noticeLowLimit");
			Double aPrice = tempNotice.getDouble("aPrice"); //A값 추가, 2019-08-20
			
			inputMap.setParameter("aPrice",aPrice);
		    inputMap.setParameter("searchDate",tempNotice.getString("closeBidTime")); //vip금액 날짜조회 조건값
			
			inputMap.setParameter("largeYn","N");
			inputMap.setParameter("case_code","V3");
			if(1000000000<=tempNotice.getDouble("assumPrice")){
				inputMap.setParameter("largeYn","Y");
			}
			
			//=================================================================================
			//업체정보 조회
			//TODO : Call >> 업체정보 조회
			//=================================================================================
			
			//다중 테스트 추가(2018-12-14)
			inputMap.setParameter("testdual",testdual);
			inputMap.setParameter("testCasecode","V3");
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
			
			//=================================================================================
			//제시가격 방법 분기
			//=================================================================================
			//추정가격 10억이상 자동금액,2017-01-17
			if("Y".equals(inputMap.getParameter("largeYn"))){
				//10억이상 자동금액
				tempPriceList.addAll(analysisMngService.getAnalyzeLarge(inputMap));
			}else{
				String weekDay = tempNotice.getString("closeBidTime");
				Calendar calendar = Calendar.getInstance();
				calendar.set(Integer.parseInt(weekDay.split("-")[0]), Integer.parseInt(weekDay.split("-")[1]) - 1, Integer.parseInt(weekDay.split("-")[2]), Calendar.AM, 0, 0);
				
				tempPriceList.addAll(analysisMngService.getTempVipList(inputMap));
			}
			
			//현재값 랜덤처리
			Collections.shuffle(tempPriceList);
			
			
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
						
						//A값 확인후 산식 적용
						if(aPrice>0){
							Double mbAPrice = (((basePrice * (Double.parseDouble(mbPercent) * 0.01)) - aPrice) * (noticeLowLimit * 0.01))+aPrice;
							Double mbAPercent = ((((mbAPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
						
							mbPercent = String.valueOf(mbAPercent);
							mbPrice = Math.round(mbAPrice);
						}
						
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
							//기초금액 3천만원 이상만 금액 조정,2018-1-8
							if(basePrice>30000000){
								Double tempRate = (mbPrice-minus) / (basePrice * (noticeLowLimit * 0.01)) * 100;
								
								//A값 확인후 산식 적용
								if(aPrice>0){
									tempRate = ((((mbPrice-minus-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
								}
								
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
					logger.info("runPriceV3-(Step2) 처리중....BP_mybox(mb_num)"+updateParamMap.getString("mbNum"));
					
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
		logger.info("runPriceV3 종료 시간 : ("+testType+")"+ new Timestamp( System.currentTimeMillis() ));
		logger.info("============================================================================");
		return;
	}
	
	/**
	    * 관내 자동금액 변경, +,- 교차 등록되도록 분할 처리
	    * 2019.01.11
	    * @param inputMap
	    * @return
	    */
	   public ArrayList<Float> boundListNew(ParamMap inputMap) {
	        ArrayList<Float> resultList = new ArrayList<Float>();
	        
	        try {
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
									try {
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
									} catch (Exception e) {
										// TODO: handle exception
										continue;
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
			} catch (Exception e) {
				// TODO: handle exception
				
				System.out.println(e.getMessage());
			}
			
				
		    return resultList;
	   }
	
	   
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
		
		inputMap.setParameter("caseCode",caseCode); //2022-04-13 관내 새로 분기해야함..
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
		inputMap.setParameter("caseCode",""); //2022-04-13 관내 새로 분기해야함..다른방법에 영향 없도록 다시 초기화
		
		int count=0,count1=0,count2=0,count3=0,count4=0,count5=0;
		if(caseCode.equals("BP")||caseCode.equals("BPN")){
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
	
	//업체 재정렬 처리
	   public ResultDataList sortCompList(ParamMap inputMap, String testType,String licenseCodes){
			ResultDataList tempComList = new ResultDataList();
			if(testType.equals("R")){
				//업체정보 조회(금액,메모 둘다 없는 업체만 등록함) 
//				ResultDataList tempComList = analysisMngService.getRealMyboxList(inputMap);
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
			
//			System.out.println(tempComList.size());
			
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
			
//			System.out.println("=====================================0");
			for (Map.Entry<String, Double> e:sortedMap0.entrySet()) {
				ResultDataMap tempMap = new ResultDataMap();
				String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
				tempMap.addParameter("mbNum", tempArr[0]);
				tempMap.addParameter("adminIdx", tempArr[1]);
				tempMap.addParameter("mbUserNum", tempArr[2]);
				tempMap.addParameter("cutConfigType", tempArr[3]);
				tempMap.addParameter("serverSeq", tempArr[4]);
//				System.out.println(e.getKey()+"\t:"+e.getValue());
				sortComList.add(tempMap);
			}
			
//			System.out.println("=====================================1");
			for (Map.Entry<String, Double> e:sortedMap1.entrySet()) {
				ResultDataMap tempMap = new ResultDataMap();
				String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
				tempMap.addParameter("mbNum", tempArr[0]);
				tempMap.addParameter("adminIdx", tempArr[1]);
				tempMap.addParameter("mbUserNum", tempArr[2]);
				tempMap.addParameter("cutConfigType", tempArr[3]);
				tempMap.addParameter("serverSeq", tempArr[4]);
//				System.out.println(e.getKey()+"\t:"+e.getValue());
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
//				System.out.println(e.getKey()+"\t:"+e.getValue());
				sortComList.add(tempMap);
			}
			
//			System.out.println("=====================================4");
			for (Map.Entry<String, Double> e:sortedMap4.entrySet()) {
				ResultDataMap tempMap = new ResultDataMap();
				String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
				tempMap.addParameter("mbNum", tempArr[0]);
				tempMap.addParameter("adminIdx", tempArr[1]);
				tempMap.addParameter("mbUserNum", tempArr[2]);
				tempMap.addParameter("cutConfigType", tempArr[3]);
				tempMap.addParameter("serverSeq", tempArr[4]);
//				System.out.println(e.getKey()+"\t:"+e.getValue());
				sortComList.add(tempMap);
			}
			
//			System.out.println("=====================================3");
			for (Map.Entry<String, Double> e:sortedMap3.entrySet()) {
				ResultDataMap tempMap = new ResultDataMap();
				String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
				tempMap.addParameter("mbNum", tempArr[0]);
				tempMap.addParameter("adminIdx", tempArr[1]);
				tempMap.addParameter("mbUserNum", tempArr[2]);
				tempMap.addParameter("cutConfigType", tempArr[3]);
				tempMap.addParameter("serverSeq", tempArr[4]);
//				System.out.println(e.getKey()+"\t:"+e.getValue());
				sortComList.add(tempMap);
			}
			
//			System.out.println("=====================================2");
			for (Map.Entry<String, Double> e:sortedMap2.entrySet()) {
				ResultDataMap tempMap = new ResultDataMap();
				String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
				tempMap.addParameter("mbNum", tempArr[0]);
				tempMap.addParameter("adminIdx", tempArr[1]);
				tempMap.addParameter("mbUserNum", tempArr[2]);
				tempMap.addParameter("cutConfigType", tempArr[3]);
				tempMap.addParameter("serverSeq", tempArr[4]);
//				System.out.println(e.getKey()+"\t:"+e.getValue());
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
