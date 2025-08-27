<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout02">
	
	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle print_target">
		<div class="sub_visual">
        	<div>
                <p class="tit">나의입찰실</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;나의입찰실&nbsp;&nbsp;>&nbsp;&nbsp;낙찰현황</p>
            </div>
        </div>

		<div class="content_box">
			<table width="100%">

				<tbody>
					<tr>
						<td class="Sub_body012" valign="top">
							<!-- 탭영역 -->
							<jsp:include page="./include/myBidTab.jsp" >
								<jsp:param name="tabType" value="nakchal" />
							</jsp:include>

							<!--[검색정보 안내]-->
							<div class="div_margin14">

								<div class="content_ico_div3 div_margin10 tb_left">
									총낙찰 수 :<fmt:formatNumber value="${fn:length(bidList)}" pattern="###,###,###,##0"/>건, 총 낙찰 금액 : <fmt:formatNumber value="${paramMap.bidTotalPrice}" pattern="###,###,###,##0"/>
								</div>

							</div>
							<!--[검색정보 안내 end]-->

							<!--[조건검색]-->
							<!--[조건검색 end]-->
					
							<!--[검색목록]-->
							<table width="100%" class="table010 tb_10">
								<caption>목록</caption>

								<colgroup>
									<col style="width:5%;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:auto;"/>
									<col style="width:10%;"/>
									<col style="width:10%;"/>
								</colgroup>

								<thead>
									<tr>
										<th scope="col">번호</th>
										<th scope="col">낙찰일</th>
										<th scope="col">공고번호</th>
										<th scope="col">공고명</th>
										<th scope="col">면허</th>
										<th scope="col">지역</th>
										<th scope="col">낙찰가</th>
									</tr>
								</thead>

								<tbody>
									<c:forEach var="bid" items="${bidList}" varStatus="status">
										<tr>
											<td>${status.count }</td>
											<td>${bid.nakchalDate}</td>
											<td>${bid.noticeNumber}</td>
											<td class="txt_l">${bid.noticeName}</td>
											<td>${bid.license}</td>
											<td>${bid.local}</td>
											<td><fmt:formatNumber value="${bid.nakchalPrice}" pattern="#,###" /></td>
										</tr>
									</c:forEach>
									<c:if test="${empty bidList}">
										<td colspan="7">낙찰결과가 없습니다.</td>
									</c:if>
								</tbody>

							</table>
							<!--[검색목록 end]-->
							</form>

							<!--[검색영역]-->

						</td>
					</tr>
				</tbody>

			</table>
		</div>

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<!-- 프린트영역 -->
<div id="print_area"></div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 시작 달력 설정
	ASM.comp.calendar('#startTimeInfo', {
		showOn : 'focus'
	});

	// 종료 달력 설정
	ASM.comp.calendar('#endTimeInfo', {
		showOn : 'focus'
	});
	
	// 시작 날짜 버튼 바인딩
	$('.btn_open_start_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').focus();
	});
	
	// 종료 날짜 버튼 바인딩
	$('.btn_open_end_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#endTimeInfo').focus();
	});
	
	// 기간 초기화 버튼 바인딩
	$('.btn_init_calendar').bind('click', function(e) {
		e.preventDefault();
		$('#startTimeInfo').val('');
		$('#endTimeInfo').val('');
	});
	
	//엑셀,인쇄 전체선택
	$('input[name="chk_all"]').bind('click', function() {
		if($('input[name="chk_all"]:checked').val() == 'Y'){
			$('input[name="chkReload"]').prop("checked",true);
		}else{
			$('input[name="chkReload"]').prop("checked",false);
		}
	});
	
	// 검색 기간 변경 바인딩
	$('#searchTime').bind('change', function(e) {
		var value = $(this).val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = '';
		if (value != '') {
			
			var endDate = new Date();
			var startDate = new Date();
			
			if (value == '1w') {
				startDate.setDate(startDate.getDate() - 7);
			} else if (value.indexOf('m') > -1) {
				var prev = Number(value.replace('m', ''));
				startDate.setMonth(startDate.getMonth() - prev);
			}
			
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getDate(), 2, '0');
			
			endDateStr += endDate.getFullYear();
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getMonth() + 1, 2, '0');
			endDateStr += seperator;
			endDateStr += ASM.util.leftPad(endDate.getDate(), 2, '0');

		}

		$('#startTimeInfo').val(startDateStr);
		$('#endTimeInfo').val(endDateStr);
		
	});
	
	// 지역 조회 셀렉트 박스 변경 바인딩
	$('#local1').bind('change', function(e) {
		
		var value = $(this).val();
		
		if (value != '') {
			
			ASM.ajax.get('/common/code/local/sigungu.json', {
				enableMessage : false,
				data : {
					sido : value
				},
				success : function(data, processResult) {
					console.log(data);
				}
			});
			
		} else {
			
		}
		
	});
	
	// 검색 버튼 바인딩
	$('.btn_go_search').bind('click', function(e) {
		goSuccessBidList(1);
	});
	
	// 검색 키워드 바인딩
	$('input[name=searchKeyword]').bind('keydown', function(e) {
		if (e.keyCode == 13) {
			goSuccessBidList(1);
		}
	});
	
	// 엑셀 다운로드 버튼 바인딩
	$('.btn_excel_download').bind('click', function(e) {
		e.preventDefault();
		
		if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};

		$('#excelYn').val('Y');
		$('#searchForm').submit();
	});
	
	// 인쇄 버튼 바인딩
	$('.btn_page_print').bind('click', function(e) {
		e.preventDefault();
		
		if($("input[name='chkReload']:checked" ).length==0){
			alert("1개 이상 선택해주세요.");
			return;
		};
		
		//ASM.print('.print_target');
		$('#printYn').val('Y');
		ASM.ajax.post('/mybox/result.do', {
			formSelector : '#searchForm',
			success : function(data, processResult) {
				$('#print_area').html(data);
				
				var $printContainer = $('<div/>');
				$printContainer.append($("#print_area").find('.print_target').clone().wrapAll("<div/>").parent().html());
				
				// body 영역을 숨기고 복사 영역 등록
				$('body > *').hide();
				$('body').append($printContainer);
			
                window.print();
			
				// 복사할 영역 삭제 후 body 영역을 노출
				$printContainer.remove();
				$('body > *').show();
				$("#print_area").hide();
			}
		});
	});
	
	// 개수 셀렉트박스 변경 바인딩
	$('#recordCountPerPage').bind('change', function(e) {
		goSuccessBidList(1);
	});
});

function goSuccessBidList(pageIndex) {
	$('#pageIndex').val(pageIndex);
	$('#printYn').val('N');
	$('#excelYn').val('N');
	
	$('#searchForm').submit();
}
</script>

</body>
</html>