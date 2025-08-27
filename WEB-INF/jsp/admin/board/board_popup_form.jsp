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
				<input type="hidden" id="no" name="no" value="${result.no}"/>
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
							<%-- <c:forEach var="boardVO" items="${result }" varStatus="status"> --%>
								<tr>
									<td class="tbg" width="20%">제목</td>
									<td class="thb" colspan="3">
										<span id="subject">
											<input name="subject" type="text" style="width:80%;" maxlength="50" value="<c:out value='${result.subject }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb" colspan="3">
										<span id="wirter">${search.mode}
											<c:choose>
												<c:when test="${search.mode eq 'U'}">
													<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${result.writer }'/>"/>
												</c:when>
												<c:when test="${search.mode eq 'R'}">
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${adminStaff.name }'/>"/> --%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="<c:out value='${result.name }'/>"/>	
												</c:when>
												<c:otherwise>
													<%--<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${adminStaff.name }' />"/> --%>
													<input name="writer" type="text" style="width:30%" maxlength="12" value="${empty result.writer ? adminStaff.name:result.writer}"/>												
												</c:otherwise>
											</c:choose>
									
										</span>
									</td>
								</tr>
								<tr>
									<td colspan="4" class="thb"> 
										<textarea name="content" id="content">${result.content }</textarea>								
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">권한설정</td>
									<td class="thb">
									<input type="checkbox" name="auth" id="auth" value="A" ${result.auth eq 'A' ? 'checked':''}/>관리자
									</td>
									<td class="tbg" width="20%">사용사이트</td>
									<td class="thb">
										<select name="server_seq">
										    <option value="0" ${result.serverSeq eq '0' ? "selected":""}>공통</option>
											<option value="1" ${empty result.serverSeq or result.serverSeq eq '1' ? "selected":""}>미래입찰연구소</option>
											<option value="4" ${result.serverSeq eq '4' ? "selected":""}>비드컨트롤</option>
										</select>
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">게시기간</td>
									<td class="thb" colspan="3">
									<span>시작일 :<input name="startDt" id="startDt" type="text" style="width:100px;" value="${result.startDt}"/><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
									~<span>종료일 :<input name="endDt" id="endDt" type="text" style="width:100px;" value="${result.endDt}"/><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>										
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">팝업크기</td>
									<td class="thb">
										가로:<input name="width" id="width" type="text" value="${result.width}" style="width:70px;" maxlength="4"/>px
										세로:<input name="height" id="height" type="text" value="${result.height}" style="width:70px;" maxlength="4"/>px
									</td>
									<td class="tbg" width="20%">팝업테두리</td>
									<td class="thb">
										<select name="popImg">
										    <option value="Y" ${empty result.popImg or result.popImg eq 'Y' ? "selected":""}>사용</option>
											<option value="N" ${result.popImg eq 'N' ? "selected":""}>사용안함</option>
										</select>
									</td>
								</tr>
								<tr>
									<td class="tbg" width="20%">첨부파일</td>
									<td class="thb" colspan="3">
										<div id="fileContainer">
											<c:if test="${!empty result.filename0}">
												<div class="file">
													<c:set var="fileName" value="${fn:split(result.filename0,'|')}"/>${fileName[1]}
										            삭제 : <input type="checkbox" name="deleteFile" value="${fileName[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename0" value="${result.filename0}"/>
												</div>
											</c:if>
											<c:if test="${!empty result.filename1}">
												<div class="file">
													<c:set var="fileName1" value="${fn:split(result.filename1,'|')}"/>${fileName1[1]}
										            삭제 : <input type="checkbox" name="deleteFile1" value="${fileName1[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename1" value="${result.filename1}"/>
												</div>
											</c:if>
											<c:if test="${!empty result.filename2}">
												<div class="file">
													<c:set var="fileName2" value="${fn:split(result.filename2,'|')}"/>${fileName2[1]}
										            삭제 : <input type="checkbox" name="deleteFile2" value="${fileName2[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename2" value="${result.filename2}"/>
												</div>
											</c:if>
											<c:if test="${!empty result.filename3}">
												<div class="file">
													<c:set var="fileName3" value="${fn:split(result.filename3,'|')}"/>${fileName3[1]}
										            삭제 : <input type="checkbox" name="deleteFile3" value="${fileName3[0]}" class="btn_del_file"/>
										            <input type="hidden" name="filename3" value="${result.filename3}"/>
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
						<a href="#" class="btn27 btnBase27 btn_save"><span>등록</span></a>
						<a href="#" class="btn27 btnGray27 btn_go_list"><span>목록</span></a>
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
	
	
	//본문 에디터 생성
	ASM.comp.editor('#content');
	
	// 시작 달력 설정
	ASM.comp.calendar('#startDt', {
		showOn : 'focus'
	});

	// 종료 달력 설정
	ASM.comp.calendar('#endDt', {
		showOn : 'focus'
	});
	
	// 시작 날짜 버튼 바인딩
	$('.btn_open_start_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startDt').focus();
	});
	
	// 종료 날짜 버튼 바인딩
	$('.btn_open_end_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#endDt').focus();
	});
	
	//목록버튼 바인딩
	$('.btn_go_list').bind('click', function(e) {
		e.preventDefault();
		document.registForm.action = "/admin/board/popup/list.do";
	   	document.registForm.submit();
	});
	//저장버튼 바인딩
	$('.btn_save').bind('click', function(e) {
		e.preventDefault();
		
		<c:if test="${not empty result}">var url = '/admin/board/popup/update.do';</c:if>
		<c:if test="${empty result}">var url = '/admin/board/popup/insert.do';</c:if>
		
		/*
		// 저장 요청
		ASM.ajax.post(url, {
			formSelector : '#registForm',
			before : function() {
				return confirm('저장 하시겠습니까?');
			},
			success : function(data, processResult) {
				$("#registForm").attr("action","/admin/board/popup/list.do");
				$("#registForm").submit();
			},
			validate : {
				rules : {
					subject: { required : true},
					content: { required : true},
					startDt: { required : true, date:true},
					endDt: { required : true, date:true},
					width: { required : true, digits:true},
					height: { required : true, digits:true}
				}
			}				
		});
		*/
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
	   	if(add.startDt.value==""){
	   		alert('시작일을 입력해주세요.');
	   		add.startDt.focus();
	   		return;
	   	}
	   	if(add.endDt.value==""){
	   		alert('종료일을 입력해주세요.');
	   		add.endDt.focus();
	   		return;
	   	}
	   	if(add.width.value==""){
	   		alert('가로크기를 입력해주세요.');
	   		add.width.focus();
	   		return;
	   	}
	   	if(add.height.value==""){
	   		alert('세로크기를 입력해주세요.');
	   		add.height.focus();
	   		return;
	   	}
		
	   	document.getElementById("registForm").action = url;
	   	document.registForm.submit();
	});
});


 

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
 
	   	if($("#no").val()==0){
	   		document.registForm.action = "/admin/board/board_NotiInsert.do";	
	   		
	   	}else{
	   		document.registForm.action = "/admin/board/board_NotiUpdate.do";
	   		/* alert("update"); */
	   	}
	   	
// 	   	document.getElementById("registForm").action = "<c:url value='/admin/board/board_NotiInsert.do'/>";
	   	document.registForm.submit();
}


</script>

</body>
</html>