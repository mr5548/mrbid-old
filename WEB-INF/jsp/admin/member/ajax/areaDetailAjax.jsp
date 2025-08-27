<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<div id="layer_analysis_announcement_detail" class="layer_open" style="width:1200px; padding:10px;">

	<div class="open_div" >
		<div class="fl open_title" >지역별 회원사 상세</div>

		<div class="fr open_btn">		    
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>			
		</div>
		<div class="fr" style="width:100px;">
			<form name="subForm" id="subForm" method="post">
			<input type="hidden" id="searchSido" name="searchSido" value="${paramMap.searchSido}"/>
			<input type="hidden" name="idx" value="${paramMap.idx}"/>
		    <select name="license" id="license" style="width:80px;" onchange="fnGoPage();">
                <option value="" label="=업종=" />
                <c:forEach var="license" items="${licenseList}" varStatus="status">
                    <option value="${license.category}" label="${license.category}" <c:if test="${license.category == paramMap.license}"> selected</c:if> />
                </c:forEach>
            </select>     
            </form>       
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
					<th class="tbg">분석담당자</th>
					<th class="tbg">영업담당자</th>
					<th class="tbg">면허</th>
					<th class="tbg">가입일</th>
					<th class="tbg">낙찰횟수</th>
				</tr>
				<c:forEach items="${resultList}" var="row">
				<tr>
					<td class="txt_pad txt_l"><a href="javascript:fnDetailView('${row.mpNum}')" class="fb">${row.mpCName}</a></td>
					<td class="txt_pad">${row.gugun}</td>
					<td class="txt_pad txt_l">${row.bidInManagerNm}</td>
					<td class="txt_pad txt_l">${row.salesManagerNm}</td>
					<td class="txt_pad txt_l">${row.licenseInfo}</td>
					<td class="txt_pad">${fn:split(row.mpFDate,' ')[0]}</td>
					<td class="txt_pad">${row.nakchalCnt}</td>
				</tr>
				</c:forEach>
				<c:if test="${empty resultList}">
				<tr>
					<td colspan="7">검색 결과가 없습니다.</td>
				</tr>
				</c:if>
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

function fnGoPage(){
	 $(".bClose").trigger("click");
	
	 var searchSido = $('#subForm input[name=searchSido]').val();
	 var license = $('#subForm select[name=license]').val();
	 var idx = $('#subForm input[name=idx]').val();
	ASM.ajax.layer({
		url : '/admin/member/area/detail.do',
		data : { 
			searchSido:searchSido, license:license, idx:idx, 
		}
	});
}

</script>