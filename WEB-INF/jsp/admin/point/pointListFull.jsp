<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트관리
 * @since 2015.11.24.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
</head>

<body>
<c:set var="adminView" value="N"/>
<c:if test="${adminStaff.name eq '박은광' or adminStaff.name eq '이하연' or adminStaff.name eq '조화영' or adminStaff.name eq '관리자' or adminStaff.idNum eq '0927' or adminStaff.idNum eq '0883'}">
<c:set var="adminView" value="Y"/>
</c:if>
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

			<form name="divForm" id="divForm" action="/admin/member/${approved}/clientList.do" method="post">
			<input type="hidden" name="pageIndex" id="pageIndex" value="${paginationInfo.currentPageNo}" />
			<input type="hidden" name="isStaff" id="isStaff" value="Y" />
			<input type="hidden" name="mpNum" id="mpNum" value="${search.mpNum}"/>
			<input type="hidden" name="ing_chk" id="ing_chk" value="" />
			<input type="hidden" name="tpl_idx" id="tpl_idx" value="" />
    		<input type="hidden" name="lid" id="lid" value="" />
    		<input type="hidden" name="send_type" id="send_type" value="" />
    		<input type="hidden" name="tpl_state" id="tpl_state" value="" />
    		
    		<input type="hidden" name="name" value="" />
    		<input type="hidden" name="hp" value="" />
    		<input type="hidden" name="addr" value="" />
    		<input type="hidden" name="addr2" value="" />
    		<input type="hidden" name="ea" value="" />
			
            <!--[Search area]-->
            <div class="search_box">
                <div style="margin-bottom:10px;">
                   <label for="searchLocal1">처리현황:</label>
                   <select name="searchTpl_state_s" id="searchTpl_state_s" onchange="fnGoPage(1);">
                        <option value="" label="-전체-" <c:if test="${empty search.searchTpl_state_s or search.searchTpl_state_s eq ''}"> selected</c:if>/>
                        <option value="0" label="신청완료" <c:if test="${search.searchTpl_state_s eq '0'}"> selected</c:if> />
                        <option value="1" label="처리중" <c:if test="${search.searchTpl_state_s eq '1'}"> selected</c:if> />
                        <option value="2" label="처리완료" <c:if test="${search.searchTpl_state_s eq '2'}"> selected</c:if> />
                        <option value="3" label="취소신청" <c:if test="${search.searchTpl_state_s eq '3'}"> selected</c:if> />
                    </select>
                    <c:if test="${adminView eq 'Y'}">
                     &nbsp;&nbsp;<label for="searchLocal1">구분:</label>
                    <select name="searchTplType" id="searchTplType" onchange="fnGoPage(1);">
                        <option value="" label="-전체-" />
                        <option value="1" label="적립" <c:if test="${'1' == search.searchTplType}"> selected</c:if> />
                        <option value="2" label="사용" <c:if test="${'2' == search.searchTplType}"> selected</c:if> />
                    </select>
                  	&nbsp;&nbsp;<label for="searchSalesManagerIdx">포인트구분:</label>
                    <select name="searchTpl_category" id="searchTpl_category" onchange="fnGoPage(1);">
                        <option value="" label="-전체-" />
                        <optgroup label="적립">
                        <option value="회원가입" label="회원가입" <c:if test="${'회원가입' == search.searchTpl_category}"> selected</c:if> />
                        <option value="수수료납부" label="수수료납부" <c:if test="${'수수료납부' == search.searchTpl_category}"> selected</c:if> />
                        <option value="출석" label="출석" <c:if test="${'출석' == search.searchTpl_category}"> selected</c:if> />
                        <option value="분석금액" label="분석금액" <c:if test="${'분석금액' == search.searchTpl_category}"> selected</c:if> />
                        <option value="소개포인트" label="소개포인트" <c:if test="${'소개포인트' == search.searchTpl_category}"> selected</c:if> />
                        <option value="카카오채널" label="카카오채널" <c:if test="${'카카오채널' == search.searchTpl_category}"> selected</c:if> />
                        <option value="룰렛" label="룰렛" <c:if test="${'룰렛' == search.searchTpl_category}"> selected</c:if> />
                        <option value="포인트차액" label="포인트차액" <c:if test="${'포인트차액' == search.searchTpl_category}"> selected</c:if> />
                        <option value="회원유지" label="회원유지" <c:if test="${'회원유지' == search.searchTpl_category}"> selected</c:if> />
                        <%-- <option value="이행율" label="이행율" <c:if test="${'이행율' == search.searchTpl_category}"> selected</c:if> /> --%>
                        </optgroup>
                        <optgroup label="사용">
                        <option value="수수료할인" label="수수료감액" <c:if test="${'수수료할인' == search.searchTpl_category}"> selected</c:if> />
                        <option value="상품권" label="상품권신청" <c:if test="${'상품권' == search.searchTpl_category}"> selected</c:if> />
                        <option value="기프티콘" label="기프티콘" <c:if test="${'기프티콘' == search.searchTpl_category}"> selected</c:if> />
                        <option value="응모권" label="응모권" <c:if test="${'응모권' == search.searchTpl_category}"> selected</c:if> />
                        <option value="쇼핑몰" label="쇼핑몰" <c:if test="${'쇼핑몰' == search.searchTpl_category}"> selected</c:if> />
                        </optgroup>
                        <%-- <option value="댓글" label="댓글" <c:if test="${'댓글' == search.searchTpl_category}"> selected</c:if> />
                        
                        <option value="VIP낙찰사정율" label="VIP낙찰사정율" <c:if test="${'VIP낙찰사정율' eq search.searchTpl_category}"> selected</c:if> /> --%>
                    </select>
                   	&nbsp;&nbsp;<label for="searchBidinManagerIdx">일자(검색):</label>
                    <input name="startTimeInfo" type="text" id="startTimeInfo" style="width:80px;" value="${search.startTimeInfo }" />
					<span><a href="#" class="btn_open_start_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
					~
					<input name="endTimeInfo" type="text" id="endTimeInfo" style="width:80px;" value="${search.endTimeInfo }" />
					<span><a href="#" class="btn_open_end_calendar"><img src="${resourcePrefix}/images/common/an_btn_cal.gif" align="absmiddle" alt="달력" /></a></span>
                	&nbsp;&nbsp;<label for="searchBidinManagerIdx">업체명 검색:</label>
                	<input id="searchTmi_name" name="searchTmi_name" style="width:80" value="${search.searchTmi_name}" />
                	<span><a href="#" id="search_btn"><img src="${resourcePrefix}/images/common/an_btn_search.gif" align="absmiddle" alt="검색"/></a></span>
                	</c:if>
                </div>
            </div>
            <!--[Search area end]-->
			            
			<!--[Content area]-->
			<div class="cont_box">
					<!--[Table content area]-->
					<div class="table_box">
						<div class="fb fl" style="margin-bottom:10px; padding-left:10px;">
	                    <span>총 ${paginationInfo.totalRecordCount} 건</span>
						</div>
						<div class="fr" style="margin-bottom:10px; padding-right:10px;">
						     <span class="fb">총 누적포인트 : </span><span style="color:blue;"><fmt:formatNumber value="${resultMap.tmi_tpoint}" pattern="#,###" /> P</span>
						     &nbsp;&nbsp;<span class="fb">사용가능 포인트 : </span><span style="color:red;"><fmt:formatNumber value="${resultMap.tmi_point}" pattern="#,###" /> P</span>
						     &nbsp;&nbsp;<span class="fb">사용 포인트 : </span><span style="color:green;"><fmt:formatNumber value="${resultMap.tmi_spoint}" pattern="#,###" /> P</span>
							&nbsp;&nbsp;<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
								<c:if test="${adminView eq 'Y'}">
								<col style="width:auto;"/>
								</c:if>
								<col style="width:90px;"/>
								<col style="width:auto;"/>
								<col style="width:90px;"/>
								<col style="width:90px;"/>
								<col style="width:150px;"/>
								<col style="width:150px;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<c:if test="${adminView eq 'Y'}">
									<th scope="col">업체명<br/>신청자명(휴대폰번호)</th>
									</c:if>
									<th scope="col">대표자</th>
									<th scope="col">적립/사용내역<br/>신청자주소</th>
									<th scope="col">메모</th>
									<th scope="col">구분</th>
									<th scope="col">처리현황</th>
									<th scope="col" class="bg">처리일시</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<c:if test="${adminView eq 'Y'}">
									<td class="txt_pad">${result.tmiName}<br/>${result.tplRecordName}<c:if test="${!empty result.tplRecordHp}">(${result.tplRecordHp})</c:if></td>
									</c:if>
									<td class="txt_pad">${result.mpPresident}</td>
									<td class="txt_pad">${result.tplTxt} <c:if test="${result.tplCategory eq '경품당첨'}">
									<fmt:parseDate value="${result.tplEtc}" pattern="yyyyMMdd" var="closeBidDt" />
									(개찰마감일: <fmt:formatDate value="${closeBidDt}" pattern="yyyy.MM.dd"/> )
									</c:if>
									<br/><c:if test="${!empty result.tplRecordZip}">(${result.tplRecordZip})${result.tplRecordAddress1}&nbsp;${result.tplRecordAddress2}</c:if>
									<c:if test="${result.tplCategory eq '기프티콘'}">
									<br/>(<c:forTokens var="giftNm" items="${result.tplEa}" delims="," varStatus="subSta">
										<c:forTokens var="giftNm2" items="${giftNm}" delims="_" varStatus="subSta2">
										    <c:if test="${subSta2.index eq 0}">
										    	<c:if test="${giftNm2 eq '1'}">커피</c:if>
												<c:if test="${giftNm2 eq '2'}">치킨</c:if>
												<c:if test="${giftNm2 eq '3'}">피자</c:if>
												<c:if test="${giftNm2 eq '4'}">베스킨라빈스</c:if>
												<c:if test="${giftNm2 eq '5'}">던킨</c:if>
												<c:if test="${giftNm2 eq '6'}">배달의민족</c:if>
												<c:if test="${giftNm2 eq '7'}">파리바게트</c:if>
												<c:if test="${giftNm2 eq '8'}">스타벅스</c:if>
												<c:if test="${giftNm2 eq '9'}">올리브영</c:if>
										    </c:if>
										    <c:if test="${subSta2.index eq 1}">${giftNm2 }</c:if>
										    
										</c:forTokens>
										<c:if test="${!subSta.last}">,</c:if>
									</c:forTokens>)
									</c:if>
									<c:if test="${result.tplCategory eq '쇼핑몰'}">
									<br/><br/><font color="green">(주문정보: ${result.tplEa})</font>
									</c:if>
									</td>
									<td>${result.tplRecordMemo}</td>
									<td class="txt_pad">${result.tplType=='1' ? "적립":"사용"}</td>
									<td class="txt_pad">
									<c:if test="${result.tplCategory eq '쇼핑몰' and result.tplState eq '1'}">
									<a href="javascript:smsSend('sms${status.index}');" name="sms${status.index}" asm-data="name=${result.tplRecordName}&hp=${result.tplRecordHp}&addr=(${result.tplRecordZip})${result.tplRecordAddress1}&addr2=${result.tplRecordAddress2}&ea=${result.tplEa}"><img src="${resourcePrefix}/images/common/icon/4171273_sms.png" width="25%" align="absmiddle" alt="문자" /></a>
									</c:if>
									<c:choose>
										<c:when test="${adminView eq 'Y'}">
										<select name="tpl_state_${status.index}" id="tpl_state_${status.index}" onchange="javascript:fn_point_write(this.value, '${result.tplIdx}', '${result.fkTplTmiId}','${result.fkTplMpNum}');">
										<option value="0" <c:if test="${result.tplState eq '0'}">selected</c:if>>신청완료</option>
					                    <option value="1" <c:if test="${result.tplState eq '1'}">selected</c:if>>처리중</option>
					                    <option value="2" <c:if test="${result.tplState eq '2'}">selected</c:if>>처리완료</option>
					                    <option value="3" <c:if test="${result.tplState eq '3'}">selected</c:if>>취소신청</option>
					                    <option value="4" <c:if test="${result.tplState eq '4'}">selected</c:if>>삭제처리</option>
										</select>
										</c:when>
										<c:otherwise>
										<c:if test="${result.tplState eq '0'}"><a href="#" class="btn27 btnBora27"><span>신청완료</span></a></c:if>
										<c:if test="${result.tplState eq '1'}"><a href="#" class="btn27 btnGreen27"><span>처리중</span></a></c:if>
										<c:if test="${result.tplState eq '2'}"><a href="#" class="btn27 btnRed27"><span>처리완료</span></a></c:if>
										<c:if test="${result.tplState eq '3'}"><a href="#" class="btn27 btnBase27"><span>취소신청</span></a></c:if>
										</c:otherwise>
									</c:choose>
									
									</td>
									<td class="bg">${result.tplRegdateStr}</td>
								</tr>
							</c:forEach>
							<c:if test="${empty  resultList}">
								<tr><td colspan="${adminView eq 'Y' ? '8':'6'}" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>
					</div>
					<!--[Table content area end]-->

                <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:350px; padding-top:10px; margin:auto;">
                        <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                    </div>
                    <!--[Paging end]-->
                </c:if>
                <c:if test="${adminStaff.idNum eq '0927' or adminStaff.idNum eq '0873' or adminStaff.idNum eq '0879' or adminStaff.idNum eq '0742'}">
                <table width="100%" style="margin-top:20px">
				<c:forEach items="${eventList}" var="result" varStatus="status">
				<tr>
					<td>업체명: ${result.mpCName}</td>
					<td>신청자: ${result.recordName}</td>
					<td>종목: ${result.giveaway}</td>
					<td>핸드폰: ${result.recordHp1}-${result.recordHp2}-${result.recordHp3}</td>
					<td>실행일자: ${result.winDt}</td>
				</tr>
				</c:forEach>
				</table>
				</c:if>

            </div>
            <!--[Content area end]-->
			</form>

        </div>
        <!--[body End]-->

    </td>
</tr>

</table>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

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
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
	  //조회
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	$('#divForm').attr('action','/admin/point/pointListFull.do');
			$('#divForm').submit();
		});
	    
		//검색어입력시
		$('input[name=searchTmi_name]').bind('keydown', function(e) {
			if (e.keyCode == 13) {
				fnGoPage(1);
			}
		});
	});
	
	//문자보내기
	function smsSend(smsIdx){
    	var data = $('[name="'+smsIdx+'"]').attr('asm-data');
		$('input[name="name"]').val(ASM.getParameter('name', data));
		$('input[name="hp"]').val(ASM.getParameter('hp', data));
		$('input[name="addr"]').val(ASM.getParameter('addr', data));
		$('input[name="addr2"]').val(ASM.getParameter('addr2', data));
		$('input[name="ea"]').val(ASM.getParameter('ea', data));
		ASM.ajax.post('/admin/point/pointSmsSend.json', {
  			data : $("#divForm").serialize(),
   			success : function(data,processResult) {   		
   				$("#ing_chk").val('');
   				fnGoPage(1);
  			}
  		});
	}
	
	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		$('#divForm').attr('action','/admin/point/pointListFull.do');
		$('#divForm').submit();
	}
	
	function fn_point_write(_tpl_state, _tpl_idx, _lid, fkTplMpNum) {
		//tpl_state = _type 처리상태요청구분
        if ($("#ing_chk").val() == '1') {
            alert('처리중입니다. 잠시만 기다려주시기 바랍니다.');
        }
        else {
        	 if (_tpl_state == "4") {
                 var result = confirm('정말로 삭제하시겠습니까?\n삭제 후 복원되지 않습니다.');
        	 }else{
        		 var result = confirm('정말로 변경처리하시겠습니까?\n수정 후 복원되지 않습니다.');
        	 }
        	 
            if (result) {
            	$("#ing_chk").val('1');
                $("#tpl_idx").val(_tpl_idx);                    
                $("#lid").val(_lid); //tmi_id
            	$("#tpl_state").val(_tpl_state);
                $("#mpNum").val(fkTplMpNum);
            	
            	
                if (_tpl_state != "4") {
                    _send_type = "2"; //수정처리
                }else {
                    _send_type = "3"; //삭제처리
                }                
                
                $("#send_type").val(_send_type);
                ASM.ajax.post('/admin/point/pointUpdate.json', {
          			data : $("#divForm").serialize(),
           			success : function(data,processResult) {   		
           				$("#ing_chk").val('');
           				fnGoPage(1);
          			}
          		});
            }
        }
    }
</script>

</body>
</html>
