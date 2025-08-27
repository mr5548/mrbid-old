<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 영업부 콜 통계
 * @author PHJ
 * @since 2022. 2. 21.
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

			<form name="searchForm" id="searchForm" action="/admin/report/member/callList.do" method="post">
			<input type="hidden" name="saveDay" id="saveDay" value="" />
			<input type="hidden" name="excelYn" id="excelYn" value=""/>
			
            <!--[Search area]-->
            <div class="search_box">
                <div>
					 <label for="searchSalesManagerIdx">기간검색:</label>
						<span id="spanDay">
						<input name="searchStartDay" id="searchStartDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchStartDay}"/>
						~
						<input name="searchEndDay" id="searchEndDay" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchEndDay}"/>
						</span>
                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                </div>
                <br>
				<div> 
					<!-- 2023.10.17 기간 단일날짜 검색 추가  -->
					<label for="searchSalesManagerIdx">기간검색(단일날짜):</label>
					<input name="searchStartDay_1day" id="searchStartDay_1day" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchStartDay}"/>
					
				</div>
            </div>
            <!--[Search area end]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
						<a href="#" class="btn27 btnGray27" id="insert_btn"><span>등록</span></a>
							<a href="#" class="btn27 btnRed27 search_excel"><span>Excel저장</span></a>
						</div>
						<div class="clear"></div>
						
						<c:if test="${empty  resultList}">
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col" rowspan="2">영업자</th>
									<th scope="col" colspan="6">발신</th>
								</tr>
								<tr>
									<th scope="col" style="border-top:0px;">전화번호</th>
									<th scope="col" style="border-top:0px;">총건수</th>
									<th scope="col" style="border-top:0px;">통화성공</th>
									<th scope="col" style="border-top:0px;">부재중</th>
									<th scope="col" style="border-top:0px;">통화중</th>
									<th scope="col" style="border-top:0px;">기타</th>
								</tr>
							</thead>
							<tbody>
								<tr><td colspan="7" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</tbody>
						</table>
						</c:if>
								
						<c:forEach items="${resultList}" var="result" varStatus="status">
						<c:choose>
							<c:when test="${status.index eq 0}">
							<c:set var="table_Ui" value="S"/>
							</c:when>
							<c:when test="${status.last eq true}">
							<c:set var="table_Ui" value="E"/>
							</c:when>
							<c:when test="${resultList[status.index].reportDt ne resultList[status.count].reportDt}">
							<c:set var="table_Ui" value="R"/>
							</c:when>
							<c:otherwise>
							<c:set var="table_Ui" value=""/>
							</c:otherwise>
						</c:choose>
						<c:if test="${table_Ui eq 'S'}">
						<c:set var="sumCnt1" value="0"/>
						<c:set var="sumCnt2" value="0"/>
						<c:set var="sumCnt3" value="0"/>
						<c:set var="sumCnt4" value="0"/>
						<c:set var="sumCnt5" value="0"/>
						<div class="fb fl" style="margin:10px;">
	                   ${result.reportDt}
	                    <fmt:parseDate var="toDay_D" value="${result.reportDt}" pattern="yyyy-MM-dd" />
	                    <fmt:formatDate value="${toDay_D}" pattern="E"/>요일
	                    <a href="javascript:modify('${result.reportDt}')" class="btn18 btnRed27"><span>수정</span></a>
						</div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col" rowspan="2">영업자</th>
									<th scope="col" colspan="6">발신</th>
								</tr>
								<tr>
									<th scope="col" style="border-top:0px;">전화번호</th>
									<th scope="col" style="border-top:0px;">총건수</th>
									<th scope="col" style="border-top:0px;">통화성공</th>
									<th scope="col" style="border-top:0px;">부재중</th>
									<th scope="col" style="border-top:0px;">통화중</th>
									<th scope="col" style="border-top:0px;">기타</th>
								</tr>
							</thead>
							</c:if>
							
							<c:set var="sumCnt1" value="${sumCnt1+result.count1}"/>
							<c:set var="sumCnt2" value="${sumCnt2+result.count2}"/>
							<c:set var="sumCnt3" value="${sumCnt3+result.count3}"/>
							<c:set var="sumCnt4" value="${sumCnt4+result.count4}"/>
							<c:set var="sumCnt5" value="${sumCnt5+result.count5}"/>	

							<tbody>
							<tr>
								<td class="txt_pad fb">${result.name}</td>
								<td class="txt_pad">${result.tel}</td>
								<td class="txt_pad"><fmt:formatNumber value="${result.count1}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${result.count2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${result.count3}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${result.count4}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${result.count5}" pattern="#,##0" type="number"/></td>
							</tr>
							
							<c:if test="${table_Ui eq 'E' or table_Ui eq 'R'}">
							<tr><td class="txt_pad" colspan="7">&nbsp;</td></tr>
							<!-- 합계 -->
							<tr style="background-color: #f1f1c1;">
								<td class="txt_pad fb" colspan="2">총합계:</td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCnt1}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCnt2}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCnt3}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCnt4}" pattern="#,##0" type="number"/></td>
								<td class="txt_pad"><fmt:formatNumber value="${sumCnt5}" pattern="#,##0" type="number"/></td>
							</tr>
							</tbody>

						</table>
						</c:if>
						
						<c:if test="${table_Ui eq 'R'}">
						<div class="fb fl" style="margin:15px;">
	                    ${resultList[status.count].reportDt}
	                    <fmt:parseDate var="toDay_D" value="${resultList[status.count].reportDt}" pattern="yyyy-MM-dd" />
	                    <fmt:formatDate value="${toDay_D}" pattern="E"/>요일
	                    <a href="javascript:modify('${resultList[status.count].reportDt}')" class="btn18 btnRed27"><span>수정</span></a>
						</div> 
						<c:set var="sumCnt1" value="0"/>
						<c:set var="sumCnt2" value="0"/>
						<c:set var="sumCnt3" value="0"/>
						<c:set var="sumCnt4" value="0"/>
						<c:set var="sumCnt5" value="0"/>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:120px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col" rowspan="2">영업자</th>
									<th scope="col" colspan="6">발신</th>
								</tr>
								<tr>
									<th scope="col" style="border-top:0px;">전화번호</th>
									<th scope="col" style="border-top:0px;">총건수</th>
									<th scope="col" style="border-top:0px;">통화성공</th>
									<th scope="col" style="border-top:0px;">부재중</th>
									<th scope="col" style="border-top:0px;">통화중</th>
									<th scope="col" style="border-top:0px;">기타</th>
								</tr>
							</thead>
						</c:if>
						</c:forEach>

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
		//달력
		ASM.comp.calendar($("#searchStartDay, #searchEndDay, #searchStartDay_1day"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
	    //2023.10.17 기간검색 - 단일날짜 기능 추가
	    $('#searchStartDay_1day').bind('change', function(e) {
	    	var singleDay = $('#searchStartDay_1day').val();
	    	e.preventDefault();
	    	$('#excelYn').val('');
	    	$('#searchStartDay').val(singleDay);
	    	$('#searchEndDay').val(singleDay);
	    	$('#searchForm').submit();
		});
	    
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
	    	$('#excelYn').val('');
	    	$('#searchForm').submit();
		});
	    
	    //excel download
	    $('.search_excel').bind('click', function(e) {
	    	e.preventDefault();
	    	
	    	$('#excelYn').val('Y');
	    	$('#searchForm').submit();
		});
	   
	    
	    $('#insert_btn').bind('click', function(e) {
	    	e.preventDefault();
	    	$('#searchForm').attr("action","/admin/report/member/callForm.do");
	    	$('#searchForm').submit();
	    });
	});

	//수정
	function modify(idxDay){
		$('#excelYn').val('');
		$('#saveDay').val(idxDay);
		$('#searchForm').attr("action","/admin/report/member/callForm.do");
    	$('#searchForm').submit();
	}
</script>

</body>
</html>
