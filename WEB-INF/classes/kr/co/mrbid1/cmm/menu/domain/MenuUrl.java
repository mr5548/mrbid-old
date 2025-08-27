package kr.co.mrbid1.cmm.menu.domain;

import java.io.Serializable;

import org.apache.commons.lang.builder.ToStringBuilder;


public class MenuUrl implements Serializable {
	
	private static final long serialVersionUID = -8192446493032125676L;
	
	private String url;
	private Integer menuSeq;
	
	public String getUrl() {
		return url;
	}
	public void setUrl(String url) {
		this.url = url;
	}
	public Integer getMenuSeq() {
		return menuSeq;
	}
	public void setMenuSeq(Integer menuSeq) {
		this.menuSeq = menuSeq;
	}
	
	@Override
	public String toString() {
		return ToStringBuilder.reflectionToString(this);
	}
	
}
