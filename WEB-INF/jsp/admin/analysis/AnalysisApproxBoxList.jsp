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

				<form name="searchForm" id="searchForm" method="get" action="${paramMap.action }">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
							<label for="">공고 타입 : </label>
							<select name="">
								<option value="">시설</option>
							</select>
							<label for="analysisManagerIdx">분석 담당자 : </label>
							<c:choose>
								<c:when test="${paramMap.action eq '/admin/analysis/approx/my/box.do'}">
									<c:if test="${adminStaff.partNum eq '2'}"><strong>${adminStaff.name}</strong></c:if>
									<c:if test="${adminStaff.partNum ne '2'}">
									<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" id="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }"  />	
									</c:if>
								</c:when>
								<c:otherwise>
								<select name="analysisManagerIdx">
									<c:forEach var="analysisManager" items="${analysisManagerList}" varStatus="status" >
										<c:if test="${analysisManager.code ne '223'}">
										<option value="${analysisManager.code}" <c:if test="${analysisManager.code eq paramMap.analysisManagerIdx}">selected</c:if>>${analysisManager.name}</option>
										</c:if>
									</c:forEach>
								</select>
								</c:otherwise>
							</c:choose>
	
							<label for="businessManagerIdx">영업 담당자 : </label>
							<c:choose>
								<c:when test="${paramMap.action eq '/admin/analysis/approx/my/box.do'}">
									<c:if test="${adminStaff.partNum eq '12'}"><strong>${adminStaff.name}</strong></c:if>
									<c:if test="${adminStaff.partNum ne '12'}">
									<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" id="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
									</c:if>
								</c:when>
								<c:otherwise>
								<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" id="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
								</c:otherwise>
							</c:choose>
							
							<label for="position">순위 : </label>
							<webcmm:combo items="${searchRankList }" type="select" name="position" id="position" selected="${paramMap.position }" />
	
							<label for="local1">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							
							<label for="position">최종낙찰 : </label>
							<input type="checkbox" name="finalYn" value="Y" <c:if test="${paramMap.finalYn eq 'Y'}">checked</c:if>/>
														
							<label for="server_seq"> 사용사이트:</label>
		                    <select name="server_seq" id="server_seq" onchange="goApproxBoxList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.server_seq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.server_seq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
						</div>
	
						<div>
							
							<label for="searchTime">기간 : </label>
							
<!-- 							<select name=""> -->
<!-- 								<option value="">등록마감</option> -->
<!-- 								<option value="">투찰마감</option> -->
<!-- 								<option value="">개찰일시</option> -->
<!-- 							</select> -->
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" name="searchTime" selected="${paramMap.searchTime }" />
							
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
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
							</div>
							${paramMap.vipTest}
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							
								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
							
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th width="30px">번호</th>
										<th>업체명</th>
										<th>낙찰업체명</th>
										<th>면허</th>
										<th>지역</th>
										<th width="30px">도내</th>
										<th>입찰일시</th>
										<th>공고번호</th>
										<th>낙찰하한가</th>
										<th>낙찰가</th>
										<th>제시가격</th>
										<th>가격편차</th>
										<th>분석담당자<br>(영/분)</th>
										<th class="bg" width="30px">순위</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty approxBoxList }">
											<c:forEach var="approxBox" items="${approxBoxList }" varStatus="status">
												<tr>
													<td class="txt_pad" <c:if test="${approxBox.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
													<td class="txt_pad">
													<a href="/admin/analysis/company/manage/detail.do?mpNum=${approxBox.mpNum }" target="blank">
													<c:if test="${approxBox.isImportance eq 'Y'}">
														<img src="${resourcePrefix }/images/common/icon/icon_star_on.gif" alt="" />
													</c:if>
													<strong>
													<c:choose>
														<c:when test="${approxBox.mpFlag eq 0}">
															<span class="gray">${approxBox.mpCName}</span>
														</c:when>
														<c:when test="${approxBox.mpFlag eq 1}">
															<span class="blue">${approxBox.mpCName}</span>
														</c:when>
														<c:when test="${approxBox.mpFlag eq 2}">
															<span class="brown">${approxBox.mpCName}</span>
														</c:when>
														<c:when test="${approxBox.mpFlag eq 3}">
															<span class="red">${approxBox.mpCName}</span>
														</c:when>
														<c:when test="${approxBox.mpFlag eq 4}">
															<span class="green">${approxBox.mpCName}</span>
														</c:when>
														<c:otherwise>
														${approxBox.mpCName}
														</c:otherwise>
													</c:choose>
													</strong>
														<br/>
													</a>
															${approxBox.mpBusyNum }
													</td>
													<td class="txt_pad">
														${approxBox.companyName}
														<br/>${approxBox.companyNumber}
														<c:if test="${!empty approxBox.nfCompanyName and approxBox.companyName ne approxBox.nfCompanyName}">
														<br/>
														<font color="red">${approxBox.nfCompanyName}
														<br/>${approxBox.nfCompanyNumber}</font>
														</c:if>
													</td>
													<td class="txt_pad">${approxBox.licenseName}</td>
													<td class="txt_pad">${approxBox.localName}</td>
													<td class="txt_pad">${approxBox.sido}</td>
													<td class="txt_pad"><mr:formatDate type="long" value="${approxBox.openBidTime}" view="simple" default="-"/></td>
													<td class="txt_pad">
														<a href="#" class="blue btn_go_front_successbid_detail" asm-data="number=${approxBox.number}">
															<strong>${approxBox.noticeNumber}<c:if test="${!empty approxBox.noticeChasu}">-${approxBox.noticeChasu}</c:if></strong>
														</a>
													</td>
													<td class="txt_pad"><fmt:formatNumber value="${approxBox.limitPrice}" pattern="#,###" /></td>
													<td class="txt_pad"><fmt:formatNumber value="${approxBox.resultPrice}" pattern="#,###" /></td>
													<td class="txt_pad">
														<c:choose>
															<c:when test="${paramMap.vipTest eq 'vipTest'}">
															<fmt:formatNumber value="${approxBox.mbTprice}" pattern="#,###" />
															</c:when>
															<c:otherwise>
															<fmt:formatNumber value="${approxBox.mbPrice}" pattern="#,###" />
															</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">
														<c:choose>
														<c:when test="${paramMap.vipTest eq 'vipTest'}">
														<fmt:formatNumber var="priceInterval" value="${approxBox.resultPrice - approxBox.mbTprice}" pattern="#,###" />
														<c:choose>
															<c:when test="${approxBox.mpBusyNum2 eq approxBox.companyNumber || approxBox.mpCName eq approxBox.companyName}">
																<c:choose>
																	<c:when test="${approxBox.mbTprice eq 0}">
																		<!-- <font color="blue"><strong>${approxBox.analysisManagerName }</strong></font>-->
																	</c:when>
																	<c:when test="${approxBox.resultPrice eq approxBox.mbTprice}">
																		<font color="red"><strong>낙찰</strong><br/>(${priceInterval})</font>
																	</c:when>
																	<c:otherwise>
																		<font color="green"><strong>낙찰</strong><br/>(${priceInterval})</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<c:choose>
																	<c:when test="${approxBox.resultPrice eq approxBox.mbTprice}" >
																		<font color="red"><strong>동가</strong><br/>(${priceInterval})</font>
																	</c:when>
																	<c:otherwise>
																		${priceInterval}
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
														</c:when>
														<c:otherwise>
														<fmt:formatNumber var="priceInterval" value="${approxBox.resultPrice - approxBox.mbPrice}" pattern="#,###" />
														<c:choose>
															<c:when test="${approxBox.mpBusyNum2 eq approxBox.companyNumber || approxBox.mpCName eq approxBox.companyName}">
																<c:choose>
																	<c:when test="${approxBox.mbPrice eq 0 }">
																		<!-- <font color="blue"><strong>${approxBox.analysisManagerName }</strong></font>-->
																	</c:when>
																	<c:when test="${approxBox.resultPrice eq approxBox.mbPrice}">
																		<font color="red"><strong>낙찰</strong><br/>(${priceInterval})</font>
																	</c:when>
																	<c:otherwise>
																		<font color="green"><strong>낙찰</strong><br/>(${priceInterval})</font>
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>
																<c:choose>
																	<c:when test="${approxBox.resultPrice eq approxBox.mbPrice}" >
																		<font color="red"><strong>동가</strong><br/>(${priceInterval})</font>
																	</c:when>
																	<c:otherwise>
																		${priceInterval}
																	</c:otherwise>
																</c:choose>
															</c:otherwise>
														</c:choose>
														</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">${approxBox.salesManagerName}<br>${approxBox.analysisManagerName}</td>
													<td class="txt_pad">													
														<c:choose>
															<c:when test="${!empty approxBox.bidGrade}">
																<c:choose>
																	<c:when test="${approxBox.myBidGrade eq 1}">낙찰</c:when>
																	<c:when test="${approxBox.soldRate gt approxBox.mySoldRate}">
																		${approxBox.bidGrade -1 - approxBox.joinCompanyCnt }
																	</c:when>
																	<c:otherwise>
																		${approxBox.bidGrade}
																	</c:otherwise>
																</c:choose>
															</c:when>
															<c:otherwise>-</c:otherwise>
														</c:choose>
														<c:if test="${!empty approxBox.mbPrice && approxBox.mbPrice ne 0 && !empty approxBox.bidPrice}">
														 <c:choose>
															<c:when test="${approxBox.bidPrice - approxBox.mbPrice >= 1000 }">
															</c:when>
															<c:when test="${approxBox.bidPrice - approxBox.mbPrice <= -1000 }">
															</c:when>
															<c:otherwise>
																<br/><font color="blue">투찰</font>
															</c:otherwise>
														</c:choose>
														</c:if>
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
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goApproxBoxList"/>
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
		ASM.ajax.get('/common/code/local/sigungu.json', {
			enableMessage : false,
			data : {
				sido : value
			},
			success : function(data, processResult) {
				
				var sigunguList = data.sigunguList;
				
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
		goApproxBoxList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goApproxBoxList(1);
		}
	});
	
	// 사용자 개찰공고 상세 바로가기 버튼 바인딩
	$('.btn_go_front_successbid_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 관리자로 사용자 개찰공고 상세 이동
		AdminFrontLink.successBidDetail(number);
	});
});

function goApproxBoxList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>