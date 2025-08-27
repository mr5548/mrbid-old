package kr.co.mrbid1.svc.member.service;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.collections.CollectionUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.exception.ProcessDataNotEqualCountException;
import anselm.core.util.IpUtil;
import anselm.dataaccess.mybatis.sqlsession.AsmResultDataSqlSessionTemplate;

@Service("memberService")
public class MemberService extends MrbidAbstractService {
	
	@Resource(name = "licenseService")
	private LicenseService licenseService;
	
	@Resource(name = "localInfoService")
	private LocalInfoService localInfoService;
	
	@Resource(name = "companyService")
	private CompanyService companyService;
	
	/**
	 * 회원 가입
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public boolean memberJoin(ParamMap paramMap) {
		
		// 보유 면허 등록 설정
		String[] partArr = paramMap.getParameterValues("part");
		String[] licenseArr = paramMap.getParameterValues("license");
		
		String mpConCode = licenseService.getLicenseStringByPartLicenseCodeArr(LicensePartType.facilities, partArr, licenseArr);
		String mpSerCode = licenseService.getLicenseStringByPartLicenseCodeArr(LicensePartType.service, partArr, licenseArr);;
		String mpProCode = licenseService.getLicenseStringByPartLicenseCodeArr(LicensePartType.purchase, partArr, licenseArr);;
		
		logger.debug("mpConCode : " + mpConCode);
		logger.debug("mpSerCode : " + mpSerCode);
		logger.debug("mpProCode : " + mpProCode);
		
		paramMap.setParameter("mpConCode", mpConCode);
		paramMap.setParameter("mpSerCode", mpSerCode);
		paramMap.setParameter("mpProCode", mpProCode);
		
		// 지역 코드 설정
		String mpBusAddr1 = paramMap.getParameter("mpBusAddr1");
		String[] mpBusAddr1Arr = StringUtils.split(mpBusAddr1, " ");
		
		String local1 = mpBusAddr1Arr[0];
		String local2 = mpBusAddr1Arr[1];
		
		logger.debug("local1 : " + local1);
		logger.debug("local2 : " + local2);
		
		// 지역코드
		String mpLocal1 = localInfoService.getLocalInfoSidoCodeByLocal(local1);
		logger.debug("mpLocal1 : " + mpLocal1);

		// 관내코드
		String mpLocal2 = localInfoService.getLocalInfoSigunguCodeByLocal(local1, local2);
		logger.debug("mpLocal2 : " + mpLocal2);
		
		paramMap.setParameter("mpLocal1", mpLocal1);
		paramMap.setParameter("mpLocal2", mpLocal2);
		
		// 회원 정보 등록
		mrbidSql.insert("Member.insertMemberInfo", paramMap);
		
		// 회원 가입 히스토리
		ResultDataMap memberInfo =  mrbidSql.one("Member.getMember", paramMap);
		int mp_num = memberInfo.getInteger("mpNum");
		String mpStat = memberInfo.getString("mpStat");
		paramMap.setParameter("mpNum",mp_num);
		paramMap.setParameter("mpStat",mpStat);
		mrbidSql.insert("Member.insertMemberInfoHst", paramMap);

		// 업체 정보 등록
		String companyNumber = StringUtils.replace(paramMap.getString("mpBusyNum"), "-", "");
		
		ParamMap companyParamMap = new ParamMap();
		
		companyParamMap.setParameter("companyNumber", companyNumber);
		companyParamMap.setParameter("companyName", paramMap.getString("mpCName"));
		companyParamMap.setParameter("personName", paramMap.getString("mpManagerName"));
		companyParamMap.setParameter("telNumber", paramMap.getString("mpManagerTel"));
		companyParamMap.setParameter("address", paramMap.getString("mpBusAddr1") + paramMap.getString("mpBusAddr2"));
		
		// 이미 등록된 업체가 없는 경우 업체 신규 등록
		if (!companyService.hasCompanyByCompanyNumber(companyNumber)) {
			
			companyService.insertCompanyInfo(companyParamMap);
			
		// 이미 등록된 업체가 없는 경우 업체 정보 수정
		} else {
			
			companyService.updateCompanyInfo(companyParamMap);
			
		}
		
		return true;
		
	}
	
	/**
	 * 회원 정보 업데이트
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public boolean memberUpdate(ParamMap paramMap) {

		// 보유 면허 등록 설정
		String[] partArr = paramMap.getParameterValues("part");
		String[] licenseArr = paramMap.getParameterValues("license");
		
		String mpConCode = licenseService.getLicenseStringByPartLicenseCodeArr(LicensePartType.facilities, partArr, licenseArr);
		String mpSerCode = licenseService.getLicenseStringByPartLicenseCodeArr(LicensePartType.service, partArr, licenseArr);;
		String mpProCode = licenseService.getLicenseStringByPartLicenseCodeArr(LicensePartType.purchase, partArr, licenseArr);;
		
		logger.debug("mpConCode : " + mpConCode);
		logger.debug("mpSerCode : " + mpSerCode);
		logger.debug("mpProCode : " + mpProCode);
		
		paramMap.setParameter("mpConCode", mpConCode);
		paramMap.setParameter("mpSerCode", mpSerCode);
		paramMap.setParameter("mpProCode", mpProCode);
		
		// 지역 코드 설정
		String mpBusAddr1 = paramMap.getParameter("mpBusAddr1");
		String[] mpBusAddr1Arr = StringUtils.split(mpBusAddr1, " ");
		
		String local1 = mpBusAddr1Arr[0];
		String local2 = mpBusAddr1Arr[1];
		
		logger.debug("local1 : " + local1);
		logger.debug("local2 : " + local2);
		
		// 지역코드
		String mpLocal1 = localInfoService.getLocalInfoSidoCodeByLocal(local1);
		logger.debug("mpLocal1 : " + mpLocal1);
		
		// 관내코드
		String mpLocal2 = localInfoService.getLocalInfoSigunguCodeByLocal(local1, local2);
		logger.debug("mpLocal2 : " + mpLocal2);
		
		paramMap.setParameter("mpLocal1", mpLocal1);
		paramMap.setParameter("mpLocal2", mpLocal2);
		
		// 회원 정보 등록
		mrbidSql.insert("Member.updateMemberInfo", paramMap);

		// 업체 정보 등록
		String companyNumber = StringUtils.replace(paramMap.getString("mpBusyNum"), "-", "");
		
		ParamMap companyParamMap = new ParamMap();
		
		companyParamMap.setParameter("companyNumber", companyNumber);
		companyParamMap.setParameter("companyName", paramMap.getString("mpCName"));
		companyParamMap.setParameter("personName", paramMap.getString("mpManagerName"));
		companyParamMap.setParameter("telNumber", paramMap.getString("mpManagerTel"));
		companyParamMap.setParameter("address", paramMap.getString("mpBusAddr1") + paramMap.getString("mpBusAddr2"));
		
		// 이미 등록된 업체가 없는 경우 업체 신규 등록
		if (!companyService.hasCompanyByCompanyNumber(companyNumber)) {
			
			companyService.insertCompanyInfo(companyParamMap);
			
		// 이미 등록된 업체가 없는 경우 업체 정보 수정
		} else {
			
			companyService.updateCompanyInfo(companyParamMap);
			
		}
		
		return true;
	}
	
	/**
	 * 회원 정보 업데이트 - 관리자
	 * 
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)	
	public boolean memberUpdateWithAdmin(ParamMap paramMap) {
		
		// 회원 정보 수정
		if (!memberUpdate(paramMap)) {
			return false;
		}
		
		// 회원 추가 정보 수정
		
		return true;
	}
	
	/**
	 * 회원 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMember(ParamMap paramMap) {
		return mrbidSql.one("Member.getMember", paramMap);
	}
	
	public ResultDataList getMemberList(ParamMap paramMap) {
		return mrbidSql.list("Member.getMember", paramMap);
	}
	
	/**
	 * 아이디 중복 여부 확인
	 * 
	 * @param paramMap
	 * @return
	 */
	public boolean duplicationIdCheck(String mpId, String serverSeq) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("mpId", mpId);
		paramMap.setParameter("serverSeq", serverSeq);
		
		ResultDataMap memberInfo =  mrbidSql.one("Member.getMember", paramMap);
		return memberInfo == null;
	}
	
	/**
	 * 사업자번호 중복 여부 확인
	 * 
	 * @param paramMap
	 * @return
	 */
	public boolean duplicationBusyCheck(String mpBusyNum,String serverSeq) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("mpBusyNum", mpBusyNum);
		paramMap.setParameter("serverSeq", serverSeq);
		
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
	public ResultDataList getClientList(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Member.getClientList", paramMap);
	}
	
	/**
	 * 회원상태 변경이력 count
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getClientHstCount(ParamMap paramMap) {
		// TODO Auto-generated method stub
		return mrbidSql.list("Member.getClientHstCount", paramMap);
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

	public int getClientListTotalCount(ParamMap paramMap) {
		return mrbidSql.count("Member.getClientListTotalCount", paramMap);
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
		result.put("exeMemoList", getExeMemoList(paramMap));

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
	 * 해당업체의 관리부메모 조회 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getExeMemoList(ParamMap paramMap) {
		paramMap.put("memoType", "1");
		return mrbidSql.list("Member.getMemoList", paramMap);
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

	/**
	 * 업체 메모등록
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean insertMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("Member.insertMemo", paramMap) > 0 ? true :false;
	}
	
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateMemo(ParamMap paramMap) {
		
		return mrbidSql.insert("Member.updateMemo", paramMap) > 0 ? true :false;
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
		
		String trMsgJoin = "신규";
		String reJoin = "N";
		if(!mpStat.equals("Prog")&&(paramMap.getString("mp_stat")).equals("Prog")){
			reJoin = "Y";
			trMsgJoin = "재진행";
		}
		
		paramMap.setParameter("reJoin",reJoin); //재진행유무
		
		ResultDataList hstList = getClientHstCount(paramMap);
	    for (ResultDataMap hstMap : hstList) {
	    	if(hstMap.getInteger("countR")>0){
	    		trMsgJoin = "재진행";
	    	}
	    }
		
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
		
		//문자 2023.4.21
		String[] phoneArr = null;
		if(paramMap.getParameter("phoneStr")!=null){
			phoneArr = paramMap.getParameter("phoneStr").split(",");
		}
		
		ParamMap insertMap = new ParamMap();
		String trMsg = trMsgJoin+":"+paramMap.getString("mp_c_name")+"/"+paramMap.getString("salesManagerNm")+"/"+paramMap.getString("sido")+"/"+paramMap.getString("mp_c_kind");
		
		//승인일자 문자보내기(2023-04-21)
		//회원-승인, 분석서비스-신청완료, 문자전송 체크
		//조건변경: 문자전송 체크만 확인, 체크값은 저장안함(2023-06-23)
		//if("".equals(memberInfo.getString("adminSmsDt"))){
			//if("Y".equals(paramMap.getString("mp_pay")) && "ser_bidin".equals(paramMap.getString("mp_ask_ser")) && "Y".equals(paramMap.getString("smsYn"))){
		    if("Y".equals(paramMap.getString("smsYn"))){
				insertMap.setParameter("trMsg",trMsg);
				insertMap.setParameter("trCallback","0314848878");
				
				Calendar calendar = Calendar.getInstance();
				paramMap.setParameter("adminSmsDt", DateFormatUtils.format(calendar, "yyyyMMdd"));
						
				for(String phoneStr : phoneArr){
					insertMap.setParameter("trPhone",phoneStr);
					mrbidSql.insert("AnalysisMng.insertMyboxSms", insertMap);
				}
			}
		//}
		
		//기본정보 수정
		paramMap.setParameter("hstCd",setMap.getString("hstCd"));
		int result1 = mrbidSql.update("Member.updateClient", paramMap);
		
		ResultDataMap hstInfo =  mrbidSql.one("Member.getClientHstMax", paramMap);
		int resultHst = 0;
		
		//회원상태와 변경하는 상태가 같으면 저장 안함.
		if(!mpStat.equals(paramMap.getString("mp_stat")) && !("Y").equals(paramMap.getString("hstYn"))){
			resultHst = mrbidSql.insert("Member.insertMemberInfoHst", setMap);
		}
		
		//지역관내정보 수정
		int result2 = mrbidSql.update("Member.updateClientSido", paramMap);
		
		//BP_analyze_service에 지역,관내 insert
		if(result2 < 1)
			result2 = mrbidSql.update("Member.insertClientSido", paramMap);
		
		//미래입찰 회원만 포인트 지급
		if("1".equals(memberInfo.getString("serverSeq"))){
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
					
					//주식 응모권 지급, 2021.10.18
					//11.1부터 한달간 100개
					Calendar calendar = Calendar.getInstance();
					String toMonth = DateFormatUtils.format(calendar, "yyyyMM");
					if(toMonth.equals("202111")){
						if(mrbidSql.count("MyBox.getEventUserCount", paramMap)<=100){
							mrbidSql.insert("MyBox.insertEventUserTrx2021",paramMap);
						}
					}
				}
				
			}else if(!"Prog".equals(paramMap.getString("mp_stat"))){
				//회원상태 진행 아닌경우 포인트 삭제처리,2017-01-31 
				if(mrbidSql.count("Point.getMemberInfoCount2", paramMap)>0){
					paramMap.setParameter("tmi_id",paramMap.getString("mp_id"));
					mrbidSql.delete("Point.deleteAllPoint",paramMap);
					mrbidSql.delete("Point.deleteAllPoint2",paramMap);
				}
			}
		}
				
		return result1+result2 > 0 ? true :false;
	}
	
	/**
	 * 회원상태 변경이력
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateClientHst(ParamMap paramMap) {
		int resultHst = mrbidSql.insert("Member.insertMemberInfoHst2", paramMap);
		return resultHst > 0 ? true :false;
	}
	
	/**
	 * vip 유료 회원정보 수정
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean updateClientVip(ParamMap paramMap) {
		//기본정보 수정
		int result1 = mrbidSql.update("Member.updateClientVip", paramMap);
								
		return result1 > 0 ? true :false;
	}
	
	/**
	 * 비드컨트롤 동의 업데이트
	 * @param paramMap
	 * @return
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public boolean agreeUpdate(ParamMap paramMap) {
		//기본정보 수정
		int result1 = mrbidSql.update("Member.agreeUpdate", paramMap);
								
		return result1 > 0 ? true :false;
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
		ResultDataList resultList = mrbidSql.list("Member.getClientListBySido", paramMap);
		return getClientListBySidoLicense(resultList,paramMap);
	}
	
	/**
	 * 지역별회원사 sub 면허목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getClientListBySidoLicense(ResultDataList resultList,ParamMap paramMap) {
		if (CollectionUtils.isNotEmpty(resultList)) {
			for (ResultDataMap resultMap : resultList) {
				paramMap.setParameter("sido",resultMap.getString("sido"));
				ResultDataList tempList = mrbidSql.list("Member.getClientListBySidoLicense", paramMap);
				
				if (CollectionUtils.isNotEmpty(tempList)) {
					resultMap.put("tempList",tempList);
				}
			}
		}
		
		return resultList;
	}
	
	/**
	 * 면허별 회원사 counting
	 * @return
	 */
	public ResultDataList getClientListByLicenseCategory(ParamMap paramMap) {
		ResultDataList resultList = mrbidSql.list("Member.getClientListByLicenseCategory", paramMap);
		return getTNoticeByLicenseCategory(resultList,paramMap);
	}
	
	/**
	 * 면허별 입찰공고
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTNoticeByLicenseCategory(ResultDataList resultList,ParamMap paramMap) {
		paramMap.setParameter("sumCode",mrbidSql.count("Member.getTNoticeByLicenseCategoryCnt",paramMap));
		
		if (CollectionUtils.isNotEmpty(resultList)) {
			ResultDataList tempList = mrbidSql.list("Member.getTNoticeByLicenseCategory", paramMap); //공고건수
			
			for (ResultDataMap resultMap : resultList) {
				if (CollectionUtils.isNotEmpty(tempList)) {
					for (ResultDataMap rankMap : tempList) {
						String Category = rankMap.getString("category");
						if(Category.equals(resultMap.getString("category"))){
							resultMap.put("cnt", rankMap.getInteger("cnt"));
							resultMap.put("rate", rankMap.getDouble("rate"));
						}
					}
				}
			}
		}
		
		return resultList;
	}
	
	/**
	 * 지역별>면허별 입찰공고
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getTNoticeByLicenseCategory2(ParamMap paramMap) {
		paramMap.setParameter("sumCode",mrbidSql.count("Member.getTNoticeByLicenseCategoryCnt2",paramMap));
		
		ResultDataList resultList = mrbidSql.list("Member.getTNoticeByLicenseCategory2", paramMap); //공고건수
		
		ResultDataList memberList = mrbidSql.list("Member.getClientListByLicenseCategory", paramMap);
		
		for (ResultDataMap resultMap : resultList) {
			if (CollectionUtils.isNotEmpty(memberList)) {
				for (ResultDataMap rankMap : memberList) {
					String Category = rankMap.getString("category");
					if(Category.equals(resultMap.getString("category"))){
						resultMap.put("memberCount", rankMap.getInteger("memberCount"));
					}
				}
			}
		}
		
		return resultList;
	}
	
	//면허목록
	public ResultDataList getTNoticeByCategory(ParamMap paramMap) {
		ResultDataList resultList = mrbidSql.list("Member.getTNoticeByCategory", paramMap); 
		return resultList;
	}
	
	//면허별>영업자현황
	public ResultDataList getTNoticeByCategoryList(ParamMap paramMap) {
		ResultDataList resultList = mrbidSql.list("Member.getTNoticeByCategoryList", paramMap);
		return resultList;
	}
	
	//세이버매트릭스>영업자개별지표 전체
	public ResultDataList getClientListAll(ParamMap paramMap) {
		ResultDataList memberList = mrbidSql.list("Member.getClientListAll", paramMap);
		
		return memberList;
	}
	
	//세이버매트릭스>영업자별>면허,지역>회원정보>총계
	public ResultDataList getClientListByLicenseCategoryTopSum(ParamMap paramMap) {
		ResultDataList memberList = mrbidSql.list("Member.getClientListByLicenseCategoryTopSum", paramMap);
		
		return memberList;
	}
	
	//세이버매트릭스>영업자별>면허,지역>회원정보
	public ResultDataList getClientListByLicenseCategoryTop(ParamMap paramMap) {
		ResultDataList memberList = mrbidSql.list("Member.getClientListByLicenseCategoryTop", paramMap);
		
		return memberList;
	}
	
	//세이버매트릭스>영업자별>면허,지역>회원정보
	public ResultDataList getClientListByLicenseCategory3(ParamMap paramMap) {
		ResultDataList memberList = mrbidSql.list("Member.getClientListByLicenseCategory3", paramMap);
		
		return memberList;
	}
	
	//세이버매트릭스>영업자개별지표>면허,지역>회원정보
	public ResultDataList getClientListByLicenseCategory4(ParamMap paramMap) {
		ResultDataList memberList = mrbidSql.list("Member.getClientListByLicenseCategory4", paramMap);
		
		return memberList;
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
	 * 회원이력 삭제 (PK로 한건 삭제)
	 * @param paramMap
	 */
	@Transactional(propagation = Propagation.REQUIRED)
	public void deleteMemberHst(ParamMap paramMap) {
		mrbidSql.delete("Member.deleteMemberHst", paramMap);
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
	 * 세이버매트릭스 업체 목록
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getClientDetailByLicenseCategory2(ParamMap paramMap) {
		return mrbidSql.list("Member.getClientDetailByLicenseCategory2", paramMap);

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
