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
		<input type="hidden" name="number" value="" />
		<input type="hidden" name="groupName" value="" />
		<input type="hidden" name="adminLevel" value="" />
		<input type="hidden" name="adminState" value="" />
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

                    <table class="table01" width="100%">

                    <colgroup>
                    <col style="width:5%;"/>
                    <col style="width:auto;"/>
                    <col style="width:7%;"/>
                    <col style="width:10%;"/>
                    <col style="width:auto;"/>
                    <col style="width:9%;"/>
                    </colgroup>

                    <caption>
                    목록
                    </caption>

                    <thead>
                    <tr>
                        <th scope="col">No.</th>
                        <th scope="col">소속</th>
                        <th scope="col">레벨</th>
                        <th scope="col">상태</th>
                        <th scope="col">생성일</th>
                        <th scope="col" class="bg">수정</th>
                    </tr>
                    </thead>

                    <tbody>

                    <c:forEach var="result" items="${resultList}" varStatus="status">

                    <tr>
                        <td class="txt_pad">${result.no}</td>
                        <td class="txt_pad"><input name="groupName${status.index}" type="text" style="width:180px;" maxlength="30" value="${result.groupName}" /></td>
                        <td class="txt_pad">
                            <select name="adminLevel${status.index}" id="adminLevel${status.index}" style="width:50px">
                            <c:forEach var="adminLevel" items="${adminLevelList}" varStatus="status2">
                            <option value="${adminLevel.code}" label="${adminLevel.name}" <c:if test="${adminLevel.code == result.adminLevel}"> selected</c:if> />
                            </c:forEach>
                            </select>
                        </td>
                        <td class="txt_pad">
                            <select name="adminState${status.index}" id="adminState${status.index}" style="width:90px">
                            <c:forEach var="adminState" items="${adminStateList}" varStatus="status2">
                            <option value="${adminState.code}" label="${adminState.name}" <c:if test="${adminState.code == result.adminState}"> selected</c:if> />
                            </c:forEach>
                            </select>
                        </td>
                        <td class="txt_pad">${result.regDate}</td>
                        <td class="bg">
                            <span><a href="javascript: update ('${result.number}', '${status.index}');"><img src="${resourcePrefix}/images/common/btn_modify_s.gif" align="absmiddle" alt="수정" /></a></span>
                            <span><a href="javascript: del ('${result.number}');"><img src="${resourcePrefix}/images/common/btn_del_s.gif" align="absmiddle" alt="삭제" /></a></span>
                        </td>
                    </tr>

                    </c:forEach>

                    </tbody>

                    </table>

                </div>
                <!--[Table content area end]-->

                <br/>

                <table width="100%" border="0" cellpadding="6" cellspacing="0">
                    <input type="hidden" name="adminStateA" value="" />

                    <tr>
                        <td colspan="5" height="2" bgcolor="#75b3f2"></td>
                    </tr>
                    <tr>
                        <td class="txt_pad" align="right">소속</td>
                        <td class="txt_pad"><input name="groupNameA" type="text" style="width:180px;" maxlength="30" value="" /></td>
                        <td class="txt_pad" align="right">레벨</td>
                        <td class="txt_pad">
                            <select name="adminLevelA" id="adminLevelA" style="width:50px">
                            <c:forEach var="adminLevel" items="${adminLevelList}" varStatus="status">
                            <option value="${adminLevel.code}" label="${adminLevel.name}" />
                            </c:forEach>
                            </select>
                        </td>
                        <td class="bg">
                            <span><a href="javascript: update ('', 'A');"><img src="${resourcePrefix}/images/common/btn_add_s.gif" align="absmiddle" alt="추가" /></a></span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="5" height="2" bgcolor="#75b3f2"></td>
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

function Row_MouseOver( KeyBaseTable, Flag ){
    if( Flag ){
        document.all["Rows_0_"+KeyBaseTable].style.backgroundColor='#F1F7FA';
        //        document.all["Rows_1_"+KeyBaseTable].style.backgroundColor='#F1F7FA';
    }
    else {
        document.all["Rows_0_"+KeyBaseTable].style.backgroundColor='';
        //        document.all["Rows_1_"+KeyBaseTable].style.backgroundColor='';
    }
}

function fn_link_page(pageNo) {
    document.listForm.pageIndex.value = pageNo;
    document.getElementById("listForm").action = "<c:url value='/admin/admin/admin_list.do'/>";
    document.getElementById("listForm").submit();
}

var xml = null;

function onChangeAdminGroup(adminGroup, target) {
    xml = new XmlParser();

    target.options.length = 1;
    target.options[0].text = "로딩중...";

    target.options[0].value = "";
    target.options[0].text = "부서전체";
    if (adminGroup != "") {
        elements = xml.ReadXml("/common/xml_adminpart_list.do?adminGroup=" + adminGroup);
        target.options.length = elements.length + 1;

        for (i = 0; i < elements.length; i++) {
            target.options[i+1].text = elements[i].getAttribute( "R0" );
            target.options[i+1].value = elements[i].getAttribute( "R1" );
        }
    }
}

function update (number, index) {
	window.name = 'selfWin';
	document.listForm.target = 'selfWin';
	document.listForm.number.value = number;
	document.listForm.groupName.value = eval("document.listForm.groupName" + index).value;
	document.listForm.adminLevel.value = eval("document.listForm.adminLevel" + index).value;
	document.listForm.adminState.value = eval("document.listForm.adminState" + index).value;
	document.listForm.action = "<c:url value='/admin/staff/adminGroupUpdate.do'/>";
	document.listForm.submit();
}

function del (number) {
	if (confirm('삭제하시겠습니까?') == true) {
		window.name = 'selfWin';
		document.listForm.target = 'selfWin';
		document.listForm.number.value = number;
		document.listForm.action = "<c:url value='/admin/staff/adminGroupDelete.do'/>";
		document.listForm.submit();
	}
}

</script>

</body>
</html>
