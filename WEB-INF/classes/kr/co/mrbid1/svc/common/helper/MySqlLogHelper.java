package kr.co.mrbid1.svc.common.helper;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import anselm.core.collection.CamelResultDataMap;
import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.egov.dataaccess.mapper.EgovResultDataMapper;

public class MySqlLogHelper {

	protected Logger logger = LogManager.getLogger(getClass());

	public void explain(EgovResultDataMapper mapper, String queryId, ParamMap paramMap) {
		
		paramMap.put("mysql_log_explain", "EXPLAIN");
		
		ResultDataList list = mapper.list(queryId, paramMap);
		
		paramMap.remove("mysql_log_explain");
		
		if (list != null) {
			
			int i = 0;
			
			for (ResultDataMap map : list) {
				
				logger.debug(++i + "Row ----------------------------------------------------------------------------");
				
				if (map instanceof CamelResultDataMap) {
					logger.debug("id            : " + map.getString("id"));
					logger.debug("select_type   : " + map.getString("selectType"));
					logger.debug("table         : " + map.getString("table"));
					logger.debug("type          : " + map.getString("type"));
					logger.debug("possible_keys : " + map.getString("possibleKeys"));
					logger.debug("key           : " + map.getString("key"));
					logger.debug("key_len       : " + map.getString("keyLen"));
					logger.debug("ref           : " + map.getString("ref"));
					logger.debug("rows          : " + map.getString("rows"));
					logger.debug("Extra         : " + map.getString("extra"));
					
				} else {
					logger.debug("id            : " + map.getString("id"));
					logger.debug("select_type   : " + map.getString("select_type"));
					logger.debug("table         : " + map.getString("table"));
					logger.debug("type          : " + map.getString("type"));
					logger.debug("possible_keys : " + map.getString("possible_keys"));
					logger.debug("key           : " + map.getString("key"));
					logger.debug("key_len       : " + map.getString("key_len"));
					logger.debug("ref           : " + map.getString("ref"));
					logger.debug("rows          : " + map.getString("rows"));
					logger.debug("Extra         : " + map.getString("Extra"));
				}
			}

			logger.debug("End ----------------------------------------------------------------------------");
			
		}
	}
	
}
