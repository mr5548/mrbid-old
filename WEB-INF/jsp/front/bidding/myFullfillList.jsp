<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 사용자 > 이행율현황
 * @since 2015.11.09
 * @version 1.0
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout02">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle print_target">
		<!-- 18.05 만듬 -->
		<div class="sub_visual">
        	<div>
                <p class="tit">나의입찰실</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;나의입찰실&nbsp;&nbsp;>&nbsp;&nbsp;이행율현황</p>
            </div>
            
        </div>

		<div class="content_box">
			<table width="100%">

				<tbody>
					<tr>
						<td class="Sub_body012" valign="top">

							<!-- 탭영역 -->
							<jsp:include page="./include/myBidTab.jsp" >
								<jsp:param name="tabType" value="manage" />
							</jsp:include>

							<!--[검색정보 안내]-->
							<div class="div_margin14">

								<div class="content_ico_div3 div_margin10 tb_left">
									<%-- <span class="fb">총</span> <span class="blue2"><fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /></span> 건 --%>
									총 <strong><fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /></strong> 건
								</div>

							</div>
							<!--[검색정보 안내 end]-->

							<!--[조건검색]-->
							<div class="div_margin14 tb_top">
				
								<form name="searchForm" id="searchForm" method="post" action="/myboxManage.do">
									<input type="hidden" name="excelYn" id="excelYn" />
									<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
									
									<div class="fl">
	
										<!-- <span class="div_margin"> -->
										<span>
											<label for="">기간 : </label>
											<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime }"/>
										</span>
	
										<!-- <span class="div_margin"> -->
										<span>
											<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
											<a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a>
										</span>
	
										<!-- <span class="div_margin"> -->
										<span>
											<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
											<a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a>
										</span>
	
										<span class="search">
										
											<label for="">검색어 : </label>
											<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
											<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
											
											<%-- <a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /></a> --%>
											<a href="#" class="btn_go_search">검색</a>
										</span>
									</div>
	
									<div class="fr txt_pad3">
										<a href="#" class="btn_excel_download"><img src="${resourcePrefix}/images/common/mr_btn_xls.gif" align="absmiddle" alt="엑셀저장" /></a>
										<a href="#" class="btn_page_print"><img src="${resourcePrefix}/images/common/mr_btn_print.gif" align="absmiddle" alt="인쇄" /></a>
									</div>
	
									<div class="fr txt_pad3 div_margin">
<!-- 										<select name=""> -->
<!-- 											<option>계약전체보기</option> -->
<!-- 										</select> -->
	
										<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" id="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
										
									</div>
									<div class="clear"></div>

								</form>
								
							</div>
							<!--[조건검색 end]-->
					
							<div id="tabs${biddingManageList[0].mpNum}" class="tabs_box">
							  <ul class="tab_s tab_s01">
							    <li class="first"><a href="#tabs${biddingManageList[0].mpNum}-1">포인트지급대상</a></li>
							    <li class="last"><a href="#tabs${biddingManageList[0].mpNum}-2">기타</a></li>
							  </ul>
							  
							  <%-- <div class="cont_box" id="tabs${biddingManageList[0].mpNum}-1"> --%>
							  <div id="tabs${biddingManageList[0].mpNum}-1">
							<!--[검색목록]-->
							<table width="100%" class="table010 tb_10">
								<caption>목록</caption>
								<colgroup>
									<col style="width:5%;"/>
									<col style="width:25%;"/>
									<col style="width:auto;"/>
									<col style="width:6%;"/>
									<col style="width:6%;"/>
									<col style="width:6%;" title="입찰일시"/>
									<col style="width:8%;"/>
									<col style="width:8%;"/>
									<col style="width:8%;" title="가격편차"/>
									<col style="width:5%;"/>
									<col style="width:6%;"/>
									<col style="width:4%;"/>
									<col style="width:auto;"/>
								</colgroup>
								<thead>
									<tr>
										<th scope="col" class="bod_l">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">제시가격</th>
										<th scope="col">투찰가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">순위<br/>/업체수</th>
										<th scope="col">분석<br/>/영업</th>
										<th scope="col">투찰<br/>확인</th>
										<th scope="col" class="bod_r">투찰현황</th>
									</tr>
								</thead>

								<tbody>
									<c:choose>
										<c:when test="${!empty biddingManageTab1 }">
											<c:forEach var="biddingManage" items="${biddingManageTab1}" varStatus="status">
												<tr>
													<td class="bod_l">
														<asm.egov:pageItemNumber paginationInfo="${paginationInfoTab1 }" index="${status.index }" />
													</td>
													<td class="txt_l">${biddingManage.noticeName}<br/>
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
													<td>${biddingManage.shortName }</td>
													<td>${biddingManage.localName }</td>
													<td>${biddingManage.gugun }</td>
													<td><mr:formatDate type="long" value="${biddingManage.openBidTime }" view="simple" default="-"/></td>
													<td><fmt:formatNumber value="${biddingManage.mbPrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${biddingManage.bidPrice }" pattern="#,###" /></td>
													<td> 
														<c:choose>
															<c:when test="${!empty biddingManage.resultPrice && biddingManage.resultPrice gt 0
																			&& !empty biddingManage.mbPrice && biddingManage.mbPrice gt 0 }">
																<fmt:formatNumber value="${biddingManage.resultPrice - biddingManage.mbPrice }" pattern="#,###" />
															</c:when>
															<c:otherwise>-</c:otherwise>
														</c:choose>
			                                        </td>
			                                        <td>
			                                        <c:choose>
															<c:when test="${!empty biddingManage.bidGrade }">
																<c:choose>
																	<c:when test="${biddingManage.myBidGrade eq 1 }">낙찰</c:when>
																	<%-- <c:when test="${biddingManage.soldRate gt biddingManage.mySoldRate }">
																		${biddingManage.bidGrade -1 - biddingManage.joinCompanyCnt }
																	</c:when> --%>
																	<c:when test="${(biddingManage.noticeOrgan eq '1' or biddingManage.noticeOrgan eq '2' or biddingManage.noticeOrgan eq '9' or biddingManage.noticeOrgan eq '5' or biddingManage.noticeOrgan eq '15' or biddingManage.noticeOrgan eq '16' or biddingManage.noticeOrgan eq '17' or biddingManage.noticeOrgan eq '18' or biddingManage.noticeOrgan eq '19' or biddingManage.noticeOrgan eq '23' or biddingManage.noticeOrgan eq '24' or biddingManage.noticeOrgan eq '56') and biddingManage.soldRate gt biddingManage.mySoldRate and biddingManage.mySoldRate>0}">
																		<c:if test="${biddingManage.bidGrade<0}">${biddingManage.bidGrade}</c:if>
																		<c:if test="${biddingManage.bidGrade>0}">${biddingManage.bidGrade -1 - biddingManage.joinCompanyCnt+biddingManage.miCompanySize}</c:if>
																	</c:when>
																	<c:when test="${(biddingManage.noticeOrgan eq '4' or biddingManage.noticeOrgan eq '3' or biddingManage.noticeOrgan eq '6' or biddingManage.noticeOrgan eq '7' or biddingManage.noticeOrgan eq '10' or biddingManage.noticeOrgan eq '11' or biddingManage.noticeOrgan eq '12' or biddingManage.noticeOrgan eq '13') and biddingManage.soldRate gt biddingManage.mySoldRate}">
																		<c:if test="${biddingManage.bidGrade<0}">${biddingManage.bidGrade}</c:if>
																		<c:if test="${biddingManage.bidGrade>0}">${biddingManage.bidGrade-1}</c:if>
																	</c:when>
																	<c:otherwise>
																		${biddingManage.bidGrade}
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>-</c:otherwise>
														</c:choose>
			                                        <br/>/${biddingManage.joinCompanyCnt }</td>
			                                        <td>${biddingManage.analysisManagerName }<br/>${biddingManage.salesManagerName }</td>
			                                        <td><c:if test="${biddingManage.mbResult eq '1' || biddingManage.mbResult eq '2' }">√</c:if></td>
			                                        <td class="bod_r">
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
											<td colspan="13">조회결과가 없습니다.</td>
										</c:otherwise>
									</c:choose>
								</tbody>

							</table>
							<!--[검색목록 end]-->

							<!--[Paging]-->
							<!-- <div style="width:300px; padding-top:10px; margin:auto;"> -->
							<div class="page" style="margin-top:10px;">
								<div class="page_box">
									<ui:pagination paginationInfo = "${paginationInfoTab1}" type="front" jsFunction="goBiddingManageList"/>
									<div class="clear"></div>
								</div>
							</div>
							<!--[Paging end]-->
							
							</div>
							
							<!--[기타 탭 시작]-->
							<%-- <div class="cont_box" id="tabs${biddingManageList[0].mpNum}-2"> --%>
							<div id="tabs${biddingManageList[0].mpNum}-2">
							
							<table width="100%" class="table010 tb_10">
								<caption>목록</caption>
								<colgroup>
									<col style="width:5%;"/>
									<col style="width:25%;"/>
									<col style="width:auto;"/>
									<col style="width:6%;"/>
									<col style="width:6%;"/>
									<col style="width:6%;" title="입찰일시"/>
									<col style="width:8%;"/>
									<col style="width:8%;"/>
									<col style="width:8%;" title="가격편차"/>
									<col style="width:5%;"/>
									<col style="width:6%;"/>
									<col style="width:4%;"/>
									<col style="width:auto;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col" class="bod_l">번호</th>
										<th scope="col">공고명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">제시가격</th>
										<th scope="col">투찰가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">순위<br/>/업체수</th>
										<th scope="col">분석<br/>/영업</th>
										<th scope="col">투찰<br/>확인</th>
										<th scope="col" class="bod_r">투찰현황</th>
									</tr>
								</thead>

								<tbody>
									<c:choose>
										<c:when test="${!empty biddingManageTab2 }">
											<c:forEach var="biddingManage" items="${biddingManageTab2}" varStatus="status">
												<tr>
													<td class="bod_l">
														<asm.egov:pageItemNumber paginationInfo="${paginationInfoTab2 }" index="${status.index }" />
													</td>
													<td class="txt_l">${biddingManage.noticeName}<br/>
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
													<td>${biddingManage.licenseName }</td>
													<td>${biddingManage.localName }</td>
													<td>${biddingManage.gugun }</td>
													<td><mr:formatDate type="long" value="${biddingManage.openBidTime }" view="simple" default="-"/></td>
													<td><fmt:formatNumber value="${biddingManage.mbPrice }" pattern="#,###" /></td>
													<td><fmt:formatNumber value="${biddingManage.bidPrice }" pattern="#,###" /></td>
													<td> 
														<c:choose>
															<c:when test="${!empty biddingManage.resultPrice && biddingManage.resultPrice gt 0
																			&& !empty biddingManage.mbPrice && biddingManage.mbPrice gt 0 }">
																<fmt:formatNumber value="${biddingManage.resultPrice - biddingManage.mbPrice }" pattern="#,###" />
															</c:when>
															<c:otherwise>-</c:otherwise>
														</c:choose>
			                                        </td>
			                                        <td>${biddingManage.bidGrade }<br/>/${biddingManage.joinCompanyCnt }</td>
			                                        <td>${biddingManage.analysisManagerName }<br/>${biddingManage.salesManagerName }</td>
			                                        <td><c:if test="${biddingManage.mbResult eq '1' || biddingManage.mbResult eq '2' }">√</c:if></td>
			                                        <td class="bod_r">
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
											<td colspan="13">조회결과가 없습니다.</td>
										</c:otherwise>
									</c:choose>
								</tbody>
							</table>

							<!--[Paging]-->
							<%-- <div style="width:300px; padding-top:15px; margin:auto;border:1px solid red">
								<ui:pagination paginationInfo = "${paginationInfoTab2}" type="front" jsFunction="goBiddingManageList"/>
								<div class="clear"></div>
							</div> --%>
							<div class="page" style="margin-top:10px;">
								<div class="page_box">
									<ui:pagination paginationInfo = "${paginationInfoTab2}" type="front" jsFunction="goBiddingManageList"/>
									<div class="clear"></div>
								</div>
							</div>
							<!--[Paging end]-->
							
							</div>
							<!--[기타 탭 끝]-->
							</div>
							<!-- 탭 div -->

						</td>
						<!-- <td class="Sub_body011"></td> -->
					</tr>
					<!-- <tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr> -->
				</tbody>

			</table>
		</div>

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
var tabIndex = 0;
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
		goBiddingManageList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goBiddingManageList(1);
		}
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();

		$('#excelYn').val('Y');
		$('#searchForm').submit();
	});
	
	// 인쇄 버튼 바인딩
	$('.btn_page_print').bind('click', function(e) {
		e.preventDefault();
		
		ASM.print('.print_target');
	});
	
	// 개수 셀렉트박스 변경 바인딩
	$('#recordCountPerPage').bind('change', function(e) {
		goBiddingManageList(1);
	});
});

function goBiddingManageList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	
	$("#tabs${biddingManageList[0].mpNum}").bind('click', function(e) {
		e.preventDefault();
		var selectedTab = $("#tabs${biddingManageList[0].mpNum}").tabs('option','active');
		
		if(tabIndex!=selectedTab){
			$('#pageIndex').val(1);
		}
		
		tabIndex = selectedTab;
	});
	
	$('#searchForm').submit();
}
</script>

</body>
</html>