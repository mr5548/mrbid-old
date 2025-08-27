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
		<div class="mr_popuptitle tit">경쟁사찾기</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="mr_popcont_div popcont_area">

			<!--[검색]-->
			<div class="contentbox_div02 search_box">
				<form name="searchForm" id="searchForm" >
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
					<!-- <div class="contentbox_div04"> -->
					<div class="search_area">
						<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
						<input name="searchKeyword" id="searchKeyword" type="text" value="${paramMap.searchKeyword }" size="40" />
						<a href="#" class="btn_go_search" /><%-- <img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /> --%>검색</a>
					</div>
				</form>
			</div>
			<!--[검색 end]-->
			
			<!--[목록]-->
			<div class="txt_pad4">
				<table width="100%" class="table01 tb_01">
					<caption>목록</caption>

					<colgroup>
						<col width="8%" />
						<col width="15%" />
						<col width="30%" />
						<col width="15%" />
						<col width="15%" />
						<col width="18%" />
					</colgroup>

					<thead>
						<tr>
							<th class="bod_l" scope="col">번호</th>
							<th scope="col">사업자번호</th>
							<th scope="col">업체명</th>
							<th scope="col">대표자</th>
							<th scope="col">지역</th>
							<th class="bod_r" scope="col">입력</th>
						</tr>
					</thead>

					<tbody>
						<c:choose>
							<c:when test="${!empty companyList }" >
								<c:forEach var="company" items="${companyList }" varStatus="companyStatus" >
									<tr>
										<td>
											<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${companyStatus.index }" />
											<input type="hidden" class="companyNumber" value="${company.mpBusyNum }" />
											<input type="hidden" class="companyName" value="${company.mpCName }" />
										</td>
										<td>${company.mpBusyNum }</td>
										<td class="txt_l">${company.mpCName }</td>
										<td>${company.mpPresident }</td>
										<td>${fn:split(company.mpBusAddr1, ' ')[0]}</td>
										<td>
											<a href="#" class="btn_set_company btn_choice"><!-- <span>선택하기</span> -->선택하기</a>
										</td>
									</tr>
								</c:forEach>
							</c:when>
							<c:otherwise>
								<tr>
									<td colspan="6">경쟁사를 검색해 주세요.</td>
								</tr>
							</c:otherwise>
						</c:choose>
					</tbody>

				</table>
			</div>
			<!--[목록 end]-->

			<!--[Paging]-->
			<c:if test="${!empty paginationInfo }">
				<!-- <div style="width:234px; padding-top:10px; margin:auto;"> -->
				<div class="page">
	                <div class="page_box">
						<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goCompetitorList"/>
						<div class="clear"></div>
					</div>
				</div>
			</c:if>
			<!--[Paging end]-->

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="mr_popup_close pop_close">
			<!-- <a href="#" class="btn31 btnGray31"><span>닫기</span></a> -->
			<a href="#" class="btn_close">닫기</a>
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
		goCompetitorList(1);
	});
	
	// 검색 키워드 입력 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goCompetitorList(1);
		}
	});
	
	// 선택하기 버튼 바인딩
	$('.btn_set_company').bind('click', function(e) {
		e.preventDefault();
		
		var $company = $(this).parents('tr');
		
		opener.setCompany({
			companyNumber : $company.find('.companyNumber').val(),
			companyName : $company.find('.companyName').val()
		});
		
		self.close();
	});
});

function goCompetitorList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>
