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
        <form name="listForm" id="listForm" method="post" action="/admin/staff/adminStaffList.do">
        	<input type="hidden" name="pageIndex" value="${searchVO.pageIndex}" />
        	<input type="hidden" name="adminGroup" value="${searchVO.adminGroup}" />
        	<input type="hidden" name="adminPart" value="${searchVO.adminPart}" />
        	<input type="hidden" name="adminExist" value="${searchVO.adminExist}" />
        	<input type="hidden" name="searchCondition" value="${searchVO.searchCondition}" />
        	<input type="hidden" name="searchKeyword" value="${searchVO.searchKeyword}" />
        </form>
        <form name="modifyForm" id="modifyForm" method="post">
        <input type="hidden" name="idx" id="idx"  value="${detail.idx}" />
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
                    <caption>
                    목록
                    </caption>

                    <colgroup>
                    <col style="width:15%;"/>
                    <col style="width:auto;"/>
                    </colgroup>

                    <tbody>
                    <tr>
                        <th scope="row">소속</th>
                        <td>
		                    <select name="adminGroup" id="adminGroup" onchange="javascript:fnChangeAdminGroup(this.value);">
		                        <option value="" label="=소속=" />
		                        <c:forEach var="adminGroup" items="${adminGroupList}" varStatus="status">
		                            <option value="${adminGroup.number}" label="${adminGroup.groupName}" <c:if test="${adminGroup.number == searchVO.adminGroup}"> selected</c:if> />
		                        </c:forEach>
		                    </select>
                        </td>
                    </tr>
                     <tr>
                        <th scope="row">이름</th>
                        <td>
                            <input name="name" type="text" style="width:100px;" value="${detail.name}"  maxlength="15"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">사원번호</th>
                        <td>
                            <input name="idNum" id="idNum" type="text" style="width:100px;" value="${detail.idNum}" maxlength="4"/>
                            <input name="idNumOriginal" type="hidden"  value="${detail.idNum}"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">비밀번호</th>
                        <td>
                            <input name="password" type="password" style="width:200px;" value="${detail.password}" maxlength="32" />
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">부서/근무지</th>
                        <td>
                        	<div id="depart">
		                    <select name="adminPart" id="adminPart" style="width:100px">
		                        <option value="" label="-부서전체-"/>
		                        <c:forEach var="adminPart" items="${adminPartList}" varStatus="status">
		                            <option value="${adminPart.idx}" label="${adminPart.partName}" <c:if test="${adminPart.idx == detail.partNum}"> selected</c:if> />
		                        </c:forEach>
		                    </select>
		                    <select name="branch_number" style="width:100px">
		                        <option value="" label="-지사전체-"/>
		                        <option value="1" label="본사" <c:if test="${1 eq detail.branchNumber}"> selected</c:if> />
		                        <option value="2" label="아산지사" <c:if test="${2 eq detail.branchNumber}"> selected</c:if> />
		                        <option value="3" label="수원지사" <c:if test="${3 eq detail.branchNumber}"> selected</c:if> />
		                    </select>
		                    </div>
		                    
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">직급</th>
                        <td>
                            <webcmm:combo items="${positionList}" type="select"  name="position" id="position" selected="${detail.position }" />
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">결재라인</th>
                        <td>
                            <select name="confirm0" id="confirm0">
		                        <option value="0" label="-담당-" />
		                        <c:forEach var="rowList" items="${staffList}" varStatus="status">
		                            <option value="${rowList.idx}" label="${rowList.name}" <c:if test="${rowList.idx == detail.confirm0}"> selected</c:if> />
		                        </c:forEach>
		                    </select>
                            <select name="confirm1" id="confirm1">
		                        <option value="0" label="-과장/차장-" />
		                        <c:forEach var="rowList" items="${staffList}" varStatus="status">
		                            <option value="${rowList.idx}" label="${rowList.name}" <c:if test="${rowList.idx == detail.confirm1}"> selected</c:if> />
		                        </c:forEach>
		                    </select>
		                    <select name="confirm2" id="confirm2">
		                        <option value="0" label="-부장-" />
		                        <option value="74" label="박은광" <c:if test="${'74' == detail.confirm2}"> selected</c:if>></option>
		                        <option value="233" label="조화영" <c:if test="${'233' == detail.confirm2}"> selected</c:if>></option>
		                    </select>
		                    <select name="confirm3" id="confirm3">
		                        <option value="0" label="-이사-" />
		                        <option value="4" label="현성식" <c:if test="${'4' == detail.confirm3}"> selected</c:if>></option>
		                    </select>
		                    <select name="confirm4" id="confirm4">
		                        <option value="0" label="-대표이사-" />
		                        <option value="3" label="오영문학" <c:if test="${'3' == detail.confirm4}"> selected</c:if>></option>		                        
		                    </select>
                        </td>
                    </tr>
                   <tr>
                        <th scope="row">메뉴레벨</th>
                        <td>
                            <select name="adminLevel" id="adminLevel" >
                            <c:forEach items="${adminLevel}" var="row" varStatus="status">
                            <option value="${row.code}" label="${row.name}" <c:if test="${row.code == detail.level}"> selected</c:if> />
                            </c:forEach>
                            </select>
                        </td>
                    </tr>
                   <tr>
                        <th scope="row">낙찰인센율</th>
                        <td><input name="payRate" type="text" style="width:40px;" value="${detail.payRate}" maxlength="2"/>%</td>
                    </tr>
                    <tr>
                        <th scope="row">이메일</th>
                        <td>
                            <input name="email" type="text" style="width:200px;" value="${detail.email}" maxlength="100"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">전화번호</th>
                        <td>
                            <input name="tel" type="text" style="width:100px;" value="${detail.tel}" maxlength="26"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">휴대전화</th>
                        <td>
                            <input name="mobile" type="text" style="width:100px;" value="${detail.mobile}" maxlength="26"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">우편번호</th>
                        <td>
                        	<input type="hidden" name="zipcode" id="zipcode"/>
                            <input name="zipcode1" type="text" style="width:50px;" value="${detail.zipcode}" readonly="readonly"/>
                            -
                            <input name="zipcode2" type="text" style="width:50px;" value="${detail.zipcode2}" readonly="readonly"/>
							<span><a href="#" class="btn_open_bus_zip_code"><img src="${resourcePrefix}/images/common/an_btn_search_s.gif" align="absmiddle" alt="우편번호검색" /></a></span>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">주소</th>
                        <td>
                            <input name="addr1" type="text" style="width:250px;" value="${detail.addr1}" readonly="readonly"/>
                            <input name="addr2" type="text" style="width:250px;" value="${detail.addr2}"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">입사일</th>
                        <td><mr:formatDate var="regDate" type="long" value="${detail.regdate }" pattern="yyyy-MM-dd"/>
                            <input name="regDate" id="regDate" type="text" value="${regDate}" maxlength="10"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">퇴사일</th>
                        <td>
                            <input name="RetireDt" id="RetireDt" type="text" value="${detail.retireDt}" maxlength="10"/>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">부서장권한</th>
                        <td>
                            <input name="teamLeader" type="radio" value="Y" <c:if test="${detail.teamLeader eq 'Y'}">checked</c:if> /> 권한부여
                            <input name="teamLeader" type="radio" value="N" <c:if test="${detail.teamLeader eq 'N'}">checked</c:if> /> 권한없음
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">고용형태</th>
                        <td>
                            <input name="isStaffState" type="radio" value="regular" <c:if test="${detail.isstaffState eq 'regular'}">checked</c:if> /> 정직원
                            <input name="isStaffState" type="radio" value="trial" <c:if test="${detail.isstaffState eq 'trial'}">checked</c:if> /> 계약직
                            <input name="isStaffState" type="radio" value="etc" <c:if test="${detail.isstaffState eq 'etc'}">checked</c:if> /> 기타
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">상태</th>
                        <td>
                            <input name="isStaff" id="isStaff" type="radio" value="Y" <c:if test="${detail.isstaff eq 'Y'}">checked</c:if> /> 재직
                            <input name="isStaff" id="isStaff" type="radio" value="N" <c:if test="${searchVO.isStaff eq 'N' or detail.isstaff eq 'N'}">checked</c:if> /> 퇴사
                        </td>
                    </tr>
                    </tbody>

                    </table>

                </div>
                <!--[Table content area end]-->

                <!--[Button]-->
                <div style="margin:auto; padding-top:10px; width:100px; text-align:center;">
                    <a href="#" class="btn27 btnBase27 btn_modify"><span>저장</span></a>
                    <a href="#" class="btn27 btnGray27 btn_list"><span>취소</span></a>
                </div>
                <!--[Button end]-->

            </div>
            <!--[Content area end]-->

        </div>
        <!--[body End]-->
        </form>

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
<script src="http://dmaps.daum.net/map_js_init/postcode.v2.js"></script>
<script src="/resources/js/jquery.maskedinput.js" type="text/javascript"></script> 

<script type="text/javascript">
	$(document).ready( function() {
		
		//사번 마스킹
		$("#idNum").mask("9999");
		//입사일 마스킹
		$("#regDate").mask("9999-99-99");
		
		//퇴사일
		$("#RetireDt").mask("9999-99-99");

		ASM.comp.calendar($("#regDate, #RetireDt"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
	    
		// 사업장 주소 찾기 버튼 바인딩
		$('.btn_open_bus_zip_code').bind('click', function(e) {
			e.preventDefault();
			
			ASM.comp.addressPopup({
				oncomplete : function(data) {
					var fullAddr = ''; // 최종 주소 변수
	                var extraAddr = ''; // 조합형 주소 변수

	                // 사용자가 선택한 주소 타입에 따라 해당 주소 값을 가져온다.
	                if (data.userSelectedType === 'R') { // 사용자가 도로명 주소를 선택했을 경우
	                    fullAddr = data.roadAddress;

	                } else { // 사용자가 지번 주소를 선택했을 경우(J)
	                    fullAddr = data.jibunAddress;
	                }

	                // 사용자가 선택한 주소가 도로명 타입일때 조합한다.
	                if(data.userSelectedType === 'R'){
	                    //법정동명이 있을 경우 추가한다.
	                    if(data.bname !== ''){
	                        extraAddr += data.bname;
	                    }
	                    // 건물명이 있을 경우 추가한다.
	                    if(data.buildingName !== ''){
	                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
	                    }
	                    // 조합형주소의 유무에 따라 양쪽에 괄호를 추가하여 최종 주소를 만든다.
	                    //fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
	                }
	                
					$("input[name='zipcode1']").val(data.zonecode);
					//$("input[name='zipcode2']").val(data.postcode2);
					$("input[name='zipcode']").val(data.zonecode);
					$("input[name='addr1']").val(fullAddr);
					$("input[name='addr2']").val(extraAddr);
				}
			});
		});
	    
		
		//조회
		$('.btn_list').bind('click', function(e) {
			e.preventDefault();
			$("#listForm").submit();
		});
		
		//수정
		$('.btn_modify').bind('click', function(e) {
			e.preventDefault();
			
			if($('input[name=isStaff]:checked').val()=='N' ){
				retire($("#idx").val());
				
			}else{
				// ajax 전송
				$("#RetireDt").val("");
				ASM.ajax.post('/admin/staff/adminStaffUpdate.json', {
					enableMessage: true,
					formSelector : '#modifyForm',
					before : function() {
						return confirm('저장 하시겠습니까?')	;
					},
					success : function(data, processResult) {
						//console.log(data);
						$("#listForm").submit();
					},
					fail : function(data, processResult) {
						//console.log(data);
					},
					validate : {
						rules : {
							adminGroup : { required : true},
							name : { required : true },
							idNum : { required: true},
							password : { required: true },
							adminPart : { required: true },
							position : { required: true },
							payRate : { required: true, digits:true },
							email : { email: true },
							tel : { phone: true },
							mobile : { mobile: true },
							teamLeader : { required: true },
							isStaffState : { required: true },
							isStaff : { required: true } 
						}
					}
				});
			}
		});
	
	});
	
	//퇴사처리
	function retire(idxNum) {
		if($("#RetireDt").val()==""){
			alert("퇴사일 선택하세요");
		}else{
			ASM.ajax.get('/admin/staff/adminStaffRetire.json', {
				data   :{idx : idxNum,
					RetireDt : $("#RetireDt").val()},
				before : function() {
					return confirm('퇴사처리 하시겠습니까?');
				},
				success : function(data, processResult) {
					
					ASM.send(processResult.returnUrl);
				
				}

			});
		}

	}


	//소속그룹 변경시 부서 자동검색
	function fnChangeAdminGroup(adminGroupNum) {
		
		if(adminGroupNum == ''){
			return false;
		}
		
		try {
			
			ASM.ajax.get('/admin/staff/adminPart.json', {
				data  : { adminGroup:adminGroupNum},
				enableMessage :false,
				before : function() {
					$("#adminPart").remove();
					return true;
				},
				success : function(data, processResult) {
					var adminPartList = data.adminPartList;
					
					if (adminPartList.length > 0) {
						
						var $select = $('<select/>');
						
						// 부서 셀렉트 박스 생성
						$select.attr({
							name : 'adminPart',
							id : 'adminPart'
						});
						
						$select.append($('<option/>').attr({ value : '' }).text('-부서전체-'));
						
						for (var i = 0; i < adminPartList.length; i++) {
							
							// 부서개수만큼 옵션 생성
							var adminPart = adminPartList[i];
							var $option = $('<option />');
							
							$option.attr({
								value : adminPart.idx
							}).text(adminPart.partName);
							
							$select.append($option);
						}
						
						$('#depart').html($select);
				}else{
					$('#depart').html("부서가 없습니다.");
				}
			}
		
			});
		} catch (e) {
			console.log(e);
		}
}

</script>

</body>
</html>
