<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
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
        <form name="listForm" id="listForm" method="post" action="/admin/staff/adminAppList.do">
        	<input type="hidden" name="pageIndex" value="${paramMap.pageIndex}" />
        	<input type="hidden" name="startDt" value="${paramMap.startDt}" />
        	<input type="hidden" name="endDt" value="${paramMap.endDt}" />
        </form>       
        <!--[body]-->
        <div class="body">

			<!--[navi]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminNavi.jsp" />
			<!--[navi End]-->

			<!--[Title]-->
			<div class="body_ico_title body_cont_title body_cont_line">${menuInfo.name}</div>
			<div class="body_cont_line2"></div>
			<!--[Title End]-->

            <!--[Content area]-->
            <div class="cont_box">

                <!--[Table content area]-->
                <div class="table_box">

                    <table width="100%" class="table05">
                    <caption> 목록 </caption>

                    <colgroup>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    </colgroup>
		                        
                    <tbody>
                    <tr>
                        <th scope="row">작성부서 / 직위</th>
                        <td>
                        <c:choose>
							<c:when test="${empty detail.idx }">${adminStaff.adminPartName} ${adminStaff.position}</c:when>
							<c:otherwise>${detail.partName} ${detail.position}</c:otherwise>
						</c:choose>
                        </td>
                        <th scope="row">담당</th>
                        <th scope="row"><!-- 과장/차장 -->
                       		<c:choose>
                               <c:when test="${!empty detail.confirm1}">
	                           	    <c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${detail.confirm1 eq rowList.name}">${rowList.position}</c:if>
				                    </c:forEach>
				                </c:when>
				                <c:when test="${!empty adminStaff.confirm1}">
				                	<c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${adminStaff.confirm1 eq rowList.idx}">${rowList.position}</c:if>
				                    </c:forEach>
				                </c:when>
                           </c:choose>
                        </th>
                        <th scope="row">부장</th>
                        <th scope="row">이사</th>
                        <th scope="row">대표이사</th>
                    </tr>
                    <tr>
                        <th scope="row">작성자</th>
                        <td>
                        <c:choose>
							<c:when test="${!empty detail.adminName}">${detail.adminName}</c:when>
							<c:otherwise>${adminStaff.name}</c:otherwise>
						</c:choose>
                        </td>
                        <td rowspan="2" align="center">
                            <c:choose>
                            	<c:when test="${!empty detail.confirm0Date}">
                            	    <c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${detail.confirm0 eq rowList.name}"><img src="${resourcePrefix}/images/appImg/${rowList.idx}.jpg" width="50px" title="${rowList.name}"/></c:if>
				                    </c:forEach>
				                    <br/><br/><fmt:formatDate value="${detail.confirm0Date}" pattern="yyyy-MM-dd HH:mm"/>				                    
				                </c:when>
				                <c:when test="${empty detail.idx and adminStaff.confirm0 eq '0'}">-</c:when>
				                <c:when test="${empty detail.idx and adminStaff.confirm0 ne '0'}">
				                	<c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${adminStaff.confirm0 eq rowList.idx}">${rowList.name}</c:if>
				                    </c:forEach>
				                </c:when>
				                <c:when test="${!empty detail.idx and empty detail.confirm0Date}">${detail.confirm0}</c:when>
                            </c:choose>
						</td>
                        <td rowspan="2" align="center">
                        	<c:choose>
                                <c:when test="${!empty detail.confirm1Date}">
                            	    <c:if test="${detail.returnKey ne '1'}">
                            	    <c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${detail.confirm1 eq rowList.name}"><img src="${resourcePrefix}/images/appImg/${rowList.idx}.jpg" width="50px" /></c:if>
				                    </c:forEach>
				                    </c:if>
				                    <c:if test="${detail.returnKey eq '1'}">반 려 </c:if>
				                    <br/><br/><fmt:formatDate value="${detail.confirm1Date}" pattern="yyyy-MM-dd HH:mm"/>				                    
				                </c:when>
                            	<c:when test="${empty detail.idx and adminStaff.confirm1 eq '0'}">-</c:when>
				                <c:when test="${empty detail.idx and adminStaff.confirm1 ne '0'}">
				                	<c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${adminStaff.confirm1 eq rowList.idx}">${rowList.name}</c:if>
				                    </c:forEach>
				                </c:when>
				                <c:when test="${!empty detail.idx and empty detail.confirm1Date}">${detail.confirm1}</c:when>
                            </c:choose>
						</td>
                        <td rowspan="2" align="center">
							<c:choose>
                            	<c:when test="${!empty detail.confirm2Date}">
                            	    <c:if test="${detail.returnKey ne '2'}">
                            	    <c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${detail.confirm2 eq rowList.name}"><img src="${resourcePrefix}/images/appImg/${rowList.idx}.jpg" width="50px"/></c:if>
				                    </c:forEach>
				                    </c:if>
				                    <c:if test="${detail.returnKey eq '2'}">반 려 </c:if>
				                    <br/><br/><fmt:formatDate value="${detail.confirm2Date}" pattern="yyyy-MM-dd HH:mm"/>				                    
				                </c:when>
                            	
                            	<c:when test="${empty detail.idx and adminStaff.confirm2 eq '0'}">-</c:when>
				                <c:when test="${empty detail.idx and adminStaff.confirm2 ne '0'}">
				                	<c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${adminStaff.confirm2 eq rowList.idx}">${rowList.name}</c:if>
				                    </c:forEach>
				                </c:when>
				                <c:when test="${!empty detail.idx and empty detail.confirm2Date}">${detail.confirm2}</c:when>
				                
                            </c:choose>
						</td>
                        <td rowspan="2" align="center">
							<c:choose>
                            	<c:when test="${!empty detail.confirm3Date}">
                            	    <c:if test="${detail.returnKey ne '3'}">
                            	    <c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${detail.confirm3 eq rowList.name}"><img src="${resourcePrefix}/images/appImg/${rowList.idx}.jpg" width="50px"/></c:if>
				                    </c:forEach>
				                    </c:if>
				                    <c:if test="${detail.returnKey eq '3'}">반 려 </c:if>
				                    <br/><br/><fmt:formatDate value="${detail.confirm3Date}" pattern="yyyy-MM-dd HH:mm"/>				                    
				                </c:when>
                            	<c:when test="${empty detail.idx and adminStaff.confirm3 eq '0'}">-</c:when>
				                <c:when test="${empty detail.idx and adminStaff.confirm3 ne '0'}">
				                	<c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${adminStaff.confirm3 eq rowList.idx}">${rowList.name}</c:if>
				                    </c:forEach>
				                </c:when>
				                <c:when test="${!empty detail.idx and empty detail.confirm3Date}">${detail.confirm3}</c:when>
                            </c:choose>
						</td>
						<td rowspan="2" align="center">
							<c:choose>
                            	<c:when test="${!empty detail.confirm4Date}">
                            	    <c:if test="${detail.returnKey ne '4'}">
                            	    <c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${detail.confirm4 eq rowList.name}"><img src="${resourcePrefix}/images/appImg/${rowList.idx}.jpg" width="50px"/></c:if>
				                    </c:forEach>
				                    </c:if>
				                    <c:if test="${detail.returnKey eq '4'}">반 려 </c:if>
				                    <br/><br/><fmt:formatDate value="${detail.confirm4Date}" pattern="yyyy-MM-dd HH:mm"/>				                    
				                </c:when>
                            	<c:when test="${!empty detail.idx or adminStaff.confirm4 eq '0'}">-</c:when>
                            	<c:otherwise>
                            		<c:forEach var="rowList" items="${staffList}" varStatus="status">
										<c:if test="${adminStaff.confirm4 eq rowList.idx}">${rowList.name}</c:if>
				                    </c:forEach>
                            	</c:otherwise>
                            </c:choose>
						</td>
                    </tr>
                    <tr>
                        <th scope="row">제목</th>
                        <td>
                           <c:set var="setCode" value="${paramMap.appCode}"/>
                           <c:if test="${!empty detail.appCode}"><c:set var="setCode" value="${detail.appCode}"/></c:if>
                           <webcmm:combo items="${appCodeList}" type="select" name="appCodeList"  id="appCodeList" selected="${setCode}" /> 
                        </td>
                    </tr>
                    <c:if test="${detail.confirmYn eq 'R'}">
                    <tr>
                    	<th scope="row">반려사유</th> 
                    	<td colspan="6">${detail.returnMemo }</td>
                    </tr>
                    </c:if>
                    <c:if test="${detail.confirmYn eq 'C'}">
                    <tr>
                    	<th scope="row">취소사유</th> 
                    	<td colspan="6">${detail.cancelMemo }</td>
                    </tr>
                    </c:if>
                    <c:if test="${detail.confirmYn eq 'Y' and (adminStaff.idx eq detail.adminIdx or (adminStaff.idx eq '233' or adminStaff.idx eq '199'))}">
                    <tr>
                    	<th scope="row">취소사유</th> 
                    	<td colspan="6"><input type="text" name="cancelMemo" id="cancelMemo" value="${detail.cancelMemo}" style="width:300px;" maxlength="300"/></td>
                    </tr>
                    </c:if>
                    </table>
                   <div id="formView1" style="display:show">
                   <form name="modifyForm" id="modifyForm" method="post">
        		   <input type="hidden" name="idx" id="idx"  value="${detail.idx}" />
        		   <%-- <input type="hidden" name="adminName" value="${detail.adminName}"/> --%>
        		   <input type="hidden" name="appCode" value=""/>
        		   <input type="hidden" name="Subject" value=""/>
                   <table width="100%" class="table05">
                    <caption> 근태신청서 등록 </caption>
                    <colgroup>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    </colgroup>

                    <tbody>
                   <tr>
                        <th scope="row">휴가사유</th>
                        <td><input name="Content" type="text" style="width:300px;" value="${detail.content}" maxlength="300"/></td>
                        <th scope="row">휴가구분</th>
                        <td>
                        	<input name="AppCodeSub" type="radio" value="0" <c:if test="${empty detail.appCodeSub or detail.appCodeSub eq '0'}">checked</c:if> /> 연차
                            <input name="AppCodeSub" type="radio" value="1" <c:if test="${detail.appCodeSub eq '1'}">checked</c:if> /> 오전반차
                            <input name="AppCodeSub" type="radio" value="6" <c:if test="${detail.appCodeSub eq '6'}">checked</c:if> /> 오후반차
                            <input name="AppCodeSub" type="radio" value="2" <c:if test="${detail.appCodeSub eq '2'}">checked</c:if> /> 경조휴가
                            <input name="AppCodeSub" type="radio" value="3" <c:if test="${detail.appCodeSub eq '3'}">checked</c:if> /> 병가
                            <input name="AppCodeSub" type="radio" value="4" <c:if test="${detail.appCodeSub eq '4'}">checked</c:if> /> 예비군
                            <input name="AppCodeSub" type="radio" value="5" <c:if test="${detail.appCodeSub eq '5'}">checked</c:if> /> 기타
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">휴가기간</th>
                        <td>
                            <input name="AppDate" id="AppDate" type="text" value="${detail.appDate}" maxlength="10"/><br/>
                            <input name="AppDate2" id="AppDate2" type="text" value="${detail.appDate2}" maxlength="10"/>
                        </td>
                        <th scope="row">사용일수</th>
                        <td>
                            <input name="AppDate3" id="AppDate3" type="text" value="${detail.appDate3}" width="30px" maxlength="5"/>일 &emsp; <button type="button" id="autoHoliday">일수자동계산</button>
                        </td>
                    </tr>
                    <tr>
                    	<th scope="row">비상연락처</th>
                        <td><input name="memo1" type="text" style="width:300px;" value="${detail.memo1}" maxlength="300" /></td>
                        <th scope="row">업무대체자</th>
                        <td><input name="nextAdmin" type="text" style="width:300px;" value="${detail.nextAdmin}" maxlength="300"/></td>
                    </tr>
                    </tbody>

                    </table>
				</form>
                </div>
                <div id="formView2" style="display:none">
                <form name="modifyForm2" id="modifyForm2" method="post">
                   <input type="hidden" name="idx" id="idx"  value="${detail.idx}" />
        		   <input type="hidden" name="adminName" value="${detail.adminName}"/>
        		   <input type="hidden" name="appCode" value=""/>
        		   <input type="hidden" name="Subject" value=""/>
                   <table width="100%" class="table05">
                    <caption> 지각사유서 등록 </caption>
                    <colgroup>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    </colgroup>

                    <tbody>
                   <tr>
                        <th scope="row">사전보고</th>
                        <td>
                        	<input name="AppCodeSub" type="radio" value="Y" <c:if test="${empty detail.appCodeSub or detail.appCodeSub eq 'Y'}">checked</c:if> /> 보고
                            <input name="AppCodeSub" type="radio" value="N" <c:if test="${detail.appCodeSub eq 'N'}">checked</c:if> /> 미보고
                        </td>
                        <th scope="row">사전보고 확인자</th>
                        <td>
                            <input name="preName" type="text" style="width:150px;" value="${detail.preName}" maxlength="150"/>
                        </td>
                    </tr>
                    <tr>    
                        <th scope="row">지각일자</th>
                        <td>
                            <input name="AppDate" id="AppDateFrm2" type="text" value="${detail.appDate}" maxlength="10"/>
                        </td>
                        <th scope="row">출근시간</th>
                        <td>
                            <input name="lateDate0" type="text" style="width:150px;" value="${detail.lateDate0}" maxlength="150"/>&nbsp; ex) 00 : 00분 (00분 지각)
                        </td>
                    </tr>
                    <tr>    
                        <th scope="row">지각사유</th>
                        <td colspan="3">
                        	<textarea name="Content" style="width:80%" rows="5">${detail.content}</textarea>
                        </td>
                    </tr>
                    </tbody>

                    </table>
				</form>
                </div>
                <div id="formView3" style="display:none">
                <form name="modifyForm3" id="modifyForm3" method="post">
                   <input type="hidden" name="idx" id="idx"  value="${detail.idx}" />
        		   <input type="hidden" name="adminName" value="${detail.adminName}"/>
        		   <input type="hidden" name="appCode" value=""/>
        		   <input type="hidden" name="Subject" value=""/>
                   <table width="100%" class="table05">
                    <caption> 미체크사유서 등록 </caption>
                    <colgroup>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    </colgroup>

                    <tbody>
                   <tr>    
                        <th scope="row">출근일자</th>
                        <td>
                            <input name="AppDate" id="AppDateFrm3" type="text" value="${detail.appDate}" maxlength="10"/>
                        </td>
                        <th scope="row">출근시간</th>
                        <td>
                            <input name="lateDate0" type="hidden"/>
                            <input name="lateDate0_1" type="text" style="width:30px;" value="${fn:split(detail.lateDate0, ":")[0]}" maxlength="10"/>시
                            <input name="lateDate0_2" type="text" style="width:30px;" value="${fn:split(detail.lateDate0, ":")[1]}" maxlength="10"/>분
                        </td>
                    </tr>
                    <tr>    
                        <th scope="row">퇴근일자</th>
                        <td>
                            <input name="AppDate2" id="AppDate2Frm3" type="text" value="${detail.appDate2}" maxlength="10"/>
                        </td>
                        <th scope="row">퇴근시간</th>
                        <td>
                            <input name="lateDate1" type="hidden"/>
                            <input name="lateDate1_1" type="text" style="width:30px;" value="${fn:split(detail.lateDate1, ":")[0]}" maxlength="10"/>시
                            <input name="lateDate1_2" type="text" style="width:30px;" value="${fn:split(detail.lateDate1, ":")[1]}" maxlength="10"/>분
                        </td>
                    </tr>
                    <tr>    
                        <th scope="row">미체크사유</th>
                        <td colspan="3">
                        	<textarea name="Content" style="width:80%" rows="5">${detail.content}</textarea>
                        </td>
                    </tr>
                    </tbody>

                    </table>
				</form>
                </div>
                <!--[Table content area end]-->

                <!--[Button]-->
                <c:set var = "checkStr" value = "Y R C"/>
                <c:set var = "checkAdmin" value = "233 199"/> 
                <div style="margin:auto; padding-top:10px; width:150px; text-align:center;">
                    <c:if test="${empty detail.idx or (!fn:contains(checkStr, detail.confirmYn) and adminStaff.idx eq detail.adminIdx)}"><a href="#" class="btn27 btnBase27 btn_modify"><span>저장</span></a></c:if>
                    <c:if test="${detail.confirmYn ne 'Y' and adminStaff.idx eq detail.adminIdx and (empty detail.confirm1Date and empty detail.confirm2Date)}"><a href="javascript:confirmDel('${detail.idx}');" class="btn27 btnRed27"><span>삭제</span></a></c:if> 
                    <c:if test="${detail.confirmYn eq 'Y' and (adminStaff.idx eq detail.adminIdx or fn:contains(checkAdmin, adminStaff.idx))}"><a href="javascript:fnCancelSubmit('${detail.idx}');" class="btn27 btnRed27"><span>취소</span></a></c:if>
                    <a href="#" class="btn27 btnGray27 btn_list"><span>목록</span></a>
                    
                    <c:if test="${adminStaff.idx eq '233' || adminStaff.idx eq '294'}"><a href="javascript:confirmDel('${detail.idx}');" class="btn27 btnBase27"><span>삭제</span></a></c:if>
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

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="/resources/js/jquery.maskedinput.js" type="text/javascript"></script> 

<script type="text/javascript">
$(document).ready( function() {
	ASM.comp.calendar($("#AppDate"),{showOn: "both"});
	ASM.comp.calendar($("#AppDate2"),{showOn: "both"});
	ASM.comp.calendar($("#AppDateFrm2"),{showOn: "both"});
	ASM.comp.calendar($("#AppDateFrm3"),{showOn: "both"});
	ASM.comp.calendar($("#AppDate2Frm3"),{showOn: "both"});
	
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
    
	//등록 화면 변경
	$("#appCodeList").bind('change', function(e) {
		e.preventDefault();
		var $vSelVal = $(this).val();
		if($vSelVal=='1') {
			$('#formView1').show();
			$('#formView2').hide();
			$('#formView3').hide();
		}else if($vSelVal=='2') {
			$('#formView2').show();
			$('#formView1').hide();
			$('#formView3').hide();
		}else if($vSelVal=='3') {
			$('#formView3').show();
			$('#formView2').hide();
			$('#formView1').hide();
		}
	});
	
	//$('#appCodeList').val('2');
    $('#appCodeList').trigger('change'); 
	
    //연차일수 자동계산버튼
    $("#autoHoliday").bind('click', function(){
    	
    	//공휴일 리스트 - 매년갱신할것 (2025년 완료)
    	var holidayList = ['2025-01-01','2025-01-27','2025-01-28','2025-01-29','2025-01-30','2025-03-03','2025-05-05',
    	                   '2025-05-06','2025-06-06','2025-08-15','2025-10-03','2025-10-06','2025-10-07',
    	                   '2025-10-08','2025-10-09','2025-12-25'];
    	
    	//휴가구분
    	var appCodeVal = $("input:radio[name=AppCodeSub]:checked").val();
    	
    	//휴가기간1
    	var appDate1Val = $("#AppDate").val();
    	//휴가기간2
    	var appDate2Val = $("#AppDate2").val();
    	
    	//연차
    	var yeonchaList = [];
    	
    	//휴가구분별 일자계산 (공휴일,휴일 제외)
    	if(appCodeVal === '0' || appCodeVal === '2' || appCodeVal === '3' || appCodeVal === '4' || appCodeVal === '5' ){
    		
    		//날자 valid
    		if(appDate1Val === "" || appDate2Val === ""){
    			alert("날자를 다시 확인 해 주세요.");
    			$("#AppDate3").val("");
    			return;
    		}
    		
    		//연차가 하루일때
    		if(appDate1Val === appDate2Val){
    			$("#AppDate3").val("1");
    			return;
    		}
    		
    		//시작날자 끝날자 valid
    		if(!(appDate1Val <= appDate2Val)){
    			alert("시작날자와 끝날자를 다시 확인 해 주세요.");
    			$("#AppDate3").val("");
    			return;
    		}
    		
    		//날자 date식으로 변경
    		var appDate1Val_date = new Date(appDate1Val);
    		var appDate2Val_date = new Date(appDate2Val);
    		
    		//날자 토일 제외
    		while(appDate1Val_date <= appDate2Val_date){
    			
    			if(appDate1Val_date.getDay() !== 6 && appDate1Val_date.getDay() !== 0){
    				yeonchaList.push(appDate1Val_date.toISOString().split("T")[0]);
    			}
    			
    			appDate1Val_date.setDate(appDate1Val_date.getDate() + 1);
    			
    		}
    		
    		//공휴일 제외
    		var yenchaLen = yeonchaList.filter((param1) => !holidayList.includes(param1));
    		
    		$("#AppDate3").val(yenchaLen.length);
    		
    	}else if(appCodeVal === '1' || appCodeVal === '6'){
    		//날자 valid
    		if(appDate1Val === "" || appDate2Val === ""){
    			alert("날자를 다시 확인 해 주세요.");
    			$("#AppDate3").val("");
    			return;
    		}
    		
    		if(appDate1Val !== appDate2Val){
    			alert("날자를 다시 확인 해 주세요.");
    			$("#AppDate3").val("");
    			return;
    		}
    		
    		$("#AppDate3").val("0.5");
    		
    	}else{
    		alert("유효하지 않은 값입니다 관리자에게 문의하세요.");
    		$("#AppDate3").val("");
    		return;
    	}
    	
    });
    
    
	//저장
	$('.btn_modify').bind('click', function(e) {
		e.preventDefault();
		
		//2023.08.09 form1일때만 validate flag값 
		var mrFlag = false;
		
		$('input[name=adminName]').val($('#adminName').val());
		$('input[name=appCode]').val($('select[name=appCodeList] option:checked').val());
		$('input[name=Subject]').val($('select[name=appCodeList] option:checked').text());
		var formName = "#modifyForm";
		if($('input[name=appCode]').val() == "2") {
			formName = "#modifyForm2";
			$("#modifyForm2").validate({
				rules:{
					AppDate : { required : true},
			        Content : { required : true}
				}
			})
		}else if($('input[name=appCode]').val() == "3") {
			formName = "#modifyForm3";
			$('input[name=lateDate0]').val($('input[name=lateDate0_1]').val()+":"+$('input[name=lateDate0_2]').val());
			$('input[name=lateDate1]').val($('input[name=lateDate1_1]').val()+":"+$('input[name=lateDate1_2]').val());
			
			$("#modifyForm3").validate({
				rules:{
					Content : { required : true}
				}
			})
		}else{
			mrFlag = true;
			$("#modifyForm").validate({
				rules:{
					Content : { required : true},
					AppDate : { required : true},
					AppDate3 : { required : true}
				}
			})
		}
		
		//2023.08.09 사용일수 값 오류 validate
		var chkAppDate3 = $('#AppDate3').val();
		if(isNaN(chkAppDate3)){
			alert('사용일수 오타입니다 확인하여 주세요');
			return;
		}
		//반차시 validate
		if(mrFlag && chkAppDate3.indexOf('.') > -1){
			//반차 0.5이외의 오타값이 들어갈시 리턴
			if(chkAppDate3 !== '0.5'){
				alert('사용일수 오타입니다 확인하여 주세요');
				return;
			}
			//반차시 휴가구분이 오전반차/오후반차 이외의 값이 체크된경우 리턴
			var chkRadioAppCode = $("input[name='AppCodeSub']:checked").val();
			
			if(!(chkRadioAppCode === '1' || chkRadioAppCode === '6')){
				alert('휴가구분이 잘못 되었습니다. 확인하여 주세요');
				return;
			}
			
		}

		ASM.ajax.post('/admin/staff/adminAppUpdate.json', {
			enableMessage: true,
			formSelector : formName,
			before : function() {
				return confirm('저장 하시겠습니까?')	;
			},
			success : function(data, processResult) {
				$("#listForm").submit();
			},
			fail : function(data, processResult) {
				//console.log(data);
			},
			validate : {
				rules : {
					Content : { required : true}
				}
			}
		});
	});
	
	
	// 목록버튼 바인딩
  	$('.btn_list').bind('click', function(e) {
  		e.preventDefault();
  		$("#listForm").submit();
  	});
});

//취소 (처리현황 변경)
function fnCancelSubmit(idx) {
		
	ASM.ajax.get('/admin/staff/adminAppCancel.json', {
		data   :{idx : idx, confirmYn:"C", cancelMemo:$("#cancelMemo").val()},
		before : function() {
			return confirm('취소 하시겠습니까?');
		},
		success : function(data, processResult) {
			ASM.send(processResult.returnUrl);
		}
	});
}

//삭제
function confirmDel(idx) {
	ASM.ajax.get('/admin/staff/adminAppDel.json', {
		data   :{idx : idx},
		before : function() {
			return confirm('삭제처리 하시겠습니까?');
		},
		success : function(data, processResult) {
			ASM.send(processResult.returnUrl);
		}

	});
}

</script>

</body>
</html>
