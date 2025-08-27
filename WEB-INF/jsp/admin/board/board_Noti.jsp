<%
 /**
  * @File Name : board_Noti.jsp
  * @Description : 관리자_게시판_NOTI_리스트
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
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name }</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<!--[Content area]-->
				<div class="cont_box">
				
					<!--[Table content area]-->
					<div class="table_box">

						<div class="search_count">
							<c:if test='${paginationInfo.totalRecordCount > 0}'>
								<span>총 ${paginationInfo.totalRecordCount} 건</span>
		  						 
							</c:if>
							<c:if test='${paginationInfo.totalRecordCount <= 0}'>
								<span>총 ${paginationInfo.totalRecordCount} 건</span> 
							</c:if>						
							
						
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<a href="javascript:board_NotiAdd();" class="btn27 btnGray27"><span>글쓰기</span></a>
							</div>
							<div class="clear"></div>
						</div>
						<table width="100%" class="table01">
							<caption>
								게시판 리스트
							</caption>

							<colgroup>
								<col style="width:10%;"/>
								<col style="width:60%;"/>
								<col style="width:10%;"/>
								<col style="width:auto;"/>
								<col style="width:10%;"/>
							</colgroup>

							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">제목</th>
									<th scope="col">작성자</th>
									<th scope="col">등록일</th>
									<th scope="col" class="bg">조회수</th>
								</tr>
							</thead>

							<tbody>
								<c:forEach var="noti" items="${notiList }" varStatus="status">
									<tr>
										<td align="center" class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index}" />&nbsp;</td>
										<td align="center" class="txt_l"><a href="javascript:board_NotiView('${noti.no }');"><c:out value="${noti.subject}"/>&nbsp;</a></td>
										<td align="center"><c:out value="${noti.writer}"/>&nbsp;</td>
										<td align="center"><c:out value="${noti.day}"/>&nbsp;</td>
										<td align="center" class="bg"><c:out value="${noti.cnt}"/>&nbsp;</td>
									</tr>
								</c:forEach>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->


					<!--[Paging]-->
					<div style="text-align:center; width:400px; padding-top:10px; margin:auto;">
						<c:if test="${notiList ne null}">
							<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
						</c:if>
						<div class="clear"></div>
					</div>	
					<!--[Paging end]-->

					<!--[Search]-->
					<form name="notiForm" id="notiForm" method="post">
						<input type="hidden" id ="no" name="no" />
						<input type="hidden" id ="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
					
						<div style="width:300px; padding-top:10px; margin:auto;">
	<!-- 						<select name="searchCondition" class="TextBox"> -->
	<%-- 							<option value='writer' <c:if test="${searchCondition eq 'writer'}">selected</c:if>>작성자</option> --%>
	<%-- 							<option value='subject' <c:if test="${searchCondition eq 'subject'}">selected</c:if>>제목</option> --%>
	<%-- 							<option value='content' <c:if test="${searchCondition eq 'content'}">selected</c:if>>내용</option> --%>
	<!-- 						</select> -->
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>
<%-- 							<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" class="TextBox" onkeyUp="if(event.keyCode==13) {notiForm.target='_self';board_Search;}" style="width:80"/> --%>
<%-- 							<span><a href="javascript:board_Search()"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" style="cursor:hand"/></a></span> --%>
							<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" />
							<span><a href="#" class="btn_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" style="cursor:hand"/></a></span>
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

<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="no" value="" />
	<input type="hidden" name="id" value="" />
	<input type="hidden" name="idx" value="" />
	<input type="hidden" name="idNum" value=""/>
<%-- 	<input type="hidden" name="pageIndex" value="${paginationInfo.currentPageNo}"/> --%>
</form>
	
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javaScript" language="javascript" defer="defer">
$(document).ready( function() {
	// 검색 버튼 클릭 바인딩
	$('.btn_search').bind('click', function(e) {	
		e.preventDefault();
		
		fn_link_page(1);
	});
	
	// 검색어 버튼 엔터 바인딩
	$('input[name=searchKeyword]').bind('keyup', function(e) {
		if (e.keyCode == 13) {
			
			fn_link_page(1);
		}
	});
});


function fn_link_page(pageNo){
	document.notiForm.pageIndex.value = pageNo;
	document.getElementById("notiForm").action = "<c:url value='/admin/board/noti.do'/>";
	document.getElementById("notiForm").submit();
}

function board_NotiView(no){
	document.notiForm.no.value = no;
	document.getElementById("notiForm").action = "/admin/board/board_NotiView.do";
	document.getElementById("notiForm").submit();
}

function board_NotiAdd(){
	document.getElementById("notiForm").action = "<c:url value='/admin/board/board_NotiAdd.do'/>";
	document.getElementById("notiForm").submit();
}

// function board_Search(){
// 	/* alert("cond : " + $("#searchCondition").val() + "\nkey : " + $("#searchKeyword").val()); */
// 	document.getElementById("notiForm").action = "<c:url value='/admin/board/noti.do'/>";
// 	document.getElementById("notiForm").submit();
// }


</script>

</body>
</html>