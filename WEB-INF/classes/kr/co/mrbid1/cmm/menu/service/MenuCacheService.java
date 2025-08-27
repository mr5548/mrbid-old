package kr.co.mrbid1.cmm.menu.service;

import java.util.List;

import kr.co.mrbid1.cmm.menu.domain.Menu;
import kr.co.mrbid1.cmm.menu.domain.MenuGroup;
import kr.co.mrbid1.cmm.menu.domain.MenuGroupAuthorization;
import kr.co.mrbid1.cmm.menu.domain.MenuUrl;

public interface MenuCacheService {

	/**
	 * GNB 대상 메뉴의 일련번호를 조회한다
	 * 
	 * @return
	 */
	public List<Integer> getGnbMenuSeqList();
	
	/**
	 * LNB 대상 메뉴의 일련번호를 조회한다.
	 * 
	 * @return
	 */
	public List<Integer> getLnbMenuSeqList();
	
	/**
	 * GNB 메뉴를 조회한다.
	 * 
	 * @param gnbMenuSeq
	 * @return
	 */
	public List<Menu> getGnbMenuList(Integer gnbMenuSeq);

	/**
	 * LNB 메뉴를 조회한다.
	 * 
	 * @param lnbMenuSeq
	 * @return
	 */
	public List<Menu> getLnbMenuList(Integer lnbMenuSeq);
	
	/**
	 * 전체 메뉴를 조회한다.
	 * 
	 * @return
	 */
	public List<Menu> getAllMenus();

	/**
	 * 메뉴 URL 목록을 조회 한다.
	 * 
	 * @return
	 */
	public List<MenuUrl> getMenuUrlList();

	/**
	 * 메뉴 권한 목록을 조회 한다.
	 * 
	 * @return
	 */
	public List<MenuGroup> getMenuGroupList();

	/**
	 * 메뉴 권한 목록을 조회 한다.
	 * 
	 * @return
	 */
	public List<MenuGroupAuthorization> getMenuGroupAuthList();
}
