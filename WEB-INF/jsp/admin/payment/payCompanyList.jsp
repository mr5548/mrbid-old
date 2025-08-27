<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 
 * 결제회원관리목록
 * 분석관리의 분석업체 관리 화면 데이터를 기본으로 한다. 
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

			<form name="searchForm" id="searchForm" action="/admin/payment/payCompanyList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="excelYn" id="excelYn" />
			
            <!--[Search area]-->
            <div class="search_box">

                <div style="margin-bottom:10px;">

                   	<label for="searchMpStat">상태:</label>
                    <select id="searchMpStat" name="searchMpStat" onchange="fnGoPage(1);">
                       <option value="" label="-선택-" />
                        <c:forEach var="list" items="${clientStatusList}" varStatus="status">
                            <option value="${list.code }" label="${list.name }" <c:if test="${list.code == search.searchMpStat}"> selected</c:if> />
                        </c:forEach>
                     </select>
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
						
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
							<a href="#" class="btn27 btnGreen27 btn_excel_download"><span>엑셀저장</span></a>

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
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:30px;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:30px;"/>
								<col style="width:auto;"/>
							</colgroup>

							<caption>
								고객목록
							</caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<th scope="col">계약번호</th>
									<th scope="col">계약일</th>
									<th scope="col">영업자</th>
									<th scope="col">업체명</th>
									<th scope="col">면허</th>
									<th scope="col">전화번호</th>
									<th scope="col">FAX</th>
									<th scope="col">사업자등록번호</th>
									<th scope="col">사업장주소</th>
									<th scope="col">업태</th>
									<th scope="col">종목</th>
									<th scope="col">계산서발송이메일</th>
									<th scope="col">담당자</th>
									<th scope="col">휴대폰</th>
									<th scope="col">요율</th>
									<th scope="col" class="bg">특이사항</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<td class="txt_pad">${result.contractNumber }</td>
									<td class="txt_pad txt_l">${result.regDate }</td>
									<td class="txt_pad txt_l">${result.salesManager }</td>
									<td class="txt_pad fb"><a href="javascript:fnDetailView('${result.mpNum}');">${result.mpCName }</a></td>
									<td class="txt_pad">${result.license }</td>
									<td class="txt_pad">${result.mpManagerTel }</td>
									<td class="txt_pad">${result.mpManagerFax }</td>
									<td class="txt_pad">${result.mpBusyNum}</td>
									<td class="txt_pad" title="${result.mpBusAddr1 }${result.mpBusAddr2 }"><c:if test="${ not empty result.mpBusAddr1}"><span title="${result.mpBusAddr1 } ${result.mpBusAddr2 }">보기</span></c:if></td>
									<td class="txt_pad">${result.mpCKindType }</td>
									<td class="txt_pad">${result.mpCKind }</td>
									<td class="txt_pad">${result.mpManagerEmail}</td>
									<td class="txt_pad">${result.mpManagerName }</td>
									<td class="txt_pad">${result.mpManagerHp }</td>
									<td class="txt_pad">${result.bidper }</td>
									<td class="txt_pad"  title="${result.contractMemo }"><c:if test="${ not empty result.contractMemo}"><span title="${result.contractMemo }">보기</span></c:if></td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="17" class="txt_pad">해당 데이터가 없습니다.</td></tr>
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
		//ASM.comp.calendar($("#searchStartDay, #searchEndDay"),{showOn: "both"});
	    //$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
 
	    //초기화
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	location.href="/admin/payment/payCompanyList.do";
		});
		// 엑셀 다운로드 버튼 바인딩
		$('.btn_excel_download').bind('click', function(e) {
			e.preventDefault();

			$('#excelYn').val('Y');
			$('#searchForm').submit();
		});
		

	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#excelYn').val('N');
		$('#searchForm').attr("action","/admin/payment/payCompanyList.do");
		$("#searchForm").attr('target','_self');
		$('#searchForm').submit();
	}
	//상세보기화면 이동
	function fnDetailView(mpNum){
		//$("#mpNum").val(mpNum);
		$('#excelYn').val('N');
		$('#searchForm').attr("action","/admin/member/approved/clientDetail.do?mpNum="+mpNum);
		$("#searchForm").attr('target','_blank');
		$('#searchForm').submit();
	}
	
	
</script>

</body>
</html>
