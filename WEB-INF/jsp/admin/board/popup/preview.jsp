<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
	<link rel="stylesheet" href="/resources/front/css/Popup_MR.css" type="text/css" />
	<script type="text/javaScript" language="javascript" defer="defer">

	$(document).ready( function() {
		//파일명 클릭 바인딩
		$('.file_download').bind('click', function(e) {
			e.preventDefault();
	
			var data = $(this).attr('asm-data');
			var fileName = ASM.getParameter('fileName', data);
			var originFileName = ASM.getParameter('originFileName', data);
			
	 		//파일다운로드
	  		ASM.send('/admin/board/download.do?fileName=' +fileName + "&originFileName="+originFileName, 'post');
		});
		
		// 목록 버튼 클릭 바인딩
		$('.btn_close').bind('click', function(e) {
			e.preventDefault();
			self.close();
		});
	});
	
	function kill_popup(no) {
		ASM.setCookie('mrpopup'+no, 'Y', 1, '/');
		self.close();
	}
	
	function kill_popup2(no,no2) {
		ASM.setCookie('mrpopup'+no, 'Y', no2, '/');
		self.close();
	}
	
	function getCookie(cookieName) {
	    cookieName = cookieName + '=';
	    var cookieData = document.cookie;
	    var start = cookieData.indexOf(cookieName);
	    var cookieValue = '';
	    if(start != -1){
	        start += cookieName.length;
	        var end = cookieData.indexOf(';', start);
	        if(end == -1)end = cookieData.length;
	        cookieValue = cookieData.substring(start, end);
	    }
	    return unescape(cookieValue);
	}
	
	function setCookie(cookieName, value, exdays){		
	    var exdate = new Date();
	    exdate.setDate(exdate.getDate() + exdays);
	    var cookieValue = escape(value) + ((exdays==null) ? "" : "; expires=" + exdate.toGMTString());
	    document.cookie = cookieName + "=" + cookieValue;
	}
	</script>
</head>

<body>


	<c:choose>
		<c:when test="${result.popImg eq 'N'}">
		<div class="">
			<div class="mr_common_popupcont_n">
		</c:when>
		<c:otherwise>
		<div class="mr_common_popup">
			<div class="mr_common_popupcont" style="padding:1px">
		</c:otherwise>
	</c:choose>

		<!--[타이틀] 
		<div class="mr_popuptitle">
			${result.subject }
		</div>
		 [타이틀 end]-->

		<!--[내용]-->
		<div class="mr_popcont_div">
			<!--[목록]-->
			<c:choose>
				<c:when test="${result.no eq '25'}">
				<div class="txt_pad4" style="padding:0px;height:100%;background-image: url('${resourcePrefix}/images/popup/20161018.jpg');background-repeat: no-repeat;">
					<div style="height:200px"></div>
					<div style="text-align:center;padding:10px 0 0 0;font-size: 30px;">
					<b style="color:#0033FF;background-color:#ffffff;opacity: 1;">2017년 한국전력 단가입찰 안내</b></div>
	                <div style="padding:30px 20px;">
						<table border="0" cellpadding="0" cellspacing="1" bgcolor="#d4d4d4" width="100%" style="border-top:2px solid #3276b1">
							<tr height="32" bgcolor="#f3f3f3" align="center">
								<th>중요 일정</th>
								<th>내용</th>
							</tr>
							<tr height="27" bgcolor="#ffffff">
								<td style="padding-left:8px;">10/20 (목)</td>
								<td style="padding-left:8px;">입찰공고일</td>
							</tr>
							<tr height="50" bgcolor="#ffffff">
								<td style="padding-left:8px;">10/25 (화)</td>
								<td style="padding-left:8px;"><b style="color:#0033FF;">입찰참가신청 및 투찰 시작</b>
								<br/><b style="color:#000;">전체</b></td>
							</tr>
							<tr height="50" bgcolor="#ffffff">
								<td style="padding-left:8px;">10/31 (월)</td>
								<td style="padding-left:8px;"><b style="color:#FF6501;">입찰참가신청 마감 (수도권)</b>
								<br/>서울/남서울/인천/경기/경기북부</td>
							</tr>
							<tr height="50" bgcolor="#ffffff">
								<td style="padding-left:8px;">11/01 (화)</td>
								<td style="padding-left:8px;"><b style="color:#9B009C;">입찰참가신청 마감  (기타 지역본부)</b>
								<br/>강원/대전충남/충북/광주전남/전북/부산울산/대구경북/경남/제주</td>
							</tr>
							<tr height="50" bgcolor="#ffffff">
								<td style="padding-left:8px;">11/02 (수)</td>
								<td style="padding-left:8px;"><b style="color:#FF6501;">투찰 마감, 개찰 (수도권)</b>
								<br/>서울/남서울/인천/경기/경기북부</td>
							</tr>
							<tr height="50" bgcolor="#ffffff">
								<td style="padding-left:8px;">11/04 (금)</td>
								<td style="padding-left:8px;"><b style="color:#9B009C;">투찰 마감, 개찰 (기타 지역본부)</b>
								<br/>강원/대전충남/충북/광주전남/전북/부산울산/대구경북/경남/제주</td>
							</tr>
							<tr height="27" bgcolor="#ffffff">
								<td style="padding-left:8px;">11/04 (금) ~ 11/17 (목)</td>
								<td style="padding-left:8px;">적격심사 자료요청 ~ 제출마감</td>
							</tr>
							<tr height="27" bgcolor="#ffffff">
								<td style="padding-left:8px;">11/22 (화) ~ 11/23 (수)</td>
								<td style="padding-left:8px;"><b style="color:#000;">적격심사완료 ~ 결과통보</b></td>
							</tr>
							<tr height="27" bgcolor="#ffffff">
								<td style="padding-left:8px;">12/01 (목) ~ 12/02 (금)</td>
								<td style="padding-left:8px;"><b style="color:#FE0000;">낙찰예정자 통보</b></td>
							</tr>
							<tr height="27" bgcolor="#ffffff">
								<td style="padding-left:8px;">12/27 (화) ~ 12/30 (금)</td>
								<td style="padding-left:8px;"><b style="color:#000;">계약체결</b></td>
							</tr>
						</table>
					</div>
				</div>
				</c:when>
				<c:otherwise>
				<div class="txt_pad4" style="padding:0px;">
				${result.content }
				</div>
				</c:otherwise>
			</c:choose>
			<!--[목록 end]-->
		</div>
		<!-- 첨부파일 -->
		<c:if test="${!empty result.filename0 or !empty result.filename1 or !empty result.filename2 or !empty result.filename3}">
		<div class="mr_popup_close" style="text-align:left;">
			<c:set var="fileName" value="${fn:split(result.filename0,'|')}"/>
			<c:set var="fileName1" value="${fn:split(result.filename1,'|')}"/>
			<c:set var="fileName2" value="${fn:split(result.filename2,'|')}"/>
			<c:set var="fileName3" value="${fn:split(result.filename3,'|')}"/>
			<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName[0]}&originFileName=${fileName[1]}">${fileName[1]}</a></div>
			<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName1[0]}&originFileName=${fileName1[1]}">${fileName1[1]}</a></div>
			<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName2[0]}&originFileName=${fileName2[1]}">${fileName2[1]}</a></div>
			<div class="file"><a href="#" class="file_download" asm-data="fileName=${fileName3[0]}&originFileName=${fileName3[1]}">${fileName3[1]}</a></div>
		</div>
		</c:if>
		<!--// 첨부파일 -->
		<!--[내용 end]-->
	</div>
</div>
<!--[팝업 닫기 버튼]-->
<div class="mr_popup_close" style="width:100%;height:32px;">
	<div style="float:left;width:50%; text-align:left;font:bold 16px;padding-top:10px; padding-left:5px">
		<a href="javascript:kill_popup2('${result.no}','1');"><font color="blue" style="text-decoration:underline;">오늘하루 그만보기</font></a>&nbsp;&nbsp;
		<a href="javascript:kill_popup2('${result.no}','30');"><font color="green" style="text-decoration:underline;">30일간 그만보기</font></a>
	</div>
	<div style="float:right;padding-top:2px; padding-right:5px">
		<a href="#" class="btn27 btnGray27 btn_close"><span>닫기</span></a>
	</div>
</div>
<!--[팝업 닫기 버튼 end]-->
</body>
</html>
