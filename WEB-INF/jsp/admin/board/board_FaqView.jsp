<%
 /**
  * @File Name : board_FaqView.jsp
  * @Description : 관리자_게시판_FAQ_상세보기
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

	<tr>
		<td class="lay_td02" valign="top">
			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			<!--[Left End]-->
		</td>
		
		<td class="lay_td03" valign="top">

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
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
<!-- 							<a href="javascript:board_FaqAddReply" class="btn27 btnGray27"><span>답글달기</span></a> -->
								<a href="javascript:board_FaqUpdateView('${faqView.no }')" class="btn27 btnGray27"><span>수정</span></a>
								<a href="javascript:board_FaqDelete('${faqView.no }')" class="btn27 btnGray27"><span>삭제</span></a>
<!-- 							<a href="javascript:board_FaqList()" class="btn27 btnGray27 btn_go_faq_list"><span>목록</span></a> -->
							<a href="/admin/board/faq.do" class="btn27 btnGray27 btn_go_faq_list"><span>목록</span></a>
						</div>
						<div class="clear"></div>
						
						<table width="100%" class="table06">
							<caption>
								게시판 글쓰기
							</caption>

							<tbody>
								<tr>
									<td class="tbg">제목</td>
									<td colspan="5" class="thb">
										<c:out value="${faqView.subject }"/>
									</td>
								</tr>
								<tr>
									<td class="tbg">작성자</td>
									<td><c:out value="${faqView.writer }"/></td>
									<td class="tbg">작성일</td>
									<td><c:out value="${faqView.day }"/></td>
									<td class="tbg">조회수</td>
									<td class="thb"><c:out value="${faqView.cnt }" default="0"/></td>
								</tr>
								<!-- <tr>
									<td class="tbg">첨부파일</td>
									<td colspan="5" class="thb">
										<div class="file"><a href="#">20131226539-00_1388030932047_가락중학교 교과교실제_및_홈베이스_설치공사_입찰공고문(긴급).hwp</a></div>
										<div class="file"><a href="#">20131226539-00_1388030932047_가락중학교 교과교실제_및_홈베이스_설치공사_입찰공고문(긴급).hwp</a></div>
										<div class="file"><a href="#">20131226539-00_1388030932047_가락중학교 교과교실제_및_홈베이스_설치공사_입찰공고문(긴급).hwp</a></div>
                                    </td>
								</tr> -->
								<tr>
									<td colspan="6" class="thb">
									<div id="txtContent"><c:out value='${faqView.content }' escapeXml="false"/></div>
									</td>
								</tr>
							</tbody>
						
						</table>

					</div>
					<!--[Table content area end]-->

					<!--[Button]-->
					<!-- <div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="#" class="btn27 btnBase27"><span>이전글</span></a>
						<a href="#" class="btn27 btnBase27"><span>다음글</span></a>
					</div> -->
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
<form name="detailForm" id="detailForm" method="post">
	<input type="hidden" name="no" value="${searchMap.no}"/>
	<input type="hidden" name="id" value="${staffList.idNum }"/>
	<input type="hidden" name="pageIndex" value="${searchMap.pageIndex}"/>
	<input type="hidden" name="searchCondition" value="${searchMap.searchCondition}" />
	<input type="hidden" name="searchKeyword" value="${searchMap.searchKeyword}" />
	<input type="hidden" name="mode" id="mode"/>
	<input type="hidden" name="idx" id="idx" value="${staffList.idx }"/>
	<input type="hidden" name="idNum" id="idNum" value="${staffList.idNum }"/>
</form>


<script type="text/javaScript" language="javascript" defer="defer">

$(document).ready( function() {
	// 목록 버튼 클릭 바인딩
	$('.btn_go_faq_list').bind('click', function(e) {
		e.preventDefault();
		
		$('#detailForm').prop('action', this.href);
		$('#detailForm').submit();
	});

});

// function board_FaqList(){//리스트로 가기.
// 	document.detailForm.action = "/admin/board/faq.do";
//    	document.detailForm.submit();
// }

function board_FaqDelete(no){
	if(confirm("정말 삭제하시겠습니까?")){
		document.detailForm.no.value = no;
		document.detailForm.action = "<c:url value='/admin/board/board_FaqDelete.do'/>";
		document.detailForm.submit();
	}
}

function board_FaqUpdateView(no){
	document.detailForm.no.value = no;
	document.detailForm.action = "<c:url value='/admin/board/board_FaqUpdateView.do'/>";
	document.detailForm.submit();
	
}

/* function board_FaqAddReply(){
	document.detailForm.action = "<c:url value='/admin/board/board_FaqAdd.do'/>";
	document.detailForm.submit();
	
} */



</script>

</body>
</html>