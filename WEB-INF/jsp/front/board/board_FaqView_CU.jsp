<%
 /**
  * @File Name : board_FaqView.CU.jsp
  * @Description : 사용자_게시판_FAQ_상세보기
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;FAQ</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box">
					<!--[List]-->
					<div class="clear div_margin6">
						<table width="100%" class="table02 tb_02">
							<caption>게시판 상세화면</caption>

							<tbody>
								<tr>
									<th>제목</th>
									<td colspan="5" class="fb thb">
										<c:out value="${faqView.subject }"/>
									</td>
								</tr>
								<tr>
									<th>작성자</th>
									<td><c:out value="${faqView.writer }"/></td>
									<th>작성일</th>
									<td><c:out value="${faqView.day }"/></td>
									<th>조회수</th>
									<td class="thb"><c:out value="${faqView.cnt }"/></td>
								</tr>
								<tr>
									<td colspan="6" class="tb_cont">
										<div id="txtContent"><c:out value='${faqView.content }' escapeXml="false"/></div>
									</td>
								</tr>
							</tbody>

						</table>
					</div>
					<!--[List end]-->
					
					
					<!--[Button]-->
					<div class="btn_list">
						<a href="/front/board/faq.do" class="btn_go_faq_list">목록</a>
					</div>
					<!--[Button end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div>

</div>

<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="no" value="${searchMap.no}"/>
	<input type="hidden" name="pageIndex" value="${searchMap.pageIndex}"/>
	<input type="hidden" name="searchCondition" value="${searchMap.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchMap.searchKeyword}" />
</form>

<script type="text/javaScript" language="javascript" defer="defer">
$(document).ready( function() {
	// 목록 버튼 클릭 바인딩
	$('.btn_go_faq_list').bind('click', function(e) {
		e.preventDefault();
		
		$('#detailForm').prop('action', this.href);
		$('#detailForm').submit();
	});
	
});

// //리스트로 가기
// function board_FaqList(){
// 	document.getElementById("detailForm").action = "<c:url value='/front/board/faq.do'/>";
//    	document.getElementById("detailForm").submit();
// }

function board_FaqDelete(no){
	if(confirm("정말 삭제하시겠습니까?")){
		document.getElementById("detailForm").no.value = no;
		document.getElementById("detailForm").action = "<c:url value='/front/board/board_FaqDelete.do'/>";
		document.getElementById("detailForm").submit();
	}
}

</script>

</body>
</html>