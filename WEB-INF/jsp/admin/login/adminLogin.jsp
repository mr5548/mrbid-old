<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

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

		<div class="loginBox">

			<form name="adminLoginForm" id="adminLoginForm" method="post" action="/admin/loginAction.do" >
				<fieldset>
					<legend>로그인</legend>
					<ul>
						<li>
							<label for="a01"><img src="${resourcePrefix}/images/login/txt_staff_num.gif" alt="사원번호" /></label>
							<input name="j_username" id="j_username" type="text" value="${j_username }"/>
						</li>
						<li>
							<label for="a02"><img src="${resourcePrefix}/images/login/txt_pw.gif" alt="비밀번호" /></label>
							<input name="j_password" id="j_password" type="password" value="${j_password }"/>
						</li>
					</ul>
					<a href="#" class="loginBtn btn_admin_login"><img src="${resourcePrefix}/images/login/login_btn2.gif" alt="로그인" /></a>
				</fieldset>
				<div><input name="idAdminSaveCheck" id="idAdminSaveCheck" type="checkbox" value=""/> 아이디, 비밀번호 저장</div>
			</form>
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
	
	// 로그인 버튼 클릭시 이벤트 바인딩
	$('.btn_admin_login').bind('click', function() {
		$('#adminLoginForm').submit();
	});
	
	// 저장된 쿠키값을 가져와서 ID 칸에 넣어준다. 없으면 공백으로 들어감.
    var userInputId = getCookie("userInputId");
    $("#j_username").val(userInputId); 
    
	// 비밀번호 엔터 이벤트 바인딩
	$('input[name=j_password]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			$('#adminLoginForm').submit();
		}
	});
	
	if($("#j_username").val() != ""){ // 그 전에 ID를 저장해서 처음 페이지 로딩 시, 입력 칸에 저장된 ID가 표시된 상태라면,
        $("#idAdminSaveCheck").attr("checked", true); // ID 저장하기를 체크 상태로 두기.
    }
	
	$("#idAdminSaveCheck").change(function(){ // 체크박스에 변화가 있다면,
        if($("#idAdminSaveCheck").is(":checked")){ // ID 저장하기 체크했을 때,
            var userInputId = $("#j_username").val();
            setCookie("userInputId", userInputId, 365); // 7일 동안 쿠키 보관
            
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 365); // 7일 동안 쿠키 보관
        }else{ // ID 저장하기 체크 해제 시,
        	deleteCookie("userInputId");
        	deleteCookie("userInputPass");
        }
    });
	
	// 저장된 쿠키값을 가져와서 PASS 칸에 넣어준다. 없으면 공백으로 들어감.
    var userInputPass = getCookie("userInputPass");
    $("#j_password").val(userInputPass); 
	
});

function setCookie(cookieName, value, exdays){
    var exdate = new Date();
    exdate.setDate(exdate.getDate() + exdays);
    var cookieValue = escape(value) + ((exdays==null) ? "" : "; expires=" + exdate.toGMTString());
    document.cookie = cookieName + "=" + cookieValue;
}
 
function deleteCookie(cookieName){
    var expireDate = new Date();
    expireDate.setDate(expireDate.getDate() - 1);
    document.cookie = cookieName + "= " + "; expires=" + expireDate.toGMTString();
}
 
function getCookie(cookieName) {
    cookieName = cookieName + '=';
    var cookieData = document.cookie;
    var start = cookieData.indexOf(cookieName);
    var cookieValue = '';
    if(start != -1){
        start += cookieName.length;
        var end = cookieData.indexOf(';', start);
        if(end == -1)end = cookieData.length;
        cookieValue = cookieData.substring(start, end);
    }
    return unescape(cookieValue);
}
</script>

</body>
</html>