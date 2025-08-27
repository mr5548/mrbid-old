<%
 /**
  * @File Name : board_NotiView.jsp
  * @Description : 관리자_게시판_NOTI_상세보기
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
							<a href="#" class="btn27 btnGray27 btn_go_modify"><span>수정</span></a>
							<a href="#" class="btn27 btnGray27 btn_go_delete"><span>삭제</span></a>
							<a href="#" class="btn27 btnGray27 btn_go_list"><span>목록</span></a>
							<a href="/#" class="btn27 btnGreen27 btn_go_popup"><span>미리보기</span></a>
						</div>
						<div class="clear"></div>
						
						<table width="100%" class="table06">
							<caption>
								게시판 글쓰기
							</caption>

							<tbody>
								<tr>
									<td class="tbg">제목</td>
									<td colspan="3" class="thb">
										<c:out value="${result.subject }"/>
									</td>
								</tr>
								<tr>
									<td class="tbg">작성자</td>
									<td><c:out value="${result.writer }"/></td>
									<td class="tbg">게시기간</td>
									<td><c:out value="${result.startDt}~${result.endDt}"/></td>
								</tr>
								<c:if test="${!empty result.filename0 or !empty result.filename1 or !empty result.filename2 or !empty result.filename3}">
								<tr>
									<td class="tbg">첨부파일</td>
									<td colspan="3" class="thb">
										<c:set var="fileName" value="${fn:split(result.filename0,'|')}"/>
										<c:set var="fileName1" value="${fn:split(result.filename1,'|')}"/>
										<c:set var="fileName2" value="${fn:split(result.filename2,'|')}"/>
										<c:set var="fileName3" value="${fn:split(result.filename3,'|')}"/>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName[0]}&originFileName=${fileName[1]}">${fileName[1]}</a></div>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName1[0]}&originFileName=${fileName1[1]}">${fileName1[1]}</a></div>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName2[0]}&originFileName=${fileName2[1]}">${fileName2[1]}</a></div>
										<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName3[0]}&originFileName=${fileName3[1]}">${fileName3[1]}</a></div>
                                    </td>
								</tr> 
								</c:if>
								<!-- <tr>
									<td class="tbg">첨부파일</td>
									<td colspan="5" class="thb">
										<div class="file"><a href="#">20131226539-00_1388030932047_가락중학교 교과교실제_및_홈베이스_설치공사_입찰공고문(긴급).hwp</a></div>
										<div class="file"><a href="#">20131226539-00_1388030932047_가락중학교 교과교실제_및_홈베이스_설치공사_입찰공고문(긴급).hwp</a></div>
										<div class="file"><a href="#">20131226539-00_1388030932047_가락중학교 교과교실제_및_홈베이스_설치공사_입찰공고문(긴급).hwp</a></div>
                                    </td>
								</tr> -->
								<tr>
									<td colspan="4" class="thb">
									<div id="txtContent"><c:out value='${result.content }' escapeXml="false"/></div>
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
		<input type="hidden" name="no" value="${result.no}"/>
		<input type="hidden" name="pageIndex" value="${search.pageIndex}" />
		<input type="hidden" name="searchCondition" value="${search.searchCondition}" />
		<input type="hidden" name="searchKeyword" value="${search.searchKeyword}" />
		<input type="hidden" name="mode" id="mode"/>
</form>
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javaScript" language="javascript" defer="defer">

$(document).ready( function() {
	
		// 목록 버튼 클릭 바인딩
		$('.btn_go_list').bind('click', function(e) {
			e.preventDefault();
			
			$('#detailForm').attr('action','/admin/board/popup/list.do');
			$('#detailForm').submit();
		});
		
		//파일명 클릭 바인딩
		$('.file_download').bind('click', function(e) {
			e.preventDefault();

			var data = $(this).attr('asm-data');
			var fileName = ASM.getParameter('fileName', data);
			var originFileName = ASM.getParameter('originFileName', data);
			
	 		//파일다운로드
	  		ASM.send('/admin/board/download.do?fileName=' +fileName + "&originFileName="+originFileName, 'post');
		});
		
		//미리보기 버튼 클릭 바인딩
		$('.btn_go_popup').bind('click', function(e) {
			e.preventDefault();

			ASM.open('/admin/board/popup/preview.do?no=${result.no }', {
				width : '${result.width}',
				height : '${result.height}',
				scrollbars : 'yes'
			});
		});
		
		//수정 버튼 클릭 바인딩
		$('.btn_go_modify').bind('click', function(e) {
			e.preventDefault();
			//$("#mode").val('U');
			$('#detailForm').attr('action','/admin/board/popup/form.do');
			$('#detailForm').submit();
		});
		
		//삭제 버튼 클릭 바인딩
		$('.btn_go_delete').bind('click', function(e) {
			e.preventDefault();
			// 변경 요청
			ASM.ajax.post('/admin/board/popup/delete.json', {
				data : {no : '${result.no}'},
				before : function() {
					return confirm('삭제 하시겠습니까?');
				},
				success : function(data, processResult) {
					$('#detailForm').attr('action','/admin/board/popup/list.do');
					$('#detailForm').submit();
				}
			});
		});
});



</script>

</body>
</html>