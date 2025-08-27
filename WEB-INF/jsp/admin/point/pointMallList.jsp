<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트 쇼핑몰 상품관리
 * @author 
 * @since 2021.11.08
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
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
				
				<!--[Left]-->
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
				<!--[Left End]-->

				<!--[Title]-->
				<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name }</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<form name="searchForm" id="searchForm" method="post" action="/admin/point/pointMallList.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${search.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div>
							
							<label for="">카테고리 : </label>
							<webcmm:combo items="${mallCodeList}" type="select" name="mallcode" selected="${search.mallcode }" />
							<%-- <input type="hidden" name="license_nm" id="license_nm" value="${paramMap.license_nm }" /> --%>
	
							<label for="">상품명 : </label>
							
							<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${search.searchKeyword }" />
	
							<span><a href="#" class="btn_go_search"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색" /></a></span>
						</div>
						
					</div>
					<!--[Search area end]-->
				</form>
					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
	
							<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
								총 : <fmt:formatNumber value="${paginationInfo.totalRecordCount }" pattern="#,###" /> 건
							</div>
							
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
	
<%-- 								<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" /> --%>
							
							</div>
							<div class="clear"></div>
							
							<table class="table01" width="100%">
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col" width="50px;">이미지</th>
										<th scope="col" width="100px;">카테고리</th>
										<th scope="col">상품명</th>
										<th scope="col" width="90px;">가격</th>
										<th scope="col">대표이미지URL</th>
										<th scope="col">상세이미지URL</th>
										<th scope="col" width="90px;">옵션</th>
										<th scope="col" width="50px;">갱신일</th>
										<th scope="col" class="bg" width="40px;">비고</th>
									</tr>
								</thead>
	
								<tbody>
								    <tr>
								        <td class="txt_pad">&nbsp;<input type="hidden" name="runIndex" class="text" value="I" /></td>
										<td class="txt_pad"><webcmm:combo items="${mallCodeList}" type="select" name="category"/></td>
										<td class="txt_pad"><input type="text" name="giveaway" class="text" value="" /></td>
										<td class="txt_pad"><input type="text" name="give_amt" class="text" value="" /></td>
										<td class="txt_pad"><input type="text" name="img_url" class="text" value="" /></td>
										<td class="txt_pad"><input type="text" name="detail_url" class="text" value="" />
										<br/><input type="text" name="detail_url1" class="text" value="" />
										<br/><input type="text" name="detail_url2" class="text" value="" /></td>
										<td class="txt_pad"><input type="text" name="option1" class="text" value="" />
										<br/><input type="text" name="option2" class="text" value="" />
										<br/><input type="text" name="option3" class="text" value="" /></td>
										<td class="txt_pad">&nbsp;</td>
										<td class="txt_pad"><a href="#" class="btn_save_competitors" asm-data="I">[추가]</a></td>
									</tr>
									<c:forEach var="rowList" items="${resultList}" varStatus="status">
										<tr>
											<td class="txt_pad"><a href="${rowList.detail_url}" target="_blank"><img src="${rowList.img_url}" width="100%"/></a>
											<input type="hidden" name="idx" class="text" value="${rowList.idx}" />
											</td>
											<td class="txt_pad"><webcmm:combo items="${mallCodeList}" type="select" name="category" selected="${rowList.category}"/></td>
											<td class="txt_pad"><input type="text" name="giveaway" class="text" value="${rowList.giveaway }" /></td>
											<td class="txt_pad"><input type="text" name="give_amt" class="text" value="${rowList.give_amt}" /></td>
											<td class="txt_pad"><input type="text" name="img_url" class="text" value="${rowList.img_url }" /></td>
											<td class="txt_pad"><input type="text" name="detail_url" class="text" value="${rowList.detail_url}" />
											<br/><input type="text" name="detail_url1" class="text" value="${rowList.detail_url1}" />
											<br/><input type="text" name="detail_url2" class="text" value="${rowList.detail_url2}" /></td>
											<td class="txt_pad"><input type="text" name="option1" class="text" value="${rowList.option1 }" />
											<br/><input type="text" name="option2" class="text" value="${rowList.option2 }" />
											<br/><input type="text" name="option3" class="text" value="${rowList.option3 }" /></td>
											<td class="txt_pad">${rowList.input_dt}</td>
											<td class="txt_pad">
												<a href="#" class="btn_save_competitors" asm-data="U">[수정]</a>
												<a href="#" class="btn_save_competitors" asm-data="D">[삭제]</a>
											</td>
										</tr>
									</c:forEach>
									<c:if test="${empty resultList }">
										<tr>
											<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
										</tr>
									</c:if>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goList"/>
							<div class="clear"></div>
						</div>
						<!--[Paging end]-->
	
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

<script type="text/javascript">
$(document).ready(function() {
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		goList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goList(1);
		}
	});
	
	// 저장 버튼 바인딩
	$('.btn_save_competitors').bind('click', function(e) {
		e.preventDefault();

		var $tr = $(this).parents('tr:first');
		var runIndex = $(this).attr('asm-data');
		var category = $tr.find('select[name=category]').val();
		var giveaway = $tr.find('input[name=giveaway]').val();
		var option1 = $tr.find('input[name=option1]').val();
		var option2 = $tr.find('input[name=option2]').val();
		var option3 = $tr.find('input[name=option3]').val();
		var give_amt = $tr.find('input[name=give_amt]').val();
		var img_url = $tr.find('input[name=img_url]').val();
		var detail_url = $tr.find('input[name=detail_url]').val();
		var detail_url1 = $tr.find('input[name=detail_url1]').val();
		var detail_url2 = $tr.find('input[name=detail_url2]').val();

		var idx = "";
		if(runIndex!="I"){
			idx = $tr.find('input[name=idx]').val();
		}
		
		ASM.ajax.post('/admin/point/pointMallInsert.json', {
			data : {
				runIndex : runIndex
				, category : category
				, giveaway : giveaway
				, option1 : option1
				, option2 : option2
				, option3 : option3
				, give_amt : give_amt
				, img_url: img_url
				, detail_url : detail_url
				, detail_url1 : detail_url1
				, detail_url2 : detail_url2
				, idx : idx
			},
			before : function() {
				return confirm('저장 하시겠습니까?');
			},
			success : function(data, process) {
 				ASM.reload();
			}
		});
	});
});

function goList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#searchForm').submit();
}
</script>

</body>
</html>