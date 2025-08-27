package kr.co.mrbid1.svc.common.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("mySqlExplainService")
public class MySqlExplainService extends MrbidAbstractService {

	public ResultDataList explain(ParamMap paramMap) {
		
		String sqlId = paramMap.getString("sqlId");
		
//		paramMap.setParameter("mySqlExplan", "Y");
		
		return mrbidSql.list(sqlId, paramMap);
	}
	
}
