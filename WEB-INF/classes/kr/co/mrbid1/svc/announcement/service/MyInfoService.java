package kr.co.mrbid1.svc.announcement.service;

import java.util.ArrayList;
import java.util.List;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

@Service("myInfoService")
public class MyInfoService extends MrbidAbstractService {

	/**
	 * 맞춤 정보 목록을 조회 한다.
	 * 
	 * - 테이블의 정보가 column 단위로 저장 되어 있으므로
	 *   5가지 맞춤 정보를 list 형태로 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMyInfoList(ParamMap paramMap) {
		
		ResultDataList myInfoList = new ResultDataList();
		ResultDataMap tempMyInfo = getMyInfo(paramMap);
		
		if (tempMyInfo != null) {
			for (int i = 1; i <= 5; i++) {
				String myInfoStr = tempMyInfo.getString("myInfo" + i);
				
				myInfoList.add(parseMyInfo(myInfoStr));
			}
		}
		
		return myInfoList;
	}
	
	/**
	 * 맞춤 정보를 조회 한다.
	 * 
	 * @param paramMap
	 * @param index
	 * @return
	 */
	public ResultDataMap getMyInfoListByNumber(ParamMap paramMap, Integer number) {

		if (!(number >= 1 && number <= 5)) {
			return null;
		}
		
		// myinfo 정보 조회
		ResultDataMap tempMyInfo = getMyInfo(paramMap);
		
		if (tempMyInfo != null) {
			
			// 특정 myinfo 정보 조회
			// - number는 환경설정1, 2, 3
			//   ex) 환경설정1은 1
			String myInfoStr = tempMyInfo.getString("myInfo" + number);
			
			// myinfo 정보 parsing
			return parseMyInfo(myInfoStr);
			
		} else {
			return null;
		}
	}
	
	public ResultDataList getMyLicenseList(ParamMap paramMap) {
		paramMap.setParameter("part", "0");
		
		return mrbidSql.list("License.getLicenseDetailListByPart", paramMap);
	}
	
	public ResultDataMap getMyInfo(ParamMap paramMap) {
		return mrbidSql.one("MyInfo.getMyInfo", paramMap);
	}

	@Transactional(propagation = Propagation.REQUIRED)
	public boolean myInfoInsert(ParamMap paramMap) {
		
		Integer configType = paramMap.getInteger("configType");
		
		if (!(configType > 0 && configType < 6)) {
			return false;
		}
		
		// String 생성
		List<String> myInfoList = new ArrayList<String>();
		
		// infoName 설정
		myInfoList.add("맞춤정보" + configType);
		
		// part 설정
		myInfoList.add("0");
		
		// 지역 설정
		List<String> localList = paramMap.getStringList("localCode");
		myInfoList.add(StringUtils.join(localList, "/"));
		
		// 라이센스 설정
		List<String> licenseList = paramMap.getStringList("licenseCode");
		myInfoList.add(StringUtils.join(licenseList, "/"));
		
		// 라이센스 최소 금액 설정
		List<String> licenseMinPriceList = paramMap.getStringList("licenseMinPrice");
		myInfoList.add(StringUtils.join(licenseMinPriceList, "/"));
		
		// 라이센스 최대 금액 설정
		List<String> licenseMaxPriceList = paramMap.getStringList("licenseMaxPrice");
		myInfoList.add(StringUtils.join(licenseMaxPriceList, "/"));
		
		// 검색어 설정
		myInfoList.add(paramMap.getString("favoriteWord"));
		
		// viewType 설정
		myInfoList.add(paramMap.getString("viewType"));
		
		// noVisitBidType 설정
		String noVisitBidType = paramMap.getString("noVisitBidType");
		myInfoList.add(StringUtils.equals(noVisitBidType, "Y") ? "1" : null);
		
		// noExplainLimit 설정
		String noExplainLimit = paramMap.getString("noExplainLimit");
		myInfoList.add(StringUtils.equals(noExplainLimit, "Y") ? "1" : null);
		
		// noCoWork 설정
		String noCoWork = paramMap.getString("noCoWork");
		myInfoList.add(StringUtils.equals(noCoWork, "Y") ? "1" : null);
		
		// autoMove 설정
		String autoMove = paramMap.getString("autoMove");
		myInfoList.add(StringUtils.equals(autoMove, "Y") ? "1" : null);
		
		// noComputBidType 설정
		String noComputBidType = paramMap.getString("noComputBidType");
		myInfoList.add(StringUtils.equals(noComputBidType, "Y") ? "2" : null);
		

		// 발주처 설정
		List<String> organCodeList = paramMap.getStringList("organCode");
		myInfoList.add(StringUtils.join(organCodeList, "/"));

//		logger.info("myInfo : " + StringUtils.join(myInfoList, ":"));
		
		paramMap.setParameter("myInfo", StringUtils.join(myInfoList, ":"));
		
		if(mrbidSql.one("MyInfo.getMyInfo", paramMap) != null){
			return mrbidSql.update("MyInfo.updateMyInfo", paramMap) == 1;
		}else{
			return mrbidSql.insert("MyInfo.insertMyInfo", paramMap) == 1;
		}
		
	}
	
	/**
	 * 맞춤 정보 String 파싱
	 * 
	 * [String 배열 값]
	 * 0 : infoName : 맞춤정보 이름
	 * 1 : part : 관심품목 (0 고정)
	 * 2 : local : 관심지역 (목록)
	 * 3 : licenseCode : 관심면허 (목록) *
	 * 4 : licenseMinPrice : 관심금액 최저금액 (목록) *
	 * 5 : licenseMaxPrice : 관심금액 최고금액 (목록) *
	 * 6 : favoriteWord : 검색어 (목록)
	 * 7 : viewType : 공고선택
	 * 8 : noVisitBidType : 입찰 필터링 - 방문제외
	 * 9 : noExplainLimit : 입찰 필터링 - 현필제외
	 * 10 : noCoWork : 입찰 필터링 - 공동도급제외
	 * 11 : autoMove : 입찰서류함으로 자동 공고 분석의뢰
	 * 12 : noComputBidType : 입찰 필터링 - 전자시담제외
	 * 
	 * @param myInfoStr
	 * @return
	 */
	private ResultDataMap parseMyInfo(String myInfoStr) {
		
		if (StringUtils.isEmpty(myInfoStr)) {
			return null;
		}
		
		logger.debug("[Parsing...] myInfoStr : " + myInfoStr);
		
		String[] myInfoStrArr = StringUtils.splitPreserveAllTokens(myInfoStr, ":");
		
		logger.debug("myInfoStrArr.length : " + myInfoStrArr.length);
		
		ResultDataMap myInfo = new ResultDataMap();
		
		if (myInfoStrArr != null) {
			myInfo.put("infoName", myInfoStrArr[0]);
			myInfo.put("part", myInfoStrArr[1]);
			
			// 관심지역(시군구) 목록 설정
			List<String> localList = new ArrayList<String>();
			
			String[] localArr = StringUtils.splitPreserveAllTokens(myInfoStrArr[2], "/");
			
			for (int i = 0; i < localArr.length; i++) {
				
				logger.debug("local[" + i + "] : " + localArr[i]);
				
				localList.add(localArr[i]);
			}
			
			myInfo.put("localList", localList);
			
			// 관심 면허 목록 설정
			List<String> licenseList = new ArrayList<String>();
			List<String> licenseMinPriceList = new ArrayList<String>();
			List<String> licenseMaxPriceList = new ArrayList<String>();
			
			String[] licenseCodeArr = StringUtils.splitPreserveAllTokens(myInfoStrArr[3], "/");
			String[] licenseMinPriceArr = StringUtils.splitPreserveAllTokens(myInfoStrArr[4], "/");
			String[] licenseMaxPriceArr = StringUtils.splitPreserveAllTokens(myInfoStrArr[5], "/");
			
			for (int i = 0; i < licenseCodeArr.length; i++) {
				logger.debug("licenseCodeArr[" + i + "] : " + licenseCodeArr[i]);
				licenseList.add(licenseCodeArr[i]);
				licenseMinPriceList.add(licenseMinPriceArr[i]);
				licenseMaxPriceList.add(licenseMaxPriceArr[i]);
			}
			
			myInfo.put("licenseList", licenseList);
			myInfo.put("licenseMinPriceList", licenseMinPriceList);
			myInfo.put("licenseMaxPriceList", licenseMaxPriceList);
			
			// 검색어 설정
			List<String> favoriteWordList = new ArrayList<String>();
			
			String[] favoriteWordArr = StringUtils.splitPreserveAllTokens(myInfoStrArr[6], "/");
			
			for (int i = 0; i < favoriteWordArr.length; i++) {
				favoriteWordList.add(favoriteWordArr[i]);
			}
			
			myInfo.put("favoriteWordList", favoriteWordList);
			
			//관심 발주처 설정
			// 관심 면허 목록 설정
			if(myInfoStrArr.length > 13){
				List<String> organList = new ArrayList<String>();

				String[] organArr = StringUtils.splitPreserveAllTokens(myInfoStrArr[13], "/");
				
				for (int i = 0; i < organArr.length; i++) {
					organList.add(organArr[i]);
				}
				
				myInfo.put("organList", organList);
			}
			
			
			
			myInfo.put("viewType", myInfoStrArr[7]);
			myInfo.put("noVisitBidType", StringUtils.equals(myInfoStrArr[8], "1") ? "Y" : "N");
			myInfo.put("noExplainLimit", StringUtils.equals(myInfoStrArr[9], "1") ? "Y" : "N");
			myInfo.put("noCoWork", StringUtils.equals(myInfoStrArr[10], "1") ? "Y" : "N");
			myInfo.put("autoMove", StringUtils.equals(myInfoStrArr[11], "1") ? "Y" : "N");
			myInfo.put("noComputBidType", StringUtils.equals(myInfoStrArr[12], "2") ? "Y" : "N");
			
		}
		
		return myInfo;
	}
}
