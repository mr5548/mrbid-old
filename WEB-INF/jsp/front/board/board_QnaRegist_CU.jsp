<%
 /**
  * @File Name : board_QnaRegist_CU.jsp
  * @Description : 사용자_게시판_글등록_Qna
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

<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->
	
	<!--[Content]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">고객센터</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;Q&A</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box">
    
            <!--[List]-->
            <form name="registForm" id="registForm" method="post" enctype="multipart/form-data">
			<input type="hidden" id="no" name="no" value="${qnaView.no}"/>
			<input type="hidden" id="pno" name="pno" value="${qnaView.no}"/>
			<input type="hidden" id="seq" name="seq" value="${qnaView.seq }"/>
			<input type="hidden" id="mode" id="mode" value="${search.mode }"/>
			<input type="hidden" id="mpCName" name="mpCName" value="${frontUser.mpCName }"/>
            <table width="100%" class="table02 tb_02">
                <caption>게시판 상세화면</caption>
                <colgroup>
                    <col width="15%"/>
                    <col width=""/>
                </colgroup>

                <tbody>
                    <tr>
                        <th scope="col">제목</th>
                        <td scope="col" class="fb">
                        <c:choose>
							<c:when test="${search.mode eq 'U'}">
								<input name="subject" type="text" style="width:98%;" maxlength="50" value="<c:out value='${qnaView.subject }'/>"/>
							</c:when>
							<c:otherwise>
								<input name="subject" type="text" style="width:98%;" maxlength="50" value=""/>
							</c:otherwise>
						</c:choose>
                        </td>
                    </tr>
                    <tr>
                        <th>작성자</th>
                        <td class="thb">
                        <c:choose>
							<c:when test="${search.mode eq 'U'}">
								<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${qnaView.writer }'/>"/>
							</c:when>
							<c:when test="${search.mode eq 'R'}">
								<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${frontUser.mpCName }'/>"/>	
							</c:when>
							<c:otherwise>
								<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${frontUser.mpCName }' />"/>												
							</c:otherwise>
						</c:choose>
                        </td>
                    </tr>
                    
                    <tr>
                        <td colspan="2" class="tb_cont">
                           <c:choose>
							<c:when test="${search.mode eq 'U'}">
								<textarea name="content" id="content2">${qnaView.content}</textarea>
							</c:when>
							<c:otherwise>
								<textarea name="content" id="content2"></textarea>
							</c:otherwise>
						</c:choose>	
                        </td>
                    </tr>
                    <tr>
                    	<th>첨부파일</th>
                        <td class="thb tb_cont">
                        <c:if test="${not empty qnaView && search.mode eq 'U'}">
							<c:set var="fileName" value="${fn:split(qnaView.filename0,'|')}"/>
							${fileName[1]}
							삭제 : <input type="checkbox" name="deleteFile" value="${fileName[0]}"/>
							<input type="hidden" name="filename0" value="${qnaView.filename0}"/>
						</c:if>
							<br/><input type="file" name="files0" style="width:300px;height:23px" />
						</td>
                    </tr>
                </tbody>

            </table>
            </form>
            <!--[List end]-->	

            <!--[Button]-->
            <div class="btn_list">
                <a class="btn_writing" href="javascript:board_QnaAdd();">등록</a> <a href="javascript:board_QnaList();" class="btn_go_noti_list">목록</a>
            </div>
            <!--[Button end]-->

		</div>


	</div>
	<!--[Content End]-->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!-- //footer -->

	</div> <!-- //warp -->
    	
</div> <!-- //index -->

<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javaScript" language="javascript" defer="defer">

$(document).ready( function(){
	/* alert(<c:out value = "${boardVO.no}"/>); */
});

// 본문 에디터 생성
ASM.comp.editor('#content2');

//	$( '#editor1' ).ckeditor({
//		filebrowserUploadUrl : '/ckeditor/imageUpload.do'
//	});

function board_QnaList(){
	document.registForm.action = "/front/board/qna.do";
   	document.registForm.submit();
}

function board_QnaAdd(){
	
// 		document.getElementById("registForm").onsubmit();
	
   		var add = document.getElementById("registForm");
	   	
   		add.content.value = $('#content2').val();
   		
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
	   	
	   	if($("#no").val()==""){
	   		document.getElementById("registForm").action = "<c:url value='/front/board/board_QnaInsert.do'/>";	
	   		
	   	}
	   	else if($("#mode").val()=='R'){
	   		document.registForm.action = "/front/board/board_QnaAddReplyInsert.do";
	   	}
	   	else{
	   		document.getElementById("registForm").action = "<c:url value='/front/board/board_QnaUpdate.do'/>";
	   		/* alert("update"); */
	   	}
	   	
// 	   	document.getElementById("registForm").action = "<c:url value='/front/board/board_QnaInsert.do'/>";
	   	document.registForm.submit();
	   	
	   	
}


</script>


</body>
</html>