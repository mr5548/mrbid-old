<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<style>
.paddingR {
    text-align: left;
    padding: 8px;
}

.tbodyR tr:nth-child(even){background-color: #f2f2f2}
.tbodyR th {
    background-color: #4CAF50;
    color: white;
}
</style>
<div style="margin: auto; width: 85%; border: 3px solid #73AD21; padding: 3px;">
<div style="background-color: white;border:1px solid #DFDFDF">
	<div>
	<form name="analysisForm" id="analysisForm" method="post">
	<input name="startAjax" type="text" id="startAjax" style="width:80px;" value="${paramMap.startAjax}" />
	<span><a href="#" class="ajax_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
	~
	<input name="endAjax" type="text" id="endAjax" style="width:80px;" value="${paramMap.endAjax}" />
	<span><a href="#" class="ajax_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
	<span><a href="javascript:processAnalysis()"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
	</form>
	</div>
	<div class="fb fl" style="margin-top:10px;" title="전체공고수/100억미만공고수/(조달청,행정안전부)금액제시업체수">
	* 나라장터공고 
	<br/>&nbsp;&nbsp;(${totalAnalysisOpen[0].totalcnt}/${totalAnalysisOpen[0].total100cnt}/${totalAnalysisOpen[0].mytotal})
	</div>
	<!--[분석유형 목록]-->
	<div id="result">
		<table width="100%" class="">
			<caption>
				분석통합데이터
			</caption>

			<colgroup>
				<col style="width:auto;"/>
				<col style="width:auto;"/>
				<col style="width:auto;"/>
			</colgroup>
			
			
            <c:forEach var="total" items="${totalAnalysisInfo}" varStatus="totalStatus">
			<fmt:parseNumber var="t1016" integerOnly="true" type="number" value="${total.t1016}" />
			<fmt:parseNumber var="t1010" integerOnly="true" type="number" value="${total.t1010}" />
			<fmt:parseNumber var="t985" integerOnly="true" type="number" value="${total.t985}" />
			<fmt:parseNumber var="t984" integerOnly="true" type="number" value="${total.t984}" />
			</c:forEach>
			<tbody class="tbodyR">
				<tr>
					<th class="paddingR">낙찰사정율</<th>
					<th class="paddingR">합계</th>
					<th class="paddingR">비율</th>
				</tr>
				<c:if test="${t1016>0}">
				<tr <c:forEach var="row" items="${topList}"><c:if test="${row eq t1016}">style="color:blue"</c:if></c:forEach>>
					<td class="paddingR">101.6 이상</td>
					<td class="paddingR">${t1016}<div id="hover_top1" style="display:none;position:absolute;background-color:white;padding:10px 10px 10px 10px"><button class="nakchal" type="button">복사</button></div></td>
					<td class="paddingR"><fmt:formatNumber value="${(t1016/sumCount)*100}" type="pattern" pattern="0.0" />%</td>
				</tr>
				</c:if>
				<c:if test="${t1010>0}">
				<tr <c:forEach var="row" items="${topList}"><c:if test="${row eq t1010}">style="color:blue"</c:if></c:forEach>>
					<td class="paddingR">101.0 ~ 101.5</td>
					<td class="paddingR">${t1010}<div id="hover_top2" style="display:none;position:absolute;background-color:white;padding:10px 10px 10px 10px"><button class="nakchal" type="button">복사</button></div></td>
					<td class="paddingR"><fmt:formatNumber value="${(t1010/sumCount)*100}" type="pattern" pattern="0.0" />%</td>
				</tr>
				</c:if>
				<c:forEach var="total" items="${totalAnalysisInfo}" varStatus="totalStatus">
				<c:if test="${total.txtRate != '0.0'}">
				<tr <c:forEach var="row" items="${topList}"><c:if test="${row eq total.tdetail}">style="color:blue"</c:if></c:forEach>>
					<td class="paddingR">${total.txtRate}</td>
					<td class="paddingR">${total.tdetail}<div id="${total.txtRate}" style="display:none;position:absolute;background-color:white;padding:10px 10px 10px 10px"><button class="nakchal" type="button">복사</button></div></td>
					<td class="paddingR"><fmt:formatNumber value="${(total.tdetail/sumCount)*100}" type="pattern" pattern="0.0" />%</td>
				</tr>
				</c:if>
				</c:forEach>
				<c:if test="${t985>0}">
				<tr <c:forEach var="row" items="${topList}"><c:if test="${row eq t985}">style="color:blue"</c:if></c:forEach>>
					<td class="paddingR">98.5 ~ 98.9</td>
					<td class="paddingR">${t985}<div id="hover_bottom1" style="display:none;position:absolute;background-color:white;padding:10px 10px 10px 10px"><button class="nakchal" type="button">복사</button></div></td>
					<td class="paddingR"><fmt:formatNumber value="${(t985/sumCount)*100}" type="pattern" pattern="0.0" />%</td>
				</tr>
				</c:if>
				<c:if test="${t984>0}">
				<tr <c:forEach var="row" items="${topList}"><c:if test="${row eq t984}">style="color:blue"</c:if></c:forEach>>
					<td class="paddingR">98.4이하</td>
					<td class="paddingR">${t984}<div id="hover_bottom2" style="display:none;position:absolute;background-color:white;padding:10px 10px 10px 10px"><button class="nakchal" type="button">복사</button></div></td>
					<td class="paddingR"><fmt:formatNumber value="${(t984/sumCount)*100}" type="pattern" pattern="0.0" />%</td>
				</tr>
				</c:if>
				<c:if test="${empty totalAnalysisInfo}">
				<tr>
					<td class="paddingR" colspan="3">검색결과가 없습니다.</td>
				</tr>
				</c:if>
			</tbody>

		</table>
	</div>

	<!--[분석유형 목록 end]-->

</div>
<!--[분석유형 end]-->
</div>
<script type="text/javascript">
$(document).ready(function() {
	
	var hoverList2 = '${hoverList}';
	var hoverList = hoverList2.split(",");
	var firstWord = '';
	var secWord = '';
	
	$('.paddingR').on('mouseover',function(){
		$(this).children('div').css('display','block');
	});
	$('.paddingR').on('mouseout',function(){
		$(this).children('div').css('display','none');
	});
	//2024.10.21 클립보드 복사기능
	$('.nakchal').on('click',function(){
		//var nakchalData = $(this).children('div').text();
		var nakchalData = $(this).closest('div').text();
		var tmpEl = document.createElement("textarea");
		document.body.appendChild(tmpEl);
		tmpEl.value = nakchalData;
		tmpEl.select();
		tmpEl.setSelectionRange(2,9999);
		document.execCommand("copy");
		tmpEl.setSelectionRange(0,0);
		document.body.removeChild(tmpEl);
		alert("복사 되었습니다.");
	});
	
	
	
	
	/* $('#hover_bottom2').parent('td').on('mouseover',function(){
		$('#hover_bottom2').css('position','absolute');
		$('#hover_bottom2').css('display','block');
	});
	$('#hover_bottom2').parent('td').on('mouseout',function(){
		$('#hover_bottom2').css('display','none');
	});
	$('#hover_bottom1').parent('td').on('mouseover',function(){
		$('#hover_bottom2').css('position','absolute');
		$('#hover_bottom1').css('display','block');
	});
	$('#hover_bottom1').parent('td').on('mouseout',function(){
		$('#hover_bottom1').css('display','none');
	});
	$('#hover_top2').parent('td').on('mouseover',function(){
		$('#hover_bottom2').css('position','absolute');
		$('#hover_top2').css('display','block');
	});
	$('#hover_top2').parent('td').on('mouseout',function(){
		$('#hover_top2').css('display','none');
	});
	$('#hover_top1').parent('td').on('mouseover',function(){
		$('#hover_bottom2').css('position','absolute');
		$('#hover_top1').css('display','block');
	});
	$('#hover_top1').parent('td').on('mouseout',function(){
		$('#hover_top1').css('display','none');
	});


	//각 투찰율 id 마우스오버 이벤트 추가.
	for(var idx3=99;idx3<=100;idx3+=1){
		firstWord = idx3.toString();
		for(var idx2=0;idx2<=9;idx2+=1){
			
			
			secWord = idx2.toString();
			
		
			$('#' + firstWord + '\\.' + secWord).parent('td').on('mouseover',function(){
				$('#' + firstWord + '\\.' + secWord).css('display','block');
			});
			
			$('#' + firstWord + '\\.' + secWord).parent('td').on('mouseout',function(){
				$('#' + firstWord + '\\.' + secWord).css('display','none');
			});
			
			
		}
		
	} */
	
	//상세데이터값 있을시 
	if(hoverList2 !== ''){
		
		//특정사정율 98.4이하 / 98.5 ~ 98.9 / 101.0 ~ 101.5 / 101.6이상 에 클립보드 버튼 추가
		
		for(var idx =0;idx<=hoverList.length-1;idx+=2){

			if(hoverList[idx] <= 98.4){
				//98.4이하 hover_bottom2
				$('#hover_bottom2').append('<div>'+hoverList[idx+1]+' '+'</div>');
				
			}else if(hoverList[idx] >= 98.5 &&
					hoverList[idx] <= 98.9
			){
				//98.5 ~ 98.9 hover_bottom1
				$('#hover_bottom1').append('<div>'+hoverList[idx+1]+' '+'</div>');
				
			}else if(hoverList[idx] >= 99.0 &&
					hoverList[idx] <= 100.9
			){
				// 사정율 대로 따라감
				var splitHl = hoverList[idx].split(".");
				$('#' + splitHl[0] + '\\.' + splitHl[1]).append('<div>'+hoverList[idx+1]+' '+'</div>');
				
			}else if(hoverList[idx] >= 101.0 &&
					hoverList[idx] <= 101.5
			){
				//101.0 ~ 101.5 hover_top2
				$('#hover_top2').append('<div>'+hoverList[idx+1]+' '+'</div>');
				
			}else if(hoverList[idx] >= 101.6){
				//101.6이상 hover_top1	
				$('#hover_top1').append('<div>'+hoverList[idx+1]+' '+'</div>');
				
			}
			
		}
		
		
		
	}//상세데이터값 있을시 if end
	
	
	
	/* console.log('ArrSize');
	console.log(hoverList);
	console.log(typeof hoverList)
	console.log(hoverList === ''); */
	
	/* var hoverListSize = hoverList.length;
	var hoverList2 = hoverList.split(",");
	var hoverListSize2 = hoverList2.length;
	
	console.log('ArrSize');
	console.log(hoverList2);
	console.log('ArrSize');
	console.log(hoverList2[1]); */
	
	
	
	// 시작 달력 설정
	ASM.comp.calendar('#startAjax', {
		showOn : 'focus'
	});

	// 종료 달력 설정
	ASM.comp.calendar('#endAjax', {
		showOn : 'focus'
	});
	
	// 시작 날짜 버튼 바인딩
	$('.ajax_open_start_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startAjax').focus();
	});
	
	// 종료 날짜 버튼 바인딩
	$('.ajax_open_end_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#endAjax').focus();
	});
});
</script>