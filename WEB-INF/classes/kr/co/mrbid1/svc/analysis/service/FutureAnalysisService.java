package kr.co.mrbid1.svc.analysis.service;

import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

@Service("futureAnalysisService")
public class FutureAnalysisService extends MrbidAbstractService {

	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;
	
	/**
	 * 기본 분석 정보 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBasicAnalysisList(ParamMap paramMap) {
		
		ResultDataList basicAnalysisList = mrbidSql.list("Analysis.getBasicAnalysisList", paramMap);

		String companyNumber = paramMap.getString("companyNumber", "##");
		
		
		for (ResultDataMap notice : basicAnalysisList) {
			
			//발주처 낙찰분석인 경우 1순의 업체의 정보
			if(StringUtils.equals(paramMap.getString("analysisType"), "organ")){
				companyNumber =  notice.getString("rank1CompanyNumber");
			}
			
			ResultDataList joinCompanyList = announcementHelper.decodeRankList(notice, notice.getString("rankList"));

			notice.put("joinCompanyCnt", joinCompanyList.size());
			
			//내정보 찾기
			for(ResultDataMap company : joinCompanyList){
				if(StringUtils.equals(company.getString("bizNumber", "#"), companyNumber) ){
					Float basePrice = notice.getFloat("basePrice");
					Float prePrice = notice.getFloat("prePrice");

					//순위
					notice.put("position", company.getString("bidGrade"));
					//etc
					notice.put("etc", company.getString("etc"));
					
					//사정율 = 예가/기초금액
					notice.put("confirmRateStr", announcementHelper.getConfirmRateString(basePrice, prePrice));
					
					//기초대비율 = 투찰금액/기초금액
					notice.put("basicRateStr", company.getString("trateByBase"));
					
					//투찰지점 = 투찰금액 / 기초금액 / 하한선 * 100 *100 
					notice.put("soldRateStr",  company.getString("rotRateByBase"));
					
					//사정편차 = abs(투찰지점 - 사정율)
					if (notice.getDouble("soldRateStr") != null && notice.getDouble("confirmRateStr") != null) {
						notice.put("bidDiffStr", String.format("%.4f",  notice.getDouble("soldRateStr")-notice.getDouble("confirmRateStr")));
					}
					
					//투찰금액
					notice.put("writePrice",  company.getLong("bidPrice"));

				}
			}
		}
		
		return basicAnalysisList;
	}
	
	/**
	 * 낙찰결과 테이블로 변경
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAdminBasicAnalysisList(ParamMap paramMap) {
		
		ResultDataList basicAnalysisList = mrbidSql.list("Analysis.getAdminBasicAnalysisListNew", paramMap);
		return basicAnalysisList;
	}
	
	/**
	public ResultDataList getAdminBasicAnalysisList(ParamMap paramMap) {
		
		ResultDataList basicAnalysisList = mrbidSql.list("Analysis.getAdminBasicAnalysisList", paramMap);

		String companyNumber = paramMap.getString("companyNumber", "##");
		
		for (ResultDataMap notice : basicAnalysisList) {
			
			//발주처 낙찰분석인 경우 1순의 업체의 정보
			if(StringUtils.equals(paramMap.getString("analysisType"), "organ")){
				companyNumber =  notice.getString("rank1CompanyNumber");
			}
			
			ResultDataList joinCompanyList = announcementHelper.decodeRankList(notice, notice.getString("rankList"));

			notice.put("joinCompanyCnt", joinCompanyList.size());
			
			//내정보 찾기
			for(ResultDataMap company : joinCompanyList){
				if(StringUtils.equals(company.getString("bizNumber", "#"), companyNumber) ){
					Float basePrice = notice.getFloat("basePrice");
					Float prePrice = notice.getFloat("prePrice");

					//순위
					notice.put("position", company.getString("bidGrade"));
					//etc
					notice.put("etc", company.getString("etc"));
					
					//사정율 = 예가/기초금액
					notice.put("confirmRateStr", announcementHelper.getConfirmRateString(basePrice, prePrice));
					
					//기초대비율 = 투찰금액/기초금액
					notice.put("basicRateStr", company.getString("trateByBase"));
					
					//투찰지점 = 투찰금액 / 기초금액 / 하한선 * 100 *100 
					notice.put("soldRateStr",  company.getString("rotRateByBase"));
					
					//사정편차 = abs(투찰지점 - 사정율)
					if (notice.getDouble("soldRateStr") != null && notice.getDouble("confirmRateStr") != null) {
						notice.put("bidDiffStr", String.format("%.4f",  notice.getDouble("soldRateStr")-notice.getDouble("confirmRateStr")));
					}
					
					//투찰금액
					notice.put("writePrice",  company.getLong("bidPrice"));
					notice.put("confirmRateStr2",  String.format("%.1f",notice.getDouble("confirmRateStr")));
					
				}
			}
		}
		
		return basicAnalysisList;
	}
	*/
	
	/**
	 * 기본 분석 정보 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getBasicAnalysisListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Analysis.getBasicAnalysisListTotalCount", paramMap);
	}
	
	public Integer getAdminBasicAnalysisListTotalCount(ParamMap paramMap) {
		//return mrbidSql.count("Analysis.getAdminBasicAnalysisListTotalCount", paramMap);
		return mrbidSql.count("Analysis.getAdminBasicAnalysisListTotalCountNew", paramMap);
	}
	
	/**
	 * 15개 예가 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePriceAnalysisInfo(ParamMap paramMap) {
		
		ResultDataMap prePriceAnalysisInfo = new ResultDataMap();
		
		String companyNumber = paramMap.getString("companyNumber");
		
		//paramMap.setParameter("companyNumberTableName", getCompanyNumberTableName(companyNumber));
		
		// 예가 목록 조회
		ResultDataList prePriceAnalysisList = mrbidSql.list("Analysis.getPrePriceAnalysisList", paramMap);
		
		Integer prePriceCount = 0;
		
		Integer[] rotteryCountArr = new Integer[15];
		for (int i = 0; i < rotteryCountArr.length; i++) {
			rotteryCountArr[i] = 0;
		}
		Float averageAllTemp = 0F;
		Float soldRateAllTemp = 0F;
		
		if (prePriceAnalysisList != null) {
			
			prePriceCount = prePriceAnalysisList.size();
			
			for (ResultDataMap analysis : prePriceAnalysisList) {

				ResultDataMap tempAnalysis = announcementHelper.getPrePriceInfo(analysis);
				ResultDataList prePriceList = (ResultDataList)tempAnalysis.get("prePriceList");

				// 평균값 임시
				Float averageTemp = 0F;
				
				// 예가 목록을 조회하면서 평균값과 rottery를 설정한다.
				for (int i = 0; i < prePriceList.size(); i++) {
					
					ResultDataMap prePrice = prePriceList.get(i);
					
					// 평균값을 더한다.
					averageTemp += prePrice.getFloat("percentage");
					
					// 종합에서 추첨 빈도를 조회하기 위해 rottery 개수를 추가 한다.
					Boolean rottery = (Boolean)prePrice.get("rottery");
					
					logger.debug("isRottery : " + rottery);
					
					if (rottery != null && rottery) {
						rotteryCountArr[i] = rotteryCountArr[i] + 1;
					}
				}
				
				// 평균값 조회
				Float average = averageTemp / prePriceList.size();
				analysis.put("average", average);
				analysis.put("averageString", String.format("%.1f", average));
				
				// 낙찰율 설정
				Float resultPrice = analysis.getFloat("resultPrice", 0F);
				Float basePrice = analysis.getFloat("basePrice", 0F);
				Float lowLimit = analysis.getFloat("noticeLowLimit", 0F);
				
				logger.debug("resultPrice : " + analysis.getFloat("resultPrice"));
				logger.debug("basePrice : " + analysis.getFloat("basePrice"));
				logger.debug("lowLimit : " + analysis.getFloat("noticeLowLimit"));
				
				Float soldRate = announcementHelper.getSoldRate(resultPrice, basePrice, lowLimit);
				
				analysis.put("soldRate", soldRate);

				// 예가 목록 설정
				analysis.put("prePriceList", prePriceList);

				// 총합 데이터 추가
				averageAllTemp += average;
				soldRateAllTemp += soldRate;
			}
		}
		
		// 평균값 설정
		ResultDataMap averageInfo = new ResultDataMap();
		
		// 추첨 빈도 설정
		List<Float> rotteryRateList = new ArrayList<Float>();
		
		for (int i = 0; i < rotteryCountArr.length; i++) {
			
			Integer rotteryCount = rotteryCountArr[i];

			logger.debug("prePriceCount : " + prePriceCount);
			logger.debug("rotteryCount[" + i + "] : " + rotteryCount);
			
			if (prePriceCount > 0 && rotteryCount > 0) {
				Float rotteryChoiceRate = (float)rotteryCount / (float)prePriceCount * 100;
				
				logger.debug("rotteryChoiceRate : " + rotteryChoiceRate);
				
				rotteryRateList.add(rotteryChoiceRate);
			} else {
				rotteryRateList.add(0F);
			}
		}
		
		averageInfo.put("rotteryRateList", rotteryRateList);
		
		// 15개 평균 설정
		Float average = prePriceCount > 0 ? averageAllTemp / prePriceCount : 0F;
		averageInfo.put("average", average);

		logger.debug("average : " + average);
		
		averageInfo.put("averageString", String.format("%.1f", average));
		
		// 낙찰율 설정
		Float soldRate = prePriceCount > 0 ? soldRateAllTemp / prePriceCount : 0F;
		
		logger.debug("soldRate : " + soldRate);
		
		averageInfo.put("soldRate", soldRate);
		
		// 최종 예가 목록 설정
		prePriceAnalysisInfo.put("prePriceAnalysisList", prePriceAnalysisList);
		// 최종 평균값 설정
		prePriceAnalysisInfo.put("averageInfo", averageInfo);

		return prePriceAnalysisInfo;
	}
	
	/**
	 * 분석통합데이터 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getTotalAnalysisInfo(ParamMap paramMap) {

		/********************************************************************************
		 * 기본 데이터 조회
		 ********************************************************************************/
		String companyNumber = paramMap.getString("companyNumber");
		
		//paramMap.setParameter("companyNumberTableName", getCompanyNumberTableName(companyNumber));
		
		ResultDataMap totalAnalysisInfo = new ResultDataMap();
		
		// 분석업체 참여 업체 목록 맵 - 구간별
		Map<String, ResultDataList> analysisJoinCompanyListMap = new HashMap<String, ResultDataList>(); 
		// 분석업체 개수 맵 - 구간별
		Map<String, Integer> analysisCompanyCountMap = new HashMap<String, Integer>();
		// 분석업체 예가 개수 맵 - 구간별
		Map<String, Integer> analysisPrePriceCountMap = new HashMap<String, Integer>();
		
		// 분석업체 예가 목록 맵 - 구간별
		Map<String, ResultDataList> analysisPrePriceRateMap = new HashMap<String, ResultDataList>(); 
		ResultDataList basicAnalysisList = null;
				
		if(paramMap.getString("searchCode").equals("admin")){
			//basicAnalysisList = mrbidSql.list("Analysis.getAdminBasicAnalysisList", paramMap);
			paramMap.setParameter("rankList","Y");
			basicAnalysisList = mrbidSql.list("Analysis.getAdminBasicAnalysisListNew", paramMap);
		}else{
			basicAnalysisList = mrbidSql.list("Analysis.getBasicAnalysisList", paramMap);
		}
		
		ResultDataList joinCompanyList = null;

		for (ResultDataMap notice : basicAnalysisList) {
			
			joinCompanyList = announcementHelper.decodeRankList(notice, notice.getString("rankList"));

			notice.put("joinCompanyCnt", joinCompanyList.size());
			
			//내정보 찾기
			for(ResultDataMap company : joinCompanyList){
				if(StringUtils.equals(company.getString("noticeNumber", "#"), notice.getString("noticeNumber", "##"))
						&& (!paramMap.containsKey("companyNumber") || StringUtils.equals(company.getString("bizNumber", "#"), paramMap.getString("companyNumber", "##")))){
					Float basePrice = notice.getFloat("basePrice");
					Float noticeLowLimit = notice.getFloat("noticeLowLimit");
					Float bidPrice = company.getFloat("bidPrice");

					if (bidPrice != null && basePrice != null && noticeLowLimit != null) {
						Float companyRate = (bidPrice / basePrice) / (noticeLowLimit / 100) * 100;
						String companyRateStr = (int)(companyRate*10000)/10000.0 + "" ;
						for(int inx= StringUtils.splitPreserveAllTokens(companyRateStr,'.')[1].length() ; inx < 4 ; inx++ ){
							companyRateStr = companyRateStr + "0";
						}
						company.put("companyRate", companyRate);
						company.put("companyRateStr", companyRateStr);
						
//						logger.info("companyRate="+ companyRate+"companyRateStr="+ companyRateStr);
						// 영역별 데이터 세팅
						//String key = String.format("%.2f", companyRate);
						String key =  (int)(companyRate * 100) / 100.0  + ""; //소수점 반올림 하면 안됨.
						String[] fomat = StringUtils.splitPreserveAllTokens(key,'.');//소수 둘째자리까지 맞추기
						for(int inx= fomat[1].length() ; inx < 2 ; inx++ ){
							key = key + "0";
						}
						//key = df.format(key);
						//logger.info("key="+key );
						if (analysisCompanyCountMap.containsKey(key)) {
							analysisCompanyCountMap.put(key, analysisCompanyCountMap.get(key) + 1);
						} else {
							analysisCompanyCountMap.put(key, 1);
						}
						
						if (analysisJoinCompanyListMap.containsKey(key)) {
							ResultDataList companyList = analysisJoinCompanyListMap.get(key);
							companyList.add(company);
							
							analysisJoinCompanyListMap.put(key, companyList);
							
						} else {
							ResultDataList companyList = new ResultDataList();
							companyList.add(company);
							
							analysisJoinCompanyListMap.put(key, companyList);
						}
					}
				}
			}
		}
		
		// 예가 목록 조회
		ResultDataList analysisPrePriceList = new ResultDataList();
		
		if(paramMap.getString("searchCode").equals("admin")){
			analysisPrePriceList = mrbidSql.list("Analysis.getTotalAnalysisPrePriceListNew", paramMap);
		}else{
			analysisPrePriceList = mrbidSql.list("Analysis.getTotalAnalysisPrePriceList", paramMap);
		}

		if (analysisPrePriceList != null) {
			for (ResultDataMap prePrice : analysisPrePriceList) {
				Float prePriceRate = prePrice.getFloat("prePriceRate");
				
				//String key = String.format("%.2f", prePriceRate);
				String key =  (int)(prePriceRate * 100) / 100.0  + ""; //소수점 반올림 하면 안됨.
				String[] fomat = StringUtils.splitPreserveAllTokens(key,'.'); //소수 둘째자리까지 맞추기
				for(int inx= fomat[1].length() ; inx < 2 ; inx++ ){
					key = key + "0";
				}
				if (analysisPrePriceCountMap.containsKey(key)) {
					analysisPrePriceCountMap.put(key, analysisPrePriceCountMap.get(key) + 1);
				} else {
					analysisPrePriceCountMap.put(key, 1);
				}
				
				//예가율 목록
				prePrice.put("prePriceRate", prePriceRate);
				if (analysisPrePriceRateMap.containsKey(key)) {
					ResultDataList preRateList = analysisPrePriceRateMap.get(key);
					preRateList.add(prePrice);
					
					analysisPrePriceRateMap.put(key, preRateList);
					
				} else {
					ResultDataList preRateList = new ResultDataList();
					preRateList.add(prePrice);
					
					analysisPrePriceRateMap.put(key, preRateList);
				}
			}
		}
		
		/********************************************************************************
		 * 도표에 맞게 데이터 가공
		 ********************************************************************************/
		Integer value = paramMap.getInteger("minBidPercent", 98) * 10;
		Integer endValue = paramMap.getInteger("maxBidPercent", 102) * 10;
		Integer divideValue = 1000;
		
		logger.debug("parsing start value : " + value);
		logger.debug("parsing end value : " + endValue);
		
		ResultDataList minusList = new ResultDataList();
		ResultDataList plusList = new ResultDataList();
		
		Integer minusCompanyCount = 0;
		Integer plusCompanyCount = 0;
		
		Integer minusRotteryCount = 0;
		Integer plusRotteryCount = 0;

		// 상세 값 설정
		ResultDataList totalList = new ResultDataList();
		
		for (int i = 0; i < 10; i++) {
			totalList.add(i, new ResultDataMap());
		}
		
		// Y축 설정 (0.1 단위 목록)
		while (value <= endValue) {
			
			// 기본 데이터
			ResultDataMap valueMap = new ResultDataMap();
			
			valueMap.put("value", (float)value / 10);
			
			// 상세 값 설정
			ResultDataList detailList = new ResultDataList();
			
			// 시작값 설정
			Integer detailValue = 0;
			
			// X축 추첨 개수
			Integer rotteryCount = 0;
			// X축 업체 개수
			Integer companyCount = 0;
			
			// X축 설정 (0.01 단위 목록)
			while (detailValue < 10) {
				
				ResultDataMap detailMap = new ResultDataMap();
				ResultDataMap detailAllMap = totalList.get(detailValue);
				
				String key = "";
				
				key += "" + (float)value / 10;
				key += "" + detailValue;
				
				// 예가 개수 설정
				Integer rottery = analysisPrePriceCountMap.get(key) != null ? analysisPrePriceCountMap.get(key) : 0;
				rotteryCount += rottery;
				detailMap.put("rotteryCount", rottery);
				
				// 업체 개수 설정
				Integer company = analysisCompanyCountMap.get(key) != null ? analysisCompanyCountMap.get(key) : 0;
				companyCount += company;
				
				if(paramMap.getString("searchCode").equals("admin") && paramMap.getString("analysisNumber").equals("")){
					detailMap.put("companyCount", 0);
				}else{
					detailMap.put("companyCount", analysisCompanyCountMap.get(key));
				}
				
				// 열 합계 설정
				detailAllMap.put("rotteryCount", detailAllMap.getInteger("rotteryCount", 0) + rottery);
				
				if(paramMap.getString("searchCode").equals("admin") && paramMap.getString("analysisNumber").equals("")){
					detailAllMap.put("companyCount", 0);
				}else{
					detailAllMap.put("companyCount", detailAllMap.getInteger("companyCount", 0) + company);
				}
				
				// 예가 상세 목록 설정
				detailMap.put("percentageList", company);
				
				// 예가 상세 목록 설정
				//detailMap.put("percentageList", company);
				
				// 참여 업체 목록
				if(paramMap.getString("searchCode").equals("admin")&&analysisJoinCompanyListMap.get(key)!=null){
					HashMap<String, Double> duplicate_count = new HashMap<String, Double>();
					
					for(ResultDataMap company2 : analysisJoinCompanyListMap.get(key)){
						duplicate_count.put(company2.getString("noticeNumber")+"^"+company2.getString("companyName")+"^"+company2.getString("companyRateStr"),company2.getDouble("companyRate"));
						//duplicate_count.put((String)analysisJoinCompanyListMap.get(key),company2.getString("confirmRateStr"));
//					    if (duplicate_count.containsKey(company2.getString("confirmRateStr"))) { 
//					        duplicate_count.put((String) company2.getString("confirmRateStr"), duplicate_count.get(company2.getString("confirmRateStr"))  + 1);  
//					    } else { // key값이 존재하지 않으면
//					        duplicate_count.put((String) company2.getString("confirmRateStr"), 1); // key 값을 생성후 value를 1로 초기화
//					    }
					}
					
					TreeMap<String, Double> sortedMap = sortMapByValue(duplicate_count,"asc");
					ResultDataList sortComList = new ResultDataList();
					
					for (Map.Entry<String, Double> e:sortedMap.entrySet()) {
						ResultDataMap tempMap = new ResultDataMap();
						String[] tempArr = StringUtils.splitPreserveAllTokens(e.getKey(),"^");
						tempMap.addParameter("noticeNumber", tempArr[0]);
						tempMap.addParameter("companyName", tempArr[1]);
						tempMap.addParameter("companyRateStr", tempArr[2]);
						sortComList.add(tempMap);
					}
					detailMap.put("joinCompanyList",sortComList);
					//detailMap.put("joinCompanyList",analysisJoinCompanyListMap.get(key));
				}else{
					detailMap.put("joinCompanyList", analysisJoinCompanyListMap.get(key));
				}
				
				// 예가율 목록
				detailMap.put("prePriceRateList", analysisPrePriceRateMap.get(key));
				
				detailList.add(detailMap);
				
				// 0.01씩 증가
				detailValue++;
			}
			
			valueMap.put("detailList", detailList);

			valueMap.put("rotteryCount", rotteryCount);
			
			if(paramMap.getString("searchCode").equals("admin") && paramMap.getString("analysisNumber").equals("")){
				valueMap.put("companyCount", 0);
			}else{
				valueMap.put("companyCount", companyCount);
			}
			
			// 예가 총계 설정
			
			// 업체 총계 설정
			
			// 최종 목록에 추가
			if (value < divideValue) {
				
				minusCompanyCount += companyCount;
				minusRotteryCount += rotteryCount;
				
				minusList.add(valueMap);
				
			} else {
				plusCompanyCount += companyCount;
				plusRotteryCount += rotteryCount;
				
				plusList.add(valueMap);
			}
			
			value++;
		}
		
		//예가 종합 정렬
		
		HashMap<String, Double> duplicate_count = new HashMap<String, Double>();
		if(paramMap.getString("searchCode").equals("admin")){
			for(ResultDataMap minusMap : minusList){
				duplicate_count.put(minusMap.getString("value"),minusMap.getDouble("rotteryCount"));
			}
			
			for(ResultDataMap minusMap : plusList){
				duplicate_count.put(minusMap.getString("value"),minusMap.getDouble("rotteryCount"));
			}
			
			TreeMap<String, Double> sortedMap = sortMapByValue(duplicate_count,"desc");
			ResultDataList sortMinusList = new ResultDataList();
			
			int i = 0;
			for (Map.Entry<String, Double> e:sortedMap.entrySet()) {
				ResultDataMap tempMap = new ResultDataMap();
				if(i<10){
					tempMap.addParameter("value", e.getKey());
					i++;
					sortMinusList.add(tempMap);
				}
			}
			// minus 영역 목록 설정
			totalAnalysisInfo.put("sortMinusList", sortMinusList);
		}
		
		// minus 영역 목록 설정
		totalAnalysisInfo.put("minusList", minusList);
		// plus 영역 목록 설정
		totalAnalysisInfo.put("plusList", plusList);
		// 총합 영역 목록 설정
		totalAnalysisInfo.put("totalList", totalList);
		
		if(paramMap.getString("searchCode").equals("admin") && paramMap.getString("analysisNumber").equals("")){
			// minus 업체 개수 설정
			totalAnalysisInfo.put("minusCompanyCount", 0);
			// plus 업체 개수 설정
			totalAnalysisInfo.put("plusCompanyCount", 0);
		}else{
			// minus 업체 개수 설정
			totalAnalysisInfo.put("minusCompanyCount", minusCompanyCount);
			// plus 업체 개수 설정
			totalAnalysisInfo.put("plusCompanyCount", plusCompanyCount);
		}
		// minus 추첨 개수 설정
		totalAnalysisInfo.put("minusRotteryCount", minusRotteryCount);
		// plus 추첨 개수 설정
		totalAnalysisInfo.put("plusRotteryCount", plusRotteryCount);
		
		return totalAnalysisInfo;
	}
	
	 public static TreeMap<String, Double> sortMapByValue(HashMap<String, Double> map,String sortStr){
			Comparator<String> comparator = new ValueComparator(map,sortStr);
			//TreeMap is a map sorted by its keys. 
			//The comparator is used to sort the TreeMap by keys. 
			TreeMap<String, Double> result = new TreeMap<String, Double>(comparator);
			result.putAll(map);
			return result;
		}
	
	/**
	 * 사업자번호별 테이블명 조회
	 * 
	 * @param companyNumber
	 * @return
	 */
	private String getCompanyNumberTableName(String companyNumber) {
		
		if (StringUtils.isEmpty(companyNumber) || companyNumber.length() < 3) {
			throw new IllegalArgumentException("잘못된 사업자 번호 입니다.");
		}
		
		Integer firstNumber = Integer.valueOf(companyNumber.charAt(0) + "");
		Integer secondNumber = Integer.valueOf(companyNumber.charAt(1) + "");
		Integer thirdNumber = Integer.valueOf(companyNumber.charAt(2) + "");
		
		String companyNumberTableName = "TCompany_Number";
		
		if (firstNumber < 3) {
			Integer number = (firstNumber + secondNumber + thirdNumber) % 2;
			companyNumberTableName += firstNumber + "_" + number;
		} else {
			companyNumberTableName += firstNumber;
		}
		
		return companyNumberTableName;
	}
	
}

class ValueComparator implements Comparator<String>{
	 
	HashMap<String, Double> map = new HashMap<String, Double>();
	String sortStr = "";
 
	public ValueComparator(HashMap<String, Double> map,String sortStr){
		this.map.putAll(map);
		this.sortStr = sortStr;
	}
 
	@Override
	public int compare(String s1, String s2) {
		if(sortStr.equals("desc")){
			if(map.get(s1) >= map.get(s2)){
				return -1;
			}else{
				return 1;
			}	
		}else{
			if(map.get(s1) <= map.get(s2)){
				return -1;
			}else{
				return 1;
			}	
		}
	}
}