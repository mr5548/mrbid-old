<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup">

	<div class="ad_common_popupcont">

		<div style="margin-bottom:10px;font-weight:bold">
		<jsp:useBean id="toDay" class="java.util.Date" />
		<fmt:formatDate value="${toDay}" pattern="yyyy년 MM월 dd일"/>
		<fmt:formatDate value="${toDay}" pattern="E"/>요일
		<font color="red">${fn:length(resultList)}건</font>
		<input type="hidden" id="resultCnt" value="${fn:length(resultList)}">
		</div>

		<!--[내용]-->
		<div class="ad_popcont_div">

			<div class="ad_popcont_scro">

				<div>
					<table width="100%" class="table03">
						<caption>
							목록
						</caption>

						<colgroup>
							<col width="5%"/>
							<col width="20%"/>
							<col width="20%"/>
							<col width="*"/>
						</colgroup>


						<thead>
							<tr>
								<th scope="col">번호</th>
								<th scope="col">업체명</th>
								<th scope="col">번호</th>
								<th scope="col">내용</th>
							</tr>
						</thead>

						<tbody>
							<c:forEach var="result" items="${resultList}" varStatus="status">
								<tr>
									<td>${status.count }</td>
									<td>${result.memberNm}</td>
									<td>${result.telNum}</td>
									<td style="text-align:left;padding-left:10px">${result.memo}</td>
								</tr>
							</c:forEach>
						</tbody>

					</table>
				</div>

			</div>

		</div>
		<!--[내용 end]-->
		
		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close" style="width:100%;height:32px;">
			<div style="float:left;width:50%; text-align:left;font:bold 16px;padding-top:10px; padding-left:5px">
				<a href="javascript:kill_popup();"><font color="blue" style="text-decoration:underline;">오늘하루 그만보기</font></a>&nbsp;&nbsp;
			</div>
			<div style="float:right;padding-top:2px; padding-right:5px">
				<a href="#" class="btn27 btnGray27 btn_close_popup"><span>닫기</span></a>
			</div>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});

function kill_popup() {
	ASM.setCookie('callMemoPop', 'Y', 1, '/');
	self.close();
}
</script>
</body>
</html>
