package kr.co.mrbid1.svc.report.service;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.Calendar;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.IpUtil;

@Service("reportService")
public class ReportService extends MrbidAbstractService {
	
	@Resource(name = "licenseService")
	private LicenseService licenseService;
	
	@Resource(name = "localInfoService")
	private LocalInfoService localInfoService;
	
	/**
	 * 회원 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMember(ParamMap paramMap) {
		return mrbidSql.one("Member.getMember", paramMap);
	}
	
	/**
	 * 아이디 중복 여부 확인
	 * 
	 * @param paramMap
	 * @return
	 */
	public boolean duplicationIdCheck(String mpId) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("mpId", mpId);
		
		ResultDataMap memberInfo =  mrbidSql.one("Member.getMember", paramMap);
		return memberInfo == null;
	}
	
	/**
	 * 사업자번호 중복 여부 확인
	 * 
	 * @param paramMap
	 * @return
	 */
	public boolean duplicationBusyCheck(String mpBusyNum) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("mpBusyNum", mpBusyNum);
		
		ResultDataMap memberInfo =  mrbidSql.one("Member.getMember", paramMap);
		return memberInfo == null;
	}
	
	/**
	 * 비밀번호 동일 여부 확인
	 * 
	 * @param paramMap
	 * @return
	 */
	public boolean equalsPasswordCheck(String mpId, String mpPw) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("mpId", mpId);
		
		ResultDataMap memberInfo =  mrbidSql.one("Member.getMember", paramMap);
		
		logger.debug("[password check] target : " + mpPw);
		logger.debug("[password check] check : " + memberInfo.getString("mpPw"));
		
		return StringUtils.equals(mpPw, memberInfo.getString("mpPw"));
	}

	/**
	 * 조회조건에 맞는 고객목록 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getReportList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Report.getReportList", paramMap);
	}
	
	/**
	 * 영업부 콜 통계
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getCallList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Report.getCallList", paramMap);
	}
	
	/**
	 * 회원상태 변경이력
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getClientHst(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Member.getClientHst", paramMap);
	}

	/**
	 * 회원상세조회
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getClient(ParamMap paramMap) {
		// 회원 기본정보
		ResultDataMap result = new ResultDataMap();
		ResultDataMap base = mrbidSql.one("Member.getClient", paramMap);
		result.put("base",base);
		result.put("siljukList", mrbidSql.list("Member.getSiljukList", paramMap));

		//전체메모리스트
		result.put("memoList", mrbidSql.list("Member.getMemoList", paramMap));

		// 분석부 메모 조회
		result.put("analysisMemoList", getAnalysisMemoList(paramMap));
		
		// 영업부 메모 조회
		result.put("businessMemoList", getBusinessMemoList(paramMap));

		// 전화번호 리스트
		result.put("phoneList", mrbidSql.list("Member.getPhoneList", paramMap));
		
		//paramMap.put("companyNumber", StringUtils.replace(base.getString("mpBusyNum"), "-", ""));
		//result.put("licenseSiljukList", mrbidSql.list("Member.getSiljukListByLicense", paramMap));
		
		return result;
	}

	/**
	 * 해당업체의 분석부메모목록 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getAnalysisMemoList(ParamMap paramMap) {
		paramMap.put("memoType", "2");
		return mrbidSql.list("Member.getMemoList", paramMap);
	}

	/**
	 * 해당업체의 영업부 메모목록 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getBusinessMemoList(ParamMap paramMap) {
		paramMap.put("memoType", "12");
		return mrbidSql.list("Member.getMemoList", paramMap);
	}

	/**
	 * 해당업체의 메모목록 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMemoList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Member.getMemoList", paramMap);
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean callUpdate(ParamMap paramMap) {
		
		mrbidSql.delete("Report.deleteCall", paramMap);
		
		//기본정보 수정
		int result1 = mrbidSql.update("Report.callInsert", paramMap);
		
				
		return result1 > 0 ? true :false;
	}
	
	/**
	 * 업체 메모등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("Member.insertMemo", paramMap) > 0 ? true :false;
	}


	/**
	 * 해당업체의 전화번호 목록 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getPhoneList(ParamMap paramMap) {
		return mrbidSql.list("Member.getPhoneList", paramMap);
	}

	/**
	 * 업체 전화번호 등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertPhone(ParamMap paramMap) {
		return mrbidSql.insert("Member.insertPhone", paramMap) > 0 ? true :false;
	}

	/**
	 * 업체 전화번호 수정
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updatePhone(ParamMap paramMap) {
		return mrbidSql.update("Member.updatePhone", paramMap) > 0 ? true :false;
	}

	/**
	 * 업체 전화번호 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean deletePhone(ParamMap paramMap) {
		return mrbidSql.delete("Member.deletePhone", paramMap) > 0 ? true :false;
	}
	
	/**
	 * 고객관리 > 업체정보수정
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateClient(ParamMap paramMap) {
		
		ResultDataMap memberInfo =  mrbidSql.one("Member.getMember", paramMap);
		String mpStat = memberInfo.getString("mpStat");
		String mpBidinManager = memberInfo.getString("mpBidinManager"); //영업담당자
		
		String reJoin = "N";
		if(!mpStat.equals("Prog")&&(paramMap.getString("mp_stat")).equals("Prog")){
			reJoin = "Y";
		}
		
		paramMap.setParameter("reJoin",reJoin); //재진행유무
		
		//회원정보 히스토리
		ParamMap setMap = new ParamMap();
		setMap.setParameter("mpNum",paramMap.getInteger("mpNum"));
		setMap.setParameter("mpStat",paramMap.getString("mp_stat"));
		setMap.setParameter("mpCName",paramMap.getString("mp_c_name"));
		setMap.setParameter("mpPresident",paramMap.getString("mp_president"));
		setMap.setParameter("mpBusyNum",paramMap.getString("mp_busy_num"));
		setMap.setParameter("mpBidinManagerIdx",paramMap.getString("mp_bidin_manager_idx"));
		
		//구분코드 [I:신규, R:재진행, MR:본인재진행, DS:당월정지, S:정지]
		//재진행 조건: [reJoin=Y]
		if(reJoin.equals("Y")) {
			if(mpBidinManager.equals(paramMap.getParameter("mp_bidin_manager_idx"))){
				setMap.setParameter("hstCd","MR"); //본인재진행
			}else{
				setMap.setParameter("hstCd","R"); //재진행
			}
		}
		
		//정지-진행이 아닌경우
		if(!(paramMap.getString("mp_stat")).equals("Prog")){
			Calendar calendar = Calendar.getInstance();
	    	String startDt = DateFormatUtils.format(calendar, "yyyy-MMdd");
			if(startDt.equals(paramMap.getString("mp_f_date"))){
				setMap.setParameter("hstCd","DS"); //당월정지
			}else{
				setMap.setParameter("hstCd","S"); //정지
			}
		}
		
		//기본정보 수정
		paramMap.setParameter("hstCd",setMap.getString("hstCd"));
		int result1 = mrbidSql.update("Member.updateClient", paramMap);
		
		ResultDataMap hstInfo =  mrbidSql.one("Member.getClientHstMax", paramMap);
		int resultHst = mrbidSql.insert("Member.insertMemberInfoHst", setMap);
		
		//지역관내정보 수정
		int result2 = mrbidSql.update("Member.updateClientSido", paramMap);
		
		//BP_analyze_service에 지역,관내 insert
		if(result2 < 1)
			result2 = mrbidSql.update("Member.insertClientSido", paramMap);
		
		//포인트정보 수정
		int result3 = mrbidSql.update("Point.updateBidMemberInfo", paramMap);
		int result4 = mrbidSql.update("Point.updatePointList2", paramMap);
		
		//포인트적립, 회원승인 승인, 회원상태 진행
		if("Y".equals(paramMap.getString("mp_pay")) && "Prog".equals(paramMap.getString("mp_stat"))){
			if(mrbidSql.count("Point.getMemberInfoCount2", paramMap)==0){
				mrbidSql.insert("Point.insertMemberInfo",paramMap);
				paramMap.setParameter("tmi_id",paramMap.getString("mp_id"));
				paramMap.setParameter("tpl_txt","회원가입 3,000포인트");
				paramMap.setParameter("tpl_point","3000");
				paramMap.setParameter("tpl_type","1");
				paramMap.setParameter("tpl_type2","");
				paramMap.setParameter("tpl_state","2");
				paramMap.setParameter("tpl_category","회원가입");
				
				mrbidSql.insert("Point.insertPointList",paramMap);
			}
		}
				
		return result1+result2 > 0 ? true :false;
	}

	/**
	 * 화면에서 선택한 실적정보 삭제
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean deleteLicenseResult(ParamMap paramMap) {
		int result = 0;
		String[] delLicense = paramMap.getParameterValues("delLicense");
		
		for(String splitString : delLicense){
			if(StringUtils.isNotBlank(splitString)){
				String[] licenseStr = StringUtils.splitByWholeSeparator(splitString, "-") ; 
				ParamMap siljuk = new ParamMap();
				siljuk.setParameter("company_number", licenseStr[0]);
				siljuk.setParameter("ltype", licenseStr[1]);
				siljuk.setParameter("licensecode", licenseStr[2]);
				
				result += mrbidSql.delete("Member.deleteTCompanyResult",siljuk);
			}

		}

		
		return result  > 0 ? true :false;
	}

	/**
	 * 지역별 회원사 counting
	 * @param paramMap 
	 * @return
	 */
	public ResultDataList getClientListBySido(ParamMap paramMap) {
		
		
		return mrbidSql.list("Member.getClientListBySido", paramMap);
	}

	/**
	 * 면허별 회원사 counting
	 * @return
	 */
	public ResultDataList getClientListByLicenseCategory(ParamMap paramMap) {
		
		
		return mrbidSql.list("Member.getClientListByLicenseCategory", paramMap);
	}

	/**
	 * 업체메모 삭제 (PK로 한건 삭제)
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deleteMemo(ParamMap paramMap) {
		mrbidSql.delete("Member.deleteMemo", paramMap);
	}
	
	/**
	 * 업체메모 전체삭제 
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deleteMemoByMpNum(ParamMap paramMap) {
		mrbidSql.delete("Member.deleteMemoByMpNum", paramMap);
	}

	/**
	 * 건설사 구분(전문/종합) 변경
	 * @param paramMap
	 */
	public void modifyCompanyType(ParamMap paramMap) {
		mrbidSql.delete("Member.modifyCompanyType", paramMap);
		
	}

	/**
	 * 시도별 업체목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getClientDetailSido(ParamMap paramMap) {
		
		return mrbidSql.list("Member.getClientDetailBySido", paramMap);

	}

	/**
	 * 면허별 업체 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getClientDetailByLicenseCategory(ParamMap paramMap) {
		return mrbidSql.list("Member.getClientDetailByLicenseCategory", paramMap);

	}
	
	/**
	 * 업체의 투찰개수 집계데이터 생성
	 * 업체별로 투찰수, 실 투찰수 count
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void insertBidCountStatistics(){
		//진행중인 업체
		ParamMap paramMap = new ParamMap();

	
			
		Calendar calendar = Calendar.getInstance();
		String  endTimeInfo = DateFormatUtils.format(calendar, Constants.DATE_FORMAT);

		calendar.add(Calendar.MONTH, -3);
		String startTimeInfo3m =  DateFormatUtils.format(calendar, Constants.DATE_FORMAT);

		Calendar calendar2 = Calendar.getInstance();
		calendar2.add(Calendar.DATE, -7);
		String startTimeInfo7d =  DateFormatUtils.format(calendar2, Constants.DATE_FORMAT);
	
		// 시작시간 설정
		paramMap.put("startTimeInfo3m", CommonUtil.getStartTime(startTimeInfo3m));
		paramMap.put("startTimeInfo7d", CommonUtil.getStartTime(startTimeInfo7d));
		paramMap.put("endTimeInfo", CommonUtil.getEndTime(endTimeInfo));
		
		
		//임시데이터 삭제
		logger.info("임시데이터 삭제 start 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
/*		SqlSession session = mrbidSql.getSqlSession();
		Connection con = session.getConnection();
		
		try {
			Statement stat = con.createStatement();
			stat.execute("TRUNCATE 3month");
			stat.execute("TRUNCATE TJoin_Bid_Con_3month");
			stat.execute("TRUNCATE BP_Bid_Status");
			
		} catch (SQLException se) {
			logger.error(se);
		}
*/		
		mrbidSql.delete("Member.delete_3month",null);
		mrbidSql.delete("Member.delete_3month_rankList",null);
		mrbidSql.delete("Member.delete_bid_count",null);
		logger.info("임시데이터 삭제 end 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		//임시데이터 생성
		logger.info("임시데이터생성 start 시간 : " + new Timestamp( System.currentTimeMillis() ));
		mrbidSql.insert("Member.insert_3month",paramMap);
		mrbidSql.insert("Member.insert_3month_rankList",paramMap);
		logger.info("임시데이터생성 end 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
		//집계데이터 생성
		logger.info("집계데이터 생성 start 시간 : " + new Timestamp( System.currentTimeMillis() ));
		mrbidSql.insert("Member.insert_bid_count", paramMap);
		logger.info("집계데이터 생성 end 시간 : " + new Timestamp( System.currentTimeMillis() ));
	
	}
	
	/**
	 * 회원신청정보 삭제
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateMemberByMpNum(ParamMap paramMap) {
		return mrbidSql.update("Member.updateMember", paramMap) > 0 ? true :false;
	}
}
