<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>

</head>

<body bgcolor="FFFFFF" leftmargin="0" topmargin="0" marginwidth="0" marginheight="0">

    <div class="clear" style="text-align:left !important; margin-bottom:10px;">
        <strong>총 ${totalCount}건</strong>
    </div>

    <table width="100%" class="table03">

    <caption>
    목록
    </caption>

    <thead>
    <tr>
        <th scope="col">공고번호</th>
        <th scope="col">공고명</th>
        <th scope="col">발주처</th>
        <th scope="col">투찰마감</th>
        <th scope="col">면허</th>
        <th scope="col">지역</th>
        <th scope="col">분석금액</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="result" items="${resultList}" varStatus="status">
    <tr>
        <td>${result.noticeNumber}</td>
        <td>${result.noticeName}</td>
        <td>${result.organOrder}</td>
        <td>${result.closeBidTime}</td>
        <td>${result.licenseNames}</td>
        <td>${result.localNames}</td>
        <td><fmt:formatNumber value="${result.mbPrice}" pattern="###,###,###,##0" /></td>
    </tr>
    </c:forEach>

    </tbody>

    </table>

</body>

</html>
