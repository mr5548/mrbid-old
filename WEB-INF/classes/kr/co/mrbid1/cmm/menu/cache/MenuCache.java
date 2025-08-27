package kr.co.mrbid1.cmm.menu.cache;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.PostConstruct;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.menu.domain.Menu;
import kr.co.mrbid1.cmm.menu.domain.MenuGroup;
import kr.co.mrbid1.cmm.menu.domain.MenuGroupAuthorization;
import kr.co.mrbid1.cmm.menu.domain.MenuNavigation;
import kr.co.mrbid1.cmm.menu.domain.MenuUrl;
import kr.co.mrbid1.cmm.menu.service.MenuCacheService;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.cache.Cache;
import org.springframework.cache.Cache.ValueWrapper;
import org.springframework.cache.CacheManager;

import anselm.core.collection.ParamMap;
import anselm.core.util.IpUtil;
import anselm.spring.security.servlet.HttpServletHolder;

public class MenuCache {

	protected Logger logger = LogManager.getLogger(getClass());

	/**
	 * 메뉴 캐쉬 명
	 */
	private String menuCacheName;
	/**
	 * GNB 메뉴 캐쉬 명
	 */
	private String gnbCacheName;
	/**
	 * LNB 메뉴 캐쉬 명
	 */
	private String lnbCacheName;
	/**
	 * URL 캐쉬 명
	 */
	private String urlCacheName;
	/**
	 * 권한 그룹 캐쉬 명
	 */
	private String groupAuthCacheName;
	/**
	 * 그룹 캐쉬 명
	 */
	private String groupCacheName;
	
	/**
	 * 캐쉬 매니저
	 */
	private CacheManager cacheManager;
	/**
	 * 매뉴 캐쉬 서비스
	 */
	private MenuCacheService menuCacheService;
	
	/**
	 * 메뉴캐쉬
	 */
	private Cache menuCache;
	/**
	 * GNB 매뉴 캐쉬
	 */
	private Cache gnbCache;
	/**
	 * LNB 메뉴 캐쉬
	 */
	private Cache lnbCache;
	/**
	 * URL 메뉴 캐쉬
	 */
	private Cache urlCache;
	/**
	 * 그룹 권한 캐쉬
	 */
	private Cache groupAuthCache;
	/**
	 * 그룹 캐쉬
	 */
	private Cache groupCache;
	
	public void setMenuCacheName(String menuCacheName) {
		this.menuCacheName = menuCacheName;
	}
	public void setGnbCacheName(String gnbCacheName) {
		this.gnbCacheName = gnbCacheName;
	}
	public void setLnbCacheName(String lnbCacheName) {
		this.lnbCacheName = lnbCacheName;
	}
	public void setUrlCacheName(String urlCacheName) {
		this.urlCacheName = urlCacheName;
	}
	public String getGroupAuthCacheName() {
		return groupAuthCacheName;
	}
	public void setGroupAuthCacheName(String groupAuthCacheName) {
		this.groupAuthCacheName = groupAuthCacheName;
	}
	public String getGroupCacheName() {
		return groupCacheName;
	}
	public void setGroupCacheName(String groupCacheName) {
		this.groupCacheName = groupCacheName;
	}
	public void setCacheManager(CacheManager cacheManager) {
		this.cacheManager = cacheManager;
	}
	public void setMenuCacheService(MenuCacheService menuCacheService) {
		this.menuCacheService = menuCacheService;
	}

	/**
	 * 초기화
	 */
	@PostConstruct
	public void init() {
		try {
			// 캐쉬들을 초기화 한다.
			menuCache = cacheManager.getCache(menuCacheName);
			gnbCache = cacheManager.getCache(gnbCacheName);
			lnbCache = cacheManager.getCache(lnbCacheName);
			urlCache = cacheManager.getCache(urlCacheName);
			groupAuthCache = cacheManager.getCache(groupAuthCacheName);
			groupCache = cacheManager.getCache(groupCacheName);
			refresh();
		} catch (Exception ex) {
			logger.error("[Menu Cache] Cache initialize failed", ex);
		}
	}
	
	/**
	 * GNB 메뉴를 조회한다.
	 * 
	 * @param parentMenuSeq 상위 메뉴 아이디
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<Menu> getGnbMenus(Integer parentMenuSeq) {
		
		logger.debug("Getting gnb from gnbMenuCache : " + parentMenuSeq);
		
		List<Menu> menus = (List<Menu>)getCacheValue(gnbCache, gnbCacheName ,parentMenuSeq);
		
		logger.debug("=> Result gnb from gnbMenuCache : " + menus);
		
		return menus;
	}

	/**
	 * LNB 메뉴를 조회한다.
	 * 
	 * @param menuNavi 메뉴 네비게이션
	 * @return
	 */
	public List<Menu> getLnbMenus(MenuNavigation menuNavi) {
		
		logger.debug("Getting lnb by menuNavi : " + menuNavi);
		
		List<Menu> menus = null;
		
		if (menuNavi != null && menuNavi.getMenus() != null) {
			
			List<Menu> tempMenus = menuNavi.getMenus();
			
			for (Menu menu : tempMenus) {
				
				menus = getLnbMenus(menu.getMenuSeq());
				
				if (menus != null) break;
				
			}
		}
		
		logger.debug("=> Result lnb by menuNavi : " + menus);
		
		return menus;
	}

	/**
	 * LNB 메뉴를 조회한다.
	 * 
	 * @param parentMenuSeq
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<Menu> getLnbMenus(Integer parentMenuSeq) {
		
		logger.debug("Getting lnb from lnbMenuCache : " + parentMenuSeq);

		List<Menu> menus = (List<Menu>)getCacheValue(lnbCache, lnbCacheName, parentMenuSeq);
		
		logger.debug("=> Result lnb from lnbMenuCache : " + menus);
		
		return menus;
	}
	
	/**
	 * 메뉴를 조회한다.
	 * 
	 * @param menuSeq
	 * @return
	 */
	public Menu getMenu(Integer menuSeq) {
		
		logger.debug("Getting menu from menuCache : " + menuSeq);
		
		Menu menu = (Menu)getCacheValue(menuCache, menuCacheName, menuSeq);
		
		logger.debug("=> Result menu from menuCache : " + menu);
		
		return menu;
	}
	
	/**
	 * Http 요청정보로 메뉴 일련번호를 조회한다.
	 * 
	 * @param request
	 * @return
	 */
	public Integer getMenuSeq(HttpServletRequest request) {
		return getMenuSeq(request.getRequestURI());
	}
	
	/**
	 * URL로 메뉴 일련번호를 조회한다.
	 * 
	 * @param url
	 * @return
	 */
	public Integer getMenuSeq(String url) {
		
		logger.debug("Getting menu seq from urlCache : " + url);
		
		Integer menuSeq = (Integer)getCacheValue(urlCache, urlCacheName, url);
		
		logger.debug("=> Result menu seq from urlCache : " + menuSeq);
		
		return menuSeq;
	}

	/**
	 * 메뉴 네비게이션 조회
	 * 
	 * @param menuSeq 메뉴 아이디
	 * @return
	 */
	public MenuNavigation getMenuNavigation(Integer menuSeq) {
		
		logger.debug("Getting menuNavigation : " + menuSeq);
		
		List<Menu> navigation = new ArrayList<Menu>();
		
		MenuNavigation menuNavi = new MenuNavigation(addParentMenu(navigation, menuSeq));

		logger.debug("=> Result menuNavigation : " + menuNavi);
		
		return menuNavi;
	}

	/**
	 * 상위 메뉴 추가
	 * 
	 * @param menus
	 * @param menuSeq
	 * @return
	 */
	private List<Menu> addParentMenu(List<Menu> menus, Integer menuSeq) {
		
		Menu menu = getMenu(menuSeq);
		
		if (menu == null) return menus;
		
		menus.add(0, menu);
		
		if (menu.getParentMenuSeq() != null && menu.getParentMenuSeq() != 0) {
			addParentMenu(menus, menu.getParentMenuSeq());
		}
		
		return menus;
	}
	
	/**
	 * 메뉴 권한 조회
	 * 
	 * @param menuSeq
	 * @param userSeq
	 * @return
	 */
	public MenuGroupAuthorization getMenuGroupAuthorization(Integer menuSeq, Integer userSeq) {
		
		String key = makeGroupAuthCacheKey(menuSeq, userSeq);
		
		MenuGroupAuthorization menuAuthorization = (MenuGroupAuthorization) getCacheValue(groupAuthCache, groupAuthCacheName, key);
		
		return menuAuthorization;
	}
	
	/**
	 * 전체 초기화 한다.
	 */
	public synchronized void refresh() {
		refreshGnb();
		refreshLnb();
		refreshMenu();
		refreshUrl();
		refreshGroupAuth();
		refreshGroup();
	}

	/**
	 * 메뉴 캐쉬를 초기화 한다.
	 */
	public synchronized void refreshMenu() {
		
		menuCache.clear();
		
		// 메뉴 등록
		List<Menu> menuList = menuCacheService.getAllMenus();
		
		if (menuList != null) {
			for (Menu menu : menuList) {

				logger.debug("add menu : [" + menu.getMenuSeq() + "] " + menu.getName());
				
				menuCache.put(menu.getMenuSeq(), menu);
			}
		}
		
	}

	/**
	 * GNB 메뉴 캐쉬를 초기화 한다.
	 */
	public synchronized void refreshGnb() {
		
		gnbCache.clear();
		
		// gnb 메뉴 등록
		logger.debug("select gnb menu seq list...");
		List<Integer> gnbMenuSeqList = menuCacheService.getGnbMenuSeqList();
		
		if (gnbMenuSeqList != null) {
			for (Integer gnbMenuSeq : gnbMenuSeqList) {
				
				logger.debug("gnbMenuSeq : " + gnbMenuSeq);
				
				List<Menu> menus = null; 
				 menus = menuCacheService.getGnbMenuList(gnbMenuSeq);
				
				if (menus != null && menus.size() > 0) {
					
					logger.debug("add gnb list : " + menus);
					
					gnbCache.put(gnbMenuSeq, menus);
				}
			}
		}
		
	}

	/**
	 * LNB 메뉴 캐쉬를 초기화 한다.
	 */
	public synchronized void refreshLnb() {
		
		lnbCache.clear();
		
		// lnb 메뉴 등록
		logger.debug("select lnb menu seq list...");
		List<Integer> lnbMenuSeqList = menuCacheService.getLnbMenuSeqList();
		
		if (lnbMenuSeqList != null) {
			for (Integer lnbMenuSeq : lnbMenuSeqList) {
				
				logger.debug("gnbMenuSeq : " + lnbMenuSeq);
				
				List<Menu> menus = menuCacheService.getLnbMenuList(lnbMenuSeq);
				
				if (menus != null && menus.size() > 0) {
					
					logger.debug("add lnb list : " + menus);
					
					lnbCache.put(lnbMenuSeq, menus);
				}
			}
		}
	}

	/**
	 * URL 캐쉬를 초기화 한다.
	 */
	public synchronized void refreshUrl() {
		
		urlCache.clear();
		
		// lnb 메뉴 등록
		logger.debug("select menu url list...");
		
		List<MenuUrl> menuUrlList = menuCacheService.getMenuUrlList();
		
		if (menuUrlList != null) {
			for (MenuUrl menuUrl : menuUrlList) {
				
				logger.debug("add url list : " + menuUrl);
				
				urlCache.put(menuUrl.getUrl(), menuUrl.getMenuSeq());
			}
		}
	}
	
	/**
	 * 그룹 권한 캐쉬를 초기화 한다.
	 */
	public synchronized void refreshGroupAuth() {
		
		groupAuthCache.clear();

		logger.debug("select menu auth list...");
		
		// 메뉴 URL 등록
		List<MenuGroupAuthorization> menuGroupAuthList = menuCacheService.getMenuGroupAuthList();
		
		if (menuGroupAuthList != null) {
			for (MenuGroupAuthorization menuGroupAuth : menuGroupAuthList) {
				
				String key = makeGroupAuthCacheKey(menuGroupAuth.getMenuSeq(), menuGroupAuth.getGroupSeq());
				
//				logger.debug("add group auth : [" + menuGroupAuth.getMenuSeq() + "] " + menuGroupAuth.getGroupSeq());
//				logger.debug("list...");
//				
//				List<String> roles = menuGroupAuth.getRoles();
//				
//				if (roles != null) {
//					for (String role : roles) {
//						logger.debug("role : " + role);
//					}
//				}
				
				groupAuthCache.put(key, menuGroupAuth);
				
//				logger.debug(getCacheValue(groupAuthCache, groupAuthCacheName, key));
			}
		}
	}
	
	/**
	 * 그룹 캐쉬를 초기화 한다.
	 */
	public synchronized void refreshGroup() {
		
		groupCache.clear();

		logger.debug("select menu auth list...");
		
		// 메뉴 URL 등록
		List<MenuGroup> menuGroupList = menuCacheService.getMenuGroupList();
		
		if (menuGroupList != null) {
			for (MenuGroup menuGroup : menuGroupList) {

//				logger.debug("add group : [" + menuGroup.getGroupSeq() + "] ");
//				logger.debug("list...");
//				
//				List<Integer> userSeqs = menuGroup.getUserSeqs();
//				
//				if (userSeqs != null) {
//					for (Integer userSeq : userSeqs) {
//						logger.debug("userSeq : " + userSeq);
//					}
//				}
				
				groupCache.put(menuGroup.getGroupSeq(), menuGroup);
			}
		}
	}
	
	/**
	 * ValueWrapper에서 Object를 조회한다.
	 * 
	 * @param valueWrapper
	 * @return
	 */
	private Object getCacheValue(Cache cache, String cacheName, Object key) {
		
		ValueWrapper value = cache.get(key);
		
		// null인 경우 cache 재적재
//		if (value == null) {
//
//			if (StringUtils.equals(cacheName, menuCacheName)) {
//				refreshMenu();
//			} else if (StringUtils.equals(cacheName, gnbCacheName)) {
//				refreshGnb();
//			} else if (StringUtils.equals(cacheName, lnbCacheName)) {
//				refreshLnb();
//			} else if (StringUtils.equals(cacheName, urlCacheName)) {
//				refreshUrl();
//			}
//			
//			value = cache.get(key);
//		}
		
		return value != null ? value.get() : null;
	}
	
	private String makeGroupAuthCacheKey(Integer menuSeq, Integer userSeq) {
		
		String key = menuSeq + "_" + userSeq;
		
//		logger.debug("key : " + key);
		
		return key;
	}
}
