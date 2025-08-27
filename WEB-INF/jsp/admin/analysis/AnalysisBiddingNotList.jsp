<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>
<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />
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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/bidding/not.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div style="margin-bottom:10px;">
	
<!-- 							<label for="">공고 타입 : </label>
							<select name="">
								<option value="">시설</option>
							</select>
 -->	
							<label for="master">관리자 옵션 : </label>
							<input type="checkbox" name="master" id="master" value="Y" <c:if test="${paramMap.master eq 'Y' }">checked</c:if>/>

							<label for="analysisManagerIdx">분석 담당자 : </label>
							<webcmm:combo items="${analysisManagerList }" type="select" name="analysisManagerIdx" id="analysisManagerIdx" selected="${paramMap.analysisManagerIdx }" />
	
							<label for="businessManagerIdx">영업 담당자 : </label>
							<webcmm:combo items="${businessManagerList }" type="select" name="businessManagerIdx" id="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
	
							<label for="noticeOrgan">공고 기관 : </label>
							<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
	
							<label for="license">종목 : </label>
							<%-- <webcmm:combo items="${licenseList }" type="select" name="license" id="license" selected="${paramMap.license }" /> --%>
							<select name="license">
							<c:forEach var="licenseCode" items="${licenseList}" varStatus="status">
							<option value="${licenseCode.code}" ${licenseCode.code eq paramMap.license ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
							</c:forEach>
							</select>
	
							<label for="local1">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							
						</div>
						
						<div style="margin-bottom:10px;">
						
	
							<label for="priceLevel">금액 수준 : </label>
							<webcmm:combo items="${priceLevelList }" type="select" name="priceLevel" id="priceLevel" selected="${paramMap.priceLevel }" />
							
							<label for="serverSeq"> 사용사이트:</label>
		                    <select name="serverSeq" id="serverSeq" onchange="goBiddingNotList(1);">
		                        <option value="" label="-전체-" />
		                        <option value="1" ${paramMap.serverSeq eq '1' ? "selected":""}>미래입찰연구소</option>
								<option value="4" ${paramMap.serverSeq eq '4' ? "selected":""}>비드컨트롤</option>
		                    </select>
						
						</div>
	
						<div>
							
							<label for="">기간 : </label>
							
<!-- 							<select name=""> -->
<!-- 								<option value="">등록마감</option> -->
<!-- 								<option value="">투찰마감</option> -->
<!-- 								<option value="">개찰일시</option> -->
<!-- 							</select> -->
							
							<webcmm:combo items="${searchTimeList }" type="select" id="searchTime" selected="${paramMap.searchTime }" />
							
							<input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" />
							<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${paramMap.endTimeInfo }" />
							<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							
							<webcmm:combo items="${searchTimeHourList }" type="select" name="searchTimeHour" selected="${paramMap.searchTimeHour }" />
							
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
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" onchange="goBiddingNotList(1);"/>
							
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="30%"/>
									<col width="15%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="10%"/>
									<col width="20%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">업체명(미투찰COUNT)</th>
										<th scope="col">가장 가까운<br/>입찰마감일</th>
										<th scope="col">최종로그인</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">투찰율</th>
										<th scope="col" class="bg">담당자/영업자</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty biddingNotList }">
											<c:forEach var="biddingNot" items="${biddingNotList }" varStatus="status">
												<tr>
													<td class="txt_pad" <c:if test="${biddingNot.serverSeq eq '4'}">style="background-color: #FFB2D9"</c:if>>
														<asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" />
														<a href="#" class="btn_analysis_bidding_not_detail" asm-data="mpNum=${biddingNot.mpNum }">▼</a>
													</td>
													<td class="txt_pad">
														<a href="/admin/analysis/company/manage/detail.do?mpNum=${biddingNot.mpNum }" target="blank">
															<c:choose>
																<c:when test="${biddingNot.mpFlag eq 0}">
																	<span class="gray">${biddingNot.mpCName}</span>
																</c:when>
																<c:when test="${biddingNot.mpFlag eq 1}">
																	<span class="blue">${biddingNot.mpCName}</span>
																</c:when>
																<c:when test="${biddingNot.mpFlag eq 2}">
																	<span class="brown">${biddingNot.mpCName}</span>
																</c:when>
																<c:when test="${biddingNot.mpFlag eq 3}">
																	<span class="red">${biddingNot.mpCName}</span>
																</c:when>
																<c:when test="${biddingNot.mpFlag eq 4}">
																	<span class="green">${biddingNot.mpCName}</span>
																</c:when>
																<c:when test="${biddingNot.mpFlag eq 5}">
																	<span class="bora2">${biddingNot.mpCName}</span>
																</c:when>
																<c:otherwise>
																${biddingNot.mpCName}
																</c:otherwise>
															</c:choose>
															(${biddingNot.cnt })
														</a>
													</td>
													<td class="txt_pad">
														<mr:formatDate type="long" value="${biddingNot.closeBidTime }" view="simple" default="-"/>
													</td>
													<c:choose>
														<c:when test="${empty biddingNot.mpLLogin }">
															<td class="txt_pad"><mr:formatDate type="long" value="${biddingNot.mpLLogin }" view="simple" default="-"/></td>
														</c:when>
														<c:otherwise>
															<mr:formatDate type="long" value="${biddingNot.mpLLogin }" default="-" var="loginDt"/>
															<fmt:parseDate value="${loginDt}" var="dateFmt" pattern="yyyy/MM/dd HH:mm"/>
															<fmt:formatDate value="${dateFmt}" pattern="yyyy-MM-dd" var="today2" />
															<td class="txt_pad <c:if test="${today <= today2 }">blue</c:if>" >
																<mr:formatDate type="long" value="${biddingNot.mpLLogin }" view="simple" default="-"/>
															</td>
														</c:otherwise>
													</c:choose>
													<td class="txt_pad">${biddingNot.license }</td>
													<td class="txt_pad">${biddingNot.local }</td>
													<td class="txt_pad">${biddingNot.tRate}</td>
													<td class="txt_pad">
														${biddingNot.analysisManagerName }
														/ ${biddingNot.salesManagerName }
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="8">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goBiddingNotList"/>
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
		goBiddingNotList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goBiddingNotList(1);
		}
	});
	
	// 분석 공고 상세보기 버튼 바인딩
	$('.btn_analysis_bidding_not_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var mpNum = ASM.getParameter('mpNum', data);
		
		ASM.ajax.layer({
			url : '/admin/analysis/bidding/not/detail.do',
			data : {
				mpNum : mpNum,
				master : '${paramMap.master }',
				analysisManagerIdx : '${paramMap.analysisManagerIdx }',
				businessManagerIdx : '${paramMap.businessManagerIdx }',
				noticeOrgan : '${paramMap.noticeOrgan }',
				license : '${paramMap.license }',
				local1 : '${paramMap.local1 }',
				local2 : '${paramMap.local2 }',
				priceLevel : '${paramMap.priceLevel }',
				startTimeInfo : '${paramMap.startTimeInfo }',
				endTimeInfo : '${paramMap.endTimeInfo }',
				searchTimeHour : '${paramMap.searchTimeHour }',
				searchType : '${paramMap.searchType }',
				searchKeyword : '${paramMap.searchKeyword }'
			}
		});
	});
});

function goBiddingNotList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>