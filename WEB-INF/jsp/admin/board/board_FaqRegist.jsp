<%
 /**
  * @File Name : board_FaqRegist.jsp
  * @Description : 관리자_게시판_FAQ_글등록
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

	<tr id="mainMenu">
		<td class="lay_td02" valign="top">
			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			<!--[Left End]-->
		</td>

		<td class="lay_td03" valign="top">
			
			<form name="registForm" id="registForm" method="post">
				<input type="hidden" id="no" name="no" value="${faqView.no}"/>
				<input type="hidden" id="id" name="id" value="${staffList.idNum }"/>
				<input type="hidden" id="mode" value="${search.mode }"/>
				<input type="hidden" id="idx" name="idx" value="${staffList.idx }"/>
				<input type="hidden" id="name" name="name" value="${staffList.name }"/>
				<input type="hidden" id="idNum" name="idNum" value="${staffList.idNum }"/>
			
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

						<table width="100%" class="table06">
							<caption>
								FAQ 글쓰기
							</caption>

							<tbody>
							<%-- <c:forEach var="boardVO" items="${faqView }" varStatus="status"> --%>
								<tr>
									<td class="tbg" width="20%">제목</td>
									<td class="thb">
										<span id="subject">
											<input name="subject" style="width:80%;" maxlength="50" value="<c:out value='${faqView.subject }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb">
										<span id="writer">
											<c:choose>
												<c:when test="${search.mode eq 'U'}">
													<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${faqView.writer }'/>"/>
												</c:when>
												<c:when test="${search.mode eq 'R'}">
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${staffList.name }'/>"/> --%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="<c:out value='${staffList.name }' />"/>	
												</c:when>
												<c:otherwise>
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${staffList.name }' />"/>--%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="${empty faqView.writer ? staffList.name:faqView.writer}"/>												
												</c:otherwise>
											</c:choose>
										</span>
									</td>
								</tr>
								<tr>
									<td colspan="2" class="thb">
										<textarea name="content" id="content">${faqView.content }</textarea> 									

<!--	<div style="padding:10px 5px;"> -->
<!-- 											<span id="content"> -->
												<%-- <input type="text" style="width:570px ;height:180px; line-height:30px;" <c:out value='${faqView.content }'/>"/> --%>
												<!-- <textarea id="content" name="content" class="textarea" cols="75" rows="14"  style="width:550px; height:400px"></textarea> -->
												<%-- <form:textarea path="content" cssClass="txt"  maxlength="10000" style="width:550px; height:400px"> --%>
<!-- 												<textarea id="content" name="content" maxlength="10000" rows="40" cols="150" style="overflow: hidden;"> -->
<%-- 												<c:out value='${faqView.content }'/> --%>
<!-- 												</textarea> -->
<%-- 												&nbsp;<form:errors path="content" /> --%>
												<%-- <textarea id="content" name="content" value="<c:out value='${faqView.content }'/>"></textarea> --%>
<!-- 											</span> -->
<!-- 										</div> -->
										
									</td>
								</tr>
								<%-- <c:out value="${faqView.no }"/> --%>
								<%-- <c:if test="${faqView == null}"> --%>
<!-- 								<tr> -->
<!-- 									<td class="tbg">비밀번호</td> -->
<!-- 									<td class="thb"> -->
<!-- 										<span id="passwd"> -->
<%-- 											<input name="passwd" maxlength="12" value="<c:out value='${faqView.passwd }'/>"/> --%>
<!-- 										</span> -->
<!-- 									</td> -->
<!-- 								</tr> -->
								<%-- </c:if> --%>
								<%-- </c:forEach> --%>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->

					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="javascript:board_FaqAdd()" class="btn27 btnBase27"><span>등록</span></a>
						<a href="javascript:board_FaqList()" class="btn27 btnGray27"><span>목록</span></a>
					</div>
					<!--[Button end]-->


				</div>
				<!--[Content area end]-->

			</div>
			<!--[body End]-->
			</form>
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

$(document).ready( function(){
	/* alert(<c:out value = "${boardVO.no}"/>); */
});

//본문 에디터 생성
ASM.comp.editor('#content');

//	$( '#editor1' ).ckeditor({
//		filebrowserUploadUrl : '/ckeditor/imageUpload.do'
//	});

function board_FaqList(){
	document.registForm.action = "/admin/board/faq.do";
   	document.registForm.submit();
}

function board_FaqAdd(){
	
		/* document.getElementById("registForm").onsubmit(); */
	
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
// 	   	if(add.passwd.value==""){
// 	   		alert('비밀번호를 입력해주세요.');
// 	   		add.passwd.focus();
// 	   		return;
// 	   	}
	   	
	   	if($("#no").val()==0){
	   		document.registForm.action = "/admin/board/board_FaqInsert.do";	
	   		
	   	}else{
	   		document.registForm.action = "/admin/board/board_FaqUpdate.do";
	   		/* alert("update"); */
	   	}
	   	
// 	   	document.getElementById("registForm").action = "<c:url value='/admin/board/board_FaqInsert.do'/>";
	   	document.registForm.submit();
}


</script>

</body>
</html>