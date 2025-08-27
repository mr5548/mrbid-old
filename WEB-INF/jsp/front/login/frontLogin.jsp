<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
	        <div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;로그인</p>
            </div>

		</div> <!-- //navi -->
		
		<div class="content_box add_cont">


			<!--[Body]-->
			<div class="fl Sub_body_cont" style="width:100%">

				

				<!--[Content]-->
				<div class="txt_pad4" style="margin-left:15%">

					<div class="member_div">
					
						<form name="loginForm" id="loginForm" method="post" action="/loginAction.do" >
					
							<div class="member_div01 fl">
								<div class="div_margin12">
									<input name="j_username" id="j_username" type="text" value="${j_username}" style="width:200px; height:38px; border:#c0c0c0 solid 1px; padding:0 5px 0 5px; font-size:16px; font-weight:bold;" />
								</div>
								<div class="">
									<input name="j_password" id="j_password" type="password" value="${j_password}" style="width:200px; height:38px; border:#c0c0c0 solid 1px; padding:0 5px 0 5px; font-size:16px; font-weight:bold;" />
								</div>
							</div>
	
							<div class="member_div02 fl">
								<a href="#" class="btn_login" ><img src="${resourcePrefix}/images/common/mr_btn_login2.gif" alt="로그인" /></a>
							</div>
							<div class="clear"></div>
	
							<div class="member_div03">
								<div class="div_margin4 fl">
									<input name="idSaveCheck" id="idSaveCheck" type="checkbox" value="" /> 아이디저장
								</div>
								<div class="fl">
									<input name="passSaveCheck" id="passSaveCheck" type="checkbox" value="" /> 비밀번호저장
								</div>
								<div class="clear"></div>
							</div>
						
						</form>

						<div class="txt_pad7 txt_pad8 div_margin fl">
							<a href="/join/intro.do"><img src="${resourcePrefix}/images/common/mr_btn_member01.gif" alt="아직 회원가입을 하지 않으셨습니까? 회원가입하기" /></a>
						</div>

						<div class="txt_pad7 fl">
							<a href="/findId.do"><img src="${resourcePrefix}/images/common/mr_btn_member02.gif" alt="아이디 / 비밀번호 찾기" /></a>
						</div>
						<div class="clear"></div>
					</div>

				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>
</div>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	<c:if test="${!empty reqRstTypeCd }">
	<c:choose>
		<c:when test="${reqRstTypeCd eq 'SYS0040002' }">
			//alert('담당자에게 연락바랍니다. 대표전화번호 031-484-8878 ');
			alert('등록되지 않은 아이디이거나, 아이디 또는 비밀번호를 잘못 입력하셨습니다. ');
		</c:when>
		<c:when test="${reqRstTypeCd eq 'SYS0040003' }">
			alert('비밀번호가 잘못되었습니다.');
		</c:when>
		<c:otherwise>
			alert('담당자에게 연락바랍니다. 대표전화번호 031-484-8878 ');
		</c:otherwise>
	</c:choose>
</c:if>
	
	// 저장된 쿠키값을 가져와서 ID 칸에 넣어준다. 없으면 공백으로 들어감.
    var userInputId = getCookie("userInputId");
	if(getCookie("userInputId")){
		
    	$("#j_username").val(userInputId); 
	}
     
    if($("#j_username").val() != ""){ // 그 전에 ID를 저장해서 처음 페이지 로딩 시, 입력 칸에 저장된 ID가 표시된 상태라면,
        $("#idSaveCheck").attr("checked", true); // ID 저장하기를 체크 상태로 두기.
    }
    
    $("#idSaveCheck").change(function(){ // 체크박스에 변화가 있다면,
        if($("#idSaveCheck").is(":checked")){ // ID 저장하기 체크했을 때,
            var userInputId = $("#j_username").val();
            setCookie("userInputId", userInputId, 7); // 7일 동안 쿠키 보관
        }else{ // ID 저장하기 체크 해제 시,
        	deleteCookie("userInputId");
        }
    });
    // ID 저장하기를 체크한 상태에서 ID를 입력하는 경우, 이럴 때도 쿠키 저장.
    $("#j_username").keyup(function(){ // ID 입력 칸에 ID를 입력할 때,
        if($("#idSaveCheck").is(":checked")){ // ID 저장하기를 체크한 상태라면,
            var userInputId = $("#j_username").val();
            setCookie("userInputId", userInputId, 7); // 7일 동안 쿠키 보관
        }
    });
    
 	// 저장된 쿠키값을 가져와서 PASS 칸에 넣어준다. 없으면 공백으로 들어감.
    var userInputPass = getCookie("userInputPass");
 	if(getCookie("userInputPass")){
 	    $("#j_password").val(userInputPass); 
 		
 	}
     
    if($("#j_password").val() != ""){ // 그 전에 PASS를 저장해서 처음 페이지 로딩 시, 입력 칸에 저장된 PASS가 표시된 상태라면,
        $("#passSaveCheck").attr("checked", true); // PASS 저장하기를 체크 상태로 두기.
    }
    
    $("#passSaveCheck").change(function(){ // 체크박스에 변화가 있다면,
        if($("#passSaveCheck").is(":checked")){ // PASS 저장하기 체크했을 때,
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 7); // 7일 동안 쿠키 보관
        }else{ // PASS 저장하기 체크 해제 시,
            deleteCookie("userInputPass");
        }
    });
    // PASS 저장하기를 체크한 상태에서 PASS를 입력하는 경우, 이럴 때도 쿠키 저장.
    $("#j_password").keyup(function(){ // PASS 입력 칸에 ID를 입력할 때,
        if($("#passSaveCheck").is(":checked")){ // PASS 저장하기를 체크한 상태라면,
            var userInputPass = $("#j_password").val();
            setCookie("userInputPass", userInputPass, 7); // 7일 동안 쿠키 보관
        }
    });
	
 	// 비밀번호 입력 버튼 바인딩
	$('input[name=j_password]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			e.preventDefault();
			
			$('#loginForm').submit();
		}
	});
	
	// 로그인 버튼 바인딩
	$('.btn_login').bind('click', function(e) {
		e.preventDefault();
		
		$('#loginForm').submit();
	});
    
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