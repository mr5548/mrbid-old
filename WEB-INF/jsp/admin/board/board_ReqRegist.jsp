<%
 /**
  * @File Name : board_ReqRegist.jsp
  * @Description : 관리자_게시판_REQ_글등록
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
			
			
			<!--[body]-->
			<div class="body">
				
			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

				<!--[Content area]-->
				<div class="cont_box">

			<form name="registForm" id="registForm" method="post" enctype="multipart/form-data">
			<input type="hidden"  id="no" name="no" value="${reqView.no}"/>
					<!--[Table content area]-->
					<div class="table_box">

						<table width="100%" class="table06">
							<caption>
								공동도급요청 글쓰기
							</caption>

							<tbody>
							<%-- <c:forEach var="boardVO" items="${reqView }" varStatus="status"> --%>
								<tr>
									<td class="tbg" width="20%">제목</td>
									<td class="thb">
										<span id="subject">
											<input type="text" name="subject" style="width:80%;" maxlength="50" value="<c:out value='${reqView.subject }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb">
										<span id="wirter">
											<c:choose>
												<c:when test="${search.mode eq 'U'}">
													<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${reqView.writer }'/>"/>
												</c:when>
												<c:otherwise>
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${adminStaff.name }'/>"/>--%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="${empty reqView.writer ? adminStaff.name:reqView.writer}"/>	
												</c:otherwise>
											</c:choose>
									
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">발주처</td>
									<td class="thb">
										<webcmm:combo items="${organList }" type="select" name="organCd" selected="${reqView.organCd }" />
									</td>
								</tr>
								<tr>
									<td colspan="2" class="thb">
										<textarea name="content" id="content">${reqView.content }</textarea> 									

<!--	<div style="padding:10px 5px;"> -->
<!-- 											<span id="content"> -->
												<%-- <input type="text" style="width:570px ;height:180px; line-height:30px;" <c:out value='${reqView.content }'/>"/> --%>
												<!-- <textarea id="content" name="content" class="textarea" cols="75" rows="14"  style="width:550px; height:400px"></textarea> -->
												<%-- <form:textarea path="content" cssClass="txt"  maxlength="10000" style="width:550px; height:400px"> --%>
<!-- 												<textarea id="content" name="content" maxlength="10000" rows="40" cols="150" style="overflow: hidden;"> -->
<%-- 												<c:out value='${reqView.content }'/> --%>
<!-- 												</textarea> -->
<%-- 												&nbsp;<form:errors path="content" /> --%>
												<%-- <textarea id="content" name="content" value="<c:out value='${reqView.content }'/>"></textarea> --%>
<!-- 											</span> -->
<!-- 										</div> -->
										
									</td>
								</tr>
								<%-- <c:out value="${reqView.no }"/> --%>
								<%-- <c:if test="${reqView == null}"> --%>
<!-- 								<tr> -->
<!-- 									<td class="tbg">비밀번호</td> -->
<!-- 									<td class="thb"> -->
<!-- 										<span id="passwd"> -->
<%-- 											<input name="passwd" maxlength="12" value="<c:out value='${reqView.passwd }'/>"/> --%>
<!-- 										</span> -->
<!-- 									</td> -->
<!-- 								</tr> -->
								<%-- </c:if> --%>
								<%-- </c:forEach> --%>
								<tr>
									<td class="tbg" width="20%">첨부파일</td>
									<td class="thb">
										<div id="fileContainer">
											<c:if test="${!empty reqView.filename0}">
												<div class="file">
													<c:set var="fileName" value="${fn:split(reqView.filename0,'|')}"/>${fileName[1]}
										            삭제 : <input type="checkbox" name="deleteFile" value="${fileName[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename0" value="${notiView.filename0}"/>
												</div>
											</c:if>
											<c:if test="${!empty reqView.filename1}">
												<div class="file">
													<c:set var="fileName1" value="${fn:split(reqView.filename1,'|')}"/>${fileName1[1]}
										            삭제 : <input type="checkbox" name="deleteFile1" value="${fileName1[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename1" value="${reqView.filename1}"/>
												</div>
											</c:if>
											<c:if test="${!empty reqView.filename2}">
												<div class="file">
													<c:set var="fileName2" value="${fn:split(reqView.filename2,'|')}"/>${fileName2[1]}
										            삭제 : <input type="checkbox" name="deleteFile2" value="${fileName2[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename2" value="${reqView.filename2}"/>
												</div>
											</c:if>
											<c:if test="${!empty reqView.filename3}">
												<div class="file">
													<c:set var="fileName3" value="${fn:split(reqView.filename3,'|')}"/>${fileName3[1]}
										            삭제 : <input type="checkbox" name="deleteFile3" value="${fileName3[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename3" value="${reqView.filename3}"/>
												</div>
											</c:if>
										</div>
										<ul>
											<li id="deleteFile_li">
												<input type="file" name="files0" style="width:300px;height:23px" />
											</li>
											<li id="deleteFile1_li">
												<input type="file" name="files1" style="width:300px;height:23px" />
											</li>
											<li id="deleteFile2_li">
												<input type="file" name="files2" style="width:300px;height:23px" />
											</li>
											<li id="deleteFile3_li">
												<input type="file" name="files3" style="width:300px;height:23px" />
											</li>
										</ul>
									</td>
								</tr>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->
			</form>

					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="javascript:board_ReqAdd()" class="btn27 btnBase27"><span><c:if test="${not empty reqView}">수정</c:if><c:if test="${empty reqView}">등록</c:if></span></a>
						<a href="javascript:board_ReqList()" class="btn27 btnGray27"><span>목록</span></a>
					</div>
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

function board_ReqList(){
	document.registForm.action = "/admin/board/req.do";
   	document.registForm.submit();
}

function board_ReqAdd(){
	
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
	   	/*
	   	if(add.passwd.value==""){
	   		alert('비밀번호를 입력해주세요.');
	   		add.passwd.focus();
	   		return;
	   	}*/
	   	
	   	<c:if test="${empty reqView}">document.registForm.action = "/admin/board/board_ReqInsert.do";</c:if>
	   	<c:if test="${not empty reqView}">document.registForm.action = "/admin/board/board_ReqUpdate.do";</c:if>

	   	document.registForm.submit();
 	
	   	
}


</script>
</body>
</html>