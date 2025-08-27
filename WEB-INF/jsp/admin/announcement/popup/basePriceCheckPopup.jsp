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

		<!--[내용]-->
		<div class="ad_popcont_div">

			<div class="ad_popcont_scro">

				<div style="margin-bottom:10px;">
					<form name="searchForm" id="searchForm" action="/admin/announcement/bidding/baseprice.do" >
						<webcmm:combo items="${basePriceCheckTypeList }" type="radio" name="basePriceCheckType" id="basePriceCheckType" selected="${paramMap.basePriceCheckType }" />
						<input type="button" class="btn_go_search" value="검색" />
					</form>
					<font color="red">(현시간 부터 7일 후 투찰마감일 까지) </font>
				</div>

				<div>
					<table width="100%" class="table03">
						<caption>
							목록
						</caption>

						<colgroup>
							<col width="5%" />
							<col width="15%" />
							<col width="7%" />
							<col width="8%" />
							<col width="15%" />
							<col width="10%" />
							<col width="10%" />
							<col width="15%" />
							<col width="15%" />
						</colgroup>


						<thead>
							<tr>
								<th scope="col">번호</th>
								<th scope="col">공고번호</th>
								<th scope="col">차수</th>
								<th scope="col">구분</th>
								<th scope="col">기초금액</th>
								<th scope="col">하한율</th>
								<th scope="col">사정율</th>
								<th scope="col">게시일</th>
								<th scope="col">마감일</th>
							</tr>
						</thead>

						<tbody>
							<c:choose>
								<c:when test="${!empty basePriceCheckList }">
									<c:forEach var="basePriceCheck" items="${basePriceCheckList }" varStatus="status" >
										<tr>
											<td>${status.count }</td>
											<td>${basePriceCheck.noticeNumber }</td>
											<td>${basePriceCheck.noticeChasu }</td>
											<td>시설</td>
											<td>
												<fmt:formatNumber value="${basePriceCheck.basePrice }" pattern="#,###" />
											</td>
											<td>${basePriceCheck.noticeLowLimit }</td>
											<td>${basePriceCheck.perHighLimit }</td>
											<td>
												<mr:formatDate type="long" value="${basePriceCheck.inputTime }" view="simple" default="-"/>
											</td>
											<td>
												<mr:formatDate type="long" value="${basePriceCheck.bidJoinFinishTime }" view="simple" default="-"/>
											</td>
										</tr>
									</c:forEach>
								</c:when>
								<c:otherwise>
									<tr>
										<td colspan="9">등록된 데이터가 없습니다.</td>
									</tr>
								</c:otherwise>
							</c:choose>
						</tbody>

					</table>
				</div>

			</div>

		</div>
		<!--[내용 end]-->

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
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').submit();
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});
});
</script>
</body>
</html>
