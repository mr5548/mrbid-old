<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<%--
/**
 * 관리자 회원승인된 고객관리 목록 & 회원신청관리 목록 excel
 * @author PHJ
 * @since 2016. 3. 24.
 * @version 1.0
 * @see
 */
--%>

<%
	ResultDataMap adminName = (ResultDataMap)request.getAttribute("adminStaff");
	excelSetting(response,  adminName.getString("name") + "_영업부낙찰현황");
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeExcelHead.jsp" />
</head>
<jsp:useBean id="now" class="java.util.Date" />
<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today" />  
<body>
<table class="layout">

<tr>


    <td class="lay_td03" valign="top">

        <!--[body]-->
        <div class="body">
		<jsp:useBean id="toDay" class="java.util.Date" />
        <fmt:formatDate var="toDayStr" value="${toDay}" pattern="yyyy-MM-dd" />	

			<form name="searchForm" id="searchForm" action="/admin/report/member/reportList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum"/>
			<input type="hidden" name="excelYn" id="excelYn"/>
			
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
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
							<caption> 낙찰현황 </caption>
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
</table>
</body>
</html>
