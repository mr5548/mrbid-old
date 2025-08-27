package kr.co.mrbid1.cmm.config;

public class Constants {

	/**
	 * 한페이지에서 노출되는 item 개수
	 */
	public static final Integer RECORD_COUNT_PER_PAGE_DEFAULT = 20;
	public static final Integer RECORD_COUNT_PER_PAGE_MAIN = 6;

	public static final Integer RECORD_COUNT_PER_PAGE_MAIN_BIDDING = 8;
	public static final Integer RECORD_COUNT_PER_PAGE_MAIN_SUCCESS_BID = 8;
	public static final Integer RECORD_COUNT_PER_PAGE_MAIN_BOARD = 5;
	
	/**
	 * 페이지 개수
	 */
	public static final Integer PAGE_SIZE_DEFAULT = 5;

	/**
	 * 메뉴
	 */
	public static final Integer MENU_FRONT_MENU_SEQ = 1;
	public static final Integer MENU_ADMIN_MENU_SEQ = 2;

	public static final String DATE_SEPARATOR = "-";
	public static final String DATE_FORMAT = "yyyy" + Constants.DATE_SEPARATOR + "MM" + Constants.DATE_SEPARATOR + "dd";
	
}
