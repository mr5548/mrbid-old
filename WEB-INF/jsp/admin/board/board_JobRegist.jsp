<%
 /**
  * @File Name : board_NotiRegist.jsp
  * @Description : 관리자_게시판_NOTI_글등록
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
			
			<form name="registForm" id="registForm" method="post" enctype="multipart/form-data">
				<input type="hidden" id="no" name="no" value="${notiView.no}"/>
				<input type="hidden" id="mode" value="${search.mode }"/>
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
								공지사항 글쓰기
							</caption>

							<tbody>
							<%-- <c:forEach var="boardVO" items="${notiView }" varStatus="status"> --%>
								<tr>
									<td class="tbg" width="20%">제목</td>
									<td class="thb">
										<span id="subject">
											<input name="subject" type="text" style="width:80%;" maxlength="50" value="<c:out value='${notiView.subject }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb">
										<span id="wirter">
											<c:choose>
												<c:when test="${search.mode eq 'U'}">
													<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${notiView.writer }'/>"/>
												</c:when>
												<c:when test="${search.mode eq 'R'}">
													<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${notiView.writer}'/>"/>	
												</c:when>
												<c:otherwise>
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${adminStaff.name }' />"/>--%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="${empty notiView.writer ? adminStaff.name:notiView.writer}"/>												
												</c:otherwise>
											</c:choose>
									
										</span>
									</td>
								</tr>
								<tr>
									<td colspan="2" class="thb"> 
										<textarea name="content" id="content">${notiView.content }</textarea>								

<!--	<div style="padding:10px 5px;"> -->
<!-- 											<span id="content"> -->
												<%-- <input type="text" style="width:570px ;height:180px; line-height:30px;" <c:out value='${notiView.content }'/>"/> --%>
												<!-- <textarea id="content" name="content" class="textarea" cols="75" rows="14"  style="width:550px; height:400px"></textarea> -->
												<%-- <form:textarea path="content" cssClass="txt"  maxlength="10000" style="width:550px; height:400px"> --%>
<!-- 												<textarea id="content" name="content" maxlength="10000" rows="40" cols="150" style="overflow: hidden;"> -->
<%-- 												<c:out value='${notiView.content }'/> --%>
<!-- 												</textarea> -->
<%-- 												&nbsp;<form:errors path="content" /> --%>
												<%-- <textarea id="content" name="content" value="<c:out value='${notiView.content }'/>"></textarea> --%>
<!-- 											</span> -->
<!-- 										</div> -->
										
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">첨부파일</td>
									<td class="thb">
										<div id="fileContainer">
											<c:if test="${!empty notiView.filename0}">
												<div class="file">
													<c:set var="fileName" value="${fn:split(notiView.filename0,'|')}"/>${fileName[1]}
										            삭제 : <input type="checkbox" name="deleteFile" value="${fileName[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename0" value="${notiView.filename0}"/>
												</div>
											</c:if>
											<c:if test="${!empty notiView.filename1}">
												<div class="file">
													<c:set var="fileName1" value="${fn:split(notiView.filename1,'|')}"/>${fileName1[1]}
										            삭제 : <input type="checkbox" name="deleteFile1" value="${fileName1[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename1" value="${notiView.filename1}"/>
												</div>
											</c:if>
											<c:if test="${!empty notiView.filename2}">
												<div class="file">
													<c:set var="fileName2" value="${fn:split(notiView.filename2,'|')}"/>${fileName2[1]}
										            삭제 : <input type="checkbox" name="deleteFile2" value="${fileName2[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename2" value="${notiView.filename2}"/>
												</div>
											</c:if>
											<c:if test="${!empty notiView.filename3}">
												<div class="file">
													<c:set var="fileName3" value="${fn:split(notiView.filename3,'|')}"/>${fileName3[1]}
										            삭제 : <input type="checkbox" name="deleteFile3" value="${fileName3[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename3" value="${notiView.filename3}"/>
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
								<%-- <c:out value="${notiView.no }"/> --%>
								<%-- <c:if test="${notiView == null}"> --%>
<!-- 								<tr> -->
<!-- 									<td class="tbg">비밀번호</td> -->
<!-- 									<td class="thb"> -->
<!-- 										<span id="passwd"> -->
<%-- 											<input name="passwd" maxlength="12" value="<c:out value='${notiView.passwd }'/>"/> --%>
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
						<a href="javascript:board_NotiAdd()" class="btn27 btnBase27"><span>등록</span></a>
						<a href="javascript:board_NotiList()" class="btn27 btnGray27"><span>목록</span></a>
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
	if("${notiView.filename0}"!=""){
		$("#deleteFile_li").hide();
	}
	if("${notiView.filename1}"!=""){
		$("#deleteFile1_li").hide();
	}
	if("${notiView.filename2}"!=""){
		$("#deleteFile2_li").hide();
	}
	if("${notiView.filename3}"!=""){
		$("#deleteFile3_li").hide();
	}
	/* alert(<c:out value = "${boardVO.no}"/>); */
	// 파일 삭제 버튼 바인딩
	$('.btn_del_file').bind('click', function(e) {
		var id = $(this).attr("name");
		if($(this).prop("checked")) $("#"+id+"_li").show();
		else $("#"+id+"_li").hide();
	});
	
});

//본문 에디터 생성
ASM.comp.editor('#content');

//	$( '#editor1' ).ckeditor({
//		filebrowserUploadUrl : '/ckeditor/imageUpload.do'
//	});

function board_NotiList(){
	document.registForm.action = "/admin/board/job.do";
   	document.registForm.submit();
}

function board_NotiAdd(){
	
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
	   		document.registForm.action = "/admin/board/board_JobInsert.do";	
	   		
	   	}else{
	   		document.registForm.action = "/admin/board/board_JobUpdate.do";
	   		/* alert("update"); */
	   	}
	   	
// 	   	document.getElementById("registForm").action = "<c:url value='/admin/board/board_NotiInsert.do'/>";
	   	document.registForm.submit();
}


</script>

</body>
</html>