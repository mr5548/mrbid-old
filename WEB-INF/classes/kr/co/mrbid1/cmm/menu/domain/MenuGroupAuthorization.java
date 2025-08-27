package kr.co.mrbid1.cmm.menu.domain;

import java.io.Serializable;
import java.util.List;

import org.apache.commons.lang.StringUtils;

public class MenuGroupAuthorization implements Serializable {

	private static final long serialVersionUID = -5348640869644879703L;
	
	private Integer menuSeq;
	private Integer groupSeq;
	private List<String> roles;
	
	public Integer getMenuSeq() {
		return menuSeq;
	}
	public void setMenuSeq(Integer menuSeq) {
		this.menuSeq = menuSeq;
	}
	public Integer getGroupSeq() {
		return groupSeq;
	}
	public void setGroupSeq(Integer groupSeq) {
		this.groupSeq = groupSeq;
	}
	public List<String> getRoles() {
		return roles;
	}
	public void setRoles(List<String> roles) {
		this.roles = roles;
	}
	public boolean hasRole(String target) {
		
		if (roles == null) return false;
		
		for (String role : roles) {
			if (StringUtils.equals(role, target)) {
				return true;
			}
		}
		
		return false;
	}
}
