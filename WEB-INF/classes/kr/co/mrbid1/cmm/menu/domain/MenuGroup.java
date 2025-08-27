package kr.co.mrbid1.cmm.menu.domain;

import java.util.List;

public class MenuGroup {

	private Integer groupSeq;
	private List<Integer> userSeqs;
	
	public Integer getGroupSeq() {
		return groupSeq;
	}
	public void setGroupSeq(Integer groupSeq) {
		this.groupSeq = groupSeq;
	}
	public List<Integer> getUserSeqs() {
		return userSeqs;
	}
	public void setUserSeqs(List<Integer> userSeqs) {
		this.userSeqs = userSeqs;
	}
	
}
