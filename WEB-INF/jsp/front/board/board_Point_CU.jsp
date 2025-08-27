<%
 /**
  * @Description : 사용자_게시판_칭찬합시다
  * @Modification Information
  * 
  * @since 2015.11.02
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

<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->
	
	<!--[Content]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">고객센터</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;칭찬합시다</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box">
		    <!--[Search]-->
						<%-- <form name="qnaForm" id="qnaForm" method="post">
							<input type="hidden" name="pageIndex" value="${paginationInfo.currentPageNo}" />
							<input type="hidden" name="no" id="no"/>
						
						<div style="width:300px; padding-top:10px; margin:auto;">
							<select name="searchCondition"  >
								<option value="0" <c:if test="${searchMap.searchCondition == '0'}">selected="selected"</c:if>>작성자</option>
								<option value="1" <c:if test="${searchMap.searchCondition == '1'}">selected="selected"</c:if>>제목</option>
								<option value="2" <c:if test="${searchMap.searchCondition == '2'}">selected="selected"</c:if>>내용</option>
							</select>
								<input name="searchKeyword" type="text" value="${searchMap.searchKeyword}" />
								<span><a href="#" class="btn_search"><img src="${resourcePrefix}/images/common/mr_btn_search3.gif" align="absmiddle" style="cursor:hand"/></a></span>
						</div>
						</form> --%>
						
						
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
            <div class="txt_top"><c:if test='${paginationInfo.totalRecordCount > 0}'>
									총 <strong>${paginationInfo.totalRecordCount}</strong> 건
								</c:if><p class="btn_r"><a class="btn_writing" href="javascript:board_QnaAdd();">글쓰기</a></p></div>
            <!--[Board Count end]-->		

            <!--[List]-->
            <div class="clear div_margin6">
                <table width="100%" class="table01 tb_01">
                    <caption>게시판 리스트</caption>
                    <colgroup>
                        <col width="7%;"/>
                        <col width="60%;"/>
                        <col width="13%;"/>
                        <col width="12%;"/>
                        <col width="8%;"/>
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
                    	<c:forEach var="qna" items="${pointList }" varStatus="status">
							<tr>
								<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
								<td class="txt_l">
									<c:forEach begin="0" end="${qna.depth }">&nbsp;&nbsp;</c:forEach>
										<c:if test="${qna.depth > 0 }">
											<img src="${resourcePrefix }/images/common/mr_ico_answer.gif" align="absmiddle" />
										</c:if>
										<a href="javascript:board_QnaView('${qna.no}');">
											<c:out value="${qna.subject}"/>&nbsp;
										</a>
								</td>
								<td><c:out value="${qna.writer}"/>&nbsp;</td>
								<td><c:out value="${qna.day}"/>&nbsp;</td>
								<td class="bg"><c:out value="${qna.cnt}"/>&nbsp;</td>
							</tr>
						</c:forEach>
						<c:if test="${ empty pointList}">
							<tr><td align="center" class="txt_pad" colspan="5">등록된 게시물이 없습니다.</td></tr>
						</c:if>
                    </tbody>

                </table>
            </div>
            <!--[List end]-->

            <div class="page">
                <c:if test="${ not empty pointList}">
					<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
				</c:if>
                <!--[Paging end]-->
                
			</div>
		</div>


	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!-- //footer -->

	</div> <!-- //warp -->
    	
</div> <!-- //index -->


	
	<%-- <div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
				<jsp:param value="${menuid}" name="menuid"/>
			</jsp:include>
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">
				<div class="Sub_body015 fr">고객센터 &gt; 칭찬합시다</div>
					<div class="clear"></div>
				<div>
				
				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/06customer/mr_title_customer09.gif" alt="칭찬합시다" />
				</div>
						<!--[Board Count]-->
						<div class="fb fl Board_count" style="margin-top:10px;">
								<c:if test='${paginationInfo.totalRecordCount > 0}'>
									총<span class="B_count"> ${paginationInfo.totalRecordCount} 건</span>
								</c:if>
						</div>			
						<!--[Board Count end]-->		
						
						<!--[Button]-->	
						<c:if test="${empty adminStaff}">
							<div class="fr div_margin6">
								<a href="javascript:board_QnaAdd();"><img src="${resourcePrefix}/images/common/mr_btn_write.gif" alt="글쓰기" /></a>
							</div>
							<div class="clear"></div>
						<!--[Button end]-->
						</c:if>
						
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
									<c:forEach var="qna" items="${pointList }" varStatus="status">
										<tr>
											<td align="center" class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
											<td align="center" class="txt_l">
												<c:forEach begin="0" end="${qna.depth }">&nbsp;&nbsp;</c:forEach>
													<c:if test="${qna.depth > 0 }">
														<img src="${resourcePrefix }/images/common/mr_ico_answer.gif" align="absmiddle" />
													</c:if>
													<a href="javascript:board_QnaView('${qna.no}');">
														<c:out value="${qna.subject}"/>&nbsp;
													</a>
											</td>
											<td align="center"><c:out value="${qna.writer}"/>&nbsp;</td>
											<td align="center"><c:out value="${qna.day}"/>&nbsp;</td>
											<td align="center" class="bg"><c:out value="${qna.cnt}"/>&nbsp;</td>
										</tr>
									</c:forEach>
									<c:if test="${ empty pointList}">
										<tr><td align="center" class="txt_pad" colspan="5">등록된 게시물이 없습니다.</td></tr>
									</c:if>
								</tbody>
	
							</table>
						</div>
						<!--[List end]-->
	
						<!--[Paging]-->
		
						<div id="paging" style="text-align:center; width:400px; padding-top:10px; margin:auto;">
							<c:if test="${ not empty pointList}">
								<ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fn_link_page"/>
							</c:if>
						</div>	
							
						<!--[Paging end]-->
	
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

</div> --%>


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
	document.getElementById("qnaForm").action = "<c:url value='/front/board/point.do'/>";
	document.getElementById("qnaForm").submit();
}

function board_QnaView(no){
	document.qnaForm.no.value = no;
	document.getElementById("qnaForm").action = "/front/board/board_PointView.do";
	document.getElementById("qnaForm").submit();
}

function board_QnaAdd(){
	document.getElementById("qnaForm").action = "<c:url value='/front/board/board_PointAdd.do'/>";
	document.getElementById("qnaForm").submit();
}

</script>
</body>
</html>
