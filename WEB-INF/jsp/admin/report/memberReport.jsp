<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 관리자 회원승인된 고객관리 목록 & 회원신청관리 목록
 * @author PHJ
 * @since 2016. 3. 18.
 * @version 1.0
 * @see
 */
--%>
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
		<jsp:useBean id="toDay" class="java.util.Date" />
        <fmt:formatDate var="toDayStr" value="${toDay}" pattern="yyyy-MM-dd" />	
			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			<form name="searchForm" id="searchForm" action="/admin/report/member/reportList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum"/>
			<input type="hidden" name="excelYn" id="excelYn"/>
			
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">

                  	<label for="searchSalesManagerIdx">영업담당자:</label>
                    <select name="searchSalesManagerIdx" id="searchSalesManagerIdx" onchange="fnGoPage(1);">
                        <option value="" label="-선택-" />
                        <c:forEach var="analysisManager" items="${staffList}" varStatus="status">
                            <option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == search.searchSalesManagerIdx}"> selected</c:if> />
                        </c:forEach>
                    </select>
                </div>

                <div>
					 <label for="searchSalesManagerIdx">기간검색:</label>
                     <input type="radio" value="D" name="report_cd" <c:if test="${empty search.report_cd or search.report_cd eq 'D'}">checked</c:if>>일간</input>
                     <input type="radio" value="W" name="report_cd" <c:if test="${search.report_cd eq 'W'}">checked</c:if>>주간</input>
                     <input type="radio" value="M" name="report_cd" <c:if test="${search.report_cd eq 'M'}">checked</c:if>>월간</input>
                     <input type="radio" value="Y" name="report_cd" <c:if test="${search.report_cd eq 'Y'}">checked</c:if>>연간</input>
					 &nbsp;&nbsp;	
						<span id="spanDay">
						<input name="searchStartDay" id="searchStartDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchStartDay }"/>
						~
						<input name="searchEndDay" id="searchEndDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchEndDay }"/>
						</span>
						<span id="spanMonth">
						<input type="text" name="searchMonth" id="searchMonth" value="${search.searchMonth}" style="width: 100px;"/>
						</span>
						<span id="spanYear">
						<select name="searchYear" id="searchYear">
	                        <option value="" label="-선택-" />
	                        <option value="2019" label="2019" <c:if test="${search.searchYear eq '2019'}"> selected</c:if> />
	                        <option value="2020" label="2020" <c:if test="${search.searchYear eq '2020'}"> selected</c:if> />
	                        <option value="2021" label="2021" <c:if test="${search.searchYear eq '2021'}"> selected</c:if> />
	                        <option value="2022" label="2022" <c:if test="${search.searchYear eq '2022'}"> selected</c:if> />
	                        <option value="2023" label="2023" <c:if test="${search.searchYear eq '2023'}"> selected</c:if> />
	                    </select>
                    	</span>
                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
				<div> 
				
				</div>
            </div>
            <!--[Search area end]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">

						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
	                    <span>총 ${paginationInfo.totalRecordCount} 건</span>
						</div>
						
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:120px;"/>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col" rowspan="3">성명</th>
									<th scope="col" colspan="7">회원사유형</th>
									<th scope="col" colspan="2">낙찰금액</th>
									<th scope="col" colspan="2">낙찰건수</th>
									<th scope="col" colspan="3" rowspan="2" class="bg">업체유형</th>
								</tr>
								<tr>
									<th scope="col" rowspan="2" style="border-top:0px;">당월신규</th>
									<th scope="col" rowspan="2" style="border-top:0px;">종합</th>
									<th scope="col" rowspan="2" style="border-top:0px;">재진행</th>
									<th scope="col" rowspan="2" style="border-top:0px;">본인재진행</th>
									<th scope="col" rowspan="2" style="border-top:0px;">총회원사</th>
									<th scope="col" rowspan="2" style="border-top:0px;">당월정지</th>
									<th scope="col" rowspan="2" style="border-top:0px;">정지업체</th>
									<th scope="col" style="border-top:0px;">월간낙찰</th>
									<th scope="col" style="border-top:0px;">연간낙찰</th>
									<th scope="col" rowspan="2" style="border-top:0px;">월간</th>
									<th scope="col" rowspan="2" style="border-top:0px;">연간</th>
								</tr>
								<tr>
									<th scope="col" style="border-top:0px;">금액</th>
									<th scope="col" style="border-top:0px;">금액</th>
									<th scope="col" style="border-top:0px;">종합</th>
									<th scope="col" style="border-top:0px;">전문</th>
									<th scope="col" class="bg" style="border-top:0px;">전.통.소</th>
								</tr>
							</thead>

							<tbody>
							<c:set var="sumCntI" value="0"/>
							<c:set var="sumCntType2" value="0"/>
							<c:set var="sumCntR" value="0"/>
							<c:set var="sumCntMr" value="0"/>
							<c:set var="sumCntAll" value="0"/>
							<c:set var="sumCntDs" value="0"/>
							<c:set var="sumCntS" value="0"/>
							<c:set var="sumCntS" value="0"/>
							<c:set var="sumPrice" value="0"/>
							<c:set var="sumPriceAll" value="0"/>
							<c:set var="sumNakchal" value="0"/>
							<c:set var="sumNakchalAll" value="0"/>
							<c:set var="sumType2" value="0"/>
							<c:set var="sumType1" value="0"/>
							<c:set var="sumType" value="0"/>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<c:if test="${result.mpBidinManagerIdx ne '1'}">
								<tr>
									<td class="txt_pad fb">${result.mpBidinManager}</td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countI}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countType2}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countR}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countMr}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countAll}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countDs}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countS}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${result.nakchalPrice}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${result.nakchalPriceAll}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.nakchalCnt}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.nakchalCntAll}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.companyType2}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.companyType1}" pattern="#,##0" type="number"/></td>
									<td class="bg"><fmt:formatNumber value="${result.companyType}" pattern="#,##0" type="number"/></td>
								</tr>
								<c:set var="sumCntI" value="${sumCntI+result.countI}"/>
								<c:set var="sumCntType2" value="${sumCntType2+result.countType2}"/>
								<c:set var="sumCntR" value="${sumCntR+result.countR}"/>
								<c:set var="sumCntMr" value="${sumCntMr+result.countMr}"/>
								<c:set var="sumCntAll" value="${sumCntAll+result.countAll}"/>
								<c:set var="sumCntDs" value="${sumCntDs+result.countDs}"/>
								<c:set var="sumCntS" value="${sumCntS+result.countS}"/>
								<c:set var="sumPrice" value="${sumPrice+result.nakchalPrice}"/>
								<c:set var="sumPriceAll" value="${sumPriceAll+result.nakchalPriceAll}"/>
								<c:set var="sumNakchal" value="${sumNakchal+result.nakchalCnt}"/>
								<c:set var="sumNakchalAll" value="${sumNakchalAll+result.nakchalCntAll}"/>
								<c:set var="sumType2" value="${sumType2+result.companyType2}"/>
								<c:set var="sumType1" value="${sumType1+result.companyType1}"/>
								<c:set var="sumType" value="${sumType+result.companyType}"/>
								</c:if>
							</c:forEach>
							
							<c:if test="${not empty resultList}">
							<!-- 소계 -->
							<tr style="background-color: #f1f1c1;">
								<td class="txt_pad fb">소계</td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntI}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntType2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntR}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntMr}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntDs}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntS}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad txt_r"><fmt:formatNumber value="${sumPrice}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad txt_r"><fmt:formatNumber value="${sumPriceAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumNakchal}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumNakchalAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumType2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumType1}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumType}" pattern="#,##0" type="number"/></td>
							</tr>
							<!--// 소계 -->
							<tr><td colspan="15" class="txt_pad">&nbsp;</td></tr>
							</c:if>
							
							<c:set var="sum2CntI" value="0"/>
							<c:set var="sum2CntType2" value="0"/>
							<c:set var="sum2CntR" value="0"/>
							<c:set var="sum2CntMr" value="0"/>
							<c:set var="sum2CntAll" value="0"/>
							<c:set var="sum2CntDs" value="0"/>
							<c:set var="sum2CntS" value="0"/>
							<c:set var="sum2CntS" value="0"/>
							<c:set var="sum2Price" value="0"/>
							<c:set var="sum2PriceAll" value="0"/>
							<c:set var="sum2Nakchal" value="0"/>
							<c:set var="sum2NakchalAll" value="0"/>
							<c:set var="sum2Type2" value="0"/>
							<c:set var="sum2Type1" value="0"/>
							<c:set var="sum2Type" value="0"/>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<c:if test="${result.mpBidinManagerIdx eq '1'}">
								<tr>
									<td class="txt_pad fb">${result.mpBidinManager}</td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countI}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countType2}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countR}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countMr}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countAll}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countDS}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.countS}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${result.nakchalPrice}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${result.nakchalPriceAll}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.nakchalCnt}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.nakchalCntAll}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.companyType2}" pattern="#,##0" type="number"/></td>
									<td class="txt_pad"><fmt:formatNumber value="${result.companyType1}" pattern="#,##0" type="number"/></td>
									<td class="bg"><fmt:formatNumber value="${result.companyType}" pattern="#,##0" type="number"/></td>
								</tr>
								<c:set var="sum2CntI" value="${sum2CntI+result.countI}"/>
								<c:set var="sum2CntType2" value="${sum2CntType2+result.countType2}"/>
								<c:set var="sum2CntR" value="${sum2CntR+result.countR}"/>
								<c:set var="sum2CntMr" value="${sum2CntMr+result.countMr}"/>
								<c:set var="sum2CntAll" value="${sum2CntAll+result.countAll}"/>
								<c:set var="sum2CntDs" value="${sum2CntDs+result.countDs}"/>
								<c:set var="sum2CntS" value="${sum2CntS+result.countS}"/>
								<c:set var="sum2Price" value="${sum2Price+result.nakchalPrice}"/>
								<c:set var="sum2PriceAll" value="${sum2PriceAll+result.nakchalPriceAll}"/>
								<c:set var="sum2Nakchal" value="${sum2Nakchal+result.nakchalCnt}"/>
								<c:set var="sum2NakchalAll" value="${sum2NakchalAll+result.nakchalCntAll}"/>
								<c:set var="sum2Type2" value="${sum2Type2+result.companyType2}"/>
								<c:set var="sum2Type1" value="${sum2Type1+result.companyType1}"/>
								<c:set var="sum2Type" value="${sum2Type+result.companyType}"/>
								</c:if>
							</c:forEach>
							
							<c:if test="${not empty resultList}">
							<!-- 기타소계 -->
							<tr style="background-color: #f1f1c1;">
								<td class="txt_pad fb">기타소계</td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntI}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntType2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntR}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntMr}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntDs}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2CntS}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad txt_r"><fmt:formatNumber value="${sum2Price}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad txt_r"><fmt:formatNumber value="${sum2PriceAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2Nakchal}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2NakchalAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2Type2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2Type1}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sum2Type}" pattern="#,##0" type="number"/></td>
							</tr>
							<!--// 기타소계 -->
							<tr><td class="txt_pad" colspan="15">&nbsp;</td></tr>
							<!-- 합계 -->
							<tr style="background-color: #f1f1c1;">
								<td class="txt_pad fb">합계</td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntI+sum2CntI}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntType2+sum2CntType2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntR+sum2CntR}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntMr+sum2CntMr}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntAll+sum2CntAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntDs+sum2CntDs}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCntS+sum2CntS}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad txt_r"><fmt:formatNumber value="${sumPrice+sum2Price}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad txt_r"><fmt:formatNumber value="${sumPriceAll+sum2PriceAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumNakchal+sum2Nakchal}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumNakchalAll+sum2NakchalAll}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumType2+sum2Type2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumType1+sum2Type1}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumType+sum2Type}" pattern="#,##0" type="number"/></td>
							</tr>
							<!--// 기타소계 -->
							</c:if>
							<c:if test="${empty  resultList}">
								<tr><td colspan="15" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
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
	$(document).ready( function() {
		setDiv('<c:out value="${search.report_cd}"/>');

		options = {
			    pattern: 'yyyy-mm', // Default is 'mm/yyyy' and separator char is not mandatory
			    startYear: 2019,
			    finalYear: 2023,
			    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
 			};

			$('#searchMonth').monthpicker(options);
			
		//달력
		ASM.comp.calendar($("#searchStartDay, #searchEndDay"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
	    
	    //기간검색
	    $('input[name=report_cd]').bind('click',function(e){
	    	setDiv($(this).val());
	    	if($(this).val()=='D'){
    			var date = new Date();
    			var toDate = date.getFullYear()+"-"+(("00"+(date.getMonth()+1)).slice(-2))+"-"+(("00"+(date.getDate())).slice(-2));
				$("#searchStartDay").val(toDate);
				$("#searchEndDay").val(toDate);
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
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
	    //종료예정업체조회
	    $('#search_end_client').bind('click', function(e) {
	    	e.preventDefault();
	    	location.href="/admin/member/${approved}/soonClosingClientList";
		});
	    //초기화
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	location.href="/admin/member/${approved}/clientList.do";
		});
	    
	    //excel download
	    $('.search_excel').bind('click', function(e) {
	    	e.preventDefault();
	    	
	    	$('#excelYn').val('Y');
	    	
	    	fnGoPage(1);
		});
	   
	    
	    $('.front_login').bind('click', function(e) {
	    	e.preventDefault();

	    	var data = $(this).attr('asm-data');
			var mpNum = ASM.getParameter('mpNum', data);
			
			//main
			AdminFrontLink.login('/main.do',mpNum);
	    });
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}
	
	function setDiv(index){
		if(index=='D'){
    		$('#spanDay').show();
    		$('#spanYear').hide();
    		$('#spanMonth').hide();
    	}else if(index=='W'){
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
