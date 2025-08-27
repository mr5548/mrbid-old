package kr.co.mrbid1.cmm.menu.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("menuAuthService")
public class MenuAuthService extends MrbidAbstractService {

	/**
	 * 메뉴 권한 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMenuAuthList(ParamMap paramMap) {
		return mrbidSql.list("MenuAuth.getMenuAuthList", paramMap);
	}
	
	/**
	 * 메뉴 권한 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMenuAuth(ParamMap paramMap) {
		return mrbidSql.one("MenuAuth.getMenuAuth", paramMap);
	}

	/**
	 * 메뉴 권한 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int insertMenuAuth(ParamMap paramMap) {
		return mrbidSql.insert("MenuAuth.insertMenuAuth", paramMap);
	}

	/**
	 * 메뉴 권한 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	public int updateMenuAuth(ParamMap paramMap) {
		return mrbidSql.update("MenuAuth.updateMenuAuth", paramMap);
	}

	/**
	 * 메뉴 권한 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public int deleteMenuAuth(ParamMap paramMap) {
		return mrbidSql.delete("MenuAuth.deleteMenuAuth", paramMap);
	}
	
}
