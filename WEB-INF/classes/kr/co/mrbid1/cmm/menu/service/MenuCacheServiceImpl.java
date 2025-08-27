package kr.co.mrbid1.cmm.menu.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.menu.domain.Menu;
import kr.co.mrbid1.cmm.menu.domain.MenuGroup;
import kr.co.mrbid1.cmm.menu.domain.MenuGroupAuthorization;
import kr.co.mrbid1.cmm.menu.domain.MenuUrl;
import kr.co.mrbid1.cmm.mvc.service.MrbidAbstractService;

import org.apache.commons.lang.StringUtils;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.spring.security.servlet.HttpServletHolder;

public class MenuCacheServiceImpl extends MrbidAbstractService implements MenuCacheService {

	@Override
	public List<Integer> getGnbMenuSeqList() {
		
		List<Integer> gnbMenuSeqList = new ArrayList<Integer>();
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("menuDepth", 1);
		
		ResultDataList list = mrbidSql.list("MenuCache.getMenuList", paramMap);
		
		if (list != null) {
			for (ResultDataMap map : list) {
				gnbMenuSeqList.add(map.getInteger("menuSeq"));
			}
		}
		
		return gnbMenuSeqList;
	}

	@Override
	public List<Integer> getLnbMenuSeqList() {
		
		List<Integer> lnbMenuSeqList = new ArrayList<Integer>();
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("menuDepth", 2);
		
		ResultDataList list = mrbidSql.list("MenuCache.getMenuList", paramMap);
		
		if (list != null) {
			for (ResultDataMap map : list) {
				lnbMenuSeqList.add(map.getInteger("menuSeq"));
			}
		}
		
		return lnbMenuSeqList;
	}

	@Override
	public List<Menu> getGnbMenuList(Integer gnbMenuSeq) {
		
		List<Menu> menuList = new ArrayList<Menu>();
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("uppMenuSeq", gnbMenuSeq);
		paramMap.setParameter("gnbYn", "Y");
		
		ResultDataList list = mrbidSql.list("MenuCache.getMenuList", paramMap);
		
		if (list != null) {
			for (ResultDataMap map : list) {
				Menu menu = resultDataMapToMenu(map);
				
				if (map.getInteger("childMenuCount") > 0) {
					menu.setChilds(getGnbMenuList(menu.getMenuSeq()));
				}
				
				logger.debug("gnb menu : " + menu);
				
				menuList.add(menu);
				
			}
		}
		
		return menuList;
	}

	@Override
	public List<Menu> getLnbMenuList(Integer lnbMenuSeq) {
		
		List<Menu> menuList = new ArrayList<Menu>();
		
		ParamMap paramMap = new ParamMap();
		paramMap.setParameter("uppMenuSeq", lnbMenuSeq);
		paramMap.setParameter("lnbYn", "Y");
		
		ResultDataList list = mrbidSql.list("MenuCache.getMenuList", paramMap);
		
		if (list != null) {
			for (ResultDataMap map : list) {
				Menu menu = resultDataMapToMenu(map);
				
				if (map.getInteger("childMenuCount") > 0) {
					menu.setChilds(getLnbMenuList(menu.getMenuSeq()));
				}
				
				menuList.add(menu);
				
			}
		}
		
		return menuList;
	}

	@Override
	public List<Menu> getAllMenus() {
		
		List<Menu> menuList = new ArrayList<Menu>();
		
		ResultDataList list = mrbidSql.list("MenuCache.getMenuList");
		
		if (list != null) {
			for (ResultDataMap map : list) {
				Menu menu = resultDataMapToMenu(map);
				menuList.add(menu);
			}
		}
		
		return menuList;
	}

	@Override
	public List<MenuUrl> getMenuUrlList() {
		
		List<MenuUrl> menuUrlList = new ArrayList<MenuUrl>();
		ResultDataList list = mrbidSql.list("MenuCache.getMenuUrlList");
		
		if (list != null) {
			for (ResultDataMap map : list) {
				
				MenuUrl menuUrl = new MenuUrl();
				
				menuUrl.setUrl(map.getString("menuUrl"));
				menuUrl.setMenuSeq(map.getInteger("menuSeq"));
				
				menuUrlList.add(menuUrl);
			}
		}

		return menuUrlList;
	}

	@Override
	public List<MenuGroupAuthorization> getMenuGroupAuthList() {
		
		List<MenuGroupAuthorization> menuGroupAuthList = new ArrayList<MenuGroupAuthorization>();
		ResultDataList list = mrbidSql.list("MenuCache.getMenuGroupAuthList");

		if (list != null) {
			
			Map<String, List<String>> tempMap = new HashMap<String, List<String>>();
			
			for (ResultDataMap map : list) {
				
				Integer menuSeq = map.getInteger("menuSeq");
				Integer menuAuthGrpSeq = map.getInteger("menuAuthGrpSeq");
				String menuAuthCd = map.getString("menuAuthCd");
				
				String key = menuSeq + "_" + menuAuthGrpSeq;
				
				if (!tempMap.containsKey(key)) {
					tempMap.addParameter(key, new ArrayList<String>());
				}
				
				List<String> tempList = tempMap.get(key);
				
				tempList.add(menuAuthCd);

				tempMap.addParameter(key, tempList);
			}
			
			Iterator<String> keys = tempMap.keySet().iterator();
			
			while (keys.hasNext()) {
				
				String key = keys.next();
				
				MenuGroupAuthorization menuGroupAuth = new MenuGroupAuthorization();
				
				String[] keyInfo = StringUtils.split(key, "_");
				
				menuGroupAuth.setMenuSeq(Integer.valueOf(keyInfo[0]));
				menuGroupAuth.setGroupSeq(Integer.valueOf(keyInfo[1]));
				menuGroupAuth.setRoles(tempMap.get(key));
				
				menuGroupAuthList.add(menuGroupAuth);
			}
		}

		return menuGroupAuthList;
	}

	@Override
	public List<MenuGroup> getMenuGroupList() {
		
		List<MenuGroup> menuGroupList = new ArrayList<MenuGroup>();
		ResultDataList list = mrbidSql.list("MenuCache.getMenuGroupList");
		
		if (list != null) {
			
			Map<Integer, List<Integer>> tempMap = new HashMap<Integer, List<Integer>>();
			
			for (ResultDataMap map : list) {
				
				Integer menuAuthGrpSeq = map.getInteger("menuAuthGrpSeq");
				Integer idx = map.getInteger("idx");
				
				if (!tempMap.containsKey(menuAuthGrpSeq)) {
					tempMap.addParameter(menuAuthGrpSeq, new ArrayList<Integer>());
				}
				
				List<Integer> tempList = tempMap.get(menuAuthGrpSeq);
				
				tempList.add(idx);

				tempMap.addParameter(menuAuthGrpSeq, tempList);
			}
			
			Iterator<Integer> keys = tempMap.keySet().iterator();
			
			while (keys.hasNext()) {
				
				Integer key = keys.next();
				
				MenuGroup menuGroup = new MenuGroup();
				
				menuGroup.setGroupSeq(key);
				menuGroup.setUserSeqs(tempMap.get(key));
				
				menuGroupList.add(menuGroup);
			}
		}

		return menuGroupList;
	}

	private Menu resultDataMapToMenu(ResultDataMap map) {
		Menu menu = new Menu();
		
		menu.setMenuSeq(map.getInteger("menuSeq"));
		menu.setParentMenuSeq(map.getInteger("uppMenuSeq"));
		menu.setGnb(StringUtils.equals(map.getString("gnbYn"), "Y"));
		menu.setLnb(StringUtils.equals(map.getString("lnbYn"), "Y"));
		menu.setName(map.getString("menuNm"));
		menu.setDescription(map.getString("menuDesc"));
		menu.setUrl(map.getString("menuUrl"));
		menu.setImagePath1(map.getString("menuImgPath1"));
		menu.setImagePath2(map.getString("menuImgPath2"));
		menu.setImagePath3(map.getString("menuImgPath3"));
		menu.setImagePath4(map.getString("menuImgPath4"));
		menu.setServerSeq(map.getInteger("serverSeq"));
		
		return menu;
	}
}
