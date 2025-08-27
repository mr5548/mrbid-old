<%
 /**
  * @File Name : board_JobRegist_CU.jsp
  * @Description : 사용자_게시판_글등록_채용공고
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
			<input type="hidden" id="no" name="no" value="${notiView.no}"/>
			<!--[Body]-->
			<div class="fl Sub_body_cont">

				<div>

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
											<input name="subject" style="width:98%;" value="<c:out value='${notiView.subject }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td class="tbg">이름</td>
									<td class="thb">
										<span id="writer">
											<input name="writer" style="width:30%" value="<c:out value='${notiView.writer }'/>"/>
										</span>
									</td>
								</tr>
								<tr>
									<td colspan="2" class="thb">
										<textarea name="content" id="content">${notiView.content }</textarea>
									</td>
								</tr>
							</tbody>

						</table>
					</div>
					<!--[List end]-->

					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="javascript:board_NotiList();"><img src="${resourcePrefix}/images/common/mr_btn_list2.gif" alt="목록" /></a>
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
});

// 본문 에디터 생성
ASM.comp.editor('#content');

function board_NotiList(){
	document.registForm.action = "/front/board/job.do";
   	document.registForm.submit();
}
</script>


</body>
</html>