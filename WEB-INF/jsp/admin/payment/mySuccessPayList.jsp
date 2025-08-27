<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 
 * 분석팀용 개인 낙찰인센티브목록
 * @author yeomisuk
 * @since 2014. 9. 15.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 9. 15.  yeomisuk          최초 생성
 * </pre>
 */
--%>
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

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

			
            <!--[Search area] -->
            <div class="search_box">

<%--                 <div style="margin-bottom:10px;">
					<label for="searchYearMonth" />지급년월: <input type="text" name="searchYearMonth" id="searchYearMonth" value="${search.searchYearMonth}"/> 
                </div>
 --%>           <div style="margin-bottom:10px;" class="fb">
                	부서 : ${adminStaff.adminPartName} 직원명 : ${adminStaff.name}
                </div>
           </div>
            <!-- [Search area end]-->
			<form name="searchForm" id="searchForm" action="/admin/payment/mySucessPayList.do" method="post">
			<input type="hidden" name="excelYn" id="excelYn" />
			<input type="hidden" name="searchYearMonth" id="searchYearMonth" value="${search.searchYearMonth}"/> 
			</form>
 			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀저장</span></a>
						</div>
						
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<caption>
								낙찰인센지급(분석부)
							</caption>
							<thead>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">낙찰금액</th>
									<th scope="col">수금일자</th>
									<th scope="col">수금액</th>
									<th scope="col">공급가액</th>
									<th scope="col">인센금액</th>
								</tr>
							</thead>

							<tbody>
							<c:set var="totalAccountAmt" value="0" />
							<c:set var="totalSupplyAmt" value="0" />
							<c:set var="totalIncentive" value="0" />
							<c:forEach items="${resultList}" var="row" varStatus="status">
								<tr>
									<td class="txt_pad txt_l">${row.mpCName }</td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${row.nakchalPrice}" /></td>
									<td class="txt_pad"><fmt:formatDate value="${row.accountDate }" type="date" pattern="yyyy-MM-dd"/></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${row.accountAmt}" /></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt}" /></td>
									<td class="txt_pad txt_r"><fmt:formatNumber value="${row.supplyAmt*row.bidAdminPayrate/100}" /></td>
									<c:set var="totalAccountAmt" value="${totalAccountAmt+ row.accountAmt}" />
									<c:set var="totalSupplyAmt" value="${totalSupplyAmt + row.supplyAmt}" />
									<c:set var="totalIncentive" value="${ totalIncentive + (row.supplyAmt*row.bidAdminPayrate/100)}" />
								</tr>
								<c:if test="${status.last}">
								<tr>
									<td colspan="3" class="txt_pad txt_c fb">총합계</td>
									<td class="txt_pad txt_r fb"><fmt:formatNumber value="${totalAccountAmt}" /></td>
									<td class="txt_pad txt_r fb"><fmt:formatNumber value="${totalSupplyAmt}" /></td>
									<td class="txt_pad txt_r fb"><fmt:formatNumber value="${totalIncentive}" /></td>
								</tr>
								</c:if>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="6" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>
				</div>
					<!--[Table content area end]-->

            </div>
            <!--[Content area end]-->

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
	options = {
		    pattern: 'yyyymm', // Default is 'mm/yyyy' and separator char is not mandatory
		    selectedYear: 2014,
		    startYear: 2013,
		    finalYear: 2020,
		    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
			};

		$('#searchYearMonth').monthpicker(options);
		
		$('#searchYearMonth').change(function() {
			//alert(this.value);
			$('#searchForm').submit();
		});
		
		// 엑셀 다운로드 버튼 바인딩
		$('.btn_excel_download').bind('click', function(e) {
			e.preventDefault();

			$('#excelYn').val('Y');
			$('#searchForm').submit();
		});
});

	
</script>

</body>
</html>
