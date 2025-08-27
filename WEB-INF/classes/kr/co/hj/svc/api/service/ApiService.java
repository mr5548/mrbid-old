package kr.co.hj.svc.api.service;

import java.io.InputStream;

import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.dataaccess.mybatis.sqlsession.AsmResultDataSqlSessionTemplate;

@Service("apiService")
public class ApiService extends MrbidAbstractService {
	private SqlSessionFactory sqlSessionFactory;
	AsmResultDataSqlSessionTemplate session;
	
	public ApiService(){
		InputStream inputStream = null;
		
		try {
			String resource = "kr/co/hj/svc/api/service/SqlMapConfig.xml";
			inputStream = Resources.getResourceAsStream(resource);
			sqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream); 
			session = new AsmResultDataSqlSessionTemplate(sqlSessionFactory);
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
	
	public ResultDataMap testlist(ParamMap paramMap) {
		return session.one("Api.testlist", paramMap);
		
		//return session.selectOne("Api.d2b_getFcltyCmpetBidPblancList", paramMap);
	}
	
	
	/**
	 * 국방부 시설경쟁입찰목록
	 * 
	 * @return
	 */
	public ResultDataList selectBidPblancInfoService(ParamMap paramMap) {
		return session.list("Api.selectBidPblancInfoService", paramMap);
	}
	
	/**
	 * 국방부 시설경쟁입찰목록
	 * 
	 * @return
	 */
	public ResultDataList getBidPblancInfoService(ParamMap paramMap) {
		return session.list("Api.getBidPblancInfoService", paramMap);
	}
	
	/**
	 * 국방부 입찰공고정보서비스 insert
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertBidPblancInfoService(ParamMap paramMap) {
		return session.insert("Api.insertBidPblancInfoService", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 국방부 시설경쟁입찰 update
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateBidPblancInfoService(ParamMap paramMap) {
		return session.insert("Api.updateBidPblancInfoService", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 공고 계약 타입 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getContractMethod(ParamMap paramMap) {
		return session.one("Api.getContractMethod", paramMap);
	}
	
	/**
	 * 실수요 기관 정보 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap selectNoticeOrganSub(ParamMap paramMap) {
		return session.one("Organization.selectNoticeOrganSub", paramMap);
	}
	
	/**
	 * 지역코드 조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getLocalInfo(ParamMap paramMap) {
		return session.one("Api.getLocalInfo", paramMap);
	}
	
	/**
	 * 공고 지역코드 insert
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertNoticeLocal(ParamMap paramMap) {
		return session.insert("AnnouncementMng.insertNoticeLocal", paramMap) > 0 ? true :false;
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
}