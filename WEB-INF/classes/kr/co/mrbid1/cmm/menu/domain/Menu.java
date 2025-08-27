package kr.co.mrbid1.cmm.menu.domain;

import java.io.Serializable;
import java.util.List;

import org.apache.commons.lang.builder.ToStringBuilder;

public class Menu implements Serializable {
	
	private static final long serialVersionUID = -5341928264420747848L;

	private Integer menuSeq;
	private Integer parentMenuSeq;
	private Integer depth;
	
	private String name;
	private String description;
	
	private String url;
	
	private String imagePath1;
	private String imagePath2;
	private String imagePath3;
	private String imagePath4;
	
	private String etc1;
	private String etc2;
	private String etc3;
	private String etc4;
	private Integer serverSeq;
	
	private boolean gnb;
	private boolean lnb;
	
	private List<Menu> childs;
	
	public Integer getServerSeq() {
		return serverSeq;
	}
	public void setServerSeq(Integer serverSeq) {
		this.serverSeq = serverSeq;
	}
	public Integer getMenuSeq() {
		return menuSeq;
	}
	public void setMenuSeq(Integer menuSeq) {
		this.menuSeq = menuSeq;
	}
	public Integer getParentMenuSeq() {
		return parentMenuSeq;
	}
	public void setParentMenuSeq(Integer parentMenuSeq) {
		this.parentMenuSeq = parentMenuSeq;
	}
	public Integer getDepth() {
		return depth;
	}
	public void setDepth(Integer depth) {
		this.depth = depth;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getUrl() {
		return url;
	}
	public void setUrl(String url) {
		this.url = url;
	}
	public String getImagePath1() {
		return imagePath1;
	}
	public void setImagePath1(String imagePath1) {
		this.imagePath1 = imagePath1;
	}
	public String getImagePath2() {
		return imagePath2;
	}
	public void setImagePath2(String imagePath2) {
		this.imagePath2 = imagePath2;
	}
	public String getImagePath3() {
		return imagePath3;
	}
	public void setImagePath3(String imagePath3) {
		this.imagePath3 = imagePath3;
	}
	public String getImagePath4() {
		return imagePath4;
	}
	public void setImagePath4(String imagePath4) {
		this.imagePath4 = imagePath4;
	}
	public boolean isGnb() {
		return gnb;
	}
	public void setGnb(boolean gnb) {
		this.gnb = gnb;
	}
	public boolean isLnb() {
		return lnb;
	}
	public void setLnb(boolean lnb) {
		this.lnb = lnb;
	}
	public List<Menu> getChilds() {
		return childs;
	}
	public void setChilds(List<Menu> childs) {
		this.childs = childs;
	}
	public String getEtc1() {
		return etc1;
	}
	public void setEtc1(String etc1) {
		this.etc1 = etc1;
	}
	public String getEtc2() {
		return etc2;
	}
	public void setEtc2(String etc2) {
		this.etc2 = etc2;
	}
	public String getEtc3() {
		return etc3;
	}
	public void setEtc3(String etc3) {
		this.etc3 = etc3;
	}
	public String getEtc4() {
		return etc4;
	}
	public void setEtc4(String etc4) {
		this.etc4 = etc4;
	}
	@Override
	public String toString() {
		return ToStringBuilder.reflectionToString(this);
	}
}
