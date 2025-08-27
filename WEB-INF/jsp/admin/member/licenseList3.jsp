<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 세이버매트릭스>영업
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
			
			<!--[Search area]-->
			<form name="searchForm" id="searchForm" method="post" action="/admin/member/licenseList3.do">
			<div class="search_box">
				<div>
					<label for="">영업 담당자 : </label>
					<webcmm:combo items="${businessManagerList}" type="select" name="businessManagerIdx" selected="${paramMap.businessManagerIdx }" />
					<label for="searchLocal1">지역:</label>
	                <select name="searchLocal1" id="searchLocal1" onchange="fnGoPage(1);">
	                     <option value="" label="-전체-" />
	                     <c:forEach var="local1" items="${local1List}" varStatus="status">
	                         <option value="${local1.local1}" label="${local1.local1}" <c:if test="${local1.local1 == paramMap.searchLocal1}"> selected</c:if> />
	                     </c:forEach>
	                 </select>
	                 <label for="searchSalesManagerIdx">기간검색:</label>
					 <select id="interval" name="interval">
						<option value="3" <c:if test="${paramMap.interval eq '3'}">selected</c:if>>3개월</option>
						<option value="6" <c:if test="${paramMap.interval eq '6'}">selected</c:if>>6개월</option>
						<option value="9" <c:if test="${paramMap.interval eq '9'}">selected</c:if>>9개월</option>
						<option value="12" <c:if test="${paramMap.interval eq '12'}">selected</c:if>>12개월</option>
					</select>
					 시작월:
					 <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${paramMap.startTimeInfo }" readonly/>
					~
					종료월:
					<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;cursor:pointer" value="${paramMap.endTimeInfo }" />
                    <span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>	
                </div>    
                
			</div>
			</form>
			<!--[Search area]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
			    <!--[Tab]-->
				<div class="tab_analysis_result_type tabs_box">
					<ul class="tab_s tab_s02">
						<li id="tab1"><a href="javascript:goList('t1')"><span>전체 영업 현황</span></a></li>
						<li id="tab2"><a href="javascript:goList('t2')"><span id="t2Name">(담당자)</span><span> 상세 현황</span></a></li>
					</ul>
				</div>
				<!--[Tab end]-->
				<div class="clear"></div>
				
				<div class="fr" style="margin-bottom:10px; padding-right:10px;display:none" id="t1">
					<table class="table01" width="100%">
						<colgroup>
							<col width="5%"/>
							<c:forEach var="list" items="${businessManagerList}" varStatus="status">
							<col width="5%"/>							
							</c:forEach>
						</colgroup>

						<caption>목록</caption>

						<thead>
							<tr>
							    <th scope="col" rowspan="2">면허</th>
							    <c:forEach var="list" items="${businessManagerList}" varStatus="status">
								<th scope="col" colspan="2">${list.name}</th>							
								</c:forEach>
							</tr>
							<tr>
							    <c:forEach var="list" items="${businessManagerList}" varStatus="status">
							    <th scope="col">진행 업체수</th>
							    <th scope="col">정지 업체수</th>
							    </c:forEach>
							</tr>
							<tr>
								<th scope="col">합계</th>
								<c:set var="ProgTopAll" value="0"/>
								<c:set var="StopTopAll" value="0"/>
								<c:forEach var="sublist" items="${resultTopSum}" varStatus="status">
									<c:if test="${sublist.mpStat eq 'Prog'}"><c:set var="ProgTopAll" value="${ProgTopAll+sublist.mbCount}"/></c:if>
									<c:if test="${sublist.mpStat eq 'Stop'}"><c:set var="StopTopAll" value="${StopTopAll+sublist.mbCount}"/></c:if>
								</c:forEach>
									
								<c:forEach var="manlist" items="${businessManagerList}" varStatus="status">
									<c:set var="ProgTopSum" value="0"/>
									<c:set var="StopTopSum" value="0"/>
									<c:forEach var="sublist" items="${resultTopSum}" varStatus="status">
										<c:if test="${manlist.name eq sublist.salesNm and sublist.mpStat eq 'Prog'}"><c:set var="ProgTopSum" value="${sublist.mbCount}"/></c:if>
										<c:if test="${manlist.name eq sublist.salesNm and sublist.mpStat eq 'Stop'}"><c:set var="StopTopSum" value="${sublist.mbCount}"/></c:if>
									</c:forEach>
								<c:if test="${manlist.name eq '전체'}">
								<th scope="col" style="color:blue;">${ProgTopAll}</th>
								<th scope="col" style="color:red;">${StopTopAll}</th>
								</c:if>
								<c:if test="${manlist.name ne '전체'}">
								<th scope="col" style="color:blue;">${ProgTopSum}</th>
								<th scope="col" style="color:red;">${StopTopSum}</th>
								</c:if>
								</c:forEach>
							</tr>
						</thead>

						<tbody>
						    <c:forEach var="list" items="${categoryList}" varStatus="status">
								<tr>
									<td class="txt_pad" style="border-right: #D5D5D5 solid 1px;">${list.name}</td><%--면허명 --%>
									<!-- 합계 -->
									<c:set var="ProgSum" value="0"/>
									<c:set var="StopSum" value="0"/>
									<c:forEach var="manlist" items="${businessManagerList}" varStatus="status">
										<c:forEach var="subList" items="${resultTop}">
										 	<c:if test="${list.name eq fn:split(subList.category, ',')[0]}">
											 	<c:forEach items="${fn:split(subList.mbStat, '^')}" var="item" varStatus="itemcount">
												    <c:if test="${item eq 'Prog'}"><c:set var="ProgSum" value="${ProgSum+fn:split(subList.mbCount, '^')[itemcount.index]}"/></c:if>
												    <c:if test="${item eq 'Stop'}"><c:set var="StopSum" value="${StopSum+fn:split(subList.mbCount, '^')[itemcount.index]}"/></c:if>
												</c:forEach>
												
										 	</c:if>
										</c:forEach>
									<c:if test="${manlist.name eq '전체'}">	
									<td class="txt_pad"><a href="#" style="color:blue;" class="search_detail" asm-data="category=${list.name}&mp_stat=Prog">${ProgSum}</a></td>
							        <td class="txt_pad" style="border-right: #D5D5D5 solid 1px;"><a href="#" style="color:red;" class="search_detail" asm-data="category=${list.name}&mp_stat=Stop">${StopSum}</a></td>	
							        </c:if>
									</c:forEach>
									
									<!--// 합계 -->
									
									<!-- 영업자전체 -->
									<c:forEach var="manlist" items="${businessManagerList}" varStatus="status">
										<c:if test="${manlist.name ne '전체'}">
										    <c:set var="Prog" value=""/>
										    <c:set var="Stop" value=""/>
										    <c:set var="idx" value=""/>
											<c:forEach var="subList" items="${resultTop}">
											 	<c:if test="${manlist.name eq  subList.salesNm and list.name eq fn:split(subList.category, ',')[0]}">
											 	    <c:set var="idx" value="${subList.mpBidinManagerIdx}"/>
												 	<c:forEach items="${fn:split(subList.mbStat, '^')}" var="item" varStatus="itemcount">
													    <c:if test="${item eq 'Prog'}"><c:set var="Prog" value="${fn:split(subList.mbCount, '^')[itemcount.index]}"/></c:if>
													    <c:if test="${item eq 'Stop'}"><c:set var="Stop" value="${fn:split(subList.mbCount, '^')[itemcount.index]}"/></c:if>
													</c:forEach>
											 	</c:if>
											</c:forEach>
											<td class="txt_pad"><a href="#" style="color:blue;" class="search_detail" asm-data="category=${list.name}&mp_stat=Prog&idx=${idx}">${Prog}</a></td>
									        <td class="txt_pad" style="border-right: #D5D5D5 solid 1px;"><a href="#" style="color:red;" class="search_detail" asm-data="category=${list.name}&mp_stat=Stop&idx=${idx}">${Stop}</a></td>	
								        </c:if>
									</c:forEach>
									<!--// 영업자전체 -->
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
				
				<!-- 상세현황 -->
				<div class="fr" style="margin-bottom:10px; padding-right:10px;display:none" id="t2">
					<table class="table01" width="100%">
						<colgroup>
							<col width="5%"/>
							<c:forEach var="list" items="${local1List}" varStatus="status">
							<c:if test="${list.local1 ne '전국'}">
							<col width="3%"/>						
							</c:if>	
							</c:forEach>
						</colgroup>

						<caption>목록</caption>

						<thead>
							<tr>
							    <th scope="col" rowspan="2">면허</th>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
							    <c:if test="${local1.local1 ne '전국'}">
								<th scope="col" colspan="2">${local1.local1}</th>
								</c:if>							
								</c:forEach>
							</tr>
							<tr>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
							    <c:if test="${local1.local1 ne '전국'}">
							    <th scope="col">진행 업체</th>
							    <th scope="col">정지 업체</th>
							    </c:if>
							    </c:forEach>
							</tr>
							<tr>
							    <th scope="col">합계</th>
							    <c:forEach var="local1" items="${local1List}" varStatus="status">
							        <c:set var="ProgSum" value="0"/>
								    <c:set var="StopSum" value="0"/>
							    	<c:forEach var="sublist" items="${resultListTopSum}" varStatus="status">
										<c:if test="${local1.local1 eq sublist.sido and sublist.mpStat eq 'Prog'}"><c:set var="ProgSum" value="${ProgSum+sublist.mbCount}"/></c:if>
										<c:if test="${local1.local1 eq sublist.sido and sublist.mpStat eq 'Stop'}"><c:set var="StopSum" value="${StopSum+sublist.mbCount}"/></c:if>
									</c:forEach>
									
								    <c:if test="${local1.local1 ne '전국'}">
								    <th scope="col" style="color:blue;">${ProgSum}</th>
								    <th scope="col" style="color:red;">${StopSum}</th>
								    </c:if>
							    </c:forEach>
							</tr>
						</thead>
						<tbody>
						    <c:forEach var="list" items="${categoryList}" varStatus="status">
								<tr>
									<c:if test="${local1.local1 ne '전국'}">
									<td class="txt_pad" style="border-right: #D5D5D5 solid 1px;">${list.name}</td><%--면허명 --%>
									</c:if>
									<!-- 합계 -->
									<!-- 영업자 -->
									<c:forEach var="local1" items="${local1List}" varStatus="status">
										<c:if test="${local1.local1 ne '전국'}">
										    <c:set var="mpMonth" value=""/>
										    <c:set var="Prog" value=""/>
										    <c:set var="Stop" value=""/>
											<c:forEach var="subList" items="${resultListTop}">
											 	<c:set var="idx" value="${subList.mpBidinManagerIdx}"/>
											 	<c:if test="${local1.local1 eq subList.sido and list.name eq fn:split(subList.category, ',')[0]}">
												 	<c:forEach items="${fn:split(subList.mbStat, '^')}" var="item" varStatus="itemcount">
													    <c:if test="${item eq 'Prog'}"><c:set var="Prog" value="${fn:split(subList.mbCount, '^')[itemcount.index]}"/></c:if>
													    <c:if test="${item eq 'Stop'}"><c:set var="Stop" value="${fn:split(subList.mbCount, '^')[itemcount.index]}"/></c:if>
													</c:forEach>
											 	</c:if>
											</c:forEach>
											<td class="txt_pad" <c:if test="${Prog ne ''}">style="background-color:#f5f5dc;"</c:if>>
											<c:if test="${Prog ne ''}"><a href="#" style="color:blue;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Prog&idx=${paramMap.businessManagerIdx}">${Prog}</a></c:if>
											</td>
									        <td class="txt_pad tooltip_show_detail" style="border-right: #D5D5D5 solid 1px;<c:if test="${Stop ne ''}">background-color:#f5f5dc;</c:if>">
									        <c:if test="${Stop ne ''}"><a href="#" style="color:red;" class="search_detail" asm-data="category=${list.name}&sido=${local1.local1}&mp_stat=Stop&idx=${paramMap.businessManagerIdx}">${Stop}</a></c:if>
									        </td>	
								        </c:if>
									</c:forEach>
									<!--// 영업자 -->
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
				<!-- //상세현황 -->
						
     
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
<script src="/resources/js/jquery.mtz.monthpicker.js" type="text/javascript"></script> 
<script type="text/javascript">
$(document).ready( function() {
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
    
	goList('t1');
	
	// 검색 버튼 바인딩
	$('#search_btn').bind('click', function(e) {
		e.preventDefault();
		$('#searchForm').submit();
	});
	
	// 면허별 상세 회원목록
	$('.search_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var category = ASM.getParameter('category', data);
		var sido = ASM.getParameter('sido', data);
		var mp_stat = ASM.getParameter('mp_stat', data);
		var idx = ASM.getParameter('idx', data);
		
		var startTimeInfo = '${paramMap.startTimeInfo}';
		var endTimeInfo = '${paramMap.endTimeInfo}';
		ASM.ajax.layer({
			url : '/admin/member/license/detail2.do',
			data : {
				category : category , sido:sido, mp_stat:mp_stat, idx : idx, startTimeInfo:startTimeInfo, endTimeInfo:endTimeInfo
			}
		});
	});
	
});

function fnGoPage() {
	$('#searchForm').submit();
}

//탭목록
function goList(index){
	$('#tab1').removeClass();
	$('#tab2').removeClass();
	$('#t1').hide();
	$('#t2').hide();
	
	if(index=='t1'){
		$('#tab1').attr("class","current first");
		$('#t1').show();
	}else if(index=='t2'){
		$('#t2Name').text('('+$('select[name=businessManagerIdx] option:selected').text()+' 담당자)');
		$('#tab2').attr("class","current");
		$('#t2').show();
	}
}
</script>

</body>
</html>
