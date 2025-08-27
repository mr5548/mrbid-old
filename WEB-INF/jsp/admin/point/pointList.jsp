<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트조회
 * @since 2015.10.06.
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
<link rel="stylesheet" href="/resources/admin/css/Popup_ad.css" type="text/css" />
</head>

<body>
<div class="ad_common_popup">
<div class="ad_common_popupcont">
<c:set var="adminView" value="N"/>
<c:if test="${adminStaff.name eq '박은광' or adminStaff.name eq '이하연' or adminStaff.name eq '관리자' or adminStaff.idNum eq '0927'}">
<c:set var="adminView" value="Y"/>
</c:if>
<table class="layout">
<tr>
    <td class="lay_td03" valign="top">
        <!--[body]-->
        <div class="body">
        	<div align="right"><a href="#" class="btn27 btnGray27" id="divClose"><span>X</span></a></div>	
            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">포인트조회</div>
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
                  	<label for="searchSalesManagerIdx">지급/신청구분:</label>
                    <select name="searchTpl_category" id="searchTpl_category" onchange="fnGoPage(1);">
                        <option value="" label="-전체-" />
                        <option value="회원가입" label="회원가입" <c:if test="${'회원가입' == search.searchTpl_category}"> selected</c:if> />
                        <option value="수수료납부" label="수수료납부" <c:if test="${'수수료납부' == search.searchTpl_category}"> selected</c:if> />
                        <option value="이행율" label="이행율" <c:if test="${'이행율' == search.searchTpl_category}"> selected</c:if> />
                        <option value="수수료" label="수수료" <c:if test="${'수수료' == search.searchTpl_category}"> selected</c:if> />
                        <option value="상품권" label="상품권" <c:if test="${'상품권' == search.searchTpl_category}"> selected</c:if> />
                        <option value="댓글" label="댓글" <c:if test="${'댓글' == search.searchTpl_category}"> selected</c:if> />
                    </select>
                   	<label for="searchBidinManagerIdx">지급/신청월:</label>
                    <input name="searchTpl_regdate" id="searchTpl_regdate" type="text" style="width:80px;" readonly="readonly" class="clendar" value="${search.searchTpl_regdate}"/>
                	<label for="searchBidinManagerIdx">업체명 검색:</label>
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
							<webcmm:combo items="${recordCountPerPageList }" type="select" name="recordCountPerPage" selected="${search.recordCountPerPage }" onchange="fnGoPage(1);"/>
							<a href="#" class="btn27 btnGray27" id="search_clear"><span>초기화</span></a>
						</div>
						<div class="clear"></div>
						<table class="table01" width="100%">
							<colgroup>
								<col style="width:50px;"/>
								<!-- <col style="width:90px;"/> -->
								<c:if test="${adminView eq 'Y'}">
								<col style="width:auto;"/>
								</c:if>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:auto;"/>
								<col style="width:120px;"/>
							</colgroup>
							<caption> 고객목록 </caption>
							<thead>
								<tr>
									<th scope="col">번호</th>
									<!-- <th scope="col">사용구분</th> -->
									<c:if test="${adminView eq 'Y'}">
									<th scope="col">업체명<br/>신청자명(휴대폰번호)</th>
									</c:if>
									<th scope="col">적립/사용내역<br/>신청자주소</th>
									<th scope="col">구분</th>
									<th scope="col">처리현황</th>
									<th scope="col" class="bg">처리일시</th>
								</tr>
							</thead>

							<tbody>
							<c:forEach items="${resultList}" var="result" varStatus="status">
								<tr>
									<td class="txt_pad"><asm.egov:pageItemNumber paginationInfo="${paginationInfo }" index="${status.index }" /></td>
									<%-- <td class="txt_pad">${result.tplType2}</td> --%>
									<c:if test="${adminView eq 'Y'}">
									<td class="txt_pad">${result.tmiName}</td>
									</c:if>
									<td class="txt_pad">${result.tplTxt}
									<c:choose>
									<c:when test="${result.tplCategory eq '수수료납부'}"><br/>${result.tplTxt2}</c:when>
									<c:when test="${result.tplContent ne ''}"><br/>${result.tplContent}</c:when>
									</c:choose>
									</td>
									<td class="txt_pad">${result.tplType=='1' ? "적립":"사용"}</td>
									<td class="txt_pad">
									<c:choose>
										<c:when test="${adminView eq 'Y'}">
										<select name="tpl_state_${status.index}" id="tpl_state_${status.index}" onchange="javascript:fn_point_write(this.value, '${result.tplIdx}', '${result.fkTplTmiId}');">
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
								<tr><td colspan="${adminView eq 'Y' ? '7':'6'}" class="txt_pad">해당 데이터가 없습니다.</td></tr>
							</c:if>
							</tbody>

						</table>

					</div>
					<!--[Table content area end]-->

                <%-- <c:if test="${not empty resultList}">
                    <!--[Paging]-->
                    <div id="paging" style="width:350px; padding-top:10px; margin:auto;">
                        <ui:pagination paginationInfo = "${paginationInfo}" type="text" jsFunction="fnGoPage" />
                    </div>
                    <!--[Paging end]-->
                </c:if> --%>

            </div>
            <!--[Content area end]-->
			</form>

        </div>
        <!--[body End]-->

    </td>
</tr>

</table>
</div>
</div>
<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
	$(document).ready( function() {
		//포인트조회 닫기
		$("#divClose").bind('click',function(e){
			e.preventDefault();
			$("#pointDiv").hide();
		});
		
		//달력
		ASM.comp.calendar($("#searchTpl_regdate"),{dateFormat: "yy-mm",showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
		
	    //조회
	    $('#search_btn').bind('click', function(e) {
	    	e.preventDefault();
			fnGoPage(1);
		});
	    
	  //조회
	    $('#search_clear').bind('click', function(e) {
	    	e.preventDefault();
	    	ASM.ajax.post('/admin/point/pointList.do?mpNum='+$("#mpNum").val(), {
	   			success : function(data) {   		
	   				$("#pointDiv").html(data);
	  			}
	  		});
		});
	    
		//검색어입력시
		$('input[name=searchTmi_name]').bind('keydown', function(e) {
			if (e.keyCode == 13) {
				fnGoPage(1);
			}
		});
	});

	//page이동
	function fnGoPage(pageIndex){
		$('#pageIndex').val(pageIndex);
		ASM.ajax.post('/admin/point/pointList.do', {
  			data : $("#divForm").serialize(),
   			success : function(data) {   		
   				$("#pointDiv").html(data);
  			}
  		});
	}
	
	function fn_point_write(_tpl_state, _tpl_idx, _lid) {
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
