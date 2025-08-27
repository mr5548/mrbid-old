package kr.co.mrbid1.cmm.code.domain;

public class CommonCode {

	private String code;
	private String name;
	
	public CommonCode() {
		
	}
	
	public CommonCode(String code, String name) {
		super();
		this.code = code;
		this.name = name;
	}
	
	public String getCode() {
		return code;
	}
	public void setCode(String code) {
		this.code = code;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	
}
