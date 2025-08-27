<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_analysis_announcement_detail" class="layer_open" style="width:1200px; padding:10px;">

	<div class="open_div">
		<div class="fl open_title"><c:if test="${!empty paramMap.searchSido}">${paramMap.searchSido} 지역 > </c:if>${paramMap.searchCategery} 면허 회원사 상세</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
	
		<table class="table01" style="width:100%">
			<caption>목록</caption>
	
			<colgroup>
				<col width="width:auto;" />
				<col width="width:auto;" />
				<col width="width:auto;" />
				<col width="width:auto;" />
				<col width="width:auto;" />
				<col width="width:auto;" />
				<col width="width:auto;" />
			</colgroup>
	
			<tbody>
				<tr>
					<th class="tbg">업체명</th>
					<th class="tbg">관내</th>
					<th class="tbg">면허</th>
					<th class="tbg">분석담당자</th>
					<th class="tbg">영업담당자</th>
					<th class="tbg">가입일</th>
					<th class="tbg">낙찰횟수</th>
				</tr>
				<c:forEach items="${resultList}" var="row">
				<tr>
					<td class="txt_pad txt_l"><a href="javascript:fnDetailView('${row.mpNum}')" class="fb">${row.mpCName}</a></td>
					<td class="txt_pad">${row.sido}</td>
					<td class="txt_pad">${row.category}</td>
					<td class="txt_pad">${row.bidInManagerNm}</td>
					<td class="txt_pad">${row.salesManagerNm}</td>
					<td class="txt_pad">${fn:split(row.mpFDate,' ')[0]}</td>
					<td class="txt_pad">${row.nakchalCnt}</td>
				</tr>
				</c:forEach>
			</tbody>
	
		</table>
	
	<!--[Button]-->
	<div style="margin:auto; padding-top:10px; padding-bottom:10px; widtd:100px; text-align:center;">
		<a href="#" class="btn27 btnGray27 bClose"><span>팝업 닫기</span></a>
	</div>
	<!--[Button end]-->

</div>

<script type="text/javascript">
document.oncontextmenu = function (e) {
	return false;
}
	 
document.ondragstart = new Function('return false');     // 드래그 금지
document.onselectstart = new Function('return false');   // 선택 금지

$(document).ready(function() {
	
});
//상세보기화면 이동
function fnDetailView(mpNum){
	$("#mpNum").val(mpNum);
	$('#searchForm').attr("target","_blank");
	$('#searchForm').attr("action","/admin/member/approved/clientDetail.do?mpNum="+mpNum);
	$('#searchForm').submit();
}

</script>