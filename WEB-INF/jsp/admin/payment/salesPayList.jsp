<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 
 * 영업인센티브목록
 * 당월(당월 계약업체) , 직전(3개월 계약업체) 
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

			<form name="searchForm" id="searchForm" action="/admin/payment/salesPayList.do" method="post">
			<input type="hidden" name="excelYn" id="excelYn" value="N"/>
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">
					<label for="searchYearMonth">지급년월:</label>
					<input type="text" name="searchYearMonth" id="searchYearMonth" value="${search.searchYearMonth}" style="width: 100px;"/>
					<label for="searchYearMonth">영업 담당자:</label>
					<select id="searchAdminIdx" name="searchAdminIdx">
						<option value="">-전체-</option>
						<c:forEach items="${staffList}" var="row">
						<option value="${row.idx}" <c:if test="${search.searchAdminIdx eq row.idx}">selected="selected"</c:if>>${row.name }</option>
						</c:forEach>
					</select>
                </div>
            </div>
            <!--[Search area end]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
			             	<a href="#preMonth" class="btn27 btnRed27"><span>전월미지급</span></a>
			                <a href="#thisMonth" class="btn27 btnBase27"><span>당월계약</span></a>
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀저장</span></a>
						</div>
						<div class="clear"></div>

						<div class="fb" style="margin-bottom:10px; padding-left:10px;">
	                    <span>전월미지급 총 ${fn:length(preResultList)} 건</span>
						</div>
						<table id="preMonth" class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:70px;"/>
								<col style="width:70px;"/>
								<col style="width:auto;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:70px;"/>
								<col style="width:50px;"/>
							</colgroup>
							<thead>
								<tr>
									<th colspan="14"><div class="txt_c fl" style="width:90%">전월미지급 회원</div><div class="txt_r">단위:만원</div></th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">영업자</th>
									<th scope="col">분석<br/>요청일</th>
									<th scope="col">면허</th>
									<th scope="col">공고수</th>
									<th scope="col">투찰</th>
									<th scope="col">미투찰</th>
									<th scope="col">제시가<br/>불투찰</th>
									<th scope="col">투찰율<br/>(70%)</th>
									<th scope="col">낙찰<br/>업체</th>
									<th scope="col">종합<br/>업체</th>
									<th scope="col">지급<br/>현황</th>
									<th scope="col">요율</th>
									<th scope="col">인센<br/>금액</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${preResultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad txt_l fb"><a href="#" class="btn_go_analysis_company_detail" asm-data="mpNum=${result.mpNum }">${result.mpCName }</a></td>
									<td class="txt_pad txt_l">${result.salesAdminName}</td>
									<td class="txt_pad txt_l">${result.bidStartDate}</td>
									<td class="txt_pad txt_l">${result.license}</td>
									<c:if test="${result.mpState eq 'Prog'}">
									<td class="txt_pad">${result.totalNoticeCnt }</td>
									<td class="txt_pad">${result.bidCnt }</td>
									<td class="txt_pad">${result.notBidCnt }</td>
									<td class="txt_pad">${result.notBidPriceCnt }</td>
									<td class="">${result.bidRate }</td>
									<td class="txt_pad"><c:if test="${result.successBidCheck eq 'Y' }">Y</c:if></td>
									<td class="txt_pad">
									<%-- 
										<select name="companyType" onchange="javascript:fnChangeCompanyType(this,${result.mpNum},'${result.companyType}');">
											<option value="" >없음</option>
											<option value="1" <c:if test="${result.companyType == 1 }">selected="selected"</c:if>>전문</option>
											<option value="2" <c:if test="${result.companyType == 2 }">selected="selected"</c:if>>종합</option>
										</select>
									--%>
										<c:if test="${result.companyType == 2 }">Y</c:if>
									</td>
									<td class="txt_pad"><c:if test="${result.payCheck eq 'Y' }">Y</c:if></td>
									<td class="txt_pad">${result.bidper} ${result.pstatus}</td>
									<td class="txt_pad">${result.payAmt }</td>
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
									<td class="txt_pad"></td>
									</c:if>
								</tr>
							</c:forEach>
							<c:if test="${empty  preResultList}">
								<tr><td colspan="14" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>

						<div id="thisMonth"  class="fb" style="margin-top:30px;margin-bottom:10px; padding-left:10px;">
	                    <span>(당월)계약 총 ${fn:length(resultList)} 건</span>
						</div>

						<table class="table01" width="100%">
							<colgroup>
								<col style="width:auto;"/>
								<col style="width:70px;"/>
								<col style="width:70px;"/>
								<col style="width:auto;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:50px;"/>
								<col style="width:70px;"/>
								<col style="width:50px;"/>
							</colgroup>
							<thead>
								<tr>
									<th colspan="14"><div class="txt_c fl" style="width:90%">${search.searchYearMonth}월(당월)계약회원</div><div class="txt_r">단위:만원</div></th>
								</tr>
								<tr>
									<th scope="col">업체</th>
									<th scope="col">영업자</th>
									<th scope="col">분석<br/>요청일</th>
									<th scope="col">면허</th>
									<th scope="col">공고수</th>
									<th scope="col">투찰</th>
									<th scope="col">미투찰</th>
									<th scope="col">제시가<br/>불투찰</th>
									<th scope="col">투찰율<br/>(70%)</th>
									<th scope="col">낙찰<br/>업체</th>
									<th scope="col">종합<br/>업체</th>
									<th scope="col">지급<br/>현황</th>
									<th scope="col">요율</th>
									<th scope="col">인센<br/>금액</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad txt_l fb"><a href="#" class="btn_go_analysis_company_detail" asm-data="mpNum=${result.mpNum }">${result.mpCName }</a></td>
									<td class="txt_pad txt_l">${result.salesAdminName}</td>
									<td class="txt_pad txt_l">${result.bidStartDate}</td>
									<td class="txt_pad txt_l">${result.license}</td>
									<c:if test="${result.mpState eq 'Prog'}">
									<td class="txt_pad">${result.totalNoticeCnt }</td>
									<td class="txt_pad">${result.bidCnt }</td>
									<td class="txt_pad">${result.notBidCnt }</td>
									<td class="txt_pad">${result.notBidPriceCnt }</td>
									<td class="">${result.bidRate }</td>
									<td class="txt_pad"><c:if test="${result.successBidCheck eq 'Y' }">Y</c:if></td>
									<td class="txt_pad">
									<%-- 
										<select name="companyType" onchange="javascript:fnChangeCompanyType(this,${result.mpNum},'${result.companyType}');">
											<option value="" >없음</option>
											<option value="1" <c:if test="${result.companyType == 1 }">selected="selected"</c:if>>전문</option>
											<option value="2" <c:if test="${result.companyType == 2 }">selected="selected"</c:if>>종합</option>
										</select>
									--%>
										<c:if test="${result.companyType == 2 }">Y</c:if>
									</td>
									<td class="txt_pad"><c:if test="${result.payCheck eq 'Y' }">Y</c:if></td>
									<td class="txt_pad">${result.bidper} ${result.pstatus}</td>
									<td class="txt_pad">${result.payAmt }</td>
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
									<td class="txt_pad"></td>
									</c:if>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="14" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>
						</table>
						<br/>
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
			             	<a href="#searchForm" class="btn27 btnRed27"><span>전월미지급</span></a>
			                <a href="#thisMonth" class="btn27 btnBase27"><span>당월계약</span></a>
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀저장</span></a>
						</div>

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
		options = {
			    pattern: 'yyyymm', // Default is 'mm/yyyy' and separator char is not mandatory
			    //selectedYear: 2014,
			    startYear: 2013,
			    finalYear: 2020,
			    monthNames: ['1월', '2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'] 
 			};

			$('#searchYearMonth').monthpicker(options);
			
			$('#searchYearMonth').change(function() {
				//alert(this.value);
				$("#searchForm").attr('target','_self');
				$('#excelYn').val('N');
				$('#searchForm').submit();
			});
			
			$('#searchAdminIdx').change(function() {
				//alert(this.value);
				$("#searchForm").attr('target','_self');
				$('#excelYn').val('N');
				$('#searchForm').submit();
			});
			
			// 엑셀 다운로드 버튼 바인딩
			$('.btn_excel_download').bind('click', function(e) {
				e.preventDefault();

				$('#excelYn').val('Y');
				$('#searchForm').submit();
			});
			
			// 분석업체 상세 바로가기 버튼 바인딩
			$('.btn_go_analysis_company_detail').bind('click', function(e) {
				e.preventDefault();
				
				var data = $(this).attr('asm-data');
				var mpNum = ASM.getParameter('mpNum', data);
				
				// 분석업체 상세 이동
				AdminLink.analysisCompanyDetail(mpNum);
			});
			
			
	});

	//건설사구분
	function fnChangeCompanyType(obj, mpNum, originVal){
		//console.log(obj);
		var val = obj.value;
		//console.log(val);
  		// 변경 요청
  		ASM.ajax.post('/admin/member/companyType/modify.json', {
  			data : {
  				companyType : val,
  				mpNum : mpNum
			},
			before : function() {
  				if( confirm('건설사구분(전문/종합)을 변경 하시겠습니까?') ){
  					return true;
  				}else{
  					obj.value = originVal ;
  					return false;
   				}
  			},
   			success : function(data, processResult) {
   			 	location.reload();
   			}
  		});
	}
	
</script>

</body>
</html>
