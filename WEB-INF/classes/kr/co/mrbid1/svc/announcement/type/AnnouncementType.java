package kr.co.mrbid1.svc.announcement.type;

public enum AnnouncementType {

	facilities(0, "시설", "Con"),
	service(1, "용역", "Ser"),
	purchase(2, "구매", "Pro");
	
	private Integer code;
	private String name;
	private String suffix;
	
	private AnnouncementType(Integer code, String name, String suffix) {
		this.code = code;
		this.name = name;
		this.suffix = suffix;
	}
	
	public Integer getCode() {
		return code;
	}
	public String getName() {
		return name;
	}
	public String getSuffix() {
		return suffix;
	}
}
