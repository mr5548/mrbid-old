<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup layer_open" style="height:760px;overflow-y: auto;">

	<div class="ad_common_popupcont">


	<div class="ad_common_popupcont">

		<!--[타이틀]-->
		<div class="ad_popuptitle">
			${companyInfo.mpCName}
		</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="ad_popcont_div">

		<table width="200px;" class="table04">
			<caption>
				목록
			</caption>
		
			<tbody>
				<tr>
					<td class="tbg" style="width:90px;">사업자번호</td>
					<td>${companyInfo.mpBusyNum}</td>
				</tr>
				<tr>
					<td class="tbg"  style="width:90px;">대표자</td>
					<td>${companyInfo.mpPresident}</td>
				</tr>
				<tr>
					<td class="tbg" style="width:90px;">전화</td>
					<td>${companyInfo.mpManagerTel}</td>
				</tr>
				<tr>
					<td class="tbg" style="width:90px;">fax</td>
					<td>${companyInfo.mpManagerFax}</td>
				</tr>

			</tbody>
		</table>

		</div>
		<!--[내용 end]-->

	</div>

		<form name='searchForm' id='searchForm' method="post" action="/admin/member/popup/analysisCompetitor2.do">
		<input type="hidden" name="bizNum" value="${paramMap.bizNum}"/>
		<input type="hidden" name="mpNum" value="${paramMap.mpNum}"/>
		<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
		<input type="hidden" name="mediaType" id="mediaType" />
		<input type="hidden" name="searchCategory" id="searchCategory" value="${paramMap.searchCategory}"/>
		<input type="hidden" name="searchPosition" id="searchPosition" />
		<input type="hidden" name="tabType" id="tabType" value="${paramMap.tabType}"/>
		
		<!--[Tab] -->
			<div style="margin-bottom:5px;">

				<div class="tabs10">
					<ul>
						<li class="btn_all_search <c:if test="${paramMap.tabType eq 'btn_all_search'}">current</c:if>"><a href="#"><span>낙찰정보</span></a></li>
						<li class="notice <c:if test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">current</c:if>"><a href="#"><span>입찰정보</span></a></li>
						<li class="btn_1_search <c:if test="${paramMap.tabType eq 'btn_1_search'}">current</c:if>"><a href="#"><span>1순위보기</span></a></li>
					</ul>
				</div>
				<div class="clear"></div>

			</div>
			<!-- [Tab end]-->
		<!--[내용]-->
		<div class="ad_popcont_div" style="overflow:hidden;">
			<div class="ad_div_box">
				<div class="ad_div_box2">
					<!--[Search]-->
					<div style="margin-bottom:5px;">
						<span><strong>※ 낙찰일자로 검색</strong></span>
						<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime}" />
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
					</div>

					<div>
						<span><strong>※ 검색어로 검색</strong></span>
						<select name="searchKey">
							<option value="noticeName" <c:if test="${paramMap.searchKey eq 'noticeName'}">selected="selected"</c:if>>공고명</option>
							<option value="organOrder" <c:if test="${paramMap.searchKey eq 'organOrder'}">selected="selected"</c:if>>발주처</option>
						</select>
						<input name="searchKeyWord" value="${paramMap.searchKeyWord}" type="text" style="width:180px;" />
						<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
					</div>
					<!--[Search end]-->
				</div>
			</div>

			<!--[Button]-->
			<!-- <div class="fr">
				<a href="#" class="btn27 btnGray27 btn_all_search"><span>전체보기</span></a>
				<a href="#" class="btn27 btnGray27 btn_1_search" ><span>1순위보기</span></a>
			</div> -->
			<!--[Button end]-->
			
			

			<!--[graph]-->
			<!-- <div class="clear">

				<div class="ad_div_tit"> </div>

				<div class="ad_div_graph">
					 
				</div>

			</div> -->
			<!--[graph end]-->

			<!--[List]-->
			<div class="ad_div_listbox"> <!-- style="height:370px;overflow-y: none;" -->

				<div class="fl">
					<!--[Search]-->
					<div style="margin-bottom:5px;">
						<span>
						<strong>전체(<fmt:formatNumber value="${paginationInfo.totalRecordCount}" pattern="#,###" />)</strong>
						<c:if test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
						<c:if test="${not empty categoryList}">
						<c:forEach items="${fn:split(categoryList[0].category, '|')}" var="row" >
							|<a href="javascript:fnCategorySearch('${row}')">
							<c:if test="${row eq paramMap.searchCategory}"><span class="red">${row}</span></c:if>
							<c:if test="${row ne paramMap.searchCategory}">${row}</c:if>
						</c:forEach>
						</c:if>
						</c:if>
						<c:if test="${paramMap.tabType eq 'btn_all_search'}">
						<c:forEach items="${categoryList}" var="row">
							|<a href="javascript:fnCategorySearch('${row.category}')">
							<c:if test="${row.category eq paramMap.searchCategory}"><span class="red">${row.category}</span></c:if>
							<c:if test="${row.category ne paramMap.searchCategory}">${row.category}</c:if>
							</a>
						</c:forEach>
						</c:if>
						
						</span>
						<c:if test="${paramMap.tabType eq 'btn_all_search'}">
						<select name="searchLocal" id="searchLocal" onchange="javascript:goPage(1);">
							<option value="">전체참가지역 ${fn:length(localList)}개</option>
							<c:forEach items="${localList}" var="row">
							<option value="${row.local}" <c:if test="${row.local eq paramMap.searchLocal}"> selected="selected"</c:if>>${row.local}</option>
							</c:forEach>
						</select>
						</c:if>
						<c:if test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
						<select name="searchLocal" id="searchLocal" onchange="javascript:goPage(1);">
							<option value="">전체참가지역</option>
							<c:if test="${not empty localList}">
								<c:forEach items="${fn:split(localList[0].local, '|')}" var="row" >
									<option value="${row}" <c:if test="${row eq paramMap.searchLocal}"> selected="selected"</c:if>>${row}</option>
								</c:forEach>
							</c:if>
						</select>
						</c:if>
					</div>
					<!--[Search end]-->
				</div>

				<div class="fr" style="margin-bottom:10px;">
					<a href="#" class="btn27 btnGray27 btn_page_print"><span>출력하기</span></a>
					<a href="#" class="btn27 btnGray27 btn_word_download"><span>MS 워드 편집</span></a>
					<a href="#" class="btn27 btnGray27 btn_excel_download"><span>MS 액셀 편집</span></a>
				</div>

				<div class="clear print_target" >
					<table width="100%" class="table04">
						<colgroup>
							<col style="width:5%;"/>
							<col style="width:40%;"/>
							<col style="width:auto;"/>
							<col style="width:auto;"/>
							<col style="width:10%;"/>
							<col style="width:auto;"/>
							<c:if test="${paramMap.tabType eq 'btn_all_search'}">
							<col style="width:auto;"/>
							<col style="width:6%;"/>
							</c:if>
						</colgroup>

						<caption>
							목록
						</caption>
						<thead>
							<c:choose>
								<c:when test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
									<tr>
										<th rowspan="2" scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">입찰일자</th>
										<th scope="col">카테고리</th>
										<th scope="col">투찰마감일자</th>
										<th scope="col">사정율</th>
									</tr>
									<tr>
										<th scope="col" class="th">발주처(실수요기관)</th>
										<th scope="col" class="th">지역</th>
										<th scope="col" class="th">기초금액</th>
										<th scope="col" class="th">예정가격</th>
										<th scope="col" class="th">하한율</th>
									</tr>
								</c:when>
								<c:otherwise>
									<tr>
										<th rowspan="2" scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">입찰일자</th>
										<th scope="col">카테고리</th>
										<th scope="col">사정율</th>
										<th scope="col">투찰지점</th>
										<th scope="col">사정편차</th>
										<th rowspan="2" scope="col">순위</th>
									</tr>
									<tr>
										<th scope="col" class="th">발주처(실수요기관)</th>
										<th scope="col" class="th">지역</th>
										<th scope="col" class="th">기초금액</th>
										<th scope="col" class="th">예정가격</th>
										<th scope="col" class="th">투찰가격</th>
										<th scope="col" class="th">기초대비율</th>
									</tr>
								</c:otherwise>
							</c:choose>
						</thead>
						<tbody>
						<c:if test="${not empty resultList}">
						<c:forEach items="${resultList}" var="row" varStatus="status">
							<tr>
								<td rowspan="2"><span><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></span></td>
								<td class="txt_l">
								<a href="#" class="blue btn_go_front_successbid_detail" asm-data="number=${row.number}">
								<b>${row.noticeName}</b>
								</a></td>
								<td><mr:formatDate type="long" value="${row.openBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
								<td>${row.category }</td>
								<c:choose>
									<c:when test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
										<td class="txt_r"><mr:formatDate type="long" value="${row.closeBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
										<td class="txt_r">${row.perLowLimit }~${row.perHighLimit}</td>
									</c:when>
									<c:otherwise>
										<td class="txt_r">${row.confirmRateStr}</td>
										<td class="txt_r">${row.soldRateStr}</td>
										<td class="txt_r">${row.bidDiffStr}</td>
										<td rowspan="2">
										<c:if test="${!empty row.joinCompanyCnt }">
											<c:choose>
												<c:when test="${not empty row.position }">
													<c:choose>
														<c:when test="${fn:indexOf(row.etc,'낙찰') != -1 }">
															<span class="blue2 bod_r">낙미<br/>(${row.position - 1 - row.joinCompanyCnt})</span>
														</c:when>
														<c:otherwise>
															${row.position}
														</c:otherwise>
													</c:choose>
												</c:when>
												<c:otherwise>-</c:otherwise>
											</c:choose>
										</c:if>
										
										</td>
									</c:otherwise>
								</c:choose>
								
							</tr>
							<tr>
								<td class="txt_l">${row.organOrder }</td>
								<td>${row.local }</td>
								<td class="txt_r"><b style="color:red"><fmt:formatNumber value="${row.basePrice}" pattern="#,###" /></b></td>
								<td class="txt_r"><fmt:formatNumber value="${row.prePrice}" pattern="#,###" /></td>
								<c:choose>
									<c:when test="${empty paramMap.tabType or paramMap.tabType eq 'notice'}">
										<td class="txt_r">${row.noticeLowLimit }</td>
									</c:when>
									<c:otherwise>
										<td class="txt_r"><b style="color:blue"><fmt:formatNumber value="${row.writePrice}" pattern="#,###" /></b></td>
										<td class="txt_r">${row.basicRateStr}</td>
									</c:otherwise>
								</c:choose>
								
							</tr>
						</c:forEach>
						</c:if>
						<c:if test="${empty resultList}">
							<tr>
							    
								<td class="txt_c" colspan="${paramMap.tabType eq 'notice' ? '6':'8'}">검색된 내용이 없습니다.</td>
							</tr>
						</c:if>
						</tbody>

					</table>
				</div>

				<!--[Paging]-->
				<div style="width:300px; padding-top:10px; margin:auto;">
					<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goPage"/>
					<div class="clear"></div>
				</div>
				<!--[Paging end]-->
			</div>
			<!--[List end]-->

		</div>
		<!--[내용 end]-->
		</form>

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->
		

	</div>

</div>


<div class="ad_common_popup" id="company_info" style="display: none;">

	<div class="ad_common_popupcont">

		<!--[타이틀]-->
		<div class="ad_popuptitle">
			${companyInfo.mpCName}
		</div>
		<!--[타이틀 end]-->

		<!--[내용]-->
		<div class="ad_popcont_div">

		<table width="200px;" class="table04">
			<caption>
				목록
			</caption>
		
			<tbody>
				<tr>
					<td class="tbg" style="width:90px;">사업자번호</td>
					<td>${companyInfo.mpBusyNum}</td>
				</tr>
				<tr>
					<td class="tbg"  style="width:90px;">대표자</td>
					<td>${companyInfo.mpPresident}</td>
				</tr>
				<tr>
					<td class="tbg" style="width:90px;">전화</td>
					<td>${companyInfo.mpManagerTel}</td>
				</tr>
				<tr>
					<td class="tbg" style="width:90px;">팩스</td>
					<td>${companyInfo.mpManagerFax}</td>
				</tr>
			</tbody>
		</table>

		</div>
		<!--[내용 end]-->

		<!--[팝업 닫기 버튼]-->
		<div class="ad_popup_close">
			<a href="#" class="btn31 btnBase31 bClose"><span>닫기</span></a>
		</div>
		<!--[팝업 닫기 버튼 end]-->

	</div>

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	
	//기업정보 클릭시
	$('.btn_show_company').bind('click', function(e) {
		e.preventDefault();
		 
		 $('#company_info').bPopup( {position: [250, 150]} );
	});
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		goPage(1);
	});
	
	// 닫기 버튼 바인딩
	$('.btn_close_popup').bind('click', function(e) {
		e.preventDefault();
		
		self.close();
	});

	// 시작 달력 설정
	ASM.comp.calendar('#startTimeInfo', {
		showOn : 'focus'
	});

	// 종료 달력 설정
	ASM.comp.calendar('#endTimeInfo', {
		showOn : 'focus'
	});
	
	
	// 조회버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		$('#mediaType').val('');
		$('#searchForm').submit();
	});

	// 시작 날짜 버튼 바인딩
	$('.btn_open_start_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').focus();
	});
	
	// 종료 날짜 버튼 바인딩
	$('.btn_open_end_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#endTimeInfo').focus();
	});
	
	// 기간 초기화 버튼 바인딩
	$('.btn_init_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').val('');
		$('#endTimeInfo').val('');
	});
	
	// 검색 기간 변경 바인딩
	$('#searchTime').bind('change', function(e) {
		
		var value = $(this).val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = '';
		
		if (value != '') {
			var endDate = new Date();
			var startDate = new Date();
			
			if (value == '1w') {
				startDate.setDate(startDate.getDate() - 7);
			} else if (value.indexOf('m') > -1) {
				var prev = Number(value.replace('m', ''));
				startDate.setMonth(startDate.getMonth() - prev);
			}
			
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getDate(), 2, '0');
			
			endDateStr += endDate.getFullYear();
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getMonth() + 1, 2, '0');
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getDate(), 2, '0');

		}

		$('#startTimeInfo').val(startDateStr);
		$('#endTimeInfo').val(endDateStr);
		
	});
	
	// 인쇄 버튼 바인딩
	$('.btn_page_print').bind('click', function(e) {
		e.preventDefault();
		
		ASM.print('.print_target');
	});

	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('excel');
		$('#searchForm').submit();
	});
	
	// 워드 다운로드 버튼 바인딩
	$('.btn_word_download').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('word');
		$('#searchForm').submit();
	});
	
	//입찰정보
	$('.notice').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('');
		$('#pageIndex').val(1);
		$('#searchCategory').val('');
		$('#tabType').val('notice');
		$('#searchLocal').val('');
		$('#searchForm').submit();
	});
	
	//전체보기 바인딩
	$('.btn_all_search').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('');
		$('#pageIndex').val(1);
		$('#searchCategory').val('');
		$('#tabType').val('btn_all_search');
		$('#searchLocal').val('');
		$('#searchForm').submit();
	});
	//1순위보기 바인딩
	$('.btn_1_search').bind('click', function(e) {
		e.preventDefault();
		
		$('#searchPosition').val(1);
		$('#pageIndex').val(1);
		$('#searchCategory').val('');
		$('#searchLocal').val('');
		$('#tabType').val('btn_1_search');
		$('#searchForm').submit();
	});
	
	// 사용자 낙찰정보 상세 바로가기 버튼 바인딩
	$('.btn_go_front_successbid_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 분석업체 상세 이동
		AdminFrontLink.successBidDetail(number);
	});
});

function goPage(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}

function fnCategorySearch(category){
	$('#pageIndex').val(1);
	$('#searchCategory').val(category);
	$('#searchForm').submit();
}


</script>
</body>
</html>
