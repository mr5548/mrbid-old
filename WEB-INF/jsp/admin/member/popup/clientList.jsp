<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>

<div class="ad_common_popup layer_open">

	<div class="ad_common_popupcont">

		<!--[타이틀]-->
		<div class="ad_popuptitle">
			<span>업체명검색</span>
		</div>
		<!--[타이틀 end]-->

		<form name="searchForm" id="searchForm" action="/admin/member/popup/clientList.do" method="post">
		<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
		<input type="hidden" name="searchMpPay" id="searchMpPay" value="Y"/>
			
 		<!--[내용]-->
		<div class="ad_popcont_div">
			<div class="ad_div_box">
				<div class="ad_div_box2">
					<!--[Search]-->
					<div style="margin-bottom:5px;">
						<span><strong>※ 검색어</strong></span>
	                     <select name="searchType" id="searchType" style="width:100px">
	                    	<option value="">-선택-</option>
	                        <option value="mp_id" <c:if test="${search.searchType == 'mp_id' }"> selected</c:if> >아이디</option>
	                        <option value="mp_c_name" <c:if test="${search.searchType == 'mp_c_name' }"> selected</c:if> >업체명</option>
	                        <option value="mp_president" <c:if test="${search.searchType == 'mp_president' }"> selected</c:if> >대표자명</option>
	                        <option value="mp_president_hp" <c:if test="${search.searchType == 'mp_president_hp' }"> selected</c:if> >대표자HP</option>
	                        <option value="mp_busy_num" <c:if test="${search.searchType == 'mp_busy_num' }"> selected</c:if> >사업자번호</option>
	                        <option value="mp_c_kind_type" <c:if test="${search.searchType == 'mp_c_kind_type' }"> selected</c:if> >업태</option>
	                        <option value="mp_manager_tel" <c:if test="${search.searchType == 'mp_manager_tel' }"> selected</c:if> >전화번호</option>
	                        <option value="mp_manager_fax" <c:if test="${search.searchType == 'mp_manager_fax' }"> selected</c:if> >fax</option>
	                    </select>
	                    <input type="text" name="searchKeyword" id="searchKeyword" style="width:80" value="${search.searchKeyword}" />
	
	                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
					</div>
					<!--[Search end]-->
				</div>
			</div>

			<!--[List]-->
			<div class="ad_div_listbox">

						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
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
									<th scope="col">번호</th>
									<th scope="col">사이트</th>
									<th scope="col">업체명</th>
									<th scope="col">ID</th>
									<th scope="col">영업담당자</th>
									<th scope="col">분석담당자</th>
									<th scope="col" class="bg">선택</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td>${status.count }</td>
									<td>${result.serverSeq eq '4' ? "비드":"미래"}</td>
									<td class="txt_l">${result.mpCName}</td>
									<td class="txt_l">${result.mpId}</td>
									<td>${result.salesManager }</td>
									<td>${result.bidinManager }</td>
									<td class="bg"><a href="#" class="btn27 btnBase27 btn_choice" asm-data="mpNum=${result.mpNum}&companyName=${result.mpCName}&salesManager=${result.salesManager }&bidManager=${result.bidinManager }&mpServerSeq=${result.serverSeq}&saleTel=${result.salesManagerTel}"><span>선택하기</span></a></td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="7" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>

			</div>
			<!--[Table content area end]-->

             <c:if test="${not empty resultList}">
                 <!--[Paging]-->
                 <div id="paging" style="width:350px; padding-top:10px; margin:auto;text-align: center;">
                     <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                 </div>
                 <!--[Paging end]-->
             </c:if>

            </div>
		</form>

      </div>
   </div>


<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
	$(document).ready( function() {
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
	    
		//선택하기 클릭스 binding
		$('.btn_choice').bind('click', function(e) {
	    	e.preventDefault();
	    	var data = $(this).attr('asm-data');
	    	
	    	window.opener.fnSetPopupVal(data);
	    	window.self.close();
		});
	    
    
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#searchForm').submit();
	}
	
</script>

</body>
</html>
