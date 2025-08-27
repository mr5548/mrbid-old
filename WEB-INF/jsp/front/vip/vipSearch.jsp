<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
	<script src="/resources/Highcharts-4.2.1/js/highcharts.js"></script>
    <script src="/resources/Highcharts-4.2.1/js/modules/exporting.js"></script>
	<script type="text/javascript" src="/resources/js/lib/fusioncharts/fusioncharts.js"></script>
	<script type="text/javascript" src="/resources/js/lib/fusioncharts/themes/fusioncharts.theme.zune.js"></script>
</head>
<body>
<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div class="vipwrap">
		<div class="viptit">
			<img src="${resourcePrefix}/images/vip/title_vip.png" alt="낙찰사정율 분포 조회 - VIP 고객님들만을 위한 서비스입니다." />
		</div>
		<!--[Tab]-->
		<div class="tabs03 div_margin11">
			<ul>
				<li><a href="javascript:goList('1')"><span>낙찰사정율</span></a></li>
				<li><a href="javascript:goList('2')"><span>예외구간 낙찰사정율</span></a></li>
				<li><a href="javascript:goList('3')"><span>10억이상 낙찰사정율</span></a></li>
				<li><a href="javascript:goList('4')"><span>10억이상 예외구간 낙찰사정율</span></a></li>
				<li <c:if test="${paramMap.searchCode eq 'O'}">class="current"</c:if>><a href="javascript:goList('O')"><span>발주처별</span></a></li>
				<li <c:if test="${paramMap.searchCode eq 'LO'}">class="current"</c:if>><a href="javascript:goList('LO')"><span>지역별</span></a></li>
				<li <c:if test="${paramMap.searchCode eq 'LI'}">class="current"</c:if>><a href="javascript:goList('LI')"><span>면허별</span></a></li>
			</ul>
		</div>
		<div class="clear"></div>
		<!--[Tab end]-->
		
		<!-- 검색조건 -->
		<h2><img src="${resourcePrefix}/images/vip/title_schterm.png" alt=검색조건선택" /></h2>
		<form name="searchForm" id="searchForm" method="post" action="">
		<input type="hidden" id="searchEx" name="searchEx" value="${paramMap.searchEx}"/>
		<input type="hidden" id="searchLargeYn" name="searchLargeYn" value="N"/>
		<input type="hidden" id="searchCode" name="searchCode" value="${paramMap.searchCode}"/>
		<div class="termarea" style="padding-bottom:5px;padding-top:15px">
			<div class="term" style="padding-top:5px">
				<dl style="margin-bottom:15px">
					<c:choose>
					<c:when test="${paramMap.searchCode eq 'LI'}">
					<dt class="fb" style="font-size:14px;height:20px;margin-top:5px">종목</dt>
					<dd class="sel">
					<webcmm:combo items="${licenseList }" type="select" name="license" id="license" selected="${paramMap.license }" />
					</dd>
					</c:when>
					<c:when test="${paramMap.searchCode eq 'LO'}">
					<dt class="fb" style="font-size:14px;height:20px;margin-top:5px">지역</dt>
					<dd class="sel"><webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" /></dd>
					</c:when>
					<c:otherwise>
					<dt class="fb" style="font-size:14px;height:20px;margin-top:5px">공고기관</dt>
					<dd class="sel">
					<webcmm:combo items="${organList }" type="select" name="noticeOrgan" id="noticeOrgan" selected="${paramMap.noticeOrgan }" />
					<input type="text" name="startRate" id="startRate" value="98" size="5" disabled/>~<input type="text" name="endRate" id="endRate" value="102" size="5" disabled/> 
					</dd>
					</c:otherwise>
					</c:choose>
					<dt class="fb" style="font-size:14px;height:20px;margin-top:5px;margin-left:15px">기간검색</dt>
					<dd>
					    <input type="radio" value="Y" name="report_cd" <c:if test="${paramMap.report_cd eq 'Y'}">checked</c:if>>연간</input>&nbsp;&nbsp;
			            <input type="radio" value="M" name="report_cd" <c:if test="${empty paramMap.report_cd or paramMap.report_cd eq 'M'}">checked</c:if>>월간</input>&nbsp;&nbsp;
			            <input type="radio" value="D" name="report_cd" <c:if test="${paramMap.report_cd eq 'D'}">checked</c:if>>일간</input>
					</dd>
				</dl>
				<dl id="spanYear">
					<dt class="fb" style="font-size:14px;height:20px;padding-top:5px">년도</dt>
					<dd class="sel">
						<select title="선택" name="searchYear">
							<option value="">선택</option>
							<c:forEach begin="0" end="2" var="row" step="1">
							<option value="${paramMap.toYear - row}" <c:if test="${ (paramMap.toYear - row) eq paramMap.searchYear}">selected="selected"</c:if> >${paramMap.toYear - row}</option>
							</c:forEach>
						</select>
					</dd>
				</dl>
				<dl id="spanMonth" style="display:none">
					<dt class="fb" style="font-size:14px">월</dt>
					<dd>
						<input type="text" name="searchMonth1" id="searchMonth1" value="${paramMap.searchMonth1}" style="width: 60px;"/> ~
						<input type="text" name="searchMonth2" id="searchMonth2" value="${paramMap.searchMonth2}" style="width: 60px;"/>
					</dd>
				</dl>
				<dl id="spanDay" style="display:none">
					<dt class="fb" style="font-size:14px">일</dt>
					<dd>
						<span class="div_margin2" >
							<webcmm:combo items="${searchTimeList}" type="select" name="searchTimeList" id="searchTimeList" selected="${paramMap.searchTimeList}" />
							<input name="searchStartDay" type="text" id="searchStartDay" value="${paramMap.searchStartDay }" style="width: 70px;"/>
							~
							<input name="searchEndDay" type="text" id="searchEndDay" value="${paramMap.searchEndDay }" style="width: 70px;"/>
						</span>
					</dd>
				</dl>
			</div>
			<div class="termbtn" style="padding-top:0px;">
				<input type="hidden" name="viewType" value="${ paramMap.viewType}"/>
				<a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/vip/btn_search.png" alt="검색"  title="검색" class="imgbtn"/></a>
			</div>
		</div>
		</form>
		<!--// 검색조건 -->
		<hr class="viphr"/>
		<!-- 검색결과 -->
		<h2><img src="${resourcePrefix}/images/vip/tit_schresult.png" alt=검색결과" /></h2>
		<div class="rlt_wrap">
			<!-- 낙찰사정율 순위 -->
			<div class="rlt_rank">
				<!-- tit -->
				<div class="titarea">
					<h3><img src="${resourcePrefix}/images/vip/tit_rank.png" alt="낙찰사정율 순위" /></h3>
					<span class="floatR">검색기준 : ${paramMap.searchYear}년 </span>
				</div>
				<!--// tit -->
				  
				<div class="rlt_rankbox">
					<div class="rlt_box">
						<div class="rbox">
						<c:forEach items="${top50List}" var="row" varStatus="status">
						<c:if test="${status.count == 1}">
							<p>1순위</p>
							<strong>${row.average2}</strong>
							<span>최대빈도 사정율</span>
						</c:if>
						</c:forEach>
						</div>
						<div id="rankList" style="float:left;width:80%">
						<%-- 3순위 그래프영역 --%>
						</div>
						<div id="more_rankList" class="more_hidden" style="float:left;width:80%">
						<%-- 50순위 그래프영역 --%>
						</div>
					</div>
					
					<p class="more"><a href="#" class="more_50"><img src="${resourcePrefix}/images/vip/btn_more.png" alt="순위 더보기" class="more_src" /></a></p>
				</div>
			</div>
			<!--// 낙찰사정율 순위 -->
			
			<!-- 상세 내역보기 -->
			<div class="rlt_view">
				<!-- tit -->
				<div class="titarea">
					<h3><img src="${resourcePrefix}/images/vip/tit_view.png" alt="상세내역보기" /></h3>
					<p class="floatR">
						<label><img src="${resourcePrefix}/images/vip/tit_sort.png" alt="보기형식" /></label>
						<span><a href="#" class="btn_view_type" asm-data="list"><img src="${resourcePrefix}/images/vip/radio_chx.png" alt="미선택" class="rdo_list"/></a> <img src="${resourcePrefix}/images/vip/txt_list.png" alt="리스트로보기" /></span>
						<span><a href="#" class="btn_view_type" asm-data="graph"><img src="${resourcePrefix}/images/vip/radio.png" alt="선택" class="rdo_graph"/></a> <img src="${resourcePrefix}/images/vip/txt_graph.png" alt="그래프로보기" /></span>
					</p>
				</div>
				<!--// tit -->
				
				<div class="rlt_viewbox">
					<!-- Case01 그래프 -->
					<div id="graph_view" style="border:1px solid gray;overflow:auto;">
						<div id="graph_view1" class="fl" style="margin:5px;border:1px solid gray;"></div>
						<div id="graph_view2" class="fr" style="margin:5px;border:1px solid gray;"></div>
					</div>
					<!--// Case01 그래프 -->
					
					<!-- Case02 요일별목록 테이블 -->
					<div id="list_view" style="border:1px solid gray">
					<c:set var="weekCheck" value="0"/>
					 <c:if test="${paramMap.report_cd eq 'D'}">
					 <c:if test="${!empty weekDayList[0].weekDay0}"><c:set var="weekCheck" value="${weekCheck+1}"/></c:if>
					 <c:if test="${!empty weekDayList[0].weekDay1}"><c:set var="weekCheck" value="${weekCheck+1}"/></c:if>
					 <c:if test="${!empty weekDayList[0].weekDay2}"><c:set var="weekCheck" value="${weekCheck+1}"/></c:if>
					 <c:if test="${!empty weekDayList[0].weekDay3}"><c:set var="weekCheck" value="${weekCheck+1}"/></c:if>
					 <c:if test="${!empty weekDayList[0].weekDay4}"><c:set var="weekCheck" value="${weekCheck+1}"/></c:if>
					 </c:if>
					 <c:choose>
					 <c:when test="${weekCheck eq 1}">
					 <table summary="요일별목록" class="tbList">
					    <thead>
							<tr>
								<th scope="row">No</th>
								<th scope="row">사정율(회)</th>
								<th scope="row">No</th>
								<th scope="row">사정율(회)</th>
								<th scope="row">No</th>
								<th scope="row">사정율(회)</th>
								<th scope="row">No</th>
								<th scope="row">사정율(회)</th>
							</tr>
						</thead>
						<tbody>
							<c:set var="col" value="1"/>
							<c:forEach items="${weekDayList}" var="row" varStatus="status">
								<c:choose>
									<c:when test="${col eq 1}">
										<tr>
											<td class="<c:if test="${status.count == 1}">firstr</c:if><c:if test="${status.count > 1}">num</c:if>">${status.count}</td>
											<td class="txt_c">
											    <c:if test="${!empty row.weekDay0}">${row.weekDay0}<span>(${row.weekDay0Cnt}회)</span></c:if>
												<c:if test="${!empty row.weekDay1}">${row.weekDay1}<span>(${row.weekDay1Cnt}회)</span></c:if>
												<c:if test="${!empty row.weekDay2}">${row.weekDay2}<span>(${row.weekDay2Cnt}회)</span></c:if>
												<c:if test="${!empty row.weekDay3}">${row.weekDay3}<span>(${row.weekDay3Cnt}회)</span></c:if>
												<c:if test="${!empty row.weekDay4}">${row.weekDay4}<span>(${row.weekDay4Cnt}회)</span></c:if>
											</td>
										<c:if test="${status.last}"><td></td><td></td><td></td></tr></c:if>
										<c:set var="col" value="2"/>
									</c:when>
									<c:when test="${col eq 2}">
										<td class="num">${status.count}</td>
										<td class="txt_c">
										    <c:if test="${!empty row.weekDay0}">${row.weekDay0}<span>(${row.weekDay0Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay1}">${row.weekDay1}<span>(${row.weekDay1Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay2}">${row.weekDay2}<span>(${row.weekDay2Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay3}">${row.weekDay3}<span>(${row.weekDay3Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay4}">${row.weekDay4}<span>(${row.weekDay4Cnt}회)</span></c:if>
										</td>
										<c:if test="${status.last}"><td></td><td></td></tr></c:if>
										<c:set var="col" value="3"/>
									</c:when>
									<c:when test="${col eq 3}">
										<td class="num">${status.count}</td>
										<td class="txt_c">
										    <c:if test="${!empty row.weekDay0}">${row.weekDay0}<span>(${row.weekDay0Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay1}">${row.weekDay1}<span>(${row.weekDay1Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay2}">${row.weekDay2}<span>(${row.weekDay2Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay3}">${row.weekDay3}<span>(${row.weekDay3Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay4}">${row.weekDay4}<span>(${row.weekDay4Cnt}회)</span></c:if>
										</td>
										<c:if test="${status.last}"><td></td></tr></c:if>
										<c:set var="col" value="4"/>
										</c:when>
									<c:when test="${col eq 4}">
										<td class="num">${status.count}</td>
										<td class="txt_c">
										    <c:if test="${!empty row.weekDay0}">${row.weekDay0}<span>(${row.weekDay0Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay1}">${row.weekDay1}<span>(${row.weekDay1Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay2}">${row.weekDay2}<span>(${row.weekDay2Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay3}">${row.weekDay3}<span>(${row.weekDay3Cnt}회)</span></c:if>
											<c:if test="${!empty row.weekDay4}">${row.weekDay4}<span>(${row.weekDay4Cnt}회)</span></c:if>
										</td></tr>
										<c:set var="col" value="1"/>
									</c:when>
								</c:choose>
							</c:forEach>
						</tbody>
					</table>
					</c:when>
					<c:otherwise>
					<table summary="요일별목록" class="tbList">
						<colgroup>
							<col width="" />
							<col width="18.5%" />
							<col width="18.5%" />
							<col width="18.5%" />
							<col width="18.5%" />
							<col width="18.5%" />
						</colgroup>
						<thead>
							<tr>
								<th scope="row">No</th>
								<th scope="row">월요일</th>
								<th scope="row">화요일</th>
								<th scope="row">수요일</th>
								<th scope="row">목요일</th>
								<th scope="row">금요일</th>
							</tr>
						</thead>
						<tbody>
						<c:forEach items="${weekDayList}" var="row" varStatus="status">
							<tr class="<c:if test="${status.count == 1}">firstr</c:if><c:if test="${status.count > 1}">num</c:if>">
								<td class="num">${status.count}</td>
								<td class="txt_c"><c:if test="${!empty row.weekDay0}">${row.weekDay0}<span>(${row.weekDay0Cnt}회)</span></c:if></td>
								<td class="txt_c"><c:if test="${!empty row.weekDay1}">${row.weekDay1}<span>(${row.weekDay1Cnt}회)</span></c:if></td>
								<td class="txt_c"><c:if test="${!empty row.weekDay2}">${row.weekDay2}<span>(${row.weekDay2Cnt}회)</span></c:if></td>
								<td class="txt_c"><c:if test="${!empty row.weekDay3}">${row.weekDay3}<span>(${row.weekDay3Cnt}회)</span></c:if></td>
								<td class="txt_c"><c:if test="${!empty row.weekDay4}">${row.weekDay4}<span>(${row.weekDay4Cnt}회)</span></c:if></td>
							</tr>
						</c:forEach>
						<c:if test="${empty weekDayList}">
							<tr class="num">
							<td class="txt_c" colspan="6">검색결과가 없습니다.</td>
							</tr>
						</c:if>
						</tbody>
					</table>
					</c:otherwise>
					</c:choose>
					<!--// Case02 요일별목록 테이블 -->

					</div>
				</div>
			</div>
			<!--// 상세 내역보기 -->
		</div>
		
		
		<!--// 검색결과 -->
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->
</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
$(document).ready(function() {
	if("LI"=="${paramMap.searchCode}"){
		$("#license option:eq(0)").remove();
	}else if("LO"=="${paramMap.searchCode}"){
		$("#local1 option:eq(0)").remove();
	}else{
		$("#noticeOrgan option:eq(0)").remove();
	}
	
	//사정율 구간 표시
	printRate('${paramMap.noticeOrgan}');
	
	//공고기관 변경 하한율 표시
	$("#noticeOrgan").bind('change', function(e) {
		printRate($(this).val());
	});
	
	$('#startRate').keyup(function() {
		var setValue = $(this).val();
		if(!ASM.util.isNumericSpace(setValue)) {
			alert("숫자만 입력 가능합니다."); 
			$(this).val("");
			return false;
		}
	});
	
	$('#endRate').keyup(function() {
		var setValue = $(this).val();
		if(!ASM.util.isNumericSpace(setValue)) {
			alert("숫자만 입력 가능합니다."); 
			$(this).val("");
			return false;
		}
	});
	
	// 검색 기간 변경 바인딩
	$('#searchTimeList').bind('change', function(e) {
		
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

		$('#searchStartDay').val(startDateStr);
		$('#searchEndDay').val(endDateStr);
		
	});
	
	setDiv('<c:out value="${paramMap.report_cd}"/>');

	options = {
		    pattern: 'yyyy-mm', // Default is 'mm/yyyy' and separator char is not mandatory
		   // selectedYear: 2014,
		    startYear: 2013,
		    finalYear: 2020,
		    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
			};

		$('#searchMonth1').monthpicker(options);
		$('#searchMonth2').monthpicker(options);
		
	//달력
	ASM.comp.calendar($("#searchStartDay, #searchEndDay"),{showOn: "both"});
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
    
    //기간검색
    $('input[name=report_cd]').bind('click',function(e){
    	setDiv($(this).val());
    	if($(this).val()=='D'){
			var date = new Date();
			var toDate = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2))+"-"+(("00"+(date.getDate())).slice(-2));
			//$("#searchStartDay").val(toDate);
			//$("#searchEndDay").val(toDate);
    	}else if($(this).val()=='W'){
			var date = new Date();
			date.setDate(date.getDate() - (7+date.getDay()-1));
			var preDate1 = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2))+"-"+(("00"+(date.getDate())).slice(-2));
			
			var date2 = new Date();
			date2.setDate(date2.getDate() - date2.getDay());
			var preDate2 = date2.getFullYear()+"-"+(("00"+(date2.getMonth()+1)).slice(-2))+"-"+(("00"+(date2.getDate())).slice(-2));
			$("#searchStartDay").val(preDate1);
			$("#searchEndDay").val(preDate2);
    	}else if($(this).val()=='M'){
    		var date = new Date();
    		date.setMonth(date.getMonth()-1);
    		var setMonth = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2));
    		$("#searchMonth").val(setMonth);
    	}else if($(this).val()=='Y'){
    		var date = new Date();
    		date.setYear(date.getFullYear()-1);
    		var setYear = date.getFullYear();
    		$("#searchYear").val(setYear);
    	}
    });
    
    //3순위
    $('#rankList').highcharts({  
        chart: {
        	height: 200,
        	width: 720,
            type: 'bar'
        },
        title: {
				   text: ''
				},
        xAxis: {
            categories: [<c:forEach items="${top50List}" var="row" varStatus="status">
            <c:if test="${status.count < 4}">
            ${row.average2}
            <c:if test="${not status.last}">,</c:if>
            </c:if>
			</c:forEach>]
        },
        yAxis: {
            min: 0,
            title: {
                text: ''
            }
        },
        tooltip: {
        	formatter: function() {
        		var x =  this.x;
        		var s = "";
                $.each(this.points, function(i, point) {
                    s += '<b>'+point.x +', '+ point.y+'(회)</b>';
                });

                return s;
            },

            shared: true
        },
        plotOptions: {
            bar: {
                dataLabels: {
                    enabled: true
                }
            }
        },  
         legend: {
            enabled: false
        },     
        credits: {
            enabled: false
        },
        series: [{
        color : '#136C74',
            data: [<c:forEach items="${top50List}" var="row" varStatus="status">
            <c:if test="${status.count < 4}">
			<c:choose>
			<c:when test="${status.index eq 0}">{y:${row.cnt},marker:{color: '#CEFF82'}}</c:when>
			<c:when test="${status.index eq 1}">{y:${row.cnt},marker:{color: '#40BD9B'}}</c:when>
			<c:otherwise>${row.cnt}</c:otherwise>
			</c:choose>		
            <c:if test="${not status.last}">,</c:if>
            </c:if>
			</c:forEach>]
        }]
    });
	
	<c:if test="${paramMap.viewType ne 'list'}">
	$('#graph_view').show();
	$('#list_view').hide();
	$('.rdo_list').attr('src','${resourcePrefix}/images/vip/radio.png');
	$('.rdo_graph').attr('src','${resourcePrefix}/images/vip/radio_chx.png');
	</c:if>
	
	
	//보기형식 바인딩
	$('.btn_view_type').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		
		$('input[name="viewType"]').val(data);
		
		if(data == 'list'){
			$('#graph_view').hide();
			$('#list_view').show();
			$('.rdo_list').attr('src','${resourcePrefix}/images/vip/radio_chx.png');
			$('.rdo_graph').attr('src','${resourcePrefix}/images/vip/radio.png');
		}else if(data == 'graph'){
			if('<c:out value="${paramMap.searchEx}"/>'=='Y'){
				moreChart("3");
	        }else{
	        	moreChart("1");
	        }
			$('#graph_view').show();
			$('#list_view').hide();
			$('.rdo_list').attr('src','${resourcePrefix}/images/vip/radio.png');
			$('.rdo_graph').attr('src','${resourcePrefix}/images/vip/radio_chx.png');
		}
	});
	
	//순위 더보기 바인딩
	$('.more_50').bind('click', function(e) {
		e.preventDefault();
		$('#rankList').toggle();
		
		//$('#more_rankList').toggle();
		var $src = $('.more_src').attr('src');
		var isPause = $src.indexOf('btn_more.png') != -1;
		
		if(isPause){
			$('#more_rankList').show();
		}else{
			$('#more_rankList').hide();
		}
		
		$src = isPause  ? $src.replace('btn_more.png', 'btn_closeList.png') : $src.replace('btn_closeList.png','btn_more.png');
		
		$('.more_src').attr('src',$src);
		moreChart("2");
	});
	
	//조회 월 클리시 바인딩
	$('.btn_search_month').bind('click', function(e) {
		e.preventDefault();
		//$(this).addClass("on");
		$(this).toggleClass("on");
	});
	
	//주수 클리시 바인딩 (subsorting)
	$('.btn_search_weekofmonth').bind('click', function(e) {
		e.preventDefault();
		//$(this).addClass("on");
		$('.btn_search_weekofmonth').removeClass("on");
		$(this).toggleClass("on");
		
		//dynamic searmont만들기
		var $form = $('#searchForm');
		
		//클릭한 월세팅
		$('.btn_search_month').each(function(index) {
			var data = $(this).attr('asm-data');
			if($(this).hasClass("on")){
				var searchMonth = $('<input type="hidden" name="searchMonth" value="'+data+'"/>');
				$form.append(searchMonth);
			}
		});
		
		//클릭한 주 세팅
		$('.btn_search_weekofmonth').each(function(index) {
			var data = $(this).attr('asm-data');
			if($(this).hasClass("on")){
				var weekofmonth = $('<input type="hidden" name="searchWeekOfmonth" value="'+data+'"/>');
				$form.append(weekofmonth);
			}
		});
		
		var viewType = $('<input type="hidden" name="viewType" value="list"/>');
		
		$form.submit();
		
	});
	
	
	// 검색 버튼 클릭 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		//dynamic searmont만들기
		var $form = $('#searchForm');
		$('input[name="viewType"]').val("list");
		/*
		$('.btn_search_month').each(function(index) {
			var data = $(this).attr('asm-data');
			if($(this).hasClass("on")){
				var searchMonth = $('<input type="hidden" name="searchMonth" value="'+data+'"/>');
				$form.append(searchMonth);
			}
		});
		*/
		
		if($("#startRate").val()==""){
			alert("숫자를 입력해주세요.");
			$("#startRate").focus();
			return;
		}
		
		if($("#endRate").val()==""){
			alert("숫자를 입력해주세요.");
			$("#endRate").focus();
			return;
		}
		
		$form.submit();
	});
});


function goList(idx) {
	$('input[name="viewType"]').val("list");
	if(idx=='1'){
		$('input[name=report_cd]').val('M');
		$('#searchEx').val('N');
		$('#searchForm').attr('action','/vip/vipMain.do');
	}else if(idx=='2'){
		$('input[name=report_cd]').val('M');
		$('#searchEx').val('Y');
		$('#searchLargeYn').val('N');
		$('#searchForm').attr('action','/vip/vipMain.do');
	}else if(idx=='3'){
		$('input[name=report_cd]').val('M');
		$('#searchEx').val('N');
		$('#searchLargeYn').val('Y');
		$('#searchForm').attr('action','/vip/vipLarge.do');
	}else if(idx=='4'){
		$('input[name=report_cd]').val('M');
		$('#searchEx').val('Y');
		$('#searchLargeYn').val('Y');
		$('#searchForm').attr('action','/vip/vipLarge.do');
	}else if(idx=='O'||idx=='LI'||idx=='LO'){
		$('input[name=report_cd]').val('M');
		$('#searchEx').val('N');
		$('#searchLargeYn').val('N');
		$('#searchCode').val(idx);
		$('#searchForm').attr('action','/vip/vipSearch.do');
	}
	
	$('#searchForm').submit();
}

//비율표시...
function printRate(orgCode){
	$("#startRate").attr("disabled","disabled");
	$("#endRate").attr("disabled","disabled");
	
	if(orgCode=="1"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="2"){
		$("#startRate").val("97"); $("#endRate").val("103");
	}else if(orgCode=="3"){
		$("#startRate").val("92"); $("#endRate").val("100");
	}else if(orgCode=="4"){
		$("#startRate").val("97"); $("#endRate").val("103");
		$("#startRate").removeAttr("disabled");
		$("#endRate").removeAttr("disabled");
	}else if(orgCode=="5"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="6"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="7"){
		$("#startRate").val("97"); $("#endRate").val("103");
	}else if(orgCode=="9"){
		$("#startRate").val("97"); $("#endRate").val("103");
	}else if(orgCode=="10"){
		$("#startRate").val("95"); $("#endRate").val("100");
	}else if(orgCode=="11"){
		$("#startRate").val("97.5"); $("#endRate").val("102.5");
	}else if(orgCode=="12"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="13"){
		$("#startRate").val("97.5"); $("#endRate").val("102.5");
	}else if(orgCode=="14"){
		$("#startRate").val("97.5"); $("#endRate").val("102.5");
	}else if(orgCode=="15"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="16"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="17"){
		$("#startRate").val("97.5"); $("#endRate").val("102.5");
	}else if(orgCode=="18"){
		$("#startRate").val("95"); $("#endRate").val("100");
	}else if(orgCode=="19"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="20"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="21"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="22"){
		$("#startRate").val("98"); $("#endRate").val("102");
	}else if(orgCode=="23"){
		$("#startRate").val("97"); $("#endRate").val("103");
		$("#startRate").removeAttr("disabled");
		$("#endRate").removeAttr("disabled");
	}else if(orgCode=="24"){
		$("#startRate").val("96"); $("#endRate").val("100");
	}else if(orgCode=="56"){
		$("#startRate").val("97"); $("#endRate").val("103");
	}else if(orgCode=="25"){
		$("#startRate").val("97"); $("#endRate").val("103");
	}else{
		$("#startRate").val("0"); $("#endRate").val("0");
	}
}

function setDiv(index){
	if(index=='D'){
		$('#spanDay').show();
		$('#spanYear').hide();
		$('#spanMonth').hide();
	}else if(index=='M'){
		$('#spanMonth').show();
		$('#spanDay').hide();
		$('#spanYear').hide();
	}else if(index=='Y'){
		$('#spanYear').show();
		$('#spanMonth').hide();
		$('#spanDay').hide();
	}
}

function moreChart(idx){
	if(idx=="1"){
		$('#graph_view').highcharts({
			 credits: {
		            enabled: false
		        },
		        chart: {
		        	 type: 'column', //area  ,  column, line, scatter
		        	 width: 900
		        },
		        title: {
		            text: '요일별 낙찰사정률 분포'
		        },
		        subtitle: {
		            text: ''
		        },
		        <c:if test='${!empty valueChart[0]}'>
		        xAxis: {
		        	min:<c:out value='${valueChart[0].minavg}'/>,
		        	max:<c:out value='${valueChart[0].maxavg}'/>
		        },
		        </c:if>
		        yAxis: {
		        	min:0,
		            title: {
		                text: '빈도수'
		            }
		        },
		        plotOptions: {
		        	line: {
		                dataLabels: {
		                    enabled: true
		                },
		                enableMouseTracking: true
		            }
		        },
		        tooltip: {
		        	valueSuffix: '회'
		        },
		        series: [{
		            name: '월요일',
		           // color: 'rgba(223, 83, 83, .5)',	           
		            data : [<c:forEach items="${weekDayChart}" var="row" varStatus="status">
		                <c:if test="${!empty row.weekDay0}">
		                [${row.weekDay0},${row.weekDay0Cnt}]	
		                </c:if>
		            <c:if test="${not status.last}">,</c:if>
		            
					</c:forEach>]
		        },
		        {
		            name: '화요일',	            
		            data : [<c:forEach items="${weekDayChart}" var="row" varStatus="status">
		                <c:if test="${!empty row.weekDay1}">
	                    [${row.weekDay1},${row.weekDay1Cnt}]
	                    </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '수요일',	           
		             data : [<c:forEach items="${weekDayChart}" var="row" varStatus="status">
		                <c:if test="${!empty row.weekDay2}">
	                    [${row.weekDay2},${row.weekDay2Cnt}]
	                    </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '목요일',	           
		            data : [<c:forEach items="${weekDayChart}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay3}">
			            [${row.weekDay3},${row.weekDay3Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '금요일',	           
		            data : [<c:forEach items="${weekDayChart}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay4}">
			            [${row.weekDay4},${row.weekDay4Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        }]
		    });
	}else if(idx=="2"){
		$('#more_rankList').highcharts({  
	        chart: {
	        	height: 1024,
	        	width: 720,
	            type: 'bar'
	        },
	        title: {
					   text: ''
					},
	        xAxis: {
	            categories: [<c:forEach items="${top50List}" var="row" varStatus="status">
	            ${row.average2}
	            <c:if test="${not status.last}">,</c:if>
				</c:forEach>]
	        },
	        yAxis: {
	            min: 0,
	            title: {
					   text: ''
					}
	        },
	        tooltip: {
	        	formatter: function() {
	        		var x =  this.x;
	        		var s = "";
	                $.each(this.points, function(i, point) {
	                    s += '<b>'+point.x +', '+ point.y+'(회)</b>';
	                });

	                return s;
	            },

	            shared: true
	        },
	        plotOptions: {
	            bar: {
	                dataLabels: {
	                    enabled: true
	                }
	            }
	        },  
	         legend: {
	            enabled: false
	        },     
	        credits: {
	            enabled: false
	        },
	        series: [{
	        color : '#136C74',
	            data: [<c:forEach items="${top50List}" var="row" varStatus="status">
				<c:choose>
				<c:when test="${status.index eq 0}">{y:${row.cnt},marker:{color: '#CEFF82'}}</c:when>
				<c:when test="${status.index eq 1}">{y:${row.cnt},marker:{color: '#40BD9B'}}</c:when>
				<c:otherwise>${row.cnt}</c:otherwise>
				</c:choose>		
	            <c:if test="${not status.last}">,</c:if>
				</c:forEach>]
	        }]
	    });
	}else if(idx=="3"){
		//예외구간 차트 2개로 표시
		$('#graph_view1').highcharts({
			 credits: {
		            enabled: false
		        },
		        chart: {
		        	 type: 'column', //area  ,  column, line, scatter
		        	 width:440
		        },
		        title: {
		            text: '99 미만 구간 낙찰사정률 분포 '
		        },
		        subtitle: {
		            text: ''
		        },
		        <c:if test='${!empty valueChart1[0]}'>
		        xAxis: {
		        	min:<c:out value='${valueChart1[0].minavg}'/>,
		        	max:<c:out value='${valueChart1[0].maxavg}'/>
		        },
		        </c:if>
		        yAxis: {
		        	min:0,
		            title: {
		                text: '빈도수'
		            }
		        },
		        plotOptions: {
		        	line: {
		                dataLabels: {
		                    enabled: true
		                },
		                enableMouseTracking: true
		            }
		        },
		        tooltip: {
		        	valueSuffix: '회'
		        },
		        series: [{
		            name: '월요일',
		            //color: 'rgba(223, 83, 83, .5)',	           
		            data : [<c:forEach items="${weekDayChart1}" var="row" varStatus="status">
		            	<c:if test="${!empty row.weekDay0}">
		                [${row.weekDay0},${row.weekDay0Cnt}]
		                </c:if>
		            <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '화요일',	            
		            data : [<c:forEach items="${weekDayChart1}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay1}">    
			            [${row.weekDay1},${row.weekDay1Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '수요일',	           
		             data : [<c:forEach items="${weekDayChart1}" var="row" varStatus="status">
			             <c:if test="${!empty row.weekDay2}">   
			             [${row.weekDay2},${row.weekDay2Cnt}]
			             </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '목요일',	           
		            data : [<c:forEach items="${weekDayChart1}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay3}">
			            [${row.weekDay3},${row.weekDay3Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '금요일',	           
		            data : [<c:forEach items="${weekDayChart1}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay4}">
			            [${row.weekDay4},${row.weekDay4Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        }]
		    });
		
		$('#graph_view2').highcharts({
			 credits: {
		            enabled: false
		        },
		        chart: {
		        	 type: 'column', //area  ,  column, line, scatter
		        	 width:440
		        },
		        title: {
		            text: '101 이상 구간 낙찰사정률 분포'
		        },
		        subtitle: {
		            text: ''
		        },
		        <c:if test='${!empty valueChart2[0]}'>
		        xAxis: {
		        	min:<c:out value='${valueChart2[0].minavg}'/>,
		        	max:<c:out value='${valueChart2[0].maxavg}'/>
		        },
		        </c:if>
		        yAxis: {
		        	min:0,
		            title: {
		                text: '빈도수'
		            }
		        },
		        plotOptions: {
		        	line: {
		                dataLabels: {
		                    enabled: true
		                },
		                enableMouseTracking: true
		            }
		        },
		        tooltip: {
		        	valueSuffix: '회'
		        },
		        series: [{
		            name: '월요일',
		            //color: 'rgba(223, 83, 83, .5)',	           
		            data : [<c:forEach items="${weekDayChart2}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay0}">    
			            [${row.weekDay0},${row.weekDay0Cnt}]
			            </c:if>
		            <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '화요일',	            
		            data : [<c:forEach items="${weekDayChart2}" var="row" varStatus="status">
		           		<c:if test="${!empty row.weekDay1}">
	                    [${row.weekDay1},${row.weekDay1Cnt}]
	                    </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '수요일',	           
		             data : [<c:forEach items="${weekDayChart2}" var="row" varStatus="status">
		             	<c:if test="${!empty row.weekDay2}">
	                    [${row.weekDay2},${row.weekDay2Cnt}]
	                    </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '목요일',	           
		            data : [<c:forEach items="${weekDayChart2}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay3}">
			            [${row.weekDay3},${row.weekDay3Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        },
		        {
		            name: '금요일',	           
		            data : [<c:forEach items="${weekDayChart2}" var="row" varStatus="status">
			            <c:if test="${!empty row.weekDay4}">
			            [${row.weekDay4},${row.weekDay4Cnt}]
			            </c:if>
	                <c:if test="${not status.last}">,</c:if>
					</c:forEach>]
		        }]
		    });
	}
}
</script>

</body>
</html>