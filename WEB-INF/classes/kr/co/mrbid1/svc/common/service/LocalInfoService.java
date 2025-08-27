package kr.co.mrbid1.svc.common.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("localInfoService")
public class LocalInfoService extends MrbidAbstractService {

	/**
	 * 시도 간단 목록 조회
	 * 
	 * @return
	 */
	public ResultDataList getLocalSidoSimpleList() {
		return mrbidSql.list("LocalInfo.getLocalSidoSimpleList");
	}

	/**
	 * 시군구 간단 목록 조회
	 * 
	 * @param code 시도코드
	 * @return
	 */
	public ResultDataList getLocalSigunguSimpleList(String code) {
		return mrbidSql.list("LocalInfo.getLocalSigunguSimpleList", code);
	}
	
	/**
	 * 시군구 간단 목록 조회
	 * 
	 * @param code 시도코드
	 * @return
	 */
	public ResultDataList getLocalSigunguSimpleList2(String code) {
		return mrbidSql.list("LocalInfo.getLocalSigunguSimpleList2", code);
	}

	/**
	 * 지역 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getLocalInfo(ParamMap paramMap) {
		return mrbidSql.one("LocalInfo.getLocalInfo", paramMap);
	}
	
	/**
	 * 지역명으로 시도 코드 조회
	 * 
	 * @param local1 시도명
	 * @return
	 */
	public String getLocalInfoSidoCodeByLocal(String local1) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("local1", local1);
		
		ResultDataMap localInfo = getLocalInfo(paramMap);
		
		return localInfo != null ? localInfo.getString("code") : null;
	}
	
	/**
	 * 지역명으로 시군구 코드 조회
	 * 
	 * @param local1 시도명
	 * @param local2 시군구명
	 * @return
	 */
	public String getLocalInfoSigunguCodeByLocal(String local1, String local2) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("local1", local1);
		paramMap.setParameter("local2", local2);
		
		ResultDataMap localInfo = getLocalInfo(paramMap);
		
		return localInfo != null ? localInfo.getString("code") : null;
	}
	
	/**
	 * 도내 지역명으로 관내목록조회
	 * 
	 * @param local1 도내명
	 * @return
	 */
	public ResultDataList getLocal2SimpleList(String local) {
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("local", local);
		
		return mrbidSql.list("LocalInfo.getLocal2SimpleList", paramMap);
	}
	
}