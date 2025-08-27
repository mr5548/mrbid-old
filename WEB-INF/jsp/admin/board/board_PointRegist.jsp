<%
 /**
  * @Description : 관리자_게시판_칭찬합시다_글등록
  * @Modification Information
  * @since 2015.11.02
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
			<input type="hidden" id="no" name="no" value="${pointView.no}"/>
			<input type="hidden" id="pno" name="pno" value="${pointView.no}"/>
			<input type="hidden" id="seq" name="seq" value="${pointView.seq }"/>
			<input type="hidden" id="mode" value="${search.mode }"/>
			<input type="hidden" id="id" name="id" value="${pointView.id }"/>
			<input type="hidden" name="replayDate" value="${pointView.day}"/>
			<input type="hidden" name="search_my_check" value="${search.search_my_check }"/>
			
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
								칭찬합시다 글쓰기
							</caption>

							<tbody>
							<%-- <c:forEach var="boardVO" items="${pointView }" varStatus="status"> --%>
								<tr>
									<td class="tbg" width="20%">제목</td>
									<td class="thb">
										<span id="subject">
											<c:choose>
												<c:when test="${search.mode eq 'U'}">
													<input type="text" name="subject" style="width:80%;" maxlength="50" value="<c:out value='${pointView.subject }'/>"/>
												</c:when>
												<c:otherwise>
													<input type="text" name="subject" style="width:80%;" maxlength="50" value=""/>												
												</c:otherwise>
											</c:choose>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb">
										<span id="writer">
											<c:choose>
												<c:when test="${search.mode eq 'U'}">
													<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${pointView.writer }'/>"/>
												</c:when>
												<c:when test="${search.mode eq 'R'}">
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${adminStaff.name }'/>"/>--%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="<c:out value='${adminStaff.name }'/>"/>	
												</c:when>
												<c:otherwise>
												<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${adminStaff.name }' />"/> --%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="${empty pointView.writer ? adminStaff.name:pointView.writer}"/>												
												</c:otherwise>
											</c:choose>
										</span>
									</td>
								</tr>
								<tr>
									<td colspan="2" class="thb">
									<c:choose>
										<c:when test="${search.mode eq 'U'}">
											<textarea name="content" id="content">${pointView.content }</textarea>
										</c:when>
										<c:otherwise>
											<textarea name="content" id="content"></textarea>								
										</c:otherwise>
									</c:choose>
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">첨부파일</td>
									<td class="thb">
										<div id="fileContainer">
											<c:if test="${!empty pointView.filename0}">
												<div class="file">
													<c:set var="fileName" value="${fn:split(pointView.filename0,'|')}"/>${fileName[1]}
										            삭제 : <input type="checkbox" name="deleteFile" value="${fileName[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename0" value="${pointView.filename0}"/>
												</div>
											</c:if>
											<c:if test="${!empty pointView.filename1}">
												<div class="file">
													<c:set var="fileName1" value="${fn:split(pointView.filename1,'|')}"/>${fileName1[1]}
										            삭제 : <input type="checkbox" name="deleteFile1" value="${fileName1[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename1" value="${pointView.filename1}"/>
												</div>
											</c:if>
											<c:if test="${!empty pointView.filename2}">
												<div class="file">
													<c:set var="fileName2" value="${fn:split(pointView.filename2,'|')}"/>${fileName2[1]}
										            삭제 : <input type="checkbox" name="deleteFile2" value="${fileName2[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename2" value="${pointView.filename2}"/>
												</div>
											</c:if>
											<c:if test="${!empty pointView.filename3}">
												<div class="file">
													<c:set var="fileName3" value="${fn:split(pointView.filename3,'|')}"/>${fileName3[1]}
										            삭제 : <input type="checkbox" name="deleteFile3" value="${fileName3[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename3" value="${pointView.filename3}"/>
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

					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						
						<!-- 포인트관련 작업 시작 -->
						<%--
						<c:if test="${not empty pointView.no && pointView.depth eq '0' }" >							
						<div style="float:left;width:120px;">
							<iframe src="http://www.mrbid1.com/point/board_reply_point?lid=${pointView.id}&no=${pointView.no}&reply_regdate=${pointView.day}" frameborder='no' scrolling='yes' marginwidth='0' marginheight='0' width='120' height='25'></iframe>
						</div>  
						</c:if>
						 --%>
						<!-- 포인트관련 작업 끝 -->
						<%-- <c:if test="${not empty pointView.no && pointView.depth eq '0' }" > --%>	
						<c:if test="${not empty pointView.no}" >			
						<a href="javascript:point_reply_pro()" class="btn27 btnBora27"><span>포인트지급하기</span></a>
						</c:if>
						<a href="javascript:board_QnaAdd()" class="btn27 btnBase27">
						<c:if test="${empty pointView.no}"><span>등록</span></c:if>
						<c:if test="${not empty pointView.no}">
						<span>저장</span>
						</c:if>
						</a>
						<a href="javascript:board_QnaList()" class="btn27 btnGray27"><span>목록</span></a>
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
});

//본문 에디터 생성
ASM.comp.editor('#content');

function board_QnaList(){
	document.registForm.action = "/admin/board/point.do";
   	document.registForm.submit();
}

function board_QnaAdd(){
	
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
	   	
	   	if($("#no").val()==""){
	   		document.registForm.action = "/admin/board/board_PointInsert.do";	
	   		
	   	}
	   	else if($("#mode").val()=='R'){
	   		document.registForm.action = "/admin/board/board_PointAddReplyInsert.do";
	   	}
	   	else{
	   		document.registForm.action = "/admin/board/board_PointUpdate.do";
	   	}
	   	
	   	document.registForm.submit();
}

function point_reply_pro(){
	// ajax 전송
	ASM.ajax.post('/admin/board/board_PointReply.json', {
		formSelector : '#registForm',
		before : function() {
			return confirm('포인트지급 하시겠습니까?');
		},
		success : function(data, processResult) {
		},
		fail : function(data, processResult) {
			console.log(data);
		}
	});
}

</script>