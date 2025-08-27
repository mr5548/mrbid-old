<%
 /**
  * @File Name : board_Job_CU.jsp
  * @Description : 사용자_게시판_채용공고
  * @Modification Information
  * @since 2016.04.28
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<c:set var="menuid" value="006001" />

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
				<div class="Sub_body015 fr">고객센터 &gt; 채용공고</div>
					<div class="clear"></div>
				<div>
				
				<div class="content_ico_title">
					<span>채용공고</span>
				</div>
				
						<!--[Board Count]-->
						<div class="fb fl Board_count" style="margin-top:10px;">
								
								<c:if test='${paginationInfo.totalRecordCount > 0}'>
									총<span class="B_count"> ${paginationInfo.totalRecordCount} 건</span>
								</c:if>
						</div>			
						<!--[Board Count end]-->		
						
						<!--[Button]-->	
							<div class="fr div_margin6">
							</div>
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
									<c:forEach var="noti" items="${notiList }" varStatus="status">
										<tr>
											<td align="center" class="txt_pad"><c:out value="${paginationInfo.totalRecordCount - (searchMap.firstIndex * searchMap.recordCountPerPage) - status.index}"/>&nbsp;</td>
											<td align="center" class="txt_l"><a href="javascript:board_NotiView('${noti.no }');"><c:out value="${noti.subject}"/>&nbsp;</a></td>
											<td align="center"><c:out value="${noti.writer}"/>&nbsp;</td>
											<td align="center"><c:out value="${noti.day}"/>&nbsp;</td>
											<td align="center" class="bg"><c:out value="${noti.cnt}"/>&nbsp;</td>
										</tr>
									</c:forEach>
								</tbody>
	
							</table>
						</div>
						<!--[List end]-->
	
						<!--[Paging]-->
						
						<div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;">
							<c:if test="${notiList ne null}">
								<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
							</c:if>
						</div>	
						
						<!--[Paging end]-->
	
						<!--[Search]-->
					<form name="notiForm" id="notiForm" method="post">
						<input type="hidden" id="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
						<input type="hidden" id="no" name="no"/>
						<div style="width:300px; padding-top:10px; margin:auto;">
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>
								<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}"/>
								<span><a href="#" class="btn_search"><img src="${resourcePrefix}/images/common/mr_btn_search3.gif" align="absmiddle" style="cursor:hand"/></a></span>
						</div>
					</form>
						<!--[Search end]-->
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
	document.notiForm.pageIndex.value = pageNo;
	document.getElementById("notiForm").action = "<c:url value='/front/board/job.do'/>";
	document.getElementById("notiForm").submit();
}

function board_NotiView(no){
	document.notiForm.no.value = no;
	document.getElementById("notiForm").action = "<c:url value='/front/board/board_JobView.do'/>";
	document.getElementById("notiForm").submit();
}

function board_NotiAdd(){
	document.getElementById("notiForm").action = "<c:url value='/front/board/board_JobAdd.do'/>";
	document.getElementById("notiForm").submit();
}
</script>
</body>
</html>
