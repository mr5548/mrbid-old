<%
 /**
  * @File Name : board_Qna.jsp
  * @Description : 관리자_게시판_QNA_리스트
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
				
				<form name="searchForm" id="searchForm" method="get" action="${paramMap.action }">
					<input type="hidden" name="mediaType" id="mediaType" />
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				</form>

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
							
							<!--
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<a href="javascript:board_QnaAdd();" class="btn27 btnGray27"><span>글쓰기</span></a>
							</div>
							<div class="clear"></div>
							  -->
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
								<c:forEach var="qna" items="${qnaList }" varStatus="status">
									<tr>
										<td align="center" class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index}" />&nbsp;</td>
										<td align="center" class="txt_l">
											<c:forEach begin="0" end="${qna.depth }">&nbsp;&nbsp;</c:forEach>
												<c:if test="${qna.depth > 0 }">
													<img src="${resourcePrefix }/images/common/mr_ico_answer.gif" align="absmiddle" />
												</c:if>
												<a href="javascript:board_QnaView('${qna.no }');">
													<c:out value="${qna.subject}"/>&nbsp;
												</a>
												
										</td>
										<td align="center"><c:out value="${qna.writer}"/>&nbsp;</td>
										<td align="center"><c:out value="${qna.day}"/>&nbsp;</td>
										<td align="center" class="bg"><c:out value="${qna.cnt}"/>&nbsp;</td>
									</tr>
								</c:forEach>
								<c:if test="${empty qnaList}">
									<tr>
										<td colspan="5" align="center" class="txt_pad">등록된 게시물이 없습니다.</td>
									</tr>
								</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->


					<c:if test="${not empty qnaList}">
					<!--[Paging]-->
					<div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
					</div>	
					<!--[Paging end]-->
					</c:if>

					<!--[Search]-->
					<form name="qnaForm" id="qnaForm" method="post">
						<input type="hidden" name="no" id="no" value="" />
						<input type="hidden" id="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
						<%--<input type="text" id="action" name="action" value="${searchMap.action}"/>--%>
						
						<div style="padding-top:10px; margin:auto; text-align: center;">
							<c:if test="${searchMap.action eq '/admin/board/qna.do'}">
							<label for="search_my_check">내 업체만 보기</label>
							<input type="checkbox" name="search_my_check" id="search_my_check" value="Y" <c:if test="${searchMap.search_my_check eq 'Y'}">checked="checked"</c:if> />
							</c:if>
							<c:if test="${searchMap.action eq '/admin/board/my/qna.do'}">
							<input type="hidden" name="search_my_check" id="search_my_check" value="Y" />
							<label for="">분석 담당자 :</label>
							<webcmm:combo items="${analysisManagerList}" type="select" name="idx" id="idx" selected="${searchMap.idx}" />
							</c:if>
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
								<option value="3" <c:if test="${searchMap.searchCondition == '3'}">selected="selected"</c:if>>업체ID</option>
							</select>
							<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}"/>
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
	<input type="hidden" name="idx" value="" />
	<input type="hidden" name="idNum" value="" />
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
	document.qnaForm.pageIndex.value = pageNo;
	document.getElementById("qnaForm").action = "${searchMap.action}";
	document.getElementById("qnaForm").submit();
}

function board_QnaView(no){
	document.qnaForm.no.value = no;
	document.getElementById("qnaForm").action = "/admin/board/board_QnaView.do";
	document.getElementById("qnaForm").submit();
}

function board_QnaAdd(){
	document.getElementById("qnaForm").action = "/admin/board/board_QnaAdd.do";
	document.getElementById("qnaForm").submit();
}

// function board_Search(){
// 	/* alert("cond : " + $("#searchCondition").val() + "\nkey : " + $("#searchKeyword").val()); */
// 	document.getElementById("qnaForm").action = "<c:url value='/admin/board/qna.do'/>";
// 	document.getElementById("qnaForm").submit();
// }


</script>

</body>
</html>