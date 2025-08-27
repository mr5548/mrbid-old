package kr.co.mrbid1.cmm.menu.domain;

import java.io.Serializable;
import java.util.List;

import org.apache.commons.lang.builder.ToStringBuilder;

public class MenuNavigation implements Serializable {

	private static final long serialVersionUID = 480935883320037173L;
	
	private List<Menu> menus;
	
	public MenuNavigation() {
		
	}
	
	public MenuNavigation(List<Menu> menus) {
		super();
		this.menus = menus;
	}

	public List<Menu> getMenus() {
		return menus;
	}

	public void setMenus(List<Menu> menus) {
		this.menus = menus;
	}
	
	public boolean isAccess(Integer menuSeq) {
		
		if (menus == null) return false;
		
		for (Menu menu : menus) {
			if (menu.getMenuSeq() == menuSeq) return true;
		}
		
		return false;
	}
	
	@Override
	public String toString() {
		return ToStringBuilder.reflectionToString(this);
	}
	
}
