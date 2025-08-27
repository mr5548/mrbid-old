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
								<a href="#" class="btn27 btnGray27 btn_go_form"><span>글쓰기</span></a>
							</div>
							<div class="clear"></div>
						</div>
						<table width="100%" class="table01">
							<caption>
								게시판 리스트
							</caption>

							<colgroup>
								<col style="width:80px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">제목</th>
									<th scope="col">작성자</th>
									<th scope="col">게시기간</th>
									<th scope="col">가로</th>
									<th scope="col">세로</th>
								</tr>
							</thead>

							<tbody>
								<c:forEach var="row" items="${resultList}" varStatus="status">
									<tr>
										<td align="center" class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index}" />&nbsp;</td>
										<td align="center" class="txt_l"><a href="javascript:fnView('${row.no }');"><c:out value="${row.subject}"/>&nbsp;</a></td>
										<td align="center"><c:out value="${row.writer}"/>&nbsp;</td>
										<td align="center">${row.startDt} ~ ${row.endDt}</td>
										<td align="center">${row.width}</td>
										<td align="center">${row.height}</td>
									</tr>
								</c:forEach>
								<c:if test="${empty resultList}">
									<tr><td colspan="6" align="center" class="txt_pad">등록된 게시물이 없습니다.</td></tr>
								</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->
					
					<c:if test="${not empty resultList}">
					<!--[Paging]-->
					<div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
					</div>	
					<!--[Paging end]-->
					</c:if>
					
					<!--[Search]-->
					<form name="notiForm" id="notiForm" method="post">
						<input type="hidden" id ="no" name="no" />
						<input type="hidden" id ="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
					
						<div style="width:300px; padding-top:10px; margin:auto;">
							<select name="searchCondition"  >
								<option value="0" <c:if test="${search.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${search.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${search.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>
							<input name="searchKeyword" type="text" value="${search.searchKeyword}" />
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
	// 글쓰기 버튼 클릭 바인딩
	$('.btn_go_form').bind('click', function(e) {	
		e.preventDefault();
		
		document.getElementById("notiForm").action = "/admin/board/popup/form.do";
		document.getElementById("notiForm").submit();
 	});
	
});


function fn_link_page(pageNo){
	document.notiForm.pageIndex.value = pageNo;
	document.getElementById("notiForm").action = "<c:url value='/admin/board/popup/list.do'/>";
	document.getElementById("notiForm").submit();
}

function fnView(no){
	document.notiForm.no.value = no;
	document.getElementById("notiForm").action = "<c:url value='/admin/board/popup/view.do'/>";
	document.getElementById("notiForm").submit();
}

 
</script>

</body>
</html>