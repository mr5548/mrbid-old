<%
 /**
  * @Description : 사용자_게시판_칭찬합시다_상세보기
  * @Modification Information
  * 
  * @author snup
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
<body>

<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]-->
<%-- <div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param value="${menuid}" name="menuid"/>
	</jsp:include>
	<!--[Top End]--> --%>
	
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
		</div> <!-- //navi -->

		<div class="content_box">
    
            <!--[List]-->
            <table width="100%" class="table02 tb_02">
                <caption>게시판 상세화면</caption>
                <colgroup>
                    <col width="15%"/>
                    <col width=""/>
                    <col width="15%"/>
                    <col width=""/>
                    <col width="15%"/>
                    <col width=""/>
                </colgroup>

                <tbody>
                    <tr>
                        <th>제목</th>
                        <td colspan="5" class="fb">${pointView.subject}</td>
                    </tr>
                    <tr>
                        <th scope="col">작성자</th>
                        <td scope="col">${pointView.writer}</td>
                        <th scope="col">작성일</th>
                        <td scope="col">${pointView.day }</td>
                        <th scope="col">조회수</th>
                        <td scope="col" class="thb">${pointView.cnt }</td>
                    </tr>
                    
                    <c:if test="${!empty pointView.filename0 or !empty pointView.filename1 or !empty pointView.filename2 or !empty pointView.filename3}">
					<tr>
						<th>첨부파일</th>
						<td colspan="5" class="thb">
							<c:set var="fileName" value="${fn:split(pointView.filename0,'|')}"/>
							<c:set var="fileName1" value="${fn:split(pointView.filename1,'|')}"/>
							<c:set var="fileName2" value="${fn:split(pointView.filename2,'|')}"/>
							<c:set var="fileName3" value="${fn:split(pointView.filename3,'|')}"/>
							<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName[0]}&originFileName=${fileName[1]}">${fileName[1]}</a></div>
							<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName1[0]}&originFileName=${fileName1[1]}">${fileName1[1]}</a></div>
							<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName2[0]}&originFileName=${fileName2[1]}">${fileName2[1]}</a></div>
							<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName3[0]}&originFileName=${fileName3[1]}">${fileName3[1]}</a></div>
                         </td>
					</tr> 
					</c:if>
                    
                    <tr>
                        <td colspan="6" class="tb_cont">
                            <div id="txtContent"><c:out value='${pointView.content }' escapeXml="false"/></div>
                        </td>
                    </tr>
                </tbody>

            </table>
            <!--[List end]-->	

            <!--[Button]-->
            <div class="btn_list">
                <%-- <c:if test="${empty adminStaff}"><a class="btn_writing" href="javascript:board_QnaAddReply('${pointView.no }');">답글달기</a></c:if>  --%>
                <!-- 수정 삭제 권한은 글쓴이 본인만 할 수 있다. -->
				<c:if test="${frontUser.mpId eq pointView.id && empty adminStaff}">
					<a href="javascript:board_QnaUpdateView('${pointView.no }');">수정</a>
					<a href="javascript:board_QnaDelete(${pointView.no });">삭제</a>
				</c:if>
                <a href="javascript:board_QnaList();" class="btn_go_noti_list">목록</a>
                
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

<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="pageIndex" value="${searchMap.pageIndex}" default="1" />
	<input type="hidden" name="searchCondition" value="${searchMap.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchMap.searchKeyword}" />
	<input type="hidden" name="seq" value="${searchMap.seq }"/>
	<input type="hidden" name="no" value="${pointView.no}"/>
	<input type="hidden" name="pno" value="${pointView.pno}"/>
	<input type="hidden" name="mode" id="mode"/>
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

});

//리스트로 가기
function board_QnaList(){
	document.getElementById("detailForm").action = "/front/board/point.do";
   	document.getElementById("detailForm").submit();
}

function board_QnaDelete(no){
	if(confirm("정말 삭제하시겠습니까?")){
		document.getElementById("detailForm").no.value = no;
		document.getElementById("detailForm").action = "/front/board/board_PointDelete.do";
		document.getElementById("detailForm").submit();
	}
}

function board_QnaUpdateView(no){
	document.detailForm.no.value = no;
	document.detailForm.mode.value = 'U';
	document.detailForm.action = "/front/board/board_PointUpdateView.do";
	document.detailForm.submit();
	
}

function board_QnaAddReply(no){
	document.detailForm.no.value = no;
	document.detailForm.mode.value = 'R';
	document.detailForm.action = "/front/board/board_PointUpdateView.do";
	document.detailForm.submit();
	
}

</script>

</body>
</html>