package kr.co.mrbid1.svc.announcement.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

@Service("customAnnouncementService")
public class CustomAnnouncementService extends MrbidAbstractService {

	@Resource(name = "myInfoService")
	protected MyInfoService myInfoService;
	
	@Resource(name = "announcementService")
	protected AnnouncementService announcementService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	/**
	 * 입찰 공고 맞춤 목록을 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCustomBiddingList(ParamMap paramMap) {
		return getCustomBiddingList(paramMap, null);
	}
	
	/**
	 * 입찰 공고 맞춤 목록을 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCustomBiddingList(ParamMap paramMap, ResultDataMap myInfo) {
		
		if (!myInfoAppendToParamMap(paramMap, myInfo)) {
			return null;
		}
		
		paramMap.put("isResult", "N");
		paramMap.put("orderType", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_CLOSE_BID_TIME.getCode());
		
//		logger.debug("paramMap : " + paramMap);
		
		return announcementService.getBiddingAnnouncementList(paramMap);
	}
	
	/**
	 * 입찰 공고 맞춤 총 개수를 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getCustomBiddingListTotalCount(ParamMap paramMap) {
		return getCustomBiddingListTotalCount(paramMap, null);
	}
	
	/**
	 * 입찰 공고 맞춤 총 개수를 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getCustomBiddingListTotalCount(ParamMap paramMap, ResultDataMap myInfo) {
		
		if (!myInfoAppendToParamMap(paramMap, myInfo)) {
			return -1;
		}
		
		return announcementService.getBiddingAnnouncementListTotalCount(paramMap);
	}
	
	/**
	 * 입찰 공고 맞춤 목록을 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCustomSuccessBidList(ParamMap paramMap) {
		return getCustomSuccessBidList(paramMap, null);
	}
	
	/**
	 * 입찰 공고 맞춤 목록을 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCustomSuccessBidList(ParamMap paramMap, ResultDataMap myInfo) {

		if (!myInfoAppendToParamMap(paramMap, myInfo)) {
			return null;
		}
		
		return announcementService.getSuccessBidAnnouncementList(paramMap);
	}
	
	/**
	 * 입찰 공고 맞춤 총 개수를 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getCustomSuccessBidListTotalCount(ParamMap paramMap) {
		return getCustomSuccessBidListTotalCount(paramMap, null);
	}
	
	/**
	 * 입찰 공고 맞춤 총 개수를 조회 한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getCustomSuccessBidListTotalCount(ParamMap paramMap, ResultDataMap myInfo) {

		if (!myInfoAppendToParamMap(paramMap, myInfo)) {
			return -1;
		}
		
		return announcementService.getSuccessBidAnnouncementListTotalCount(paramMap);
	}
	
	public List<CommonCode> getSelectedLicenseCodeList(List<String> licenseList) {

		List<CommonCode> codeList = new ArrayList<CommonCode>();
		
		if (licenseList != null) {
			for (String licenseCode : licenseList) {
				if (StringUtils.isNotEmpty(licenseCode)) {
					for (CommonCode commonCode : CodeConstants.LICENSE_CODE_LIST) {
						if (StringUtils.equals(commonCode.getCode(), licenseCode)) {
							codeList.add(commonCode);
						}
					}
				}
			}
		}
		
		return codeList;
	}

	public ResultDataList getSelectedLocalCodeInfoList(List<String> localList) {

		ResultDataList result = new ResultDataList();
		
		// 맵은 비교용으로만 사용.
		Map<String, String> sidoMap = new HashMap<String, String>();
		
		List<String> sidoCodeList = new ArrayList<String>();
		List<String> sigunguCodeList = new ArrayList<String>();
		
		logger.debug("localList : " + localList);
		
		if (localList != null) {
			
			// 시도 및 시군구 구분
			for (String localCode : localList) {
				
				String code1 = StringUtils.substring(localCode, 0, 2);
				
				// 0001 전국인 경우 하위 단계에서 비교가 용이하도록 0000으로 보정
				if (StringUtils.equals(localCode, "0001")) {
					localCode = "0000";
				}
				
				if (StringUtils.endsWith(localCode, "00")) {
					sidoCodeList.add(localCode);
					sidoMap.put(code1, localCode);
					
				} else {
					
					if (!sidoMap.containsKey(code1)) {
						sidoCodeList.add(code1 + "00");
						sidoMap.put(code1, localCode);
					}
					
					sigunguCodeList.add(localCode);
				}
			}

			List<CommonCode> sidoList = selectBoxHelper.getLocalSidoList();
			
			for (String sidoCode : sidoCodeList) {
				for (CommonCode sidoCommonCode : sidoList) {
					
					logger.debug("sidoCode : " + sidoCode);
					logger.debug("sidoCommonCode.getCode() : " + sidoCommonCode.getCode());
					
					if (StringUtils.isNotEmpty(sidoCode) && StringUtils.equals(sidoCommonCode.getCode(), sidoCode)) {

						List<CommonCode> sigunguList = selectBoxHelper.getLocalSigunguList(StringUtils.substring(sidoCode, 0, 2));
						List<CommonCode> sigunguCommonCodeList = new ArrayList<CommonCode>();
						
						for (String sigunguCode : sigunguCodeList) {
							for (CommonCode sigunguCommonCode : sigunguList) {

								logger.debug("sigunguCode : " + sigunguCode);
								logger.debug("sigunguCommonCode.getCode() : " + sigunguCommonCode.getCode());
								
								if (StringUtils.equals(sigunguCommonCode.getCode(), sigunguCode)) {
									sigunguCommonCodeList.add(sigunguCommonCode);
								}
							}
						}

						ResultDataMap local = new ResultDataMap();
						local.put("sido", sidoCommonCode);
						local.put("sigunguList", sigunguCommonCodeList);

						result.add(local);
					}

				}
			}
		}
		
		return result;
	}
	
	/**
	 * 
	 * 
	 * @param paramMap
	 * @param myInfoMap
	 * @return
	 */
	private boolean myInfoAppendToParamMap(ParamMap paramMap, ResultDataMap myInfoMap) {

		ResultDataMap myInfo = myInfoMap != null ? myInfoMap : myInfoService.getMyInfoListByNumber(paramMap, 1);
		
		logger.debug("myInfo : " + myInfo);
		
		if (myInfo == null) {
			return false;
		}
		
		// 관심 검색어 설정
		paramMap.put("favoriteWordList", myInfo.getStringList("favoriteWordList"));

		// 관심 공고 선택
		paramMap.put("viewType", myInfo.getString("viewType"));

		// 입찰 필터링 - 방문제외
		paramMap.put("noVisitBidType", myInfo.getString("noVisitBidType"));
		
		// 입찰 필터링 - 현필제외
		paramMap.put("noExplainLimit", myInfo.getString("noExplainLimit"));
		
		// 입찰 필터링 - 공동도급제외
		paramMap.put("noCoWork", myInfo.getString("noCoWork"));
		
		// 입찰 필터링 - 전자시담제외
		paramMap.put("noComputBidType", myInfo.getString("noComputBidType"));
		
		// 관심면허 목록 설정
		paramMap.put("licenseList", myInfo.getStringList("licenseList"));
		
		// 관심면허 최저금액 목록 설정
		paramMap.put("licenseMinPriceList", myInfo.getStringList("licenseMinPriceList"));
		
		// 관심면허 최고금액 목록 설정
		paramMap.put("licenseMaxPriceList", myInfo.getStringList("licenseMaxPriceList"));
		
		// 관심면허 최고금액 목록 설정
		paramMap.put("licenseMaxPriceList", myInfo.getStringList("licenseMaxPriceList"));
		
		// 지역 목록 설정
		paramMap.put("localList", myInfo.getStringList("localList"));
		
		// 발주처  목록 설정
		paramMap.put("organList", myInfo.getStringList("organList"));
		
		
		return true;
	}

	public List<CommonCode> getSelectedOrganCodeListInfoList(List<String> organList) {
		
		List<CommonCode> result = new ArrayList<CommonCode>();
		
		if (organList != null) {

			List<CommonCode> organCodeList = selectBoxHelper.getOrganizationList();
			
			for (String organkey : organList) {
				for (CommonCode organCommonCode : organCodeList) {
					if(StringUtils.equals(organCommonCode.getCode(), organkey)){
						result.add(organCommonCode);
					}
				}
			}
		}
		
		return result;
	}
}
