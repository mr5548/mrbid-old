<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<table class="layout">

	<tr>
		<td class="lay_td01" valign="top" colspan="2">

			<!--[Top]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminTop.jsp" />
			<!--[Top End]-->

		</td>
	</tr>

	<tr>
		<td class="lay_td02" valign="top">
			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			<!--[Left End]-->
		</td>


		<td class="lay_td03" valign="top">

			<!--[body]-->
			<div class="body">
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name }</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/bidding/manage.do">
					<input type="hidden" name="biddingType" id="biddingType" value="${paramMap.biddingType }" />
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
<!-- 							<label for="">공고 타입 : </label>
							<select name="">
								<option value="">시설</option>
							</select>
 -->	
							<label for="">분석 담당자 : </label>
							<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
	
							<label for="">영업 담당자 : </label>
							<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
							<label for="">종목 : </label>${paramMap.license }
							<%-- <webcmm:combo items="${licenseList }" type="select" name="license" selected="${paramMap.license }" /> --%>
							<select name="license">
							<c:forEach var="licenseCode" items="${licenseList}" varStatus="status">
							<option value="${licenseCode.code}" ${licenseCode.code eq paramMap.license ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
							</c:forEach>
							</select>
	
							<label for="">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							<label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq" onchange="goBiddingManageList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.server_seq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.server_seq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
							
						</div>
	
						<div>
							
							<label for="">기간 : </label>
							
<!-- 							<select name=""> -->
<!-- 								<option value="">등록마감</option> -->
<!-- 								<option value="">투찰마감</option> -->
<!-- 								<option value="">개찰일시</option> -->
<!-- 							</select> -->
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime }"/>
							
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							<span><a href="#" class="btn_init_calendar"><img src="${resourcePrefix}/images/common/an_btn_reset.gif" align="absmiddle" alt="초기화" /></a></span>
	
							<label for="">검색어 : </label>
							
							<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
							
							<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
	
							<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
						</div>
						
					</div>
					<!--[Search area end]-->
					
					<!--[Content area]-->
					<div class="cont_box">
					
						<!--[Tab]-->
						<div class="tabs01">
							<ul>
								<li <c:if test="${empty paramMap.biddingType }">class="current"</c:if>>
									<a href="#" class="btn_go_bidding_type_search" asm-data="biddingType="><span>전체</span></a>
								</li>
								<li <c:if test="${paramMap.biddingType eq 'bidding'}">class="current"</c:if>>
									<a href="#" class="btn_go_bidding_type_search" asm-data="biddingType=bidding"><span>투찰</span></a>
								</li>
								<li <c:if test="${paramMap.biddingType eq 'offerNotBidding'}">class="current"</c:if>>
									<a href="#" class="btn_go_bidding_type_search" asm-data="biddingType=offerNotBidding"><span>제시가불투찰</span></a>
								</li>
								<li <c:if test="${paramMap.biddingType eq 'biddingNot'}">class="current"</c:if>>
									<a href="#" class="btn_go_bidding_type_search" asm-data="biddingType=biddingNot"><span>미투찰</span></a>
								</li>
								<li <c:if test="${paramMap.biddingType eq 'biddingSelf'}">class="current"</c:if>>
									<a href="#" class="btn_go_bidding_type_search" asm-data="biddingType=biddingSelf"><span>임의투찰</span></a>
								</li>
								<li <c:if test="${paramMap.biddingType eq 'biddingCancel'}">class="current"</c:if>>
									<a href="#" class="btn_go_bidding_type_search" asm-data="biddingType=biddingCancel"><span>참가불가</span></a>
								</li>
							</ul>
						</div>
						<div class="clear"></div>
						<!--[Tab end]-->
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
								<c:if test="${empty paramMap.biddingType}">
								(투찰:<fmt:formatNumber value="${empty biddingManageCountInfo.biddingCnt ? 0:biddingManageCountInfo.biddingCnt}" pattern="#,###" />건 / 
								제시가불투찰:<fmt:formatNumber value="${empty biddingManageCountInfo.offerNotBiddingCnt ? 0:biddingManageCountInfo.offerNotBiddingCnt}" pattern="#,###" />건 /
								미투찰:<fmt:formatNumber value="${empty biddingManageCountInfo.biddingNotCnt ? 0:biddingManageCountInfo.biddingNotCnt}" pattern="#,###" />건 /
								임의투찰:<fmt:formatNumber value="${empty biddingManageCountInfo.biddingSelfCnt ? 0:biddingManageCountInfo.biddingSelfCnt}" pattern="#,###" />건 /
								참가불가:<fmt:formatNumber value="${empty biddingManageCountInfo.biddingCancelCnt ? 0:biddingManageCountInfo.biddingCancelCnt}" pattern="#,###" />건)
								</c:if>
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
								<%--<a href="#" class="btn27 btnGray27 btn_oepn_bidding_analysis_layer"><span>투찰통계보기</span></a>--%>
							
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="10%"/>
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
									<col width="3%"/>
									<col width=""/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">업체명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">관내</th>
										<th scope="col">입찰일시</th>
										<th scope="col">공고번호</th>
										<th scope="col">제시가격</th>
										<th scope="col">투찰가격</th>
										<th scope="col">가격편차</th>
										<th scope="col">순위<br/>/업체수</th>
										<th scope="col">분석담당자<br/>영업담당자</th>
										<th scope="col">투찰<br/>확인</th>
										<th scope="col" class="bg">투찰현황</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty biddingManageList }">
											<c:forEach var="biddingManage" items="${biddingManageList }" varStatus="status">
												<tr>
													<td class="txt_pad" <c:if test="${biddingManage.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
													<td class="txt_pad">
														<a href="#" class="blue btn_go_analysis_company_detail" asm-data="mpNum=${biddingManage.mpNum }">
															<c:choose>
																<c:when test="${biddingManage.mpFlag eq 0}">
																	<span class="gray">${biddingManage.mpCName}</span>
																</c:when>
																<c:when test="${biddingManage.mpFlag eq 1}">
																	<span class="blue">${biddingManage.mpCName}</span>
																</c:when>
																<c:when test="${biddingManage.mpFlag eq 2}">
																	<span class="brown">${biddingManage.mpCName}</span>
																</c:when>
																<c:when test="${biddingManage.mpFlag eq 3}">
																	<span class="red">${biddingManage.mpCName}</span>
																</c:when>
																<c:when test="${biddingManage.mpFlag eq 4}">
																	<span class="green">${biddingManage.mpCName}</span>
																</c:when>
																<c:otherwise>
																${biddingManage.mpCName}
																</c:otherwise>
															</c:choose>
														</a>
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
														${biddingManage.noticeNumber }<c:if test="${!empty biddingManage.noticeChasu }">-${biddingManage.noticeChasu }</c:if>
														<mr:noticeIcon contractMethod="${biddingManage.contractMethod }"
																		noticeType="${biddingManage.noticeType }"
																		bidType="${biddingManage.bidType }"
																		explainLimit="${biddingManage.explainLimit }"
																		coWorkAccept="${biddingManage.coWorkAccept }"
																		coWorkAcceptClose="${biddingManage.coWorkAcceptClose }"/>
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
													<td class="txt_pad">
														<c:choose>
															<c:when test="${!empty biddingManage.bidGrade }">
																<c:choose>
																	<c:when test="${biddingManage.bidGrade eq 1 }">낙찰</c:when>
																	<%-- <c:when test="${biddingManage.soldRate gt biddingManage.mySoldRate }">
																		${biddingManage.bidGrade -1 - biddingManage.joinCompanyCnt }
																	</c:when>
																	<c:otherwise>
																		${biddingManage.bidGrade}
																	</c:otherwise> --%>
																	<c:when test="${(biddingManage.noticeOrgan eq '1' or biddingManage.noticeOrgan eq '2' or biddingManage.noticeOrgan eq '9' or biddingManage.noticeOrgan eq '5' or biddingManage.noticeOrgan eq '15' or biddingManage.noticeOrgan eq '16' or biddingManage.noticeOrgan eq '17' or biddingManage.noticeOrgan eq '18' or biddingManage.noticeOrgan eq '19' or biddingManage.noticeOrgan eq '23' or biddingManage.noticeOrgan eq '24' or biddingManage.noticeOrgan eq '56') and biddingManage.soldRate gt biddingManage.mySoldRate and biddingManage.mySoldRate>0 }">
																		<c:if test="${biddingManage.bidGrade<0}">${biddingManage.bidGrade}</c:if>
																		<c:if test="${biddingManage.bidGrade>0}">${biddingManage.bidGrade -1 - biddingManage.joinCompanyCnt + biddingManage.miCompanySize}</c:if>
																	</c:when>
																	
																	<c:when test="${(biddingManage.noticeOrgan eq '4' or biddingManage.noticeOrgan eq '3' or biddingManage.noticeOrgan eq '6' or biddingManage.noticeOrgan eq '7' or biddingManage.noticeOrgan eq '10' or biddingManage.noticeOrgan eq '11' or biddingManage.noticeOrgan eq '12' or biddingManage.noticeOrgan eq '13') and biddingManage.soldRate gt biddingManage.mySoldRate }">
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
													<br/>/${biddingManage.joinCompanyCnt }													
													</td>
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
												<td class="txt_pad" colspan="14">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goBiddingManageList"/>
							<div class="clear"></div>
						</div>
						<!--[Paging end]-->
	
					</div>
					<!--[Content area end]-->
				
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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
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

	// 지역 조회 셀렉트 박스 변경 바인딩
	$('#local1').bind('change', function(e) {
		
		// local2는 삭제
		$('#local2').remove();
		
		var value = $(this).val();
		
		// 값이 없거나 전국인 경우
		if (value == '' || value == '0000') {
			return false;
		}
		
		// 시군구 조회시 시도 코드의 앞 2자리만 사용
		value = value.substring(0, 2);
		
		// 시군구 데이터 조회 요청
		ASM.ajax.get('/common/code/local/sigungu2.json', {
			enableMessage : false,
			data : {
				sido : value
			},
			success : function(data, processResult) {
				
				var sigunguList = data.sigunguList;
				console.log(sigunguList);
				
				if (sigunguList.length > 0) {
					
					var $select = $('<select/>');
					
					// 시군구 셀렉트 박스 생성
					$select.attr({
						name : 'local2',
						id : 'local2'
					});
					
					$select.append($('<option/>').attr({ value : '' }).text('전체'));
					
					for (var i = 0; i < sigunguList.length; i++) {
						
						// 시군구만큼 옵션 생성
						var sigungu = sigunguList[i];
						var $option = $('<option />');
						
						$option.attr({
							value : sigungu.code
						}).text(sigungu.name);
						
						$select.append($option);
					}
					
					$('#local1').after($select);
				}
			}
		});
			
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

	// 분석업체 상세 바로가기 버튼 바인딩
	$('.btn_go_analysis_company_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		// 분석업체 상세 이동
		AdminLink.analysisCompanyDetail(mpNum);
	});
	
	// 투찰 타입 검색
	$('.btn_go_bidding_type_search').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var biddingType = ASM.getParameter('biddingType', data);
		
		$('#biddingType').val(biddingType);
		
		goBiddingManageList(1);
	});
	
	// 투찰 통계 보기 버튼 바인딩
	$('.btn_oepn_bidding_analysis_layer').bind('click', function(e) {
		e.preventDefault();
		
		ASM.ajax.layer({
			url : '/admin/analysis/bidding/manage/count.do',
			data : {
				biddingType : '${paramMap.biddingType }',
				pageIndex : '${paramMap.pageIndex }',
				analysisManagerIdx : '${paramMap.analysisManagerIdx }',
				businessManagerIdx : '${paramMap.businessManagerIdx }',
				searchTime : '${paramMap.searchTime }',
				startTimeInfo : '${paramMap.startTimeInfo }',
				endTimeInfo : '${paramMap.endTimeInfo }',
				searchType : '${paramMap.searchType }',
				searchKeyword : '${paramMap.searchKeyword }',
				license : '${paramMap.license}',
				local1 : '${paramMap.local1}',
				local2 : '${paramMap.local2}'
			}
		});
	});
});

function goBiddingManageList(pageIndex) {
	$.blockUI({message: "processing..."});
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>