<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_analysis_announcement_detail" class="layer_open" style="width:1200px; padding:10px;">

	<div class="open_div">
		<div class="fl open_title">분석공고 상세 정보</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
	
	<form id="noticeBaseForm">
		<input type="hidden" name="number" value="${noticeBase.number }" /> 
		<table width="100%" class="table06">
			<caption>목록</caption>
	
			<colgroup>
				<col width="8%" />
				<col width="17%" />
				<col width="8%" />
				<col width="17%" />
				<col width="8%" />
				<col width="17%" />
				<col width="8%" />
				<col width="17%" />
			</colgroup>
	
			<tbody>
				<tr>
					<td class="tbg">공고번호</td>
					<td class="thb">
						<a href="#" class="blue btn_go_front_analysis_organ_basic_list" asm-data="organOrder=${noticeBase.organOrder }">
							${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>
						</a>
					</td>
					<td class="tbg">발주기관</td>
					<td class="thb">${noticeBase.organOrder }</td>
					<td class="tbg">갱신일자</td>
					<td class="thb">
						<mr:formatDate type="long" value="${noticeBase.updateTime }" view="simple" default="-"/>
					</td>
					<td class="tbg">검수자</td>
					<td class="thb">${noticeBase.adminName }</td>
				</tr>
				<tr>
					<td class="tbg">공고명</td>
					<td class="thb" colspan="3">${noticeBase.noticeName }</td>
					<td class="tbg">공고원문</td>
					<td class="thb">
						<c:if test="${!empty noticeFileList }">
							<c:forEach var="noticeFile" items="${noticeFileList }" varStatus="noticeFileStatus">
								<div class="file">
									<a href="/common/download.do?filePath=${noticeFile.filePath }&fileName=${noticeFile.fileName}">
										${noticeFile.fileName }
									</a>
									<a href="#" class="btn_del_notice_file" asm-data="filePath=${noticeFile.filePath }">삭제</a>
								</div>
							</c:forEach>
						</c:if>
					</td>
					<td class="tbg">원문 점검 여부</td>
					<td class="thb">
						<input type="radio" name="noticeCheckYn" value="Y" <c:if test="${noticeBase.noticeCheckYN eq 'Y' }" >checked="checked"</c:if> />검수완료
						<input type="radio" name="noticeCheckYn" value="N" <c:if test="${noticeBase.noticeCheckYN ne 'Y' }" >checked="checked"</c:if> />미검수
					</td>
				</tr>
				<tr>
					<td class="tbg">기초금액</td>
					<td class="thb"><input type="text" name="basePrice" class="text" value="${noticeBase.basePrice }" /></td>
					<td class="tbg">투찰율</td>
					<td class="thb"><input type="text" name="noticeLowLimit" class="text" value="${noticeBase.noticeLowLimit }" /></td>
					<td class="tbg">사정율</td>
					<td class="thb" colspan="3">
						<input type="text" name="perLowLimit" class="text" value="${noticeBase.perLowLimit }" style="width:50px;"/>
						~ <input type="text" name="perHighLimit" class="text" value="${noticeBase.perHighLimit }" style="width:50px;"/>
					</td>
				</tr>
				<tr>
					<td class="tbg" rowspan="3">특이사항</td>
					<td class="thb" rowspan="3" colspan="3"><textarea name="noticeItemMemo" class="text" rows="5">${noticeBase.noticeItemMemo }</textarea></td>
				</tr>
				<tr>
					<td class="tbg">내부메모</td>
					<td class="thb" colspan="3"><textarea name="internalMemo" class="text">${noticeBase.internalMemo }</textarea></td>
				</tr>
				<tr>
					<td class="tbg">메모</td>
					<td class="thb" colspan="3"><textarea name="noticeMemo" class="text">${noticeBase.noticeMemo }</textarea></td>
				</tr>
			</tbody>
		</table>
	</form>
	<!--[Button]-->
	<div style="margin:auto; padding-top:10px; padding-bottom:10px; widtd:100px; text-align:center;">
		<a href="#" class="btn27 btnBase27 btn_save_bidding"><span>공고 정보 저장</span></a>
		<a href="#" class="btn27 btnGray27 bClose"><span>팝업 닫기</span></a>
	</div>
	<!--[Button end]-->
	
	<hr style="margin-bottom:10px;border:#0f79aa 1px solid;"/>
	
	<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
		<c:choose>
			<c:when test="${!empty myBoxList }">총 ${fn:length(myBoxList) }건</c:when>
			<c:otherwise>총 0건</c:otherwise>
		</c:choose>
		<font>* 분석지점을 넣어주셔야 투찰금액이 계산됩니다. 가격을 넣는경우 입력을 클릭해주세요.</font>
	</div>
	
	<div class="fr" style="margin-bottom:10px; padding-right:10px;">
		<input type="text" class="mbMemo" value="" />
		<input type="button" class="btn_all_copy_memo" value="업체메모 전체 적용" />
	</div>
	<div class="clear"></div>
	
	<div class="fr" style="margin-bottom:10px; padding-right:10px;">
		<input type="button" class="btn_cut_mb_price" asm-data="len=1" value="10원 절삭" />
		<input type="button" class="btn_cut_mb_price" asm-data="len=2" value="100원절삭" />
		<input type="button" class="btn_cut_mb_price" asm-data="len=3" value="1000원 절삭" />
	</div>
	<div class="clear"></div>
	
	<table class="table01" width="100%">

<!-- 		<colgroup> -->
<!-- 			<col width="5%"/> -->
<!-- 			<col width="40%"/> -->
<!-- 			<col width="10%"/> -->
<!-- 			<col width="10%"/> -->
<!-- 			<col width="20%"/> -->
<!-- 			<col width="15%"/> -->
<!-- 		</colgroup> -->

		<caption>
			목록
		</caption>

		<thead>
			<tr>
				<th scope="col">번호</th>
				<th scope="col">담당자</th>
				<th scope="col">업체명</th>
				<th scope="col">분석지점/사정율</th>
				<th scope="col">투찰금액</th>
				<th scope="col">업체메모</th>
				<th scope="col">투찰확인</th>
				<th scope="col">가격제시시간</th>
				<th scope="col">가격확인시간</th>
				<th scope="col" class="bg">입력</th>
			</tr>
		</thead>

		<tbody>
			<c:choose>
				<c:when test="${!empty myBoxList }">
					<c:forEach var="myBox" items="${myBoxList }" varStatus="status">
						<tr>
							<td class="txt_pad"><a href="/admin/analysis/company/new/detail.do">${status.count }</a></td>
							<td class="txt_pad">${myBox.mpBidinManager}</td>
							<td class="txt_pad">
								<a href="#" class="tooltip_show_company_info" target="_blank" asm-data="mpNum=${myBox.mpNum }">
									${myBox.mpCName}
								</a>
								<c:if test="${!empty myBox.presentedDay }">(${myBox.presentedDay })</c:if>
							</td>
							<td class="txt_pad"><input type="text" name="" class="text" value="${myBox.noticeLowLimit}" /></td>
							<td class="txt_pad"><input type="text" name="mbPrice" class="text mbPrice" value="${myBox.mbPrice}" asm-data="cutConfigType=${myBox.cutConfigType }" /></td>
							<td class="txt_pad"><input type="text" name="mbMemo" class="text mbMemo" value="${myBox.mbMemo}" /></td>
							<td class="txt_pad"></td>
							<td class="txt_pad"><mr:formatDate type="long" value="${myBox.mbFirstInput }" view="simple" default="-"/></td>
							<td class="txt_pad"><mr:formatDate type="long" value="${myBox.mbChkprice }" view="simple" default="-"/></td>
							<td class="txt_pad">
								<input type="button" value="저장" />
								<input type="button" value="삭제" />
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
		<font style="color:red">* 마감시간이 지난 공고는 입력할 수 없습니다.</font>
	</div>
	<div style="margin:auto; padding-top:10px; padding-bottom:10px; widtd:100px; text-align:center;">
		<a href="#" class="btn27 btnBase27 btn_save_all_mybox"><span>투찰 정보 전체 저장</span></a>
		<a href="#" class="btn27 btnGray27 bClose"><span>팝업 닫기</span></a>
	</div>
	<!--[Button end]-->
	
	<div class="clear"></div>

</div>
<script src="/resources/js/lib/jquery/jquery-1.11.2.min.js"></script>
<script type="text/javascript">
$(document).ready(function() {
	
	// 업체 메모 전체 적용 바인딩
	$('.btn_all_copy_memo').bind('click', function(e) {
		e.preventDefault();
		
		var memo = $('.mbMemo').val();
		$('input[name=mbMemo]').val(memo);
	});
	
	// 투찰 금액 자동 절삭 기능 바인딩
	$('.mbPrice').bind('blur', function(e) {
		
		var data = $(this).attr('asm-data');
		var cutConfigType = ASM.getParameter('cutConfigType', data);
		var len = 0;
		
		if (cutConfigType == 1) {
			len = 1;
		} else if (cutConfigType == 2) {
			len = 2;
		}
		
		if (len > 0) {
			var mbPrice = $(this).val();
			
			if (ASM.util.isNotEmpty(mbPrice)) {
				var tempPrice = mbPrice.substring(0, mbPrice.length - len);
				tempPrice = ASM.util.rightPad(tempPrice, mbPrice.length, '0');
				
				$(this).val(tempPrice);
			}
		}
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
	
	// 투찰금액 절삭 버튼 바인딩
	$('.btn_cut_mb_price').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var len = ASM.getParameter('len', data);
		
		$('.mbPrice').each(function(idx) {
			
			var mbPrice = $(this).val();
			
			if (ASM.util.isNotEmpty(mbPrice)) {
				var tempPrice = mbPrice.substring(0, mbPrice.length - len);
				tempPrice = ASM.util.rightPad(tempPrice, mbPrice.length, '0');
				
				$(this).val(tempPrice);
			}
			
		});
	});

	// 업체정보 툴팁 바인딩
	$('.tooltip_show_company_info').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'bottom',
	    content: 'Loading...',
	    functionBefore: function(origin, continueTooltip) {

	        // we'll make this function asynchronous and allow the tooltip to go ahead and show the loading notification while fetching our data
	        continueTooltip();
	        
	        // next, we want to check if our data has already been cached
	        if (origin.data('ajax') !== 'cached') {
	        	ASM.ajax.post('/admin/analysis/company/tooltip.do', {
	        		data : {
	        			companyType : 'new',
	        			mpNum : 5217
	        		},
	        		success : function(data) {
	                    // update our tooltip content with our returned data and cache it
	                    origin.tooltipster('content', data).data('ajax', 'cached');
	        		}
	        	});
	        }
	    }
	});
});
</script>