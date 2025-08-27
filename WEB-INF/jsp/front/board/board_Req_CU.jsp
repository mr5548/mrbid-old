<%
 /**
  * @File Name : board_Req.CU.jsp
  * @Description : 적격심사자료실사용자_게시판_Req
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;적격심사자료실</p>
            </div>
        </div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box">

			<%-- <!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
				<jsp:param value="${menuid}" name="menuid"/>
			</jsp:include>
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->
				<%-- <div class="Sub_body015 fr">고객센터 &gt; 적격심사자료실</div>
				
				<div class="clear"></div>
					
				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/06customer/mr_title_customer03.gif" alt=" 적격심사자료실" />
				</div> --%>
					
				<div>
					<!--[Ordering List]-->
					<!-- <div class="" style="margin:10px 0 10px 0; border:#CCC solid 1px; padding:10px;"> -->
					 <div class="cont_menu">
						<!-- <span class="fb txt_pad">* <a href="#" class="searchOrganCd" asm-data="searchOrganCd=">전체 | 000</a></span> -->
						<span class="total"><a href="#" class="searchOrganCd" asm-data="searchOrganCd=">전체 <strong>000</strong></a></span>
						<!-- <br /> -->
						<c:forEach items="${organList}" var="row">
						<%-- <span class="fl txt_pad" style="padding-right:20px;">* <a href="#" class="searchOrganCd" asm-data="searchOrganCd=${row.organCd}">${row.organName} | ${row.count}</a></span> --%>
						<span><a href="#" class="searchOrganCd" asm-data="searchOrganCd=${row.organCd}">${row.organName} ${row.count}</a></span>
						</c:forEach>
						<div class="clear"></div>
					</div>

					<!--[Ordering List end]-->
					
					<!--[Search]-->
					<div class="form_box">
					<form name="reqForm" id="reqForm" method="post">
						<input type="hidden" id="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
						<input type="hidden" id="no" name="no"/>
						<input type="hidden" id="searchOrganCd" name="searchOrganCd"/>	
						<!-- <div style="width:300px; padding-top:10px; margin:auto;"> -->
						 <div class="form_area">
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
							<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" class="TextBox" onkeyUp="if(event.keyCode==13) {reqForm.target='_self';board_Search;}" style="width:80"/>
							<span><a href="javascript:board_Search()" class="btn_search">검색</a></span>
						</div>
					</form>
					</div>
					<!--[Search end]-->
					

					<!--[Board Count]-->
					<%-- <div class="fb fl Board_count" style="margin-top:10px;">
						Total <span class="B_count">${paginationInfo.totalRecordCount}</span> / Now <span class="B_count">${paginationInfo.currentPageNo}</span>
					</div> --%>
					<div class="txt_top">Total <strong>${paginationInfo.totalRecordCount}</strong> / Now <strong>${paginationInfo.currentPageNo}</strong></div>
					<!--[Board Count end]-->
						
						<!--[Button] 	
							<div class="fr div_margin6">
								<a href="javascript:board_ReqAdd();"><img src="${resourcePrefix}/images/common/mr_btn_write.gif" alt="글쓰기" /></a>
							</div>
							<div class="clear"></div>
						 [Button end]-->
						
						<!--[List]-->
						<div class="clear div_margin6">
							<table width="100%" class="table01 tb_01">
								<caption>게시판 리스트</caption>
	
								<colgroup>
									<col style="width:50px;"/>
									<!-- <col style="width:auto;"/> -->
									<col style="width:150px;"/>
									<col style="width:auto;"/>
									<!-- <col style="width:auto;"/>
									<col style="width:auto;"/> -->
									<col style="width:100px;"/>
									<col style="width:100px;"/>
									<col style="width:50px;"/>
								</colgroup>
	
								<thead>
									<tr>
										<th scope="col" class="bod_l">번호</th>
										<th scope="col">발주처</th>
										<th scope="col">제목</th>
										<th scope="col">작성자</th>
										<th scope="col">등록일</th>
										<th scope="col" class="bod_r">조회수</th>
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
						<!--[List end]-->
	
						<!--[Paging]-->
						
						<!-- <div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;"> -->
						 <div class="page">
						 	<div class="page_box">
								<c:if test="${reqList ne null}">
									<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
								</c:if>
								<div class="clear"></div>
							</div>
						</div>	
						
						<!--[Paging end]-->
	
						<%-- <!--[Search]-->
					<form name="reqForm" id="reqForm" method="post">
						<input type="hidden" id="pageIndex" name="pageIndex" value="${paginationInfo.currentPageNo}"/>
						<input type="hidden" id="no" name="no"/>
						<input type="hidden" id="searchOrganCd" name="searchOrganCd"/>	
						<div style="width:300px; padding-top:10px; margin:auto;">
	<!-- 						<select name="searchCondition" class="TextBox"> -->
								<option value='writer' <c:if test="${searchCondition eq 'writer'}">selected</c:if>>작성자</option>
								<option value='subject' <c:if test="${searchCondition eq 'subject'}">selected</c:if>>제목</option>
								<option value='content' <c:if test="${searchCondition eq 'content'}">selected</c:if>>내용</option>
	<!-- 						</select> -->
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>
							<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" class="TextBox" onkeyUp="if(event.keyCode==13) {reqForm.target='_self';board_Search;}" style="width:80"/>
							<span><a href="javascript:board_Search()"><img src="${resourcePrefix}/images/common/mr_btn_search3.gif" align="absmiddle" style="cursor:hand"/></a></span>
						</div>
					</form>
						<!--[Search end]--> --%>
					</div>
				
				<!-- </div> -->

			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<!-- <div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<form name="detailForm" id="detailForm" method="post">
<input type="hidden" name="no" value="" />

</form>

<!-- Script Defined -->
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
	document.getElementById("reqForm").action = "<c:url value='/front/board/req.do'/>";
	document.getElementById("reqForm").submit();
}

function board_ReqView(no){
	document.detailForm.no.value = no;
	document.getElementById("detailForm").action = "<c:url value='/front/board/board_ReqView.do'/>";
	document.getElementById("detailForm").submit();
}

function board_ReqAdd(){
	document.getElementById("reqForm").action = "<c:url value='/front/board/board_ReqAdd.do'/>";
	document.getElementById("reqForm").submit();
}

function board_Search(){
	/* alert("cond : " + $("#searchCondition").val() + "\nkey : " + $("#searchKeyword").val()); */
	document.getElementById("reqForm").action = "<c:url value='/front/board/req.do'/>";
	document.getElementById("reqForm").submit();
}


</script>
</body>
</html>
