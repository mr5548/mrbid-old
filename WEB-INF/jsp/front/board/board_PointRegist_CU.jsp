<%
 /**
  * @Description : 사용자_게시판_글등록_포인트(칭찬합시다)
  * @Modification Information
  * @since 2015.11.02
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<c:set var="menuid" value="006005" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;고객센터&nbsp;&nbsp;>&nbsp;&nbsp;칭찬합시다</p>
            </div>
			<!-- <table width="100%">

				<tbody>
					<tr>
						<td width="180"><img src="resources/front/images/01bidinfo/mr_title_bidinfo01.gif" alt="입찰정보" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">입찰정보</div>
							<div class="clear"></div>
							
						</td>
						<td class="Sub_body014"></td>
					</tr>
				</tbody>

			</table> -->
		</div> <!-- //navi -->

		<div class="content_box">
    
            <!--[List]-->
            <form name="registForm" id="registForm" method="post" enctype="multipart/form-data">
			<input type="hidden" id="no" name="no" value="${pointView.no}"/>
			<input type="hidden" id="pno" name="pno" value="${pointView.no}"/>
			<input type="hidden" id="seq" name="seq" value="${pointView.seq }"/>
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
								<input name="subject" type="text" style="width:98%;" maxlength="50" value="<c:out value='${pointView.subject }'/>"/>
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
								<input name="writer" type="text" style="width:30%" maxlength="12" readonly="readonly" value="<c:out value='${pointView.writer }'/>"/>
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
								<textarea name="content" id="content2">${pointView.content }</textarea>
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
                        <c:if test="${not empty pointView && search.mode eq 'U'}">
							<c:set var="fileName" value="${fn:split(pointView.filename0,'|')}"/>
							${fileName[1]}
							삭제 : <input type="checkbox" name="deleteFile" value="${fileName[0]}"/>
							<input type="hidden" name="filename0" value="${pointView.filename0}"/>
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
});

// 본문 에디터 생성
ASM.comp.editor('#content2');

function board_QnaList(){
	document.registForm.action = "/front/board/point.do";
   	document.registForm.submit();
}

function board_QnaAdd(){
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
	   	
	   	if($("#no").val()==""){
	   		document.getElementById("registForm").action = "/front/board/board_PointInsert.do";	
	   		
	   	}
	   	else if($("#mode").val()=='R'){
	   		document.registForm.action = "/front/board/board_PointAddReplyInsert.do";
	   	}
	   	else{
	   		document.getElementById("registForm").action = "/front/board/board_PointUpdate.do";
	   	}
	   	
	   	document.registForm.submit();
}


</script>
</body>
</html>