<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_analysis_bidding_not_detail" class="layer_open" style="width:1200px; padding:10px;">

	<div class="open_div">
		<div class="fl open_title">미투찰관리 상세 정보</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
	
	<hr style="margin-bottom:10px;border:#0f79aa 1px solid;"/>
	
	<table class="table01" width="100%">

		<colgroup>
			<col width="10%"/>
			<col width="*"/>
			<col width="15%"/>
			<col width="10%"/>
			<col width="15%"/>
			<col width="15%"/>
			<col width="10%"/>
		</colgroup>

		<caption>
			목록
		</caption>

		<thead>
			<tr>
				<th scope="col">공고번호</th>
				<th scope="col">공고명</th>
				<th scope="col">발주처</th>
				<th scope="col">투찰마감</th>
				<th scope="col">면허</th>
				<th scope="col">지역</th>
				<th scope="col" class="bg">분석금액</th>
			</tr>
		</thead>

		<tbody>
			<c:choose>
				<c:when test="${!empty biddingNotDetailList }">
					<c:forEach var="biddingNotDetail" items="${biddingNotDetailList }" varStatus="status">
						<tr>
							<td class="txt_pad">
								${biddingNotDetail.noticeNumber }<c:if test="${!empty biddingNotDetail.noticeChasu }">-${biddingNotDetail.noticeChasu }</c:if>
							</td>
							<td class="txt_pad txt_l">${biddingNotDetail.noticeName }</td>
							<td class="txt_pad">${biddingNotDetail.organOrder }</td>
							<td class="txt_pad">
								<mr:formatDate type="long" value="${biddingNotDetail.closeBidTime }" view="simple" default="-"/>
							</td>
							<td class="txt_pad">${biddingNotDetail.licenseName }</td>
							<td class="txt_pad">${biddingNotDetail.localName }</td>
							<td class="txt_pad txt_r">
								<c:if test="${admin_part eq '2'}">
									<fmt:formatNumber value="${biddingNotDetail.mbPrice }" pattern="#,###" />
								</c:if>
								<%-- <fmt:formatNumber value="${biddingNotDetail.mbPrice }" pattern="#,###" /> --%>
							</td>
						</tr>
					</c:forEach>
				</c:when>
				<c:otherwise>
					<tr>
						<td class="txt_pad" colspan="10">등록된 데이터가 없습니다.</td>
					</tr>
				</c:otherwise>
			</c:choose>
		</tbody>
	</table>
	

	<!--[Button]-->
	<div style="margin:auto; padding-top:10px; padding-bottom:10px; widtd:100px; text-align:center;">
		<a href="#" class="btn27 btnGray27 bClose"><span>팝업 닫기</span></a>
	</div>
	<!--[Button end]-->
	
	<div class="clear"></div>

</div>

<script type="text/javascript">
$(document).ready(function() {
	
	// 업체 메모 전체 적용 바인딩
	$('.btn_all_copy_memo').bind('click', function(e) {
		e.preventDefault();
		
		var memo = $('.mbMemo').val();
		$('input[name=mbMemo]').val(memo);
	});
	
	// 공고 정보 저장 버튼 바인딩
	$('.btn_save_bidding').bind('click', function(e) {
		e.preventDefault();

		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/update.json', {
			formSelector : '#noticeBaseForm',
			before : function() {
				return confirm('저장하시겠습니까?');
			},
			success : function(data, processResult) {

				// 기존 레이어 닫기
				$('.bClose:eq(0)').click();
				
				// 레이어 재조회
				var number = $('#noticeBaseForm input[name=number]').val();
				
				ASM.ajax.layer({
					url : '/admin/analysis/announcement/detail.do',
					data : {
						number : number
					}
				});
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
	});
	
	// 투찰 정보 전체 저장 버튼 바인딩
	$('.btn_save_all_mybox').bind('click', function(e) {
		e.preventDefault();

		// ajax 전송
		ASM.ajax.post('/admin/analysis/announcement/mybox/update.json', {
			formSelector : '#noticeBaseForm',
			before : function() {
				return confirm('저장하시겠습니까?');
			},
			success : function(data, processResult) {
				console.log(data);
			},
			fail : function(data, processResult) {
				console.log(data);
			}
		});
		
	});

	// 미래분석실 발주처 낙찰 분석 기본분석 바로가기 버튼 바인딩
	$('.btn_go_front_analysis_organ_basic_list').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var organOrder = ASM.getParameter('organOrder', data);
		
		// 미래분석실 발주처 낙찰 분석 기본분석 이동
		AdminFrontLink.analysisOrganBasicList(organOrder);
	});
});
</script>