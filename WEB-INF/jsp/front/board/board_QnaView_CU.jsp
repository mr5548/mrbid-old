<%
 /**
  * @File Name : board_QnaView.CU.jsp
  * @Description : 사용자_게시판_Qna_상세보기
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
				<%-- <div class="Sub_body015 fr">고객센터 &gt; Q&A</div>
					<div class="clear"></div>
				<div>
				
				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/06customer/mr_title_customer05.gif" alt="Q&A" />
				</div> --%>
					<%-- <!--[Button]-->
					<div class="fr div_margin6">
						<c:if test="${empty adminStaff}">
						<a href="javascript:board_QnaAddReply('${qnaView.no }');"><img src="${resourcePrefix}/images/common/mr_btn_replay.gif" alt="답글달기" /></a>
						</c:if>
						<a href="javascript:board_QnaList();"><img src="${resourcePrefix}/images/common/mr_btn_list.gif" alt="목록" /></a>
						
						<!-- 수정 삭제 권한은 글쓴이 본인만 할 수 있다. -->
						<c:if test="${frontUser.mpId eq qnaView.id && empty adminStaff}">
							<a href="javascript:board_QnaUpdateView('${qnaView.no }');"><img src="${resourcePrefix}/images/common/mr_btn_modify.gif" alt="수정" /></a></a>
							<a href="javascript:board_QnaDelete(${qnaView.no });"><img src="${resourcePrefix}/images/common/mr_btn_delete.gif" alt="삭제" /></a>
						</c:if>
					</div>
					<!--[Button end]--> --%>

					<!--[List]-->
					<div class="clear div_margin6">
						<table width="100%" class="table02 tb_02">
							<caption>게시판 상세화면</caption>

							<tbody>
								<tr>
									<!-- <td class="tbg">제목</td> -->
									<th>제목</th>
									<td colspan="5" class="fb thb">
										<c:out value="${qnaView.subject }"/>
									</td>
								</tr>
								<tr>
									<!-- <td class="tbg">작성자</td> -->
									<th>작성자</th>
									<td><c:out value="${qnaView.writer }"/></td>
									<!-- <td class="tbg">작성일</td> -->
									<th>작성일</th>
									<td><c:out value="${qnaView.day }"/></td>
									<!-- <td class="tbg">조회수</td> -->
									<th>조회수</th>
									<td class="thb"><c:out value="${qnaView.cnt }"/></td>
								</tr>
								<c:if test="${!empty qnaView.filename0 or !empty qnaView.filename1 or !empty qnaView.filename2 or !empty qnaView.filename3}">
								<tr>
									<td class="tbg">첨부파일</td>
									<td colspan="5" class="thb">
										<c:set var="fileName" value="${fn:split(qnaView.filename0,'|')}"/>
										<c:set var="fileName1" value="${fn:split(qnaView.filename1,'|')}"/>
										<c:set var="fileName2" value="${fn:split(qnaView.filename2,'|')}"/>
										<c:set var="fileName3" value="${fn:split(qnaView.filename3,'|')}"/>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName[0]}&originFileName=${fileName[1]}">${fileName[1]}</a></div>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName1[0]}&originFileName=${fileName1[1]}">${fileName1[1]}</a></div>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName2[0]}&originFileName=${fileName2[1]}">${fileName2[1]}</a></div>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName3[0]}&originFileName=${fileName3[1]}">${fileName3[1]}</a></div>
                                    </td>
								</tr> 
								</c:if>
								<tr>
									<td colspan="6" class="tb_cont">
										<div id="txtContent"><c:out value='${qnaView.content }' escapeXml="false"/></div>
									</td>
								</tr>
							</tbody>

						</table>
					</div>
					<!--[List end]-->
					
					<!--[Button]-->
					<!-- <div class="fr div_margin6"> -->
					 <div class="btn_list">
						<c:if test="${empty adminStaff}">
						<a href="javascript:board_QnaAddReply('${qnaView.no }');">답글달기</a>
						</c:if>
						<a class="btn_go_noti_list" href="javascript:board_QnaList();">목록</a>
						
						<!-- 수정 삭제 권한은 글쓴이 본인만 할 수 있다. -->
						<c:if test="${frontUser.mpId eq qnaView.id && empty adminStaff}">
							<a href="javascript:board_QnaUpdateView('${qnaView.no }');">수정</a></a>
							<a href="javascript:board_QnaDelete(${qnaView.no });">삭제</a>
						</c:if>
					</div>
					<!--[Button end]-->

					<!--[Button]-->
					<!-- <div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="#"><img src="/front/images/common/mr_btn_pre.gif" alt="이전글" /></a>
						<a href="#"><img src="/front/images/common/mr_btn_next.gif" alt="다음글" /></a>
					</div> -->
					<!--[Button end]-->
				<!-- </div> -->
			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div>
		<div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->
	
</div>

<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="pageIndex" value="${searchMap.pageIndex}" default="1" />
	<input type="hidden" name="searchCondition" value="${searchMap.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchMap.searchKeyword}" />
	<input type="hidden" name="seq" value="${searchMap.seq }"/>
	<input type="hidden" name="no" value="${qnaView.no}"/>
	<input type="hidden" name="pno" value="${qnaView.pno}"/>
	<input type="hidden" name="mode" id="mode"/>
</form>

<script type="text/javaScript" language="javascript" defer="defer">
$(document).ready( function() {
	//파일명 클릭 바인딩
	$('.file_download').bind('click', function(e) {
		e.preventDefault();

		var data = $(this).attr('asm-data');
		var fileName = ASM.getParameter('fileName', data);
		var originFileName = ASM.getParameter('originFileName', data);
		
 		//파일다운로드
  		ASM.send('/front/board/download.do?fileName=' +fileName + "&originFileName="+originFileName, 'post');
	});

});

//리스트로 가기
function board_QnaList(){
	document.getElementById("detailForm").action = "<c:url value='/front/board/qna.do'/>";
   	document.getElementById("detailForm").submit();
}

function board_QnaDelete(no){
	if(confirm("정말 삭제하시겠습니까?")){
		document.getElementById("detailForm").no.value = no;
		document.getElementById("detailForm").action = "<c:url value='/front/board/board_QnaDelete.do'/>";
		document.getElementById("detailForm").submit();
	}
}

function board_QnaUpdateView(no){
	//document.detailForm.id.value = id;
	document.detailForm.no.value = no;
	document.detailForm.mode.value = 'U';
	document.detailForm.action = "<c:url value='/front/board/board_QnaUpdateView.do'/>";
	document.detailForm.submit();
	
}

function board_QnaAddReply(no){
	//document.detailForm.id.value = id;
	document.detailForm.no.value = no;
	document.detailForm.mode.value = 'R';
	document.detailForm.action = "<c:url value='/front/board/board_QnaUpdateView.do'/>";
	document.detailForm.submit();
	
}

</script>

</body>
</html>