<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_analysis_bidding_manager_count_info" class="layer_open" style="width:800px; padding:10px;">

	<div class="open_div">
		<div class="fl open_title">투찰관리 통계 정보</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
	
	<hr style="margin-bottom:10px;border:#0f79aa 1px solid;"/>
	
	<strong>※ 검색기간 : ${searchMap.startTimeInfo}&nbsp;~&nbsp;${searchMap.endTimeInfo}</strong>
	
	<table class="table01" width="100%">

		<colgroup>
			<col width="16%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
			<col width="8%"/>
		</colgroup>

		<caption>
			목록
		</caption>

		<thead>
			<tr>
				<th scope="col" rowspan="2">전체</th>
				<th scope="col" colspan="2">투찰</th>
				<th scope="col" colspan="2">제시가불투찰</th>
				<th scope="col" colspan="2">미투찰</th>
				<th scope="col" colspan="2">임의투찰</th>
				<th scope="col" colspan="2" class="bg">참가불가</th>
			</tr>
			<tr>
				<th scope="col">개수</th>
				<th scope="col">비율</th>
				<th scope="col">개수</th>
				<th scope="col">비율</th>
				<th scope="col">개수</th>
				<th scope="col">비율</th>
				<th scope="col">개수</th>
				<th scope="col">비율</th>
				<th scope="col">개수</th>
				<th scope="col" class="bg">비율</th>
			</tr>
		</thead>

		<tbody>
			<c:choose>
				<c:when  test="${!empty biddingManageCountInfo }">
					<tr>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.totalCount }" pattern="#,###" />
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingCnt }" pattern="#,###" />
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingRate }" pattern="0.000" />%
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.offerNotBiddingCnt }" pattern="#,###" />
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.offerNotBiddingRate }" pattern="0.000" />%
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingNotCnt }" pattern="#,###" />
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingNotRate }" pattern="0.000" />%
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingSelfCnt }" pattern="#,###" />
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingSelfRate }" pattern="0.000" />%
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingCancelCnt }" pattern="#,###" />
						</td>
						<td class="txt_pad">
							<fmt:formatNumber value="${biddingManageCountInfo.biddingCancelRate }" pattern="0.000" />%
						</td>
					</tr>
				</c:when>
				<c:otherwise>
					<tr>
						<td class="txt_pad" colspan="11">조회된 데이터가 없습니다.</td>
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