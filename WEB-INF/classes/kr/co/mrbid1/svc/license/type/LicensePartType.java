package kr.co.mrbid1.svc.license.type;

public enum LicensePartType {

	facilities("0", "시설"),
	service("1", "용역"),
	purchase("2", "구매");
	
	private String code;
	private String name;
	
	private LicensePartType(String code, String name) {
		this.code = code;
		this.name = name;
	}
	
	public String getCode() {
		return code;
	}
	public String getName() {
		return name;
	}
	
}
