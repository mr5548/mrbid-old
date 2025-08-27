<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%@ page import="anselm.core.collection.ResultDataMap" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>
<style>
.calendar_table {
 	/*table-layout:fixed;*/ 
	border-collapse:collapse;
	border-spacing:0px;
	font:nomal 12px Dotum,"돋움", tahoma,sans-serif,arial,verdana;
}
.calendar_table td {	
	color:#676767;
	border:#cdcdcd solid 1px;
	padding:9px 5px 5px 5px;
}
.calendar_table tbody td {
	border:#cdcdcd solid 1px;
	text-align:center;
	padding:9px 5px 5px 5px;
}
/*.calendar_table tbody td:hover {
	background:#f6f6f6;
}*/
.calendar_table .topbg	{
	background:#f6f6f6;
}
.calendar_table .tred {
	color:#ff0000;
}
.calendar_table .tblue {
	color:#0000ff;
}
.calendar_table .currentday {
	color:#006c00;
	font-weight:bold;
	background:#a8e4ff;
}
.bid_box							{ margin-bottom:40px; }
.bid_box .calendar_btn				{ margin:20px 40% 10px; }
.bid_box .calendar_btn:after		{ clear:both; display:block; content:""; }
.bid_box .calendar_btn div			{ float:left; }
.bid_box .calendar_btn .txt			{ margin:0 auto; padding-top:2px; width:100px; font:bold 13px "Nanum Gothic"; }
.bid_box .left_td					{ width:120px; vertical-align:top; }
.bid_box .left_td div				{ margin-right:5px; width:120px; }
.bod_box .calendar_tb				{  }
.calendar_tb tbody th				{ padding:9px 5px 5px 5px; font-weight:bold; border-bottom:1px solid #fff; background-color:#e7e7e7; }
.calendar_tb tbody td				{ padding:9px 5px 5px 5px; text-align:center; border-left:none; border-right:none; border-top:none; border-bottom:1px solid #e2e3e3; /*background-color:#f9f9f9;*/ }
.calendar_tb tbody td:hover			{ background-color:#e7e7e7; }
.calendar_tb tbody .selected:hover	{ background-color:#bdc1d1; }
.calendar_tb tbody .tblue			{ color:#fff; background-color:#858ee4; }
.calendar_tb tbody .tred			{ color:#fff; background-color:#e97070; }
.tb_style tbody td					{ font-weight:bold; height:15px; }
.tb_style tbody td.selected			{ background-color:#e7e7e7; }
.right_tb 							{ width:auto; }
.line_tb tbody th					{ border-right:1px solid #fff; }
.line_tb tbody .txt th				{ font-weight:normal; }
.line_tb tbody td					{ border-right:1px solid #e2e3e3; }
.line_tb tbody td.selected			{ background-color:#e7e7e7; }
.mr_popuptitle {
	color:#374c73;
	padding:10px;
	margin-bottom:10px;
	font:bold 16px Nanum Gothic, "나눔고딕", Malgun Gothic, Apple SD Gothic Neo;
}
</style>
</head>
<body>

<div id="dialog" style="display:none">
    <form name="memoForm" id="memoForm" method="post" action="" >
    <input type="hidden" name="memoIdx" id="memoIdx" value=""/>
    <table style="width:100%">
		<colgroup>
			<col width="40%" />
			<col width="" />
		</colgroup>
		<tbody>
		    <tr>
				<th>등록일</th>
				<td>
					<input name="insertDt" id="insertDt" type="text" style="width:80px;" readonly="readonly" class="clendar" value=""/>
				</td>
			</tr>
			<tr>
				<th>업체명</th>
				<td>
					<input type="text" id="memberNm" name="memberNm" style="width:100%" />
				</td>
			</tr>
			<tr>
				<th>번호</th>
				<td>
					<input type="text" id="telNum" name="telNum" style="width:100%" />
				</td>
			</tr>
			<tr>
				<th>내용</th>
				<td><textarea rows="9" cols="35" id="memo" name="memo"></textarea></td>
			</tr>
		</tbody>
	</table>
	</form>
</div>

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
        <!--[Left End]-->
        <c:set var="serverIp" value="${pageContext.request.serverName}:${pageContext.request.serverPort}"/>
		<c:choose>
			<c:when test="${'www.bidcontrol.co.kr:80' eq serverIp}">
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb4.jsp" />
			</c:when>
			<c:otherwise>
				<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminLnb.jsp" />
			</c:otherwise>
		</c:choose>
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

	        <form name="listForm" id="listForm" method="post" action="/admin/member/callMemoList.do" >
			
            <!--[Content area]-->
            <div class="cont_box">
 
                <!--[Table content area]-->
                <div class="table_box">
					<div class="clear"></div>
						
					<table width="100%" class="bid_box" style="display:">
							<tbody>
								<tr>
									<td colspan="2" align="center">
									    <c:if test="${adminStaff.idx eq '227'}">
									    <div class="fl">
											[
											<label for="master">관리자 옵션 : </label>
											<input type="checkbox" name="master" id="master" value="Y" <c:if test="${searchVO.master eq 'Y' }">checked</c:if>/>
											]
										</div>
										</c:if>

										<!--[달력버튼]-->
										<div class="calendar_btn">
											<div>
												<a href="/admin/member/callMemoList.do?year=${dailyInfo.prevYear }&month=${dailyInfo.prevMonth }" class="btn_calendar_navi"><img src="/resources/front/images/common/mr_previous_month.gif" alt="지난달" /></a>
											</div>
											<div class="txt">
												${dailyInfo.year }년 ${dailyInfo.month }월
											</div>
											<!-- <div class="fl"> -->
											<div>
												<a href="/admin/member/callMemoList.do?year=${dailyInfo.nextYear }&month=${dailyInfo.nextMonth }" class="btn_calendar_navi"><img src="/resources/front/images/common/mr_next_month.gif" alt="다음달" /></a>
											</div>
											<div class="clear"></div>
										</div>
										<!--[달력버튼 end]-->

									</td>
								</tr>
								<tr>
									<td valign="top" class="calendar_tb right_tb">
										
										<!--[달력]-->
										<div >
											<table width="100%" class="calendar_table line_tb">

												<tbody>
													<tr>
														<th width="10%" class="tred">일</th>
														<th width="16%">월</th>
														<th width="16%">화</th>
														<th width="16%">수</th>
														<th width="16%">목</th>
														<th width="16%">금</th>
														<th width="10%" class="tblue">토</th>
													</tr>
													
													<c:forEach var="daily" items="${dailyInfo.dailyList }" varStatus="dailyStatus">
													<c:if test="${dailyStatus.index eq 0 and daily.dayOfWeek eq '일'}"><tr></c:if>
													<c:if test="${dailyStatus.index eq 0}">
														<c:if test="${daily.dayOfWeek eq '월'}"><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '화'}"><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '수'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '목'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '금'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '토'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
													</c:if>
													<td style="vertical-align: top" <c:if test="${daily.current eq 'Y'}">class="currentday"</c:if>>${daily.date}<br/>
														<c:if test="${!empty daily.tempMemo}">
														<b>[${fn:length(fn:split(daily.tempMemo,','))}건]</b><br/>
														<c:forEach var="item" items="${fn:split(daily.tempMemo,',')}" varStatus="status">
															<c:forEach var="result" items="${resultList}" varStatus="status">
															<c:if test="${result.idx eq item}">
															<div class="tooltip_show_detail" style="cursor:pointer;">${result.memberNm}
															<table class="table01 detail_tooltip" style="display:none;border:2px solid #0f79aa;background-color: #ffffff;">
																<thead>
										        					<tr>
										        					    <th>업체명</th>
																		<th>번호</th>
																		<th>내용</th>
																	</tr>
										        				</thead>
																<tbody>
																		<tr>
																		    <td class="txt_pad">${result.memberNm}</td>
																			<td class="txt_pad">${result.telNum}</td>
																			<td class="txt_pad">${result.memo}</td>
																		</tr>
																</tbody>
															</table>
															</div>
															</c:if>
								                   	 		</c:forEach>
							                   	 		</c:forEach>
														</c:if>
													</td>
													<c:if test="${daily.dayOfWeek eq '토'}"></tr></c:if>
													
													<c:if test="${dailyStatus.last}">
														<c:if test="${daily.dayOfWeek eq '금'}"><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '목'}"><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '수'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '화'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '월'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
														<c:if test="${daily.dayOfWeek eq '일'}"><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></c:if>
													</c:if>
													</c:forEach>
												</tbody>

											</table>
										</div>
										<!--[달력 end]-->

									</td>
								</tr>
							</tbody>
						</table>
						<!--[달력 테이블 end]-->

					<div style="border:10px solid #0f79aa;">
						<div class="mr_popuptitle" style="float: left;">
							${dailyInfo.month }월 주요사항
						</div>
						<div class="fr" style="padding:10px;">
							<a href="#" class="btn27 btnGreen27" id="memo_btn"><span>메모달기</span></a>
						</div>
						<div class="clear"></div>
						<div style="margin:10px;">
							<table >
								<tbody>
									<c:forEach var="result" items="${resultList}" varStatus="status">
									<tr>
									    <td class="txt_pad"><c:if test="${searchVO.master eq 'Y'}">${result.name}&nbsp;</c:if><fmt:formatDate value="${result.insertDt}" pattern="yyyy.MM.dd"/></td>
									    <td class="txt_pad">${result.memberNm}</td>
										<td class="txt_pad">${result.memo}</td>
										<td class="txt_pad" >
										<c:if test="${result.adminIdx eq adminStaff.idx}">
										<a href="javascript:fnMemoUpdate('${result.idx}','${result.memberNm}', '${result.memo}', '${result.telNum}', '<fmt:formatDate value="${result.insertDt}" pattern="yyyy-MM-dd"/>')" style="color:#0000ff">[수정]</a>
										<a href="javascript:fnMemoDelete(${result.idx})" style="color:#0000ff">[삭제]</a>
										</c:if>
										</td>
									</tr>
									</c:forEach>
									<c:if test="${empty resultList}">
										<tr><td colspan="4" class="txt_pad">해당 데이터가 없습니다.</td></tr>
									</c:if>
								</tbody>
							</table>
						</div>
					</div>
                    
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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready( function() {
	//달력
	ASM.comp.calendar($("#insertDt"));
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
    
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
    
    //관리자 옵션
    $("#master").bind('click', function(e) {
    	$('#listForm').submit();
    });
    
	// 메모등록 바인딩
    $( "#memo_btn" ).bind('click', function(e) {
  	  e.preventDefault();
  	  
  	  $("#memoIdx").val("");
  	  $("#memoForm")[0].reset();
  	  
  	  $( "#dialog" ).dialog({
		      autoOpen: false,
		      resizable: true,
		      width: 350,
		      height:300,
		      modal: true,
		      title:"업체메모등록",
		      buttons: {
		        "등록": function() {
		        	fnMemoSubmit();
		            $( this ).dialog( "close" );
		        },
		         "취소": function() {
					// 메모 필드 초기화
					$("#memo").val("");
		        	$( this ).dialog( "close" );
		        }
		      }		     
		    });
  	  
  	  $( "#dialog" ).dialog( "open" );
    });
});

function fnMemoSubmit(){
    var actionUrl ='/admin/member/insertCall.json';
	
	if ($("#memoIdx").val().length>0) {
		actionUrl = '/admin/member/updateCall.json';
	}
	
	ASM.ajax.post(actionUrl, {
		formSelector : '#memoForm',
		enableMessage : false, // 메시지 노출 여부
		process : true,
		success : function(data, processResult) {
			if (typeof(callback) == 'function') {
				callback();
			} else {
				ASM.reload();
			}
			
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
}

function fnMemoUpdate(memoIdx, memberNm, memo, telNum, insertDt){
	$("#memoIdx").val(memoIdx);
	$("#memo").val(memo);
	$("#memberNm").val(memberNm);
	$("#telNum").val(telNum);
	$("#insertDt").val(insertDt)
	
	$( "#dialog" ).dialog({
	      autoOpen: false,
	      resizable: true,
	      width: 350,
	      height:300,
	      modal: true,
	      title:"업체메모수정",
	      buttons: {
	        "수정": function() {
	        	fnMemoSubmit();
	            $( this ).dialog( "close" );
	        },
	         "취소": function() {
				// 메모 필드 초기화
				$("#memo").val("");
	        	$( this ).dialog( "close" );
	        }
	      }		     
	    });
	  
	  $( "#dialog" ).dialog( "open" );
	  
	var memo = $("#memo").val();
}

function fnMemoDelete(memoIdx){
	// 삭제 요청
	ASM.ajax.post('/admin/member/deleteCall.json', {
		data : {
			memoIdx : memoIdx
	},
	before : function() {
			return confirm('메모를 삭제 하시겠습니까?');
		},
		success : function(data, processResult) {
			if (typeof(callback) == 'function') {
				callback();
			} else {
				ASM.reload();
			}
			
		},
		fail : function(data, processResult) {
			alert(processResult.message);
		}
	});
}
</script>

</body>
</html>
