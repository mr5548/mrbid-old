package kr.co.mrbid1.svc.analysis.service;

import java.math.BigDecimal;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.collection.ResultDataSort;
import anselm.core.process.exception.ProcessDataDuplicateException;
import anselm.core.process.exception.ProcessDataEmptyException;
import anselm.core.process.exception.ProcessDataNotEqualCountException;
import anselm.core.process.exception.ProcessResultException;



@Service("analysisMngService")
public class AnalysisMngService extends MrbidAbstractService {

	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Value("${sms.callback}")
	private String smsCallBack;
	
	/**
	 * 분석 공고 지역 제한에 포함되는지 여부
	 * 
	 * @param paramMap
	 * @return
	 */
	public String getAnalysisHasLocalLimitYn(ParamMap paramMap) {
		return mrbidSql.string("AnalysisMng.getAnalysisHasLocalLimitYn", paramMap);
	}
	
	/**
	 * 테스트용 쿼리 호출용
	 * 
	 */
	public String getTestString(ParamMap paramMap){
		return mrbidSql.string("AnalysisMng.getTestString", paramMap);
	}
	
	/**
	 * 분석 공고 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisAnnouncementList(ParamMap paramMap) {
		
		ResultDataList announcementList =  mrbidSql.list("AnalysisMng.getAnalysisAnnouncementList", paramMap);
		ResultDataList myBoxCountList = null;
		
		// 마이박스 카운트 정보 조회
		if (CollectionUtils.isNotEmpty(announcementList)) {

			List<Integer> numberList = new ArrayList<Integer>();
			
			for (ResultDataMap announcement : announcementList) {
				
				logger.debug(announcement.getInteger("number"));
				
				//동가업체 확인
				String has_member_color = announcement.getString("has_member_color");
				if(has_member_color.equals("")){
					ParamMap tempMap = new ParamMap();
					tempMap.setParameter("number",announcement.getString("number"));
					tempMap.setParameter("Result_Price",announcement.getLong("resultPrice"));
					
					
					int totalCount =  mrbidSql.count("AnalysisMng.getEqualsPrice", tempMap);
					if(totalCount>0){
						announcement.put("eqColor", "yellow");
						if(announcement.getLong("resultPrice")==0){
							//재입찰
							announcement.put("eqColor", "black");
						}
					}
				}
				
				numberList.add(announcement.getInteger("number"));
				
				//개찰인 경우사정률 계산
				if(StringUtils.isNotBlank(announcement.getString("companyName"))){
				
					// 복수예가 기본 정보 조회
					ResultDataMap prePriceInfo =  mrbidSql.one("Announcement.getPrePrice", announcement);
					
					// 복수예가 기본 정보가 있으면 가격 정보 재설정
	
					logger.debug("복수예가 기본");
					
					if (prePriceInfo != null) {
						
						// 기초 금액 재설정
						if (StringUtils.isNotEmpty(prePriceInfo.getString("basePrice"))) {
							announcement.put("basePrice", prePriceInfo.getLong("basePrice"));
						}
						
						// 예정 가격 재설정
						if (StringUtils.isNotEmpty(prePriceInfo.getString("prePrice"))) {
							announcement.put("prePrice", prePriceInfo.getLong("prePrice"));
						}
					}
					// 사정율 설정
					if (announcement.getLong("basePrice") > 0) {
						Float prePrice = announcement.getFloat("prePrice");
						Float basePrice = announcement.getFloat("basePrice");
						
						announcement.put("confirmRateString", announcementHelper.getConfirmRate(basePrice, prePrice));
					}
					
					logger.debug(announcement.get("confirmRateString"));
				}
			}
			
			ParamMap myBoxParamMap = new ParamMap();
			myBoxParamMap.setParameter("keyBaseTableList", numberList);
			myBoxParamMap.setParameter("master", paramMap.getString("master"));
			myBoxParamMap.setParameter("analysisManagerIdx", paramMap.getInteger("analysisManagerIdx"));
			myBoxParamMap.setParameter("server_seq", paramMap.getString("server_seq"));
			
			myBoxCountList = mrbidSql.list("AnalysisMng.getAnalysisAnnouncementMyBoxCountList", myBoxParamMap);
			
			// 공고 정보와 개수 정보를 병합
			if (CollectionUtils.isNotEmpty(myBoxCountList)) {

				for (ResultDataMap announcement : announcementList) {
					for (ResultDataMap myBoxCount : myBoxCountList) {
						
						if (StringUtils.equals(announcement.getString("number"), myBoxCount.getString("keyBaseTable"))) {
							
							Integer totalMyboxCnt = myBoxCount.getInteger("totalMyboxCnt", 0); // 마이박스 총개수
							Integer priceChkCnt = myBoxCount.getInteger("priceChkCnt", 0); // 가격 제시 개수
							Integer priceNotChkCnt = myBoxCount.getInteger("priceNotChkCnt", 0); // 가격 미제시 개수
							Integer memoChkCnt = myBoxCount.getInteger("memoChkCnt", 0); // 메모 등록 개수
							Integer memoNotChkCnt = myBoxCount.getInteger("memoNotChkCnt", 0); // 메모 미등록 개수
							Integer memoAllChkCnt = myBoxCount.getInteger("memoAllChkCnt", 0); // 메모 등록 전체 개수-2017.12.05
							Integer alphaNotChkCnt = myBoxCount.getInteger("alphaNotChkCnt", 0); // 알파비 미제시 개수-2017.12.05
							
							
							announcement.put("totalMyboxCnt", totalMyboxCnt); 
							announcement.put("priceChkCnt", priceChkCnt);
							announcement.put("priceNotChkCnt", priceNotChkCnt);
							announcement.put("memoChkCnt", memoChkCnt);
							announcement.put("memoNotChkCnt", memoNotChkCnt);
							announcement.put("memoAllChkCnt", memoAllChkCnt);
							announcement.put("alphaNotChkCnt", alphaNotChkCnt);
							
							// 마이박스 처리 완료 여부
							if (totalMyboxCnt == priceChkCnt + memoChkCnt) {
								announcement.put("myBoxCompleteYn", "Y");
							} else {
								announcement.put("myBoxCompleteYn", "N");
							}
							
						}
						
					}
				}
			}
		}
		
		return announcementList;
	}

	/**
	 * 분석 공고 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisAnnouncementListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisAnnouncementListTotalCount", paramMap);
	}
	
	/**
	 * 분석 공고 상세 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisAnnouncementDetail(ParamMap paramMap) {
		return mrbidSql.one("AnalysisMng.getAnalysisAnnouncementDetail", paramMap);
	}
	
	/**
	 * 분석 공고 마이박스 목록 조회
	 * 
	 * @param paramMap
	 * @param noticeLowLimit 
	 * @param basePrice 
	 * @return
	 */
	public ResultDataList getAnalysisAnnouncementMyBoxList(ParamMap paramMap, Double basePrice, Double noticeLowLimit) {
		//MyBox
		ResultDataList myBoxList = mrbidSql.list("AnalysisMng.getAnalysisAnnouncementMyBoxList", paramMap);

		if (basePrice != null && noticeLowLimit != null) {
			Double tempValue = basePrice * (noticeLowLimit * 0.01);

			logger.debug("tempValue : " + tempValue);
			
			if (tempValue != null && tempValue > 0D) {
				
				for (ResultDataMap myBox : myBoxList) {
					//문자열 잘못 들어가는 경우 있어서 변경 처리함.2020-10-16
					myBox.put("mbPrice", myBox.getString("mbPrice").replace("\t", "").replaceAll(" ", ""));
					String mbPriceStr = myBox.getString("mbPrice");

					logger.debug("myBox.mbPriceStr : " + mbPriceStr);
					
					if (mbPriceStr != null && StringUtils.isNotEmpty(mbPriceStr)
							&& !StringUtils.equals(mbPriceStr, "0")) {
						
						Double mbPrice = myBox.getDouble("mbPrice");
						Double percent = (mbPrice / tempValue) * 100;
						
						//A값 확인후 산식 적용,2019-08-23
						//과거 사정율을 입력 안하고 있던 로직으로 계산식으로 조회 유지함.
						Double aPrice = paramMap.getDouble("aPrice");
						if(aPrice>0){
							percent = ((((mbPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
						}
						
						//순공사원가 확인후 산식 적용,2020-6-15
						Double costPrice = paramMap.getDouble("costPrice");
						String costPriceYn = myBox.getString("costPriceYn");
						if(costPriceYn.equals("Y")){
							percent = ((mbPrice/costPrice)/0.98)*100;
						}
						
						logger.debug("percent : " + percent);
						
						myBox.put("percent", String.format("%.4f", percent));
					}
				}
			}
		}
		
		return myBoxList;
	}
	
	/**
	 * 알파비>공고 모든 차수 중복값 확인용,2018-2-8 이현희 차장 요청
	 * @param paramMap
	 * @param basePrice
	 * @param noticeLowLimit
	 * @return
	 */
	public ResultDataList getAnalysisAnnouncementMyBoxListAuto(ParamMap paramMap, Double basePrice, Double noticeLowLimit) {
		Double aPrice = 0.0;
		if(paramMap.getParameter("aPrice")!=null){
			aPrice = paramMap.getDouble("aPrice");
		}; //A값,2019-08-29
		
		//MyBox
		ResultDataList myBoxList = mrbidSql.list("AnalysisMng.getAnalysisAnnouncementMyBoxListAuto", paramMap);

		if (basePrice != null && noticeLowLimit != null) {
			Double tempValue = basePrice * (noticeLowLimit * 0.01);

			logger.debug("tempValue : " + tempValue);
			
			if (tempValue != null && tempValue > 0D) {
				
				for (ResultDataMap myBox : myBoxList) {
					
					String mbPriceStr = myBox.getString("mbPrice");

					logger.debug("myBox.mbPriceStr : " + mbPriceStr);
					
					if (mbPriceStr != null && StringUtils.isNotEmpty(mbPriceStr)
							&& !StringUtils.equals(mbPriceStr, "0")) {
						
						Double mbPrice = myBox.getDouble("mbPrice");
						Double percent = (mbPrice / tempValue) * 100;
						
						//A값 있는경우 산식 변경 2019-08-29
						if(aPrice>0){
							percent = ((((mbPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
						}
						
						//percent = (Double) (((mbPrice/costPrice)/0.98)*100);
						
						logger.debug("percent : " + percent);
						
						myBox.put("percent", String.format("%.4f", percent));
					}
				}
			}
		}
		
		return myBoxList;
	}
	
	/**
	 * 전체회원 > 분석 공고 마이박스 목록 조회(분석서비스 선택안된경우 포함)
	 * @param paramMap
	 * @param basePrice
	 * @param noticeLowLimit
	 * @return
	 */
	public ResultDataList getAnalysisAnnouncementMyBoxList2(ParamMap paramMap, Double basePrice, Double noticeLowLimit) {
		//MyBox
		ResultDataList myBoxList = mrbidSql.list("AnalysisMng.getAnalysisAnnouncementMyBoxList2", paramMap);

		if (basePrice != null && noticeLowLimit != null) {
			Double tempValue = basePrice * (noticeLowLimit * 0.01);

			logger.debug("tempValue : " + tempValue);
			
			if (tempValue != null && tempValue > 0D) {
				
				for (ResultDataMap myBox : myBoxList) {
					
					String mbPriceStr = myBox.getString("mbPrice");

					logger.debug("myBox.mbPriceStr : " + mbPriceStr);
					
					if (mbPriceStr != null && StringUtils.isNotEmpty(mbPriceStr)
							&& !StringUtils.equals(mbPriceStr, "0")) {
						
						Double mbPrice = myBox.getDouble("mbPrice");
						Double percent = (mbPrice / tempValue) * 100;
						
						logger.debug("percent : " + percent);
						
						myBox.put("percent", String.format("%.4f", percent));
					}
				}
			}
		}
		
		return myBoxList;
	}
	
	/**
	 * 자동금액 상세정보
	 * @param paramMap
	 * @param basePrice
	 * @param noticeLowLimit
	 * @param testType : R-분석관, T-vip테스트용
	 * @return
	 */
	public ResultDataList getMyBoxMemberList(ParamMap paramMap, Double basePrice, Double noticeLowLimit,String testType) {
		ResultDataList myBoxList = new ResultDataList();
		
		if(testType.equals("R")){
			myBoxList = mrbidSql.list("AnalysisMng.getMyBoxMemberList", paramMap);
		}else{
			myBoxList = mrbidSql.list("AnalysisMng.getMyBoxMemberListT", paramMap);
		}
		
		return myBoxList;
	}
	
	/**
	 * 유료회원 > 자동금액 > 3일전~현재 사정율확인(중복제거용)
	 * @param paramMap
	 * @param basePrice
	 * @param noticeLowLimit
	 * @return
	 */
	public ResultDataList getMyBoxMemberList2(Double basePrice, Double noticeLowLimit) {
		ResultDataList myBoxList = new ResultDataList();
		myBoxList = mrbidSql.list("AnalysisMng.getMyBoxMemberList2");
		return myBoxList;
	}
	
	/**
	 * 분석 공고 마이박스 목록 조회(테스트용)
	 * 
	 * @param paramMap
	 * @param noticeLowLimit 
	 * @param basePrice 
	 * @return
	 */
	public ResultDataList getAnalysisAnnouncementMyBoxListT(ParamMap paramMap, Double basePrice, Double noticeLowLimit) {
		Double aPrice = 0.0;
		if(paramMap.getParameter("aPrice")!=null){
			aPrice = paramMap.getDouble("aPrice");
		}; //A값,2019-08-29
		
		//MyBox
		ResultDataList myBoxList = mrbidSql.list("AnalysisMng.getAnalysisAnnouncementMyBoxListT", paramMap);

		if (basePrice != null && noticeLowLimit != null) {
			Double tempValue = basePrice * (noticeLowLimit * 0.01);

			logger.debug("tempValue : " + tempValue);
			
			if (tempValue != null && tempValue > 0D) {
				
				for (ResultDataMap myBox : myBoxList) {
					
					String mbPriceStr = myBox.getString("mbTprice");

					logger.debug("myBox.mbPriceStr : " + mbPriceStr);
					
					if (mbPriceStr != null && StringUtils.isNotEmpty(mbPriceStr)
							&& !StringUtils.equals(mbPriceStr, "0")) {
						
						Double mbPrice = myBox.getDouble("mbTprice");
						Double percent = (mbPrice / tempValue) * 100;
						
						//A값 확인후 산식 적용
						if(aPrice>0){
							percent = ((((mbPrice-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100;
						}
						
						logger.debug("percent : " + percent);
						
						myBox.put("percent", String.format("%.4f", percent));
					}
				}
			}
		}
		
		return myBoxList;
	}
	
	/**
	 * 분석 공고 수정
	 * 
	 * @param paramMap
	 */
	public void updateAnalysisAnnouncement(ParamMap paramMap) {
		
		ResultDataMap adminInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminName", adminInfo.getString("name"));
		
		Integer resCnt = mrbidSql.update("AnalysisMng.updateAnalysisAnnouncement", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 개수가 다릅니다.");
		}
	}
	
	/**
	 * 대표면허,지역,공고기관
	 * @param paramMap
	 */
	public void insertTNoticeSaber(ParamMap paramMap) {
		Integer resCnt = mrbidSql.insert("AnalysisMng.insertTNoticeSaber", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 개수가 다릅니다.");
		}
	}
	
	/**
	 * 자동금액 검수여부 수정
	 * @param paramMap
	 */
	public void updateAnalysisAnnouncement2(ParamMap paramMap) {
		
		ResultDataMap adminInfo = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminInfo.getString("idx"));
		
		Integer resCnt = mrbidSql.update("AnalysisMng.updateAnalysisAnnouncement2", paramMap);
		
		resCnt = mrbidSql.update("AnalysisMng.insertTNoticeBaseAuto", paramMap); //2018.3.26 자동금액 설정 관리자 기능
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 개수가 다릅니다.");
		}
	}

	/**
	 * 분석 공고 마이박스 메모 일괄 수정
	 * 
	 * @param paramMap
	 */
	public void updateAnalysisAnnouncementMyBoxMemo(ParamMap paramMap) {
		
		paramMap.put("keyBaseTableList", paramMap.getIntegerList("number[]"));
		
		mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBoxMemo", paramMap);
	}
	
	/**
	 * 분석 공고 마이박스 수정
	 * 소수점 둘째자리 까지 동일한 사정률 있는지 체크
	 * @param paramMap
	 */
	public void analysisAnnouncementMyBoxUpdate(ParamMap paramMap) {
		
		List<String> mbmbNumList = paramMap.getStringList("mbNum");
		List<String> mbPriceList = paramMap.getStringList("mbPrice");
		List<String> mbMemoList = paramMap.getStringList("mbMemo");
		List<String> mbPercentList = paramMap.getStringList("percent");
		List<String> autoNumList = paramMap.getStringList("autoNum");
		List<String> orgPriceList = paramMap.getStringList("orgPrice");
		List<String> alphaMemoList = paramMap.getStringList("alphaMemoValue"); //선메모
		List<String> prCheckList = paramMap.getStringList("prCheckValue"); //고정사정율
		List<String> mbPriceTmpList = paramMap.getStringList("mbPrice_tmp");    //비교금액1
		List<String> costPriceTmpList = paramMap.getStringList("costPrice_tmp"); //순공사원가 적용금액2
		List<String> costPriceYnList = paramMap.getStringList("costPrice_yn"); //순공사원가 분석금액 사용:Y
		
		String isResult = (paramMap.getString("isResult")).trim();
		Double aPrice = paramMap.getDouble("aPrice"); //A값,2019-08-23
		Double costPriceVal = paramMap.getDouble("costPriceVal"); //순공사원가
		Double basePrice = paramMap.getDouble("basePrice");
		Double noticeLowLimit = paramMap.getDouble("noticeLowLimit");
		String companyName = (paramMap.getString("companyName")).trim(); //개찰업체명
		
		Map<String,String[]> checkMap = new HashMap<String, String[]>();
		DecimalFormat format = new DecimalFormat("###.00");
		//소수점 둘째자리 까지 동일한 사정률이 있는지 체크
		//+- 0.0494 동일한 사정률이(사이에 있는경우)있는지 체크,2015-12-09
//		for(ResultDataMap mybox : myboxList){
//			if(StringUtils.isNotBlank(mybox.getString("percent"))){
//				String[] data = {mybox.getString("mbNum") , mybox.getString("percent"), mybox.getString("mbPrice")};
//				checkMap.put(new BigDecimal(mybox.getString("percent")).setScale(2, BigDecimal.ROUND_FLOOR).toString(), data);
//			}
//		}
		if (mbmbNumList != null) {
			
			ParamMap updateParamMap = new ParamMap();
			
			updateParamMap.put("mbNum", paramMap.getInteger("mbNum"));
			updateParamMap.put("keyBaseTable", paramMap.getInteger("keyBaseTable"));
			
			for (int i = 0; i < mbmbNumList.size(); i++) {
				String mbNum = mbmbNumList.get(i);
				String mbPrice = mbPriceList.get(i);
				if(mbPrice==null||mbPrice==""){
					mbPrice = "0";
				}
				
				String mbMemo = mbMemoList.get(i);
				String mbPercent = mbPercentList.get(i);
				String autoNum = autoNumList.get(i);
				String orgPrice = orgPriceList.get(i);
				String mbPriceTmp = mbPriceTmpList.get(i);
				String costPriceTmp = costPriceTmpList.get(i);
				String costPriceYn = costPriceYnList.get(i);
				String alphaMemo = "N";
				if(alphaMemoList!=null) alphaMemo = alphaMemoList.get(i);
				String prCheck = "N";
				if(prCheckList!=null) prCheck = prCheckList.get(i);
				
				/*paramMap.setParameter("costPriceYn",costPriceYn);
				paramMap.setParameter("costPriceVal",costPriceVal);*/
				
				//분석금액만 있는 경우 사정율 계산, 2019-08-23
				//웹에서 사정율로만 입력하기로 함.순공사원가는 사정율 계산안하기로 함.(구분할수 없어서) 2020-06-15
				if(StringUtils.isNotBlank(mbPrice) && StringUtils.isBlank(mbPercent)){
					if(Double.parseDouble(mbPrice)>0){
						if(aPrice>0){
							mbPercent = String.format("%.4f", ((((Double.parseDouble(mbPrice)-aPrice)/(noticeLowLimit*0.01))+aPrice)/basePrice)*100);
						}else{
							mbPercent = String.format("%.4f", Double.parseDouble(mbPrice) / (basePrice * (noticeLowLimit * 0.01)) * 100);
						}		
					}
				}
						
				
				if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
					//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
					float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.00494);
					float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.00494);
//					String compareValue = new BigDecimal(mbPercent).setScale(2, BigDecimal.ROUND_FLOOR).toString();
					
					//선택된 공고에 해당하는 모든차수 값 중복 안되도록함.2018-2-8 이현희 차장 요청
					ResultDataList myboxList = this.getAnalysisAnnouncementMyBoxListAuto(paramMap, paramMap.getDouble("basePrice"), paramMap.getDouble("noticeLowLimit"));
					
					for(ResultDataMap mybox : myboxList){
						if(StringUtils.isNotBlank(mybox.getString("percent"))){
							String[] data = {mybox.getString("mbNum") , mybox.getString("percent"), mybox.getString("mbPrice"), mybox.getString("percent")};
//							checkMap.put(new BigDecimal(mybox.getString("percent")).setScale(2, BigDecimal.ROUND_FLOOR).toString(), data);
							//checkMap.put(mybox.getString("percent"), data);
							float tempPercent = Float.parseFloat(data[3]);
							if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
								if(!StringUtils.equals(mbNum, data[0])){
									throw new ProcessResultException(data[1] 
																		+" 의 사정율("+String.format("%,d",  Long.parseLong(data[2]))+") 로 먼저 제시되었습니다.");
								}
							}
						}
					}//end for 352
					
					//같은금액 확인-순공사원가 업체별 구분 할수 없슴,2020-9-15
					if(costPriceVal>0){
						for(ResultDataMap mybox : myboxList){
							if(StringUtils.isNotBlank(mybox.getString("mbPrice"))){
								String[] data = {mybox.getString("mbNum") , mybox.getString("percent"), mybox.getString("mbPrice"), mybox.getString("percent")};
								Double tempPrice = Double.parseDouble(data[2]);
								if((Double.parseDouble(mbPrice)-1000)<=tempPrice && (Double.parseDouble(mbPrice)+1000)>=tempPrice){
									if(!StringUtils.equals(mbNum, data[0])){
										throw new ProcessResultException("투찰금액("+String.format("%,d",  Long.parseLong(data[2]))+") 로 먼저 제시되었습니다.");
									}
								}
							}
						}//end for 352
					}
					
//					if(checkMap.get(compareValue) != null ){
//						String[] data = checkMap.get(compareValue);
//						
//						if(!StringUtils.equals(mbNum, data[0])){
//							throw new ProcessResultException(data[1] 
//																+" 의 사정율("+String.format("%,d",  Long.parseLong(data[2]))+") 로 먼저 제시되었습니다.");
//						}
//					}
				}//end if 346
				
				updateParamMap.put("mbNum", mbNum);
				updateParamMap.put("mbPrice", mbPrice);
				updateParamMap.put("mbMemo", mbMemo);
				updateParamMap.put("confirmRate", mbPercent);
				updateParamMap.put("alphaMemo", alphaMemo);
				updateParamMap.put("prCheck", prCheck); //고정사정율
				updateParamMap.put("mbPriceTmp", mbPriceTmp);
				updateParamMap.put("costPriceTmp", costPriceTmp);
				updateParamMap.put("costPriceYn", costPriceYn);
				
				//자동금액 제시건이면 금액이 같으면 저장 안함
				if(!autoNum.equals("")){
					if(!mbPrice.equals(orgPrice)){
						//금액이 다르면 저장함...제시시간을 입력시간으로 변경함
						
						//개찰안된 경우만 이력삭제함
						if(!isResult.equals("Y")||companyName.equals("재입찰")){
							mrbidSql.insert("AnalysisMng.insertMyBoxAutoDelete", updateParamMap); //자동이력건 삭제전에 이력추가
							mrbidSql.delete("AnalysisMng.deleteAnalysisAnnouncementMyBoxAuto", updateParamMap); //자동이력건 삭제
						}
						mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBoxAuto", updateParamMap);
						mrbidSql.insert("AnalysisMng.insertMyBoxHst", updateParamMap); //이력추가
						
						//2020-06-19
						//금액 삭제된 경우 이력 삭제
						if(costPriceVal>0 && (costPriceYn.equals("Y")||Double.parseDouble(mbPrice)==0)){
							mrbidSql.delete("AnalysisMng.deleteMyboxPrice", updateParamMap);
						}
						
						if(costPriceVal>0 && costPriceYn.equals("Y")){
							mrbidSql.insert("AnalysisMng.insertMyboxPrice", updateParamMap); //순공사원가 관련 이력추가
						}
						
						
						
					}else if(mbPrice.equals(orgPrice) && (mbMemo.length()>0 && !mbMemo.equals(""))){
						//금액 같고.. 메모가 있으면 메모는 수정되도록함.
						mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBoxAutoMemo", updateParamMap);
					}
				}else{
					mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBox", updateParamMap);
					mrbidSql.insert("AnalysisMng.insertMyBoxHst", updateParamMap); //이력추가
					
					//2020-06-19
					//금액 삭제된 경우 이력 삭제
					if(costPriceVal>0 && (costPriceYn.equals("Y")||Double.parseDouble(mbPrice)==0)){
						mrbidSql.delete("AnalysisMng.deleteMyboxPrice", updateParamMap);
					}
					
					if(costPriceVal>0 && costPriceYn.equals("Y")){
						mrbidSql.insert("AnalysisMng.insertMyboxPrice", updateParamMap); //순공사원가 관련 이력추가
					}
					
					if(prCheck.equals("Y")){
						mrbidSql.delete("AnalysisMng.deleteMyboxCheck", updateParamMap);
						mrbidSql.insert("AnalysisMng.insertMyboxCheck", updateParamMap); //고정사정율 이력추가
					}else if(prCheck.equals("N")){
						mrbidSql.delete("AnalysisMng.deleteMyboxCheck", updateParamMap);
					}
				}
			}//end for
			
			//순공사원가 분석금액 확인
			Integer costCnt = mrbidSql.count("AnalysisMng.isCostPrice", updateParamMap); 
			
			if(costCnt>0){
				updateParamMap.setParameter("costPrice_yn","Y");
				mrbidSql.update("AnalysisMng.updateCostBaseCon", updateParamMap);
			}else{
				updateParamMap.setParameter("costPrice_yn","N");
				mrbidSql.update("AnalysisMng.updateCostBaseCon", updateParamMap);
			}
		}
	}
	
	/**
	 * vip테스트 > 분석 공고 마이박스 수정
	 * 소수점 둘째자리 까지 동일한 사정률 있는지 체크
	 * @param paramMap
	 */
	public void analysisAnnouncementMyBoxUpdateT(ParamMap paramMap) {
		
		List<String> mbmbNumList = paramMap.getStringList("mbNum");
		List<String> mbPriceList = paramMap.getStringList("mbPrice");
//		List<String> mbMemoList = paramMap.getStringList("mbMemo");
		List<String> mbPercentList = paramMap.getStringList("percent");
		
		ResultDataList myboxList = this.getAnalysisAnnouncementMyBoxListT(paramMap, paramMap.getDouble("basePrice"), paramMap.getDouble("noticeLowLimit"));

		Map<String,String[]> checkMap = new HashMap<String, String[]>();
		DecimalFormat format = new DecimalFormat("###.00");
		if (mbmbNumList != null) {
			
			ParamMap updateParamMap = new ParamMap();
			
			updateParamMap.put("mbNum", paramMap.getInteger("mbNum"));
			
			for (int i = 0; i < mbmbNumList.size(); i++) {
				String mbNum = mbmbNumList.get(i);
				String mbPrice = mbPriceList.get(i);
//				String mbMemo = mbMemoList.get(i);
				String mbPercent = mbPercentList.get(i);
				
				if(StringUtils.isNotBlank(mbPercent) && !StringUtils.equals("0", mbPercent)){
					//+- 0.00494 사이에 있는경우, 동일한 사정률이있는지 체크,2015-12-09
					float tempMbPercent1 = (float) (Float.parseFloat(mbPercent)+0.00494);
					float tempMbPercent2 = (float) (Float.parseFloat(mbPercent)-0.00494);
					
					for(ResultDataMap mybox : myboxList){
						if(StringUtils.isNotBlank(mybox.getString("percent"))){
							String[] data = {mybox.getString("mbNum") , mybox.getString("percent"), mybox.getString("mbTprice"), mybox.getString("percent")};
							float tempPercent = Float.parseFloat(data[3]);
							if(tempMbPercent1>=tempPercent && tempMbPercent2<=tempPercent){
								if(!StringUtils.equals(mbNum, data[0])){
									throw new ProcessResultException(data[1] 
																		+" 의 사정율("+String.format("%,d",  Long.parseLong(data[2]))+") 로 먼저 제시되었습니다.");
								}
							}
						}
					}
				}
				updateParamMap.put("mbNum", mbNum);
				updateParamMap.put("mbPrice", mbPrice);
//				updateParamMap.put("mbMemo", mbMemo);
				updateParamMap.put("confirmRate", mbPercent);
				
				mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBoxVip", updateParamMap);
				mrbidSql.insert("AnalysisMng.insertMyBoxVipHst", updateParamMap); //이력추가
			}
		}
	}
	
	/**
	 * 분석 공고 마이박스 수정
	 * 소수점 둘째자리 까지 동일한 사정률 있는지 체크
	 * @param paramMap
	 */
	public void analysisAnnouncementMyBoxCopy(ParamMap paramMap) {
		
		Integer keyBaseTable = paramMap.getInteger("corrtKeyBaseTable");
		List<Integer> mbNumList = paramMap.getIntegerList("chkMbNum");

		ParamMap copyParamMap = new ParamMap();
		copyParamMap.put("keyBaseTable", keyBaseTable);
		copyParamMap.put("mbNumList", mbNumList);
		
		// 기존에 등록된 값이 있으면 삭제 대상 목록 조회
		ResultDataList myBoxList = mrbidSql.list("AnalysisMng.getAnalysisAnnouncementMyBoxListByMbNumList", copyParamMap);
		
		if (myBoxList != null && myBoxList.size() > 0) {
			
			List<Integer> mbUserNumList = new ArrayList<Integer>();
			
			for (ResultDataMap myBox : myBoxList) {
				mbUserNumList.add(myBox.getInteger("mbUserNum"));
			}
			
			copyParamMap.put("mbUserNumList", mbUserNumList);
			
			// 기존에 등록된 값이 있으면 삭제
			mrbidSql.delete("AnalysisMng.deleteAnalysisAnnouncementMyBoxCopy", copyParamMap);
		}
		
		// 마이박스 복사
		mrbidSql.insert("AnalysisMng.insertAnalysisAnnouncementMyBoxCopy", copyParamMap);
		mrbidSql.insert("AnalysisMng.insertMyBoxCopyHst", copyParamMap); //이력추가
	}

	/**
	 * 분석 공고 마이박스 삭제
	 * 
	 * @param paramMap
	 */
	public void analysisAnnouncementMyBoxDelete(ParamMap paramMap) {
		mrbidSql.delete("AnalysisMng.deleteAnalysisAnnouncementMyBox", paramMap);
	}
	
	/**
	 * 분석 공고 마이박스 선택 삭제
	 * @param paramMap
	 */
	public void analysisAnnouncementMyBoxDeleteList(ParamMap paramMap) {
		paramMap.put("mbNumList", paramMap.getIntegerList("chkMbNum"));
	
		mrbidSql.delete("AnalysisMng.deleteAnalysisAnnouncementMyBoxList", paramMap);
	}

	/**
	 * 마이박스 자동금액 등록
	 * @param updateParamMap
	 */
	public void updateMyBoxVip(ParamMap updateParamMap) {
		mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBoxVip", updateParamMap);
		mrbidSql.insert("AnalysisMng.insertMyBoxVipHst", updateParamMap); //이력추가
	}
	
	/**
	 * 자동금액 다중 테스트 > 마이박스 금액 등록
	 * @param updateParamMap
	 */
	public void insertMyBoxVipMul(ParamMap updateParamMap) {
		mrbidSql.insert("AnalysisMng.insertMyBoxVipMul", updateParamMap);
	}
	
	/**
	 * Real(vip) > 마이박스 자동금액 등록
	 * @param updateParamMap
	 */
	public void updateMyBoxVipReal(ParamMap updateParamMap) {
		mrbidSql.update("AnalysisMng.updateAnalysisAnnouncementMyBoxVipReal", updateParamMap);
		mrbidSql.insert("AnalysisMng.insertMyBoxAutoHst", updateParamMap); //이력추가
	}
	
	public void updateMyboxPrice(ParamMap updateParamMap) {
		mrbidSql.delete("AnalysisMng.deleteMyboxPrice", updateParamMap);
		mrbidSql.insert("AnalysisMng.insertMyboxPrice", updateParamMap); //순공사원가 관련 이력추가
	}
	
	public void updateMyboxPriceTest(ParamMap updateParamMap) {
		mrbidSql.delete("AnalysisMng.deleteMyboxPriceTest", updateParamMap);
		mrbidSql.insert("AnalysisMng.insertMyboxPriceTest", updateParamMap); //순공사원가 관련 이력추가
	}
	
	public Integer isCostPrice(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.isCostPrice", paramMap);
	}
	
	/*
	 * 자동등록 > 마이박스 오류등록
	 */
	public void insertMyBoxVipErr(ParamMap updateParamMap) {
		mrbidSql.insert("AnalysisMng.insertMyBoxVipErr", updateParamMap);
	}
	
	/**
	 * 알파비 테스트 제시가1순위 등록
	 * @param updateParamMap
	 */
	public void insertTestBidNakchal(ParamMap updateParamMap) {
		mrbidSql.insert("AnalysisMng.insertTestBidNakchal", updateParamMap);
	}
	
	/*
	 * 자동등록 결과 등록
	 */
	public void insertMyBoxVipResult(ParamMap updateParamMap) {
		mrbidSql.insert("AnalysisMng.insertMyBoxVipResult", updateParamMap);
	}
	
	/**
	 * 예가 추첨 정보 등록
	 * @param updateParamMap
	 */
	public void insertPrePrice(ParamMap updateParamMap) {
		mrbidSql.insert("AnalysisMng.insertPrePrice", updateParamMap);
	}
	
	/**
	 * 알파원(비드용) > 공고번호 기준-예가 15개 결과 이력저장
	 */
	public void insertPriceA1(ParamMap updateParamMap) {
		// 기존 예가 정보 삭제
		mrbidSql.delete("AnalysisMng.deletePriceA1", updateParamMap);
		
		mrbidSql.insert("AnalysisMng.insertPriceA1", updateParamMap);
	}
	
	/**
	 * 알파원(비드용) > 공고번호 기준-예가 15개 결과 이력저장(신규)
	 */
	public void insertPriceA1V2(ParamMap updateParamMap) {
		// 기존 예가 정보 삭제
		mrbidSql.delete("AnalysisMng.deletePriceA1V2", updateParamMap);
		
		mrbidSql.insert("AnalysisMng.insertPriceA1V2", updateParamMap);
	}
	
	/**
	 * 자동등록 결과 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMyboxVipResultList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getMyboxVipResultList", paramMap);
	}
	
	/**
	 * 낙찰 관리 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisSuccessBidManageList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnalysisSuccessBidManageList", paramMap);
	}
	
	/**
	 * 낙찰 관리 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisSuccessBidManageListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisSuccessBidManageListTotalCount", paramMap);
	}
	
	/**
	 * 낙찰 현황 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisSuccessBidStatusList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnalysisSuccessBidStatusList", paramMap);
	}
	
	/**
	 * 낙찰 현황 목록 개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getAnalysisSuccessBidStatusListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisSuccessBidStatusListTotalCount", paramMap);
	}
	
	/**
	 * 낙찰 현황 목록 총 개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getAnalysisSuccessBidStatusListAllCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisSuccessBidStatusListAllCount", paramMap);
	}
	
	/**
	 * 낙찰 현황 목록 총 금액 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public String getAnalysisSuccessBidStatusListTotalPrice(ParamMap paramMap) {
		return mrbidSql.string("AnalysisMng.getAnalysisSuccessBidStatusListTotalPrice", paramMap);
	}
	
	public String getAnalysisSuccessBidStatusListTotalPrice2(ParamMap paramMap) {
		return mrbidSql.string("AnalysisMng.getAnalysisSuccessBidStatusListTotalPrice2", paramMap);
	}
	
	public String getAnalysisSuccessBidStatusListTotalPrice3(ParamMap paramMap) {
		return mrbidSql.string("AnalysisMng.getAnalysisSuccessBidStatusListTotalPrice3", paramMap);
	}
	

	/**
	 * 낙찰 현황 상세 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisSuccessBidStatus(ParamMap paramMap) {
		return mrbidSql.one("AnalysisMng.getAnalysisSuccessBidStatus", paramMap);
	}
	
	/**
	 * 낙찰 현황 등록
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertAnalysisSuccessBidStatus(ParamMap paramMap) {
		
		String[] checkBox = paramMap.getParameterValues("nackChalData");
		String[] phoneArr = null;

		if(paramMap.getParameter("phoneStr")!=null){
			phoneArr = paramMap.getParameter("phoneStr").split(",");
		}
		
		
		
		DecimalFormat df = new DecimalFormat("###,###");
		
		if(checkBox != null){
			for(String splitStr : checkBox){
				String[] data = StringUtils.splitPreserveAllTokens(splitStr, "&");
				
				ParamMap insertMap = new ParamMap();
				for(String dataMapStr : data){
					String[] map = StringUtils.splitPreserveAllTokens(dataMapStr, "=");
					insertMap.setParameter(map[0], map[1]);
				}
				// 이미 등록된 건인지 체크
				if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", insertMap) > 0){
					throw new ProcessDataDuplicateException("공고번호 "+insertMap.getString("noticeNumber")+"는 이미 낙찰 등록된 공고입니다.");
				}
				mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", insertMap);
				
				String trMsg = "낙찰:"+df.format(insertMap.getDouble("nakchalPrice"))+" "+insertMap.getParameter("bidManager")+"/"+insertMap.getParameter("mpBidinManager")+" "+insertMap.getParameter("companyName")+" "+insertMap.getParameter("license");
				
				
				//낙찰문자보내기(2019-11-18)
				insertMap.setParameter("trMsg",trMsg);
				insertMap.setParameter("trCallback","0314848878");
				for(String phoneStr : phoneArr){
					insertMap.setParameter("trPhone",phoneStr);
					mrbidSql.insert("AnalysisMng.insertMyboxSms", insertMap);
				}
			}
			
		}else{
			// 이미 등록된 건인지 체크
			if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", paramMap) > 0){
				throw new ProcessDataDuplicateException("이미 낙찰 등록된 공고입니다.");
			}
			mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", paramMap);
			
			String trMsg = "낙찰:"+df.format(paramMap.getDouble("nakchalPrice"))+" "+paramMap.getParameter("bidManager")+"/"+paramMap.getParameter("mpBidinManager")+" "+paramMap.getParameter("companyName")+" "+paramMap.getParameter("license");
			
			//낙찰문자보내기(2019-11-18)
			paramMap.setParameter("trMsg",trMsg);
			paramMap.setParameter("trCallback","0314848878");
			
			for(String phoneStr : phoneArr){
				paramMap.setParameter("trPhone",phoneStr);
				mrbidSql.insert("AnalysisMng.insertMyboxSms", paramMap);
			}
		}
	}
	
	/**
	 * 낙찰 현황 등록 (수동)
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertAnalysisSuccessBidStatus2(ParamMap paramMap) {
		
		String[] checkBox = paramMap.getParameterValues("nackChalData");
		String[] phoneArr = null;
		String[] phoneArr2 = null;
		if(paramMap.getParameter("phoneStr")!=null){
			phoneArr = paramMap.getParameter("phoneStr").split(",");
			//2023-09-11 영업담당자 번호 추가 발송
			phoneArr2 = new String[phoneArr.length+1];
			System.arraycopy(phoneArr, 0, phoneArr2, 0, phoneArr.length);
			phoneArr2[phoneArr.length] = mrbidSql.string("AnalysisMng.getDamdangPhone", paramMap);
		}
		
		
		
		DecimalFormat df = new DecimalFormat("###,###");
		
		if(checkBox != null){
			for(String splitStr : checkBox){
				String[] data = StringUtils.splitPreserveAllTokens(splitStr, "&");
				
				ParamMap insertMap = new ParamMap();
				for(String dataMapStr : data){
					String[] map = StringUtils.splitPreserveAllTokens(dataMapStr, "=");
					insertMap.setParameter(map[0], map[1]);
				}
				// 이미 등록된 건인지 체크
				if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", insertMap) > 0){
					throw new ProcessDataDuplicateException("공고번호 "+insertMap.getString("noticeNumber")+"는 이미 낙찰 등록된 공고입니다.");
				}
				mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", insertMap);
				
				String trMsg = "낙찰:"+df.format(insertMap.getDouble("nakchalPrice"))+" "+insertMap.getParameter("bidManager")+"/"+insertMap.getParameter("mpBidinManager")+" "+insertMap.getParameter("companyName")+" "+insertMap.getParameter("license");
				
				
				//낙찰문자보내기(2019-11-18)
				insertMap.setParameter("trMsg",trMsg);
				insertMap.setParameter("trCallback","0314848878");
				for(String phoneStr : phoneArr2){
					phoneStr = String.valueOf(phoneStr);
					insertMap.setParameter("trPhone",phoneStr);
					mrbidSql.insert("AnalysisMng.insertMyboxSms", insertMap);
				}
			}
			
		}else{
			// 이미 등록된 건인지 체크
			if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", paramMap) > 0){
				throw new ProcessDataDuplicateException("이미 낙찰 등록된 공고입니다.");
			}
			mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", paramMap);
			
			String trMsg = "낙찰:"+df.format(paramMap.getDouble("nakchalPrice"))+" "+paramMap.getParameter("bidManager")+"/"+paramMap.getParameter("mpBidinManager")+" "+paramMap.getParameter("companyName")+" "+paramMap.getParameter("license");
			
			//낙찰문자보내기(2019-11-18)
			paramMap.setParameter("trMsg",trMsg);
			paramMap.setParameter("trCallback","0314848878");
			
			for(String phoneStr : phoneArr2){
				phoneStr = String.valueOf(phoneStr);
				paramMap.setParameter("trPhone",phoneStr);
				mrbidSql.insert("AnalysisMng.insertMyboxSms", paramMap);
			}
		}
	}
	
	/**
	 * 미낙찰 현황 등록
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertAnalysisSuccessBidNoStatus(ParamMap paramMap) {
		
		String[] checkBox = paramMap.getParameterValues("nackChalData");
		DecimalFormat df = new DecimalFormat("###,###");
		
		if(checkBox != null){
			for(String splitStr : checkBox){
				String[] data = StringUtils.splitPreserveAllTokens(splitStr, "&");
				
				ParamMap insertMap = new ParamMap();
				for(String dataMapStr : data){
					String[] map = StringUtils.splitPreserveAllTokens(dataMapStr, "=");
					insertMap.setParameter(map[0], map[1]);
				}
				
				
				
				// 이미 등록된 건인지 체크
				if(mrbidSql.count("AnalysisMng.preCheckAnalysisNoBidStatus", insertMap) > 0){
					throw new ProcessDataDuplicateException("공고번호 "+insertMap.getString("noticeNumber")+"는 이미 미낙찰 등록된 공고입니다.");
				}
				mrbidSql.insert("AnalysisCompany.insertAnalysisCompanyBidNot2", insertMap);
			}
		}	
//		}else{
//			// 이미 등록된 건인지 체크
//			if(mrbidSql.count("AnalysisMng.preCheckAnalysisSuccessBidStatus", paramMap) > 0){
//				throw new ProcessDataDuplicateException("이미 미낙찰 등록된 공고입니다.");
//			}
//			mrbidSql.insert("AnalysisMng.insertAnalysisSuccessBidStatus", paramMap);
//			
//			String trMsg = "낙찰:"+df.format(paramMap.getInteger("nakchalPrice"))+" "+paramMap.getParameter("bidManager")+" "+paramMap.getParameter("companyName")+" "+paramMap.getParameter("license");
//		}
	}

	/**
	 * 낙찰 현황 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	public void updateAnalysisSuccessBidStatus(ParamMap paramMap) {
		mrbidSql.update("AnalysisMng.updateAnalysisSuccessBidStatus", paramMap);
	}
	
	/**
	 * 낙찰 현황 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public void deleteAnalysisSuccessBidStatus(ParamMap paramMap) {
		mrbidSql.delete("AnalysisMng.deleteAnalysisSuccessBidStatus", paramMap);
	}
	
	/**
	 * 1순위 투찰가 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisFirstBidPriceList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnalysisFirstBidPriceList", paramMap);
	}
	
	//낙찰등록 확인
	public Integer getNakChalCount(ResultDataMap paramMap) {
		return mrbidSql.count("AnalysisMng.getNakChalCount", paramMap);
	}
	
	/**
	 * 1순위 투찰가 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisFirstBidPriceListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisFirstBidPriceListTotalCount", paramMap);
	}
	
	/**
	 * 1순위 근사치 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisFirstApproxList(ParamMap paramMap) {
		
		ResultDataList resultList = null;
				
		if(!StringUtils.isEmpty(paramMap.getString("vipTest"))){
			resultList = getCompanyRankListVip(mrbidSql.list("AnalysisMng.getAnalysisFirstApproxListVip", paramMap),paramMap);
		}else{
			resultList = getCompanyRankList(mrbidSql.list("AnalysisMng.getAnalysisFirstApproxList", paramMap), paramMap);
		}

		return resultList;
	}
	
	/**
	 * (Real)1순위 근사치 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
    public ResultDataList getAnalysisFirstApproxListReal(ParamMap paramMap) {
		return getCompanyRankListReal(mrbidSql.list("AnalysisMng.getAnalysisFirstApproxListReal", paramMap), paramMap);
	}
	
	/**
	 * 1순위 근사치 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisFirstApproxListTotalCount(ParamMap paramMap) {
		if(!StringUtils.isEmpty(paramMap.getString("vipTest"))){
			return mrbidSql.count("AnalysisMng.getAnalysisFirstApproxListTotalCountVip", paramMap);
		}else{
			return mrbidSql.count("AnalysisMng.getAnalysisFirstApproxListTotalCount", paramMap);
		}
	}
	
	/**
	 * 사용자 > 자동금액 1순위 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFrontFirstRealList(ParamMap paramMap) {
		return getCompanyRankListReal(mrbidSql.list("AnalysisMng.getFrontFirstList", paramMap), paramMap);
	}
	
	/**
	 * 근사치 대기함 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisApproxBoxList(ParamMap paramMap) {
		ResultDataList biddingManageList = mrbidSql.list("AnalysisMng.getAnalysisApproxBoxList", paramMap);
		
		if (CollectionUtils.isNotEmpty(biddingManageList)) {
			
			List<String> noticeNumberList = new ArrayList<String>();
			
			ParamMap joinRankParamMap = new ParamMap();
			
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				noticeNumberList.add(biddingManage.getString("noticeNumber"));
				
			}
			
			joinRankParamMap.setParameter("noticeNumberList", noticeNumberList);
			
			// 참여 업체 정보 세팅
			Map<String, ResultDataList> joinCompanyListMap = new HashMap<String, ResultDataList>();
			ResultDataList joinRankList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageJoinCompanyList", joinRankParamMap);
			
			if (CollectionUtils.isNotEmpty(joinRankList)) {
				for (ResultDataMap joinRank : joinRankList) {

					// 공고 번호
					String noticeNumber = joinRank.getString("noticeNumber");
					
					// 문제의 rankList 조회
					String rankList = joinRank.getString("rankList");
					
					// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
					ResultDataList joinCompanyList = announcementHelper.decodeRankList(joinRank, rankList);
					
					joinCompanyListMap.put(noticeNumber, joinCompanyList);
				}
			}
			
			// 등급 및 투찰 금액 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				
				String noticeNumber = biddingManage.getString("noticeNumber");
				
				Float resultPrice = biddingManage.getFloat("resultPrice");
				Float basePrice = biddingManage.getFloat("basePrice");
				Float noticeLowLimit = biddingManage.getFloat("noticeLowLimit");
				biddingManage.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				
				
				// 참여업체 맵에 등록된 업체 목록 조회
				ResultDataList joinCompanyList = joinCompanyListMap.get(noticeNumber);
					
				if (CollectionUtils.isNotEmpty(joinCompanyList)) {
					
					for (ResultDataMap joinCompany : joinCompanyList) {
						//사업자번호로 검색
						if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
							// 등급 설정
							biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
							// 투찰금액 설정
							biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
						}
						
						//업체명 검색
						if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
							if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
								
								// 등급 설정
								biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
								// 투찰금액 설정
								biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
							}
						}
						
						Float myBidPrice = biddingManage.getFloat("bidPrice");
						biddingManage.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					}
					
					// 총 참여 업체 수 세팅
					biddingManage.put("joinCompanyCnt", joinCompanyList.size());
					//logger.debug("joinCompanyCnt : " + biddingManage.getString("joinCompanyCnt"));
				}
			}
		}
		
		return biddingManageList;
	}
	
	/**
	 * 회원사 개찰정보 - batch
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisApproxBoxListJob(ParamMap paramMap) {
		ResultDataList biddingManageList = mrbidSql.list("AnalysisMng.getAnalysisApproxBoxList", paramMap);
		
		if (CollectionUtils.isNotEmpty(biddingManageList)) {
			
			List<String> noticeNumberList = new ArrayList<String>();
			
			ParamMap joinRankParamMap = new ParamMap();
			
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				noticeNumberList.add(biddingManage.getString("noticeNumber"));
				
			}
			
			joinRankParamMap.setParameter("noticeNumberList", noticeNumberList);
			
			// 참여 업체 정보 세팅
			Map<String, ResultDataList> joinCompanyListMap = new HashMap<String, ResultDataList>();
			ResultDataList joinRankList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageJoinCompanyList", joinRankParamMap);
			
			if (CollectionUtils.isNotEmpty(joinRankList)) {
				for (ResultDataMap joinRank : joinRankList) {

					// 공고 번호
					String noticeNumber = joinRank.getString("noticeNumber");
					
					// 문제의 rankList 조회
					String rankList = joinRank.getString("rankList");
					
					// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
					ResultDataList joinCompanyList = announcementHelper.decodeRankList(joinRank, rankList);
					
					joinCompanyListMap.put(noticeNumber, joinCompanyList);
				}
			}
			
			// 등급 및 투찰 금액 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				
				String noticeNumber = biddingManage.getString("noticeNumber");
				
				Float resultPrice = biddingManage.getFloat("resultPrice");
				Float basePrice = biddingManage.getFloat("basePrice");
				Float noticeLowLimit = biddingManage.getFloat("noticeLowLimit");
				biddingManage.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				
				
				// 참여업체 맵에 등록된 업체 목록 조회
				ResultDataList joinCompanyList = joinCompanyListMap.get(noticeNumber);
					
				if (CollectionUtils.isNotEmpty(joinCompanyList)) {
					
					for (ResultDataMap joinCompany : joinCompanyList) {
						//사업자번호로 검색
						if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
							// 등급 설정
							biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
							// 투찰금액 설정
							biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
						}
						
						//업체명 검색
						if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
							if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
								
								// 등급 설정
								biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
								// 투찰금액 설정
								biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
							}
						}
						
						Float myBidPrice = biddingManage.getFloat("bidPrice");
						biddingManage.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					}
				}
			}
		}
		
		return biddingManageList;
	}
	
	/**
	 * 근사치 대기함 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisApproxBoxListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisApproxBoxListTotalCount", paramMap);
	}
	
	/**
	 * 투찰 관리 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisBiddingManageList(ParamMap paramMap) {
//		ResultDataList biddingManageList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageList", paramMap);
		
		ResultDataList biddingManageList = getCompanyRankList(mrbidSql.list("AnalysisMng.getAnalysisBiddingManageList", paramMap), paramMap);
		/*if (CollectionUtils.isNotEmpty(biddingManageList)) {
			
			List<String> noticeNumberList = new ArrayList<String>();
			
			ParamMap joinRankParamMap = new ParamMap();
			
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				noticeNumberList.add(biddingManage.getString("noticeNumber"));
				
			}
			
			joinRankParamMap.setParameter("noticeNumberList", noticeNumberList);
			
			// 참여 업체 정보 세팅
			Map<String, ResultDataList> joinCompanyListMap = new HashMap<String, ResultDataList>();
			ResultDataList joinRankList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageJoinCompanyList", joinRankParamMap);
			
			if (CollectionUtils.isNotEmpty(joinRankList)) {
				for (ResultDataMap joinRank : joinRankList) {

					// 공고 번호
					String noticeNumber = joinRank.getString("noticeNumber");
					
					// 문제의 rankList 조회
					String rankList = joinRank.getString("rankList");
					
					// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
					ResultDataList joinCompanyList = announcementHelper.decodeRankList(joinRank, rankList);
					
					joinCompanyListMap.put(noticeNumber, joinCompanyList);
				}
			}
			
			// 등급 및 투찰 금액 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				
				String noticeNumber = biddingManage.getString("noticeNumber");
				
				Float resultPrice = biddingManage.getFloat("resultPrice");
				Float basePrice = biddingManage.getFloat("basePrice");
				Float noticeLowLimit = biddingManage.getFloat("noticeLowLimit");
				biddingManage.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				
				
				// 참여업체 맵에 등록된 업체 목록 조회
				ResultDataList joinCompanyList = joinCompanyListMap.get(noticeNumber);
					
				if (CollectionUtils.isNotEmpty(joinCompanyList)) {
					
					for (ResultDataMap joinCompany : joinCompanyList) {
						//사업자번호로 검색
						if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
							// 등급 설정
							biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
							// 투찰금액 설정
							biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
						}
						
						//업체명 검색
						if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
							if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
								
								// 등급 설정
								biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
								// 투찰금액 설정
								biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
							}
						}
						
						Float myBidPrice = biddingManage.getFloat("bidPrice");
						biddingManage.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					}
					
					// 총 참여 업체 수 세팅
					biddingManage.put("joinCompanyCnt", joinCompanyList.size());
					//logger.debug("joinCompanyCnt : " + biddingManage.getString("joinCompanyCnt"));
				}
			}
		}*/
		
		return biddingManageList;
	}
	
	/**
	 * 투찰순위
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCompanyRankList(ResultDataList biddingManageList, ParamMap paramMap) {
		ResultDataList newList = new ResultDataList();
		ResultDataList returnList = new ResultDataList();
		
		if (CollectionUtils.isNotEmpty(biddingManageList)) {
			
			List<String> noticeNumberList = new ArrayList<String>();
			
			ParamMap joinRankParamMap = new ParamMap();
			
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				noticeNumberList.add(biddingManage.getString("noticeNumber"));
				
			}
			
			joinRankParamMap.setParameter("noticeNumberList", noticeNumberList);
			
			// 참여 업체 정보 세팅
			Map<String, ResultDataList> joinCompanyListMap = new HashMap<String, ResultDataList>();
			ResultDataList joinRankList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageJoinCompanyList", joinRankParamMap);
			
			if (CollectionUtils.isNotEmpty(joinRankList)) {
				for (ResultDataMap joinRank : joinRankList) {

					// 공고 번호
					String noticeNumber = joinRank.getString("noticeNumber");
					
					// 문제의 rankList 조회
					String rankList = joinRank.getString("rankList");
					
					// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
					ResultDataList joinCompanyList = announcementHelper.decodeRankList(joinRank, rankList);
					
					joinCompanyListMap.put(noticeNumber, joinCompanyList);
				}
			}
			
			// 등급 및 투찰 금액 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				
				String noticeNumber = biddingManage.getString("noticeNumber");
				
				Float resultPrice = biddingManage.getFloat("resultPrice");
				Float basePrice = biddingManage.getFloat("basePrice");
				Float noticeLowLimit = biddingManage.getFloat("noticeLowLimit");
				Long confirmBidPrice = 0L; //낙찰가
				biddingManage.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				
				int miCompanySize = 0; //낙찰하한가 업체
				
				
				// 참여업체 맵에 등록된 업체 목록 조회
				ResultDataList joinCompanyList = joinCompanyListMap.get(noticeNumber);
				
				if (CollectionUtils.isNotEmpty(joinCompanyList)) {
					// 총 참여 업체 수 세팅
					biddingManage.put("joinCompanyCnt", joinCompanyList.size());
					int i=1, j=0, myRank=0, descRank=0;
					
					for (ResultDataMap joinCompany : joinCompanyList) {
						confirmBidPrice = joinCompany.getLong("bidPrice");
						
						if(joinCompany.getString("etc")!=null){
							if("예가초과".equals(joinCompany.getString("etc"))){
								miCompanySize++;
							}
						}
						
						//사업자번호로 검색
						if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
							// 등급 설정
							biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
							// 투찰금액 설정
							biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
						}
						
						//업체명 검색
						if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
							if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
								//대표자명 검색
								if (StringUtils.contains(joinCompany.getString("companyCeo", "##"), biddingManage.getString("mpPresident", "#"))) {
									// 등급 설정
									biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
									// 투찰금액 설정
									biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
								}
							}
						}
						
						//1순위 근사치에서 사용
						long limitPrice = 0L;
						if(biddingManage.getLong("limitPrice")!=null)
							limitPrice = biddingManage.getLong("limitPrice"); //낙찰하한가
						long mbPrice = 0L;
						if(biddingManage.getLong("mbPrice")!=null)
							mbPrice = biddingManage.getLong("mbPrice"); //제시가격
						
						if(limitPrice>0){
							//낙찰하한가보다 제시가격이 높은경우(1-5순위와 비교)
							if(limitPrice<mbPrice){
								long bidPrice = 0L;
								if(joinCompany.getLong("bidPrice")!=null){
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								}
								
								//투찰금액이 하한가 이상인지 확인(비교대상 재확인)
								if(joinCompany.getInteger("bidGrade")<=5 && limitPrice<bidPrice){
									j++;
									
									if(bidPrice<=mbPrice) {
										myRank++;
									}
									
									//1순위인지 확인
									if(j>0 && myRank==0){
										myRank = 1;
										break;
									}
									
									//최종순위 재확인
									if(j==5){
										if(bidPrice<mbPrice) {
											//5순위 이상값이면 초기화 처리
											myRank = 0;
										}else{
											//순위 재조정
											myRank++;
										}
									}
									
									if(bidPrice==mbPrice) {
										break;
									}
								}
							}else{
								//낙찰하한가보다 제시가격이 낮은경우(-5~-1순위와 비교)
								long bidPrice = 0L;
								if(joinCompany.getLong("bidPrice")!=null)
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								//투찰금액이 하한가 미만인지 확인(비교대상 재확인)
								if(joinCompany.getInteger("bidGrade")>biddingManage.getInteger("joinCompanyCnt")-5 && limitPrice>=bidPrice){
									if(bidPrice<=mbPrice) {
										descRank++;
									}
									
									i++;
								}
							}
						}
						
						Float myBidPrice = (float) 0;
						if(biddingManage.getFloat("bidPrice")!=null)
							myBidPrice = biddingManage.getFloat("bidPrice");
						biddingManage.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					}
					
					biddingManage.put("miCompanySize",miCompanySize);
					
					//제시가격 기준 (-)순위
					if(i>1){
						if(descRank>0){
							biddingManage.put("myRank",(descRank-i));
						}else{
							biddingManage.put("myRank",0);
						}
					}else{
						//제시가격 기준 (+)순위
						biddingManage.put("myRank",myRank);
					}
					
					//logger.debug("joinCompanyCnt : " + biddingManage.getString("joinCompanyCnt"));
					
					//2021-05-26 낙찰가, 제시가격 최종확인 (myRank=1일때)
					if(biddingManage.getInteger("myRank")==1){
						if(biddingManage.getLong("resultPrice")<biddingManage.getLong("mbPrice")) {
							biddingManage.put("myRank",0);//순위 초기화
						}
					}
				}
				
				
			}//end for
			
			//제시가순위 중복된경우 예외처리 - 2차로 순위 재정렬
			ArrayList<String> list = new ArrayList<String>();
			for (ResultDataMap map : biddingManageList) {
				list.add(map.getString("noticeNumber"));
			}
			
			//공고번호 중복제거
			HashSet<String> ht = new HashSet<String>();
			ht.addAll(list);
			list.clear();
			list.addAll(ht);
			
			//공고번호 기준
			for (String map : list) {
				ResultDataList tempList = new ResultDataList();
				for (ResultDataMap biddingManage : biddingManageList) {
					if(biddingManage.getString("mbPrice")==null||biddingManage.getString("mbPrice").equals("")){
						biddingManage.put("mbPrice","0");
					}
					
					if(map.equals(biddingManage.getString("noticeNumber"))){
						tempList.add(biddingManage);
					}
				}
				
				//제시가격으로 올림차순
				ResultDataSort.sortDouble(tempList, "mbPrice");
				
				//순위다시 넣기
				if(tempList.size()>0){
					int newMyRank=1;
					for (ResultDataMap biddingManage : tempList) {
						if(biddingManage.getInteger("myRank")!=null){
							if(newMyRank==1 && biddingManage.getInteger("myRank")>1){
								newMyRank = biddingManage.getInteger("myRank");
							}
							
							if(biddingManage.getInteger("myRank")>0){
								if(newMyRank==6){
									biddingManage.put("myRank",0);//6순위부터 초기화
								}else{
									biddingManage.put("myRank",newMyRank++);
								}
							}
						}
					}
					
				}
				
				returnList.addAll(tempList);
			}
			
			//순위로 조회
			if(paramMap.getString("searchGrade")!=""){
				int setRank = paramMap.getInteger("searchGrade");
				
				for (ResultDataMap biddingManage : biddingManageList) {
					
					if(biddingManage.getInteger("myRank") > 0 && biddingManage.getInteger("myRank")<=setRank){
						newList.add(biddingManage);
					}
				}
			}else{
				//전체검색
				newList.addAll(biddingManageList);
			}
		}
		
//		return biddingManageList;
		return newList;
	}
	
	/**
	 * (Real)투찰순위
	 * @param biddingManageList
	 * @return
	 */
	public ResultDataList getCompanyRankListReal(ResultDataList biddingManageList, ParamMap paramMap) {
		ResultDataList newList = new ResultDataList();
		ResultDataList returnList = new ResultDataList();
		
		if (CollectionUtils.isNotEmpty(biddingManageList)) {
			
			List<String> noticeNumberList = new ArrayList<String>();
			
			ParamMap joinRankParamMap = new ParamMap();
			
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				noticeNumberList.add(biddingManage.getString("noticeNumber"));
				
			}
			
			joinRankParamMap.setParameter("noticeNumberList", noticeNumberList);
			
			// 참여 업체 정보 세팅
			Map<String, ResultDataList> joinCompanyListMap = new HashMap<String, ResultDataList>();
			ResultDataList joinRankList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageJoinCompanyList", joinRankParamMap);
			
			if (CollectionUtils.isNotEmpty(joinRankList)) {
				for (ResultDataMap joinRank : joinRankList) {

					// 공고 번호
					String noticeNumber = joinRank.getString("noticeNumber");
					
					// 문제의 rankList 조회
					String rankList = joinRank.getString("rankList");
					
					// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
					ResultDataList joinCompanyList = announcementHelper.decodeRankList(joinRank, rankList);
					
					joinCompanyListMap.put(noticeNumber, joinCompanyList);
				}
			}
			
			// 등급 및 투찰 금액 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				
				String noticeNumber = biddingManage.getString("noticeNumber");
				
				Float resultPrice = biddingManage.getFloat("resultPrice");
				Float basePrice = biddingManage.getFloat("basePrice");
				Float noticeLowLimit = biddingManage.getFloat("noticeLowLimit");
				biddingManage.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				
				
				// 참여업체 맵에 등록된 업체 목록 조회
				ResultDataList joinCompanyList = joinCompanyListMap.get(noticeNumber);
				
				if (CollectionUtils.isNotEmpty(joinCompanyList)) {
					// 총 참여 업체 수 세팅
					biddingManage.put("joinCompanyCnt", joinCompanyList.size());
					int i=1, j=0, myRank=0, descRank=0;
					
					for (ResultDataMap joinCompany : joinCompanyList) {
						//사업자번호로 검색
						if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
							// 등급 설정
							biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
							// 투찰금액 설정
							biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
						}
						
						//업체명 검색
						if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
							if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
								
								// 등급 설정
								biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
								// 투찰금액 설정
								biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
							}
						}
						
						//1순위 근사치에서 사용
						long limitPrice = 0L;
						if(biddingManage.getLong("limitPrice")!=null)
							limitPrice = biddingManage.getLong("limitPrice"); //낙찰하한가
						long mbPrice = 0L;
						if(biddingManage.getLong("mbPrice")!=null)
							mbPrice = biddingManage.getLong("mbPrice"); //제시가격
						
						if(limitPrice>0){
							//낙찰하한가보다 제시가격이 높은경우(1-5순위와 비교)
							if(limitPrice<mbPrice){
								long bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								//투찰금액이 하한가 이상인지 확인(비교대상 재확인)
								if(joinCompany.getInteger("bidGrade")<=5 && limitPrice<bidPrice){
									j++;
									
									if(bidPrice<=mbPrice) {
										myRank++;
									}
									
									//1순위인지 확인
									if(j>0 && myRank==0){
										myRank = 1;
										break;
									}
									
									//최종순위 재확인
									if(j==5){
										if(bidPrice<mbPrice) {
											//5순위 이상값이면 초기화 처리
											myRank = 0;
										}else{
											//순위 재조정
											myRank++;
										}
									}
									
									if(bidPrice==mbPrice) {
										break;
									}
								}
							}else{
								//낙찰하한가보다 제시가격이 낮은경우(-5~-1순위와 비교)
								long bidPrice = 0L;
								if(joinCompany.getLong("bidPrice")!=null)
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								//투찰금액이 하한가 미만인지 확인(비교대상 재확인)
								if(joinCompany.getInteger("bidGrade")>biddingManage.getInteger("joinCompanyCnt")-5 && limitPrice>=bidPrice){
									if(bidPrice<=mbPrice) {
										descRank++;
									}
									
									i++;
								}
							}
						}
						
						Float myBidPrice = (float) 0;
						if(biddingManage.getFloat("bidPrice")!=null)
							myBidPrice = biddingManage.getFloat("bidPrice");
						biddingManage.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					}
					
					//제시가격 기준 (-)순위
					if(i>1){
						if(descRank>0){
							biddingManage.put("myRank",(descRank-i));
						}else{
							biddingManage.put("myRank",0);
						}
					}else{
						//제시가격 기준 (+)순위
						biddingManage.put("myRank",myRank);
					}
					
					//logger.debug("joinCompanyCnt : " + biddingManage.getString("joinCompanyCnt"));
				}
			}//end for
			
			//제시가순위 중복된경우 예외처리 - 2차로 순위 재정렬
			ArrayList<String> list = new ArrayList<String>();
			for (ResultDataMap map : biddingManageList) {
				list.add(map.getString("noticeNumber"));
			}
			
			//공고번호 중복제거
			HashSet<String> ht = new HashSet<String>();
			ht.addAll(list);
			list.clear();
			list.addAll(ht);
			
			//공고번호 기준
			for (String map : list) {
				ResultDataList tempList = new ResultDataList();
				for (ResultDataMap biddingManage : biddingManageList) {
					if(map.equals(biddingManage.getString("noticeNumber"))){
						tempList.add(biddingManage);
					}
				}
				
				//제시가격으로 올림차순
				ResultDataSort.sortDouble(tempList, "mbPrice");
				
				//순위다시 넣기
				if(tempList.size()>0){
					int newMyRank=1;
					for (ResultDataMap biddingManage : tempList) {
						if(newMyRank==1 && biddingManage.getInteger("myRank")>1){
							newMyRank = biddingManage.getInteger("myRank");
						}
						
						if(biddingManage.getInteger("myRank")>0){
							if(newMyRank==6){
								biddingManage.put("myRank",0);//6순위부터 초기화
							}else{
								biddingManage.put("myRank",newMyRank++);
							}
						}
					}
					
				}
				
				returnList.addAll(tempList);
		    }
		
			//순위로 조회
			if(paramMap.getString("searchGrade")!=""){
				int setRank = paramMap.getInteger("searchGrade");
				
				for (ResultDataMap biddingManage : returnList) {
					
					if(biddingManage.getInteger("myRank") > 0 && biddingManage.getInteger("myRank")<=setRank){
						newList.add(biddingManage);
					}
				}
			}else{
				//전체검색
				newList.addAll(biddingManageList);
			}
		}
		
		ResultDataSort.sortIntegerDesc(newList, "openBidTime");
		
//		return biddingManageList;
 		return newList;
	}
	
	/**
	 * VIP금액 > 투찰순위
	 * @param paramMap
	 * @return
	 */
	@SuppressWarnings("null")
	public ResultDataList getCompanyRankListVip(ResultDataList biddingManageList, ParamMap paramMap) {
		ResultDataList newList = new ResultDataList();
		ResultDataList returnList = new ResultDataList();
		
		if (CollectionUtils.isNotEmpty(biddingManageList)) {
			
			List<String> noticeNumberList = new ArrayList<String>();
			
			ParamMap joinRankParamMap = new ParamMap();
			
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				noticeNumberList.add(biddingManage.getString("noticeNumber"));
				
			}
			
			joinRankParamMap.setParameter("noticeNumberList", noticeNumberList);
			
			// 참여 업체 정보 세팅
			Map<String, ResultDataList> joinCompanyListMap = new HashMap<String, ResultDataList>();
			ResultDataList joinRankList = mrbidSql.list("AnalysisMng.getAnalysisBiddingManageJoinCompanyList", joinRankParamMap);
			
			if (CollectionUtils.isNotEmpty(joinRankList)) {
				for (ResultDataMap joinRank : joinRankList) {

					// 공고 번호
					String noticeNumber = joinRank.getString("noticeNumber");
					
					// 문제의 rankList 조회
					String rankList = joinRank.getString("rankList");
					
					// RankList decode - joinRank안에 필요로 하는 공고 기본 정보가 다 들어가 있음.
					ResultDataList joinCompanyList = announcementHelper.decodeRankList(joinRank, rankList);
					
					joinCompanyListMap.put(noticeNumber, joinCompanyList);
				}
			}
			
			// 등급 및 투찰 금액 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				
				String noticeNumber = biddingManage.getString("noticeNumber");
				
				Float resultPrice = biddingManage.getFloat("resultPrice");
				Float basePrice = biddingManage.getFloat("basePrice");
				Float noticeLowLimit = biddingManage.getFloat("noticeLowLimit");
				biddingManage.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
				
				
				// 참여업체 맵에 등록된 업체 목록 조회
				ResultDataList joinCompanyList = joinCompanyListMap.get(noticeNumber);
				
				if (CollectionUtils.isNotEmpty(joinCompanyList)) {
					try {
						
					
					//실제 투찰한 경우 순위 확인용
					if(biddingManage.getInteger("mbChkprice")!=null && biddingManage.getInteger("mbChkprice")>0){
						for (ResultDataMap joinCompany : joinCompanyList) {
							//사업자번호로 검색
							if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
								// 등급 설정
								biddingManage.put("bidGradeReal", joinCompany.getInteger("bidGrade"));
								// 투찰금액 설정
								biddingManage.put("bidPriceReal", joinCompany.getLong("bidPrice"));
							}
							
							//업체명 검색
							if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
								if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
									
									// 등급 설정
									biddingManage.put("bidGradeReal", joinCompany.getInteger("bidGrade"));
									// 투찰금액 설정
									biddingManage.put("bidPriceReal", joinCompany.getLong("bidPrice"));
								}
							}
						}
					}
					
					long limitPrice = 0L;
					if(biddingManage.getLong("limitPrice")!=null)
						limitPrice = biddingManage.getLong("limitPrice"); //낙찰하한가
					long mbPrice = 0L;
					if(biddingManage.getLong("mbTprice")!=null)
						mbPrice = biddingManage.getLong("mbTprice"); //VIP 제시가격
					
					// 총 참여 업체 수 세팅
					biddingManage.put("joinCompanyCnt", joinCompanyList.size());
					int i=1, j=0, myRank=1, descRank=0, joinCnt=0;
					
					for (ResultDataMap joinCompany : joinCompanyList) {
						joinCnt++;
						
						//사업자번호로 검색
						if (StringUtils.equals(biddingManage.getString("mpBusyNum2", "#"), joinCompany.getString("bizNumber", "##"))) {							
							// 등급 설정
							biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
							// 투찰금액 설정
							biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
						}
						
						//업체명 검색
						if(biddingManage.getString("bidPrice")==null||biddingManage.getString("bidPrice").equals("")){
							if (StringUtils.contains(joinCompany.getString("companyName", "##"), biddingManage.getString("mpCName", "#"))) {
								
								// 등급 설정
								biddingManage.put("bidGrade", joinCompany.getInteger("bidGrade"));
								// 투찰금액 설정
								biddingManage.put("bidPrice", joinCompany.getLong("bidPrice"));
							}
						}
						
						//1순위 근사치에서 사용
//						long limitPrice = 0L;
//						if(biddingManage.getLong("limitPrice")!=null)
//							limitPrice = biddingManage.getLong("limitPrice"); //낙찰하한가
//						long mbPrice = 0L;
//						if(biddingManage.getLong("mbTprice")!=null)
//							mbPrice = biddingManage.getLong("mbTprice"); //VIP 제시가격
						
						if(limitPrice>0){
							//낙찰하한가보다 제시가격이 높은경우(1-10순위와 비교)
							if(limitPrice<mbPrice){
								long bidPrice = 0L;
								
								if(joinCompany.getLong("bidPrice")!=null){
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								}; 
								
								//투찰금액이 하한가 이상인지 확인(비교대상 재확인)
								if(joinCompany.getInteger("bidGrade")<=10 && limitPrice<bidPrice){
									j++;
									
									if(bidPrice<mbPrice) {
										myRank++;
									}
									
									//1순위인지 확인
									if(j>0 && myRank==1){
										myRank = 1;
										break;
									}
									
									/*if(bidPrice>0 && bidPrice<mbPrice) { //참여업체 (+) 값 10개 미만 예외처리
										myRank++;
									}*/
									
									if(bidPrice==mbPrice) {
										break;
									}
									
									//최종순위 재확인
									/*if(j==10){
										if(bidPrice<mbPrice) {
											//10순위 이상값이면 초기화 처리
											myRank = 0;
										}else{
											//순위 재조정
											myRank++;
										}
									}*/
								}
							}else{
								//낙찰하한가보다 제시가격이 낮은경우(-10~-1순위와 비교)
								long bidPrice = 0L;
								if(joinCompany.getLong("bidPrice")!=null)
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								//투찰금액이 하한가 미만인지 확인(비교대상 재확인)
								//if(joinCompany.getInteger("bidGrade")>biddingManage.getInteger("joinCompanyCnt")-5 && limitPrice>=bidPrice){
								if(joinCnt>biddingManage.getInteger("joinCompanyCnt")-10 && limitPrice>=bidPrice){
									if(bidPrice<=mbPrice) {
										descRank++;
									}
									
									i++;
								}
							}
						}//end if
						
						Float myBidPrice = (float) 0;
						if(biddingManage.getFloat("bidPrice")!=null)
							myBidPrice = biddingManage.getFloat("bidPrice");
						biddingManage.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
					}//end for
					
					//제시가격 기준 (-)순위
					if(i>1){
						if(descRank>0){
							biddingManage.put("myRank",(descRank-i));
						}else{
							biddingManage.put("myRank",0);
						}
					}else{
						//제시가격 기준 (+)순위
						biddingManage.put("myRank",myRank);
					}
					
					//낙찰하한가 미만인대...참가업체중 낙찰하한가 없는경우 예외처리(2018-11-15)
					if(limitPrice>0){
						if(limitPrice>mbPrice){
							if(biddingManage.getInteger("myRank")==1){
								biddingManage.put("myRank","-1"); //초기화
							}
						}
					}
					
					//자동금액 차감전 사정율로 순위 재설정하기,2018-01-30 이현희 차장 요청
					limitPrice = 0L;
					if(biddingManage.getLong("limitPrice")!=null)
						limitPrice = biddingManage.getLong("limitPrice"); //낙찰하한가
					
					long mbOrgPrice = (long)(biddingManage.getFloat("basePrice") * (biddingManage.getFloat("noticeLowLimit") * 0.01 * biddingManage.getFloat("confirmRate") * 0.01));
					biddingManage.put("mbOrgPrice",mbOrgPrice);
					
					//자동금액 차감전 사정율로 순위 재설정하기,2018-01-30 이현희 차장 요청
					int ai=1, aj=0, amyRank=1, adescRank=0, ajoinCnt=0;
					for (ResultDataMap joinCompany : joinCompanyList) {
						ajoinCnt++;
						
						//1순위 근사치에서 사용
						/*long limitPrice = 0L;
						if(biddingManage.getLong("limitPrice")!=null)
							limitPrice = biddingManage.getLong("limitPrice"); //낙찰하한가
						
						//자동금액 차감전 사정율로 순위 재설정하기,2018-01-30 이현희 차장 요청
						long mbOrgPrice = (long)(biddingManage.getFloat("basePrice") * (biddingManage.getFloat("noticeLowLimit") * 0.01 * biddingManage.getFloat("confirmRate") * 0.01));
						biddingManage.put("mbOrgPrice",mbOrgPrice);*/
						if(limitPrice>0){
							//낙찰하한가보다 제시가격이 높은경우(1-10순위와 비교)
							if(limitPrice<mbOrgPrice){
								long bidPrice = 0L;
								
								if(joinCompany.getLong("bidPrice")!=null){
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								}; 
								
								//투찰금액이 하한가 이상인지 확인(비교대상 재확인)
								if(joinCompany.getInteger("bidGrade")<=10 && limitPrice<bidPrice){
									aj++;
									
									if(bidPrice<mbOrgPrice) {
										amyRank++;
									}
									
									//1순위 중복 안되도록 함
									/*if(amyRank==1 && bidPrice>0 && bidPrice<mbOrgPrice) { //참여업체 (+) 값 10개 미만 예외처리
										amyRank++;
									}*/
									
									//1순위인지 확인
									if(aj>0 && amyRank==1){
										amyRank = 1;
										break;
									}
									
									if(bidPrice==mbOrgPrice) {
										break;
									}
									
									//최종순위 재확인
									/*if(aj==10){
										if(bidPrice<mbOrgPrice) {
											//10순위 이상값이면 초기화 처리
											amyRank = 0;
										}else{
											//순위 재조정
											amyRank++;
										}
									}*/
								}
							}else{
								//낙찰하한가보다 제시가격이 낮은경우(-10~-1순위와 비교)
								long bidPrice = 0L;
								if(joinCompany.getLong("bidPrice")!=null)
									bidPrice = joinCompany.getLong("bidPrice"); //참여업체 투찰금액
								//투찰금액이 하한가 미만인지 확인(비교대상 재확인)
								if(ajoinCnt>biddingManage.getInteger("joinCompanyCnt")-10 && limitPrice>=bidPrice){
									if(bidPrice<=mbOrgPrice) {
										adescRank++;
									}
									
									ai++;
								}
							}
						}//end if , 자동금액 차감전 사정율 순위
						
					}//end for
					
					//제시가격 기준 (-)순위
					if(ai>1){
						if(adescRank>0){
							biddingManage.put("amyRank",(adescRank-ai));
						}else{
							biddingManage.put("amyRank",0);
						}
					}else{
						//제시가격 기준 (+)순위
						biddingManage.put("amyRank",amyRank);
					}
					
					//낙찰하한가 미만인대...참가업체중 낙찰하한가 없는경우 예외처리(2018-11-15)
					if(limitPrice>0){
						if(limitPrice>mbPrice){
							if(biddingManage.getInteger("amyRank")==1){
								biddingManage.put("amyRank","-1"); //초기화
							}
						}
					}
					
					//logger.debug("joinCompanyCnt : " + biddingManage.getString("joinCompanyCnt"));
					} catch (Exception e) {
						// TODO: handle exception
						System.err.println(e.getMessage());
						e.printStackTrace();
					}
				}//end if
				
			}//end for
			
			
			//제시가순위 중복된경우 예외처리 - 2차로 순위 재정렬
			ArrayList<String> list = new ArrayList<String>();
			for (ResultDataMap map : biddingManageList) {
				list.add(map.getString("noticeNumber"));
			}
			
			//공고번호 중복제거
			HashSet<String> ht = new HashSet<String>();
			ht.addAll(list);
			list.clear();
			list.addAll(ht);
			
			//공고번호 기준
			for (String map : list) {
				ResultDataList tempList = new ResultDataList();
				for (ResultDataMap biddingManage : biddingManageList) {
					if(map.equals(biddingManage.getString("noticeNumber"))){
						tempList.add(biddingManage);
					}
				}
				
				//제시가격으로 올림차순
				ResultDataSort.sortDouble(tempList, "mbTprice");
				
				//순위다시 넣기
				if(tempList.size()>1){
					int newMyRank=1;
					for (ResultDataMap biddingManage : tempList) {
						if(newMyRank==1 && biddingManage.getInteger("myRank")>1){
							newMyRank = biddingManage.getInteger("myRank");
						}
						
						//if(biddingManage.getInteger("myRank")>0){
						if(biddingManage.getInteger("myRank")>1){	
							if(newMyRank>10){
								biddingManage.put("myRank",0);//10순위부터 초기화
							}else{
								biddingManage.put("myRank",newMyRank++);
							}
						}
					}
				}
				
				returnList.addAll(tempList);
			}
			
			//10순위 초과되는 경우 순위 초기화
			for (ResultDataMap biddingManage : returnList) {
				if(biddingManage.getInteger("myRank")!=null){
					if(biddingManage.getInteger("myRank")>1){	
						if(biddingManage.getInteger("myRank")>10){
							biddingManage.put("myRank",0);
						}
					}
				}
				
				if(biddingManage.getInteger("amyRank")!=null){
					if(biddingManage.getInteger("amyRank")>1){	
						if(biddingManage.getInteger("amyRank")>10){
							biddingManage.put("amyRank",0);
						}
					}
				}
			}
			
			//순위로 조회
			if(paramMap.getString("searchGrade")!=""){
				int setRank = paramMap.getInteger("searchGrade");
				
				//2023.11.29 -1~-5순위 추가 원복시 else문 안의 코드만 
				if(setRank < 0){
					for (ResultDataMap biddingManage : returnList) {
						if(biddingManage.getInteger("myRank")!=null){
							if(biddingManage.getInteger("myRank") < 0 && biddingManage.getInteger("myRank")>=setRank){
								newList.add(biddingManage);
							}
						}
					}
				}else{
					for (ResultDataMap biddingManage : returnList) {
						if(biddingManage.getInteger("myRank")!=null){
							if(biddingManage.getInteger("myRank") > 0 && biddingManage.getInteger("myRank")<=setRank){
								newList.add(biddingManage);
							}
						}
					}
				}
				
			}else{
				//전체검색
				newList.addAll(returnList);
			}
		}
		
		ResultDataSort.sortIntegerDesc(newList, "openBidTime");
		
		return newList;
	}

	/**
	 * 투찰 관리 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisBiddingManageListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisBiddingManageListTotalCount", paramMap);
	}
	
	/**
	 * 투찰 관리 개수 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisBiddingManageCountInfo(ParamMap paramMap) {
		return mrbidSql.one("AnalysisMng.getAnalysisBiddingManageCountInfo", paramMap);
	}
	
	/**
	 * 미투찰 관리 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisBiddingNotList(ParamMap paramMap) {
		ResultDataList biddingNotList = mrbidSql.list("AnalysisMng.getAnalysisBiddingNotList", paramMap);
		ResultDataList biddingNotLicenseLocalList = mrbidSql.list("AnalysisMng.getAnalysisBiddingNotLicenseLocalList", paramMap);
		
		if (CollectionUtils.isNotEmpty(biddingNotList)
				&& CollectionUtils.isNotEmpty(biddingNotLicenseLocalList)) {

			for (ResultDataMap biddingNot : biddingNotList) {
				
				biddingNot.put("mpLLogin", biddingNot.getLong("mpLLogin"));
				
				for (ResultDataMap biddingNotLicenseLocal : biddingNotLicenseLocalList) {
					
					if (StringUtils.equals(biddingNot.getString("mpNum", "#"), biddingNotLicenseLocal.getString("mbUserNum", "##"))) {
						
						biddingNot.put("license", biddingNotLicenseLocal.getString("license"));
						biddingNot.put("local", biddingNotLicenseLocal.getString("local"));
					}
				}
			}
		}
		
		return biddingNotList;
	}
	
	/**
	 * 미투찰 관리 목록 총개수 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public Integer getAnalysisBiddingNotListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("AnalysisMng.getAnalysisBiddingNotListTotalCount", paramMap);
	}
	
	/**
	 * 미투찰 관리 상세 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisBiddingNotDetailList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnalysisBiddingNotDetailList", paramMap);
	}

	/**
	 * 공고번호로 해당 공고의 가장 마지막 차수의 정보를 조회한다.
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getNoticeInfo(ParamMap paramMap) {
		ResultDataMap result =  mrbidSql.one("AnalysisMng.getNoticeInfo", paramMap);
		if(result == null){
			throw new ProcessDataEmptyException("해당공고의 개찰정보가 없습니다.");
		}
		return result;
	}

	/**
	 * 선택된 업체에 SMS발송
	 * @param paramMap
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public void analysisAnnouncementMyBoxSmsSend(ParamMap paramMap) {

		
		List<String>  list = paramMap.getStringList("sms_check") ;
		
		for(String trPhone : list){
			ParamMap insertMap = new ParamMap();
			insertMap.setParameter("trMsg",paramMap.getString("sms"));
			insertMap.setParameter("trCallback",smsCallBack);
			insertMap.setParameter("trPhone",trPhone);
			
			mrbidSql.insert("AnalysisMng.insertMyboxSms", insertMap);
			
			
		}
	}
	
	/**
	 * 자동금액(Real) > 1순위투찰가
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisAnnouncementMyBoxTotalCountReal(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("AnalysisMng.getAnalysisAnnouncementMyBoxTotalCountReal", paramMap);
	}

	public ResultDataMap getAnalysisAnnouncementMyBoxTotalCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("AnalysisMng.getAnalysisAnnouncementMyBoxTotalCount", paramMap);
	}
	
	/**
	 * 자동금액 테스트 건수
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisAnnouncementMyBoxTestCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("AnalysisMng.getAnalysisAnnouncementMyBoxTestCount", paramMap);
	}
	
	/**
	 * vip 금액 등록 건수 표시
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getAnalysisAnnouncementMyBoxTotalCountVip(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("AnalysisMng.getAnalysisAnnouncementMyBoxTotalCountVip", paramMap);
	}
	
	/**
	 * 낙찰사정율 count
	 * @param paramMap
	 * @return
	 */
	public ResultDataList analysisAdminResultAll(ParamMap paramMap) {
		ResultDataList announcementList =  mrbidSql.list("AnalysisMng.analysisAdminResultAll", paramMap);
		return announcementList;
	}
	
	/**
	 * 분석공고 > 개찰일기준 공고건수 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList analysisAdminOpenList(ParamMap paramMap) {
		ResultDataList announcementList = mrbidSql.list("AnalysisMng.analysisAdminOpenList", paramMap);
		return announcementList;
	}
	
	/**
	 * 분석관별 낙찰 통계 목록 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		if("D".equals(paramMap.getParameter("report_cd"))){
			//일자별 검색
			ResultDataMap totalMap = mrbidSql.one("AnalysisMng.getNakchalDayTotal",paramMap);
			paramMap.setParameter("total_cnt", totalMap.getInteger("total_cnt"));
			paramMap.setParameter("total_sum_price", totalMap.getDouble("total_sum_price"));
			
			ResultDataMap sumMap = mrbidSql.one("AnalysisMng.getNakchalDaySum",paramMap);
			paramMap.setParameter("sum_cnt5", sumMap.getInteger("sum_cnt5"));
			paramMap.setParameter("sum_cnt1", sumMap.getInteger("sum_cnt1"));
			resultList = mrbidSql.list("AnalysisMng.getNakchalDayList", paramMap);
		}else{
			//월별 검색
			paramMap.setParameter("code","M");
			resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate", paramMap);
		}
		
		return resultList;
	}
	
	/**
	 * 분석관별 낙찰 통계 목록 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayList2(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		//월별 검색
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate2", paramMap);
		
		return resultList;
	}
	
	public ResultDataList getNakchalDayListAll(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		//월별 검색
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayListAll", paramMap);
		
		return resultList;
	}
	
	/**
	 * 세이버매트릭스 > 1순위
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayList3(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		//월별 검색
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate3", paramMap);
		
		return resultList;
	}
	
	/**
	 * 세이버매트릭스 > 근사치
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayList4(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		//월별 검색
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate4", paramMap);
		
		return resultList;
	}
	
	/**
	 * 세이버매트릭스 > 고액
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayList5(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		//월별 검색
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate5", paramMap);
		
		return resultList;
	}
	
	/**
	 * 자동금액 사용
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayList5Auto(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate5Auto", paramMap);
		
		return resultList;
	}
	
	/**
	 * 분석관-면허별 낙찰 통계 목록 조회(일자별 검색)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLIList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		if("D".equals(paramMap.getParameter("report_cd"))){
			//일자별 검색
			resultList = mrbidSql.list("AnalysisMng.getNakchalDayLIList", paramMap);
		}else{
			//월별 검색
			paramMap.setParameter("code","LI");
			resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate", paramMap);
		}
			
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-면허목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLIListY(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayLIListY", paramMap);
			
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-면허별
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLIList2(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayLIList2", paramMap);
			
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-면허별(연간 순위)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLIListS(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayLIListS", paramMap);
			
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-참여업체
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayJoinList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayJoinList", paramMap);
			
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-참여업체(연간 순위)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayJoinListS(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayJoinListS", paramMap);
			
		return resultList;
	}
	
	/**
	 * 분석관-지역별 낙찰 통계 목록 조회(일자별 검색)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLOList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		if("D".equals(paramMap.getParameter("report_cd"))){
			//일자별 검색
			resultList = mrbidSql.list("AnalysisMng.getNakchalDayLOList", paramMap);
		}else{
			//월별 검색
			paramMap.setParameter("code","LO");
			resultList = mrbidSql.list("AnalysisMng.getNakchalDayRate", paramMap);
		}
		
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-지역별
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLOList2Y(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayLOList2Y", paramMap);
		
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-지역별
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLOList2(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayLOList2", paramMap);
		
		return resultList;
	}
	
	/**
	 * 세이버매트릭스-지역별(연간 순위)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalDayLOList2S(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalDayLOList2S", paramMap);
			
		return resultList;
	}
	
	/**
	 * 공고기관현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakchalOrganNameY(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalOrganNameY", paramMap);
		
		return resultList;
	}
	
	public ResultDataList getNakchalOrganNameS(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalOrganNameS", paramMap);
		
		return resultList;
	}
	
	public ResultDataList getNakchalOrganNameList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakchalOrganNameList", paramMap);
		
		return resultList;
	}
	
	/**
	 * 분석방법 현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakChalCaseList(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakChalCaseList", paramMap);
		
		return resultList;
	}
	
	/**
	 * 분석방법 현황(연간)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakChalCaseListS(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakChalCaseListS", paramMap);
		
		return resultList;
	}
	
	/**
	 * 테스트 분석방법 현황(연간)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakChalCaseListTestS(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakChalCaseListTestS", paramMap);
		
		return resultList;
	}
	
	/**
	 * 테스트 분석방법 현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakChalCaseListTest(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakChalCaseListTest", paramMap);
		
		return resultList;
	}
	
	/**
	 * 건수별 분석방법 현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakChalCaseAll(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakChalCaseAll", paramMap);
		
		return resultList;
	}
	
	/**
	 * 참여업체현황 > 건수별 분석방법 현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNakChalCaseAll2(ParamMap paramMap) {
		ResultDataList resultList = new ResultDataList();
		resultList = mrbidSql.list("AnalysisMng.getNakChalCaseAll2", paramMap);
		
		return resultList;
	}
	
	/**
	 * 자동금액 등록 대상 업체 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTempMyboxList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getTempMyboxList", paramMap);
	}
			
	/**
	 * 자동금액 등록 대상 업체 조회(Debug)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTempMyboxListDebug(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getTempMyboxListDebug", paramMap);
	}
	
	/**
	 * real > 자동금액 등록 대상 업체 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRealMyboxList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getRealMyboxList", paramMap);
	}
	
	/**
	 * real > 자동금액 등록 대상 업체 조회 > 분석담당자:자동선택
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRealMyboxListTest(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getRealMyboxListTest", paramMap);
	}
	
	/**
	 * vip 금액 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTempVipList(ParamMap paramMap) {
		if(StringUtils.isEmpty(paramMap.getString("code"))){
			return mrbidSql.list("AnalysisMng.getTempVipList", paramMap);
		}else if("O3".equals(paramMap.getString("code"))){
			//한전배전단가
			return mrbidSql.list("AnalysisMng.getTempVipListCodeO3", paramMap);
		}else{
			return mrbidSql.list("AnalysisMng.getTempVipListCode", paramMap);
		}
	}
	
	/**
	 * 최다낙찰업체
	 * 2023.05.30 변경
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCompanyResultList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getCompanyResultList", paramMap);
	}
	
	/**
	 * 최다낙찰업체, 지역별, 2건이상
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getCompanyResultListNew1(ParamMap paramMap) {
		return mrbidSql.one("AnalysisMng.getCompanyResultListNew1", paramMap);
	}
	
	/**
	 * 소수점 2번째
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getCompanyResultListNew2(ParamMap paramMap) {
		return mrbidSql.one("AnalysisMng.getCompanyResultListNew2", paramMap);
	}
	
	/**
	 * 최다낙찰업체, 지역별 최종낙찰 사정율
	 * 2023.05.30
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCompanyResultListNew3(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getCompanyResultListNew3", paramMap);
	}
	
	/**
	 * 알파비 > +/- 교차 등록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getLocalCodeList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getLocalCodeList", paramMap);
	}
	
	/**
	 * 10억이상 자동금액 산출값
	 * 2. 지역,면허
	 * 3. 지역,발주처(2018-2-23)
       4. 지역
       1. 발주처 기준BP_analyze_large (2018-4-26)
       5. 발주처,지역,면허,수요기관 BP_analyze_large
       6. 전체 BP_analyze_large
       1. 발주처,지역,면허,수요기관(2018.7.5)
       발주처,지역,면허,수요기관(2019.3.20)
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalyzeLarge(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnalyzeLarge", paramMap);
	}
	
	/**
	 * 관내 경쟁률대비 자동금액 산출값
	 * 1. 지역,면허,발주처,참가업체수
       2. 지역,면허,참가업체수
       3. 발주처,참가업체수
       (+,-교차 순으로 산출)
       code : L2, case_code:L2
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalyzeLocal2(ParamMap paramMap) {
		try {
			return mrbidSql.list("AnalysisMng.getAnalyzeLocal2", paramMap);
		} catch (Exception e) {
			return null;
		}
		
	}
	
	/**
	 * 예가 추첨빈도 사용
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalyzePrice(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnalyzePrice", paramMap);
	}
	
	/**
	 * vip 금액 병합, 새로운값 조회
	 * 2016.11.14
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getSumTempVipList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getSumTempVipList", paramMap);
	}
	
	/**
	 * vip 금액 병합 새로운값 조회 > 통계조회
	 * 2016.11.18
	 * call : PRO_ANALYZE_RATE_TOTAL1,PRO_ANALYZE_RATE_TOTAL2,PRO_ANALYZE_RATE_TOTAL3
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTotalVipList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getTotalVipList", paramMap);
	}
	
	public ResultDataMap getSumTempVipListSub(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("AnalysisMng.getSumTempVipListSub", paramMap);
	}
	
	/**
	 * vip > 예가발주처 통계조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTempVipCaseList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getTempVipCaseList", paramMap);
	}
	
	/**
	 * 공고정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnnouncementList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAnnouncementList", paramMap);
	}
	
	/**
	 * 예가통계 적용, 선택공고 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAutoPriceNumber(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAutoPriceNumber", paramMap);
	}
	
	/**
	 * 유료회원 > 자동제시금액 > 공고정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMyboxNoticeBase(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getMyboxNoticeBase", paramMap);
	}
	
	/**
	 * 자동금액 등록대상 > 관내공고 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNoticeInfoBoundList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getNoticeInfoBoundList", paramMap);
	}
	
	/**
	 * 개찰완료 > 관내 공고정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBoundCount(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getBoundCount", paramMap);
	}
	
	/**
	 * 개찰완료 > 관내 공고정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBoundList(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getBoundList", paramMap);
	}

	/**
	 * 낙찰사정율 100 기준으로 +(이상),-(미만) 건수 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBaseValueCnt(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getBaseValueCnt", paramMap);
	}
	
	/**
	 * 알파원 공고별로 예가15개 생성된 결과 저장
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationNoticePrice(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("AnalysisMng.isDuplicationNoticePrice", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 알파원 공고별로 예가15개 생성된 결과 저장(신규)
	 * 2023.02.27
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationNoticePriceV2(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("AnalysisMng.isDuplicationNoticePriceV2", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 알파원 공고별 자동금액 1번 사용
	 * @param paramMap
	 * @return
	 */
	public int isDuplicationA1(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("AnalysisMng.isDuplicationA1", paramMap); 
		
		return cnt;
	}
}
