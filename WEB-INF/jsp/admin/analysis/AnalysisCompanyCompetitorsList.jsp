<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 분석관리 경쟁사관리
 * @author 
 * @since 2014. 9. 15.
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

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/company/competitors.do">
					<input type="hidden" name="pageIndex" id="pageIndex" value="${paramMap.pageIndex }" />
				
					<!--[Search area]-->
					<div class="search_box">
	
						<div>
							
							<label for="">종목 : </label>
							<webcmm:combo items="${licenseList }" type="select" name="license" selected="${paramMap.license }" />
							<input type="hidden" name="license_nm" id="license_nm" value="${paramMap.license_nm }" />
	
							<label for="">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							<input type="hidden" name="local1_nm" id="local1_nm" value="${paramMap.local1_nm }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
								<input type="hidden" name="local2_nm" id="local2_nm" value="${paramMap.local2_nm }" />
							</c:if>
	
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${paramMap.recordCountPerPage }" />
							
							<label for="">검색어 : </label>
							
							<webcmm:combo items="${searchTypeList }" type="select" name="searchType" selected="${paramMap.searchType }" />
							
							<input name="searchKeyword" type="text" style="width:180px;ime-mode:active;" value="${paramMap.searchKeyword }" />
	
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
	
<!-- 								<colgroup> -->
<!-- 									<col width="5%"/> -->
<!-- 									<col width="40%"/> -->
<!-- 									<col width="10%"/> -->
<!-- 									<col width="10%"/> -->
<!-- 									<col width="20%"/> -->
<!-- 									<col width="15%"/> -->
<!-- 								</colgroup> -->
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
										<th scope="col" width="50px;">번호</th>
										<th scope="col" width="80px;">사업자번호</th>
										<th scope="col">업체명</th>
										<th scope="col">대표자</th>
										<th scope="col">지역</th>
										<th scope="col">면허</th>
										<th scope="col" width="90px;">전화</th>
										<th scope="col" width="90px;">팩스</th>
										<th scope="col">주소</th>
										<th scope="col" width="80px;">등록일</th>
										<th scope="col" width="80px;">갱신일</th>
										<th scope="col" width="40px;">비고</th>
										<th scope="col" class="bg" width="40px;">관리</th>
									</tr>
								</thead>
	
								<tbody>
									<c:choose>
										<c:when test="${!empty competitorsList }">
											<c:forEach var="competitors" items="${competitorsList }" varStatus="status">
												<tr>
													<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
													<td class="txt_pad">
														<input type="hidden" name="companyNumber" value="${competitors.companyNumber }" />
														${competitors.companyNumber }
													</td>
													<td class="txt_pad"><input type="text" name="companyName" class="text" value="${competitors.companyName }" /></td>
													<td class="txt_pad"><input type="text" name="personName" class="text" value="${competitors.personName }" /></td>
													<td class="txt_pad"><input type="text" name="local" class="text" value="${competitors.local }" /></td>
													<td class="txt_pad"><input type="text" name="license" class="text" value="${competitors.license }" /></td>
													<td class="txt_pad"><input type="text" name="telNumber" class="text" value="${competitors.telNumber }" /></td>
													<td class="txt_pad"><input type="text" name="fax" class="text" value="${competitors.fax }" /></td>
													<td class="txt_pad"><input type="text" name="address" class="text" value="${competitors.address }" /></td>
													<td class="txt_pad"><fmt:formatDate value="${competitors.regDate }" pattern="yyyy-MM-dd"/></td>
													<td class="txt_pad"><fmt:formatDate value="${competitors.inputTime }" pattern="yyyy-MM-dd"/></td>
													<td class="txt_pad">
														<c:choose>
															<c:when test="${competitors.joinYn eq 'Y' }">회원사</c:when>
															<c:otherwise>비회원</c:otherwise>
														</c:choose>
													</td>
													<td class="txt_pad">
														<a href="#" class="btn_save_competitors">[수정]</a>
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="txt_pad" colspan="13">데이터가 없습니다.</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
	
						</div>
						<!--[Table content area end]-->
	
						<!--[Paging]-->
						<div style="width:300px; padding-top:10px; margin:auto;">
							<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goCompanyCompetitorsList"/>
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


	// 지역 조회 셀렉트 박스 변경 바인딩
	$('#local1').bind('change', function(e) {
		
		// local2는 삭제
		$('#local2').remove();
		
		var value = $(this).val();
		
		// 값이 없거나 전국인 경우
		if (value == '' || value == '0000') {
			return false;
		}
		
		// 시군구 조회시 시도 코드의 앞 2자리만 사용
		value = value.substring(0, 2);
		
		// 시군구 데이터 조회 요청
		ASM.ajax.get('/common/code/local/sigungu.json', {
			enableMessage : false,
			data : {
				sido : value
			},
			success : function(data, processResult) {
				
				var sigunguList = data.sigunguList;
				
				if (sigunguList.length > 0) {
					
					var $select = $('<select/>');
					
					// 시군구 셀렉트 박스 생성
					$select.attr({
						name : 'local2',
						id : 'local2'
					});
					
					$select.append($('<option/>').attr({ value : '' }).text('전체'));
					
					for (var i = 0; i < sigunguList.length; i++) {
						
						// 시군구만큼 옵션 생성
						var sigungu = sigunguList[i];
						var $option = $('<option />');
						
						$option.attr({
							value : sigungu.code
						}).text(sigungu.name);
						
						$select.append($option);
					}
					
					$('#local1').after($select);
				}
			}
		});
			
	});
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		e.preventDefault();
		goCompanyCompetitorsList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goCompanyCompetitorsList(1);
		}
	});
	
	// 저장 버튼 바인딩
	$('.btn_save_competitors').bind('click', function(e) {
		e.preventDefault();

		var $tr = $(this).parents('tr:first');
		
		var companyNumber = $tr.find('input[name=companyNumber]').val();
		var companyName = $tr.find('input[name=companyName]').val();
		var personName = $tr.find('input[name=personName]').val();
		var local = $tr.find('input[name=local]').val();
		var license = $tr.find('input[name=license]').val();
		var telNumber = $tr.find('input[name=telNumber]').val();
		var fax = $tr.find('input[name=fax]').val();
		var address = $tr.find('input[name=address]').val();
		
		ASM.ajax.post('/admin/analysis/successbid/status/update.json', {
			data : {
				companyNumber : companyNumber
				, companyName : companyName
				, personName : personName
				, local : local
				, license : license
				, telNumber : telNumber
				, fax : fax
				, address : address
			},
			before : function() {
				return confirm('저장 하시겠습니까?');
			},
			success : function(data, process) {
// 				self.close();
			}
		});		
	});
});

function goCompanyCompetitorsList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	if($("select[name=license]").val() != ''){
		$('#license_nm').val($("select[name=license] option:selected").text());
	}else{
		$('#license_nm').val('');
	}
	if($("select[name=local1]").val() != ''){
		$('#local1_nm').val($("select[name=local1] option:selected").text());
	}else{
		$('#local1_nm').val('');
	}
	if($("select[name=local2]").val() != ''){
		$('#local2_nm').val($("select[name=local2] option:selected").text());
	}else{
		$('#local2_nm').val('');
	}
	$('#searchForm').submit();
}
</script>

</body>
</html>