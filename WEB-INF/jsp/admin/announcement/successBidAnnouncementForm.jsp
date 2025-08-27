<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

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

				<!--[Content area]-->
				<div class="cont_box">
<form name="successBidForm" id="successBidForm" method="post">
					<!--[Table content area]-->
					<div class="table_box">

<%-- 
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<a href="#" class="btn27 btnGray27 btn_open_excel_upload_container"><span>엑셀 업로드</span></a>
<!-- 							<a href="#" class="btn27 btnGray27 btn_open_data_parser_container"><span>데이터 변환기</span></a> -->
						</div>
						<div class="clear"></div>
						

						<form name="excelForm" id="excelForm" method="post" enctype="multipart/form-data">
							<h3 class="subtitle">엑셀 업로드</h3>
							<font color="red">※ 아이넷건설에서 내려받은 엑셀 파일을 등록하면 자동으로 개찰정보를 설정할 수 있습니다.</font>
	
							<table width="100%" class="table06">
								<caption>목록</caption>
								
								<colgroup>
									<col width="10%" />
									<col width="90%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">첨부파일</td>
										<td class="thb">
											<input type="file" name="excel" />
											<input type="button" class="btn_excel_upload" value="파일 업로드" />
											<input type="hidden" name="number" value="${noticeBase.number }" />
										</td>
									</tr>
								</tbody>
							</table>
						</form>

<!-- 						<div id="data_parser_container" style="display:none;"> -->
<!-- 							<h3 class="subtitle">데이터 변환기</h3> -->
	
<!-- 							<table width="100%" class="table06"> -->
<!-- 								<caption>목록</caption> -->
								
<!-- 								<colgroup> -->
<!-- 									<col width="10%" /> -->
<!-- 									<col width="90%" /> -->
<!-- 								</colgroup> -->
	
<!-- 								<tbody> -->
<!-- 									<tr> -->
<!-- 										<td class="tbg">개찰데이터</td> -->
<!-- 										<td class="thb"> -->
<!-- 											<textarea name="" rows="15%" class="text"></textarea> -->
<!-- 											<div> -->
<!-- 												<input type="button" value="데이터 변환" /> -->
<!-- 												<input type="button" value="변환" /> -->
<!-- 												<input type="button" value="아이건설넷 변환" /> -->
<!-- 												<input type="button" value="완료" /> -->
<!-- 											</div> -->
<!-- 										</td> -->
<!-- 									</tr> -->
<!-- 								</tbody> -->
<!-- 							</table> -->
<!-- 						</div> --> --%>


						<!-- <form name="successBidForm" id="successBidForm" method="post"> -->
							<input type="hidden" name="number" value="${noticeBase.number }" />

							<h3 class="subtitle">공고 정보</h3>
	
							<table width="100%" class="table06">
								<caption>목록</caption>
								
								<colgroup>
									<col width="10%" />
									<col width="40%" />
									<col width="10%" />
									<col width="40%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">공고분류</td>
										<td>시설</td>
										<td class="tbg">공고기관</td>
										<td class="thb">
											<a href="#" class="btn_go_notice_organ" asm-data="idx=${noticeOrgan.idx }">${noticeOrgan.organName }</a>
										</td>
									</tr>
									<tr>
										<td class="tbg">공고명</td>
										<td class="thb" colspan="3"><a href="#" class="btn_go_front_successbid_detail" asm-data="number=${noticeBase.number}"><strong>${noticeBase.noticeName }</strong></a></td>
									</tr>
									<tr>
										<td class="tbg">공고번호</td>
										<td><a href="#" class="btn_go_front_successbid_detail" asm-data="number=${noticeBase.number}"><strong>${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if></strong></a></td>
										<td class="tbg">기초금액</td>
										<td class="thb"><input type="text" name="basePrice" class="text input_price" value="${noticeBase.basePrice}" /></td>
									</tr>
									<tr>
										<td class="tbg">예정금액</td>
										<td><input type="text" name="prePrice" class="text input_price" value="${noticeBase.prePrice eq '0' ? '':  noticeBase.prePrice }" /></td>
										<td class="tbg">하한율</td>
										<td class="thb">
											<webcmm:combo items="${lowLimitList }" type="select" id="lowLimitList" selected="${noticeBase.noticeLowLimit }" />
											<input type="text" name="lowLimit" class="text_half" value="${noticeBase.noticeLowLimit }" />
										</td>
									</tr>
									 
									<tr>
										<td class="tbg">발주기관</td>
										<td>
											<c:choose>
												<c:when test="${!empty prePrice.orderName }">
													<input type="text" name="orderName" class="text" value="${prePrice.orderName }" />
												</c:when>
												<c:otherwise>
													<input type="text" name="orderName" class="text" value="${noticeBase.organOrder }" />
												</c:otherwise>
											</c:choose>
										</td>
										<td class="tbg">담당자</td>
										<td class="thb">
											<c:choose>
												<c:when test="${!empty prePrice.name }">
													<input type="text" name="name" class="text" value="${prePrice.name }" />
												</c:when>
												<c:otherwise>
													<input type="text" name="name" class="text" value="${noticeBase.charger }" />
												</c:otherwise>
											</c:choose>
										</td>
									</tr>
									  
									<tr>
										<td class="tbg">아이넷건설<br/>복수예가</td>
										<td colspan="3">
											<textarea style="WIDTH: 95%" rows="15" class="prePriceArea"></textarea>
										</td>
									</tr>
									<tr>
										<td class="tbg">아이넷건설<br/>투찰업체목록</td>
										<td colspan="3">
											<textarea style="WIDTH: 95%" rows="15" class="joinBidArea"></textarea>
										</td>
									</tr>

								</tbody>
	
							</table>
							<!--[Button]-->
							<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
								<a href="#" class="btn27 btnBase27 btn_parsing_inet"><span>아이넷건설 변환</span></a>
								<a href="#" class="btn27 btnBase27 btn_parsing_inet2"><span>인포21C 변환</span></a>
								<a href="#" class="btn27 btnBase27 btn_save_successbid"><span>저장</span></a>
								<a href="#" class="btn27 btnGray27 btn_cancel"><span>취소</span></a>
								<a href="#" class="btn27 btnGray27 btn_reset"><span>초기화</span></a>
								<a href="#" class="btn27 btnBase27 btn_list"><span>목록</span></a>
							</div>
							<!--[Button end]-->

					</div>
							<h3 class="subtitle">복수예가</h3>
							<c:set var="rottery" value="" />
							<c:forEach var="prePrice" items="${prePriceInfo.prePriceList }" varStatus="prePriceStatus">
								<c:if test="${prePrice.rottery }">
									<c:if test="${fn:length(rottery)>0 }">
									<c:set var="rottery" value="${rottery}|" />
									</c:if>
									<c:set var="rottery" value="${rottery}${prePrice.number}" />
								</c:if>
							</c:forEach> 
							<table width="100%" class="table06">
								<caption>목록</caption>
								
								<colgroup>
									<col width="5%" />
									<col width="18%" />
									<col width="5%" />
									<col width="5%" />
									<col width="5%" />
									<col width="18%" />
									<col width="5%" />
									<col width="5%" />
									<col width="5%" />
									<col width="18%" />
									<col width="5%" />
									<col width="6%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">번호</td>
										<td class="tbg">복수예가</td>
										<td class="tbg">추첨수</td>
										<td class="tbg">추첨<br/>예가</td>
										<td class="tbg">번호</td>
										<td class="tbg">복수예가</td>
										<td class="tbg">추첨수</td>
										<td class="tbg">추첨<br/>예가</td>
										<td class="tbg">번호</td>
										<td class="tbg">복수예가</td>
										<td class="tbg">추첨수</td>
										<td class="tbg">추첨<br/>예가</td>
									</tr>
									<tr>
										<td class="thb">1</td>
										<td class="thb"><input type="text" name="price1" id="price1" class="text input_price" value="${prePrice.price1 }" /></td>
										<td class="thb"><input type="text" name="count1" id="count1" class="text input_price" value="${prePrice.count1 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check1" id="check1" value="1"/></td>
										<td class="thb">6</td>
										<td class="thb"><input type="text" name="price6" id="price6" class="text input_price" value="${prePrice.price6 }" /></td>
										<td class="thb"><input type="text" name="count6" id="count6" class="text input_price" value="${prePrice.count6 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check6" id="check6" value="6"/></td>
										<td class="thb">11</td>
										<td class="thb"><input type="text" name="price11" id="price11" class="text input_price" value="${prePrice.price11 }" /></td>
										<td class="thb"><input type="text" name="count11" id="count11" class="text input_price" value="${prePrice.count11 }" /></td>
										<td class="thb"><input type="checkbox" name="check11" id="check11" value="11"/> </td>
									</tr>
									<tr>
										<td class="thb">2</td>
										<td class="thb"><input type="text" name="price2" id="price2" class="text input_price" value="${prePrice.price2 }" /></td>
										<td class="thb"><input type="text" name="count2" id="count2" class="text input_price" value="${prePrice.count2 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check2" id="check2" value="2"/></td>
										<td class="thb">7</td>
										<td class="thb"><input type="text" name="price7" id="price7" class="text input_price" value="${prePrice.price7 }" /></td>
										<td class="thb"><input type="text" name="count7" id="count7" class="text input_price" value="${prePrice.count7 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check7" id="check7" value="7"/></td>
										<td class="thb">12</td>
										<td class="thb"><input type="text" name="price12" id="price12" class="text input_price" value="${prePrice.price12 }" /></td>
										<td class="thb"><input type="text" name="count12" id="count12" class="text input_price" value="${prePrice.count12 }" /></td>
										<td class="thb"><input type="checkbox" name="check12" id="check12" value="12"/></td>
									</tr>
									<tr>
										<td class="thb">3</td>
										<td class="thb"><input type="text" name="price3" id="price3" class="text input_price" value="${prePrice.price3 }" /></td>
										<td class="thb"><input type="text" name="count3" id="count3" class="text input_price" value="${prePrice.count3 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check3" id="check3" value="3"/></td>
										<td class="thb">8</td>
										<td class="thb"><input type="text" name="price8" id="price8" class="text input_price" value="${prePrice.price8 }" /></td>
										<td class="thb"><input type="text" name="count8" id="count8" class="text input_price" value="${prePrice.count8 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check8" id="check8" value="check8"/></td>
										<td class="thb">13</td>
										<td class="thb"><input type="text" name="price13" id="price13" class="text input_price" value="${prePrice.price13 }" /></td>
										<td class="thb"><input type="text" name="count13" id="count13" class="text input_price" value="${prePrice.count13 }" /></td>
										<td class="thb"><input type="checkbox" name="check13" id="check13" value="13"/></td>
									</tr>
									<tr>
										<td class="thb">4</td>
										<td class="thb"><input type="text" name="price4" id="price4" class="text input_price" value="${prePrice.price4 }" /></td>
										<td class="thb"><input type="text" name="count4" id="count4" class="text input_price" value="${prePrice.count4 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check4" id="check4" value="4"/></td>
										<td class="thb">9</td>
										<td class="thb"><input type="text" name="price9" id="price9" class="text input_price" value="${prePrice.price9 }" /></td>
										<td class="thb"><input type="text" name="count9" id="count9" class="text input_price" value="${prePrice.count9 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check9" id="check9" value="9"/></td>
										<td class="thb">14</td>
										<td class="thb"><input type="text" name="price14" id="price14" class="text input_price" value="${prePrice.price14 }" /></td>
										<td class="thb"><input type="text" name="count14" id="count14" class="text input_price" value="${prePrice.count14 }" /></td>
										<td class="thb"><input type="checkbox" name="check14" id="check14" value="14"/></td>
									</tr>
									<tr>
										<td class="thb">5</td>
										<td class="thb"><input type="text" name="price5" id="price5" class="text input_price" value="${prePrice.price5 }" /></td>
										<td class="thb"><input type="text" name="count5" id="count5" class="text input_price" value="${prePrice.count5 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check5" id="check5" value="5"/></td>
										<td class="thb">10</td>
										<td class="thb"><input type="text" name="price10" id="price10" class="text input_price" value="${prePrice.price10 }" /></td>
										<td class="thb"><input type="text" name="count10" id="count10" class="text input_price" value="${prePrice.count10 }" /></td>
										<td class="thb" style="border-right:#cdcdcd solid 1px"><input type="checkbox" name="check10" id="check10" value="10"/></td>
										<td class="thb">15</td>
										<td class="thb"><input type="text" name="price15" id="price15" class="text input_price" value="${prePrice.price15 }" /></td>
										<td class="thb"><input type="text" name="count15" id="count15" class="text input_price" value="${prePrice.count15 }" /></td>
										<td class="thb"><input type="checkbox" name="check15" id="check15" value="15"/></td>
									</tr>
								</tbody>
	
							</table>
							<h3 class="subtitle">참여업체</h3>
	
<%-- 							<input type="button" class="btn_show_join_company" value="펼치기" />
							<input type="button" class="btn_delete_join_company" value="참여업체 삭제하기" />
							<input type="button" class="btn_hide_join_company" value="숨기기" />

							<table id="tb_join_company" width="100%" class="table06">
								<caption>목록</caption>
								
								<colgroup>
									<col width="5%" />
									<col width="10%" />
									<col width="15%" />
									<col width="8%" />
									<col width="10%" />
									<col width="8%" />
									<col width="8%" />
									<col width="*" />
									<col width="8%" />
									<col width="5%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">순위</td>
										<td class="tbg">사업자번호</td>
										<td class="tbg">업체명</td>
										<td class="tbg">대표자</td>
										<td class="tbg">투찰금액</td>
										<td class="tbg">예가대비<br/>투찰율</td>
										<td class="tbg">추첨번호</td>
										<td class="tbg">투찰 년.월.일 시:분</td>
										<td class="tbg">비고</td>
										<td class="tbg"></td>
									</tr>
									<c:choose>
										<c:when test="${!empty joinCompanyList }">
											<c:forEach var="joinCompany" items="${joinCompanyList }" varStatus="joinCompanyStatus">
 												<tr class="rank">
													<td class="thb">${joinCompany.bidGrade }</td>
													<td class="thb">${joinCompany.bizNumber }</td>
													<td class="thb">${joinCompany.companyName }</td>
													<td class="thb">${joinCompany.companyCeo }</td>
													<td class="thb">${joinCompany.bidPrice }</td>
													<td class="thb">${joinCompany.trateByYega }</td>
													<td class="thb">${joinCompany.rotNumber }</td>
													<td class="thb">${joinCompany.bidYear }.${joinCompany.bidMonth }.${joinCompany.bidDayTime }</td>
													<td class="thb">${joinCompany.etc }</td>
													<td class="thb">
													</td>
												</tr>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<tr>
												<td class="thb"><input type="text" name="bidGrade" class="text" value="" /></td>
												<td class="thb"><input type="text" name="bizNumber" class="text" value="" /></td>
												<td class="thb"><input type="text" name="companyName" class="text" value="" /></td>
												<td class="thb"><input type="text" name="companyCeo" class="text" value="" /></td>
												<td class="thb"><input type="text" name="bidPrice" class="text input_price" value="" /></td>
												<td class="thb"><input type="text" name="trateByYega" class="text input_price" value="" /></td>
												<td class="thb"><input type="text" name="rotNumber" class="text" value="" /></td>
												<td class="thb">
												 <input type="text" name="bidDate" class="text" value="" maxlength="10" style="width:85px;"/>(예:2015.08.15) 
												 <br/><input type="text" name="bidTime" class="text" value="" maxlength="5"  style="width:60px;"/>(예:14:20)
												 </td>
												<td class="thb"><input type="text" name="etc" class="text" value="" /></td>
												<td class="thb">
													<a href="#" class="btn_add_join_company"><img src="${resourcePrefix}/images/common/btn_add_s.gif" /></a>
													<a href="#" class="btn_del_join_company"><img src="${resourcePrefix}/images/common/btn_del_s.gif" /></a>
												</td>
											</tr>
										</c:otherwise>
									</c:choose>
								</tbody>
	
							</table>
 --%>
							<table width="100%" class="table06">
								<caption>목록</caption>
								
								<colgroup>
									<col width="100%" />
								</colgroup>
	
								<tbody>
									<tr>
										<td class="tbg">
											<textarea name="rankList" id="rankList" style="WIDTH: 95%" rows="15" class="rankList" >${paramMap.rankList}</textarea>
										</td>
									</tr>
								</tbody>
	
							</table>
						</form>

					</div>
					<!--[Table content area end]-->

					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
							<a href="#" class="btn27 btnBase27 btn_parsing_inet"><span>아이넷건설 변환</span></a>
							<a href="#" class="btn27 btnBase27 btn_parsing_inet2"><span>인포21C 변환</span></a>
							<a href="#" class="btn27 btnBase27 btn_save_successbid"><span>저장</span></a>
							<a href="#" class="btn27 btnGray27 btn_cancel"><span>취소</span></a>
							<a href="#" class="btn27 btnGray27 btn_reset"><span>초기화</span></a>
							<a href="#" class="btn27 btnBase27 btn_list"><span>목록</span></a>
					</div>
					<!--[Button end]-->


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
<div id="myDiv"></div>
<form id="searchForm" name="searchForm" action="/admin/announcement/successbid.do" method="post">
<asm.core:paramMapToHiddenTag paramMap="${paramMap }" />
</form>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	var rottery ='${rottery}';
	var rotteryArr = rottery.split('|');
	if(rotteryArr.constructor.toString().indexOf("Array") > -1){
		$.each(rotteryArr, function(idx, number) {
			$('#check'+number).prop('checked',true);
		});
		
	}
	
	$('.input_price').formatter({
		type : 'number',
		after : function(e) {
		}
	});
	
	$('.input_price').each(function() {
		var value = ASM.util.replaceAll($(this).val(), ',', '');

		$(this).val(value.replace(/\B(?=(\d{3})+(?!\d))/g, ","));
	});

	// 엑셀 업로드 버튼 바인딩
	$('.btn_excel_upload').bind('click', function(e) {

		if (!confirm('기존에 등록된 데이터는 모두 초기화 됩니다.\n선택하신 파일로 설정하시겠습니까?')) {
			return false;
		}
		$('#excelForm').attr("action","/admin/announcement/successbid/parsing/excel.do");
		$('#excelForm').submit();
		
/* 		
		// ajax 전송
		ASM.ajax.form('#excelForm', '/admin/announcement/successbid/parsing/excel.json', {
			//dataType:'json',
			success : function(data, processResult) {
				//console.log( data);
				 
				
				//data = $.parseJSON(data);
				//console.log( data);
				 
				// 값 초기화
				$('#successBidForm').find('input[type=text]').val('');
				
				// 참여 업체 삭제
				$('#tb_join_company tbody tr').each(function(idx) {
					if (idx > 1) $(this).remove();
				});
				
				// 데이터 세팅
				// 기초금액
				var noticeBase = data.data.noticeBase;
				var basePrice = noticeBase.basePrice;
				basePrice = ASM.util.replaceAll(basePrice, ' ', '');
				basePrice = ASM.util.replaceAll(basePrice, ',', '');
				basePrice = ASM.util.replaceAll(basePrice, '원', '');
				$('#successBidForm input[name=basePrice]').val(basePrice);
				
				// 예정금액
				var prePrice = noticeBase.prePrice;
				prePrice = ASM.util.replaceAll(prePrice, ' ', '');
				prePrice = ASM.util.replaceAll(prePrice, ',', '');
				prePrice = ASM.util.replaceAll(prePrice, '원', '');
				$('#successBidForm input[name=prePrice]').val(prePrice);
				
				// 사정율
				var lowLimit = noticeBase.lowLimit;
				$('#successBidForm input[name=lowLimit]').val(lowLimit);
				
				// 발주기관
				$('#successBidForm input[name=orderName]').val(noticeBase.organReal);
				
				// 예가
				var prePriceList = data.data.prePriceList;
				$.each(prePriceList, function(idx, item) {
					$('#successBidForm input[name=price' + (idx + 1) + ']').val(item.prePrice);
				});
				
				// 참여업체
				var joinCompanyList = data.data.joinCompanyList;
				$.each(joinCompanyList, function(idx, item) {
					if(idx==0){return true};
					// 첫행은 복제할 필요가 없으므로..
					if (idx == 1) {
						
						$('#tb_join_company input[name=bidGrade]').val(item.bidGrade);
						$('#tb_join_company input[name=bizNumber]').val(item.bizNumber);
						$('#tb_join_company input[name=companyName]').val(item.companyName);
						$('#tb_join_company input[name=companyCeo]').val(item.companyCeo);
						$('#tb_join_company input[name=bidPrice]').val(item.bidPrice);
						$('#tb_join_company input[name=trateByYega]').val(item.trateByYega);
						$('#tb_join_company input[name=rotNumber]').val(item.rotNumber);
						
						var bidDateTime = new Date(item.bidDateTime);
						var bidDate = ASM.util.formatByDate(bidDateTime, 'yyyy.MM.dd');
						var bidTime = ASM.util.formatByDate(bidDateTime, 'HH:mm');
						$('#tb_join_company input[name=bidDate]').val(bidDate);
						$('#tb_join_company input[name=bidTime]').val(bidTime);
						
						$('#tb_join_company input[name=etc]').val(item.etc);
						
					// 그 다음행부터는 복제
					} else {
						
						var $target = $('#tb_join_company tbody tr:eq(1)');
						var $clone = $target.clone();
						
						// 값 초기화
						$clone.find('input[name=bidGrade]').val(item.bidGrade);
						$clone.find('input[name=bizNumber]').val(item.bizNumber);
						$clone.find('input[name=companyName]').val(item.companyName);
						$clone.find('input[name=companyCeo]').val(item.companyCeo);
						$clone.find('input[name=bidPrice]').val(item.bidPrice);
						$clone.find('input[name=trateByYega]').val(item.trateByYega);
						$clone.find('input[name=rotNumber]').val(item.rotNumber);
						
						var bidDateTime = new Date(item.bidDateTime);
						var bidDate = ASM.util.formatByDate(bidDateTime, 'yyyy.MM.dd');
						var bidTime = ASM.util.formatByDate(bidDateTime, 'HH:mm');
						$clone.find('input[name=bidDate]').val(bidDate);
						$clone.find('input[name=bidTime]').val(bidTime);
						
						$clone.find('input[name=etc]').val(item.etc);
						$clone.find('.btn_add_join_company').bind('click', function(e) {
							e.preventDefault();
							addJoinCompany($(this));
						});
						$clone.find('.btn_del_join_company').bind('click', function(e) {
							e.preventDefault();
							delJoinCompany($(this));
						});
						
						$('#tb_join_company tbody').append($clone);
					}
				});
				
// 				ASM.reload();
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
		 */
		
	});
	
	// 저장 버튼 바인딩
	$('.btn_save_successbid').bind('click', function(e) {
		e.preventDefault();

		// ajax 전송
		$('.input_price').each(function() {
			var value = ASM.util.replaceAll($(this).val(), ',', '');
			value = ASM.util.replaceAll(value, ' ', '');

			$(this).val(value);
		});
		
		if($('#price1').val()==''||$('#price1').val()==null){$('#price1').val("0")}
		if($('#price2').val()==''||$('#price2').val()==null){$('#price2').val("0")}
		if($('#price3').val()==''||$('#price3').val()==null){$('#price3').val("0")}
		if($('#price4').val()==''||$('#price4').val()==null){$('#price4').val("0")}
		if($('#price5').val()==''||$('#price5').val()==null){$('#price5').val("0")}
		if($('#price6').val()==''||$('#price6').val()==null){$('#price6').val("0")}
		if($('#price7').val()==''||$('#price7').val()==null){$('#price7').val("0")}
		if($('#price8').val()==''||$('#price8').val()==null){$('#price8').val("0")}
		if($('#price9').val()==''||$('#price9').val()==null){$('#price9').val("0")}
		if($('#price10').val()==''||$('#price10').val()==null){$('#price10').val("0")}
		if($('#price11').val()==''||$('#price11').val()==null){$('#price11').val("0")}
		if($('#price12').val()==''||$('#price12').val()==null){$('#price12').val("0")}
		if($('#price13').val()==''||$('#price13').val()==null){$('#price13').val("0")}
		if($('#price14').val()==''||$('#price14').val()==null){$('#price14').val("0")}
		if($('#price15').val()==''||$('#price15').val()==null){$('#price15').val("0")}
		
		if($('#count1').val()==''||$('#count1').val()==null){$('#count1').val("0")}
		if($('#count2').val()==''||$('#count2').val()==null){$('#count2').val("0")}
		if($('#count3').val()==''||$('#count3').val()==null){$('#count3').val("0")}
		if($('#count4').val()==''||$('#count4').val()==null){$('#count4').val("0")}
		if($('#count5').val()==''||$('#count5').val()==null){$('#count5').val("0")}
		if($('#count6').val()==''||$('#count6').val()==null){$('#count6').val("0")}
		if($('#count7').val()==''||$('#count7').val()==null){$('#count7').val("0")}
		if($('#count8').val()==''||$('#count8').val()==null){$('#count8').val("0")}
		if($('#count9').val()==''||$('#count9').val()==null){$('#count9').val("0")}
		if($('#count10').val()==''||$('#count10').val()==null){$('#count10').val("0")}
		if($('#count11').val()==''||$('#count11').val()==null){$('#count11').val("0")}
		if($('#count12').val()==''||$('#count12').val()==null){$('#count12').val("0")}
		if($('#count13').val()==''||$('#count13').val()==null){$('#count13').val("0")}
		if($('#count14').val()==''||$('#count14').val()==null){$('#count14').val("0")}
		if($('#count15').val()==''||$('#count15').val()==null){$('#count15').val("0")}
		
		ASM.ajax.post('/admin/announcement/successbid/update.json', {
			formSelector : '#successBidForm',
			before : function() {
				return confirm('저장하시겠습니까?');
			},
			success : function(data, processResult) {
				ASM.reload();
				//console.log(data);
				/*$('#searchForm').find('input[name=number]').remove();		
				$('#searchForm').attr('action','/admin/announcement/successbid.do');
				$('#searchForm').submit();*/
			},
			fail : function(data, processResult) {
				//console.log(data);
			},
			validate : {
				rules : {
					basePrice : { required : true, digits: true }
					,prePrice : { required : true, digits: true }
					,lowLimit : { required : true }
					,orderName : { required : true }
//					,name : { required : true }
//					,price1 : { required : true, digits: true }
//					,count1 : { required : true, digits: true }
//					,price2 : { required : true, digits: true }
///					,count2 : { required : true, digits: true }
//					,price3 : { required : true, digits: true }
//					,count3 : { required : true, digits: true }
//					,price4 : { required : true, digits: true }
//					,count4 : { required : true, digits: true }
//					,price5 : { required : true, digits: true }
//					,count5 : { required : true, digits: true }
//					,price6 : { required : true, digits: true }
//					,count6 : { required : true, digits: true }
//					,price7 : { required : true, digits: true }
//					,count7 : { required : true, digits: true }
//					,price8 : { required : true, digits: true }
//					,count8 : { required : true, digits: true }
//					,price9 : { required : true, digits: true }
//					,count9 : { required : true, digits: true }
//					,price10 : { required : true, digits: true }
//					,count10 : { required : true, digits: true }
//					,price11 : { required : true, digits: true }
//					,count11 : { required : true, digits: true }
//					,price12 : { required : true, digits: true }
//					,count12 : { required : true, digits: true }
//					,price13 : { required : true, digits: true }
//					,count13 : { required : true, digits: true }
//					,price14 : { required : true, digits: true }
//					,count14 : { required : true, digits: true }
//					,price15 : { required : true, digits: true }
//					,count15 : { required : true, digits: true }
//					,bidGrade : { required : true, digits: true }
//					,bizNumber : { required : true, digits: true }
//					,companyName : { required : true }
//					,companyCeo : { required : true }
//					,bidPrice : { required : true, digits: true }
//					,trateByYega : { required : true }
//					,rotNumber : { required : true, numericSpace: true }
				}
			} 
		});
	});
	
	// 취소 버튼 바인딩
	$('.btn_cancel').bind('click', function(e) {
		e.preventDefault();
		 
		
		if (!confirm('입력한 내용이 사라집니다.\n정말 취소하시겠습니까?')) {
			return false;
		}
		
		history.back(); 
	});
	
	$('.btn_reset').bind('click', function(e) {
		e.preventDefault();
		$( "input[name^='price']" ).val( "" );
		$( "input[name^='count']" ).val( "" );
		$( "input[name^='check']" ).attr("checked",false);
		$('#rankList').val('');
	});
	
	// 아이넷건설정보 파싱 ie8호환성보기
	$('.btn_parsing_inet').bind('click', function(e) {
		e.preventDefault();
 
		var myString = $('.prePriceArea').val().replace(/(^\s*)|(\s*$)/gi, "");
	 
		//var myArray = myString.split('\n');
		var myArray = myString.split('*복수예비가격 평균율');
		
		
		//console.log(myArray);
		// myArray[0] 복수예가부분 선택복수예가
		
		var choiceStr = myArray[0].replace('*선택복수예가','').replace(/(^\s*)|(\s*$)/gi, "");
		//console.log(choiceStr);
	    
		//check박스
		$('input:checkbox').prop("checked", false);
				
	    var specarr = ["","①","②","③","④","⑤","⑥","⑦","⑧","⑨","⑩","⑪","⑫","⑬","⑭","⑮"];
	    if(choiceStr){
			var choiceArr = choiceStr.split(' ');
	    	$.each(choiceArr, function(i, el){
	    	//$('#myDiv').append("<div>arr["+i+"] =>"+el+"</div>");
	    	
	    		$.each(specarr, function(inx, imoticon){
	    			if(el == imoticon) {
	    				
	    				if(inx >0) {
	    					$('#check'+inx).prop('checked',true);
	    					console.log("<div>arr["+i+"] =>"+el+"-"+inx+"</div>");
	    				}
	    			}
	    		});
	    	});
	    }
		
		//15개복수예가 parsing
		var yaga15Array =  myString.split('\n');
		
		if(yaga15Array && yaga15Array.length > 5){
			var yegaArr11= yaga15Array[2].split('⑪');
			var yega11 ='⑪' + yegaArr11[1];
			
			var yegaArr6= yegaArr11[0].split('⑥');
			var yega6 ='⑥' + yegaArr6[1];

			var yegaArr1= yegaArr6[0].split('①');
			var yega1 ='①' + yegaArr1[1];
						

			var yegaArr12= yaga15Array[3].split('⑫');
			var yega12 ='⑫' + yegaArr12[1];
			
			var yegaArr7= yegaArr12[0].split('⑦');
			var yega7 ='⑦' + yegaArr7[1];
					
			var yegaArr2= yegaArr7[0].split('②');
			var yega2 ='②' + yegaArr2[1];
			
			
			var yegaArr13= yaga15Array[4].split('⑬');
			var yega13 ='⑬' + yegaArr13[1];
			
			var yegaArr8= yegaArr13[0].split('⑧');
			var yega8 ='⑧' + yegaArr8[1];
			
			var yegaArr3= yegaArr8[0].split('③');
			var yega3 ='③' + yegaArr3[1];

			var yegaArr14= yaga15Array[5].split('⑭');
			var yega14 ='⑭' + yegaArr14[1];
			
			var yegaArr9= yegaArr14[0].split('⑨');
			var yega9 ='⑨' + yegaArr9[1];
			
			var yegaArr4= yegaArr9[0].split('④');
			var yega4 ='④' + yegaArr4[1];
			
			var yegaArr15= yaga15Array[6].split('⑮');
			var yega15 ='⑮' + yegaArr15[1];
			
			var yegaArr10= yegaArr15[0].split('⑩');
			var yega10 ='⑩' + yegaArr10[1];
			
			var yegaArr5= yegaArr10[0].split('⑤');
			var yega5 ='⑤' + yegaArr5[1];
			
			//아이건설넷 웹화면..공백에서 \t로 변경(2022-04-14)
			var yega1Arr = yega1.split('\t');
			var yega2Arr = yega2.split('\t');
			var yega3Arr = yega3.split('\t');
			var yega4Arr = yega4.split('\t');
			var yega5Arr = yega5.split('\t');
			var yega6Arr = yega6.split('\t');
			var yega7Arr = yega7.split('\t');
			var yega8Arr = yega8.split('\t');
			var yega9Arr = yega9.split('\t');
			var yega10Arr = yega10.split('\t');
			var yega11Arr = yega11.split('\t');
			var yega12Arr = yega12.split('\t');
			var yega13Arr = yega13.split('\t');
			var yega14Arr = yega14.split('\t');
			var yega15Arr = yega15.split('\t');
			
			$('#price1').val(yega1Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price2').val(yega2Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price3').val(yega3Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price4').val(yega4Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price5').val(yega5Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price6').val(yega6Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price7').val(yega7Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price8').val(yega8Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price9').val(yega9Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price10').val(yega10Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price11').val(yega11Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price12').val(yega12Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price13').val(yega13Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price14').val(yega14Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price15').val(yega15Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));

		 
			
			/* 예가 배열 sample - 완전한 case
			yega2Arr[0] =>②
			yega2Arr[1] =>48,854,710
			yega2Arr[2] =>
			yega2Arr[3] =>102.0208
			yega2Arr[4] =>3
			yega2Arr[5] =>0.3277
			yega2Arr[6] =>
			*/
			$('#count1').val(yega1Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count2').val(yega2Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count3').val(yega3Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count4').val(yega4Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count5').val(yega5Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count6').val(yega6Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count7').val(yega7Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count8').val(yega8Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count9').val(yega9Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count10').val(yega10Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count11').val(yega11Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count12').val(yega12Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count13').val(yega13Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count14').val(yega14Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#count15').val(yega15Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}
			
			
	    
		var joinCompanyStr = $('.joinBidArea').val().split('\n');
		//console.log(joinCompanyStr);
		if(joinCompanyStr){
			var rankList= [];

			$.each(joinCompanyStr, function(i, el){
		    	 if(i > 1){	 
			    	 	var joinCompanyArr =  el.split('\t');
			    	 	/*rank
						// [0] 등급
						// [1] 사업자 번호
						// [2] 업체명
						// [3] 대표자명
						// [4] 투찰금액
						// [5] 예가대비 투찰율
						// [6] 추첨 번호
						// [7] 투찰 연도
						// [8] 투찰 월
						// [9] 투찰 일 시간
						// [10] 비고			    	 
						*/
						var rank = [];
			    	 	rank[0] = joinCompanyArr[0];
			    	 	//rank[1] = joinCompanyArr[2];
			    	 	//rank[2] = joinCompanyArr[1];
			    	 	
			    	 	rank[1] = joinCompanyArr[1];
			    	 	rank[2] = joinCompanyArr[2];
			    	 	
			    	 	rank[3] = joinCompanyArr[3];
			    	 	rank[4] =  ASM.util.replaceAll(joinCompanyArr[4], ',', '');
			    	 	rank[5] = joinCompanyArr[5];
			    	 	rank[6] = joinCompanyArr[8];
			    	 	
			    	 	//공백제거후 투찰일시 파싱(2015-08-31 13:50) 
			    	 	if(joinCompanyArr[9]){
			    	 		var  joindt = joinCompanyArr[9].replace(/^\s+|\s+$/gm,'');
			    	 		var time = joindt.split('-');
				    	 	rank[7] = time[0];
				    	 	rank[8] = time[1];
				    	 	rank[9] = time[2];
			    	 	}else{
			    	 		rank[7] = '';
			    	 		rank[8] = '';
			    	 		rank[9] = '';
			    	 	}
			    	 	
			    	 	rank[10] = joinCompanyArr[10];
			    	 	
			    	 	var rankStr = rank.join('|');
			    	 	if(rankStr != '||||||||||'){
			    	 		rankList.push(rankStr);
			    	 		console.log(rankStr);
			    	 	}
		    	 }
		     	 //var str = el.replace(/(^\s*)|(\s*$)/, '');
		     	 //if(str)  rankList.push(str);
		    });
			if(rankList.length>0){
				$('#rankList').val(rankList.join('\t'));
			}
		    
		}
		
	 });
	
	//인포 변환
	$('.btn_parsing_inet2').bind('click', function(e) {
		e.preventDefault();
 
		var myString = $('.prePriceArea').val().replace(/(^\s*)|(\s*$)/gi, "");
	 
		var myArray = myString.split('* 복수예비가격 평균율');
		
		var choiceStr = myArray[0].replace('* 선택복수예가','').replace(/(^\s*)|(\s*$)/gi, "");
		
		//check박스
		$('input:checkbox').prop("checked", false);
				
	    var specarr = ["","①","②","③","④","⑤","⑥","⑦","⑧","⑨","⑩","⑪","⑫","⑬","⑭","⑮"];
	    if(choiceStr){
			var choiceArr = choiceStr.split(' ');
	    	$.each(choiceArr, function(i, el){
	    		$.each(specarr, function(inx, imoticon){
	    			if(el == imoticon) {
	    				
	    				if(inx >0) {
	    					$('#check'+inx).prop('checked',true);
	    					$('#count'+inx).val("1");
	    				}
	    			}
	    		});
	    	});
	    }
		
		//15개복수예가 parsing
		var yaga15Array =  myString.split('\n');
		
		if(yaga15Array && yaga15Array.length > 5){
			
			var yegaArr3= yaga15Array[1].split('③');
			var yega3 = yegaArr3[1];
			
			var yegaArr2= yegaArr3[0].split('②');
			var yega2 = yegaArr2[1];
			
			var yegaArr1= yegaArr2[0].split('①');
			var yega1 = yegaArr1[1];
			
			var yegaArr6= yaga15Array[2].split('⑥');
			var yega6 = yegaArr6[1];
			
			var yegaArr5= yegaArr6[0].split('⑤');
			var yega5 = yegaArr5[1];
			
			var yegaArr4= yegaArr5[0].split('④');
			var yega4 = yegaArr4[1];
			
			var yegaArr9= yaga15Array[3].split('⑨');
			var yega9 = yegaArr9[1];
			
			var yegaArr8= yegaArr9[0].split('⑧');
			var yega8 = yegaArr8[1];
			
			var yegaArr7= yegaArr8[0].split('⑦');
			var yega7 = yegaArr7[1];
			
			var yegaArr12= yaga15Array[4].split('⑫');
			var yega12 = yegaArr12[1];
			
			var yegaArr11= yegaArr12[0].split('⑪');
			var yega11 = yegaArr11[1];
			
			var yegaArr10= yegaArr11[0].split('⑩');
			var yega10 = yegaArr10[1];
			
			console.log(yaga15Array[5]);
			var yegaArr15= yaga15Array[5].split('⑮');
			var yega15 = yegaArr15[1];
			
			var yegaArr14= yegaArr15[0].split('⑭');
			var yega14 = yegaArr14[1];
			
			var yegaArr13= yegaArr14[0].split('⑬');
			var yega13 = yegaArr13[1];
			
			var yega1Arr = yega1.split(/\t/gi);
			var yega2Arr = yega2.split(/\t/gi);
			var yega3Arr = yega3.split(/\t/gi);
			var yega4Arr = yega4.split(/\t/gi);
			var yega5Arr = yega5.split(/\t/gi);
			var yega6Arr = yega6.split(/\t/gi);
			var yega7Arr = yega7.split(/\t/gi);
			var yega8Arr = yega8.split(/\t/gi);
			var yega9Arr = yega9.split(/\t/gi);
			var yega10Arr = yega10.split(/\t/gi);
			var yega11Arr = yega11.split(/\t/gi);
			var yega12Arr = yega12.split(/\t/gi);
			var yega13Arr = yega13.split(/\t/gi);
			var yega14Arr = yega14.split(/\t/gi);
			var yega15Arr = yega15.split(/\t/gi);
			$('#price1').val(yega1Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price2').val(yega2Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price3').val(yega3Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price4').val(yega4Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price5').val(yega5Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price6').val(yega6Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price7').val(yega7Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price8').val(yega8Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price9').val(yega9Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price10').val(yega10Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price11').val(yega11Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price12').val(yega12Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price13').val(yega13Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price14').val(yega14Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
			$('#price15').val(yega15Arr[0].replace(/(^\s*)|(\s*$)/gi, ""));
		}
	    
		var joinCompanyStr = $('.joinBidArea').val().split('\n');
		if(joinCompanyStr){
			var rankList= [];

			$.each(joinCompanyStr, function(i, el){
		    	 if(i > 0){	 
			    	 	 
			    	 	var joinCompanyArr =  el.split('\t');
			    	 	//console.log(joinCompanyArr);
			    	 	/*rank
						// [0] 등급
						// [1] 사업자 번호
						// [3] 업체명
						// [5] 대표자명
						// [6] 투찰금액
						// [8] 예가대비 투찰율
						// [6] 추첨 번호
						// [7] 투찰 연도
						// [8] 투찰 월
						// [9] 투찰 일 시간
						// [10] 비고			    	 
						*/
						var rank = [];
			    	 	rank[0] = joinCompanyArr[0];
			    	 	rank[1] = joinCompanyArr[1];
			    	 	rank[2] = joinCompanyArr[3];
			    	 	rank[3] = joinCompanyArr[5];
			    	 	rank[4] =  ASM.util.replaceAll(joinCompanyArr[6], ',', '');
			    	 	rank[5] = joinCompanyArr[8];
			    	 	
			    	 	//rank[10] = joinCompanyArr[10];
			    	 	
			    	 	var rankStr = rank.join('|').concat('|||||');
			    	 	if(rankStr != '||||||||||'){
			    	 		rankList.push(rankStr);
			    	 		console.log(rankStr);
			    	 	}
		    	 }
		    });
			if(rankList.length>0){
				$('#rankList').val(rankList.join('\t'));
			}
		    
		}
		
	 });
	
	// 아이넷건설정보 파싱(익스 9표준)
	$('.btn_parsing_inet_old').bind('click', function(e) {
		e.preventDefault();
		/*
		
		if (!confirm('입력한 내용이 사라집니다.\n정말 취소하시겠습니까?')) {
			return false;
		}
		
		history.back();*/

		var myString = $('.prePriceArea').val().replace(/(^\s*)|(\s*$)/gi, "");
	 
		//var myArray = myString.split('\n');
		var myArray = myString.split('* 복수예비가격 평균율');
		
		// myArray[0] 복수예가부분 선택복수예가
		
		var choiceStr = myArray[0].replace('* 선택복수예가','').replace(/(^\s*)|(\s*$)/gi, "");
		
	    
		//check박스
		$('input:checkbox').prop("checked", false);
				
	    var specarr = ["","①","②","③","④","⑤","⑥","⑦","⑧","⑨","⑩","⑪","⑫","⑬","⑭","⑮"];
	    if(choiceStr){
			var choiceArr = choiceStr.split(' ');
	    	$.each(choiceArr, function(i, el){
	    	//$('#myDiv').append("<div>arr["+i+"] =>"+el+"</div>");
	    	
	    		$.each(specarr, function(inx, imoticon){
	    			if(el == imoticon) {
	    				
	    				if(inx >0) {
	    					$('#check'+inx).prop('checked',true);
	    					console.log("<div>arr["+i+"] =>"+el+"-"+inx+"</div>");
	    				}
	    			}
	    		});
	    	});
	    }
		
		//복수예가 정보찾기
		var yegaStr = myArray[1].split('※ 알림:')[0];
		
		 
		 
		var yegaSplit = yegaStr.split('①');
		
		var yegaArr = '①'+yegaSplit[1].replace(/(^\s*)|(\s*$)/gi, ""); //불필요한 문자열 제거한 순수 15복수예가 정보 담고있는 문자열
		
		var yegaArr15= yegaArr.split('⑮');
		var yega15 ='⑮' + yegaArr15[1]+"\n\n";
		
		var yegaArr10= yegaArr15[0].split('⑩');
		var yega10 ='⑩' + yegaArr10[1];
		
		var yegaArr5= yegaArr10[0].split('⑤');
		var yega5 ='⑤' + yegaArr5[1];
		
		var yegaArr14= yegaArr5[0].split('⑭');
		var yega14 ='⑭' + yegaArr14[1];
		
		var yegaArr9= yegaArr14[0].split('⑨');
		var yega9 ='⑨' + yegaArr9[1];
		
		var yegaArr4= yegaArr9[0].split('④');
		var yega4 ='④' + yegaArr4[1];
		
		var yegaArr13= yegaArr4[0].split('⑬');
		var yega13 ='⑬' + yegaArr13[1];
		
		var yegaArr8= yegaArr13[0].split('⑧');
		var yega8 ='⑧' + yegaArr8[1];
		
		var yegaArr3= yegaArr8[0].split('③');
		var yega3 ='③' + yegaArr3[1];
		
		var yegaArr12= yegaArr3[0].split('⑫');
		var yega12 ='⑫' + yegaArr12[1];
		
		var yegaArr7= yegaArr12[0].split('⑦');
		var yega7 ='⑦' + yegaArr7[1];
				
		var yegaArr2= yegaArr7[0].split('②');
		var yega2 ='②' + yegaArr2[1];
		
		var yegaArr11= yegaArr2[0].split('⑪');
		var yega11 ='⑪' + yegaArr11[1];
		
		var yegaArr6= yegaArr11[0].split('⑥');
		var yega6 ='⑥' + yegaArr6[1];

		var yegaArr1= yegaArr6[0].split('①');
		var yega1 ='①\n\n' + yegaArr1[1];
		

		var yega1Arr = yega1.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega2Arr = yega2.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega3Arr = yega3.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega4Arr = yega4.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega5Arr = yega5.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega6Arr = yega6.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega7Arr = yega7.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega8Arr = yega8.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega9Arr = yega9.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega10Arr = yega10.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega11Arr = yega11.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega12Arr = yega12.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega13Arr = yega13.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega14Arr = yega14.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		var yega15Arr = yega15.replace(/\n\n\n/gi, '\n\n').split('\n\n');
		
		$('#price1').val(yega1Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price2').val(yega2Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price3').val(yega3Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price4').val(yega4Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price5').val(yega5Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price6').val(yega6Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price7').val(yega7Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price8').val(yega8Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price9').val(yega9Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price10').val(yega10Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price11').val(yega11Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price12').val(yega12Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price13').val(yega13Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price14').val(yega14Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		$('#price15').val(yega15Arr[1].replace(/(^\s*)|(\s*$)/gi, ""));
		
		/* 예가 배열 sample - 완전한 case
		arr[0] =>②
		arr[1] => 1,191,994,407
		arr[2] =>102.0101
		arr[3] =>126
		arr[4] =>0.37
		arr[5] =>
		*/

		if(yega1Arr.length > 5){
			$('#count1').val(yega1Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega1Arr[3].replace(/(^\s*)|(\s*$)/gi, ""))){
				$('#count1').val(yega1Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			}
				
			else{
				$('#count1').val('');
			}
		}
		
		if(yega2Arr.length > 5){
			$('#count2').val(yega2Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega2Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count2').val(yega2Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count2').val('');
		}
		
		if(yega3Arr.length > 5){
			$('#count3').val(yega3Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega3Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count3').val(yega3Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count3').val('');
		}
		
		if(yega4Arr.length > 5){
			$('#count4').val(yega4Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega4Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count4').val(yega4Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count4').val('');
		}
		
		if(yega5Arr.length > 5){
			$('#count5').val(yega5Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega5Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count5').val(yega5Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count5').val('');
		}
		
		if(yega6Arr.length > 5){
			$('#count6').val(yega6Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega6Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count6').val(yega6Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count6').val('');
		}
		
		if(yega7Arr.length > 5){
			$('#count7').val(yega7Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega7Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count7').val(yega7Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count7').val('');
		}
		
		if(yega8Arr.length > 5){
			$('#count8').val(yega8Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega8Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count8').val(yega8Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count8').val('');
		}
		
		if(yega9Arr.length > 5){
			$('#count9').val(yega9Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega9Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count9').val(yega9Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count9').val('');
		}
		
		if(yega10Arr.length > 5){
			$('#count10').val(yega10Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega10Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count10').val(yega10Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count10').val('');
		}

		if(yega11Arr.length > 5){
			$('#count11').val(yega11Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega11Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count11').val(yega11Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count11').val('');
		}
		if(yega12Arr.length > 5){
			$('#count12').val(yega12Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega12Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count12').val(yega12Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count12').val('');
		}
		if(yega13Arr.length > 5){
			$('#count13').val(yega13Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega13Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count13').val(yega13Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count13').val('');
		}
		if(yega14Arr.length > 5){
			$('#count14').val(yega14Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega14Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count14').val(yega14Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count14').val('');
		}
		if(yega15Arr.length > 5){
			$('#count15').val(yega15Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
		}else{
			if(ASM.util.isNumeric(yega15Arr[3].replace(/(^\s*)|(\s*$)/gi, "")))
				$('#count15').val(yega15Arr[3].replace(/(^\s*)|(\s*$)/gi, ""));
			else
				$('#count15').val('');
		}
		
		
		var joinCompanyStr = $('.joinBidArea').val().split('\n');
		if(joinCompanyStr){
			var rankList= [];
		    $.each(joinCompanyStr, function(i, el){
		    	 //if($.inArray(el, uniqueNames) === -1) uniqueNames.push(el);
		    	 if(i > 8){
		    		 
			    	 	//$('#myDiv').append("<div>arr["+i+"] =>"+el.replace(/\t/gi, '@')+"</div>");
			    	 	 
			    	 	var joinCompanyArr = joinCompanyArr = el.split('\t');
			    	 	/*rank
						// [0] 등급
						// [1] 사업자 번호
						// [2] 업체명
						// [3] 대표자명
						// [4] 투찰금액
						// [5] 예가대비 투찰율
						// [6] 추첨 번호
						// [7] 투찰 연도
						// [8] 투찰 월
						// [9] 투찰 일 시간
						// [10] 비고			    	 
						*/
						var rank = [];
			    	 	rank[0] = joinCompanyArr[0];
			    	 	rank[1] = joinCompanyArr[2];
			    	 	rank[2] = joinCompanyArr[1];
			    	 	rank[3] = joinCompanyArr[3];
			    	 	rank[4] =  ASM.util.replaceAll(joinCompanyArr[4], ',', '');
			    	 	rank[5] = joinCompanyArr[5];
			    	 	rank[6] = joinCompanyArr[8];
			    	 	
			    	 	//공백제거후 투찰일시 파싱(2015-08-31 13:50) 
			    	 	if(joinCompanyArr[9]){
			    	 		var  joindt = joinCompanyArr[9].replace(/^\s+|\s+$/gm,'');
			    	 		var time = joindt.split('-');
				    	 	rank[7] = time[0];
				    	 	rank[8] = time[1];
				    	 	rank[9] = time[2];
			    	 	}else{
			    	 		rank[7] = '';
			    	 		rank[8] = '';
			    	 		rank[9] = '';
			    	 	}
			    	 	
			    	 	rank[10] = joinCompanyArr[10];
			    	 	
			    	 	var rankStr = rank.join('|');
			    	 	if(rankStr != '||||||||||'){
			    	 		rankList.push(rankStr);
			    	 		console.log(rankStr);
			    	 	}
		    	 }
		     	 //var str = el.replace(/(^\s*)|(\s*$)/, '');
		     	 //if(str)  rankList.push(str);
		    });
		    $('#rankList').val(rankList.join('\t'));
			
		}
		
	 });
		
	// 목록버튼 바인딩
	$('.btn_list').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').find('input[name=number]').remove();		
		$('#searchForm').attr('action','/admin/announcement/successbid.do');
		$('#searchForm').submit();
	});
	
		
	// 참여 업체 추가 버튼 바인딩
	$('.btn_add_join_company').bind('click', function(e) {
		e.preventDefault();
		addJoinCompany($(this));
	});
	
	
	// 참여 업체 삭제 버튼 바인딩
	$('.btn_del_join_company').bind('click', function(e) {
		e.preventDefault();
		delJoinCompany($(this));
	});
	
	// 하한율 셀렉트 박스 바인딩
	$('#lowLimitList').bind('change', function(e) {
		
		var value = $(this).val();
		$('input[name=lowLimit]').val(value);
	});
	
	// 공고기관 바로가기 바인딩
	$('.btn_go_notice_organ').bind('click', function(e) {
		e.preventDefault();
		
		var callUrl = '';
		
		var data = $(this).attr('asm-data');
		var idx = ASM.getParameter('idx', data);
		
		// 조달청(1), 행정자치부(2)
		if (idx == "1" || idx == "2") {
			callUrl = 'http://www.g2b.go.kr';
			
		// 한국전력공사(3)
		} else if (idx = "3") {
			callUrl = 'http://srm.kepco.net';
			
		// 국방부(4)
		} else if (idx = "4") {
			callUrl = 'http://www.dpa.mil.kr/Internet/jsp/peb/HI_PEB_Main.jsp?md=428&cfn=HI_PEB_BidResult_Lst';
			
		// 대한주택공사(6)
		} else if (idx = "6") {
			callUrl = 'http://ebid.jugong.co.kr/Login/linkBridge.jsp?target=2040&subWhere=전자입찰&fromWhere=out';
			
		// 한국도로공사(7)
		} else if (idx = "7") {
			callUrl = 'http://ebid.freeway.co.kr/jsps/bidResu/bidTenderList.jsp';
			
		// 한국전력공사(14)
		} else if (idx = "14") {
			callUrl = 'http://srm.kepco.net';
			
		}
		
		if (ASM.util.isNotEmpty(callUrl)) {
			ASM.send(callUrl, 'get', '_blank');
		}
	});
	
	// 참여업체 펼치기 버튼 바인딩
	$('.btn_show_join_company').bind('click', function(e) {
		$('#tb_join_company tbody').show();
	});
	
	// 참여업체 숨기기 버튼 바인딩
	$('.btn_hide_join_company').bind('click', function(e) {
		$('#tb_join_company tbody').hide();
	});
	
	//참여업체 목록 삭제
	$('.btn_delete_join_company').bind('click', function(e) {
 		
		$('#tb_join_company tbody .rank').remove();
		$('#rankList').val('');
 
	});
	
	// 사용자 낙찰정보 상세 바로가기 버튼 바인딩
	$('.btn_go_front_successbid_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var number = ASM.getParameter('number', data);
		
		// 분석업체 상세 이동
		AdminFrontLink.successBidDetail(number);
	});
		
	// 참여 업체 행 추가
	function addJoinCompany($btn) {

		var $target = $btn.parents('tr:first');
		var $clone = $target.clone();
		
		// 값 초기화
		$clone.find('input').val('');
		$clone.find('.btn_add_join_company').bind('click', function(e) {
			e.preventDefault();
			addJoinCompany($(this));
		});
		$clone.find('.btn_del_join_company').bind('click', function(e) {
			e.preventDefault();
			delJoinCompany($(this));
		});
		
		$clone.insertAfter($target);
	}
	
	// 참여 업체 행 삭제
	function delJoinCompany($btn) {
		if (!confirm('삭제하시겠습니까?')) return false;
		
		// 한개 남으면 삭제 되면 안돼. 값만 초기화
		if ($('.btn_del_join_company').length == 1) {
			$btn.parents('tr:first').find('input').val('');
		} else {
			$btn.parents('tr:first').remove();
		}
	}
});

</script>

</body>
</html>