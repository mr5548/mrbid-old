package kr.co.mrbid1.svc.announcement.service;

import java.util.List;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;

@Service("apiService")
public class ApiService extends MrbidAbstractService {
	
	/**
	 * 국방부 시설경쟁입찰목록
	 * 
	 * @return
	 */
	public ResultDataList selectBidPblancInfoService(ParamMap paramMap) {
		return mrbidSql.list("Api.selectBidPblancInfoService", paramMap);
	}
	
	/**
	 * 국방부 시설경쟁입찰목록
	 * 
	 * @return
	 */
	public ResultDataList getBidPblancInfoService(ParamMap paramMap) {
		return mrbidSql.list("Api.getBidPblancInfoService", paramMap);
	}
	
	/**
	 * 국방부 입찰공고정보서비스 insert
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertBidPblancInfoService(ParamMap paramMap) {
		return mrbidSql.insert("Api.insertBidPblancInfoService", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 입찰공고목록 정보에 대한 공사
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertBidPblancListInfoCnstwk(ParamMap paramMap) {
		return mrbidSql.insert("Api.insertBidPblancListInfoCnstwk", paramMap) > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertServiceLog(String paramMap) {
		mrbidSql.delete("Api.deleteServiceLog", paramMap);
		return mrbidSql.insert("Api.insertServiceLog", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 국방부 시설경쟁입찰 update
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateBidPblancInfoService(ParamMap paramMap) {
		return mrbidSql.insert("Api.updateBidPblancInfoService", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 나라장터 입찰공고>공사
	 * @param code
	 * @return
	 */
	public ResultDataList selectBidPublicInfoService(ParamMap paramMap) {
		return mrbidSql.list("Api.selectBidPublicInfoService", paramMap);
	}
	
	public ResultDataList selectBidPublicInfoService2(ParamMap paramMap) {
		return mrbidSql.list("Api.selectBidPublicInfoService2", paramMap);
	}
	
	/**
	 * 나라장터 입찰공고>공사 부가정보 및 공고PK조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList selectBidPublicInfoServiceNoticeNumber(ParamMap paramMap) {
		return mrbidSql.list("Api.selectBidPublicInfoServiceNoticeNumber", paramMap);
	}
	
	public ResultDataList selectTest(ParamMap paramMap) {
		return mrbidSql.list("Api.selectTest", paramMap);
	}
	
	public ResultDataList selectTestCode(ParamMap paramMap) {
		return mrbidSql.list("Api.selectTestCode", paramMap);
	}
	
	/**
	 * 개찰결과 등록 여부 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList isDuplicationResultPK(ParamMap paramMap) {
		return mrbidSql.list("Api.isDuplicationResultPK", paramMap);
	}
	
	/**
	 * 참여업체, 예가없는 공고 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList isDuplicationResultPK2(ParamMap paramMap) {
		return mrbidSql.list("Api.isDuplicationResultPK2", paramMap);
	}
	
	public ResultDataList isDuplicationResultPK3(ParamMap paramMap) {
		return mrbidSql.list("Api.isDuplicationResultPK3", paramMap);
	}
	
	/**
	 * 나라장터 입찰공고>공사>공고번호,차수 중복 확인
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationBidNtceNo(ParamMap paramMap) {
		Integer cnt = mrbidSql.count("Api.isDuplicationBidNtceNo", paramMap); 
		
		return cnt != null && cnt > 0;
	}
	
	public boolean isServiceLog(String code) {
		Integer cnt = mrbidSql.count("Api.isServiceLog", code); 
		
		return cnt != null && cnt > 0;
	}
	
	public ResultDataList isAppLog(String confirmYn) {
		return mrbidSql.list("Api.isAppLog", confirmYn); 
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void logSmsSend(ParamMap paramMap) {
		mrbidSql.insert("AnalysisMng.insertMyboxSms", paramMap);
	}
	
	@Transactional(propagation=Propagation.REQUIRED)
	public void insertNoticeCopy() {
		mrbidSql.insert("AnalysisMng.insertNoticeCopy", null);
	}
	
	/**
	 * 지역 전국 확인용
	 * @param paramMap
	 * @return
	 */
	public ResultDataList isDuplicationLocal(ParamMap paramMap) {
		return mrbidSql.list("Api.isDuplicationLocal", paramMap); 
	}
	
	/**
	 * 나라장터 입찰공고>공사>기초금액 입력 대상 확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataList isDuplicationBssamt(ParamMap paramMap) {
		return mrbidSql.list("Api.isDuplicationBssamt", paramMap); 
	}
	
	/**
	 * 나라장터 입찰공고>공사>부가정보 update
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateBidPblancListInfo(ParamMap paramMap) {
		return mrbidSql.insert("Api.updateBidPblancListInfo", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 공고 계약 타입 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getContractMethod(ParamMap paramMap) {
		return mrbidSql.one("Api.getContractMethod", paramMap);
	}
	
	/**
	 * 면허 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getLicense(ParamMap paramMap) {
		return mrbidSql.one("License.getSearchLicenseList", paramMap);
	}
	
	/**
	 * 실수요 기관 정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap selectNoticeOrganSub(ParamMap paramMap) {
		return mrbidSql.one("Organization.selectNoticeOrganSub", paramMap);
	}
	
	/**
	 * 공고기관 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap selectOrgan(ParamMap paramMap) {
		return mrbidSql.one("OrganCode.getOrgan", paramMap);
	}
	
	/**
	 * 복수예가 기본 정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPrePrice(ParamMap paramMap) {
		return mrbidSql.one("Announcement.getPrePrice", paramMap);
	}
	
	/**
	 * 지역코드 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getLocalInfo(ParamMap paramMap) {
		return mrbidSql.one("Api.getLocalInfo", paramMap);
	}
	
	public ResultDataMap getLocalInfo2(ParamMap paramMap) {
		return mrbidSql.one("LocalInfo.getLocalInfo", paramMap);
	}
	/**
	 * 공고 지역코드 insert
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertNoticeLocal(ParamMap paramMap) {
		return mrbidSql.insert("AnnouncementMng.insertNoticeLocal", paramMap) > 0 ? true :false;
	}
	
	

	public int getPointListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Point.getPointListTotalCount", paramMap);
	}
	
	/**
	 * 조회조건에 맞는 포인트 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.select_tb_bidpoint_list2", paramMap);
	}
	
	/**
	 * 포인트관리
	 * @param paramMap
	 * @return
	 */
	public ResultDataList pointListFull(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.select_tb_bidpoint_list3", paramMap);
	}
	
	/**
	 * 포인트누적현황
	 * @param paramMap
	 * @return
	 */
	public ResultDataList pointSumList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.select_tb_bidpoint_info", paramMap);
	}
	
	/**
	 * 포인트정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPointInfo(ParamMap paramMap) {
		return mrbidSql.one("Point.getPointInfo", paramMap);
	}
	
	/**
	 * 포인트조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getBidpointList(ParamMap paramMap) {
		return mrbidSql.one("Point.getBidpointList", paramMap);
	}
	
	/**
	 * 포인트 상태변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePoint(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePoint", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트정보 변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트 상태변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointList(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointList", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트정보 변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo2(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo2", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트정보 변경
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo3(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo3", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트신청하기
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePointInfo4(ParamMap paramMap) {
		int result = mrbidSql.update("Point.updatePointInfo4", paramMap);
		return result > 0 ? true :false;
	}
	
	/**
	 * 포인트 삭제 
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deletePoint(ParamMap paramMap) {
		mrbidSql.delete("Point.deletePoint", paramMap);
	}
	
	/**
	 * 이행률조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFulfillList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getFulfillList", paramMap);
	}
	
	/**
	 * 이행률통계 정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointRatePro2(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getPointRatePro2", paramMap);
	}
	
	/**
	 * 이행률통계 정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPointRatePro3(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getPointRatePro3", paramMap);
	}
	
	/**
	 * 이행률건수 이전달확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getPointRatePro4(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("Point.getPointRatePro4", paramMap);
	}
	
	/**
	 * 포인트지급확인
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getBidpointCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.one("Point.getBidpointCount", paramMap);
	}
	
	/**
	 * 이행률통계 정보
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getFulFillList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Point.getFulFillList", paramMap);
	}
	
	
	
	/**
	 * 포인트지급 등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertPointList(ParamMap paramMap) {
		
		return mrbidSql.insert("Point.insertPointList", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 경쟁사 중복확인
	 * @param paramMap
	 * @return
	 */
	public boolean isDuplicationCompany2(ParamMap paramMap) {
		// TODO Auto-generated method stub
		Integer cnt = mrbidSql.count("RivalMember.isDuplicationCompany2", paramMap);
		return cnt != null && cnt > 0;
	}
	
	public boolean isDuplicationCompany3(ParamMap paramMap) {
		// TODO Auto-generated method stub
		Integer cnt = mrbidSql.count("RivalMember.isDuplicationCompany3", paramMap);
		return cnt != null && cnt > 0;
	}
	
	public boolean isDuplicationCompany4(ParamMap paramMap) {
		// TODO Auto-generated method stub
		Integer cnt = mrbidSql.count("RivalMember.isDuplicationCompany4", paramMap);
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 경쟁사 관리, 면허 확인
	 * @param paramMap
	 * @return
	 */
	public boolean getLicenseCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		paramMap.setParameter("searchPart","0");
		//paramMap.setParameter("searchKey","licenseName");
		paramMap.setParameter("searchKey","code");
		Integer cnt = mrbidSql.count("LicenseCode.getLicenseListTotalCount", paramMap);
		return cnt != null && cnt > 0;
	}
	
	/**
	 * 경쟁사 등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertTCompanyInfoAPI(ParamMap paramMap) {
		return mrbidSql.insert("Api.insertTCompanyInfoAPI", paramMap) > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateTCompanyInfoAPI(ParamMap paramMap) {
		return mrbidSql.update("Api.updateTCompanyInfoAPI", paramMap) > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateTCompanyInfoAPICode(ParamMap paramMap) {
		return mrbidSql.update("Api.updateTCompanyInfoAPICode", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 경쟁사 목록 공고건수 등록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getRivalList2() {
		ParamMap paramMap = new ParamMap();
		ResultDataList list =  mrbidSql.list("RivalMember.getRivalMemberList3", paramMap);
		for(ResultDataMap row : list){
			row.put("bidCount", mrbidSql.count("RivalMember.getBidCount", row));
			row.put("successBidCount", mrbidSql.count("RivalMember.getSuccessBidCount", row));
			mrbidSql.update("Api.updateTCompanyInfoAPI3", row);
		}

		return list;
	}
	
	/**
	 * 경쟁사 면허
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateTCompanyInfoAPI2(ParamMap paramMap) {
		return mrbidSql.update("Api.updateTCompanyInfoAPI2", paramMap) > 0 ? true :false;
	}
}