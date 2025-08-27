<%@page import="java.util.ArrayList"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="java.util.Calendar" %>
<%@ page import="org.apache.commons.lang.time.DateFormatUtils" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
	<style>
	.wrapper {
	  position: relative;
	  overflow: auto;
	  /*border: 1px solid black;
	  white-space: nowrap;*/
	}
	
	.sticky-col {
	  position: -webkit-sticky;
	  position: sticky;
	  background-color: white;
	}
	
	.first-col {
	  width: 150px;
	  min-width: 150px;
	  max-width: 150px;
	  left: 0px;
	}
	
	.second-col {
	  width: 100px;
	  min-width: 50px;
	  max-width: 50px;
	}
	</style>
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
				<div class="body_ico_title body_cont_title body_cont_line">세이버 매트릭스 (1순위)</div>
				<div class="body_cont_line2"></div>
				<!--[Title End]-->

				<form name="searchForm" id="searchForm" method="get" action="/admin/analysis/successbid/nakchalList3.do">
					<!--[Search area]-->
					<div class="search_box">
						<div>
							 <label for="searchSalesManagerIdx">기간검색:</label>
							 <select id="interval" name="interval">
							    <option value="1" <c:if test="${paramMap.interval eq '1'}">selected</c:if>>1개월</option>
								<option value="3" <c:if test="${paramMap.interval eq '3'}">selected</c:if>>3개월</option>
								<option value="6" <c:if test="${paramMap.interval eq '6'}">selected</c:if>>6개월</option>
								<option value="9" <c:if test="${paramMap.interval eq '9'}">selected</c:if>>9개월</option>
								<option value="12" <c:if test="${paramMap.interval eq '12'}">selected</c:if>>12개월</option>
								<option value="" <c:if test="${paramMap.interval eq ''}">selected</c:if>>사용자지정</option>
							</select>
							 시작월:
							 <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo}"/>
							 <span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
							~
							종료월:
							<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;cursor:pointer" value="${paramMap.endTimeInfo}" />
		                    <span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
		                    
		                    <label for="noticeOrgan">공고 기관 : </label>
							<select name="noticeOrgan">
							    <option value="" <c:if test="${paramMap.noticeOrgan eq ''}">selected</c:if>>전체</option>
							    <option value="1" <c:if test="${paramMap.noticeOrgan eq '1'}">selected</c:if>>조달청</option>
								<option value="2" <c:if test="${paramMap.noticeOrgan eq '2'}">selected</c:if>>행정안전부</option>
								<option value="3" <c:if test="${paramMap.noticeOrgan eq '3'}">selected</c:if>>한국전력공사</option>
								<option value="4" <c:if test="${paramMap.noticeOrgan eq '4'}">selected</c:if>>국방부</option>
								<option value="6" <c:if test="${paramMap.noticeOrgan eq '6'}">selected</c:if>>한국토지주택공사</option>
							</select>
							
							<label for="">면허 : </label>
							
							<webcmm:combo items="${licenseCodeList }" type="select" name="lname" selected="${paramMap.lname }" style="width: 150px;" />
							
							<label for="">지역 : </label>
							<webcmm:combo items="${local1List }" type="select" name="local1" id="local1" selected="${paramMap.local1 }" />
							
							<c:if test="${!empty local2List }">
								<webcmm:combo items="${local2List }" type="select" name="local2" id="local2" selected="${paramMap.local2 }" />
							</c:if>
							
		                    <label for="">관내: </label>
		                    <select name="localCode">
							    <option value="" <c:if test="${paramMap.localCode eq ''}">selected</c:if>>전체</option>
							    <option value="3" <c:if test="${paramMap.localCode eq '3'}">selected</c:if>>관내</option>
							</select>
		                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
		                    <span style="font-size:13px;font-weight: bold;vertical-align: middle;padding-left:5px;}"></span>
		                </div>
						
					</div>
					<!--[Search area end]-->
					
					<!--[Content area]-->
					<div class="cont_box">
	
						<!--[Table content area]-->
						<div class="table_box">
						    <c:if test="${paramMap.noticeOrgan eq '4'}">
						    <div class="fb fl" style="padding-left:10px;">
							[ 사정율 : 98 ~ 102 ]
							</div> 
							</c:if>
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
													
							<table class="table01" width="100%">
	
								<colgroup>
									<col width="10%"/>
									<c:if test="${paramMap.localCode eq '3'}"><col width="10%"/></c:if>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">면허명</th>
									    <c:if test="${paramMap.localCode eq '3'}"><th scope="col">관내명</th></c:if>
										<th scope="col">0.0</th>
										<th scope="col">건수</th>
										<th scope="col">0.00</th>
										<th scope="col">건수</th>
										<th scope="col">0.000</th>
										<th scope="col">건수</th>
										<th scope="col">0.0000</th>
										<th scope="col">건수</th>
										
									</tr>
								</thead>
								<tbody>
									<c:forEach var="mainList" items="${nakChalList}" varStatus="status">
										<tr>
											<td class="txt_pad">${mainList.license}</td>
											<c:if test="${paramMap.localCode eq '3'}"><td class="txt_pad">${mainList.localNm}</td></c:if>
											<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">
											    <c:forEach var="sublist" items="${fn:split(mainList.base1,'|')}" varStatus="status2">
													<p><fmt:formatNumber value="${sublist}" pattern=".0" /></p>
												</c:forEach>
												<c:if test="${!empty mainList.baseList1}">
													<div class="detail_tooltip" style="display:none;border:2px solid #0f79aa;padding:10px">
														<c:forEach var="sublist" items="${fn:split(mainList.baseList1,'|')}" varStatus="status2">
															<span style="display:inline-block; width:${status2.count%5==0 ? '50px':'100px'}">${sublist}</span>
															<c:if test="${status2.count%5 == 0}"><br/></c:if>
														</c:forEach>
													</div>
												</c:if>
											</td>
											<td class="txt_pad">${mainList.cnt1}</td>
											<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">
											    <c:forEach var="sublist" items="${fn:split(mainList.base2,'|')}" varStatus="status2">
													<p><fmt:formatNumber value="${sublist}" pattern=".00" /></p>
												</c:forEach>
												<c:if test="${!empty mainList.baseList2}">
													<div class="detail_tooltip" style="display:none;border:2px solid #0f79aa;padding:10px">
														<c:forEach var="sublist" items="${fn:split(mainList.baseList2,'|')}" varStatus="status2">
															<span style="display:inline-block; width:${status2.count%5==0 ? '50px':'100px'}">${sublist}</span>
															<c:if test="${status2.count%5 == 0}"><br/></c:if>
														</c:forEach>
													</div>
												</c:if>
											</td>
											<td class="txt_pad">${mainList.cnt2}</td>
											<td class="tooltip_show_detail txt_pad" style="cursor:pointer;">
											    <c:forEach var="sublist" items="${fn:split(mainList.base3,'|')}" varStatus="status2">
													<p><fmt:formatNumber value="${sublist}" pattern=".000" /></p>
												</c:forEach>
												<c:if test="${!empty mainList.baseList3}">
													<div class="detail_tooltip" style="display:none;border:2px solid #0f79aa;padding:10px">
														<c:forEach var="sublist" items="${fn:split(mainList.baseList3,'|')}" varStatus="status2">
															<span style="display:inline-block; width:${status2.count%5==0 ? '50px':'100px'}">${sublist}</span>
															<c:if test="${status2.count%5 == 0}"><br/></c:if>
														</c:forEach>
													</div>
												</c:if>
											</td>
											<td class="txt_pad">${mainList.cnt3}</td>
											<td class="txt_pad">
												<c:forEach var="sublist" items="${fn:split(mainList.base4,'|')}" varStatus="status2">
													<p><fmt:formatNumber value="${sublist}" pattern=".0000" /></p>
												</c:forEach>
												<%-- <c:if test="${!empty mainList.baseList4}">
													<div class="detail_tooltip" style="display:none;border:2px solid #0f79aa;padding:10px">
														<p style="padding-bottom:5px">* 평균값으로 산출된 사정률은 상세정보가 많을 수 있습니다.</p>
														<c:forEach var="sublist" items="${fn:split(mainList.baseList4,'|')}" varStatus="status2">
															<span style="display:inline-block; width:${status2.count%5==0 ? '50px':'100px'}">${sublist}</span>
															<c:if test="${status2.count%5 == 0}"><br/></c:if>
														</c:forEach>
													</div>
												</c:if> --%>
											</td>
											<td class="txt_pad">${mainList.cnt4}</td>
										</tr>
									</c:forEach>
									<c:if test="${empty nakChalList}">
										<tr>
											<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
							</div>
							<c:if test="${paramMap.noticeOrgan eq '4'}">
							<div class="fb fl" style="padding-left:10px;">
							[ 사정율 : 98 ~ 100 ]
							</div>
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<table class="table01" width="100%">
								<colgroup>
									<col width="10%"/>
									<c:if test="${paramMap.localCode eq '3'}"><col width="10%"/></c:if>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">면허명</th>
									    <c:if test="${paramMap.localCode eq '3'}"><th scope="col">관내명</th></c:if>
										<th scope="col">0.0</th>
										<th scope="col">건수</th>
										<th scope="col">0.00</th>
										<th scope="col">건수</th>
										<th scope="col">0.000</th>
										<th scope="col">건수</th>
										<th scope="col">0.0000</th>
										<th scope="col">건수</th>
										
									</tr>
								</thead>
								<tbody>
									<c:forEach var="mainList" items="${nakChalList2}" varStatus="status">
										<tr>
											<td class="txt_pad">${mainList.license}</td>
											<c:if test="${paramMap.localCode eq '3'}"><td class="txt_pad">${mainList.localNm}</td></c:if>
											<td class="txt_pad">${mainList.base1}</td>
											<td class="txt_pad">${mainList.cnt1}</td>
											<td class="txt_pad"><fmt:formatNumber value="${mainList.base2}" pattern=".00" /></td>
											<td class="txt_pad">${mainList.cnt2}</td>
											<td class="txt_pad"><fmt:formatNumber value="${mainList.base3}" pattern=".000" /></td>
											<td class="txt_pad">${mainList.cnt3}</td>
											<td class="txt_pad"><fmt:formatNumber value="${mainList.base4}" pattern=".0000" /></td>
											<td class="txt_pad">${mainList.cnt4}</td>
										</tr>
									</c:forEach>
									<c:if test="${empty nakChalList2}">
										<tr>
											<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
							</div>
							
							<div class="fb fl" style="padding-left:10px;">
							[ 사정율 : 기타 ]
							</div>
							<div class="fr" style="margin-bottom:10px; padding-right:10px;">
							<table class="table01" width="100%">
								<colgroup>
									<col width="10%"/>
									<c:if test="${paramMap.localCode eq '3'}"><col width="10%"/></c:if>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
									<col width="5%"/>
								</colgroup>
	
								<caption>
									목록
								</caption>
	
								<thead>
									<tr>
									    <th scope="col">면허명</th>
									    <c:if test="${paramMap.localCode eq '3'}"><th scope="col">관내명</th></c:if>
										<th scope="col">0.0</th>
										<th scope="col">건수</th>
										<th scope="col">0.00</th>
										<th scope="col">건수</th>
										<th scope="col">0.000</th>
										<th scope="col">건수</th>
										<th scope="col">0.0000</th>
										<th scope="col">건수</th>
										
									</tr>
								</thead>
								<tbody>
									<c:forEach var="mainList" items="${nakChalList3}" varStatus="status">
										<tr>
											<td class="txt_pad">${mainList.license}</td>
											<c:if test="${paramMap.localCode eq '3'}"><td class="txt_pad">${mainList.localNm}</td></c:if>
											<td class="txt_pad">${mainList.base1}</td>
											<td class="txt_pad">${mainList.cnt1}</td>
											<td class="txt_pad"><fmt:formatNumber value="${mainList.base2}" pattern=".00" /></td>
											<td class="txt_pad">${mainList.cnt2}</td>
											<td class="txt_pad"><fmt:formatNumber value="${mainList.base3}" pattern=".000" /></td>
											<td class="txt_pad">${mainList.cnt3}</td>
											<td class="txt_pad"><fmt:formatNumber value="${mainList.base4}" pattern=".0000" /></td>
											<td class="txt_pad">${mainList.cnt4}</td>
										</tr>
									</c:forEach>
									<c:if test="${empty nakChalList3}">
										<tr>
											<td class="txt_pad" colspan="9">데이터가 없습니다.</td>
										</tr>
									</c:if>
								</tbody>
							</table>
							</div>
							</c:if>
						</div>
						<!--[Table content area end]-->
	
	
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


<style>
.detail_tooltip { background-color:#fff; display:none;}
</style>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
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
	
    // 검색 기간 변경 바인딩
	$('#startTimeInfo,#interval').bind('change', function(e) {
		
		var value = $('#interval').val();
		var seperator = '-';

		var startDateStr = '';
		var endDateStr = $('#endTimeInfo').val();
		
		if (value != '') {
			var startDate = new Date(endDateStr);
			startDate.setMonth(startDate.getMonth() - value);
			
			startDateStr += startDate.getFullYear();
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getMonth() + 1, 2, '0');
			startDateStr += seperator;
			startDateStr += ASM.util.leftPad(startDate.getDate(), 2, '0');
		}

		$('#startTimeInfo').val(startDateStr);
		
	});
	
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
		ASM.ajax.get('/common/code/local/sigungu2.json', {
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
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').submit();
	});
	
	// 건수 툴팁 바인딩
	$('.tooltip_show_detail').tooltipster({
		theme: 'tooltipster-noir',
		contentAsHTML: true,
		position : 'bottom',
	    functionBefore: function(origin, continueTooltip) {

			var data = origin.find('.detail_tooltip').clone().show().wrapAll("<div/>").parent().html();
			
			console.log('--------');
			console.log(data);
			
			origin.tooltipster('content', data);
	        continueTooltip();
	    }
	});
});
</script>

</body>
</html>