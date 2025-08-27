<%
 /**
  * @File Name : board_Qna.CU.jsp
  * @Description : 사용자_게시판_Qna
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

<c:set var="menuid" value="006004" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">고객센터</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;Q&amp;A</p>
            </div>
        </div>

		<div class="content_box">

						<!--[Search]-->
						<div class="form_box">
						<form name="qnaForm" id="qnaForm" method="post">
							<input type="hidden" name="pageIndex" value="${paginationInfo.currentPageNo}" />
							<input type="hidden" name="no" id="no"/>
						
						<div class="form_area">
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>

								<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" />
								<span><a href="#" class="btn_search">검색</a></span>
						</div>
						</form>
						</div>
						<!--[Search end]-->
						
						<!--[Board Count]-->
						<div class="txt_top">
								<c:if test='${paginationInfo.totalRecordCount > 0}'>
									총<strong> ${paginationInfo.totalRecordCount}</strong> 건
								</c:if>
								<c:if test="${empty adminStaff}">
								<p class="btn_r"><a class="btn_writing" href="javascript:board_QnaAdd();">글쓰기</a></p>
								</c:if>
						</div>
						
						<!--[List]-->
						<div class="clear div_margin6">
							<table width="100%" class="table01 tb_01">
								<caption>게시판 리스트</caption>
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
									<c:forEach var="qna" items="${qnaList }" varStatus="status">
										<tr>
											<td align="center" class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
											<td align="center" class="txt_l">
												<c:forEach begin="0" end="${qna.depth }">&nbsp;&nbsp;</c:forEach>
													<c:if test="${qna.depth > 0 }">
														<img src="${resourcePrefix }/images/common/mr_ico_answer.png" align="absmiddle" />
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
									<c:if test="${ empty qnaList}">
										<tr><td align="center" class="txt_pad" colspan="5">등록된 게시물이 없습니다.</td></tr>
									</c:if>
								</tbody>
	
							</table>
						</div>
						<!--[List end]-->
	
						<!--[Paging]-->
						<div id="paging" class="page">
							<div class="page_box">
								<c:if test="${ not empty qnaList}">
									<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
								</c:if>
							</div>
						</div>	
							
						<!--[Paging end]-->
	
				</div>

			<!--[Body end]-->
			<div class="clear"></div>

		</div>
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="no" value="" />
	<input type="hidden" name="id" value="" />
	<input type="hidden" name="idx" value="" />
	<input type="hidden" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
</form>


<!-- Script Defined -->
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
	document.getElementById("qnaForm").action = "<c:url value='/front/board/qna.do'/>";
	document.getElementById("qnaForm").submit();
}

function board_QnaView(no){
	document.qnaForm.no.value = no;
	document.getElementById("qnaForm").action = "<c:url value='/front/board/board_QnaView.do'/>";
	document.getElementById("qnaForm").submit();
}

function board_QnaAdd(){
	document.getElementById("qnaForm").action = "<c:url value='/front/board/board_QnaAdd.do'/>";
	document.getElementById("qnaForm").submit();
}

// function board_Search(){
// 	/* alert("cond : " + $("#searchCondition").val() + "\nkey : " + $("#searchKeyword").val()); */
// 	document.getElementById("qnaForm").action = "<c:url value='/front/board/qna.do'/>";
// 	document.getElementById("qnaForm").submit();
// }
</script>
</body>
</html>
