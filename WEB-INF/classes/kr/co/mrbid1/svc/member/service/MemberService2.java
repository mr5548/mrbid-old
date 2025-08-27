package kr.co.mrbid1.svc.member.service;

import java.io.InputStream;
import java.util.Calendar;

import kr.co.mrbid1.cmm.config.Constants;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import anselm.core.collection.ParamMap;
import anselm.core.process.exception.ProcessDataNotEqualCountException;
import anselm.dataaccess.mybatis.sqlsession.AsmResultDataSqlSessionTemplate;

public class MemberService2 {
	private SqlSessionFactory sqlSessionFactory;
	AsmResultDataSqlSessionTemplate session;
	
	public MemberService2(){
		InputStream inputStream = null;
		
		try {
			String resource = "egovframework/SqlMapConfig.xml";
			inputStream = Resources.getResourceAsStream(resource);
			sqlSessionFactory = new SqlSessionFactoryBuilder().build(inputStream); 
			session = new AsmResultDataSqlSessionTemplate(sqlSessionFactory);
		} catch (Exception e) {
			// TODO: handle exception
		}
	}
	
	
	
	/**
	 * PG결제정보 저장
	 * @param paramMap
	 */
	public boolean cardInsert(ParamMap paramMap) {
		
		//가입목적 변경
		String mp_level = paramMap.getString("mp_level");
		paramMap.setParameter("mp_level","유료");
		if(mp_level.endsWith("P")){
			paramMap.setParameter("mp_level","분석서비스");
		}
		
		int mMonth = Integer.parseInt(mp_level.substring(0,1)); //신청개월수
		
		//유료기간 설정
		if (StringUtils.isEmpty(paramMap.getString("mp_pay_end_dt")) || "null".equals(paramMap.getString("mp_pay_end_dt"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("mp_pay_start_dt",DateFormatUtils.format(calendar, Constants.DATE_FORMAT)); //유료시작날짜
			
			
			calendar.add(Calendar.MONTH, mMonth);  
			paramMap.setParameter("mp_pay_end_dt",DateFormatUtils.format(calendar, Constants.DATE_FORMAT)); //유료시작날짜
		}else{
			//종료기간 연장
			Calendar calendar = Calendar.getInstance();
			String mp_pay_end_dt = paramMap.getString("mp_pay_end_dt");
			
			calendar.set(Integer.parseInt(mp_pay_end_dt.split("-")[0]), Integer.parseInt(mp_pay_end_dt.split("-")[1]) - 1, Integer.parseInt(mp_pay_end_dt.split("-")[2]), Calendar.AM, 0, 0);
			calendar.add(Calendar.MONTH, mMonth);  
			paramMap.setParameter("mp_pay_end_dt",DateFormatUtils.format(calendar, Constants.DATE_FORMAT)); //유료시작날짜
		}
		
		//결제결과 등록
		Integer resCnt = session.insert("Member.cardInsert", paramMap);
		
		if (resCnt != 1) {
			throw new ProcessDataNotEqualCountException("처리 개수가 다릅니다.");
		}
		
		//회원정보 수정
		resCnt = session.update("Member.updateClientDt", paramMap);
		
		return true;
	}
}
