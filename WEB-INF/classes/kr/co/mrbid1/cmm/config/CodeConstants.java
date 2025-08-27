package kr.co.mrbid1.cmm.config;

import java.util.ArrayList;
import java.util.List;

import org.apache.commons.lang.ObjectUtils;

import kr.co.mrbid1.cmm.code.domain.CommonCode;

/**
 * 코드 상수를 정의 한다.
 * 
 * - 시간 관계상 공통 코드 테이블을 생성할 수 없어서 여기에 좀 덕지덕지 만들어서 죄송.
 * 
 * @author 안셈 개발팀 김태현
 * @since 2014.08.08
 * @version 1.0
 * @see 
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014.08.08  김태현          최초 생성
 * 
 * </pre>
 */
public class CodeConstants {

	/**************************************************************************************
	 * 일반
	 **************************************************************************************/
	/**
	 * 사용/미사용
	 */
	public static List<CommonCode> YN;
	
	static {
		YN = new ArrayList<CommonCode>();
		YN.add(new CommonCode("Y", "사용"));
		YN.add(new CommonCode("N", "미사용"));
	}
	
	/**
	 * 업태
	 */
	public static List<CommonCode> PART;
	
	static {
		PART = new ArrayList<CommonCode>();
		PART.add(new CommonCode("0", "시설"));
		PART.add(new CommonCode("1", "용역"));
		PART.add(new CommonCode("2", "구매"));
	}
	
	/**
	 * 쇼핑몰 카테고리
	 */
	public static List<CommonCode> MALL_CODE_LIST;
	static {
		MALL_CODE_LIST = new ArrayList<CommonCode>();
		MALL_CODE_LIST.add(new CommonCode("", "카테고리선택"));
		MALL_CODE_LIST.add(new CommonCode("고속케이블", "고속케이블"));
		MALL_CODE_LIST.add(new CommonCode("충전기", "충전기"));
		MALL_CODE_LIST.add(new CommonCode("셀카봉", "셀카봉"));
		MALL_CODE_LIST.add(new CommonCode("선풍기", "선풍기"));
		MALL_CODE_LIST.add(new CommonCode("이어폰", "이어폰"));
		MALL_CODE_LIST.add(new CommonCode("헤드폰", "헤드폰"));
		MALL_CODE_LIST.add(new CommonCode("마이크", "마이크"));
		MALL_CODE_LIST.add(new CommonCode("스피커", "스피커"));
		MALL_CODE_LIST.add(new CommonCode("라디오", "라디오"));
		MALL_CODE_LIST.add(new CommonCode("시계", "시계"));
		MALL_CODE_LIST.add(new CommonCode("이어폰젠더", "이어폰젠더"));
		MALL_CODE_LIST.add(new CommonCode("가습기", "가습기"));
		MALL_CODE_LIST.add(new CommonCode("허브젠더", "허브젠더"));
		MALL_CODE_LIST.add(new CommonCode("거치대", "거치대"));
		MALL_CODE_LIST.add(new CommonCode("암밴드", "암밴드"));
		MALL_CODE_LIST.add(new CommonCode("마우스패드", "마우스패드"));
		MALL_CODE_LIST.add(new CommonCode("기타", "기타"));
	}
	
	//전자결재 문서 구분
	public static List<CommonCode> APP_CODE_LIST;
	static {
		APP_CODE_LIST = new ArrayList<CommonCode>();
		APP_CODE_LIST.add(new CommonCode("", "카테고리선택"));
		APP_CODE_LIST.add(new CommonCode("1", "근태신청서"));
		APP_CODE_LIST.add(new CommonCode("2", "지각사유서"));
		APP_CODE_LIST.add(new CommonCode("3", "미체크사유서"));
	}
	
	/**************************************************************************************
	 * 라이센스
	 **************************************************************************************/
	/**
	 * 시설 일반 라이센스 코드 목록
	 */
	public static List<CommonCode> LICENSE_GENERAL_CODE_LIST;
	/**
	 * 시설 전문 라이센스 코드 목록
	 */
	public static List<CommonCode> LICENSE_PROFESSIONAL_CODE_LIST;
	/**
	 * 시설 기타 라이센스 코드 목록
	 */
	public static List<CommonCode> LICENSE_ETC_CODE_LIST;
	/**
	 * 시설 기타 라이센스 코드 목록
	 */
	public static List<CommonCode> LICENSE_CODE_LIST;
	
	/**
	 * 대업종 전문 라이센스 코드 목록
	 */
	public static List<CommonCode> LICENSE_NEW_CODE_LIST;
	
	/**
	 * 세이버매트릭스 대표면허, 지역, 공고기관
	 */
	public static List<CommonCode> SABER_LICENSE_CODE_LIST;
	public static List<CommonCode> SABER_LOCAL_CODE_LIST;
	public static List<CommonCode> SABER_ORG_CODE_LIST;
	
	static {
		SABER_LICENSE_CODE_LIST = new ArrayList<CommonCode>();
		SABER_LICENSE_CODE_LIST.add(new CommonCode("", "전체"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("1", "토목"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("2", "건축"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("3", "전기"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("4", "시설물"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("5", "기계설비"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("6", "실내건축"));
		SABER_LICENSE_CODE_LIST.add(new CommonCode("7", "상하수도"));
		
		SABER_LOCAL_CODE_LIST = new ArrayList<CommonCode>();
		SABER_LOCAL_CODE_LIST.add(new CommonCode("", "전체"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("1", "전국"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("2", "서울"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("3", "부산"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("4", "대구"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("5", "인천"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("6", "광주"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("7", "대전"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("8", "울산"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("9", "강원"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("10", "경기"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("11", "경북"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("12", "경남"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("13", "전남"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("14", "전북"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("15", "제주"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("16", "충남"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("17", "충북"));
		SABER_LOCAL_CODE_LIST.add(new CommonCode("18", "세종"));
		
		SABER_ORG_CODE_LIST = new ArrayList<CommonCode>();
		SABER_ORG_CODE_LIST.add(new CommonCode("", "전체"));
		SABER_ORG_CODE_LIST.add(new CommonCode("1", "조달청"));
		SABER_ORG_CODE_LIST.add(new CommonCode("2", "행정안전부"));
		SABER_ORG_CODE_LIST.add(new CommonCode("3", "국방부"));
		SABER_ORG_CODE_LIST.add(new CommonCode("4", "토지주택공사"));
		
		LICENSE_GENERAL_CODE_LIST = new ArrayList<CommonCode>();
		LICENSE_GENERAL_CODE_LIST.add(new CommonCode("1", "토목"));
		LICENSE_GENERAL_CODE_LIST.add(new CommonCode("2", "건축"));
		LICENSE_GENERAL_CODE_LIST.add(new CommonCode("3", "토건"));
		LICENSE_GENERAL_CODE_LIST.add(new CommonCode("1449", "산업.환경"));
		LICENSE_GENERAL_CODE_LIST.add(new CommonCode("5", "조경"));
		
		LICENSE_PROFESSIONAL_CODE_LIST = new ArrayList<CommonCode>();
		
		LICENSE_NEW_CODE_LIST = new ArrayList<CommonCode>();
		
		//대업종 추가, 2021.12.29
		/*
		LICENSE_NEW_CODE_LIST.add(new CommonCode("7,21,19", "지반조성.포장"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("1440,1441", "금속창호.지붕건축물 조립"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("10,1439,9", "도장.습식.방수.석공"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("23,49", "조경식재.시설물"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("51,25", "철강구조물"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("22,27", "수중.준설"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("28,26", "승강기.삭도"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("17,29", "기계가스설비"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("30,31,32,33,34", "가스난방"));*/
		
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4989","지반조성,포장"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4990","실내건축"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4991","금속창호,지붕"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4992","도장,습식,방수,석공"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4993","조경식재,시설물"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4994","철콘"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4995","비계"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4996","상하수도"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4997","철도,궤도"));
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4998","철강구조"));		
		LICENSE_NEW_CODE_LIST.add(new CommonCode("4999","수중,준설"));		
		LICENSE_NEW_CODE_LIST.add(new CommonCode("6201","승강기,삭도"));		
		LICENSE_NEW_CODE_LIST.add(new CommonCode("6202","기계가스설비"));		
		LICENSE_NEW_CODE_LIST.add(new CommonCode("6203","가스난방"));		
		//대업종 추가		
		
		//LICENSE_PROFESSIONAL_CODE_LIST.addAll(LICENSE_NEW_CODE_LIST);
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("6", "실내건축"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("7", "토공"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("1439", "습식.방수"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("9", "석공"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("10", "도장"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("12", "비계"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("1440", "금속.창호"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("1441", "지붕.판금"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("15", "철콘"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("17", "기계설비"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("18", "상.하수도"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("19", "보링.그라우팅"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("20", "철도.궤도"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("21", "포장"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("22", "수중"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("23", "조경식재"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("49", "조경시설"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("51", "강구조"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("25", "철강재"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("26", "삭도"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("27", "준설"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("28", "승강기"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("29,30,31,10000", "가스"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("32,33,34,10001", "난방"));
		LICENSE_PROFESSIONAL_CODE_LIST.add(new CommonCode("35", "시설물"));
		
		LICENSE_ETC_CODE_LIST = new ArrayList<CommonCode>();
		LICENSE_ETC_CODE_LIST.add(new CommonCode("37", "전기"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("36", "통신"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("38,39,40,10002", "소방"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("42,43,10003", "문화재"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("1474,1475,1477,1476,1478,1481,10004", "산림사업"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("1444", "오수처리"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("41,1177", "지하수"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("46", "수질방지"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("44", "대기방지"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("45", "소음.진동"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("5652", "석면해체.제거업"));
		LICENSE_ETC_CODE_LIST.add(new CommonCode("99997", "기타"));

		LICENSE_CODE_LIST = new ArrayList<CommonCode>();
		LICENSE_CODE_LIST.add(new CommonCode("", "업종선택"));
		LICENSE_CODE_LIST.add(new CommonCode("1", "토목"));
		LICENSE_CODE_LIST.add(new CommonCode("2", "건축"));
		LICENSE_CODE_LIST.add(new CommonCode("3", "토건"));
		LICENSE_CODE_LIST.add(new CommonCode("5", "조경"));
		LICENSE_CODE_LIST.add(new CommonCode("1449", "산업.환경"));
		LICENSE_CODE_LIST.add(new CommonCode("15", "철콘"));
		LICENSE_CODE_LIST.add(new CommonCode("9", "석공"));
		LICENSE_CODE_LIST.add(new CommonCode("7", "토공"));
		LICENSE_CODE_LIST.add(new CommonCode("21", "포장"));
		LICENSE_CODE_LIST.add(new CommonCode("18", "상.하수도"));
		LICENSE_CODE_LIST.add(new CommonCode("6", "실내건축"));
		LICENSE_CODE_LIST.add(new CommonCode("10", "도장"));
		LICENSE_CODE_LIST.add(new CommonCode("17", "기계설비"));
		LICENSE_CODE_LIST.add(new CommonCode("23", "조경식재"));
		LICENSE_CODE_LIST.add(new CommonCode("49", "조경시설"));
		LICENSE_CODE_LIST.add(new CommonCode("22", "수중"));
		LICENSE_CODE_LIST.add(new CommonCode("12", "비계"));
		LICENSE_CODE_LIST.add(new CommonCode("28", "승강기"));
		LICENSE_CODE_LIST.add(new CommonCode("42,43,10003", "문화재"));
		LICENSE_CODE_LIST.add(new CommonCode("1474,1475,1477,1476,1478,1481,10004", "산림사업"));
		LICENSE_CODE_LIST.add(new CommonCode("1444", "오수처리"));
		LICENSE_CODE_LIST.add(new CommonCode("37", "전기"));
		LICENSE_CODE_LIST.add(new CommonCode("36", "통신"));
		LICENSE_CODE_LIST.add(new CommonCode("38,39,40,10002", "소방"));
		LICENSE_CODE_LIST.add(new CommonCode("35", "시설물"));
		LICENSE_CODE_LIST.add(new CommonCode("1440", "금속.창호"));
		LICENSE_CODE_LIST.add(new CommonCode("29,30,31,10000", "가스"));
		LICENSE_CODE_LIST.add(new CommonCode("32,33,34,10001", "난방"));
		LICENSE_CODE_LIST.add(new CommonCode("41,1177", "지하수"));
		LICENSE_CODE_LIST.add(new CommonCode("19", "보링"));
		LICENSE_CODE_LIST.add(new CommonCode("1441", "지붕.판금"));
		LICENSE_CODE_LIST.add(new CommonCode("26", "삭도"));
		LICENSE_CODE_LIST.add(new CommonCode("27", "준설"));
		LICENSE_CODE_LIST.add(new CommonCode("25", "철강재"));
		LICENSE_CODE_LIST.add(new CommonCode("51", "강구조"));
		LICENSE_CODE_LIST.add(new CommonCode("46", "수질방지"));
		LICENSE_CODE_LIST.add(new CommonCode("44", "대기방지"));
		LICENSE_CODE_LIST.add(new CommonCode("45", "소음.진동"));
		LICENSE_CODE_LIST.add(new CommonCode("20", "철도.궤도"));
		LICENSE_CODE_LIST.add(new CommonCode("1439", "미장.방수.조적"));
		LICENSE_CODE_LIST.add(new CommonCode("99997", "기타"));
	}

	/**************************************************************************************
	 * 공고 조회 조건
	 **************************************************************************************/
	/**
	 * 공고 검색 타입
	 */
	public static List<CommonCode> ANNOUNCEMENT_SEARCH_TYPE_LIST;
	
	static {
		ANNOUNCEMENT_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_SEARCH_TYPE_LIST.add(new CommonCode("noticeName", "공고명"));
		ANNOUNCEMENT_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
	}
	
	/**
	 * 공고 검색 시간 타입
	 */
	public static List<CommonCode> ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST;
	
	static {
		ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST.add(new CommonCode("openBidTime", "개찰일"));
		ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST.add(new CommonCode("closeBidTime", "투찰마감일"));
		ANNOUNCEMENT_SEARCH_TIME_TYPE_LIST.add(new CommonCode("inputTime", "입력일"));
	}
	
	/**
	 * 공고 검색 시간 주기
	 */
	public static List<CommonCode> ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST;
	
	static {
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("1W", "1주일"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("1M", "1개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("2M", "2개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("3M", "3개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("6M", "6개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("9M", "9개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("12M", "12개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST.add(new CommonCode("C", "사용자"));
	}
	
	public static List<CommonCode> ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2;
	
	static {
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2 = new ArrayList<CommonCode>();
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("1M", "1개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("2M", "2개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("3M", "3개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("6M", "6개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("9M", "9개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("12M", "12개월"));
		ANNOUNCEMENT_SEARCH_TIME_PERIOD_LIST2.add(new CommonCode("C", "사용자"));
	}
	
	/**
	 * 공고 검색 날짜 타입
	 */
	public static List<CommonCode> ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST;
	public static CommonCode ANNOUNCEMENT_SEARCH_DATE_TYPE_YEAR = new CommonCode("1Y", "전체(최근1년)");
	public static CommonCode ANNOUNCEMENT_SEARCH_DATE_TYPE_IN_RESULT = new CommonCode("1W", "결과내검색");
	
	static {
		ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST.add(ANNOUNCEMENT_SEARCH_DATE_TYPE_YEAR);
		ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST.add(ANNOUNCEMENT_SEARCH_DATE_TYPE_IN_RESULT);
	}
	
	/**
	 * 공고 등급
	 */
	public static List<CommonCode> ANNOUNCEMENT_GRADE_TYPE_LIST;
	
	static {
		ANNOUNCEMENT_GRADE_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("", "전체등급"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("1", "1등급"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("2", "1등급+PQ"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("3", "2등급"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("4", "3등급"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("5", "4등급"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("6", "5등급"));
		ANNOUNCEMENT_GRADE_TYPE_LIST.add(new CommonCode("7", "6등급"));
	}
	
	/**
	 * 공고 정렬 타입
	 */
	public static List<CommonCode> ANNOUNCEMENT_ORDER_TYPE_LIST;
	public static CommonCode ANNOUNCEMENT_ORDER_TYPE_OPEN_BID_TIME = new CommonCode("openBidTime", "입찰(개찰)일순");
	public static CommonCode ANNOUNCEMENT_ORDER_TYPE_CLOSE_BID_TIME = new CommonCode("closeBidTime", "투찰마감일순");
	public static CommonCode ANNOUNCEMENT_ORDER_TYPE_INPUT_TIME = new CommonCode("inputTime", "입력일순");
	
	static {
		ANNOUNCEMENT_ORDER_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_ORDER_TYPE_LIST.add(ANNOUNCEMENT_ORDER_TYPE_OPEN_BID_TIME);
		ANNOUNCEMENT_ORDER_TYPE_LIST.add(ANNOUNCEMENT_ORDER_TYPE_CLOSE_BID_TIME);
		ANNOUNCEMENT_ORDER_TYPE_LIST.add(ANNOUNCEMENT_ORDER_TYPE_INPUT_TIME);
	}
	
	/**
	 * 공고 맞춤 환경 타입
	 */
	public static List<CommonCode> ANNOUNCEMENT_CONFIG_TYPE_LIST;
	
	static {
		ANNOUNCEMENT_CONFIG_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_CONFIG_TYPE_LIST.add(new CommonCode("1", "환경설정1"));
		ANNOUNCEMENT_CONFIG_TYPE_LIST.add(new CommonCode("2", "환경설정2"));
		ANNOUNCEMENT_CONFIG_TYPE_LIST.add(new CommonCode("3", "환경설정3"));
		ANNOUNCEMENT_CONFIG_TYPE_LIST.add(new CommonCode("4", "환경설정4"));
		ANNOUNCEMENT_CONFIG_TYPE_LIST.add(new CommonCode("5", "환경설정5"));
	}
	
	/**
	 * 공고 최대 페이지 사이즈
	 */
	public static List<CommonCode> ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST;
	
	static {
		
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("10", "최근결과 10건"));
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("20", "최근결과 20건"));
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("30", "최근결과 30건"));
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("40", "최근결과 40건"));
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("50", "최근결과 50건"));
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("100", "최근결과 100건"));
		ANNOUNCEMENT_RECORD_COUNT_PER_MAX_PAGE_LIST.add(new CommonCode("150", "최근결과 150건"));
	}
	
	/**
	 * 공고 최소 사정율
	 */
	public static List<CommonCode> ANNOUNCEMENT_MIN_BID_PERCENT_LIST;
	
	static {
		
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("92", "92"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("93", "93"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("94", "94"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("95", "95"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("96", "96"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("96.5", "96.5"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("97", "97"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("97.5", "97.5"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("98", "98"));
		ANNOUNCEMENT_MIN_BID_PERCENT_LIST.add(new CommonCode("99", "99"));
	}
	
	/**
	 * 공고 최대 사정율
	 */
	public static List<CommonCode> ANNOUNCEMENT_MAX_BID_PERCENT_LIST;
	
	static {
		
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("105", "105"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("104", "104"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("103.5", "103.5"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("103", "103"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("102.5", "102.5"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("102", "102"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("101", "101"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("100", "100"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("99", "99"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("98", "98"));
		ANNOUNCEMENT_MAX_BID_PERCENT_LIST.add(new CommonCode("97", "97"));
	}
	
	/**************************************************************************************
	 * 공고 정보
	 **************************************************************************************/
	/**
	 * 입찰분류 참여방법
	 */
	public static List<CommonCode> ANNOUNCEMENT_BID_TYPE_LIST;
	
	static {
		
		ANNOUNCEMENT_BID_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_BID_TYPE_LIST.add(new CommonCode("0", "전자"));
		ANNOUNCEMENT_BID_TYPE_LIST.add(new CommonCode("1", "방문"));
		ANNOUNCEMENT_BID_TYPE_LIST.add(new CommonCode("2", "전자시담"));
		ANNOUNCEMENT_BID_TYPE_LIST.add(new CommonCode("3", "협상에 의한 계약"));
	}
	
	/**
	 * 입찰분류
	 */
	public static List<CommonCode> ANNOUNCEMENT_STATUS_TYPE_LIST;
	
	static {
		
		ANNOUNCEMENT_STATUS_TYPE_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_STATUS_TYPE_LIST.add(new CommonCode("0", "일반"));
		ANNOUNCEMENT_STATUS_TYPE_LIST.add(new CommonCode("1", "정정"));
		ANNOUNCEMENT_STATUS_TYPE_LIST.add(new CommonCode("2", "취소"));
		ANNOUNCEMENT_STATUS_TYPE_LIST.add(new CommonCode("3", "연기"));
	}
	
	/**
	 * 금액 수준 분류
	 */
	public static List<CommonCode> ANNOUNCEMENT_PRICE_LEVEL_LIST;
	
	static {
		
		ANNOUNCEMENT_PRICE_LEVEL_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_PRICE_LEVEL_LIST.add(new CommonCode("", "전체"));
		ANNOUNCEMENT_PRICE_LEVEL_LIST.add(new CommonCode("over", "10억 이상"));
		ANNOUNCEMENT_PRICE_LEVEL_LIST.add(new CommonCode("below", "10억 미만"));
	}
	
	/**
	 * 계약종류
	 */
	public static List<CommonCode> ANNOUNCEMENT_CONTRACT_METHOD_LIST;
	
	static {
		
		ANNOUNCEMENT_CONTRACT_METHOD_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("13", "지명"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("15", "지역제한"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("17", "제한경쟁"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("18", "경쟁"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("19", "견적"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("22", "수의"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("26", "실적제한"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("87", "단체"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("123", "역경매"));
		ANNOUNCEMENT_CONTRACT_METHOD_LIST.add(new CommonCode("171", "수의(소액)(여성기업간견적입찰)"));
	}
	
	/**
	 * 원문 검수 확인
	 */
	public static List<CommonCode> ANNOUNCEMENT_SOURCE_CHECK_LIST;
	
	static {
		
		ANNOUNCEMENT_SOURCE_CHECK_LIST = new ArrayList<CommonCode>();
		ANNOUNCEMENT_SOURCE_CHECK_LIST.add(new CommonCode("0", "검수완료"));
		ANNOUNCEMENT_SOURCE_CHECK_LIST.add(new CommonCode("1", "미검수"));
	}

	/**************************************************************************************
	 * 목록 조회 조건
	 **************************************************************************************/
	/**
	 * 페이지 사이즈
	 */
	public static List<CommonCode> RECORD_COUNT_PER_PAGE_LIST;
	
	static {
		
		RECORD_COUNT_PER_PAGE_LIST = new ArrayList<CommonCode>();
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("5", "5개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("10", "10개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("20", "20개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("30", "30개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("40", "40개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("50", "50개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("100", "100개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("200", "200개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("300", "300개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("400", "400개씩 보기"));
		RECORD_COUNT_PER_PAGE_LIST.add(new CommonCode("500", "500개씩 보기"));
	}
	
	/**************************************************************************************
	 * 회원 정보
	 **************************************************************************************/
	/**
	 * 회원상태 콤보
	 */
	public static List<CommonCode> CLIENT_STATUS_TYPE_LIST;

	static {
		
		CLIENT_STATUS_TYPE_LIST = new ArrayList<CommonCode>();
		CLIENT_STATUS_TYPE_LIST.add(new CommonCode("Prog", "진행"));
		CLIENT_STATUS_TYPE_LIST.add(new CommonCode("Stop", "정지"));
		CLIENT_STATUS_TYPE_LIST.add(new CommonCode("Fire", "해지"));
		CLIENT_STATUS_TYPE_LIST.add(new CommonCode("Humo", "휴면"));
		CLIENT_STATUS_TYPE_LIST.add(new CommonCode("End", "종료"));
		CLIENT_STATUS_TYPE_LIST.add(new CommonCode("Out", "탈퇴"));
	}

	/**
	 * 회원업태 콤보
	 */
	public static List<CommonCode> CLIENT_KIND_TYPE_LIST;

	static {
		
		CLIENT_KIND_TYPE_LIST = new ArrayList<CommonCode>();
		CLIENT_KIND_TYPE_LIST.add(new CommonCode("건설", "건설"));
		CLIENT_KIND_TYPE_LIST.add(new CommonCode("용역", "용역"));
		CLIENT_KIND_TYPE_LIST.add(new CommonCode("구매", "구매"));
	}

	/**
	 * 회원 가입목적 
	 */
	public static List<CommonCode> CLIENT_MP_LEVEL_LIST;

	static {
		
		CLIENT_MP_LEVEL_LIST = new ArrayList<CommonCode>();
		CLIENT_MP_LEVEL_LIST.add(new CommonCode("무료", "무료"));
		CLIENT_MP_LEVEL_LIST.add(new CommonCode("유료", "유료"));
		CLIENT_MP_LEVEL_LIST.add(new CommonCode("분석서비스", "분석서비스"));
	}
	
	/**
	 * 분석서비스 신청여부
	 */
	public static List<CommonCode> MP_ASK_SER_LIST;

	static {
		
		MP_ASK_SER_LIST = new ArrayList<CommonCode>();
		MP_ASK_SER_LIST.add(new CommonCode("ser_bidin", "신청완료"));
		MP_ASK_SER_LIST.add(new CommonCode("ser_ok", "대기"));
		MP_ASK_SER_LIST.add(new CommonCode("ser_no", "미신청"));
	}

	/**
	 * 이메일
	 */
	public static List <CommonCode> EMAIL;

	static {
		EMAIL = new ArrayList<CommonCode>();
		EMAIL.add(new CommonCode("direct", "직접입력"));
		//EMAIL.add(new CommonCode("", "메일주소선택"));
		EMAIL.add(new CommonCode("hanmail.net", "다음/한메일"));
		EMAIL.add(new CommonCode("hanafos.com", "하나포스닷컴"));
		EMAIL.add(new CommonCode("naver.com", "네이버"));
		EMAIL.add(new CommonCode("netian.com", "네띠앙"));
		EMAIL.add(new CommonCode("dreamwiz.com", "드림위즈"));
		EMAIL.add(new CommonCode("lycos.co.kr", "라이코스코리아"));
		EMAIL.add(new CommonCode("yahoo.co.kr", "야후코리아"));
		EMAIL.add(new CommonCode("chollian.net", "천리안"));
		EMAIL.add(new CommonCode("orgio.net", "오르지오"));
		EMAIL.add(new CommonCode("korea.com", "코리아닷컴"));
		EMAIL.add(new CommonCode("freechal.com", "프리챌"));
		EMAIL.add(new CommonCode("hitel.net", "하이텔"));
		EMAIL.add(new CommonCode("hanmir.com", "한미르"));
		EMAIL.add(new CommonCode("hotmail.com", "핫메일"));
		EMAIL.add(new CommonCode("unitel.co.kr", "유니텔"));
		EMAIL.add(new CommonCode("nate.com", "네이트"));
		EMAIL.add(new CommonCode("empal.com", "엠파스"));
		EMAIL.add(new CommonCode("nownuri.net", "나우누리"));
		EMAIL.add(new CommonCode("kornet.nm.kr", "코넷"));
	}
	
	/**
	 * 수신 여부
	 */
	public static List<CommonCode> RECEIVE_YN;

	static {
		RECEIVE_YN = new ArrayList<CommonCode>();
		RECEIVE_YN.add(new CommonCode("N", "수신안함"));
		RECEIVE_YN.add(new CommonCode("Y", "수신"));
	}
	
	/**
	 * 등록 여부
	 */
	public static List<CommonCode> REG_YN;
	
	static {
		REG_YN = new ArrayList<CommonCode>();
		REG_YN.add(new CommonCode("N", "미등록"));
		REG_YN.add(new CommonCode("Y", "등록"));
	}
	
	/**
	 * 건설사구분
	 */
	public static List<CommonCode> COMPANY_TYPE;

	static {
		
		COMPANY_TYPE = new ArrayList<CommonCode>();
		COMPANY_TYPE.add(new CommonCode("1", "전문"));
		COMPANY_TYPE.add(new CommonCode("2", "종합"));
	}
	/**
	 * 경쟁사 회원사 등록구분
	 */
	public static List<CommonCode> RIVAL_STATUS;

	static {
		
		RIVAL_STATUS = new ArrayList<CommonCode>();
		RIVAL_STATUS.add(new CommonCode("m", "회원사"));
		RIVAL_STATUS.add(new CommonCode("r", "비회원"));
	}

	/**************************************************************************************
	 * 관리자 공고
	 **************************************************************************************/
	/**
	 * 검수 구분
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_NOTICE_CHECK_YN_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_NOTICE_CHECK_YN_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_NOTICE_CHECK_YN_LIST.add(new CommonCode("", "전체"));
		ADMIN_ANNOUNCEMENT_NOTICE_CHECK_YN_LIST.add(new CommonCode("Y", "검수완료"));
		ADMIN_ANNOUNCEMENT_NOTICE_CHECK_YN_LIST.add(new CommonCode("N", "미검수"));
	}
	/**
	 * 기초 금액 체크 구분
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_BASE_PRICE_CHECK_TYPE_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_BASE_PRICE_CHECK_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_BASE_PRICE_CHECK_TYPE_LIST.add(new CommonCode("basePrice", "기초금액체크"));
		ADMIN_ANNOUNCEMENT_BASE_PRICE_CHECK_TYPE_LIST.add(new CommonCode("lowPrice", "하한율체크"));
		ADMIN_ANNOUNCEMENT_BASE_PRICE_CHECK_TYPE_LIST.add(new CommonCode("lowLimit", "사정율체크"));
	}
	/**
	 * 검수 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("", "전체"));
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("closeBidTime", "투찰마감일 없는 공고"));
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("openBidTime", "입찰개찰일 없는 공고"));
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("basePrice", "기초금액 없는 공고"));
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("limitLicense", "업종 없는 공고"));
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("limitLocal", "지역 없는 공고"));
		ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("limitLicenseLocalEtc", "업종이 기타인 공고"));
		/*ADMIN_ANNOUNCEMENT_INSPECTION_TYPE_LIST.add(new CommonCode("limitLocalEtc", "지역이 전국인 공고"));*/
	}
	/**
	 * 기간 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST.add(new CommonCode("openBidTime", "개찰일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST.add(new CommonCode("closeBidTime", "투찰마감일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST.add(new CommonCode("inputTime", "입력일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST.add(new CommonCode("bidJoinFinishTime", "등록마감일"));
	}
	
	/**
	 * 기간 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3;
	
	static {
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3 = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3.add(new CommonCode("openBidTime", "개찰일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3.add(new CommonCode("closeBidTime", "투찰마감일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3.add(new CommonCode("inputTime", "입력일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3.add(new CommonCode("bidJoinFinishTime", "등록마감일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST3.add(new CommonCode("BasePrice_Update", "기초금액변경"));
	}
	
	/**
	 * 기간 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST2;
	
	static {
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST2 = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST2.add(new CommonCode("inputTime", "입력일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST2.add(new CommonCode("bidJoinFinishTime", "등록마감일"));
		ADMIN_ANNOUNCEMENT_SEARCH_DATE_TYPE_LIST2.add(new CommonCode("closeBidTime", "투찰마감일"));
	}
	
	/**
	 * 기간 조회 조건
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("1w", "1주일"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("1m", "1개월"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("3m", "3개월"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("6m", "6개월"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("9m", "9개월"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("12m", "12개월"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST.add(new CommonCode("", "사용자지정"));
	}
	
	/**
	 * 시간 조회 조건
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST;

	static {
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("", "시간선택"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("9", "9시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("10", "10시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("11", "11시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("12", "12시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("13", "13시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("14", "14시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("15", "15시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("16", "16시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("17", "17시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("18", "18시"));
		ADMIN_ANNOUNCEMENT_SEARCH_TIME_HOUR_LIST.add(new CommonCode("19", "19시"));
	}
	/**
	 * 입찰공고 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
		ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST.add(new CommonCode("noticeName", "공고명"));
		ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST.add(new CommonCode("organOrder", "발주처"));
		ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST.add(new CommonCode("organReal", "실수요기관"));
		ADMIN_ANNOUNCEMENT_BIDDING_SEARCH_TYPE_LIST.add(new CommonCode("anaAdminName", "검수자"));
	}
	/**
	 * 개찰 공고 검증 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST.add(new CommonCode("none", "미입력"));
		ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST.add(new CommonCode("complete", "입력완료"));
		ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST.add(new CommonCode("preprice", "미예가"));
		ADMIN_ANNOUNCEMENT_CHECK_TYPE_LIST.add(new CommonCode("etc", "기타"));
	}
	/**
	 * 개찰공고 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
		ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST.add(new CommonCode("noticeName", "공고명"));
		ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST.add(new CommonCode("organOrder", "발주처"));
		ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST.add(new CommonCode("organReal", "실수요기관"));
		ADMIN_ANNOUNCEMENT_SUCCESSBID_SEARCH_TYPE_LIST.add(new CommonCode("basePrice", "기초금액"));
	}
	
	/**
	 * 관리자 직급
	 */
	public static List<CommonCode> ADMIN_POSITION_LIST;
	
	static {
		ADMIN_POSITION_LIST = new ArrayList<CommonCode>();
		ADMIN_POSITION_LIST.add(new CommonCode("사원", "사원"));
		ADMIN_POSITION_LIST.add(new CommonCode("실장", "실장"));
		ADMIN_POSITION_LIST.add(new CommonCode("주임", "주임"));
		ADMIN_POSITION_LIST.add(new CommonCode("대리", "대리"));
		ADMIN_POSITION_LIST.add(new CommonCode("과장", "과장"));
		ADMIN_POSITION_LIST.add(new CommonCode("팀장", "팀장"));
		ADMIN_POSITION_LIST.add(new CommonCode("차장", "차장"));
		ADMIN_POSITION_LIST.add(new CommonCode("부장", "부장"));
		ADMIN_POSITION_LIST.add(new CommonCode("이사", "이사"));
		ADMIN_POSITION_LIST.add(new CommonCode("상무이사", "상무이사"));
		ADMIN_POSITION_LIST.add(new CommonCode("전무이사", "전무이사"));
		ADMIN_POSITION_LIST.add(new CommonCode("대표이사", "대표이사"));
	}
	
	/**
	 * 하한율
	 */
	public static List<CommonCode> LOW_LIMIT_LIST;
	
	static {
		LOW_LIMIT_LIST = new ArrayList<CommonCode>();
		LOW_LIMIT_LIST.add(new CommonCode("", "선택"));
		LOW_LIMIT_LIST.add(new CommonCode("100.000", "100.000"));
		LOW_LIMIT_LIST.add(new CommonCode("95.000", "95.000"));
		LOW_LIMIT_LIST.add(new CommonCode("92.000", "92.000"));
		LOW_LIMIT_LIST.add(new CommonCode("91.000", "91.000"));
		LOW_LIMIT_LIST.add(new CommonCode("90.000", "90.000"));
		LOW_LIMIT_LIST.add(new CommonCode("88.000", "88.000"));
		LOW_LIMIT_LIST.add(new CommonCode("87.800", "87.800"));
		LOW_LIMIT_LIST.add(new CommonCode("87.750", "87.750"));
		LOW_LIMIT_LIST.add(new CommonCode("87.745", "87.745"));
		LOW_LIMIT_LIST.add(new CommonCode("86.745", "86.745"));
		LOW_LIMIT_LIST.add(new CommonCode("85.495", "85.495"));
		LOW_LIMIT_LIST.add(new CommonCode("84.995", "84.995"));
		LOW_LIMIT_LIST.add(new CommonCode("82.745", "82.745"));
		LOW_LIMIT_LIST.add(new CommonCode("80.495", "80.495"));
		LOW_LIMIT_LIST.add(new CommonCode("80.450", "80.450"));
		LOW_LIMIT_LIST.add(new CommonCode("79.995", "79.995"));
		LOW_LIMIT_LIST.add(new CommonCode("77.995", "77.995"));
		LOW_LIMIT_LIST.add(new CommonCode("73.000", "73.000"));
		LOW_LIMIT_LIST.add(new CommonCode("0", "0"));
	}

	/**************************************************************************************
	 * 관리자 분석 검색 타입
	 **************************************************************************************/
	/**
	 * 분석공고 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST.add(new CommonCode("noticeName", "공고명"));
		ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
		ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_ANNOUNCEMENT_SEARCH_TYPE_LIST.add(new CommonCode("organOrder", "발주처"));
	}
	
	/**
	 * 분석업체 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST.add(new CommonCode("mpId", "아이디"));
		ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST.add(new CommonCode("companyKindType", "업태"));
		ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST.add(new CommonCode("tel", "전화"));
		ADMIN_ANALYSIS_COMPANY_SEARCH_TYPE_LIST.add(new CommonCode("fax", "FAX"));
	}
	
	/**
	 * 낙찰관리 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST.add(new CommonCode("mpId", "아이디"));
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST.add(new CommonCode("businessManagerName", "영업담당자"));
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST.add(new CommonCode("companyKindType", "업태"));
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST.add(new CommonCode("tel", "전화"));
		ADMIN_ANALYSIS_SUCCESS_BID_MNG_SEARCH_TYPE_LIST.add(new CommonCode("fax", "FAX"));
	}
	
	/**
	 * 낙찰현황 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_SUCCESS_BID_STATUS_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_SUCCESS_BID_STATUS_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_SUCCESS_BID_STATUS_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_SUCCESS_BID_STATUS_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
	}
	
	/**
	 * 1순위투찰가 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("resultCompanyName", "낙찰업체명"));
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("limitPrice", "낙찰하한가"));
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("resultPrice", "낙찰가"));
		ADMIN_ANALYSIS_BID_PRICE_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("mbPrice", "제시가격"));
	}
	
	/**
	 * 1순위근사치 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("resultCompanyName", "낙찰업체명"));
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("limitPrice", "낙찰하한가"));
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("resultPrice", "낙찰가"));
		ADMIN_ANALYSIS_APPROX_FIRST_SEARCH_TYPE_LIST.add(new CommonCode("mbPrice", "제시가격"));
	}
	
	/**
	 * 근사치 대기함 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST.add(new CommonCode("resultCompanyName", "낙찰업체명"));
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST.add(new CommonCode("noticeNumber", "공고번호"));
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST.add(new CommonCode("limitPrice", "낙찰하한가"));
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST.add(new CommonCode("resultPrice", "낙찰가"));
		ADMIN_ANALYSIS_APPROX_BOX_SEARCH_TYPE_LIST.add(new CommonCode("mbPrice", "제시가격"));
	}
	
	/**
	 * 경쟁사관리 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
		ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("bizNum", "사업자번호"));
		ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("ceoName", "대표자명"));
		ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("tel", "전화"));
		ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("address", "주소"));
		//ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("regDate", "등록일"));
		//ADMIN_ANALYSIS_COMPETITOR_SEARCH_TYPE_LIST.add(new CommonCode("inputTime", "갱신일"));
	}
	
	/**
	 * 투찰관리 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_BIDDING_MNG_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_BIDDING_MNG_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_BIDDING_MNG_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
	}
	
	/**
	 * 미투찰관리 검색 타입
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_BIDDING_NOT_SEARCH_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_BIDDING_NOT_SEARCH_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_BIDDING_NOT_SEARCH_TYPE_LIST.add(new CommonCode("companyName", "업체명"));
	}
	
	/**
	 * 근사치대기함 랭크 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST;
	
	static {
		ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST.add(new CommonCode("1", "1순위"));
		ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST.add(new CommonCode("2", "2순위"));
		ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST.add(new CommonCode("3", "3순위"));
		ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST.add(new CommonCode("4", "4순위"));
		ADMIN_ANALYSIS_APPROX_BOX_RANK_LIST.add(new CommonCode("5", "5순위"));
	}
	
	/**************************************************************************************
	 * 관리자 분석 업체 정보
	 **************************************************************************************/
	/**
	 * 분석 업체 면허 타입 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_LICENSE_TYPE_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_LICENSE_TYPE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_LICENSE_TYPE_LIST.add(new CommonCode("0", "도내"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_TYPE_LIST.add(new CommonCode("1", "전국"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_TYPE_LIST.add(new CommonCode("2", "관내"));
	}
	
	/**
	 * 분석 업체 상태 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("", "전체"));
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("0", "정상업체"));
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("1", "신규업체"));
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("2", "정지대기업체"));
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("3", "임의투찰업체"));
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("4", "경영상태감정업체"));
		ADMIN_ANALYSIS_COMPANY_MP_FLAG_LIST.add(new CommonCode("5", "진행(관리)업체"));
	}
	
	/**
	 * 분석 업체 상품 상태 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.0", "1.0"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.1", "1.1"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.2", "1.2"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.3", "1.3"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.4", "1.4"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.5", "1.5"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.6", "1.6"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.7", "1.7"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.8", "1.8"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("1.9", "1.9"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_PER_LIST.add(new CommonCode("2.0", "2.0"));
	}
	
	/**
	 * 분석 업체 상품 상태 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_PRODUCT_STATUS_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_PRODUCT_STATUS_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_PRODUCT_STATUS_LIST.add(new CommonCode("", "선택"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_STATUS_LIST.add(new CommonCode("VAT포함", "VAT포함"));
		ADMIN_ANALYSIS_COMPANY_PRODUCT_STATUS_LIST.add(new CommonCode("VAT별도", "VAT별도"));
	}
	
	/**
	 * 분석 업체 면허 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST.add(new CommonCode("1", "1종"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST.add(new CommonCode("2", "2종"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST.add(new CommonCode("3", "3종"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST.add(new CommonCode("4", "4종"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST.add(new CommonCode("5", "5종"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_SERVICE_LIST.add(new CommonCode("0", "기타"));
	}
	
	/**
	 * 분석 업체 면허 기준연도 목록
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("", "선택"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("2022", "2022"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("2021", "2021"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("2020", "2020"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("2019", "2019"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("2018", "2018"));
		ADMIN_ANALYSIS_COMPANY_LICENSE_STANDART_YEAR_LIST.add(new CommonCode("2017", "2017"));
	}
	
	/**
	 * 분석 업체 절삭 설정 목록 
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST.add(new CommonCode("1", "10"));
		ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST.add(new CommonCode("2", "100"));
		ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST.add(new CommonCode("4", "1000"));
		ADMIN_ANALYSIS_COMPANY_CUT_CONFIG_LIST.add(new CommonCode("3", "미설정"));
	}
	
	/**
	 * 분석 업체 마이박스 사용자설정 목록 
	 */
	public static List<CommonCode> ADMIN_ANALYSIS_COMPANY_MYBOX_CONFIG_LIST;
	
	static {
		ADMIN_ANALYSIS_COMPANY_MYBOX_CONFIG_LIST = new ArrayList<CommonCode>();
		ADMIN_ANALYSIS_COMPANY_MYBOX_CONFIG_LIST.add(new CommonCode("1", "메모보기"));
		ADMIN_ANALYSIS_COMPANY_MYBOX_CONFIG_LIST.add(new CommonCode("2", "금액보기"));
		ADMIN_ANALYSIS_COMPANY_MYBOX_CONFIG_LIST.add(new CommonCode("3", "전체보기"));
	}
	
	/**
	 * 이행구분 코드
	 */
	public static List<CommonCode> ADMIN_FULLFILL_CONFIG_LIST;
	
	static {
		ADMIN_FULLFILL_CONFIG_LIST = new ArrayList<CommonCode>();
		ADMIN_FULLFILL_CONFIG_LIST.add(new CommonCode("0", "미투찰"));
		ADMIN_FULLFILL_CONFIG_LIST.add(new CommonCode("1", "제시가투찰"));
		ADMIN_FULLFILL_CONFIG_LIST.add(new CommonCode("2", "투찰"));
		ADMIN_FULLFILL_CONFIG_LIST.add(new CommonCode("3", "참가불가"));
		ADMIN_FULLFILL_CONFIG_LIST.add(new CommonCode("4", "미제시"));
		ADMIN_FULLFILL_CONFIG_LIST.add(new CommonCode("5", "임의투찰"));
	}
}
