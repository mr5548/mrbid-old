package kr.co.mrbid1.cmm.menu.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("menuService")
public class MenuService extends MrbidAbstractService {

	public ResultDataList getRootMenuList(ParamMap paramMap) {
		return mrbidSql.list("Menu.getRootMenuList", paramMap);
	}
	
	public ResultDataList getChildMenuList(ParamMap paramMap) {
		return mrbidSql.list("Menu.getChildMenuList", paramMap);
	}
	
	/**
	 * 메뉴 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMenuList(ParamMap paramMap) {
		return mrbidSql.list("Menu.getMenuList", paramMap);
	}
	
	/**
	 * 메뉴 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMenu(ParamMap paramMap) {
		return mrbidSql.one("Menu.getMenu", paramMap);
	}
	
	/**
	 * 메뉴 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int insertMenu(ParamMap paramMap) {
		
		if (paramMap.containsKey("uppMenuSeq")) {
			ResultDataMap tempMenu = mrbidSql.one("Menu.getMenuDepthAlignOrdr", paramMap.getInteger("uppMenuSeq"));
			paramMap.setParameter("menuDepth", tempMenu.getInteger("menuDepth"));
			paramMap.setParameter("alignOrdr", tempMenu.getInteger("alignOrdr"));
		} else {
			paramMap.setParameter("menuDepth", 1);
			paramMap.setParameter("alignOrdr", 1);
		}
		
		return mrbidSql.insert("Menu.insertMenu", paramMap);
	}
	
	/**
	 * 메뉴 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	public int updateMenu(ParamMap paramMap) {
		return mrbidSql.update("Menu.updateMenu", paramMap);
	}
	
	/**
	 * 메뉴 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public int deleteMenu(ParamMap paramMap) {
		return mrbidSql.update("Menu.deleteMenu", paramMap);
	}

	/**
	 * 메뉴 URL 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMenuUrlList(ParamMap paramMap) {
		return mrbidSql.list("Menu.getMenuUrlList", paramMap);
	}
	
	/**
	 * 메뉴 URL 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMenuUrl(ParamMap paramMap) {
		return mrbidSql.one("Menu.getMenuUrl", paramMap);
	}
	
	/**
	 * 메뉴 URL 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int insertMenuUrl(ParamMap paramMap) {
		return mrbidSql.insert("Menu.insertMenuUrl", paramMap);
	}
	
	/**
	 * 메뉴 URL 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	public int updateMenuUrl(ParamMap paramMap) {
		return mrbidSql.update("Menu.updateMenuUrl", paramMap);
	}
	
	/**
	 * 메뉴 URL 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public int deleteMenuUrl(ParamMap paramMap) {
		return mrbidSql.update("Menu.deleteMenuUrl", paramMap);
	}

	/**
	 * 메뉴 권한 그룹 맵핑 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMenuAuthGrpMappingList(ParamMap paramMap) {
		return mrbidSql.list("Menu.getMenuAuthGrpMappingList", paramMap);
	}

	/**
	 * 메뉴 권한 그룹 맵핑 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int insertMenuAuthGrpMapping(ParamMap paramMap) {
		return mrbidSql.insert("Menu.insertMenuAuthGrpMapping", paramMap);
	}

	/**
	 * 메뉴 권한 그룹 맵핑 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public int deleteMenuAuthGrpMapping(ParamMap paramMap) {
		return mrbidSql.delete("Menu.deleteMenuAuthGrpMapping", paramMap);
	}
}
