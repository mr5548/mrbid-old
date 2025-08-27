package kr.co.mrbid1.svc.announcement.helper;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.ArrayUtils;
import org.apache.commons.lang.math.NumberUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.collection.ResultDataSort;

public class AnnouncementHelper {

	protected Logger logger = LogManager.getLogger(getClass());

	/**
	 * 기초대비 조회
	 * 
	 * @param basePrice 기초금액
	 * @param prePrice 예가	
	 * @return
	 */
	public Float getConfirmRate(Float basePrice, Float prePrice) {
		
		if (basePrice == null || prePrice == null) return null;
		
		return (prePrice / basePrice) * 100;
	}

	/**
	 * 기초대비 조회
	 * 
	 * @param basePrice 기초금액
	 * @param prePrice 예가
	 * @return
	 */
	public String getConfirmRateString(Float basePrice, Float prePrice) {
		
		if (basePrice == null || prePrice == null) return null;
		
		return basePrice > 0 && prePrice > 0
				? String.format("%.4f", getConfirmRate(basePrice, prePrice)) : "";
	}

	/**
	 * 예가/기초
	 * 
	 * @param basePrice 기초금액
	 * @param prePrice 예가
	 * @return
	 */
	public Float getConfirmBaseRate(Float basePrice, Float prePrice) {

		if (basePrice == null || prePrice == null) return null;
		
		return (prePrice / basePrice);
	}

	/**
	 * 예가/기초
	 * 
	 * @param basePrice 기초금액
	 * @param prePrice 예가
	 * @return
	 */
	public String getConfirmRateBaseString(Float basePrice, Float prePrice) {
		
		if (basePrice == null || prePrice == null) return null;
		
		return basePrice > 0 && prePrice > 0
				? String.format("%.4f", getConfirmBaseRate(basePrice, prePrice)) : "";
	}
	
	/**
	 * 낙찰율 조회
	 * 
	 * @param resultPrice 낙찰금액
	 * @param basePrice 기초금액
	 * @param lowLimit 하한율
	 * @return
	 */
	public Float getSoldRate(Float resultPrice, Float basePrice, Float lowLimit) {
		
		if (resultPrice == null || basePrice == null || lowLimit == null) return null;
		
		return (resultPrice / basePrice) / (lowLimit / 100) * 100;
	}
	
	/**
	 * A값 적용 낙찰율 조회
	 * @param aPrice
	 * @param resultPrice
	 * @param basePrice
	 * @param lowLimit
	 * @return
	 */
	public Float getSoldRate(Float aPrice, Float resultPrice, Float basePrice, Float lowLimit) {
		
		if (resultPrice == null || basePrice == null || lowLimit == null) return null;
		
		return (float) (((((resultPrice-aPrice)/(lowLimit*0.01))+aPrice)/basePrice)*100);
	}
	
	/**
	 * 순공사원가 낙찰율 조회
	 * @param costPrice
	 * @param resultPrice
	 * @param basePrice
	 * @param lowLimit
	 * @return
	 */
	public Double getSoldCostRate(Double costPrice, Float resultPrice) {
		
		if (resultPrice == null) return null;
		
		return (Double) (((resultPrice/costPrice)/0.98)*100);
	}
	
	
	/**
	 * 낙찰율 조회
	 * 
	 * @param resultPrice 낙찰금액
	 * @param basePrice 기초금액
	 * @param lowLimit 하한율
	 * @return
	 */
	public String getSoldRateString(Float resultPrice, Float basePrice, Float lowLimit) {
		
		if (resultPrice == null || basePrice == null || lowLimit == null) return null;
		if (resultPrice == 0 || basePrice == 0 || lowLimit == 0) return null;
		
		return String.format("%.4f", getSoldRate(resultPrice, basePrice, lowLimit));
	}
	
	/**
	 * A값 있는 경우 낙찰율 조회
	 * @param aPrice
	 * @param resultPrice
	 * @param basePrice
	 * @param lowLimit
	 * @return
	 */
	public String getSoldRateString(Float aPrice, Float resultPrice, Float basePrice, Float lowLimit) {
		
		if (aPrice == null || resultPrice == null || basePrice == null || lowLimit == null) return null;
		if (aPrice == 0 || resultPrice == 0 || basePrice == 0 || lowLimit == 0) return null;
		
		return String.format("%.4f", getSoldRate(aPrice, resultPrice, basePrice, lowLimit));
	}

	/**
	 * 기초대비율 = 투찰금액/기초금액
	 * @param bidPrice
	 * @param basePrice
	 * @return
	 */
	public Float getBagicRate(Float bidPrice, Float basePrice) {
		
		if (basePrice == null || bidPrice == null) return null;
		if (basePrice == 0 || bidPrice == 0) return null;
		
		return (bidPrice / basePrice) * 100;
	}

	/**
	 * 기초대비율 = 투찰금액/기초금액
	 * @param bidPrice
	 * @param basePrice
	 * @return
	 */
	public String getBagicRateString(Float bidPrice, Float basePrice) {
		
		if (basePrice == null || bidPrice == null) return null;
		if (basePrice == 0 || bidPrice == 0) return null;
		
		return basePrice > 0 && bidPrice > 0
				? String.format("%.4f", getBagicRate(bidPrice, basePrice)) : "";
	}
	
	
	/**
	 * 예가 정보 조회
	 * 
	 * @param tempPrePrice
	 * @return
	 */
	public ResultDataMap getPrePriceInfo(ResultDataMap tempPrePrice) {
		
		// 복수예가 결과 정보
		ResultDataMap prePriceInfo = new ResultDataMap();
		
		// 복수예가 목록 정보
		ResultDataList prePriceList = new ResultDataList();
		
		// 추첨 개수
		int rotteryCount = 0;
		
		// 복수예가편차 합계
		double totalDeclination = 0;
		
		// 리스트로 변환
		for (int i = 1; i <= 15; i++) {
			
			ResultDataMap prePrice = new ResultDataMap();
			
			if (tempPrePrice != null && (tempPrePrice.get("price" + i) != null)) {
				
				prePrice.put("number", i);
				prePrice.put("price", tempPrePrice.get("price" + i));
				prePrice.put("percentage", tempPrePrice.get("percentage" + i));
				if(tempPrePrice.get("count" + i)==null){
					prePrice.put("count", 0);
				}else{
					prePrice.put("count", tempPrePrice.get("count" + i));
				}
				
				// 편차
				Double percentage = prePrice.getDouble("percentage");
				
				// 편차가 있는 경우 아래 설정
				if (percentage > -1) {
					
					Double declination = percentage - 100;
					prePrice.put("declination", declination);

					// 편차가 0이 아니면 추첨 개수 추가 및 복수예가합계 추가
					if (percentage != 0) {
						totalDeclination += declination;
						rotteryCount++;
					}
				}
				
			} else {

				prePrice.put("number", i);
				prePrice.put("price", 0);
				prePrice.put("percentage", 100);
				prePrice.put("count", 0);
			}
			
			prePriceList.add(prePrice);
		}
		
		// 추첨수대로 오름차순 정렬
		ResultDataSort.sortIntegerDesc(prePriceList, "count");
		
		// 최대 추첨 개수 조회
		int maxRotteryCount = getMaxRotteryCount(rotteryCount);
		
		// 추첨복수예가 설정
		for (int i = 0; i < maxRotteryCount; i++) {
			ResultDataMap prePrice = prePriceList.get(i);
			
			// 추첨복수예가 여부
			prePrice.put("rottery", true);
		}
		
		// 복수예가 순번대로 재정렬
		ResultDataSort.sortInteger(prePriceList, "number");
		
		// 복수예가목록 설정
		prePriceInfo.put("prePriceList", prePriceList);
		
		// 복수예가편차 합계 설정
		prePriceInfo.put("totalDeclination", totalDeclination);
		
		return prePriceInfo;
	}
	
	/**
	 * 최대 추첨개수 조회
	 * 
	 * @param rotteryCount 추첨 개수 (15개 복수예가 중 사정율이 100%가 아닌 개수)
	 * @return
	 */
	public int getMaxRotteryCount(int rotteryCount) {
		if (rotteryCount >= 11 && rotteryCount <= 15) {
			return 4;
		} else if (rotteryCount >= 4 && rotteryCount <= 10) {
			return 3;
		} else {
			return 0;
		}
	}
	
	/**
	 * RankList가 구분자를 사용한 RowData이기 때문에 Split 하여 일반적인 Collection 객체화 시켜줌
	 * 
	 */
	public ResultDataList decodeRankList(ResultDataMap noticeBase, String rankList) {
		return decodeRankList(noticeBase, rankList, false);
	}
	
	/**
	 * RankList가 구분자를 사용한 RowData이기 때문에 Split 하여 일반적인 Collection 객체화 시켜줌
	 * 
	 * - 단, 기존에 등록된 데이터 자체도 정규화 되지 않았기 때문에 RankList의 사이즈는 보장 할 수 없음
	 * - 단, 11개 배열 기준으로 작업을 진형하였고 추가적인 이슈는 if else 떡칠로 수용은 가능할 것으로 판단됨
	 * - 단, 사이즈가 일정하지 않아 배열 조회 전 배열 길이 검증 로직을 방어 코드로 추가하였음
	 * 
	 * 건투를 빕니다..... ㅡ,.ㅡ
	 * 
	 * - noticeBase : 공고 기본 정보 (아래 key에 해당 되는 데이터는 반드시 있어야 함)
	 *                * noticeNumber : 공고번호
	 *                * basePrice : 기초금액
	 *                * prePrice : 예정금액
	 *                * noticeLowLimit : 하한율 
	 *                * noticeOrgan : 공고 기관 일련번호
	 * - rankList : 참여 업체 Low 스트링
	 * 
	 * @param noticeBase
	 * @param rankList
	 * 
	 * @return
	 * 
	 * - ResultDataMap에 등록되는 데이터는 아래 정의된 key로 조회 가능
	 * noticeNumber : 공고번호
	 * bidGrade : 등급
	 * bizNumber : 사업자 번호
	 * companyName : 업체명
	 * companyCeo : 대표자명
	 * bidPrice : 투찰금액
	 * trateByYega : 예가 대비 투찰율
	 * rotRateByBase : 기초 대비 투찰율
	 * rotNumber : 추첨 번호
	 * bidYear : 투찰 연도
	 * bidMonth : 투찰 월
	 * bidDayTime : 투찰 일 시간
	 * etc : 비고
	 * bidDate : 투찰일시
	 * bidTime : 투찰시간
	 * 
	 */
	public ResultDataList decodeRankList(ResultDataMap noticeBase, String rankList, boolean isCompanyUpdate) {
		
		ResultDataList joinCompanyList = new ResultDataList();
		
		logger.debug("rankList : " + rankList);
		
		String[] companyArr = StringUtils.split(rankList, "\t\n");
		
		logger.debug("join company length : " + companyArr.length);
		
		if (companyArr != null) {
			for (String companyInfo : companyArr) {
				String[] companyInfoArr = StringUtils.splitPreserveAllTokens(companyInfo, "|");
				
				logger.debug("join company info length : " + companyInfoArr.length);
				
				ResultDataMap companyMap = new ResultDataMap();
				
				// 공고 번호 세팅
				companyMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
				
				logger.debug("noticeNumber : " + noticeBase.getString("noticeNumber"));
				
				// 정상적이 데이터의 경우는 8번째 항목이 비어있다..
				// 8번째 항목(비고란)의 내용 : '낙찰하한선 미달','예가초과','해당지역 아님','적격점수미달'...
				
				logger.debug("noticeBase.basePrice : " + noticeBase.getString("basePrice"));
				logger.debug("noticeBase.noticeLowLimit : " + noticeBase.getString("noticeLowLimit"));
				
				// 등급
				if (companyInfoArr.length > 0) {
					logger.debug("companyInfoArr[0] - bidGrade : " + StringUtils.trim(companyInfoArr[0]));
					companyMap.put("bidGrade", StringUtils.trim(companyInfoArr[0]));
				}
				
				// 사업자 번호
				if (companyInfoArr.length > 1) {
					logger.debug("companyInfoArr[1] - bizNumber : " + StringUtils.trim(companyInfoArr[1]));
					companyMap.put("bizNumber", StringUtils.trim(companyInfoArr[1]));
				}
				
				// 업체명
				if (companyInfoArr.length > 2) {
					logger.debug("companyInfoArr[2] - companyName : " + StringUtils.trim(companyInfoArr[2]));
					companyMap.put("companyName", StringUtils.trim(companyInfoArr[2]));
				}
				
				// 대표자명
				if (companyInfoArr.length > 3) {
					logger.debug("companyInfoArr[3] - companyCeo : " + StringUtils.trim(companyInfoArr[3]));
					companyMap.put("companyCeo", StringUtils.trim(companyInfoArr[3]));
				}
				
				// 투찰금액
				if (companyInfoArr.length > 4) {
					logger.debug("companyInfoArr[4] - bidPrice : " + StringUtils.trim(companyInfoArr[4]));
					companyMap.put("bidPrice", StringUtils.trim(companyInfoArr[4]));
				}
				
				// 예가대비 투찰율
				if (StringUtils.equals(noticeBase.getString("noticeOrgan"), "2")) {
					if (StringUtils.isNotEmpty(companyMap.getString("bidPrice"))&&StringUtils.isNotEmpty(companyMap.getString("prePrice"))) {
						
						// 한국전력 예가대비 투찰율인 경우 (투찰금액 / 예정가격) * 100
						Long bidPrice = companyMap.getLong("bidPrice");
						Long prePrice = noticeBase.getLong("prePrice");
						String trateByYega = String.format("%.3f", ((double)bidPrice / (double)prePrice) * 100);
						logger.debug("companyInfoArr[5-1] - trateByYega : " + StringUtils.trim(companyInfoArr[5]));
						companyMap.put("trateByYega", Double.parseDouble(trateByYega));
					}
					
				} else {
					if (companyInfoArr.length > 5 && NumberUtils.isNumber(StringUtils.trim(companyInfoArr[5]))) {
						try {
							logger.debug("companyInfoArr[5-2] - trateByYega : " + StringUtils.trim(companyInfoArr[5]));
							String trateByYega = String.format("%.3f", Double.parseDouble(StringUtils.trim(companyInfoArr[5])));
							
							companyMap.put("trateByYega", Double.parseDouble(trateByYega));
							
						} catch (NumberFormatException nfe) {
							logger.debug(nfe);
							companyMap.put("trateByYega", null);
						}
					}
					
				}
				logger.debug(companyMap.getString("companyCeo"));
				// 기초대비 투찰율 (투찰금액 / 기초금액 ) * 100
				if (StringUtils.isNotEmpty(companyMap.getString("bidPrice"))
						&& StringUtils.isNotEmpty(noticeBase.getString("basePrice"))) {
					
					Long bidPrice = companyMap.getLong("bidPrice");
					Long prePrice = noticeBase.getLong("basePrice");
					String trateByBase = String.format("%.4f", ((double)bidPrice / (double)prePrice) * 100);
					
					companyMap.put("trateByBase", trateByBase);
					
				}
				
				// 기초대비 사정율 --> 투찰금액 /  기초금액 / LowLimit * 100; 
				if (StringUtils.isNotEmpty(noticeBase.getString("noticeLowLimit"))
						&& StringUtils.isNotEmpty(noticeBase.getString("basePrice"))) {
					
					// 기존 데이터 자체가 병맛이라 여긴 NullPointException에 대한 방어 코드를 넣어줌....
					// - Try ~ Catch로 예외처리를 할까하다가 Null처리를 예외로 하는게 뭔가 좀 어색해서... 걍 if else로 고고고~
					if (StringUtils.isNotEmpty(companyMap.getString("bidPrice"))
							&& StringUtils.isNotEmpty(noticeBase.getString("basePrice"))
							&& StringUtils.isNotEmpty(noticeBase.getString("noticeLowLimit"))) {
						
						/*Long bidPrice = companyMap.getLong("bidPrice");
						Long prePrice = noticeBase.getLong("basePrice");*/
						Double bidPrice = companyMap.getDouble("bidPrice");
						Double prePrice = noticeBase.getDouble("basePrice");
						Double noticeLowLimit = noticeBase.getDouble("noticeLowLimit");
						String rotRateByBase = String.format("%.4f", bidPrice / prePrice / noticeLowLimit * 100 * 100);
						String noticeCostYn = noticeBase.getString("noticeCostYn");
						Double costPrice = noticeBase.getDouble("costPrice");
						
						//순공사원가 산식 변경,2020-8-21
						if(noticeCostYn.equals("Y")){
							rotRateByBase = String.format("%.4f",getSoldCostRate(costPrice, companyMap.getFloat("bidPrice")));
						}
						//A값 있는 경우 산식 변경,2019-08-23
						else if(StringUtils.isNotEmpty(noticeBase.getString("aPrice"))){
							Double aPrice = noticeBase.getDouble("aPrice");
							if(aPrice>0){
								rotRateByBase = String.format("%.4f", ((((bidPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/prePrice)*100);
							}
						}
						
						companyMap.put("rotRateByBase", rotRateByBase);
					}
				}
				
				// 추첨 번호
				if (companyInfoArr.length > 6) {
					logger.debug("companyInfoArr[6] - rotNumber : " + StringUtils.trim(companyInfoArr[6]));
					companyMap.put("rotNumber", StringUtils.trim(companyInfoArr[6]));
				}
				
				
				// 투찰 연도
				if (companyInfoArr.length > 7) {
					logger.debug("companyInfoArr[7] - bidYear : " + StringUtils.trim(companyInfoArr[7]));
					companyMap.put("bidYear", StringUtils.trim(companyInfoArr[7]));
				}
				
				// 투찰 월
				if (companyInfoArr.length > 8) {
					logger.debug("companyInfoArr[8] - bidMonth : " + StringUtils.trim(companyInfoArr[8]));
					companyMap.put("bidMonth", StringUtils.trim(companyInfoArr[8]));
				}
				
				// 투찰 일 시간
				if (companyInfoArr.length > 9) {
					logger.debug("companyInfoArr[9] - bidDayTime : " + StringUtils.trim(companyInfoArr[9]));
					companyMap.put("bidDayTime", StringUtils.trim(companyInfoArr[9]));
				}
				
				// 비고
				if (companyInfoArr.length > 10) {
					logger.debug("companyInfoArr[10] - etc : " + StringUtils.trim(companyInfoArr[10]));
					companyMap.put("etc", StringUtils.trim(companyInfoArr[10]));
				}
				
				// 투찰일시
				if (StringUtils.isNotEmpty(companyMap.getString("bidYear"))
						|| StringUtils.isNotEmpty(companyMap.getString("bidMonth"))
						|| StringUtils.isNotEmpty(companyMap.getString("bidDayTime"))) {
					
					String bidDate = "";
					
					bidDate += companyMap.getString("bidYear");
					bidDate += ".";
					bidDate += companyMap.getString("bidMonth");
					bidDate += ".";
					
					String[] bidDayTimeArr = StringUtils.split(companyMap.getString("bidDayTime"), " ");
					
					if(bidDayTimeArr != null && bidDayTimeArr.length > 0){
						bidDate += bidDayTimeArr[0];
					}
					
					logger.debug("bidDate : " + bidDate);
					companyMap.put("bidDate", bidDate);
					
				}
				
				// 투찰시간
				if (StringUtils.isNotEmpty(companyMap.getString("bidDayTime"))) {
					
					String[] split = StringUtils.split(companyMap.getString("bidDayTime"), " ");
					if(split.length > 1){
						String bidTime = split[1];
						logger.debug("bidTime : " + bidTime);
						companyMap.put("bidTime", bidTime);
					}
					
				}
				
				// 비고
//					logger.debug("companyInfoArr[10] - bigo : " + StringUtils.trim(companyInfoArr[7]));
//					String bigo = StringUtils.trim(companyInfoArr[7]);
				
				//060922 ljs  나라장터 개찰결과 포맷변경에따른 추가
//					if (StringUtils.contains(bigo, "20")) {
//						
//						if (StringUtils.isNotEmpty(companyInfoArr[9])) {
//							bigo = StringUtils.trim(companyInfoArr[9]);
//						} else {
//							bigo = null;
//						}
//						
//					}
				
//					if (StringUtils.equals(bigo, "낙찰하한선 미달")
//							|| StringUtils.equals(bigo, "낙찰하한가미만")) {
//						bigo = "낙미";
//					}
				
//					companyMap.put("bigo", bigo);
				
				//logger.debug("add company : " + companyMap);
				//System.out.println("add company : " + companyMap);
				
				joinCompanyList.add(companyMap);
			}
		}
		
		return joinCompanyList;
	}
	
	
	/**
	 * @param bizNum : 사업자번호
	 * @return : 대상테이블명
	 */
	public String getTCompanyNumberName(String paramBizNum) {
		String bizNum = paramBizNum.replaceAll("-", "");
		String tableNm = "TCompany_Number";

		//사업자번호를 쪼개어 개찰정보를 가져올 테이블을 만든다.
		int check0 =  Integer.parseInt(Character.toString(bizNum.charAt(0)));
		int check1 =  Integer.parseInt(Character.toString(bizNum.charAt(1)));
		int check2 =  Integer.parseInt(Character.toString(bizNum.charAt(2)));

		if(check0 < 3 ) {
			  tableNm += bizNum.charAt(0)+"_"+(check0 + check1+ check2)%2;
		} else {
		  tableNm += bizNum.charAt(0);
		}
		return tableNm;
	}
}
