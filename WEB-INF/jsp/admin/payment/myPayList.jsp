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

			<form name="searchForm" id="searchForm" action="/admin/member/${approved}/clientList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum"/>
			<input type="hidden" name="searchMpPay" id="searchMpPay" value="${search.searchMpPay}"/>
			
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">
					<label for="searchYearMonth" />지급년월: <input type="text" name="searchYearMonth" id="searchYearMonth"/>
                </div>
            </div>
            <!--[Search area end]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th colspan="13">전월미지급 회원</th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">영업자</th>
									<th scope="col">분석요청일</th>
									<th scope="col">면허</th>
									<th scope="col">공고수</th>
									<th scope="col">투찰</th>
									<th scope="col">미투찰</th>
									<th scope="col">제시가 불투찰</th>
									<th scope="col">낙찰업체체크</th>
									<th scope="col">종합업체체크</th>
									<th scope="col">지급현황</th>
									<th scope="col">인센금액</th>
									<th scope="col">투찰율(70%)</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad"><a href="javascript:fnDetailView(${result.mpNum})" class=fb>${result.mpId}<br/>(${result.mpPw})</a></td>
									<td class="txt_pad txt_l">${result.mpCName }</td>
									<td class="txt_pad txt_l">${result.mpPresident }</td>
									<td class="txt_pad">${result.sido }</td>
									<td class="txt_pad">${result.salesManager }<br/>${result.bidinManager }</td>
									<td class="txt_pad">${result.mpCKindType }</td>
									<td class="txt_pad">${result.telephone }</td>
									<td class="txt_pad">${fn:split(result.fDate,' ')[0]}</td>
									<td class="txt_pad">
										<c:choose>
											<c:when test="${result.dday >= 0 }">
												<c:choose>
													<c:when test="${result.dday < 31 }"><span class="red">${result.dday}</span></c:when>
													<c:when test="${result.dday >365 }"><span class="green">${result.dday}</span></c:when>
													<c:when test="${result.dday > 30 }"><span class="blue">${result.dday}</span></c:when>
													<c:otherwise>${result.dday}</c:otherwise>
												</c:choose>
											</c:when>
											<c:otherwise>${result.mpEndTime }</c:otherwise>
										</c:choose>
									</td>
									<td class="txt_pad">${result.mpLLogin }</td>
									<td class="txt_pad">${result.mpLoginNum }</td>
									<td class="bg">
										<c:choose>
											<c:when test="${result.mpStat eq 'Prog' }">진행</c:when>
											<c:when test="${result.mpStat eq 'Stop' }">정지</c:when>
											<c:when test="${result.mpStat eq 'Fire' }">해지</c:when>
											<c:when test="${result.mpStat eq 'End' }">종료</c:when>
											<c:when test="${result.mpStat eq 'Out' }">탈퇴</c:when>
											<c:when test="${result.mpStat eq 'SP' }">특수회원</c:when>
											<c:otherwise></c:otherwise>
										</c:choose>
									</td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="13" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>
						<div class="fb">미지급업체 :  개</div>
						<div class="fb">지급업체 :  개*30,000원 = 30,000원</div>
						<div class="fb">합계 : 30,000원</div>
						<br/><br/>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
							</colgroup>

							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th colspan="13">(당월)계약회원</th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">영업자</th>
									<th scope="col">분석요청일</th>
									<th scope="col">면허</th>
									<th scope="col">공고수</th>
									<th scope="col">투찰</th>
									<th scope="col">미투찰</th>
									<th scope="col">제시가 불투찰</th>
									<th scope="col">낙찰업체체크</th>
									<th scope="col">종합업체체크</th>
									<th scope="col">지급현황</th>
									<th scope="col">인센금액</th>
									<th scope="col">투찰율(70%)</th>
								</tr>
							</thead>

							<tbody>
							<c:if test="${empty  resultList}">
								<tr><td colspan="13" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>
						</table>
						<div class="fb">미지급업체 :  개</div>
						<div class="fb">지급업체 :  개*30,000원 = 30,000원</div>
						<div class="fb">합계 : 30,000원</div>
						<div class="fb">총합계 : 30,000원</div>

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
								당월 낙찰인센
							</caption>
							<thead>
								<tr>
									<th colspan="6">당월 낙찰인센</th>
								</tr>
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
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad"><a href="javascript:fnDetailView(${result.mpNum})" class=fb>${result.mpId}<br/>(${result.mpPw})</a></td>
									<td class="txt_pad txt_l">${result.mpCName }</td>
									<td class="txt_pad txt_l">${result.mpPresident }</td>
									<td class="txt_pad">${result.sido }</td>
									<td class="txt_pad">${result.salesManager }<br/>${result.bidinManager }</td>
									<td class="txt_pad">${result.mpCKindType }</td>
									<td class="txt_pad">${result.telephone }</td>
									<td class="txt_pad">${fn:split(result.fDate,' ')[0]}</td>
									<td class="txt_pad">
										<c:choose>
											<c:when test="${result.dday >= 0 }">
												<c:choose>
													<c:when test="${result.dday < 31 }"><span class="red">${result.dday}</span></c:when>
													<c:when test="${result.dday >365 }"><span class="green">${result.dday}</span></c:when>
													<c:when test="${result.dday > 30 }"><span class="blue">${result.dday}</span></c:when>
													<c:otherwise>${result.dday}</c:otherwise>
												</c:choose>
											</c:when>
											<c:otherwise>${result.mpEndTime }</c:otherwise>
										</c:choose>
									</td>
									<td class="txt_pad">${result.mpLLogin }</td>
									<td class="txt_pad">${result.mpLoginNum }</td>
									<td class="bg">
										<c:choose>
											<c:when test="${result.mpStat eq 'Prog' }">진행</c:when>
											<c:when test="${result.mpStat eq 'Stop' }">정지</c:when>
											<c:when test="${result.mpStat eq 'Fire' }">해지</c:when>
											<c:when test="${result.mpStat eq 'End' }">종료</c:when>
											<c:when test="${result.mpStat eq 'Out' }">탈퇴</c:when>
											<c:when test="${result.mpStat eq 'SP' }">특수회원</c:when>
											<c:otherwise></c:otherwise>
										</c:choose>
									</td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="6" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>
					</div>
					<!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:350px; padding-top:10px; margin:auto;">
                        <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                    </div>
                    <!--[Paging end]-->
                </c:if>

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
		options = {
			    pattern: 'yyyy-mm', // Default is 'mm/yyyy' and separator char is not mandatory
			    selectedYear: 2014,
			    startYear: 2013,
			    finalYear: 2020,
			    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
			};

			$('#searchYearMonth').monthpicker(options);
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}
	
	//상세보기화면 이동
	function fnDetailView(mpNum){
		$("#mpNum").val(mpNum);
		$('#searchForm').attr("action","/admin/member/${approved}/clientDetail.do");
		$('#searchForm').submit();
	}
	
</script>

</body>
</html>
