package kr.co.mrbid1.svc.util;

import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.servlet.http.HttpServletRequest;

import anselm.core.util.DateUtil;
import kr.co.mrbid1.cmm.config.Constants;

import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

/**
 * 기본적인 공통 유틸리티 기능을 정의한다.
 * @author 안셈 개발팀 김태현
 * @since 2014.07.07
 * @version 1.0
 * @see 
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014.07.07  김태현          최초 생성
 * 
 * </pre>
 */
public class CommonUtil {
    @SuppressWarnings("unused")
    private static final Logger LOG = LogManager.getLogger(CommonUtil.class);
    
    /**
     * 시작 날짜 조회
     * 
     * @param startTime yyyy-MM-dd
     * @return
     */
    public static Long getStartTime(String startTime) {
    	return getStartTime(startTime, null);
    }

    /**
     * 시작 날짜 조회
     * 
     * @param startTime yyyy-MM-dd
     * @param hour 0~23
     * @return
     */
    public static Long getStartTime(String startTime, Integer hour) {

		String[] startTimeArr = StringUtils.split(startTime, Constants.DATE_SEPARATOR);
		
		if (startTimeArr != null && startTimeArr.length == 3) {
			Integer year = Integer.valueOf(startTimeArr[0]);
			Integer month = Integer.valueOf(startTimeArr[1]);
			Integer date = Integer.valueOf(startTimeArr[2]);
			
			if (hour != null) {
				return DateUtil.getTimeMinSeconds(year, month, date, hour);
			} else {
				return DateUtil.getTimeMinSeconds(year, month, date);
			}
			
		}
		
    	return null;
    }
    
    /**
     * 종료 날짜를 조회
     * 
     * @param endTime yyyy-MM-dd
     * @return
     */
    public static Long getEndTime(String endTime) {
    	return getEndTime(endTime, null);
    }
    
    /**
     * 종료 날짜를 조회
     * 
     * @param endTime yyyy-MM-dd
     * @param hour 0~23
     * @return
     */
    public static Long getEndTime(String endTime, Integer hour) {

		String[] endTimeArr = StringUtils.split(endTime, Constants.DATE_SEPARATOR);
		
		if (endTimeArr != null && endTimeArr.length == 3) {
			Integer year = Integer.valueOf(endTimeArr[0]);
			Integer month = Integer.valueOf(endTimeArr[1]);
			Integer date = Integer.valueOf(endTimeArr[2]);

			
			if (hour != null) {
				return DateUtil.getTimeMaxSeconds(year, month, date, hour);
			} else {
				return DateUtil.getTimeMaxSeconds(year, month, date);
			}
		}
		
    	return null;
    }
    
    public static Long secondsToMillisecondes(Long seconds) {
    	return seconds * 1000;
    }
    
    public static Long millisecondesToSecondes(Long millisecondes) {
    	return millisecondes / 1000;
    }
    
	/**
	 * 관리자 페이지 요청인지 확인한다.
	 * 
	 * @param request
	 * @return
	 */
	public static boolean isAdminPageRequest(HttpServletRequest request) {
		return request.getRequestURI().startsWith("/admin/");
	}
	
    public static boolean isEmpty(String str) {
        return str == null || str.length() == 0;
    }

    public static int compareTo(String str1, String str2) {
        if (str1 == null) {
            if (str2 == null) {
                return 0;
            }
            return 1;
        }
        if (str2 == null) {
            return -1;
        }
        return str1.compareTo(str2);
    }

    public static int compareToIgnoreCase(String str1, String str2) {
        if (str1 == null) {
            if (str2 == null) {
                return 0;
            }
            return 1;
        }
        if (str2 == null) {
            return -1;
        }
        return str1.compareTo(str2);
    }

    public static boolean compare(String compare, String array[], int index) {
        if (index < array.length) {
            String target = CommonUtil.defaultString(array[index], "");
            return (compare.compareTo(target) == 0);
        }
        return false;
    }

    public static boolean contains(String compare, String array[], int index) {
        if (index < array.length) {
            String target = CommonUtil.defaultString(array[index], "");
            return ((target.isEmpty() == false) && (compare.contains(target)));
        }
        return false;
    }

    public static String defaultString(Object src, String defaultValue) {
        if (src == null || src.equals("") || src.equals("null")) {
            return defaultValue;
        }
        return src.toString().trim();
    }

    public static double defaultDouble(Object src, double defaultValue) {
        if (src == null || src.equals("") || src.equals("null")) {
            return defaultValue;
        }
        String value = eregReplace("[^0-9]", "", src.toString());
        if (value == null || value.equals("") || value.equals("null")) {
            return defaultValue;
        }
        return Double.parseDouble(value.trim());
    }

    public static long defaultLong(Object src, long defaultValue) {
        if (src == null || src.equals("") || src.equals("null")) {
            return defaultValue;
        }
        String value = eregReplace("[^0-9]", "", src.toString());
        if (value == null || value.equals("") || value.equals("null")) {
            return defaultValue;
        }
        return Long.parseLong(value.trim());
    }

    public static int defaultInt(Object src, int defaultValue) {
        if (src == null || src.equals("") || src.equals("null")) {
            return defaultValue;
        }
        String value = eregReplace("[^0-9]", "", src.toString());
        if (value == null || value.equals("") || value.equals("null")) {
            return defaultValue;
        }
        return Integer.parseInt(value.trim());
    }

    public static String addDate(String sDate, int year, int month, int day) {
        Calendar cal = Calendar.getInstance();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        try {
            cal.setTime(sdf.parse(sDate));
        } catch (ParseException e) {
            throw new IllegalArgumentException("Invalid date format: " + sDate);
        }

        if (year != 0) {
            cal.add(Calendar.YEAR, year);
        }
        if (month != 0) {
            cal.add(Calendar.MONTH, month);
        }
        if (day != 0) {
            cal.add(Calendar.DATE, day);
        }
        return sdf.format(cal.getTime());
    }

    public static long dateDiff(String date1, String date2) {
        SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");

        Date beginDate;
        Date endDate;

        try {
            beginDate = formatter.parse(date1);
            endDate = formatter.parse(date2);

            long diff = (endDate.getTime() / 1000) - (beginDate.getTime() / 1000);
            long diffDays = diff / (24 * 60 * 60);

            return diffDays;
        } catch (ParseException e) {
            e.printStackTrace();
        }

        return 0;
    }

    public static String getDate(String year, String month, String day) {
        try {
            DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            Date date = dateFormat.parse(year + "-" + month + "-" + day);
            return dateFormat.format(date);
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return "";
    }

    public static String getDateTime(String year, String month, String day, String hour, String minute, String second) {
        try {
            DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            Date date = dateFormat.parse(
                    year + "-" + month + "-" + day + " " + hour + ":" + minute + ":" + second);
            return dateFormat.format(date);
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return "";
    }

    public static String getCurrentDate() {
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        return dateFormat.format(new Date());
    }

    public static String getCurrentDateTime() {
        DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return dateFormat.format(new Date());
    }

    public static String getCurrentTime() {
        DateFormat dateFormat = new SimpleDateFormat("HH:mm:ss");
        return dateFormat.format(new Date());
    }

    public static long getSQLTime(Date dateTime) {
        return dateTime.getTime() / 1000;
    }

    public static long getSQLTime(String dateTime) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        Date date;
        try {
            date = sdf.parse(dateTime);
            return date.getTime() / 1000;
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static long getCurrentSQLTime() {
        return new Date().getTime() / 1000;
    }

    public static boolean ereg(String patt, String subj) {
        Pattern p = Pattern.compile(patt);
        Matcher m = p.matcher(subj);
        return m.matches();
    }

    public static boolean eregi(String patt, String subj)     {
        Pattern p = Pattern.compile(patt,Pattern.CASE_INSENSITIVE);
        Matcher m = p.matcher(subj);
        return m.matches();
    }

    public static String eregReplace(String patt, String remplacement, String subj) {
        Pattern p = Pattern.compile(patt);
        Matcher m = p.matcher(subj);
        return m.replaceAll(remplacement);
    }

    public static String eregiReplace(String patt, String remplacement, String subj) {
        Pattern p = Pattern.compile(patt, Pattern.CASE_INSENSITIVE);
        Matcher m = p.matcher(subj);
        return m.replaceAll(remplacement);
    }

    public static String[] pregSplit(String patt,String subj) {
        Pattern p = Pattern.compile(patt);
        return p.split(subj);
    }

    public static boolean pregMatch(String pattern, String content) {
        Pattern p = Pattern.compile(pattern);
        Matcher m = p.matcher(content);
        boolean b = m.matches();
        return b;
    }

    public static String defaultNoticeType(String noticeType) {
        if ((noticeType == null) || (noticeType.isEmpty())) {
            return "Con";
        }
        return noticeType;
    }

    static public String partToType(String noticerPart) {
        String type = "Con";

        if (noticerPart.equals("0")) { //시설
            type = "Con";
        } else if (noticerPart.equals("1")) {//용역
            type = "Ser";
        } else if (noticerPart.equals("2")) {//구매
            type = "Pro";
        }
        return type;
    }

    static public String typeToPart(String noticeType) {
        String part = "0";

        if (noticeType.equalsIgnoreCase("Con")) { //시설
            part = "0";
        } else if (noticeType.equalsIgnoreCase("Ser")) {//용역
            part = "1";
        } else if (noticeType.equalsIgnoreCase("Pro")) {//구매
            part = "2";
        }
        return part;
    }

    static public String partName(String noticerPart) {
        String name = "시설";

        if (noticerPart.equals("0")) { //시설
            name = "시설";
        } else if (noticerPart.equals("1")) {//용역
            name = "용역";
        } else if (noticerPart.equals("2")) {//구매
            name = "구매";
        }
        return name;
    }

    static public String typeName(String noticeType) {
        String name = "시설";

        if (noticeType.equalsIgnoreCase("Con")) { //시설
            name = "시설";
        } else if (noticeType.equalsIgnoreCase("Ser")) {//용역
            name = "용역";
        } else if (noticeType.equalsIgnoreCase("Pro")) {//구매
            name = "구매";
        }
        return name;
    }
    
}
