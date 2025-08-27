<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 이행율현황 > 상세조회
 * @since 2015.10.22.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>
<div class="ad_common_popup">
<div class="ad_common_popupcont">
<table class="layout">
	<tr>
		<td class="lay_td03" valign="top">
			<!--[body]-->
			<div class="body">
				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line">상세조회</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<form name="searchForm" id="searchForm" method="post" action="/admin/point/manage.do">
					<input type="hidden" name="subpageIndex" id="subpageIndex" value="${paginationInfoTab1.currentPageNo}" />
					<input type="hidden" name="subrecordCountPerPage" id="subrecordCountPerPage" value="${paramMap.subrecordCountPerPage}"/>
					<input type="hidden" name="idx" value="${paramMap.idx}" />
					<input type="hidden" name="searchYearMonth1" value="${param.searchYearMonth1}"/>
					<input type="hidden" name="searchYearMonth2" value="${param.searchYearMonth2}"/>
					<input type="hidden" name="searchKeyword" value="${param.searchKeyword}"/>
				
					<!--[Search area]-->
					<div class="search_box" style="text-align:left">
	
						<div style="margin-bottom:10px;">
							<label for="">분석 담당자 : </label>
							<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
	
							<label for="">영업 담당자 : </label>
							<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
							
						</div>
	
						<div>
							<label for="">기간 : </label>
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime }"/>
							
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							<span><a href="#" class="btn_init_calendar"><img src="${resourcePrefix}/images/common/an_btn_reset.gif" align="absmiddle" alt="초기화" /></a></span>
							<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
						</div>
						
						<div style="margin-top:10px;">
						    <c:set var="sum_fillchk" value="${(resultList[0].fillChk0+resultList[0].fillChk1+resultList[0].fillChk2)}"/>
							<span class="fb">총공고수 : </span><span style="color:blue;"><fmt:formatNumber value="${sum_fillchk}" pattern="#,###" /></span>
						     &nbsp;&nbsp;<span class="fb">미투찰 : </span><span style="color:red;"><fmt:formatNumber value="${resultList[0].fillChk0}" pattern="#,###" /></span>
						     &nbsp;&nbsp;<span class="fb">제시가투찰: </span><span style="color:green;"><fmt:formatNumber value="${resultList[0].fillChk1}" pattern="#,###" /></span>
						     &nbsp;&nbsp;<span class="fb">이행(투찰): </span><span style="color:green;"><fmt:formatNumber value="${resultList[0].fillChk2}" pattern="#,###" /></span>
						     &nbsp;&nbsp;<span class="fb">이행율: </span><span style="color:green;"><fmt:formatNumber value="${resultList[0].tRate}" pattern="#,###" />%</span>
							&nbsp;&nbsp;
						</div>
						
					</div>
					<!--[Search area end]-->
					
					<div id="tabs${biddingManageList[0].mpNum}">
					  <ul>
					    <li><a href="#tabs${biddingManageList[0].mpNum}-1">포인트지급대상</a></li>
					    <li><a href="#tabs${biddingManageList[0].mpNum}-2">기타</a></li>
					  </ul>
					
					<!--[Content area]-->
					<div class="cont_box" id="tabs${biddingManageList[0].mpNum}-1">
						<!--[Table content area]-->
						<div class="table_box">
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfoTab1.totalRecordCount }" pattern="#,###" /> 건
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<webcmm:combo items="${recordCountPerPageList}" type="select" name="subrecordCountPerPage1" id="subrecordCountPerPage1" selected="${paramMap.subrecordCountPerPage}" onchange="goBiddingManageList(1);"/>
							</div>
							
							<table class="table01" width="100%">
								<colgroup>
									<col width="5%"/>
									<col width="15%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="6%"/>
									<col width="8%"/>
									<col width="auto"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
								
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">제시가격</th>
										<th scope="col">투찰가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">순위<br/>/업체수</th>
										<th scope="col">분석담당<br/>영업담당</th>
										<th scope="col">투찰<br/>확인</th>
										<th scope="col" class="bg">투찰<br/>현황</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty biddingManageTab1}">
											<c:forEach var="biddingManage" items="${biddingManageTab1}" varStatus="status">
												<tr>
													<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfoTab1 }" index="${status.index }" /></td>
													<td class="txt_pad" style="text-align:left">${biddingManage.noticeName}<br/>
													${biddingManage.noticeNumber }<c:if test="${!empty biddingManage.noticeChasu }">-${biddingManage.noticeChasu }</c:if>
														<mr:noticeIcon contractMethod="${biddingManage.contractMethod }"
																		noticeType="${biddingManage.noticeType }"
																		bidType="${biddingManage.bidType }"
																		explainLimit="${biddingManage.explainLimit }"
																		coWorkAccept="${biddingManage.coWorkAccept }"
																		coWorkAcceptClose="${biddingManage.coWorkAcceptClose }"/>
														
														<c:if test="${biddingManage.mbPrice gt 0 && biddingManage.resultPrice eq biddingManage.mbPrice }">
															<br/><font color='red'>(낙찰)</font>
														</c:if>
													</td>
													<td class="txt_pad">
														${biddingManage.licenseName }
													</td>
													<td class="txt_pad">
														${biddingManage.localName }
													</td>
													<td class="txt_pad">
														${biddingManage.gugun }
													</td>
													<td class="txt_pad">
														<mr:formatDate type="long" value="${biddingManage.openBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad">
														<fmt:formatNumber value="${biddingManage.mbPrice }" pattern="#,###" />
													</td>
													<td class="txt_pad">
														<fmt:formatNumber value="${biddingManage.bidPrice }" pattern="#,###" />
													</td>
													<td class="txt_pad">
														<c:choose>
															<c:when test="${!empty biddingManage.resultPrice && biddingManage.resultPrice gt 0
																			&& !empty biddingManage.mbPrice && biddingManage.mbPrice gt 0 }">
																<fmt:formatNumber value="${biddingManage.resultPrice - biddingManage.mbPrice }" pattern="#,###" />
															</c:when>
															<c:otherwise>-</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">${biddingManage.bidGrade }<br/>/${biddingManage.joinCompanyCnt }</td>
													<td class="txt_pad">
														${biddingManage.analysisManagerName }<br/>${biddingManage.salesManagerName }
													</td>
													<td class="txt_pad">
														<c:if test="${biddingManage.mbResult eq '1' || biddingManage.mbResult eq '2' }">√</c:if>
													</td>
													<td class="txt_pad">
														<c:choose>
															<c:when test="${biddingManage.mbPrice eq 0 && (biddingManage.bidPrice eq 0 || empty biddingManage.bidPrice )}">
																<c:choose>
																	<c:when test="${!empty biddingManage.mbMemo }">
																		<a href="#" title="메모 : ${biddingManage.mbMemo }"><font color="#800040">참가불가</font></a>
																	</c:when>
																	<c:otherwise>
																		<font color="orange">미제시</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:when test="${!empty biddingManage.mbPrice && biddingManage.mbPrice ne 0 && !empty biddingManage.bidPrice }">
																<c:choose>
																	<c:when test="${biddingManage.bidPrice - biddingManage.mbPrice >= 1000 }">
																		<font color="red">제시가불투찰</font>
																	</c:when>
																	<c:when test="${biddingManage.bidPrice - biddingManage.mbPrice <= -1000 }">
																		<font color="red">제시가불투찰</font>
																	</c:when>
																	<c:otherwise>
																		<font color="blue">투찰</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:when test="${!empty biddingManage.mbPrice && biddingManage.mbPrice ne 0 && empty biddingManage.bidPrice }">
																<font color="red">미투찰</font>
															</c:when>
															<c:when test="${(empty biddingManage.mbPrice || biddingManage.mbPrice eq 0) && !empty biddingManage.bidPrice }">
																<font color="orange">임의투찰</font>
															</c:when>
															<c:otherwise>
																<c:if test="${not empty biddingManage.mbPrice && biddingManage.mbPrice ne 0}">|${biddingManage.mbPrice }</c:if>
																<c:if test="${not empty biddingManage.bidPrice && biddingManage.bidPrice ne 0}"><br/>|${biddingManage.bidPrice }</c:if>
																미제시
															</c:otherwise>
														</c:choose>
													</td>
												</tr>
											</c:forEach>
											
											
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="13">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
							</table>
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfoTab1}" type="admin" jsFunction="goBiddingManageList"/>
							<div class="clear"></div>
						</div>
						<!--[Paging end]-->
	
					</div>
					<!--[Content area end]-->
					
					<!-- tab2(기타) start -->
					<div class="cont_box" id="tabs${biddingManageList[0].mpNum}-2">
						<!--[Table content area]-->
						<div class="table_box">
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfoTab2.totalRecordCount }" pattern="#,###" /> 건
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<webcmm:combo items="${recordCountPerPageList}" type="select" name="subrecordCountPerPage2" id="subrecordCountPerPage2" selected="${paramMap.subrecordCountPerPage }" onchange="goBiddingManageList(1);"/>
							</div>
							
							<table class="table01" width="100%">
								<colgroup>
									<col width="5%"/>
									<col width="15%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="7%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="8%"/>
									<col width="6%"/>
									<col width="8%"/>
									<col width="auto"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
								
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">제시가격</th>
										<th scope="col">투찰가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">순위<br/>/업체수</th>
										<th scope="col">분석담당<br/>영업담당</th>
										<th scope="col">투찰<br/>확인</th>
										<th scope="col" class="bg">투찰<br/>현황</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty biddingManageTab2}">
											<c:forEach var="biddingManage" items="${biddingManageTab2}" varStatus="status">
												<tr>
													<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfoTab2 }" index="${status.index }" /></td>
													<td class="txt_pad" style="text-align:left">${biddingManage.noticeName}<br/>
													${biddingManage.noticeNumber }<c:if test="${!empty biddingManage.noticeChasu }">-${biddingManage.noticeChasu }</c:if>
														<mr:noticeIcon contractMethod="${biddingManage.contractMethod }"
																		noticeType="${biddingManage.noticeType }"
																		bidType="${biddingManage.bidType }"
																		explainLimit="${biddingManage.explainLimit }"
																		coWorkAccept="${biddingManage.coWorkAccept }"
																		coWorkAcceptClose="${biddingManage.coWorkAcceptClose }"/>
														
														<c:if test="${biddingManage.mbPrice gt 0 && biddingManage.resultPrice eq biddingManage.mbPrice }">
															<br/><font color='red'>(낙찰)</font>
														</c:if>
													</td>
													<td class="txt_pad">
														${biddingManage.licenseName }
													</td>
													<td class="txt_pad">
														${biddingManage.localName }
													</td>
													<td class="txt_pad">
														${biddingManage.gugun }
													</td>
													<td class="txt_pad">
														<mr:formatDate type="long" value="${biddingManage.openBidTime }" view="simple" default="-"/>
													</td>
													<td class="txt_pad">
														<fmt:formatNumber value="${biddingManage.mbPrice }" pattern="#,###" />
													</td>
													<td class="txt_pad">
														<fmt:formatNumber value="${biddingManage.bidPrice }" pattern="#,###" />
													</td>
													<td class="txt_pad">
														<c:choose>
															<c:when test="${!empty biddingManage.resultPrice && biddingManage.resultPrice gt 0
																			&& !empty biddingManage.mbPrice && biddingManage.mbPrice gt 0 }">
																<fmt:formatNumber value="${biddingManage.resultPrice - biddingManage.mbPrice }" pattern="#,###" />
															</c:when>
															<c:otherwise>-</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">${biddingManage.bidGrade }<br/>/${biddingManage.joinCompanyCnt }</td>
													<td class="txt_pad">
														${biddingManage.analysisManagerName }<br/>${biddingManage.salesManagerName }
													</td>
													<td class="txt_pad">
														<c:if test="${biddingManage.mbResult eq '1' || biddingManage.mbResult eq '2' }">√</c:if>
													</td>
													<td class="txt_pad">
														<c:choose>
															<c:when test="${biddingManage.mbPrice eq 0 && (biddingManage.bidPrice eq 0 || empty biddingManage.bidPrice )}">
																<c:choose>
																	<c:when test="${!empty biddingManage.mbMemo }">
																		<a href="#" title="메모 : ${biddingManage.mbMemo }"><font color="#800040">참가불가</font></a>
																	</c:when>
																	<c:otherwise>
																		<font color="orange">미제시</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:when test="${!empty biddingManage.mbPrice && biddingManage.mbPrice ne 0 && !empty biddingManage.bidPrice }">
																<c:choose>
																	<c:when test="${biddingManage.bidPrice - biddingManage.mbPrice >= 1000 }">
																		<font color="red">제시가불투찰</font>
																	</c:when>
																	<c:when test="${biddingManage.bidPrice - biddingManage.mbPrice <= -1000 }">
																		<font color="red">제시가불투찰</font>
																	</c:when>
																	<c:otherwise>
																		<font color="blue">투찰</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:when test="${!empty biddingManage.mbPrice && biddingManage.mbPrice ne 0 && empty biddingManage.bidPrice }">
																<font color="red">미투찰</font>
															</c:when>
															<c:when test="${(empty biddingManage.mbPrice || biddingManage.mbPrice eq 0) && !empty biddingManage.bidPrice }">
																<font color="orange">임의투찰</font>
															</c:when>
															<c:otherwise>
																<c:if test="${not empty biddingManage.mbPrice && biddingManage.mbPrice ne 0}">|${biddingManage.mbPrice }</c:if>
																<c:if test="${not empty biddingManage.bidPrice && biddingManage.bidPrice ne 0}"><br/>|${biddingManage.bidPrice }</c:if>
																미제시
															</c:otherwise>
														</c:choose>
													</td>
												</tr>
											</c:forEach>
											
											
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="13">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
							</table>
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfoTab2}" type="admin" jsFunction="goBiddingManageList"/>
							<div class="clear"></div>
						</div>
						<!--[Paging end]-->
	
					</div>
					<!--// tab2 end -->
					</div>
				</form>
			</div>
			<!--[body End]-->

		</td>
	</tr>

	<tr>
		<td class="lay_td04" valign="top" colspan="2">
			<!--[Footer]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminFooter.jsp" />
			<!--[Footer End]-->
		</td>
	</tr>

</table>
</div>
</div>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script type="text/javascript">
$(document).ready(function() {
	$( "#tabs${biddingManageList[0].mpNum}" ).tabs();
	
	// 시작 달력 설정
	ASM.comp.calendar('#startTimeInfo', {
		showOn : 'focus'
	}); 

	// 종료 달력 설정
	ASM.comp.calendar('#endTimeInfo', {
		showOn : 'focus'
	});
	
	$('#ui-datepicker-div').appendTo($('.ad_common_popup'));
	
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
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		goBiddingManageList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goBiddingManageList(1);
		}
	});
});

function goBiddingManageList(pageIndex) {
	
	var selectedTab = $("#tabs${biddingManageList[0].mpNum}").tabs('option','active');
	var selectPage = "";
	if(selectedTab==0){
		selectPage = $("#subrecordCountPerPage1").val();
	}else{
		selectPage = $("#subrecordCountPerPage2").val();
	}
	
	$('#subrecordCountPerPage').val(selectPage);
	$('#subpageIndex').val(pageIndex);
	var f = document.searchForm;
	var idx = f.idx.value;
	
	ASM.ajax.post('/admin/point/manage.do', {
		data : $("#searchForm").serialize(),
		success : function(data) {  
			$("#listDiv"+idx).html(data);
			$("#listDiv"+idx).show();
			$("#divBtn1"+idx).hide();
			$("#divBtn2"+idx).show();
			return;
		}
	});
}
</script>

</body>
</html>