<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * PG결제관리목록
 * @since 2017.09.13
 * @version 1.0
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

			<form name="searchForm" id="searchForm" action="/admin/payment/payManageList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="seq" id="seq" />
			<input type="hidden" name="excelYn" id="excelYn" />
			
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">
                    <label for="searchStartDay">결제일:</label>
                    <input name="searchStartDay" id="searchStartDay" type="text" style="width:80px;" class="clendar" value="${search.searchStartDay }"/>
                    ~<input name="searchEndDay" id="searchEndDay" type="text" style="width:80px;" class="clendar" value="${search.searchEndDay }"/>
                   
                   검색어:<select name="searchType" id="searchType" style="width:100px">
                    	<option value="">-선택-</option>
                        <option value="mp_id" <c:if test="${search.searchType == 'mp_id' }"> selected</c:if> >아이디</option>
                        <option value="mp_c_name" <c:if test="${empty search.searchType or search.searchType == 'mp_c_name' }"> selected</c:if> >업체명</option>
                        <option value="mp_president" <c:if test="${search.searchType == 'mp_president' }"> selected</c:if> >대표자명</option>
                        <option value="mp_president_hp" <c:if test="${search.searchType == 'mp_president_hp' }"> selected</c:if> >대표자HP</option>
                        <option value="mp_busy_num" <c:if test="${search.searchType == 'mp_busy_num' }"> selected</c:if> >사업자번호</option>
                        <option value="mp_c_kind_type" <c:if test="${search.searchType == 'mp_c_kind_type' }"> selected</c:if> >업태</option>
                        <option value="mp_manager_tel" <c:if test="${search.searchType == 'mp_manager_tel' }"> selected</c:if> >전화번호</option>
                        <option value="mp_manager_fax" <c:if test="${search.searchType == 'mp_manager_fax' }"> selected</c:if> >fax</option>
                        <option value="mp_manager_hp" <c:if test="${search.searchType == 'mp_manager_hp' }"> selected</c:if> >담당자HP</option>
                    </select>
                    <input name="searchKeyword" id="searchKeyword" style="width:80;ime-mode:active;" value="${search.searchKeyword}"/>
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
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<a href="#" class="btn27 btnGray27 btn_excel_download"><span>엑셀저장</span></a>
						</div>
						
						<div class="clear"></div>
						<table class="table01" style="width:100%;" id="result_list">
							<colgroup>
								<col style="width:40px;"/>
								<col style="width:110px;"/>
								<col style="width:70px;"/>
								<col style="width:auto;"/>
								<col style="width:110px;"/>
								<col style="width:110px;"/>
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
								    <th>번호</th>
									<th>업체명</th>
									<th>대표자</th>
									<th>결제일자</th>
									<th>결제서비스</th>
									<th>결제상품정보</th>
									<th>결제카드</th>
									<th>결제금액</th>
									<th>사용기간</th>
									<th>PG승인정보</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad" data="${result.seq}"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad txt_l fb link_company_name" data="${result.seq}" style="cursor: pointer;">${result.companyName }</td>
									<td class="txt_pad txt_l" data="${result.seq}">${result.mpPresident}</td>
									<td class="txt_pad" data="${result.seq}">${result.regdate}</td>
									<td class="txt_pad">${result.mpLevel}</td>
									<td class="txt_pad">${result.productname}</td>
									<td class="txt_pad">${result.cardname}</td>
									<td class="txt_pad txt_r">${result.amount}</td>
									<td class="txt_pad">${result.mpPayStartDt}~${result.mpPayEndDt}</td>
									<td class="txt_pad" data="${result.seq}">${result.daoutrx}</td>
								</tr>
							</c:forEach>
							<c:if test="${empty resultList}">
								<tr><td colspan="16" class="txt_pad">해당 데이터가 없습니다.</td></tr>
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

<script type="text/javascript">
	$(document).ready( function() {
		//달력
		ASM.comp.calendar($("#searchStartDay, #searchEndDay"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
		//검색어입력시
		$('input[name=searchKeyword]').bind('keydown', function(e) {
			if (e.keyCode == 13) {
				fnGoPage(1);
			}
		});
		
		//업체명 클릭시 상세보기화면 이동
		$('.link_company_name').bind('click', function(e) {
			$("#seq").val( $(this).attr('data'));
			$('#searchForm').attr("action","/admin/payment/payManageDetail.do");
			$('#searchForm').submit();
		});
		
		// 엑셀 다운로드 버튼 바인딩
		$('.btn_excel_download').bind('click', function(e) {
			e.preventDefault();
			$('#excelYn').val('Y');
			$('#searchForm').submit();
		});
		
		//공고명 클릭시 상세보기화면 이동
		$('.link_notice').bind('click', function(e) {

			// 공고 상세 이동
			AdminLink.announcementBiddingDetail($(this).attr('data'));
			
		});
		
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#excelYn').val('N');
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}

	
</script>

</body>
</html>
