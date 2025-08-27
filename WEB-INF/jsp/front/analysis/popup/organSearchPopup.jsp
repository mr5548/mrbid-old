<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<link rel="stylesheet" href="/resources/front/css/Popup_MR.css" type="text/css" />
</head>

<body>

<div id="new_common_popup" class="mr_common_popup">

	<div class="mr_common_popupcont pop_cont">

		<!--[타이틀]-->
		<div class="mr_popuptitle tit">발주처찾기</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="mr_popcont_div popcont_area">

			<!--[검색]-->
			<div class="contentbox_div02 search_box">
				<form name="searchForm" id="searchForm" >
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
					<!-- <div class="contentbox_div04"> -->
					<div class="search_area">
						<select name="searchType">
							<option value="organName">발주처</option>
						</select>
						<input name="searchKeyword" id="searchKeyword" type="text" value="${paramMap.searchKeyword }" size="40">
						<a href="#" class="btn_go_search"><%-- <img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /> --%>검색</a>
					</div>
				</form>
			</div>
			<!--[검색 end]-->

			<!--[목록]-->
			<div class="txt_pad4">
				<table width="100%" class="table01 tb_01">
					<caption>발주처찾기</caption>

					<colgroup>
						<col style="width:15%;"/>
						<col style="width:auto;"/>
						<col style="width:18%;"/>
					</colgroup>

					<thead>
						<tr>
							<th class="bod_l" scope="col">번호</th>
							<th scope="col">기관명</th>
							<th class="bod_r" scope="col">입력</th>
						</tr>
					</thead>

					<tbody>
						<c:choose>
							<c:when test="${!empty organizationSubList }" >
								<c:forEach var="organizationSub" items="${organizationSubList }" varStatus="organizationSubStatus" >
									<tr>
										<td>
											<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${organizationSubStatus.index }" />
											<input type="hidden" class="idx" value="${organizationSub.idx }" />
											<input type="hidden" class="organName" value="${organizationSub.organName }" />
											<input type="hidden" class="organKey" value="${organizationSub.organKey }" />
										</td>
										<td class="txt_l">${organizationSub.organName }</td>
										<td>
											<!-- <a href="#" class="btn27 btnBase27 btn_set_oragn_sub"> --><a href="#" class="btn27 btn_choice"><!-- <span>선택하기</span> -->선택하기</a>
										</td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td colspan="3">발주처기관을 검색해 주세요.</td>
								</tr>
							</c:otherwise>
						</c:choose>
					</tbody>

				</table>
			</div>
			<!--[목록 end]-->

			<!--[Paging]-->
			<c:if test="${!empty paginationInfo }">
				<!-- <div style="padding-top:10px; margin:auto;text-align: center; width: 350px;"> -->
				<div class="page">
					<div class="page_box">
						<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goOrganSubList"/>
						<div class="clear"></div>
					</div>
				</div>
			</c:if>
			<!--[Paging end]-->

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="mr_popup_close pop_close">
			<!-- <a href="#" class="btn31 btnGray31 btn_close"> -->
			<a href="#" class="btn_close"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 검색 버튼 클릭 바인딩
	$('.btn_go_search').bind('click', function(e) {
		goOrganSubList(1);
	});
	
	// 검색 키워드 입력 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goOrganSubList(1);
		}
	});
	
	// 선택하기 버튼 바인딩
	$('.btn_set_oragn_sub').bind('click', function(e) {
		
		alert("1");
		e.preventDefault();
		
		var $organ = $(this).parents('tr');
		alert($organ.find('.idx').val());
		
		opener.setOrganSub({
			idx : $organ.find('.idx').val(),
			organName : $organ.find('.organName').val(),
			organKey : $organ.find('.organKey').val()
		});
		
		self.close();
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});

function goOrganSubList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>
