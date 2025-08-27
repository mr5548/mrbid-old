<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!--[검색결과 및 분석유형]-->
<!-- <div class="contentbox_div"> -->
<div class="option_box">
	<!--[검색결과]-->
	<!-- <div class="div_margin6"> -->
	<div>
		<table width="100%" class="table03 tb_03">
			<caption>검색결과</caption>
		</table>
	</div>
	<!--[검색결과 end]-->


	<!--[분석유형]-->
	<!-- <div class="contentbox_div03"> -->
	<div class="option_box_3">

		<!-- 탭영역 -->
		<%-- <jsp:include page="../include/analysisResultTab.jsp" >
			<jsp:param name="tabType" value="graph" />
		</jsp:include> --%>

		<!--[분석유형 목록]-->
		<div class="txt_pad4" style="width:100%">
			<div id="chartContainer" style="width:90%;float:left">[그래프 영역]</div>
			<div style="width:5%;float:right; border:2px solid gray;margin-top:45px;margin-right:20px;padding-left:10px;color:red;">
			<c:set var="valCnt" value="0"/>
			<table>
			<c:forEach var="announcement" items="${sortedMap}" varStatus="status">
				<c:if test="${fn:split(announcement,'=')[1]>1}">
				<c:set var="valCnt" value="1"/>
				<tr height="25px">
					<td>${fn:split(announcement,'=')[0]}(${fn:split(announcement,'=')[1]})</td>
				</tr>
				</c:if>
			</c:forEach>
			<c:if test="${valCnt==0}">
			<tr height="25px"><br/>1건 이상 없슴</tr>
			</c:if>
			</table>
			</div>
		</div>
		<!--[분석유형 목록 end]-->
		
		<!--[Paging]-->
		<div style="width:300px; padding-top:10px; margin:auto;">
			<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="processAnalysisPage"/>
			<div class="clear"></div>
		</div>
		<!--[Paging end]-->
	</div>
	<!--[분석유형 end]-->

</div>
<!--[검색결과 및 분석유형 end]-->
<input id="number" type="hidden" value="${paramMap.analysisNumber}"/>
<form id="temp_graph_data">
	<c:forEach var="analysis" items="${basicAnalysisList }" varStatus="analysisStatus" >
		<input type="hidden" class="openBidTime" value="<mr:formatDate type="long" value="${analysis.openBidTime }" pattern="yy.MM.dd" default="-"/>" />
		<input type="hidden" class="soldRateStr" value="${analysis.confirmRateStr }" />
		<input type="hidden" class="noticeName" value="${analysis.noticeName }" />
		<input type="hidden" class="basePrice" value="${analysis.basePrice }" />
		<input type="hidden" class="noticeNumber" value="${analysis.noticeNumber}" />
		<input type="hidden" class="licenseName" value="${analysis.licenseName}" />
	</c:forEach>
</form>

<script type="text/javascript">
$(document).ready(function() {
	
	// 검색결과 세팅 (검색옵션이 유지되는 상태에서 또 노출하기 때문에.. 그리고 공통 코드가 없기때문에 기존에 사용된 폼에서 조회...)
	$('#result_organ').text($('#analysisForm input[name=organOrder]').val());
	$('#result_license').text($('#analysisForm select[name=license] option:selected').text());
	
	var basicPrice = '';
	basicPrice += $('#analysisForm input[name=minBasePrice]').val();
	basicPrice += ' ~ '
	basicPrice += $('#analysisForm input[name=maxBasePrice]').val();
	
	$('#result_basic_price').text(basicPrice);
	
	// 사정율 영역 노출
	$('#bidPercent').show();

	var minBidPercent = '${paramMap.minBidPercent}';
	var maxBidPercent = '${paramMap.maxBidPercent}';
		
	minBidPercent = ASM.util.isNotEmpty(minBidPercent) ? Number(minBidPercent) : 98; 
	minBidPercent = ASM.util.isNotEmpty(minBidPercent) ? Number(minBidPercent) : 102; 
	
	var data = new Array();
	var data1 = new Array();
	var data2 = new Array();
	
	// 그래프 데이터 설정
	$('#temp_graph_data .openBidTime').each(function(idx) {
		
		var openBidTime = $('#temp_graph_data .openBidTime').eq(idx).val();
		var soldRateStr = $('#temp_graph_data .soldRateStr').eq(idx).val();
		var noticeName = $('#temp_graph_data .noticeName').eq(idx).val();
		var basePrice = $('#temp_graph_data .basePrice').eq(idx).val();
		var noticeNumber = $('#temp_graph_data .noticeNumber').eq(idx).val();
		var licenseName = $('#temp_graph_data .licenseName').eq(idx).val();
		
		//hojin
		console.log("hojin - "+openBidTime);
		
		var soldRate = Number(soldRateStr); 
		
		//if (minBidPercent <= soldRate && maxBidPercent >= soldRate) {
			data.push({
				x : openBidTime,
				y : soldRateStr,
				noticeName : noticeName,
				noticeNumber : noticeNumber,
				basePrice : basePrice,
				licenseName : licenseName				
			});
			
			data1[idx]=openBidTime;
			if(soldRateStr==""){soldRateStr=0;}
			data2[idx]= parseFloat(soldRateStr);
		//}
	});
	
	$('#chartContainer').highcharts({
		credits: {
            enabled: false
        },
        chart: {
            type: 'line'
        },
        title: {
            text: '그래프분석'
        },
        subtitle: {
            text: ''
        },
        xAxis: {
            categories: data1,
            gridLineColor: 'gray',
            gridLineWidth: 1            
        },
        yAxis: {
        	min:98,
        	max:102,
        	tickInterval: 0.5,
            title: {
                text: '사정율'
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
        	formatter: function() {
        		var x =  this.x;
        		var s = "";
                $.each(this.points, function(i, point) {
                    $.each(data, function (index, item) {
                    	 if((item.x) == x && (item.y == point.y)){
                    		 s += '<b>공사명:</b> '+item.noticeName;
                    		 s += '<br/><b>공고번호:</b> '+item.noticeNumber;
                    		 s += '<br/><b>종목:</b> '+item.licenseName;
                    		 s += '<br/><b>기초금액:</b> '+ASM.util.set_comma(item.basePrice);
                    	 }
                    });
                    s += '<br/><b>'+point.series.name +':</b> '+ point.x;
                    s += '<br/><b>사정율:</b> '+ point.y;
                });

                return s;

            },

            shared: true

        },
        series: [{
            name: '입찰일시',
            lineWidth: 2,
            marker: {
                radius: 3
            },
            data: data2

        }]
    });
	/*
	FusionCharts.ready(function(){
		var revenueChart = new FusionCharts({
		   type: "line",
		   renderAt: "chartContainer",
		   width: '100%',
		   height: "300",
		   dataFormat: "json",
		   dataSource: {
		      chart: {
		         caption: "그래프분석",
		         subCaption: "(진행중인 공사건)",
		         rotateYAxisName: "0",
		         xAxisName: "입찰일시",
		         yAxisName: "사정율",
		         yAxisMinValue: minBidPercent,
		         yAxisMaxValue: maxBidPercent,
		         lineThickness: "2",
		         paletteColors: "#0075c2",
		         baseFontColor: "#333333",
		         baseFont: "Helvetica Neue,Arial",
		         baseFontSize: '12',
		         captionFontSize: "14",
		         subcaptionFontSize: "12",
		         subcaptionFontBold: "0",
		         yAxisNameFontSize: "12",
		         xAxisNameFontSize: "12",
		         valueFontSize: "12",
		         showBorder: "0",
		         bgColor: "#ffffff",
		         showShadow: "0",
		         toolTipSepChar: ' - ',
		         canvasBgColor: "#ffffff",
		         canvasBorderAlpha: "0",
		         divlineAlpha: "100",
		         divlineColor: "#999999",
		         divlineThickness: "1",
		         divLineIsDashed: "1",
		         divLineDashLen: "1",
		         divLineGapLen: "1",
		         showXAxisLine: "1",
		         xAxisLineThickness: "1",
		         xAxisLineColor: "#999999",
		         showAlternateHGridColor: "0"
		      },
		      data: data
// 		      trendlines: [
// 		         {
// 		            "line": [
// 		               {
// 		                  "startvalue": "18500",
// 		                  "color": "#1aaf5d",
// 		                  "displayvalue": "Average{br}weekly{br}footfall",
// 		                  "valueOnRight": "1",
// 		                  "thickness": "2"
// 		               }
// 		            ]
// 		         }
// 		      ]
		   }
		});
		revenueChart.render("chartContainer");
	});
	*/
})
</script>
