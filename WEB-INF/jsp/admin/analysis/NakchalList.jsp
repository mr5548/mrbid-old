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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/successbid/nakchalList.do">
				<input type="hidden" name="excelYn" id="excelYn" value="N"/>
				
					<!--[Search area]-->
					<div class="search_box">
						<div>
							 <label for="searchSalesManagerIdx">기간검색:</label>
		                     <input type="radio" value="D" name="report_cd" <c:if test="${empty paramMap.report_cd or paramMap.report_cd eq 'D'}">checked</c:if>>일간</input>
		                     <input type="radio" value="M" name="report_cd" <c:if test="${paramMap.report_cd eq 'M'}">checked</c:if>>월간</input>
		                     <input type="radio" value="Y" name="report_cd" <c:if test="${paramMap.report_cd eq 'Y'}">checked</c:if>>연간</input>
							 &nbsp;&nbsp;	
								<span id="spanDay">
								<input name="startTimeInfo" id="startTimeInfo" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${paramMap.startTimeInfo }"/>
								~
								<input name="endTimeInfo" id="endTimeInfo" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${paramMap.endTimeInfo }"/>
								</span>
								<span id="spanMonth">
								<input type="text" name="searchMonth" id="searchMonth" value="${paramMap.searchMonth}" style="width: 100px;"/>
								</span>
								<span id="spanYear">
								<select name="searchYear" id="searchYear">
			                        <option value="" label="-선택-" />
			                        <option value="2014" label="2014" <c:if test="${paramMap.searchYear eq '2014'}"> selected</c:if> />
			                        <option value="2015" label="2015" <c:if test="${paramMap.searchYear eq '2015'}"> selected</c:if> />
			                        <option value="2016" label="2016" <c:if test="${paramMap.searchYear eq '2016'}"> selected</c:if> />
			                        <option value="2017" label="2017" <c:if test="${paramMap.searchYear eq '2017'}"> selected</c:if> />
			                        <option value="2018" label="2018" <c:if test="${paramMap.searchYear eq '2018'}"> selected</c:if> />
			                        <option value="2019" label="2019" <c:if test="${paramMap.searchYear eq '2019'}"> selected</c:if> />
			                        <option value="2020" label="2020" <c:if test="${paramMap.searchYear eq '2020'}"> selected</c:if> />
			                    </select>
		                    	</span>
		                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
		                    <span style="font-size:13px;font-weight: bold;vertical-align: middle;padding-left:5px;}">(2014년, 2015년 월간 데이터는 분기별 집계)</span>
		                </div>
						
					</div>
					<!--[Search area end]-->
					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
								<a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>
							</div>
	
							<div class="fb fl" style="margin:10px 0; padding-left:10px;">
							분석관별 낙찰 현황
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">분석관</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰(%)</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">낙찰금액(%)</th>
										<th scope="col">낙찰평균금액</th>
										<th scope="col">업체공고수</th>
										<th scope="col">업체공고<br/>낙찰(%)</th>
										<th scope="col">50억 이상<br/>공고수</th>
										<th scope="col">50억 이상<br/>공고(%)</th>
										<th scope="col">10억 이상<br/>공고수</th>
										<th scope="col" class="bg">10억 이상<br/>공고(%)</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalList }">
											<c:forEach var="successBidStatus" items="${nakChalList}" varStatus="status">
												<tr>
													<td class="txt_pad">${successBidStatus.manager}</td>
													<td class="txt_pad">${successBidStatus.cnt}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cntRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<c:set var="subTotal" value="${subTotal+successBidStatus.sumPrice}" />
													<fmt:formatNumber value="${successBidStatus.sumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.sumPriceRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.avgPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.mpCnt}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.mpCntRate}" pattern="#.##" /></td>
													<td class="txt_pad">${successBidStatus.cnt5}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cnt5Rate}" pattern="#.##" /></td>
													<td class="txt_pad">${successBidStatus.cnt1}</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cnt1Rate}" pattern="#.##" /></td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="12">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
								<tfoot>
									<tr>
										<td class="txt_pad">총계</td>
										<td class="txt_pad" colspan="2"></td>
										<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal"><fmt:formatNumber value="${subTotal}" pattern="#,###" /></td>
										<td class="txt_pad" colspan="8"></td>
									</tr>
								</tfoot>
							</table>
							
							<div class="fb fl" style="margin-top:20px;margin-bottom:10px; padding-left:10px;">
							면허별 낙찰 현황
							</div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="10%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">분석관</th>
									    <th scope="col">면허</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">총면허수(그룹)</th>
										<th scope="col">총낙찰금액(그룹)</th>
										<th scope="col">총면허(%)</th>
										<th scope="col">총낙찰금액(%)</th>
										<th scope="col" class="bg">총면허수 대비<br/>낙찰평균금액</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalLIList }">
											<c:forEach var="successBidStatus" items="${nakChalLIList }" varStatus="status">
												<tr>
													<td class="txt_pad">${successBidStatus.manager}</td>
													<td class="txt_pad">${successBidStatus.license}</td>
													<td class="txt_pad">${successBidStatus.cnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<c:set var="subTotal" value="${subTotal+successBidStatus.sumPrice}" />
													<fmt:formatNumber value="${successBidStatus.sumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.tCnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.tSumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cntRate}" pattern="#.##" /></td>
													
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.priceRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.avgPrice}" pattern="#,###" />
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
							
							<div class="fb fl" style="margin-top:20px;margin-bottom:10px; padding-left:10px;">
							지역별 낙찰 현황
							</div>
							
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="5%"/>
									<col width="10%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">분석관</th>
									    <th scope="col">지역</th>
										<th scope="col">낙찰건수</th>
										<th scope="col">낙찰금액</th>
										<th scope="col">총면허수(그룹)</th>
										<th scope="col">총낙찰금액(그룹)</th>
										<th scope="col">총면허(%)</th>
										<th scope="col">총낙찰금액(%)</th>
										<th scope="col" class="bg">총면허수 대비<br/>낙찰평균금액</th>
									</tr>
								</thead>
	
								<tbody>
									<c:set var="subTotal" value="0" />
									<c:choose>
										<c:when test="${!empty nakChalLOList}">
											<c:forEach var="successBidStatus" items="${nakChalLOList}" varStatus="status">
												<tr>
													<td class="txt_pad">${successBidStatus.manager}</td>
													<td class="txt_pad">${successBidStatus.local}</td>
													<td class="txt_pad">${successBidStatus.cnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
													<c:set var="subTotal" value="${subTotal+successBidStatus.sumPrice}" />
													<fmt:formatNumber value="${successBidStatus.sumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">${successBidStatus.tCnt}</td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.tSumPrice}" pattern="#,###" />
													</td>
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.cntRate}" pattern="#.##" /></td>
													
													<td class="txt_pad">
													<fmt:formatNumber value="${successBidStatus.priceRate}" pattern="#.##" /></td>
													<td class="txt_pad txt_r" style="word-break:normal;word-wrap:normal">
														<fmt:formatNumber value="${successBidStatus.avgPrice}" pattern="#,###" />
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
							
	
						</div>
						<!--[Table content area end]-->
	
	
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
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
$(document).ready(function() {
	
	setDiv('<c:out value="${paramMap.report_cd}"/>');

	options = {
		    pattern: 'yyyy-mm', 
		    startYear: 2014,
		    finalYear: 2020,
		    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
			};

	$('#searchMonth').monthpicker(options);
		
	//달력
	ASM.comp.calendar($("#startTimeInfo, #endTimeInfo"),{showOn: "both"});
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
    
    //기간검색
    $('input[name=report_cd]').bind('click',function(e){
    	setDiv($(this).val());
    	if($(this).val()=='D'){
			var date = new Date();
			var toDate = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2))+"-"+(("00"+(date.getDate())).slice(-2));
			$("#startTimeInfo").val(toDate);
			$("#endTimeInfo").val(toDate);
    	}else if($(this).val()=='W'){
			var date = new Date();
			date.setDate(date.getDate() - (7+date.getDay()-1));
			var preDate1 = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2))+"-"+(("00"+(date.getDate())).slice(-2));
			
			var date2 = new Date();
			date2.setDate(date2.getDate() - date2.getDay());
			var preDate2 = date2.getFullYear()+"-"+(("00"+(date2.getMonth()+1)).slice(-2))+"-"+(("00"+(date2.getDate())).slice(-2));
			$("#startTimeInfo").val(preDate1);
			$("#endTimeInfo").val(preDate2);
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
	
	// 기간 초기화 버튼 바인딩
	$('.btn_init_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').val('');
		$('#endTimeInfo').val('');
	});

	// 검색 버튼 바인딩
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		$('#excelYn').val('N');
		$('#searchForm').submit();
	});
	
	//excel download
    $('.search_excel').bind('click', function(e) {
    	e.preventDefault();
    	
    	$('#excelYn').val('Y');
    	
    	$('#searchForm').submit();
	});
});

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
</script>

</body>
</html>