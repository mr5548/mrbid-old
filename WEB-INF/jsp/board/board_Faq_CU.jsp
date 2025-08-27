<%
 /**
  * @File Name : board_Faq.CU.jsp
  * @Description : 사용자_게시판_FAQ
  * @Modification Information
  * 
  * @author snup
  * @since 2014.03.14
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<c:set var="menuid" value="006005" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
				<jsp:param value="${menuid}" name="menuid"/>
			</jsp:include>
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">

				<form name="faqForm" id="faqForm" method="post">
				<input type="hidden" name="pageIndex" value="" />
				<input type="hidden" name="orderby" value="" />
	
				<div>
						<!--[Board Count]-->
						<div class="fb fl Board_count" style="margin-top:10px;">
								
								<c:if test='${paginationInfo.totalRecordCount > 0}'>
									총<span class="B_count"> ${paginationInfo.totalRecordCount} 건</span>
								</c:if>
								<%-- <c:if test='${paginationInfo.totalRecordCount <= 0}'>
									<span>총 ${paginationInfo.totalRecordCount} 건</span> 
								</c:if>	 --%>		
						</div>			
						<!--[Board Count end]-->		
						
						<!--[Button]-->	
							<%--<div class="fr div_margin6">
								<a href="javascript:board_FaqAdd();"><img src="/images/common/mr_btn_write.gif" alt="글쓰기" /></a>
							</div>  --%>
							<div class="clear"></div>
						<!--[Button end]-->
	
						<!--[List]-->
						<div class="clear div_margin6">
							<table width="100%" class="table01">
								<caption>
									게시판 리스트
								</caption>
	
								<colgroup>
									<col style="width:7%;"/>
									<col style="width:60%;"/>
									<col style="width:13%;"/>
									<col style="width:12%;"/>
									<col style="width:8%;"/>
								</colgroup>
	
								<thead>
									<tr>
										<th scope="col" class="bod_l">번호</th>
										<th scope="col">제목</th>
										<th scope="col">작성자</th>
										<th scope="col">등록일</th>
										<th scope="col" class="bod_r">조회수</th>
									</tr>
								</thead>
	
								<tbody>
									<!-- <tr>
										<td class="txt_pad">2</td>
										<td class="txt_l"><a href="06customer-noticeview01.html">[나라장터]]12월 23일(월) 09:40~11:30까지 나라장터 시스템 지연이 발생하였습니다.</a></td>
										<td>관리자</td>
										<td>2013-12-23</td>
										<td class="bg">20</td>
									</tr>
									<tr>
										<td class="txt_pad">1</td>
										<td class="txt_l"><img src="/images/common/mr_ico_answer.gif" align="absmiddle" /><a href="06customer-noticeview01.html">[문자알림] 미래입찰연구소 제공 문자 알림 공지</a></td>
										<td>관리자</td>
										<td>2013-12-23</td>
										<td class="bg">20</td>
									</tr> -->
									<c:forEach var="faq" items="${faqList }" varStatus="status">
										<tr>
											<td align="center" class="txt_pad"><c:out value="${paginationInfo.totalRecordCount - (searchVO.firstIndex * searchVO.recordCountPerPage) - status.index}"/>&nbsp;</td>
											<td align="center" class="txt_l"><a href="javascript:board_FaqView('${faq.no }');"><c:out value="${faq.subject}"/>&nbsp;</a></td>
											<td align="center"><c:out value="${faq.writer}"/>&nbsp;</td>
											<td align="center"><c:out value="${faq.day}"/>&nbsp;</td>
											<td align="center" class="bg"><c:out value="${faq.cnt}"/>&nbsp;</td>
										</tr>
									</c:forEach>
								</tbody>
	
							</table>
						</div>
						<!--[List end]-->
	
						<!--[Paging]-->
						
	
							<c:if test="${faqList ne null}">		
								<div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;">
									<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
								</div>	
							</c:if>
						<!--[Paging end]-->
	
						<!--[Search]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
	<!-- 						<select name="searchCondition" class="TextBox"> -->
	<%-- 							<option value='writer' <c:if test="${searchCondition eq 'writer'}">selected</c:if>>작성자</option> --%>
	<%-- 							<option value='subject' <c:if test="${searchCondition eq 'subject'}">selected</c:if>>제목</option> --%>
	<%-- 							<option value='content' <c:if test="${searchCondition eq 'content'}">selected</c:if>>내용</option> --%>
	<!-- 						</select> -->
							<select name="searchCondition"  >
								<option value="0">작성자</option>
								<option value="1">제목</option>
								<option value="2">내용</option>
							</select>
							<input path="searchKeyword" type="text" value="" class="TextBox" onkeyUp="if(event.keyCode==13_ {faqForm.target='_self';board_Search;}" style="width:80"/>
							<span><a href="javascript:board_Search()"><img src="/images/common/mr_btn_search3.gif" align="absmiddle" style="cursor:hand"/></a></span>
						</div>
						<!--[Search end]-->
					</div>
				</form>
				</div>

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<div class="Sub_body02"></div>
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->

</div>

<%-- <form name="detailForm" id="detailForm" method="post"> --%>
<%-- <hidden path="no"/> --%>
<%-- </form> --%>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javaScript" language="javascript" defer="defer">

$(document).ready( function() {
	
});


function fn_link_page(pageNo){
	document.faqForm.pageIndex.value = pageNo;
	document.getElementById("faqForm").action = "<c:url value='/front/board/faq.do'/>";
	document.getElementById("faqForm").submit();
}

function board_FaqView(no){
	document.detailForm.no.value = no;
	document.getElementById("detailForm").action = "<c:url value='/front/board/board_FaqView.do'/>";
	document.getElementById("detailForm").submit();
}

function board_FaqAdd(){
	document.getElementById("faqForm").action = "<c:url value='/front/board/board_FaqAdd.do'/>";
	document.getElementById("faqForm").submit();
}

function board_Search(){
	/* alert("cond : " + $("#searchCondition").val() + "\nkey : " + $("#searchKeyword").val()); */
	document.getElementById("faqForm").action = "<c:url value='/front/board/faq.do'/>";
	document.getElementById("faqForm").submit();
}
</script>
</body>
</html>
