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

		<div style="margin-bottom:10px;">
			<form name="searchForm" id="searchForm" method="get" action="/admin/loginHistory.do">
				<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
				<label for="analysisManagerIdx">분석담당자 : </label>
				<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" id="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
	
				<label for="businessManagerIdx">영업담당자 : </label>
				<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" id="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
			</form>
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
							<col width="35%"/>
							<col width="20%"/>
							<col width="20%"/>
							<col width="10%"/>
							<col width="10%"/>
						</colgroup>


						<thead>
							<tr>
								<th scope="col">번호</th>
								<th scope="col">업체명</th>
								<th scope="col">최종로그인시간</th>
								<th scope="col">최종전화시간</th>
								<th scope="col">영업담당자</th>
								<th scope="col">분석담당자</th>
							</tr>
						</thead>

						<tbody>
							<c:forEach var="loginHistory" items="${loginHistoryList }" varStatus="loginHistoryStatus" >
								<tr>
									<td><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${loginHistoryStatus.index }" /></td>
									<td class="blue bod_lk">
										<a href="#" class="btn_parent_go_member_detail" asm-data="mpNum=${loginHistory.mpNum }">
											<c:choose>
												<c:when test="${loginHistory.mpFlag eq '0'}"><span class="gray">${loginHistory.mpCName}</span></c:when>
												<c:when test="${loginHistory.mpFlag eq '1'}"><span class="blue">${loginHistory.mpCName}</span></c:when>
												<c:when test="${loginHistory.mpFlag eq '2'}"><span class="brown">${loginHistory.mpCName}</span></c:when>
												<c:when test="${loginHistory.mpFlag eq '3'}"><span class="red">${loginHistory.mpCName}</span></c:when>
												<c:when test="${loginHistory.mpFlag eq '4'}"><span class="green">${loginHistory.mpCName}</span></c:when>
												<c:otherwise>${loginHistory.mpCName}</c:otherwise>
											</c:choose>
											
										</a>
									</td>
									<td>
										<mr:formatDate type="integer" value="${loginHistory.mpLLogin }" default="-"/>
										
									</td>
									<td>
										<mr:formatDate type="integer" value="${loginHistory.mpLCall }" default="-"/>
									</td>
									<td>${loginHistory.salesManagerName }</td>
									<td>${loginHistory.analysisManagerName }</td>
								</tr>
							</c:forEach>
						</tbody>

					</table>
				</div>

			</div>

		</div>
		<!--[내용 end]-->
	
		<!--[Paging]-->
		<div style="width:300px; padding-top:10px; margin:auto;">
			<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goFrontLoginHistoryList"/>
			<div class="clear"></div>
		</div>
		<!--[Paging end]-->
		
		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 검색 셀렉트박스 변경 바인딩
	$('#analysisManagerIdx, #businessManagerIdx').bind('change', function(e) {
		e.preventDefault();
		goFrontLoginHistoryList(1);
	});
	
	// 업체 클릭 바인딩
	$('.btn_parent_go_member_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		opener.location.href = "/admin/member/approved/clientDetail.do?mpNum=" + mpNum;
		self.close();
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});

function goFrontLoginHistoryList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>
</body>
</html>
