package kr.co.mrbid1.cmm.menu.util;

import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.menu.config.MenuAuthConstans;
import kr.co.mrbid1.cmm.menu.domain.MenuGroupAuthorization;
import kr.co.mrbid1.cmm.menu.domain.MenuNavigation;
import anselm.spring.util.ApplicationContextUtil;

public class MenuUtil {

	/**
	 * 메뉴 접근 여부를 확인 한다.
	 * 
	 * @param menuNavi
	 * @param menuSeq
	 * @return
	 */
	public static boolean isAccess(MenuNavigation menuNavi, Integer menuSeq) {
		return menuNavi != null && menuNavi.isAccess(menuSeq);
	}

	/**
	 * 메뉴 접근 여부를 확인 한다.
	 * 
	 * @param menuNavi
	 * @param menuSeq
	 * @return
	 */
	public static boolean isAllowAccess(Integer menuSeq, Integer groupSeq) {

		MenuCache menuCache = (MenuCache)ApplicationContextUtil.getBean("action", "menuCache");
		MenuGroupAuthorization menuAuth = menuCache.getMenuGroupAuthorization(menuSeq, groupSeq);
		
		return menuAuth != null && menuAuth.hasRole(MenuAuthConstans.ACCESS);
	}
}
