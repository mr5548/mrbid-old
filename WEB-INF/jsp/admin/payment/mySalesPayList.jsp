<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 
 * (직원용)성과관리
 * 당월(당월 계약업체) , 직전(3개월 계약업체) , 낙찰인센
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

			<form name="searchForm" id="searchForm" action="/admin/payment/mySalesPayList.do" method="post">
			<input type="hidden" name="excelYn" id="excelYn" />
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;" class="fb">
                	부서 : ${adminStaff.adminPartName} 직원명 : ${adminStaff.name}
                </div>
            </div>
            <!--[Search area end]-->
            </form>

			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀저장</span></a>
						</div>
						
						<div class="clear"></div>
						<div class="fb" style="margin-bottom:10px; padding-left:10px;">
	                    <span>전월미지급 총 ${fn:length(preResultList)} 건</span>
						</div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:70px;"/>
								<col style="width:80px;"/>
								<col style="width:auto;"/>
								
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:30px;"/>
								<col style="width:60px;"/>
								<col style="width:50px;"/>
							</colgroup>

							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th colspan="13"><div class="txt_c fl" style="width:90%">${adminStaff.name} 전월미지급 회원</div><div class="txt_r">단위:만원</div></th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">영업자</th>
									<th scope="col">분석요청일</th>
									<th scope="col">면허</th>
									<th scope="col">공고수</th>
									<th scope="col">투찰</th>
									<th scope="col">미투찰</th>
									<th scope="col">제시가<br/>불투찰</th>
									<th scope="col">낙찰<br/>업체</th>
									<th scope="col">종합<br/>업체</th>
									<th scope="col">지급</th>
									<th scope="col">인센금액</th>
									<th scope="col">투찰율<br/>(70%)</th>
								</tr>
							</thead>

							<tbody>
							<c:set var="nopayCount" value="0"/>
							<c:set var="pay3Count" value="0"/>
							<c:set var="pay6Count" value="0"/>
							
							<c:forEach items="${preResultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad txt_l">${result.mpCName }</td>
									<td class="txt_pad txt_l">${result.salesAdminName}</td>
									<td class="txt_pad txt_l">${result.bidStartDate}</td>
									<td class="txt_pad txt_l">${result.license}</td>
									<c:if test="${result.mpState eq 'Prog'}">
									<td class="txt_pad">${result.totalNoticeCnt }</td>
									<td class="txt_pad">${result.bidCnt }</td>
									<td class="txt_pad">${result.notBidCnt }</td>
									<td class="txt_pad">${result.notBidPriceCnt }</td>
									<td class="txt_pad">${result.successBidCheck }</td>
									<td class="txt_pad">
										<c:choose>
											<c:when test="${result.companyType == 1 }">전문</c:when>
											<c:when test="${result.companyType == 2 }">종합</c:when>
										</c:choose>
									</td>
									<td class="txt_pad">${result.payCheck }</td>
									<td class="txt_pad">${result.payAmt }</td>
									<td class="bg">${result.bidRate }</td>
									<c:choose>
										<c:when test="${ result.payCheck eq 'Y'}">
											<c:if test="${result.payAmt  == 3}"><c:set var="pay3Count" value="${pay3Count+1}" /></c:if>
											<c:if test="${result.payAmt  == 6}"><c:set var="pay3Count" value="${pay6Count+1}" /></c:if>
										</c:when>
										<c:otherwise><c:set var="nopayCount" value="${nopayCount+1}"/></c:otherwise>
									</c:choose>
									</c:if>
									<c:if test="${result.mpState ne 'Prog'}">
									<td class="txt_pad">정지</td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									</c:if>
								</tr>
							</c:forEach>
							<c:if test="${empty  preResultList}">
								<tr><td colspan="13" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>
						</table>
						<table>
							<tr>
								<td class="txt_pad fb">*미지급업체 :</td>
								<td class="txt_pad fb">${ nopayCount} 개</td>
							</tr>
							<tr>
								<td class="txt_pad fb">*지급업체 :</td>
								<td class="txt_pad fb">
									${ pay3Count} 개 * 30,000원 = <fmt:formatNumber value="${pay3Count * 30000 }"  type="number"/>원<br />
									${ pay6Count} 개 * 60,000원 = <fmt:formatNumber value="${pay6Count * 60000 }"  type="number"/>원<br />
								</td>
							</tr>
							<tr>
								<td class="txt_pad fb">*합계 :</td>
								<td class="txt_pad fb">
								<fmt:formatNumber value="${(pay6Count * 60000) +(pay3Count * 30000) }"  type="number"/>원
								</td>
							</tr>
						</table>
						<br/> 
						<div id="thisMonth"  class="fb" style="margin-top:30px;margin-bottom:10px; padding-left:10px;">
	                    <span>(당월)계약 총 ${fn:length(resultList)} 건</span>
						</div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:70px;"/>
								<col style="width:80px;"/>
								<col style="width:auto;"/>
								
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:30px;;"/>
								<col style="width:60px;"/>
								<col style="width:50px;"/>
							</colgroup>
							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th colspan="13"><div class="txt_c fl" style="width:90%">${adminStaff.name} ${search.searchYearMonth}월(당월)계약회원</div><div class="txt_r">단위:만원</div></th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">영업자</th>
									<th scope="col">분석요청일</th>
									<th scope="col">면허</th>
									<th scope="col">공고수</th>
									<th scope="col">투찰</th>
									<th scope="col">미투찰</th>
									<th scope="col">제시가<br/>불투찰</th>
									<th scope="col">낙찰<br/>업체</th>
									<th scope="col">종합<br/>업체</th>
									<th scope="col">지급</th>
									<th scope="col">인센금액</th>
									<th scope="col">투찰율<br/>(70%)</th>
								</tr>
							</thead>

							<tbody>
							<c:set var="nopayCount" value="0"/>
							<c:set var="pay3Count" value="0"/>
							<c:set var="pay6Count" value="0"/>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad txt_l">${result.mpCName }</td>
									<td class="txt_pad txt_l">${result.salesAdminName}</td>
									<td class="txt_pad txt_l">${result.bidStartDate}</td>
									<td class="txt_pad txt_l">${result.license}</td>
									<c:if test="${result.mpState eq 'Prog'}">
									<td class="txt_pad">${result.totalNoticeCnt }</td>
									<td class="txt_pad">${result.bidCnt }</td>
									<td class="txt_pad">${result.notBidCnt }</td>
									<td class="txt_pad">${result.notBidPriceCnt }</td>
									<td class="txt_pad">${result.successBidCheck }</td>
									<td class="txt_pad">
										<c:choose>
											<c:when test="${result.companyType == 1 }">전문</c:when>
											<c:when test="${result.companyType == 2 }">종합</c:when>
										</c:choose>
									</td>
									<td class="txt_pad">${result.payCheck }</td>
									<td class="txt_pad">${result.payAmt }</td>
									<td class="bg">${result.bidRate }</td>
									<c:choose>
										<c:when test="${ result.payCheck eq 'Y'}">
											<c:if test="${result.payAmt  == 3}"><c:set var="pay3Count" value="${pay3Count+1}" /></c:if>
											<c:if test="${result.payAmt  == 6}"><c:set var="pay3Count" value="${pay6Count+1}" /></c:if>
										</c:when>
										<c:otherwise><c:set var="nopayCount" value="${nopayCount+1}"/></c:otherwise>
									</c:choose>
									</c:if>
									<c:if test="${result.mpState ne 'Prog'}">
									<td class="txt_pad">정지</td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									<td class="txt_pad"></td>
									</c:if>
									
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="13" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>
						</table>
						<table>
							<tr>
								<td class="txt_pad fb">*미지급업체 :</td>
								<td class="txt_pad fb">${ nopayCount} 개</td>
							</tr>
							<tr>
								<td class="txt_pad fb">*지급업체 :</td>
								<td class="txt_pad fb">
									${ pay3Count} 개 * 30,000원 = <fmt:formatNumber value="${pay3Count * 30000 }"  type="number"/>원<br />
									${ pay6Count} 개 * 60,000원 = <fmt:formatNumber value="${pay6Count * 60000 }"  type="number"/>원<br />
								</td>
							</tr>
							<tr>
								<td class="txt_pad fb">*합계 :</td>
								<td class="txt_pad fb">
								<fmt:formatNumber value="${(pay6Count * 60000) +(pay3Count * 30000) }"  type="number"/>원
								</td>
							</tr>
						</table>
						<br/>
						<br/>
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
								 낙찰인센
							</caption>
							<thead>
								<tr>
									<th colspan="6">당월(${search.searchYearMonth}) 낙찰인센 자료</th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">낙찰금액</th>
									<th scope="col">수금일</th>
									<th scope="col">수금액</th>
									<th scope="col">공급가액</th>
									<th scope="col">인센금액</th>
								</tr>
							</thead>

							<tbody>
							<c:set var="totalAccountAmt" value="0" />
							<c:set var="totalSupplyAmt" value="0" />
							<c:set var="totalIncentive" value="0" />
							<c:forEach items="${successBidResultList}" var="row" varStatus="status">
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
									<th colspan="3" class="txt_pad txt_c">총합계</th>
									<th class="txt_pad txt_r"><fmt:formatNumber value="${totalAccountAmt}" /></th>
									<th class="txt_pad txt_r"><fmt:formatNumber value="${totalSupplyAmt}" /></th>
									<th class="txt_pad txt_r"><fmt:formatNumber value="${totalIncentive}" /></th>
								</tr>
								</c:if>
							</c:forEach>
							<c:if test="${empty  successBidResultList}">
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
