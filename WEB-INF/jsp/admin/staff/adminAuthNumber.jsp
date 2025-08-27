<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<table class="layout">

<tr>
    <td class="lay_td01" valign="top" colspan="2">

        <!--[Top]-->
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminTop.jsp" />
        <!--[Top End]-->

    </td>
</tr>

<tr>
    <td class="lay_td02" valign="top">
        <!--[Left]-->
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
        <!--[Left End]-->
    </td>


    <td class="lay_td03" valign="top">

        <!--[body]-->
        <div class="body">

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

			<!--[Title]-->
			<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
			<div class="body_cont_line2"></div>
			<!--[Title End]-->

            <!--[Content area]-->
            <div class="cont_box">

                <!--[Table content area]-->
                <div class="table_box">

                    <!--  기존 인증키-->
                    <table width="60%" border="0" cellpadding="6" cellspacing="0">
                    <tr>
                        <td  height="2" bgcolor="#75b3f2"></td>
                    </tr>

                    <tr>
                        <td height="40" class="tb_t">허용기간 : ${detail.startDate} ~ ${detail.endDate}</td>
                    </tr>
                    <tr>
                        <td height="40" class="tb_t">인증번호 : ${detail.authentication}</td>
                    </tr>

                      <tr>
                          <td height="60" class="tb_t">
                    <c:choose>
                    	<c:when test="${empty detail}"><font color="#FF6666">현재 접속가능한 인증키가 없습니다.</font></c:when>
                    	<c:when test="${detail.authCount == 0}"><font color="#FF6666">현재 접속가능한 인증키가 없습니다.</font></c:when>
                    </c:choose>
                          </td>
                      </tr>
                    <tr>
                        <td height="2" bgcolor="#75b3f2"></td>
                    </tr>

                    </table>
       		 		
       		 		<form name="modifyForm" id="modifyForm" method="post" target="_self">

                    <table width="60%" border="0" cellpadding="6" cellspacing="0">
                    <tr>
                        <td class="txt_pad" align="right">사용허용기간</td>
                        <td class="txt_pad">
                            <input name="startDate" id="startDate" type="text" size="11" class="input_1" value="" /> ~
                            <input name="endDate" id="endDate" type="text" size="11" class="input_1" value="" />
                        </td>
                        <td class="bg">
                            <span><a href="javascript: update ();"><img src="${resourcePrefix}/images/common/btn_modify_s.gif" align="absmiddle" alt="수정" /></a></span>
                            <span><a href="javascript: del ();"><img src="${resourcePrefix}/images/common/btn_del_s.gif" align="absmiddle" alt="삭제" /></a></span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" height="2" bgcolor="#75b3f2"></td>
                    </tr>

                    </table>
        			</form>

                </div>
                <!--[Table content area end]-->

            </div>
            <!--[Content area end]-->

        </div>
        <!--[body End]-->

    </td>
</tr>

<tr>
    <td class="lay_td04" valign="top" colspan="2">
        <!--[Footer]-->
        <jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
        <!--[Footer End]-->
    </td>
</tr>

</table>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.maskedinput.js" type="text/javascript"></script> 

<script type="text/javaScript" language="javascript" defer="defer">
$(document).ready( function() {
		ASM.comp.calendar($("#startDate, #endDate"),{showOn: "both"});
		$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
		$("#startDate").mask("9999-99-99");
		$("#endDate").mask("9999-99-99");
		
});

function update () {
	// 변경 요청
	ASM.ajax.post('/admin/staff/adminAuthNumberUpdate.json', {
		formSelector : '#modifyForm',
		before : function() {
			return confirm('수정 하시겠습니까?')	;
		},
		success : function(data, processResult) {
			location.href = "/admin/staff/adminAuthNumber.do";
		},
		validate : {
			rules : {
				startDate : { required : true},
				endDate : { required : true}
			}
		}				
	});
	
}

function del () {
	// 변경 요청
	ASM.ajax.post('/admin/staff/adminAuthNumberDelete.json', {
		before : function() {
			return confirm('삭제 하시겠습니까?')	;
		},
		success : function(data, processResult) {
			location.href = "/admin/staff/adminAuthNumber.do";
		}			
	});
}

</script>

</body>
</html>
