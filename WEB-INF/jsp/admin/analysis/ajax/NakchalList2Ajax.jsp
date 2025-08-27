<%@page import="java.util.ArrayList"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="java.util.Calendar" %>
<%@ page import="org.apache.commons.lang.time.DateFormatUtils" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
    <!-- 참여업체 -->
    <table class="table01">
      <thead>
        <tr>
		    <th class="sticky-col first-col" width="250px" rowspan="3">면허</th>
		    <th scope="col" colspan="12">
				${paramMap.searchYear}년
			</th>
		    <c:forEach var="list" items="${monList}" varStatus="status">
			<th scope="col" colspan="12">
				${list}월
			</th>
			</c:forEach>
		</tr>
		<tr>
		    <c:forEach begin="1" end="${paramMap.interval+2}">
		    <th colspan="3">10개</th>
		    <th colspan="3">50개</th>
			<th colspan="3">100개</th>
			<th colspan="3">200개</th>
		    </c:forEach>
		</tr>
		<tr>
			<c:forEach begin="1" end="${paramMap.interval+2}">
			<th style="white-space:nowrap;">낙찰수</th>
			<th style="white-space:nowrap;">공고수</th>
			<th style="white-space:nowrap;">비율(%)</th>
			<th style="white-space:nowrap;">낙찰수</th>
			<th style="white-space:nowrap;">공고수</th>
			<th style="white-space:nowrap;">비율(%)</th>
			<th style="white-space:nowrap;">낙찰수</th>
			<th style="white-space:nowrap;">공고수</th>
			<th style="white-space:nowrap;">비율(%)</th>
			<th style="white-space:nowrap;">낙찰수</th>
			<th style="white-space:nowrap;">공고수</th>
			<th style="white-space:nowrap;">비율(%)</th>
			</c:forEach>
		</tr>
      </thead>
      <tbody>
        <c:forEach var="liList" items="${nakChalLIListY}" varStatus="status">
			<tr>
				<td class="sticky-col first-col txt_pad txt_l">${liList.license}</td>
				<c:set var="subList" value=""/>
				<c:set var="col10_1" value="0"/>
				<c:set var="col10_2" value="0"/>
				<c:set var="col10_3" value="0"/>
				<c:set var="col50_1" value="0"/>
				<c:set var="col50_2" value="0"/>
				<c:set var="col50_3" value="0"/>
			    <c:set var="col100_1" value="0"/>
			    <c:set var="col100_2" value="0"/>
			    <c:set var="col100_3" value="0"/>
			    <c:set var="col200_1" value="0"/>
			    <c:set var="col200_2" value="0"/>
			    <c:set var="col200_3" value="0"/>
			    <c:set var="rowNm" value=""/>
			    <!-- 합계 -->
			    <c:forEach var="liListMonth" items="${nakChalJoinListS}" varStatus="status">
				    <c:if test="${liList.license eq liListMonth.licenseStr}">
				    <c:set var="scntAll" value="${fn:split(liListMonth.scntAll, '|')}" />  
				    <c:set var="sjoinCntAll" value="${fn:split(liListMonth.sjoinCntAll, '|')}" />  
				    <c:set var="rateAll" value="${fn:split(liListMonth.rateAll, '|')}" />  
				    <c:forTokens var="keyStrAll" items="${liListMonth.keyStrAll}" delims="|" varStatus="status">
				    	<c:if test="${keyStrAll eq '10'}">
				    		<c:set var="col10_1" value="${scntAll[status.index]}"/>
							<c:set var="col10_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col10_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    	<c:if test="${keyStrAll eq '50'}">
				    		<c:set var="col50_1" value="${scntAll[status.index]}"/>
							<c:set var="col50_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col50_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    	<c:if test="${keyStrAll eq '100'}">
				    		<c:set var="col100_1" value="${scntAll[status.index]}"/>
							<c:set var="col100_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col100_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    	<c:if test="${keyStrAll eq '200'}">
				    		<c:set var="col200_1" value="${scntAll[status.index]}"/>
							<c:set var="col200_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col200_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    </c:forTokens>
				    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/> 
				    <c:set var="rowNm" value="${liListMonth.licenseStr}"/>
				    </c:if>
				 </c:forEach>
				<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${col10_1>0}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${paramMap.searchYear}년-${liList.license}">${col10_1}
				<c:if test="${rowNm eq liList.license}">
					<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
						<thead>
        					<tr>
        						<th colspan="10" style="text-align:left">${paramMap.searchYear}년-${liList.license}</th>
        					</tr>
        					<tr>
								<th rowspan="2">분석방법</th>
								<th rowspan="2">지역</th>
								<th colspan="4">낙찰건수</th>
								<th colspan="4">낙찰금액</th>
							</tr>
							<tr>
								<th style="white-space:nowrap;">전체</th>
								<th style="white-space:nowrap;">5억 미만</th>
								<th style="white-space:nowrap;">5억-10억</th>
								<th style="white-space:nowrap;">10억이상</th>
								<th style="white-space:nowrap;">전체</th>
								<th style="white-space:nowrap;">5억 미만</th>
								<th style="white-space:nowrap;">5억-10억</th>
								<th style="white-space:nowrap;">10억이상</th>
							</tr>
        				</thead>
						<tbody>
							<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
								<tr>
									<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
									<td style="white-space:nowrap;" class="txt_pad">${sublist.local}</td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
									<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</c:if>
				</td>
				<td style="white-space:nowrap;text-align:right" class="txt_pad">${col10_2}</td>
				<td style="white-space:nowrap;text-align:right" class="txt_pad">${col10_3}</td>
				<td style="white-space:nowrap;text-align:right;<c:if test='${col50_1>0}'>background:#FFD9FA;</c:if>">${col50_1}</td>
				<td style="white-space:nowrap;text-align:right">${col50_2}</td>
				<td style="white-space:nowrap;text-align:right;">${col50_3}</td>
				<td style="white-space:nowrap;text-align:right;<c:if test='${col100_1>0}'>background:#FFD9FA;</c:if>">${col100_1}</td>
				<td style="white-space:nowrap;text-align:right">${col100_2}</td>
				<td style="white-space:nowrap;text-align:right;">${col100_3}</td>
				<td style="white-space:nowrap;text-align:right;<c:if test='${col200_1>0}'>background:#FFD9FA;</c:if>">${col200_1}</td>
				<td style="white-space:nowrap;text-align:right">${col200_2}</td>
				<td style="white-space:nowrap;text-align:right">${col200_3}</td>
			    <!-- //합계 -->
				    
				<c:forEach var="list" items="${monList}" varStatus="listStatus">
				    <c:set var="subList" value=""/>
				    <c:set var="col10_1" value="0"/>
				    <c:set var="col10_2" value="0"/>
				    <c:set var="col10_3" value="0"/>
				    <c:set var="col50_1" value="0"/>
				    <c:set var="col50_2" value="0"/>
				    <c:set var="col50_3" value="0"/>
				    <c:set var="col100_1" value="0"/>
				    <c:set var="col100_2" value="0"/>
				    <c:set var="col100_3" value="0"/>
				    <c:set var="col200_1" value="0"/>
				    <c:set var="col200_2" value="0"/>
				    <c:set var="col200_3" value="0"/>
				    <c:set var="rowNm" value=""/>
				    <c:forEach var="liListMonth" items="${nakChalJoinList}" varStatus="status">
				    <c:if test="${(liListMonth.ym eq list) and (liList.license eq liListMonth.licenseStr)}">
				    <c:set var="scntAll" value="${fn:split(liListMonth.scntAll, '|')}" />  
				    <c:set var="sjoinCntAll" value="${fn:split(liListMonth.sjoinCntAll, '|')}" />  
				    <c:set var="rateAll" value="${fn:split(liListMonth.rateAll, '|')}" />  
				    <c:forTokens var="keyStrAll" items="${liListMonth.keyStrAll}" delims="|" varStatus="status">
				    	<c:if test="${keyStrAll eq '10'}">
				    		<c:set var="col10_1" value="${scntAll[status.index]}"/>
							<c:set var="col10_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col10_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    	<c:if test="${keyStrAll eq '50'}">
				    		<c:set var="col50_1" value="${scntAll[status.index]}"/>
							<c:set var="col50_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col50_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    	<c:if test="${keyStrAll eq '100'}">
				    		<c:set var="col100_1" value="${scntAll[status.index]}"/>
							<c:set var="col100_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col100_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    	<c:if test="${keyStrAll eq '200'}">
				    		<c:set var="col200_1" value="${scntAll[status.index]}"/>
							<c:set var="col200_2" value="${sjoinCntAll[status.index]}"/>
							<c:set var="col200_3" value="${rateAll[status.index]}"/>
				    	</c:if>
				    </c:forTokens>
				    
				    <c:set var="subList" value="${liListMonth.getNakChalCaseAll}"/>
				    <c:set var="rowNm" value="${liListMonth.licenseStr}"/>
				    </c:if>
				    </c:forEach>
					<td style="white-space:nowrap;text-align:right;border-left: #D5D5D5 solid 1px;cursor:pointer;<c:if test='${col10_1>0}'>background:#FFD9FA;</c:if>" class="tooltip_show_detail txt_pad" title="${list}월-${liList.license}">${col10_1}
					<c:if test="${rowNm eq liList.license}">
						<table class="table01 detail_tooltip" style="border:2px solid #0f79aa">
							<thead>
	        					<tr>
	        						<th colspan="10" style="text-align:left">${list}월-${liList.license}</th>
	        					</tr>
	        					<tr>
									<th rowspan="2">분석방법</th>
									<th rowspan="2">지역</th>
									<th colspan="4">낙찰건수</th>
									<th colspan="4">낙찰금액</th>
								</tr>
								<tr>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
									<th style="white-space:nowrap;">전체</th>
									<th style="white-space:nowrap;">5억 미만</th>
									<th style="white-space:nowrap;">5억-10억</th>
									<th style="white-space:nowrap;">10억이상</th>
								</tr>
	        				</thead>
							<tbody>
								<c:forEach var="sublist" items="${subList}" varStatus="companyStatus">
									<tr>
										<td style="white-space:nowrap;" class="txt_pad">${sublist.caseStr}</td>
										<td style="white-space:nowrap;" class="txt_pad">${sublist.local}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt1}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt2}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad">${sublist.scnt3}</td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice1}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice2}" pattern="#,###"/></td>
										<td style="white-space:nowrap;text-align:right" class="txt_pad"><fmt:formatNumber value="${sublist.sprice3}" pattern="#,###"/></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</c:if>
					</td>
					<td style="white-space:nowrap;text-align:right" class="txt_pad">${col10_2}</td>
					<td style="white-space:nowrap;text-align:right" class="txt_pad">${col10_3}</td>
					<td style="white-space:nowrap;text-align:right;<c:if test='${col50_1>0}'>background:#FFD9FA;</c:if>">${col50_1}</td>
					<td style="white-space:nowrap;text-align:right">${col50_2}</td>
					<td style="white-space:nowrap;text-align:right">${col50_3}</td>
					<td style="white-space:nowrap;text-align:right;<c:if test='${col100_1>0}'>background:#FFD9FA;</c:if>">${col100_1}</td>
					<td style="white-space:nowrap;text-align:right">${col100_2}</td>
					<td style="white-space:nowrap;text-align:right">${col100_3}</td>
					<td style="white-space:nowrap;text-align:right;<c:if test='${col200_1>0}'>background:#FFD9FA;</c:if>">${col200_1}</td>
					<td style="white-space:nowrap;text-align:right">${col200_2}</td>
					<td style="white-space:nowrap;text-align:right">${col200_3}</td>
				</c:forEach>
			</tr>
		</c:forEach>
      </tbody>
    </table>
    <!--//  참여업체  -->

<script type="text/javascript">
$(document).ready(function() {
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
	
	// 면허별 상세 회원목록
	$('.search_detail').bind('click', function(e) {
		e.preventDefault();
		
		var data = $(this).attr('asm-data');
		var category = ASM.getParameter('category', data);
		var idx = ASM.getParameter('idx', data);
		
		var startTimeInfo = '${paramMap.startTimeInfo}';
		var endTimeInfo = '${paramMap.endTimeInfo}';
		ASM.ajax.layer({
			url : '/admin/member/license/detail2.do',
			data : {
				category : category , idx : idx, startTimeInfo:startTimeInfo, endTimeInfo:endTimeInfo
			}
		});
	});
});
</script>