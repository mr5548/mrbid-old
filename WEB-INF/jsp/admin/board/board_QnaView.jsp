<%
 /**
  * @File Name : board_QnaView.jsp
  * @Description : 관리자_게시판_QNA_상세보기
  * 관리자는 모든 글에 권한을 가진다.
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
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="javascript:board_QnaAddReply('${qnaView.no }')" class="btn27 btnGray27"><span>답글달기</span></a>
							<%-- <c:if test="${adminStaff.idNum eq qnaView.idNum }"> --%>
							<!-- 관리자는 모든 글에 권한을 가진다.  -->
								<a href="javascript:board_QnaUpdateView('${qnaView.no }')" class="btn27 btnGray27"><span>수정</span></a>
								<a href="javascript:board_QnaDelete('${qnaView.no }')" class="btn27 btnGray27"><span>삭제</span></a>
							<%-- </c:if> --%>
<!-- 							<a href="javascript:board_QnaList()" class="btn27 btnGray27"><span>목록</span></a> -->
							<a href="/admin/board/qna.do" class="btn27 btnGray27 btn_go_qna_list"><span>목록</span></a>
						</div>
						<div class="clear"></div>
						
						<table width="100%" class="table06">
							<caption>
								게시판 글쓰기
							</caption>

							<tbody>
								<tr>
									<td class="tbg">제목</td>
									<td colspan="5" class="thb">
										<c:out value="${qnaView.subject }"/>
									</td>
								</tr>
								<tr>
									<td class="tbg">작성자</td>
									<td><c:out value="${qnaView.writer }"/></td>
									<td class="tbg">작성일</td>
									<td><c:out value="${qnaView.day }"/></td>
									<td class="tbg">조회수</td>
									<td class="thb"><c:out value="${qnaView.cnt }" default="0"/></td>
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
									<td colspan="6" class="thb">
									<div id="txtContent"><c:out value='${qnaView.content }' escapeXml="false"/></div>
									</td>
								</tr>
							</tbody>
						
						</table>

					</div>
					<!--[Table content area end]-->

					<!--[Button]-->
					<!-- <div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="#" class="btn27 btnBase27"><span>이전글</span></a>
						<a href="#" class="btn27 btnBase27"><span>다음글</span></a>
					</div> -->
					<!--[Button end]-->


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
		<input type="hidden" name="no" value="${searchMap.no}"/>
		<input type="hidden" name="seq" value="${seatchMap.seq }"/>
		<input type="hidden" name="pageIndex" value="${searchMap.pageIndex}"/>
		<input type="hidden" name="searchCondition" value="${searchMap.searchCondition}" />
		<input type="hidden" name="searchKeyword" value="${searchMap.searchKeyword}" />
		<%--<input type="text" name="action" value="${searchMap.action}" />--%>
		<input type="hidden" name="search_my_check" value="${searchMap.search_my_check}" />
		<input type="hidden" name="mode" id="mode"/>
		<input type="hidden" name="idx" id="idx" value="${staffList.idx }"/>
		<input type="hidden" name="idNum" id="idNum" value="${staffList.idNum }"/>
</form>


<script type="text/javaScript" language="javascript" defer="defer">

$(document).ready( function() {
	// 목록 버튼 클릭 바인딩
	$('.btn_go_qna_list').bind('click', function(e) {
		e.preventDefault();
		
		$('#detailForm').prop('action', this.href);
		$('#detailForm').submit();
	});
	
	//파일명 클릭 바인딩
	$('.file_download').bind('click', function(e) {
		e.preventDefault();

		var data = $(this).attr('asm-data');
		var fileName = ASM.getParameter('fileName', data);
		var originFileName = ASM.getParameter('originFileName', data);
		
 		//파일다운로드
  		ASM.send('/admin/board/download.do?fileName=' +fileName + "&originFileName="+originFileName, 'post');
	});

});



function board_QnaDelete(no){
	if(confirm("정말 삭제하시겠습니까?")){
		document.detailForm.no.value = no;
		//document.detailForm.idNum.value = idNum;
		//document.detailForm.idx.value = idx;
		document.detailForm.action = "/admin/board/board_QnaDelete.do";
		document.detailForm.submit();
	}
}

function board_QnaUpdateView(no){
	//document.detailForm.idx.value = idx;
	//document.detailForm.idNum.value = idNum;
	document.detailForm.no.value = no;
	document.detailForm.mode.value = 'U';
	document.detailForm.action = "/admin/board/board_QnaUpdateView.do";
	document.detailForm.submit();
	
}

function board_QnaAddReply(no){
	//document.detailForm.idx.value = idx;
	//document.detailForm.idNum.value = idNum;
	document.detailForm.no.value = no;
	document.detailForm.mode.value = 'R';
	document.detailForm.action = "/admin/board/board_QnaUpdateView.do";
	document.detailForm.submit();
	
}



</script>

</body>
</html>