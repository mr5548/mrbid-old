<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
	<style>
		table, th, td {
		  border: 1px solid black;
		  border-collapse: collapse;
		}
		* {
		    -webkit-print-color-adjust: exact !important;   /* Chrome, Safari, Edge */
		    color-adjust: exact !important;                 /*Firefox*/
		}
		@media print {
		    html, body { -webkit-print-color-adjust:exact; width: 210mm; height: 297mm; }
		    table { page-break-inside:auto; }
		    tr    { page-break-inside:avoid; page-break-after:auto; }
		    thead { display:table-header-group; }
		    tfoot { display:table-footer-group; }
		}
	</style>
</head>

<body>
	<div class="print_target" > <!-- 출력하기시 보여지는부분이니 참고할것 그래프들어가면 이안에 넣어야함. -->
	
		<div width="95%" class="topName" style="margin-left:2.5%;margin-top:3%;">
			
			<table width="97.5%" style="border:none;border-bottom:2px solid black;">
				<tr>
					<td width="15%" style="text-align:left;border:none;"><img src="/resources/front/images/common/mr_bottom_logo.png" alt="LOgo Image"></td>
					<td width="70%" style="font-weight:bold; text-align:center; font-size:20px;color:black;border:none;">투찰 분석 보고서</td>
					<td width="15%" style="text-align:right;border:none;" id="report_date_2024"></td>
				</tr>
				<tr>
					<td colspan="3" style="height:10px;border:none;" bgcolor="gray"></td>
				</tr>
			</table>
			
		</div>
		<br>
		<table width="350px;" style="border:1px solid black;margin-left:2.5%;">
			<caption>
				목록
			</caption>
		
			<tbody>
				<tr>
					<td class="tbg" style="width:90px;">업체명</td>
					<td id="company1_name">${companyInfo.mpCName}</td>
				</tr>
				<tr>
					<td class="tbg" style="width:90px;">사업자번호</td>
					<td>${companyInfo.mpBusyNum}</td>
				</tr>
				<tr>
					<td class="tbg"  style="width:90px;">지역/면허</td>
					<td> ${companyInfo.local1 } ${companyInfo.local2 } / 
					<c:choose>
						<c:when test="${categorySize eq 1 }">
							${categoryHead }
						</c:when>
						<c:when test="${categorySize eq 0 }">
							조회된 면허가 없습니다.
						</c:when>
						<c:otherwise>
							${categoryHead } 외 ${categorySize-1 }건
						</c:otherwise>
					</c:choose></td>
				</tr>
			</tbody>
		</table>
		<br>
		<table width="350px" style="border:1px solid black;margin-left:2.5%;">
			<tbody>
				<tr>
					<td class="tbg" style="width:90px;">${companyInfo.local1 } ${categoryHead }</td>
					<td>
					경쟁사 업체 수 : <c:if test="${not empty competCount }">${competCount } 개</c:if>
					</td>
				</tr>
			</tbody>
		</table>
		<!-- 옵션 영역 - 출력시 display none -->
		<div class="ad_div_box">
		<br><a href="#" class="btn27 btnGray27 btn_page_print"><span>출력하기</span></a>

		<form name='searchForm' id='searchForm' method="post" action="/admin/member/popup/analysisCompetitor3.do">
		<input type="hidden" name="bizNum" value="${paramMap.bizNum}"/>
		<input type="hidden" name="mpNum" value="${paramMap.mpNum}"/>
		<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo }" />
		<input type="hidden" name="mediaType" id="mediaType" />
		<input type="hidden" name="searchCategory" id="searchCategory" value="${paramMap.searchCategory}"/>
		<input type="hidden" name="searchPosition" id="searchPosition" />
	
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

			<!--[Tab] 
			<div style="margin-bottom:5px;">

				<div class="tabs10">
					<ul>
						<li class="current"><a href="#"><span>시설</span></a></li>
						<li><a href="#"><span>용역</span></a></li>
						<li><a href="#"><span>구매</span></a></li>
					</ul>
				</div>
				<div class="clear"></div>

			</div>
			 [Tab end]-->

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
			<%-- <div class="ad_div_listbox"> <!-- style="height:370px;overflow-y: none;" -->

				<div class="fl">
					<!--[Search]-->
					<div style="margin-bottom:5px;">
						<span>
						<strong>전체(<fmt:formatNumber value="${paginationInfo.totalRecordCount}" pattern="#,###" />)</strong>
						<c:forEach items="${categoryList}" var="row">
							|<a href="javascript:fnCategorySearch('${row.category}')">
							<c:if test="${row.category eq paramMap.searchCategory}"><span class="red">${row.category}</span></c:if>
							<c:if test="${row.category ne paramMap.searchCategory}">${row.category}</c:if>
							</a>
						</c:forEach>
						</span>
						<select name="searchLocal" id="searchLocal" onchange="javascript:goPage(1);">
							<option value="">전체참가지역 ${fn:length(localList)}개</option>
							<c:forEach items="${localList}" var="row">
							<option value="${row.local}" <c:if test="${row.local eq paramMap.searchLocal}"> selected="selected"</c:if>>${row.local}</option>
							</c:forEach>
						</select>
						
					</div>
					<!--[Search end]-->
				</div>

				<div class="fr" style="margin-bottom:10px;">
					<a href="#" class="btn27 btnGray27 btn_page_print"><span>출력하기</span></a>
					<a href="#" class="btn27 btnGray27 btn_word_download"><span>MS 워드 편집</span></a>
					<a href="#" class="btn27 btnGray27 btn_excel_download"><span>MS 액셀 편집</span></a>
				</div> --%>

				<br>
				<span style="font-weight:bold;margin-left:2.5%;">과거 참가 공고 리스트 낙찰정보 분석</span>
				
					<table id="table_for_graph" width="95%" style="margin-left:auto;margin-right:auto;">
						<thead> 
							<tr bgcolor="skyblue" style="font-weight:bold;">
								<th>번호</th><!-- 테이블 열추가시 그래프 데이터 인덱스 뭉개지니 스크립트단에 그래프데이터 펑션 확인하고 맞출것 -->
								<th>개찰일</th><!-- resultList - ${row.openBidTime } -->
								<th>공고명<br>발주처</th><!-- resultList - ${row.noticeName} / ${row.organOrder } -->
								<th>기초금액</th><!-- resultList - ${row.basePrice}  -->
								<th>참여<br>업체수</th><!-- resultList - row.joinCompanyCnt -->
								<th>낙찰<br>사정률</th><!-- resultList - ${row.confirmRateStr}  -->
								<th>순위</th><!-- resultList - ${row.position} 밑코드보면서 계산식 다시볼것. -->
								<th>투찰지점</th><!-- resultList - ${row.soldRateStr}  -->
							</tr>
						</thead>

						<tbody>
						<c:if test="${not empty resultList}">
						<c:forEach items="${resultList}" var="row" varStatus="status">
							<%-- <tr>
								<td><span><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></span></td>
								<td class="txt_l">
								<a href="#" class="blue btn_go_front_successbid_detail" asm-data="number=${row.number}">
								<b>${row.noticeName}</b>
								</a></td>
								<td><mr:formatDate type="long" value="${row.openBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
								<td>${row.category }</td>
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
							</tr>
							<tr>
								<td class="txt_l">${row.organOrder }</td>
								<td>${row.local }</td>
								<td class="txt_r"><b style="color:red"><fmt:formatNumber value="${row.basePrice}" pattern="#,###" /></b></td>
								<td class="txt_r"><fmt:formatNumber value="${row.prePrice}" pattern="#,###" /></td>
								<td class="txt_r"><b style="color:blue"><fmt:formatNumber value="${row.writePrice}" pattern="#,###" /></b></td>
								<td class="txt_r">${row.basicRateStr}</td>
							</tr> --%>
							<tr>
							<%-- <td style="text-align:center;"><span><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></span></td> --%>
							<td style="text-align:center;"><c:out value="${status.index + 1}"/></td>
							<td class="gaechal_data" style="text-align:center;"><mr:formatDate type="long" value="${row.openBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
							<td>${row.noticeName}<br>${row.organOrder }</td>
							<td style="text-align:center;"><b style="color:red"><fmt:formatNumber value="${row.basePrice}" pattern="#,###" /></b></td>
							<td style="text-align:center;">${row.joinCompanyCnt }</td>
							<td class="nakchal_data"  style="text-align:center;">${row.confirmRateStr}</td>
							<td style="text-align:center;">
								<c:if test="${!empty row.joinCompanyCnt }">
									<c:choose>
										<c:when test="${not empty row.position }">
											<c:choose>
												<c:when test="${fn:indexOf(row.etc,'낙찰') != -1 }">
													<span class="blue2 bod_r">${row.position - 1 - row.joinCompanyCnt}</span>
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
							<td class="toochal_data" style="text-align:center;">${row.soldRateStr}</td>
							</tr>
						</c:forEach>
						</c:if>
						<c:if test="${empty resultList}">
							<tr>
								<td colspan="8" style="text-align:center;">검색된 내용이 없습니다.</td>
							</tr>
						</c:if>
						</tbody>

					</table>
					<!--[Paging]-->
					<div id="toochal_paging_func" style="width:300px; padding-top:10px; margin:auto;">
						<ui:pagination paginationInfo = "${paginationInfo}" type="front" jsFunction="goPage"/>
						<div class="clear"></div>
					</div>
					
					<!-- fusion chart -->
					<link href="https://fonts.googleapis.com/css?family=Roboto" rel="stylesheet">
					<br>
					<div id="chart-container" width="45%" style="margin-left:2.5%;float:left;">FusionCharts will render here</div>
					<br>
					
					<table id="top10_table" width="50%" style="margin-top:260px;vertical-align:bottom;text-align:center;">
						<thead>
							<tr>
								<td style="font-weight:bold;text-align:left;">&nbsp상위 Top10 사정율</td>
							</tr>
							<tr>
								<td bgcolor="skyblue" style="font-weight:bold;">사정율</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>횟수</td>
							</tr>
							<tr>
								<td>비율</td>
							</tr>
						</tbody>
					</table>
					
					<br>

					<br>
					<span style="font-weight:bold;margin-left:2.5%;">최근 1년 낙찰정보 분석</span>			
					<!-- 최근 1년 낙찰정보 분석 2번째 -->
					<table id="table_for_1yearNakchal_2" width="95%" style="margin-left:auto;margin-right:auto;">
						<thead> 
							<tr bgcolor="skyblue" style="font-weight:bold;">
								<th>번호</th>
								<th>개찰일</th>
								<th>공고명</th>
								<th>종목</th>
								<th>지역</th>
								<th>예정가격</th>
								<th>낙찰률</th>
								<th>업체사정률</th>
								<th>사정률 편차</th>
							</tr>
						</thead>

						<tbody>
						<c:if test="${not empty resultList2}">
						<c:forEach items="${resultList2}" var="row" varStatus="status">
							<tr>
								<td style="text-align:center;"><c:out value="${status.index + 1}"/></td>
								<td class="gaechal_data" style="text-align:center;"><mr:formatDate type="long" value="${row.openBidTime }" pattern="yyyy-MM-dd" default="-"/></td>
								<td>${row.noticeName} &nbsp 
									<c:if test="${row.miraeYn eq 'Y'}"><img src="/resources/front/images/common/mr_s1_icon014.gif" alt="mirae nakchal Image"></c:if>
								</td>
								<td style="text-align:center;">${row.category}</td>
								<td style="text-align:center;">${row.nakLocal1 }</td>
								<td style="text-align:center;">
									<c:choose>
										<c:when test="${!empty row.prePrice }">
										<b style="color:red"><fmt:formatNumber value="${row.prePrice }" pattern="#,###" /></b>											
										</c:when>
										<c:otherwise>
										<b style="color:red"><fmt:formatNumber value="${row.assumPrice }" pattern="#,###" /></b>											
										</c:otherwise>
									</c:choose>
								</td>
								<td style="text-align:center;">
									${row.confirmRateStr }
								</td>
								<td style="text-align:center;">${row.soldRateStr}</td>
								<td style="text-align:center;"><fmt:formatNumber value="${row.confirmRateStr - row.soldRateStr }" pattern="0.0000" /></td>
							</tr>
						</c:forEach>
						</c:if>
						<c:if test="${empty resultList2}">
							<tr>
								<td colspan="9" style="text-align:center;">검색된 내용이 없습니다.</td>
							</tr>
						</c:if>
						</tbody>

					</table>
					
					
				</div><!-- 출력하기시 보여지는부분이니 참고할것 그래프들어가면 이안에 넣어야함. -->

		</form><!-- 페이징 누를떄 필요한 폼데이터  -->
		<!-- 
		[팝업 닫기 버튼]
		<div class="ad_popup_close">
			<a href="#" class="btn31 btnBase31 btn_close_popup"><span>닫기</span></a>
		</div>
		[팝업 닫기 버튼 end] -->



<%-- <div class="ad_common_popup" id="company_info" style="display: none;">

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

</div> --%>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<!-- fusion chart -->
<script type="text/javascript" src="/resources/js/lib/fusioncharts/fusioncharts.js"></script>
<script type="text/javascript" src="/resources/js/lib/fusioncharts/themes/fusioncharts.theme.zune.js"></script>

<script type="text/javascript">
$(document).ready(function() {
	var reportDate = new Date();
	var year_1 = reportDate.getFullYear();
	var month_1 = ('0' + (reportDate.getMonth() + 1)).slice(-2);
	var day_1 = ('0' + reportDate.getDate()).slice(-2);

	var dateString = year_1 + '-' + month_1  + '-' + day_1;
	
	$('#report_date_2024').html(dateString);
	
	var company1_name = $('#company1_name').html();
	var chartData_gaechal = new Array();
	var chartData_toochal = new Array();
	var chartData_nakchal = new Array();
	
	var _max_per = 0;
	var _min_per = 200;
	
	var top10Map = new Map();
	
	//graph data set
	$('#table_for_graph tr').each(function(idx){
		var _tr = $(this);
		var _td = _tr.children();
		var trChk = _td.eq(0).text();
		if(trChk === '번호'){
			return true;
		}
		
		var _toochal_before = _td.eq(7).text();
		var _nakchal_before = _td.eq(5).text();
		
		//debugger; 
		

		if(_toochal_before && (_toochal_before > _max_per) ){
			_max_per = parseFloat(_toochal_before);
		}
		
		if(_nakchal_before && (_nakchal_before > _max_per) ){
			_max_per = parseFloat(_nakchal_before);
		}
		
		if(_toochal_before && (_toochal_before < _min_per) ){
			_min_per = parseFloat(_toochal_before);
		}
		
		if(_nakchal_before && (_nakchal_before < _min_per) ){
			_min_per = parseFloat(_nakchal_before);
		}
		
		//상위 top10 사정율 맵 등록 
		if(_nakchal_before){
			
			//사정율이 존재안할떄
			if(top10Map.get(parseInt(_nakchal_before)) === undefined){
				top10Map.set(parseInt(_nakchal_before),1);
			}else{
				//사정율이 존재할때
				top10Map.set(parseInt(_nakchal_before),top10Map.get(parseInt(_nakchal_before))+1);
			}
			
		}
		
		var _gaechal = {"label" : _td.eq(1).text()};
		var _toochal = {"value" : _toochal_before};
		var _nakchal = {"value" : _nakchal_before};
		
		
		
		chartData_gaechal.push(_gaechal);
		chartData_toochal.push(_toochal);
		chartData_nakchal.push(_nakchal);
		
	});
	
	//상위 top10 사정율 테이블 제작 함수 
	makeTop10Table(top10Map);
	
	//fusion chart
	FusionCharts.ready(function() {
		_max_per += 1;
		_min_per -= 1;
		  var popularityChart = new FusionCharts({
		    type: 'msline',
		    renderAt: 'chart-container',
		    width: '45%',
		    height: '350',
		    dataFormat: 'json',
		    dataSource: {
		      "chart": {
		        "theme": "hulk-light",
		        "showhovereffect": "1",
		        "showValues": "0",
		        "numbersuffix": "%",
		        "drawCrossLine": "1",
		        "crossLineAlpha": "100",
		        "crossLineColor": "#cc3300",
		        "showValues": "1",
		        "yAxisMaxValue" : _max_per,
		        "yAxisMinValue" : _min_per

		      },
		      "categories": [{
		        "category": chartData_gaechal
		      }],
		      "dataset": [{
		          "seriesname": "낙찰률",
		          "anchorBgColor": "#77BCE9",
		          "data": chartData_nakchal
		        }, {
		        "seriesname": company1_name,
		        "anchorBgColor": "#72D7B2",
		        "data": chartData_toochal
		      }]
		
		    }
		  }).render();
		  console.log("hojin test - "+_max_per+" / "+_min_per);
		});
			
	
	
	
	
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
		$('.ad_div_box').css('display','none');
		$('#toochal_paging_func').css('display','none');
		$('#top10_table').attr('width','300px;');
		ASM.print('.print_target');
		//window.print();
		$('.ad_div_box').css('display','block');
		$('#toochal_paging_func').css('display','block');
		$('#top10_table').attr('width','50%');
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
	
	//전체보기 바인딩
	$('.btn_all_search').bind('click', function(e) {
		e.preventDefault();

		$('#mediaType').val('');
		$('#pageIndex').val(1);
		$('#searchCategory').val('');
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
//2024.04.02 상위 top10사정율 테이블 제작 함수
function makeTop10Table(mapParam){
	
	var totalCnt = 0;
	//전체 개수 등록
	mapParam.forEach(function(value,key,map){
		totalCnt += value; 
	});
	
	//테이블 생성
	mapParam.forEach(function(value,key,map){
		var innerHtml_thead = "";
		var innerHtml_tbody_1st = "";
		var innerHtml_tbody_2nd = "";
		var avg_val = (parseInt(value) / totalCnt)*100;
		
		innerHtml_thead += '<td bgcolor="skyblue" style="font-weight:bold;">'+key+'</td>';
		innerHtml_tbody_1st += '<td>'+value+'</td>';
		innerHtml_tbody_2nd += '<td>'+avg_val.toFixed(2)+'%'+'</td>';
		
		//사정율 추가
		$("#top10_table > thead:last > tr:last").append(innerHtml_thead);
		//횟수 추가
		$("#top10_table > tbody:last > tr:first").append(innerHtml_tbody_1st);
		//비율 추가
		$("#top10_table > tbody:last > tr:last").append(innerHtml_tbody_2nd);
		//제목칸 열합치기
		$("#top10_table > thead:first > tr:first > td:first").attr('colspan',mapParam.size+1);
		
	});
	
	//console.log("사정율 총 횟수 - "+totalCnt);
	
}



</script>
</body>
</html>
