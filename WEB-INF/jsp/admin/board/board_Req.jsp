<%
 /**
  * @File Name : board_Req.jsp
  * @Description : 관리자_게시판_REQ_리스트
  * @Modification Information
  * 
  * @author snup
  * @since 2014.07.09
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" %>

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
				
					<!--[Ordering List]-->
					<div class="" style="margin:10px 0 10px 0; border:#CCC solid 1px; padding:10px;">
						<span class="fb txt_pad">* <a href="#" class="searchOrganCd" asm-data="searchOrganCd=">전체 | 000</a></span>
						<br />
						<c:forEach items="${organList}" var="row">
						<span class="fl txt_pad" style="padding-right:20px;">* <a href="#" class="searchOrganCd" asm-data="searchOrganCd=${row.organCd}">${row.organName} | ${row.count}</a></span>
						</c:forEach>
						<div class="clear"></div>
					</div>

					<!--[Ordering List end]-->
						
					<div class="search_count">
					<c:if test='${paginationInfo.totalRecordCount > 0}'>
						<span>총 ${paginationInfo.totalRecordCount} 건</span>
  						 
					</c:if>
					<c:if test='${paginationInfo.totalRecordCount <= 0}'>
						<span>총 ${paginationInfo.totalRecordCount} 건</span> 
					</c:if>						
					<div class="fr" style="margin-bottom:10px; padding-right:10px;">
						<a href="javascript:board_ReqAdd();" class="btn27 btnGray27"><span>글쓰기</span></a>
					</div>
					</div>
							

					<div class="clear"></div>
						
					<!--[Table content area]-->
					<div class="table_box">

						<table width="100%" class="table01">
							<caption>
								게시판 리스트
							</caption>

							<colgroup>
								<col style="width:80px;"/>
								<col style="width:auto;"/>
								<col style="width:50%;"/>
								<col style="width:10%;"/>
								<col style="width:auto;"/>
								<col style="width:80px;"/>
							</colgroup>

							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">발주처</th>
									<th scope="col">제목</th>
									<th scope="col">작성자</th>
									<th scope="col">등록일</th>
									<th scope="col" class="bg">조회수</th>
								</tr>
							</thead>

							<tbody>
								<c:forEach var="req" items="${reqList }" varStatus="status">
									<tr>
										<td align="center" class="txt_pad"><c:out value="${paginationInfo.totalRecordCount - (searchMap.firstIndex * searchMap.recordCountPerPage) - status.index}"/>&nbsp;</td>
										<td align="center" class="txt_l"><c:out value="${req.organName}"/></td>
										<td align="center" class="txt_l fb"><a href="javascript:board_ReqView('${req.no }');"><c:out value="${req.subject}"/>&nbsp;</a></td>
										<td align="center"><c:out value="${req.writer}"/>&nbsp;</td>
										<td align="center"><c:out value="${req.day}"/>&nbsp;</td>
										<td align="center" class="bg"><c:out value="${req.cnt}"/>&nbsp;</td>
									</tr>
								</c:forEach>
								<c:if test="${empty reqList }">
									<tr>
										<td colspan="6" class="txt_pad">등록된 게시물이 없습니다.</td>
									</tr>
								</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->


					<!--[Paging]-->
					<div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;">
						<c:if test="${reqList ne null}">
							<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
						</c:if>
					</div>	
					<!--[Paging end]-->

					<!--[Search]-->
					<form name="reqForm" id="reqForm" method="post">
						<input type="hidden" id="no" name="no"/>
						<input type="hidden" id="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
						<input type="hidden" id="searchOrganCd" name="searchOrganCd"/>	
						<div style="padding-top:10px; margin:auto; text-align: center;">
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>
							<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" class="TextBox" style="width:200px;"/>
							<span><a href="javascript:board_Search()"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" style="cursor:hand"/></a></span>
						</div>
					</form>
					<!--[Search end]-->

				
				</div>
				<!--[Content area end]-->
		

			</div>
			<!--[body End]-->

		</td>
	</tr>
	
	<!-- Foot -->
	<tr>
		<td class="lay_td04" valign="top" colspan="2">
			<!--[Footer]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
			<!--[Footer End]-->
		</td>
	</tr>
	<!-- Foot End-->
	
</table>

<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javaScript" language="javascript" defer="defer">
$(document).ready( function() {
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			fn_link_page(1);
		}
	});

	//발주처조회 바인딩
	$('.searchOrganCd').bind('click', function(e) {
		e.preventDefault();
		var data = $(this).attr('asm-data');
		
		var searchOrganCd = ASM.getParameter('searchOrganCd', data);
		
		$('#searchOrganCd').val(searchOrganCd);
		
		fn_link_page(1);
	});
});



function fn_link_page(pageNo){
	document.reqForm.pageIndex.value = pageNo;
	document.getElementById("reqForm").action = "/admin/board/req.do";
	document.getElementById("reqForm").submit();
}

function board_ReqView(no){
	document.reqForm.no.value = no;

	document.getElementById("reqForm").action = "/admin/board/board_ReqView.do";
	document.getElementById("reqForm").submit();
}

function board_ReqAdd(){
	document.getElementById("reqForm").action = "/admin/board/board_ReqAdd.do";
	document.getElementById("reqForm").submit();
}

function board_Search(){
	/* alert("cond : " + $("#searchCondition").val() + "\nkey : " + $("#searchKeyword").val()); */
	document.getElementById("reqForm").action = "/admin/board/req.do";
	document.getElementById("reqForm").submit();
}


</script>

</body>
</html>