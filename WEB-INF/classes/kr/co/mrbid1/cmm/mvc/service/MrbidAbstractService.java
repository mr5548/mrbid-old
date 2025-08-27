package kr.co.mrbid1.cmm.mvc.service;

import javax.annotation.Resource;

import kr.co.mrbid1.svc.common.helper.MySqlLogHelper;
import anselm.dataaccess.mybatis.sqlsession.AsmResultDataSqlSessionTemplate;
import anselm.egov.dataaccess.mapper.EgovResultDataMapper;
import anselm.spring.mvc.service.BasicAbstractService;

public class MrbidAbstractService extends BasicAbstractService {

	/**
	 * mrbid SQL
	 */
	@Resource(name="mrbidSql")
//	protected EgovResultDataMapper mrbidSql;
	protected AsmResultDataSqlSessionTemplate mrbidSql;
	
	/**
	 * robot SQL
	 */
	@Resource(name="robotSql")
	protected EgovResultDataMapper robotSql;
	
	/**
	 * MySQL 로그 Helper
	 */
	@Resource(name="mySqlLogHelper")
	protected MySqlLogHelper mySqlLogHelper;
}
