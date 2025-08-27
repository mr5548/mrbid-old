<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE h1 PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="ko">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

	<!-- JQuery -->
	<script src="//code.jquery.com/jquery-1.11.0.min.js"></script>
	
	<link rel="stylesheet" href="http://code.jquery.com/ui/1.8.18/themes/base/jquery-ui.css" type="text/css" media="all" />
	<script src="http://code.jquery.com/ui/1.11.0/jquery-ui.min.js" type="text/javascript"></script>
	
	<!-- Anselm Lib 초기화 -->
	<script src="/resources/js/lib/anselm/anselm.init.js"></script>
	<script src="/resources/js/lib/anselm/anselm.core.js"></script>
	<script src="/resources/js/lib/anselm/anselm.util.js"></script>
	<script src="/resources/js/lib/anselm/anselm.ajax.js"></script>
	<script src="/resources/js/lib/anselm/anselm.comp.js"></script>
</head>
<body>

<!-- 메시지 실행 -->
<c:if test="${!empty processResult.message }">
<script type="text/javascript">
alert('${processResult.message}');
</script>
</c:if>

<!-- callback script 실행 -->
<c:if test="${!empty processResult.callback }">
<script type="text/javascript">
eval('${processResult.callback}');
</script>
</c:if>

<!-- 최종 처리 로직 -->
<c:choose>
	<c:when test="${!empty processResult.returnUrl }">
		<script type="text/javascript">
		location.href = '${processResult.returnUrl}';
		</script>
	</c:when>
	<c:otherwise>
		<script type="text/javascript">
		location.href = '/';
		</script>
	</c:otherwise>
</c:choose>
</body>
</html>