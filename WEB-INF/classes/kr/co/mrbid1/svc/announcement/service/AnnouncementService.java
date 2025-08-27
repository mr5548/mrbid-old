package kr.co.mrbid1.svc.announcement.service;

import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.announcement.helper.AnnouncementHelper;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.collection.ResultDataSort;

@Service("announcementService")
public class AnnouncementService extends MrbidAbstractService {

	@Resource(name = "announcementHelper")
	private AnnouncementHelper announcementHelper;

	/**
	 * 입찰공고 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBiddingAnnouncementList(ParamMap paramMap) {
		
		// 정렬 타입이 없으면 등록일 순으로 정렬
		if (!paramMap.containsKey("orderType")) {
			paramMap.put("orderType", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_INPUT_TIME.getCode());
		}
		
		return mrbidSql.list("BiddingAnnouncement.getBiddingAnnouncementList", paramMap);
	}

	/**
	 * 입찰 공고 목록 총 개수를 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getBiddingAnnouncementListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("BiddingAnnouncement.getBiddingAnnouncementListTotalCount", paramMap);
	}

	/**
	 * 입찰 공고 관리 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBiddingAnnouncementMngList(ParamMap paramMap) {
		return mrbidSql.list("BiddingAnnouncement.getBiddingAnnouncementMngList", paramMap);
	}

	/**
	 * 입찰 공고 관리 목록 총 개수를 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getBiddingAnnouncementMngListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("BiddingAnnouncement.getBiddingAnnouncementMngListTotalCount", paramMap);
	}

	/**
	 * 연관 공고 관리 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRelationAnnouncementMngList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getRelationAnnouncementMngList", paramMap);
	}
	
	/**
	 * 기초 금액 확인 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBasePriceCheckList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getBasePriceCheckList", paramMap);
	}
	
	/**
	 * 낙찰 공고 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getSuccessBidAnnouncementList(ParamMap paramMap) {

		// 정렬 타입이 없으면 입찰(개찰)일 순으로 정렬
		if (!paramMap.containsKey("orderType")) {
			paramMap.put("orderType", CodeConstants.ANNOUNCEMENT_ORDER_TYPE_OPEN_BID_TIME.getCode());
		}
		
		ResultDataList noticeList = mrbidSql.list("SuccessBidAnnouncement.getSuccessBidAnnouncementList", paramMap);
		
		for (ResultDataMap notice : noticeList) {
			
			Float prePrice = notice.getFloat("prePrice");
			Float basePrice = notice.getFloat("basePrice");
			
			notice.put("confirmRateString", announcementHelper.getConfirmRateString(basePrice, prePrice));
			notice.put("confirmRateBaseString", announcementHelper.getConfirmRateBaseString(basePrice, prePrice));
			
		}
		
		return noticeList;
	}

	/**
	 * 낙찰 공고 목록 총 개수를 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getSuccessBidAnnouncementListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("SuccessBidAnnouncement.getSuccessBidAnnouncementListTotalCount", paramMap);
	}
	
	/**
	 * 낙찰 공고 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getSuccessBidAnnouncementMngList(ParamMap paramMap) {
		return mrbidSql.list("SuccessBidAnnouncement.getSuccessBidAnnouncementMngList", paramMap);
	}
	
	/**
	 * 낙찰 공고 목록 총 개수를 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public int getSuccessBidAnnouncementMngListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("SuccessBidAnnouncement.getSuccessBidAnnouncementMngListTotalCount", paramMap);
	}
	
	/**
	 * 정정 공고 목록을 조회한다.
	 * 
	 * @param paramMap (number)
	 * @return
	 */
	public ResultDataList getCorrectionnAnnouncementList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getCorrectionnAnnouncementList", paramMap);
	}
	
	/**
	 * 공고 기본 정보를 조회한다.
	 * 
	 * - 가공 되지 않은 공고 기본 정보를 조회
	 * 
	 * @param paramMap (number)
	 * @return
	 */
	public ResultDataMap getNoticeBase(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getNoticeBase", paramMap);
	}
	
	/**
	 * 공고 기본 정보를 조회한다.
	 * 
	 * - 복수예가 / 하한율 등을 재설정한 가공된 정보를 제공
	 * - 현재 DB 데이터가 너무 분산 되어 있어서 가공된 정보에 대한 기능을 제공해줌
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getNoticeBaseInfo(ParamMap paramMap) {
		ResultDataMap noticeBase = mrbidSql.one("Announcement.getNoticeBase", paramMap);

		paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
		
		// 복수예가 기본 정보 조회
		ResultDataMap prePriceInfo =  mrbidSql.one("Announcement.getPrePrice", paramMap);
		
		// 복수예가 기본 정보가 있으면 가격 정보 재설정

		logger.debug("복수예가 기본");
		
		if (prePriceInfo != null && StringUtils.equals(noticeBase.getString("isResult"), "Y")) {
			
			// 기초 금액 재설정
			if (StringUtils.isNotEmpty(prePriceInfo.getString("basePrice"))) {
				noticeBase.put("basePrice", prePriceInfo.getLong("basePrice"));
			}
			
			// 예정 가격 재설정
			if (StringUtils.isNotEmpty(prePriceInfo.getString("prePrice"))) {
				noticeBase.put("prePrice", prePriceInfo.getLong("prePrice"));
			}
		}
		
		// 참여 업체 정보 조회
		ResultDataMap joinCompany = mrbidSql.one("Announcement.getJoinCompany", paramMap);

		logger.debug("참여 업체 정보 조회");
		
		if (joinCompany != null && StringUtils.equals(noticeBase.getString("isResult"), "Y")) {
			
			// 투찰율 재설정
			if (StringUtils.isNotEmpty(joinCompany.getString("lowLimit"))) {
				noticeBase.put("noticeLowLimit", joinCompany.getDouble("lowLimit"));
			}
		}
		
		logger.debug("낙찰 하한가 설정");
		
		// 낙찰 하한가 설정 (예정가격 * LowLimit)
		if (noticeBase.getDouble("noticeLowLimit", 0D) > 0
				&& noticeBase.getLong("prePrice", 0L) > 0) {
			
			logger.debug("noticeBase test");
			logger.debug("noticeBase : " + noticeBase);
			
			Long prePrice = noticeBase.getLong("prePrice");
			Double noticeLowLimit = noticeBase.getDouble("noticeLowLimit");
			String bidPriceLimit = String.format("%.0f", Math.ceil((prePrice * noticeLowLimit) / 100));
			String noticeCostYn = noticeBase.getString("noticeCostYn");
			
			//2020-6-17 순공사원가 산식 적용
			if(noticeCostYn.equals("Y")){
				Double basePrice1 = noticeBase.getDouble("basePrice");
				Long costPrice = noticeBase.getLong("costPrice");
				bidPriceLimit = String.format("%.0f", Math.ceil((costPrice*0.98)*(prePrice/basePrice1)));
				
			}else if(noticeBase.getLong("aPrice", 0L) > 0){ //2019-8-19 A값 확인후 산식 적용
				Long aPrice = noticeBase.getLong("aPrice");
				bidPriceLimit = String.format("%.0f", Math.ceil((((prePrice-aPrice) * noticeLowLimit) / 100)+aPrice));
			}
			
			noticeBase.put("bidPriceLimit", bidPriceLimit);
		}
		
        logger.debug("사정율 설정");
		
		// 사정율 설정
		if (noticeBase.getLong("basePrice") > 0) {
			Float prePrice = noticeBase.getFloat("prePrice");
			Float basePrice = noticeBase.getFloat("basePrice");
			
			noticeBase.put("confirmRateString", announcementHelper.getConfirmRate(basePrice, prePrice));
		}

		return noticeBase;
	}
	
	/**
	 * 공고 계약 타입 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getContractMethod(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getContractMethod", paramMap);
	}

	
	/**
	 * 공고 지역 제한 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNoticeLimitLocalList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getNoticeLimitLocalList", paramMap);
	}
	
	
	/**
	 * 공고 업종 제한 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNoticeLimitLicenseList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getNoticeLimitLicenseList", paramMap);
	}
	
	
	/**
	 * 공고 파일 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getNoticeFileList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getNoticeFileList", paramMap);
	}
	
	/**
	 * 관내주력면허
	 */
	public ResultDataList getLicenseList2(ParamMap paramMap) {
		return mrbidSql.list("LicenseCode.getLicenseList2", paramMap);
	}
	
	/**
	 * 참여 업체 조회
	 * 
	 * @param noticeNumber : 사업자번호 (- 없는 내용)
	 * 
	 */
	public ResultDataList getJoinCompanyList(ParamMap paramMap) {
		
		ResultDataMap joinCompany = mrbidSql.one("Announcement.getJoinCompany", paramMap);
		
		if (joinCompany == null) {
			return new ResultDataList();
		}
		
		ResultDataMap noticeBase = getNoticeBaseInfo(paramMap);
		
		String rankList = joinCompany.getString("rankList");
		
		paramMap.setParameter("rankList",rankList);
		
		return announcementHelper.decodeRankList(noticeBase, rankList);
	}
	
	/**
	 * 참여 업체 조회 (페이징)
	 * 
	 * @param decodeRankList
	 * @param limitFirst
	 * @param recordCountPerPage
	 * @return
	 */
	public ResultDataList getJoinCompanyListByPaging(ResultDataList decodeRankList
			, Integer limitFirst
			, Integer recordCountPerPage
			, String searchType
			, String searchKeyword) {

		ResultDataList resultList = new ResultDataList();
		
		if (limitFirst != null && recordCountPerPage != null) {
			
			for (int i = 0; i < recordCountPerPage; i++) {
				
				int idx = limitFirst + i;
				
				if (decodeRankList.size() <= idx) {
					break;
				}
				if (resultList.size() == recordCountPerPage) {
					break;
				}
				
				ResultDataMap company = decodeRankList.get(idx);
				
				// 검색 조건이 있을 경우
				if (StringUtils.isNotEmpty(searchType)
						&& StringUtils.isNotEmpty(searchKeyword)) {

					// 업체명 검색
					if (StringUtils.equals(searchType, "companyName")
							&& !StringUtils.contains(company.getString("companyName"), searchKeyword)) {
						
						continue;
						
					// 대표자 성명 검색
					} else if (StringUtils.equals(searchType, "companyCeo")
							&& !StringUtils.contains(company.getString("companyCeo"), searchKeyword)) {

						continue;
						
					// 사업자등록번호 검색
					} else if (StringUtils.equals(searchType, "bizNumber")
							&& !StringUtils.contains(company.getString("bizNumber"), searchKeyword)) {

						continue;
						
					}
				}
				
				resultList.add(company);
			}
		}
		
		return resultList;
	}
	
	/**
	 * 공고 원문 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getNoticeDetailManual(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getNoticeDetailManual", paramMap);
	}
	
	/**
	 * 공고 원문 추가 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getNoticeOriginal(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getNoticeOriginal", paramMap);
	}
	
	/**
	 * 복수 예가 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePrice(ParamMap paramMap) {
		// 복수예가 기본 정보 조회
		return mrbidSql.one("Announcement.getPrePrice", paramMap);
	}
	
	/**
	 * 알파원 - 공고번호 기준 예가15개 결과 이력조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePriceA1(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getPrePriceA1", paramMap);
	}
	
	/**
	 * 2023.03.02,
	 * 알파원 - 공고번호 기준 예가15개 결과 이력조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePriceA1V2(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getPrePriceA1V2", paramMap);
	}
	
	/**
	 * 알파원 - 복수 예가 생성
	 * 2023.2.22 PHJ
	 * 김과장 방법에서 평균값 사용
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPrePriceListV2(ParamMap paramMap) {
		//return mrbidSql.list("Announcement.getPrePriceList", paramMap); //6개월로 기간 줄여도 속도 너무 오래 걸림
		//return mrbidSql.list("Announcement.getPrePriceListNew", paramMap);
		return mrbidSql.list("Announcement.getPrePriceListV2", paramMap); //2023.02.15 평균값
	}
	
	/**
	 * 알파원 - 복수 예가 생성
	 * 2018.4.20 PHJ
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPrePriceList(ParamMap paramMap) {
		//return mrbidSql.list("Announcement.getPrePriceList", paramMap); //6개월로 기간 줄여도 속도 너무 오래 걸림
		return mrbidSql.list("Announcement.getPrePriceListNew", paramMap);
	}
	
	/**
	 * 알파원 - 분석공고 > 낙찰사정율 count
	 * 2018.10.01 PHJ
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisAdminResultAllA1(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.analysisAdminResultAllA1", paramMap);
	}
	
	/**
	 * +- 10순위 등록, 세이버매트릭스 데이터 생성
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisBoxListJob(ParamMap paramMap) {
		ResultDataList biddingManageList = mrbidSql.list("AnalysisMng.getAnalysisApproxBoxList2", paramMap);
		
		if (CollectionUtils.isNotEmpty(biddingManageList)) {
			// 공고 일련번호 설정
			for (ResultDataMap biddingManage : biddingManageList) {
				try {
					// 공고 상세 정보 조회
					paramMap.setParameter("number",biddingManage.getString("keyBaseTable"));
					ResultDataMap noticeBase = getNoticeBaseInfo(paramMap);
					
					// 공고 번호 재설정
					paramMap.put("noticeNumber", noticeBase.getString("noticeNumber"));
					
					Float resultPrice = noticeBase.getFloat("resultPrice");
					Float basePrice = noticeBase.getFloat("basePrice");
					Float noticeLowLimit = noticeBase.getFloat("noticeLowLimit");
					noticeBase.put("soldRate", announcementHelper.getSoldRate(resultPrice, basePrice, noticeLowLimit));
					
					int companyCnt = biddingManage.getInteger("totalJoiner");
					int miCompanySize = 0; //낙찰하한가 업체
					// 참여 업체 목록 조회
					ResultDataList joinCompanyList = getJoinCompanyList(paramMap);
					
					if (joinCompanyList != null && joinCompanyList.size() > 0) {
						
						for (ResultDataMap joinCompany : joinCompanyList) {
							if(joinCompany.getString("etc")!=null){
								if("예가초과".equals(joinCompany.getString("etc"))||"전자입찰취소신청".equals(joinCompany.getString("etc"))){
									miCompanySize++;
								}
							}
							
							// 투찰금액 설정
							Float myBidPrice = joinCompany.getFloat("bidPrice");;
							if(myBidPrice==null){
								myBidPrice = (float) 0;
							}
							Float aPrice = noticeBase.getFloat("aPrice");
							if(noticeBase.getLong("aPrice")>0){
								joinCompany.put("mySoldRate", announcementHelper.getSoldRate(aPrice,myBidPrice, basePrice, noticeLowLimit));
							}else{
								joinCompany.put("mySoldRate", announcementHelper.getSoldRate(myBidPrice, basePrice, noticeLowLimit));
							}
							
							//최종순위 확인
							if(joinCompany.getInteger("bidGrade")==1){
								joinCompany.put("newBidGrade", joinCompany.getInteger("bidGrade"));
							}else{
								String noticeOrgan = noticeBase.getString("noticeOrgan");
								String[] ArrOrgan = {"1","2","5","9","15","16","17","18","19","23","24","56"};
								joinCompany.put("newBidGrade", joinCompany.getInteger("bidGrade"));
								
								for (String string : ArrOrgan) {
									if(string.equals(noticeOrgan)){
										if(noticeBase.getFloat("confirmRateString")>joinCompany.getFloat("mySoldRate") && joinCompany.getFloat("mySoldRate")>0){
											if(joinCompany.getInteger("bidGrade")<0){
												joinCompany.put("newBidGrade", joinCompany.getInteger("bidGrade"));
											}else if(joinCompany.getInteger("bidGrade")>0){
												joinCompany.put("newBidGrade", joinCompany.getInteger("bidGrade")-1-companyCnt+miCompanySize);
											}
										}
									}
								}
								
								String[] ArrOrgan2 = {"3","4","6","7","10","11","12","13"};
								for (String string : ArrOrgan2) {
									if(noticeBase.getFloat("soldRate")>joinCompany.getFloat("mySoldRate")){
										if(joinCompany.getInteger("bidGrade")<0){
											joinCompany.put("newBidGrade", joinCompany.getInteger("bidGrade"));
										}else if(joinCompany.getInteger("bidGrade")<0){
											joinCompany.put("newBidGrade", joinCompany.getInteger("bidGrade")-1);
										}
									}
								}
							}
	
							if(joinCompany.getInteger("newBidGrade")==1) biddingManage.put("resultRateP1", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==2) biddingManage.put("resultRateP2", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==3) biddingManage.put("resultRateP3", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==4) biddingManage.put("resultRateP4", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==5) biddingManage.put("resultRateP5", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==6) biddingManage.put("resultRateP6", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==7) biddingManage.put("resultRateP7", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==8) biddingManage.put("resultRateP8", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==9) biddingManage.put("resultRateP9", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==10) biddingManage.put("resultRateP10", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-1) biddingManage.put("resultRateM1", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-2) biddingManage.put("resultRateM2", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-3) biddingManage.put("resultRateM3", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-4) biddingManage.put("resultRateM4", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-5) biddingManage.put("resultRateM5", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-6) biddingManage.put("resultRateM6", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-7) biddingManage.put("resultRateM7", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-8) biddingManage.put("resultRateM8", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-9) biddingManage.put("resultRateM9", joinCompany.getFloat("mySoldRate"));
							else if(joinCompany.getInteger("newBidGrade")==-10) biddingManage.put("resultRateM10", joinCompany.getFloat("mySoldRate"));
						}//end for
					}//end if							
				
					try {
						mrbidSql.insert("AnalysisMng.insertPosition", biddingManage);
					} catch (Exception e) {
						// TODO: handle exception
						mrbidSql.update("AnalysisMng.updatePosition", biddingManage);
					}
				} catch (Exception e) {
					// TODO: handle exception
					System.err.println("NoticeNumber:"+biddingManage.getString("noticeNumber"));
				}
			}
			
		}
		
		return biddingManageList;
	}
	
	/**
	 * 알파원 - 분석공고 > 낙찰사정율 count > 속도개선 위해서 db처리..
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAutoResultA1(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAutoResultA1", paramMap);
	}
	
	/**
	 * 2019-10-15
	 * (공고기관2개)알파원 - 분석공고 > 낙찰사정율 count > 속도개선 위해서 db처리..
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAutoResultA1Code(ParamMap paramMap) {
		return mrbidSql.list("AnalysisMng.getAutoResultA1Code", paramMap);
	}
	
	/**
	 * 알파원 - 복수 예가 선택번호
	 * 2018.4.20 PHJ
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPrePriceCaseList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getPrePriceCaseList", paramMap);
	}
	/**
	 * 알파원 -복수 예가 선택 이력 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPrePriceA1HstList(ParamMap paramMap) {
		return mrbidSql.list("Announcement.getPrePriceA1HstList", paramMap);
	}

	/**
	 * 복수 예가 정보 조회
	 * - 기존 관리 방식이 1:1 테이블이라 목록형으로 변환 되는 작업을 추가로 진행한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePriceInfo(ParamMap paramMap) {
		return announcementHelper.getPrePriceInfo(getPrePrice(paramMap));
	}
	
	/**
	 * 알파원 복수 예가 정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePriceInfoA1(ParamMap paramMap) {
		return announcementHelper.getPrePriceInfo(getPrePriceA1(paramMap));
	}
	
	/**
	 * 예가 계산기 결과 목록을 조회한다.
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getCalculateResult(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		ResultDataList previewList = new ResultDataList();
		ResultDataList previewResultList = new ResultDataList();
		ResultDataList previewEqualsList = new ResultDataList();
		
		List<Double> previewPriceList = paramMap.getDoubleList("previewPrice");
		List<Double> previewRateList = paramMap.getDoubleList("previewRate");
		
		Integer applyCount = paramMap.getInteger("applyCount");
		Integer selectCount = paramMap.getInteger("selectCount");
		Double noticeLowLimit = paramMap.getDouble("noticeLowLimit");
		Long basePrice = paramMap.getLong("basePrice");
		
		String calType = paramMap.getString("calType");
		String Rrandom = paramMap.getString("Rrandom"); //N:사용자임의산출
		Double userLimit = paramMap.getDouble("userlimit"); //사정율간격
		Double userLowLimit = paramMap.getDouble("userLowLimit"); //사용자 사정율하한
		Double userHighLimit = paramMap.getDouble("userHighLimit"); //사용자 사정율상한
		Double aPrice = (double) 0; //A값
		if(paramMap.getDouble("aPrice")!=null){
			aPrice = paramMap.getDouble("aPrice"); 
		}
		Double expect_rate = userHighLimit; 
		
		if(Rrandom.equals("N")){
			DecimalFormat df = new DecimalFormat("0.0000");
			
			while(expect_rate>=userLowLimit){
				ResultDataMap tempMap = new ResultDataMap();
				
				long submit_price = getDoubleValueByCalType(basePrice*expect_rate/100, calType); //예비가격
				long previewPrice = getDoubleValueByCalType(submit_price*noticeLowLimit/100, calType); //투찰금액
				
				//2019-09-06 A값 확인 최종산식
				if(aPrice>0){
					previewPrice = getDoubleValueByCalType(((submit_price-aPrice)*noticeLowLimit/100)+aPrice, calType); //투찰금액
				}
				
				tempMap.addParameter("previewPrice", previewPrice);
				tempMap.addParameter("previewRate", expect_rate);
				previewResultList.add(tempMap);
				expect_rate = expect_rate-userLimit;
			}
		}else{
			// 예가 목록 설정
			for (int i = 0; i < previewPriceList.size() && i < applyCount; i++) {
				
				ResultDataMap preview = new ResultDataMap();
				
				Double previewPrice = previewPriceList.get(i);
				Double previewRate = previewRateList.get(i);
				
				preview.put("previewPrice", previewPrice);
				preview.put("previewRate", previewRate);
				preview.put("noticeLowLimit", noticeLowLimit);
				preview.put("basePrice",basePrice);
				
				if(aPrice>0){
					preview.put("aPrice",aPrice);
				}
				
				previewList.add(preview);
			}
			
			// 1356개 예가 목록 설정
			switch (selectCount) {
				case 2 : {
					for (int i = 0; i < previewList.size(); i++) {
						for (int j = i + 1; j < previewList.size(); j++) {
							previewResultList.add(calculatePreview(previewList, calType, i, j));
						}
					}
					
					break;
				}
				case 3 : {
					for (int i = 0; i < previewList.size(); i++) {
						for (int j = i + 1; j < previewList.size(); j++) {
							for (int k = j + 1; k < previewList.size(); k++) {
								previewResultList.add(calculatePreview(previewList, calType, i, j, k));
							}
						}
					}
					
					break;
				}
				case 4 : {
					for (int i = 0; i < previewList.size(); i++) {
						for (int j = i + 1; j < previewList.size(); j++) {
							for (int k = j + 1; k < previewList.size(); k++) {
								for (int z = k + 1; z < previewList.size(); z++) {
									previewResultList.add(calculatePreview(previewList, calType, i, j, k, z));
								};
							}
						}
					}
					
					break;
				}
				default : break;
			}
		}
		
		// 금액별로 오름차순 정렬
		ResultDataSort.sortDoubleDesc(previewResultList, "previewPrice");
		
		// 동가 목록 설정
		for (int i = 0; i < previewResultList.size(); i++) {
			
			ResultDataMap preivewResult = previewResultList.get(i);
			
			long previewPrice = preivewResult.getLong("previewPrice");
			double previewRate = preivewResult.getDouble("previewRate");
			long tempPreviewPrice = 0;
			int equalsCount = 0;
			
			for (int j = 0; j < previewResultList.size(); j++) {
				ResultDataMap preivewResult2 = previewResultList.get(j);
				tempPreviewPrice = preivewResult2.getLong("previewPrice"); 
				
				// 동일한 값이 있는 경우
				if (previewPrice == tempPreviewPrice) {
					equalsCount++;
				}
			}
			
			if (equalsCount > 1) {
				ResultDataMap equalsPreview = new ResultDataMap();
				
				equalsPreview.put("previewPrice", previewPrice);
				equalsPreview.put("previewRate", previewRate);
				equalsPreview.put("equalsCount", equalsCount);
				
				String passYn = "N";
				for (int t = 0; t < previewEqualsList.size(); t++) {
					ResultDataMap tempMap = previewEqualsList.get(t);
					if(previewPrice==tempMap.getLong("previewPrice")){
						passYn="Y";
					}
				}
				
				if(passYn.equals("N")){
					previewEqualsList.add(equalsPreview);
				}
			}
		}
		
		result.put("previewList", previewList);
		result.put("previewResultList", previewResultList);
		result.put("previewEqualsList", previewEqualsList);
		
		// view에서 중첩 loop를 사용해야 해서 자바 내부에서 중첩 list 생성
		// - 추후 taglib로 변환 가능하나 시관관계상 여기서 처리함.
		List<List<ResultDataList>> previewResultDivideList = new ArrayList<List<ResultDataList>>();
		List<ResultDataList> previewResultFirstList = new ArrayList<ResultDataList>();
		ResultDataList previewResultSecondList =  new ResultDataList();

		boolean odd = false;
		
		for (int i = 0; i < previewResultList.size(); i++) {
			
			ResultDataMap prev = i > 0 ? previewResultList.get(i - 1) : null;
			ResultDataMap current = previewResultList.get(i);
			
			long previewPrice = current.getLong("previewPrice");
			long previewPricePrev = prev != null ? prev.getLong("previewPrice") : -999;
			
			// 기존값과 동일한 값인지 확인
			if (previewPrice != previewPricePrev) {
				odd = !odd;
			}
			
			current.put("odd", odd);
			
			previewResultSecondList.add(current);

			if (previewResultSecondList.size() == 30 || previewResultList.size() == i + 1) {
				previewResultFirstList.add(previewResultSecondList);
				
				if (previewResultList.size() > i + 1) {
					previewResultSecondList = new ResultDataList();
				}
			}
			
			if (previewResultFirstList.size() == 4 || previewResultList.size() == i + 1) {
				previewResultDivideList.add(previewResultFirstList);
				
				if (previewResultList.size() > i + 1) {
					previewResultFirstList = new ArrayList<ResultDataList>();
				}
			}
		}
		
		result.put("previewResultDivideList", previewResultDivideList);
		
		//동가목록 다시 정렬
		List<List<ResultDataList>> previewEqualsDivideList = new ArrayList<List<ResultDataList>>();
		List<ResultDataList> previewEqualsFirstList = new ArrayList<ResultDataList>();
		ResultDataList previewEqualsSecondList =  new ResultDataList();

		for (int i = 0; i < previewEqualsList.size(); i++) {
			
			ResultDataMap prev = i > 0 ? previewEqualsList.get(i - 1) : null;
			ResultDataMap current = previewEqualsList.get(i);
			
			long previewPrice = current.getLong("previewPrice");
			long previewPricePrev = prev != null ? prev.getLong("previewPrice") : -999;
			
			previewEqualsSecondList.add(current);

			if (previewEqualsSecondList.size() == 30 || previewEqualsList.size() == i + 1) {
				previewEqualsFirstList.add(previewEqualsSecondList);
				
				if (previewEqualsList.size() > i + 1) {
					previewEqualsSecondList = new ResultDataList();
				}
			}
			
			if (previewEqualsFirstList.size() == 4 || previewEqualsList.size() == i + 1) {
				previewEqualsDivideList.add(previewEqualsFirstList);
				
				if (previewEqualsList.size() > i + 1) {
					previewEqualsFirstList = new ArrayList<ResultDataList>();
				}
			}
		}
		
		result.put("previewEqualsDivideList", previewEqualsDivideList);
		
		return result;
	}
	
	/**
	 * vip > 1365예가 조회
	 * @param paramMap
	 * @return
	 */
    public ResultDataMap getCalculateResultVip(ParamMap paramMap) {
		
		ResultDataMap result = new ResultDataMap();
		ResultDataList previewList = new ResultDataList();
		ResultDataList previewResultList = new ResultDataList();
		ResultDataList previewEqualsList = new ResultDataList();
		
		List<Double> previewPriceList = paramMap.getDoubleList("previewPrice");
		List<Double> previewRateList = paramMap.getDoubleList("previewRate");
		
		Integer applyCount = paramMap.getInteger("applyCount");
		Integer selectCount = paramMap.getInteger("selectCount");
		Double noticeLowLimit = paramMap.getDouble("noticeLowLimit");
		Long basePrice = paramMap.getLong("basePrice");
		
		String calType = paramMap.getString("calType");
		String Rrandom = paramMap.getString("Rrandom"); //N:사용자임의산출
		Double userLimit = paramMap.getDouble("userlimit"); //사정율간격
		Double userLowLimit = paramMap.getDouble("userLowLimit"); //사용자 사정율하한
		Double userHighLimit = paramMap.getDouble("userHighLimit"); //사용자 사정율상한
		Double expect_rate = userHighLimit; 
		
		if(Rrandom.equals("N")){
			DecimalFormat df = new DecimalFormat("0.0000");
			
			while(expect_rate>=userLowLimit){
				ResultDataMap tempMap = new ResultDataMap();
				
				long submit_price = getDoubleValueByCalType(basePrice*expect_rate/100, calType); //예비가격
				long previewPrice = getDoubleValueByCalType(submit_price*noticeLowLimit/100, calType); //투찰금액
				
				tempMap.addParameter("previewPrice", previewPrice);
				tempMap.addParameter("previewRate", expect_rate);
				previewResultList.add(tempMap);
				expect_rate = expect_rate-userLimit;
			}
		}else{
			// 예가 목록 설정
			for (int i = 0; i < previewPriceList.size() && i < applyCount; i++) {
				
				ResultDataMap preview = new ResultDataMap();
				
				Double previewPrice = previewPriceList.get(i);
				Double previewRate = previewRateList.get(i);
				
				preview.put("previewPrice", previewPrice);
				preview.put("previewRate", previewRate);
				preview.put("noticeLowLimit", noticeLowLimit);
				preview.put("basePrice",basePrice);
				
				previewList.add(preview);
			}
			
			// 1356개 예가 목록 설정
			switch (selectCount) {
				case 2 : {
					for (int i = 0; i < previewList.size(); i++) {
						for (int j = i + 1; j < previewList.size(); j++) {
							previewResultList.add(calculatePreview(previewList, calType, i, j));
						}
					}
					
					break;
				}
				case 3 : {
					for (int i = 0; i < previewList.size(); i++) {
						for (int j = i + 1; j < previewList.size(); j++) {
							for (int k = j + 1; k < previewList.size(); k++) {
								previewResultList.add(calculatePreview(previewList, calType, i, j, k));
							}
						}
					}
					
					break;
				}
				case 4 : {
					for (int i = 0; i < previewList.size(); i++) {
						for (int j = i + 1; j < previewList.size(); j++) {
							for (int k = j + 1; k < previewList.size(); k++) {
								for (int z = k + 1; z < previewList.size(); z++) {
									previewResultList.add(calculatePreview(previewList, calType, i, j, k, z));
								};
							}
						}
					}
					
					break;
				}
				default : break;
			}
		}
		
		// 금액별로 오름차순 정렬
		ResultDataSort.sortDoubleDesc(previewResultList, "previewPrice");
		
		// 동가 목록 설정
		for (int i = 0; i < previewResultList.size(); i++) {
			
			ResultDataMap preivewResult = previewResultList.get(i);
			
			long previewPrice = preivewResult.getLong("previewPrice");
			double previewRate = preivewResult.getDouble("previewRate");
			long tempPreviewPrice = 0;
			int equalsCount = 0;
			
			for (int j = 0; j < previewResultList.size(); j++) {
				ResultDataMap preivewResult2 = previewResultList.get(j);
				tempPreviewPrice = preivewResult2.getLong("previewPrice"); 
				
				// 동일한 값이 있는 경우
				if (previewPrice == tempPreviewPrice) {
					equalsCount++;
				}
			}
			
			if (equalsCount > 1) {
				ResultDataMap equalsPreview = new ResultDataMap();
				
				equalsPreview.put("previewPrice", previewPrice);
				equalsPreview.put("previewRate", previewRate);
				equalsPreview.put("equalsCount", equalsCount);
				
				String passYn = "N";
				for (int t = 0; t < previewEqualsList.size(); t++) {
					ResultDataMap tempMap = previewEqualsList.get(t);
					if(previewPrice==tempMap.getLong("previewPrice")){
						passYn="Y";
					}
				}
				
				if(passYn.equals("N")){
					previewEqualsList.add(equalsPreview);
				}
			}
		}
		
		result.put("previewList", previewList);
		result.put("previewResultList", previewResultList);
		result.put("previewEqualsList", previewEqualsList);
		
		// view에서 중첩 loop를 사용해야 해서 자바 내부에서 중첩 list 생성
		// - 추후 taglib로 변환 가능하나 시관관계상 여기서 처리함.
		List<List<ResultDataList>> previewResultDivideList = new ArrayList<List<ResultDataList>>();
		List<ResultDataList> previewResultFirstList = new ArrayList<ResultDataList>();
		ResultDataList previewResultSecondList =  new ResultDataList();

		boolean odd = false;
		
		for (int i = 0; i < previewResultList.size(); i++) {
			
			ResultDataMap prev = i > 0 ? previewResultList.get(i - 1) : null;
			ResultDataMap current = previewResultList.get(i);
			
			long previewPrice = current.getLong("previewPrice");
			long previewPricePrev = prev != null ? prev.getLong("previewPrice") : -999;
			
			// 기존값과 동일한 값인지 확인
			if (previewPrice != previewPricePrev) {
				odd = !odd;
			}
			
			current.put("odd", odd);
			
			previewResultSecondList.add(current);

			if (previewResultSecondList.size() == 30 || previewResultList.size() == i + 1) {
				previewResultFirstList.add(previewResultSecondList);
				
				if (previewResultList.size() > i + 1) {
					previewResultSecondList = new ResultDataList();
				}
			}
			
			if (previewResultFirstList.size() == 4 || previewResultList.size() == i + 1) {
				previewResultDivideList.add(previewResultFirstList);
				
				if (previewResultList.size() > i + 1) {
					previewResultFirstList = new ArrayList<ResultDataList>();
				}
			}
		}
		
		result.put("previewResultDivideList", previewResultDivideList);
		
		//동가목록 다시 정렬
		List<List<ResultDataList>> previewEqualsDivideList = new ArrayList<List<ResultDataList>>();
		List<ResultDataList> previewEqualsFirstList = new ArrayList<ResultDataList>();
		ResultDataList previewEqualsSecondList =  new ResultDataList();

		for (int i = 0; i < previewEqualsList.size(); i++) {
			
			ResultDataMap prev = i > 0 ? previewEqualsList.get(i - 1) : null;
			ResultDataMap current = previewEqualsList.get(i);
			
			long previewPrice = current.getLong("previewPrice");
			long previewPricePrev = prev != null ? prev.getLong("previewPrice") : -999;
			
			previewEqualsSecondList.add(current);

			if (previewEqualsSecondList.size() == 30 || previewEqualsList.size() == i + 1) {
				previewEqualsFirstList.add(previewEqualsSecondList);
				
				if (previewEqualsList.size() > i + 1) {
					previewEqualsSecondList = new ResultDataList();
				}
			}
			
			if (previewEqualsFirstList.size() == 4 || previewEqualsList.size() == i + 1) {
				previewEqualsDivideList.add(previewEqualsFirstList);
				
				if (previewEqualsList.size() > i + 1) {
					previewEqualsFirstList = new ArrayList<ResultDataList>();
				}
			}
		}
		
		result.put("previewEqualsDivideList", previewEqualsDivideList);
		
		return result;
	}
	
	/**
	 * 예가 미리보기를 계산한다.
	 * 
	 * @param previewList
	 * @param calType
	 * @param idx
	 * @return
	 */
	private ResultDataMap calculatePreview(ResultDataList previewList, String calType, int... idx) {
		
		if (idx == null) return null;
		
		ResultDataMap result = new ResultDataMap();
		
		double previewPrice = 0;
		double previewRate = 0;
		double noticeLowLimit = 0;
		double aPrice = 0;
		Long init_cost = 0L; //기초금액

		for (int i = 0; i < idx.length; i++) {
			ResultDataMap preview = previewList.get(idx[i]);
			
			previewPrice += preview.getDouble("previewPrice");
			previewRate += preview.getDouble("previewRate");
			noticeLowLimit = preview.getDouble("noticeLowLimit")/100;
			init_cost = preview.getLong("basePrice");
			if(preview.getDouble("aPrice")!=null){
				aPrice = preview.getDouble("aPrice");
			}
		}
		
		long previewPriceResult = getDoubleValueByCalType(previewPrice / idx.length, calType);
		long submit_price = getDoubleValueByCalType(previewPriceResult*noticeLowLimit, calType); //투찰금액
		
		//2019-09-10 A값 확인후 최종 산식
		if(aPrice>0){
			submit_price = getDoubleValueByCalType(((previewPriceResult-aPrice)*noticeLowLimit)+aPrice, calType); //투찰금액
		}
		
		//사정율계산
		double calVal2=((getDoubleValueByCalType2(submit_price*100/noticeLowLimit, calType)-init_cost)*100/init_cost)+100;
		
		if(aPrice>0){
			calVal2 = ((((submit_price-aPrice)/noticeLowLimit)+aPrice)/init_cost)*10000;
			
		}
		
		DecimalFormat df = new DecimalFormat("0.0000");
		float previewRateResult  = Float.parseFloat(df.format(calVal2/100));
		
		//double previewRateResult = previewRate / idx.length;
		
		result.put("previewPrice", submit_price);
		result.put("previewRate", previewRateResult);
		result.put("number", idx);
		
		return result;
	}
	
	/**
	 * Double 값을 타입에 따라 올림/내림/반올림 처리를 한다.
	 * 
	 * - ceil : 올림
	 * - floor : 내림
	 * - round : 반올림
	 * 
	 * @param value
	 * @param calType
	 * @return
	 */
	private long getDoubleValueByCalType(double value, String calType) {
		
		Double reuslt = value;
		
		if (StringUtils.equals(calType, "ceil")) {
			reuslt = Math.ceil(value);
		} else if (StringUtils.equals(calType, "floor")) {
			reuslt = Math.floor(value);
		} else if (StringUtils.equals(calType, "round")) {
			return Math.round(value);
		}
		
		return reuslt.longValue();
	}
	
	/**
	 * Double 값을 타입에 따라 올림/내림/반올림 처리를 한다.
	 * 
	 * - ceil : 올림
	 * - floor : 내림
	 * - round : 반올림
	 * 
	 * @param value
	 * @param calType
	 * @return
	 */
	private Double getDoubleValueByCalType2(double value, String calType) {
		
		Double reuslt = value;
		
		if (StringUtils.equals(calType, "ceil")) {
			reuslt = Math.ceil(value);
		} else if (StringUtils.equals(calType, "floor")) {
			reuslt = Math.floor(value);
		} else if (StringUtils.equals(calType, "round")) {
			return (double) Math.round(value);
		}
		
		return reuslt;
	}
	
	/**
	 * 알파원신규 > 낙찰사정율 count > 이전 자료 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteAutoResultA1(ParamMap paramMap) {
		return mrbidSql.insert("AnalysisMng.deleteAutoResultA1", paramMap);
	}
	
	/**
	 * 알파원신규 > 낙찰사정율 count
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertAutoResultA1(ParamMap paramMap) {
		return mrbidSql.insert("AnalysisMng.insertAutoResultA1", paramMap);
	}
	
	/**
	 * 알파원 예가통계 개선
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertAutoPrePriceA1(ParamMap paramMap) {
		return mrbidSql.insert("AnalysisMng.insertPrePriceA1", paramMap);
	}
	
	/**
	 * 알파원 예가번호통계 개선
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertAutoPrePriceA1Cnt(ParamMap paramMap) {
		return mrbidSql.insert("AnalysisMng.insertPrePriceA1Cnt", paramMap);
	}
	
	/**
	 * (공고기관 2개 기준)알파원신규 > 낙찰사정율 count
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int insertAutoResultA1Code(ParamMap paramMap) {
		return mrbidSql.insert("AnalysisMng.insertAutoResultA1Code", paramMap);
	}
	
	/**
	 * (공고기관 2개 기준)알파원신규 > 낙찰사정율 count > 이전 자료 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteAutoResultA1Code(ParamMap paramMap) {
		return mrbidSql.insert("AnalysisMng.deleteAutoResultA1Code", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public int deleteRivalMemo() {
		return mrbidSql.delete("AnalysisMng.deleteRivalMemo");
	}
}
