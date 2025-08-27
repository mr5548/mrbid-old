<%
 /**
  * @File Name : board_ReqRegist_CU.jsp
  * @Description : 사용자_게시판_글등록_Req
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

<c:set var="menuid" value="006002" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>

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

			<form name="registForm" id="registForm" method="post">
			<input type="hidden" id="no" name="no" value="${reqView.no}"/>
			<!--[Body]-->
			<div class="fl Sub_body_cont">
			<div class="Sub_body015 fr">고객센터 &gt; 공동도급</div>
					<div class="clear"></div>
				<div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/06customer/mr_title_customer03.gif" alt="공동도급" />
				</div>
					<!--[List]-->
					<div class="clear div_margin6">
						<table width="100%" class="table02">
							<caption>
								게시판 글쓰기
							</caption>

							<tbody>
								<tr>
									<td class="tbg" width="20%">제목</td>
									<td class="thb">
										<span id="subject">
											<input name="subject" style="width:98%;" value="<c:out value='${reqView.subject }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb">
										<span id="writer">
<%-- 											<c:choose> --%>
<%-- 												<c:when test="${!empty reqView.no}"> --%>
<%-- 													<c:out value="${reqView.writer }"/> --%>
<%-- 												</c:when> --%>
<%-- 												<c:otherwise> --%>
<%-- 													<c:out value="${boardVO.writer}"/> --%>
<%-- 												</c:otherwise> --%>
<%-- 											</c:choose> --%>
											<c:if test="${empty reqView}">
												<input name="writer" style="width:30%" value="${adminStaff.name}" readonly="readonly"/>
											</c:if>
											<c:if test="${not empty reqView}">
											<input name="writer" style="width:30%" value="<c:out value='${reqView.writer }'/>"/>
											</c:if>
										</span>
									</td>
								</tr>
								<tr>
									<td colspan="2" class="thb">
										<!-- <div style="padding:10px 5px;"> -->
											<!-- <span id="content"> -->
												<textarea name="content" id="content">${reqView.content }</textarea>
												<%-- <textarea id="content" name="content" maxlength="10000" ><c:out value='${reqView.content }'/></textarea>
												&nbsp;<form:errors path="content" /> --%>
											<!-- </span> -->
										<!-- </div> -->
									</td>
								</tr>
								<!-- <tr>
									<td class="tbg">첨부파일1</td>
									<td class="thb">
										<input type="file" style="width:95%">
									</td>
								</tr>
								<tr>
									<td class="tbg">첨부파일2</td>
									<td class="thb">
										<input type="file" style="width:95%">
									</td>
								</tr>
								<tr>
									<td class="tbg">첨부파일3</td>
									<td class="thb">
										<input type="file" style="width:95%">
									</td>
								</tr> -->
<!-- 								<tr> -->
<!-- 									<td class="tbg">비밀번호</td> -->
<!-- 									<td class="thb"> -->
<%-- 										<input name="passwd" value="<c:out value='${reqView.passwd }'/>"/> --%>
<!-- 									</td> -->
<!-- 								</tr> -->
							</tbody>

						</table>
					</div>
					<!--[List end]-->

					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="javascript:board_ReqAdd();"><img src="${resourcePrefix}/images/common/mr_btn_writeok.gif" alt="등록" /></a>
						<a href="javascript:board_ReqList();"><img src="${resourcePrefix}/images/common/mr_btn_list2.gif" alt="목록" /></a>
					</div>
					<!--[Button end]-->
				</div>

			</div>
			<!--[Body end]-->
			<div class="clear"></div>
		</form>		
		</div>
		
		<div class="Sub_body02"></div>
		
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->


</div>

<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script type="text/javaScript" language="javascript" defer="defer">


$(document).ready( function(){
	/* alert(<c:out value = "${boardVO.no}"/>); */
});

// 본문 에디터 생성
ASM.comp.editor('#content');

//	$( '#editor1' ).ckeditor({
//		filebrowserUploadUrl : '/ckeditor/imageUpload.do'
//	});

function board_ReqList(){
	document.registForm.action = "/front/board/req.do";
   	document.registForm.submit();
}

function board_ReqAdd(){
	
// 		document.getElementById("registForm").onsubmit();
	
   		var add = document.getElementById("registForm");
	   	
   		add.content.value = $('#content').val();
   		
	   	if(add.subject.value==""){
	   		alert('제목을 입력해주세요.');
	   		add.subject.focus();
	   		return;
	   	}
	   	if(add.content.value==""){
	   		alert('내용을 입력해주세요.');
	   		add.content.focus();
	   		return;
	   	}
	   	if(add.passwd.value==""){
	   		alert('비밀번호를 입력해주세요.');
	   		add.passwd.focus();
	   		return;
	   	}
	   	
	   	if($("#no").val()==0){
	   		document.getElementById("registForm").action = "<c:url value='/front/board/board_ReqInsert.do'/>";	
	   		
	   	}else{
	   		document.getElementById("registForm").action = "<c:url value='/front/board/board_ReqUpdate.do'/>";
	   		/* alert("update"); */
	   	}
	   	
// 	   	document.getElementById("registForm").action = "<c:url value='/front/board/board_ReqInsert.do'/>";
	   	document.registForm.submit();
	   	
	   	
}


</script>


</body>
</html>