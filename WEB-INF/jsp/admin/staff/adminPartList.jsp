<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>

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

        <form name="listForm" id="listForm" method="post" target="_self">
        <input type="hidden" name="pageIndex" id="pageIndex" />
		<input type="hidden" name="idx" value="" />
		<input type="hidden" name="partName" value="" />
        <!--[body]-->
        <div class="body">

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

            <!--[Search area]-->
            <%-- 
            <div class="search_box">

                <div style="margin-bottom:10px;">

					<label for="adminGroup"/> 소속:
                    <select name="adminGroup" id="adminGroup">
                        <option value="" label="=소속=" />
                        <c:forEach var="adminGroup" items="${adminGroupList}" varStatus="status">
                            <option value="${adminGroup.number}" label="${adminGroup.groupName}" <c:if test="${adminGroup.number == searchVO.adminGroup}"> selected</c:if> />
                        </c:forEach>
                    </select>
                    
                </div>

            </div>
            --%>
            <!--[Search area end]-->

            <!--[Content area]-->
            <div class="cont_box">
                <!--[Table content area]-->
                <div class="table_box">

                    <table class="table01" width="100%">

                    <colgroup>
                    <col style="width:auto;"/>
                    <col style="width:100px;"/>
                    </colgroup>

                    <caption>
                    목록
                    </caption>

                    <thead>
                    <tr>
                       <th scope="col">부서</th>
                        <th scope="col" class="bg">수정</th>
                    </tr>
                    </thead>

                    <tbody>

                    <c:forEach var="result" items="${resultList}" varStatus="status">

                    <tr>
                        <td class="txt_pad">
                        	<input name="partName" id="partName_${result.idx}" type="text" style="width:250px;" maxlength="30" value="${result.partName}" />
                        </td>
                        <td class="bg">
                            <span><a href="javascript: fnUpdatePart ('${result.idx}');"><img src="${resourcePrefix}/images/common/btn_modify_s.gif" align="absmiddle" alt="수정" /></a></span>
                            <span><a href="javascript: fnDelPart ('${result.idx}');"><img src="${resourcePrefix}/images/common/btn_del_s.gif" align="absmiddle" alt="삭제" /></a></span>
                        </td>
                    </tr>

                    </c:forEach>

                    </tbody>

                    </table>

                </div>
                <!--[Table content area end]-->

                <br/>

                <table width="100%" border="0" cellpadding="6" cellspacing="0">

                    <tr>
                        <td colspan="3" height="2" bgcolor="#75b3f2"></td>
                    </tr>
                    <tr>
                        <td class="txt_pad" align="right">부서</td>
                        <td class="txt_pad"><input name="insertPart" id="insertPart" type="text" style="width:250px;" maxlength="30"  /></td>
                        <td class="bg">
                            <span><a href="javascript: fnInsertPart();"><img src="${resourcePrefix}/images/common/btn_add_s.gif" align="absmiddle" alt="추가" /></a></span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" height="2" bgcolor="#75b3f2"></td>
                    </tr>

                </table>

            </div>
            <!--[Content area end]-->

        </div>
        <!--[body End]-->
        </form>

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

<script type="text/javascript">

function fnUpdatePart(idx){
	
	// 변경 요청
	var partName = $("#partName_"+idx ).val();
	
	if(partName == ''){
		alert('부서명은 필수 입니다.');
		return;
	}
	ASM.ajax.post('/admin/staff/adminPartUpdate.json', {
		data : {partName: partName , idx : idx},
		before : function() {
			return confirm('수정하시겠습니까?');
		},
		success : function(data, processResult) {
			location.href = "/admin/staff/adminPartList.do";
		}
	});

}
function fnDelPart(idx){
	
	ASM.ajax.post('/admin/staff/adminPartDelete.json', {
		data : {idx : idx},
		before : function() {
			return confirm('삭제하시겠습니까?');
		},
		success : function(data, processResult) {
			location.href = "/admin/staff/adminPartList.do";
		}
	});

}
function fnInsertPart(){
	// 변경 요청
	var partName = $("#insertPart").val();
	
	if(partName == ''){
		alert('부서명은 필수 입니다.');
		return;
	}
	ASM.ajax.post('/admin/staff/adminPartInsert.json', {
		data : {partName: partName, groupNumber : '1'},
		before : function() {
			return confirm('부서를 추가 하시겠습니까?');
		},
		success : function(data, processResult) {
			location.href = "/admin/staff/adminPartList.do";
		}
	});

}
</script>

</body>
</html>
