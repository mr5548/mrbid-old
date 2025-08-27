<%
 /**
  * @File Name : board_JobView.CU.jsp
  * @Description : 사용자_게시판_채용공고_상세보기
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
					<!--[Button]-->
					<div class="fr div_margin6">
						<a href="/front/board/job.do" class="btn_go_noti_list"><img src="${resourcePrefix}/images/common/mr_btn_list.gif" alt="목록" /></a>
					</div>
					<!--[Button end]-->

					<!--[List]-->
					<div class="clear div_margin6">
						<table width="100%" class="table02">
							<caption>
								게시판 상세화면
							</caption>

							<tbody>
								<tr>
									<td class="tbg">제목</td>
									<td colspan="5" class="fb thb">
										<c:out value="${notiView.subject }"/>
									</td>
								</tr>
								<tr>
									<td class="tbg">작성자</td>
									<td><c:out value="${notiView.writer }"/></td>
									<td class="tbg">작성일</td>
									<td><c:out value="${notiView.day }"/></td>
									<td class="tbg">조회수</td>
									<td class="thb"><c:out value="${notiView.cnt }"/></td>
								</tr>
								<c:if test="${not empty notiView.filename0}">
								<tr>
									<td class="tbg">첨부파일</td>
									<td colspan="5" class="thb">
										<c:set var="fileName" value="${fn:split(notiView.filename0,'|')}"/>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName[0]}&originFileName=${fileName[1]}">${fileName[1]}</a></div>
                                    </td>
								</tr> 
								</c:if>
								<tr>
									<td colspan="6" class="thb">
										<div id="txtContent">${fn:replace(notiView.content,'\\','')}</div>
									</td>
								</tr>
							</tbody>

						</table>
					</div>
					<!--[List end]-->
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

<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="no" value="${searchMap.no}"/>
	<input type="hidden" name="pageIndex" value="${searchMap.pageIndex}" default="1" />
	<input type="hidden" name="searchCondition" value="${searchMap.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchMap.searchKeyword}" />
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
	
	// 목록 버튼 클릭 바인딩
	$('.btn_go_noti_list').bind('click', function(e) {
		e.preventDefault();
		
		$('#detailForm').prop('action', this.href);
		$('#detailForm').submit();
	});
});

function board_NotiDelete(no){
	if(confirm("정말 삭제하시겠습니까?")){
		document.getElementById("detailForm").no.value = no;
		document.getElementById("detailForm").action = "<c:url value='/front/board/board_JobDelete.do'/>";
		document.getElementById("detailForm").submit();
	}
}

</script>

</body>
</html>