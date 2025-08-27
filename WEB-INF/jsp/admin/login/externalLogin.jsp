<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%
	System.out.println(request.getRemoteAddr());
	System.out.println(request.getHeader("x-forwarded-for"));
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Login</title>
<link rel="stylesheet" href="/resources/admin/css/Login.css" type="text/css" />

<!-- JQuery -->
<script src="/resources/js/lib/jquery/jquery-1.11.2.min.js"></script>

<!-- Script 초기화 -->
<script src="/resources/js/lib/anselm/anselm.init.js"></script>
</head>


<body>


<div class="loginWrap">

	<div class="loginArea">

		<div class="loginBox2">

			<c:choose>
				<c:when test="${countAccessAuthNumber gt 0 }">
					<form name="adminLoginForm" id="adminLoginForm" method="post" action="/admin/loginAction.do" >
						<fieldset>
							<legend>로그인</legend>
							<ul>
								<li>
									<label for="a01"><img src="${resourcePrefix}/images/login/txt_staff_num.gif" alt="사원번호" /></label>
									<input name="j_username" type="text" value="${j_username }"/>
								</li>
								<li>
									<label for="a02"><img src="${resourcePrefix}/images/login/txt_pw.gif" alt="비밀번호" /></label>
									<input name="j_password" type="password" value="${j_password }"/>
								</li>
								<li>
									<label for="a03"><img src="${resourcePrefix}/images/login/txt_confirm.gif" alt="인증번호" /></label>
									<input name="authKey" class="input_po" type="password" />
								</li>
							</ul>
							<a href="#" class="loginBtn2 btn_admin_login"><img src="${resourcePrefix}/images/login/login_btn2.gif" alt="로그인" /></a>
						</fieldset>
					</form>
				</c:when>
				<c:otherwise>
					<strong><font color="red">사용 가능한 인증 번호가 없습니다.<br/>관리자에게 문의 해주세요.</font></strong>
				</c:otherwise>
			</c:choose>
		</div>

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
		<c:if test="${!empty reqRstTypeCd }">
		<c:choose>
			<c:when test="${reqRstTypeCd eq 'SYS0040002' }">
				alert('담당자에게 연락바랍니다. 대표전화번호 031-484-8878 ');
			</c:when>
			<c:when test="${reqRstTypeCd eq 'SYS0040003' }">
				alert('비밀번호가 잘못되었습니다.');
			</c:when>
			<c:otherwise>
				alert('담당자에게 연락바랍니다. 대표전화번호 031-484-8878 ');
			</c:otherwise>
		</c:choose>
	</c:if>
	
	// 로그인 버튼 클릭 이벤트 바인딩
	$('.btn_admin_login').bind('click', function(e) {
		e.preventDefault();
		$('#adminLoginForm').submit();
	});
	
	// 인증번호 엔터 이벤트 바인딩
	$('input[name=authKey]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			$('#adminLoginForm').submit();
		}
	});
});
</script>

</body>
</html>