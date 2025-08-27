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
<form name="loginForm" id="loginForm" method="post" action="/loginAction.do" >
	<input name="j_username" id="j_username" type="hidden" value="${loginId}" />
	<input name="j_password" id="j_password" type="hidden" value="${loginPwd}" />
	<input name="returnUrl" id="returnUrl" type="hidden" value="${returnUrl}" />
	<input name="serverLogin" id="serverLogin" type="hidden" value="${serverLogin}" />
</form>


<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script type="text/javascript">
/*
var url = '/loginAction.do';

url += '?j_username=' + '${loginId}';
url += '&j_password=' + '${loginPwd}';
// url += '&returnUrl=' + decodeURIComponent('${returnUrl}');
url += '&returnUrl=' + '${returnUrl}';
alert('${loginPwd}');
ASM.send(url, 'post');*/

$('#loginForm').submit();
</script>
</body>
</html>