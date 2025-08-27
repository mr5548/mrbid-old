<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="org.apache.commons.lang.StringUtils" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>

<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%@ taglib prefix="asm.core" uri="http://www.anselm.co.kr/tags/core"  %>
<%@ taglib prefix="asm.egov" uri="http://www.anselm.co.kr/tags/egov"  %>
<%@ taglib prefix="webcmm" uri="/WEB-INF/tld/anselm.webcmm.tld"  %>
<%@ taglib prefix="mr" uri="/WEB-INF/tld/mrbid1.tld"  %>

<%!
	// 엑셀 다운로드 세팅
	public void excelSetting(HttpServletResponse response, String name) throws java.io.UnsupportedEncodingException {
		String today = new java.text.SimpleDateFormat("yyyyMMddHHmmss").format(new java.util.Date());
		
		String fileName = java.net.URLEncoder.encode(name + "-" + today, "utf-8");
		response.setContentType("application/vnd.ms-excel");
		response.setHeader("Content-Disposition", "attachment; filename="+fileName + ".xls");
	}

	// 워드 다운로드 세팅
	public void wordSetting(HttpServletResponse response, String name) throws java.io.UnsupportedEncodingException {
		String today = new java.text.SimpleDateFormat("yyyyMMddHHmmss").format(new java.util.Date());
		
		String fileName = java.net.URLEncoder.encode(name + "-" + today, "utf-8");
		response.setContentType("application/vnd.ms-word");
		response.setHeader("Content-Disposition", "attachment; filename="+fileName + ".doc");
	}
%>

