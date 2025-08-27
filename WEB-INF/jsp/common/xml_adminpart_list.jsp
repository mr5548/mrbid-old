<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui" %>

<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
 /**
  * @Class Name : xml_adminpart_list.jsp
  * @Description : 업종 목록 (xml)
  * @Modification Information
  *
  * @author sklee
  * @since 2014.07.09
  * @version 1.0
  * @see
  *
  * Copyright (C) All right reserved.
*/
%>
<?xml version="1.0" encoding="utf-8"?>
<NameSpace>

<c:forEach var="adminPart" items="${adminPartList}" varStatus="status">
    <Row R0="${adminPart.name}" R1="${adminPart.code}"/>
</c:forEach>

</NameSpace>
