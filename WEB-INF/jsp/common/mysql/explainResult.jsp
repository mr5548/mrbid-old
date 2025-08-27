<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>

	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

	<link rel="stylesheet" href="/js/lib/jstree/themes/default/style.css" />
	
	<!-- JQuery -->
	<script src="/resources/js/lib/jquery/jquery-1.11.2.min.js"></script>
	
	<!-- Anselm Lib 초기화 -->
	<script src="/resources/js/lib/anselm/anselm.init.js"></script>
	<script src="/resources/js/lib/anselm/anselm.core.js"></script>
	<script src="/resources/js/lib/anselm/anselm.util.js"></script>
	<script src="/resources/js/lib/anselm/anselm.ajax.js"></script>
	<script src="/resources/js/lib/anselm/anselm.comp.js"></script>
</head>
<body>

<table border=1>
	<thead>
		<tr>
			<th>id</th>
			<th>select_type</th>
			<th>table</th>
			<th>type</th>
			<th>possible_keys</th>
			<th>key</th>
			<th>key_len</th>
			<th>ref</th>
			<th>rows</th>
			<th>extra</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="data" items="${result }" varStatus="dataStatus">
			<tr>
				<td>${data.id }</td>
				<td>${data.selectType }</td>
				<td>${data.table }</td>
				<td>${data.type }</td>
				<td>${data.possibleKeys }</td>
				<td>${data.key }</td>
				<td>${data.keyLen }</td>
				<td>${data.ref }</td>
				<td>${data.rows }</td>
				<td>${data.extra }</td>
			</tr>
		</c:forEach>
	</tbody>
</table>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
});
</script>
</body>
</html>