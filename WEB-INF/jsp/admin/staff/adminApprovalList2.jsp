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

        <!--[body]-->
        <div class="body">

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

	        <form name="listForm" id="listForm" method="post" target="_self">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
			<input type="hidden" name="idx" value="" />
			<input type="hidden" name="isStaff" value="" />
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">
                    <label for="adminPart"/> 부서:
                    <select name="adminPart" id="adminPart" style="width:100px" onchange="javascript:fnGoPage(1)">
                        <option value="" label="-부서전체-"/>
                        <c:forEach var="adminPart" items="${adminPartList}" varStatus="status">
                            <option value="${adminPart.idx}" label="${adminPart.partName}" <c:if test="${adminPart.idx == searchVO.adminPart}"> selected</c:if> />
                        </c:forEach>
                    </select>

                    <label for="adminExist"/> 신청일 :<input name="retireStartDay" id="retireStartDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${searchVO.retireStartDay }"/>
						~
						<input name="retireEndDay" id="retireEndDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${searchVO.retireEndDay }"/>

                    <label for="searchKeyword"/>검색어:
                    <select name="searchCondition" id="searchCondition" style="width:90px">
                    <option label="-선택-" value=""/>
                    <option value="name" <c:if test="${searchVO.searchCondition == 'name' }"> selected</c:if> >이름</option>
                    <option value="idNum" <c:if test="${searchVO.searchCondition == 'idNum' }"> selected</c:if> >사번</option>
                    <option value="level" <c:if test="${searchVO.searchCondition == 'level' }"> selected</c:if> >레벨</option>
                    </select>
                    <input name="searchKeyword" id="searchKeyword" onKeyUp="if(event.keyCode==13) {fnGoPage(1);}" style="width:80" value="${searchVO.searchKeyword}" />&nbsp;
                  	<span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
				<div>
					<label for="adminExist"/> 일자(검색) :<input name="startDt" id="startDt" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${searchVO.startDt }"/>
						~
					<input name="endDt" id="endDt" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${searchVO.endDt}"/>
				</div>
            </div>
            <!--[Search area end]-->
 
            <!--[Content area]-->
            <div class="cont_box">
 
                <!--[Table content area]-->
                <div class="table_box">
						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
	                    <span>총 ${paginationInfo.totalRecordCount} 건</span>
						</div>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${searchVO.recordCountPerPage }" onchange="fnGoPage(1);"/>
						
							<a href="javascript: detail ('');" class="btn27 btnGray27"><span>관리자 추가</span></a>
						</div>
						<div class="clear"></div>

                    <table class="table01" width="100%">

                    <colgroup>
                    <col style="width:5%;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    <col style="width:auto;"/>
                    </colgroup>

                    <caption>
                    목록
                    </caption>

                    <thead>
                    <tr>
                        <th scope="col">No.</th>
                        <th scope="col">이름</th>
                        <th scope="col">사번</th>
                        <th scope="col">부서</th>
                        <th scope="col">직급</th>
                        <th scope="col">메뉴레벨</th>
                        <th scope="col">전화</th>
                        <th scope="col">로그인</th>
                        <th scope="col">입사일</th>
                        <th scope="col">${searchVO.adminExist == 'Y' ? "근무지":"퇴사일"}</th>
                        <th scope="col" class="bg">명령</th>
                    </tr>
                    </thead>

                    <tbody>

                    <c:forEach var="result" items="${resultList}" varStatus="status">

                    <tr>
                        <td class="txt_pad "><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
                        <td class="txt_pad txt_l fb"><a href="javascript: detail ('${result.idx}');">${result.name}</a></td>
                        <td class="txt_pad">${result.idNum}</td>
                        <td class="txt_pad txt_l">${result.adminPart}</td>
                        <td class="txt_pad">${result.position}</td>
                        <td class="txt_pad">
                        	<c:forEach items="${adminLevel}" var="row">
                        		<c:if test="${row.code eq result.level }">${row.name}</c:if>
                        	</c:forEach>
                        </td>
                        <td class="txt_pad">${result.tel}</td>
                        <td class="txt_pad">${result.adminLogTime}</td>
                        <td class="txt_pad"><mr:formatDate type="long" value="${result.regdate }" pattern="yyyy-MM-dd" /></td>
                        <td class="txt_pad">${searchVO.adminExist == 'Y' ? (result.branchNumber=='1'? "본사": (result.branchNumber=='2'? "아산지사":"수원지사") ) :result.retireDt}</td>
                        <td class="bg">
                            <span><a href="javascript: retire ('${result.idx}');"><img src="${resourcePrefix}/images/common/btn_retire_s.gif" align="absmiddle" alt="퇴사" /></a></span>
                            <span><a href="javascript: del ('${result.idx}');"><img src="${resourcePrefix}/images/common/btn_del_s.gif" align="absmiddle" alt="삭제" /></a></span>
                        </td>
                    </tr>

                    </c:forEach>

                    </tbody>

                    </table>

                </div>
                <!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:300px; padding-top:10px; margin:auto;">
                        <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                    </div>
                    <!--[Paging end]-->
                </c:if>


            </div>
            <!--[Content area end]-->
       </form>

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

<script type="text/javascript">

$(document).ready( function() {
	//달력
	ASM.comp.calendar($("#retireStartDay, #retireEndDay"),{showOn: "both"});
	ASM.comp.calendar($("#startDt, #endDt"),{showOn: "both"});
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
    
	//조회
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		fnGoPage(1);
	});
});



 
//page이동
function fnGoPage(pageIndex){
	$('#pageIndex').val(pageIndex);
	$('#listForm').submit();
}

function detail (idx) {
	window.name = 'selfWin';
	document.listForm.target = 'selfWin';
	document.listForm.idx.value = idx;
	document.listForm.action = "<c:url value='/admin/staff/adminStaffDetail.do'/>";
	document.listForm.submit();
}

function retire (idx) {
	window.name = 'selfWin';
	document.listForm.target = 'selfWin';
	document.listForm.idx.value = idx;
	document.listForm.isStaff.value = "N";
	document.listForm.action = "<c:url value='/admin/staff/adminStaffDetail.do'/>";
	document.listForm.submit();
}
/*
function retire (idxNum) {

	ASM.ajax.get('/admin/staff/adminStaffRetire.json', {
		data   :{idx : idxNum},
		before : function() {
			return confirm('퇴사처리 하시겠습니까?');
		},
		success : function(data, processResult) {
			
			ASM.send(processResult.returnUrl);
		
		}

	});
}

*/
function del (idx) {
	/*
	if (confirm('삭제하시겠습니까?') == true) {
		window.name = 'selfWin';
		document.listForm.target = 'selfWin';
		document.listForm.idx.value = idx;
		document.listForm.action = "<c:url value='/admin/staff/adminStaffDelete.do'/>";
		document.listForm.submit();
	}
	*/
	
	ASM.ajax.get('/admin/staff/adminStaffDelete.json', {
		data   :{idx : idx},
		before : function() {
			return confirm('삭제처리 하시겠습니까?');
		},
		success : function(data, processResult) {
			ASM.send(processResult.returnUrl);
		}

	});

}

</script>

</body>
</html>
