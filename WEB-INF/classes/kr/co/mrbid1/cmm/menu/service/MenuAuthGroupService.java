package kr.co.mrbid1.cmm.menu.service;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.springframework.stereotype.Service;

@Service("menuAuthGroupService")
public class MenuAuthGroupService extends MrbidAbstractService {

	/**
	 * 권한 그룹 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMenuAuthGrpList(ParamMap paramMap) {
		return mrbidSql.list("MenuAuthGroup.getMenuAuthGrpList", paramMap);
	}
	
	/**
	 * 권한 그룹 정보 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataMap getMenuAuthGrp(ParamMap paramMap) {
		return mrbidSql.one("MenuAuthGroup.getMenuAuthGrp", paramMap);
	}
	
	/**
	 * 권한 그룹 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int insertMenuAuthGrp(ParamMap paramMap) {
		return mrbidSql.insert("MenuAuthGroup.insertMenuAuthGrp", paramMap);
	}
	
	/**
	 * 권한 그룹 수정
	 * 
	 * @param paramMap
	 * @return
	 */
	public int updateMenuAuthGrp(ParamMap paramMap) {
		return mrbidSql.update("MenuAuthGroup.updateMenuAuthGrp", paramMap);
	}
	
	/**
	 * 권한 그룹 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public int deleteMenuAuthGrp(ParamMap paramMap) {
		return mrbidSql.update("MenuAuthGroup.deleteMenuAuthGrp", paramMap);
	}


	/**
	 * 권한 그룹 회원 목록 조회
	 * 
	 * @param paramMap
	 * @return
	 */
	public ResultDataList getMenuAuthGrpMemberList(ParamMap paramMap) {
		return mrbidSql.list("MenuAuthGroup.getMenuAuthGrpMemberList", paramMap);
	}
	
	/**
	 * 권한 그룹 회원 등록
	 * 
	 * @param paramMap
	 * @return
	 */
	public int insertMenuAuthGrpMember(ParamMap paramMap) {
		return mrbidSql.insert("MenuAuthGroup.insertMenuAuthGrpMember", paramMap);
	}
	
	/**
	 * 권한 그룹 회원 삭제
	 * 
	 * @param paramMap
	 * @return
	 */
	public int deleteMenuAuthGrpMember(ParamMap paramMap) {
		return mrbidSql.delete("MenuAuthGroup.deleteMenuAuthGrpMember", paramMap);
	}
	
}
