<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content"  class="Middle">
		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;회원가입</p>
            </div>

		</div> <!-- //navi -->
	

		<%-- <div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]-->
			<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" />
			<!--[Left end]--> --%>
			
			<div class="content_box add_cont">

			<!--[Body]-->
			<div class="fl Sub_body_cont">

				<%-- <div class="Sub_body015 fr">회원센터 &gt; 회원가입</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/member/mr_title_member03.gif" alt="회원가입" />
				</div> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				
				<div class="content_box add_cont">

					<form name="myInfoForm" id="myInfoForm" method="post" action="/mypage/myinfo/update.do" >
						<input type="hidden" name="mpMemberType" value="company" />
						<input type="hidden" name="mpCType" value="1" />
						
						<div class="content_ico_div5">
							<img src="${resourcePrefix }/images/member/mr_title_member08.gif" alt="기본정보" />
						</div>

						<div class="div_margin7">
						
							<table width="100%" class="table07">
	
								<caption>
									기본정보 등록
								</caption>
	
								<tbody>
									<tr>
										<th scope="row" width="25%">아이디</th>
										<td>${memberInfo.mpId }</td>
									</tr>
									<tr>
										<th scope="row" width="25%">비밀번호</th>
										<td>
											<input name="oldMpPw" id="oldMpPw" type="password" />
											(4자이상~12자이하 영문자/숫자/특수문자)
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">새비밀번호</th>
										<td>
											<input name="mpPw" id="mpPw" type="password" />
											(4자이상~12자이하 영문자/숫자/특수문자)
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">비밀번호확인</th>
										<td>
											<input name="mpPwCheck" id="mpPwCheck" type="password" />
											(4자이상~12자이하 영문자/숫자/특수문자)
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">가입목적</th>
										<td>
											<webcmm:combo type="radio" items="${mpLevelSelect }" name="mpLevel" id="mpLevel" selected="${memberInfo.mpLevel }" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">업체명</th>
										<td>
											<input name="mpCName" type="text" value="${memberInfo.mpCName }" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">사업자등록번호</th>
										<td>
											<c:if test="${!empty memberInfo.mpBusyNum }">
												<c:set var="mpBusyNum" value="${fn:replace(memberInfo.mpBusyNum,'-','') }" />
											</c:if>
											<input id="mpBusyNum1" name="mpBusyNum1" type="text" maxlength="3" value="${fn:substring(mpBusyNum,0,3)}" />
											-
											<input id="mpBusyNum2" name="mpBusyNum2" type="text" maxlength="2" value="${fn:substring(mpBusyNum,3,5)}" />
											-
											<input id="mpBusyNum3" name="mpBusyNum3" type="text" maxlength="5" value="${fn:substring(mpBusyNum,5,10)}" />
											<input type="hidden" name="mpBusyNum" id="mpBusyNum" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">대표자성명</th>
										<td>
											<input name="mpPresident" type="text" value="${memberInfo.mpPresident }" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">대표자 휴대폰번호</th>
										<td>
											<c:if test="${!empty memberInfo.mpBusyNum }">
												<c:set var="mpPresidentHp" value="${fn:split(memberInfo.mpPresidentHp,'-') }" />
												<c:set var="mpPresidentHp1" value="${mpPresidentHp[0] }" />
												<c:set var="mpPresidentHp2" value="${mpPresidentHp[1] }" />
												<c:set var="mpPresidentHp3" value="${mpPresidentHp[2] }" />
											</c:if>
											<input id="mpPresidentHp1" name="mpPresidentHp1" type="text" maxlength="3" value="${mpPresidentHp1 }" />
											-
											<input id="mpPresidentHp2" name="mpPresidentHp2" type="text" maxlength="4" value="${mpPresidentHp2 }" />
											-
											<input id="mpPresidentHp3" name="mpPresidentHp3" type="text" maxlength="4" value="${mpPresidentHp3 }" />
											<input name="mpPresidentHp" id="mpPresidentHp" type="hidden" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">담당자성명</th>
										<td>
											<input name="mpManagerName" type="text" value="${memberInfo.mpManagerName }" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">담당자 전화번호</th>
										<td>
											<c:if test="${!empty memberInfo.mpBusyNum }">
												<c:set var="mpManagerTel" value="${fn:split(memberInfo.mpManagerTel,'-') }" />
												<c:set var="mpManagerTel1" value="${mpManagerTel[0] }" />
												<c:set var="mpManagerTel2" value="${mpManagerTel[1] }" />
												<c:set var="mpManagerTel3" value="${mpManagerTel[2] }" />
											</c:if>
											<input id="mpManagerTel1" name="mpManagerTel1" type="text" maxlength="4" value="${mpManagerTel1 }" />
											-
											<input id="mpManagerTel2" name="mpManagerTel2" type="text" maxlength="4" value="${mpManagerTel2 }" />
											-
											<input id="mpManagerTel3" name="mpManagerTel3" type="text" maxlength="4" value="${mpManagerTel3 }" />
											<input type="hidden" name="mpManagerTel" id="mpManagerTel" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">담당자 휴대폰번호</th>
										<td>
											<c:if test="${!empty memberInfo.mpBusyNum }">
												<c:set var="mpManagerHp" value="${fn:split(memberInfo.mpManagerHp,'-') }" />
												<c:set var="mpManagerHp1" value="${mpManagerHp[0] }" />
												<c:set var="mpManagerHp2" value="${mpManagerHp[1] }" />
												<c:set var="mpManagerHp3" value="${mpManagerHp[2] }" />
											</c:if>
											<input id="mpManagerHp1" name="mpManagerHp1" type="text" maxlength="3" value="${mpManagerHp1 }" />
											-
											<input id="mpManagerHp2" name="mpManagerHp2" type="text" maxlength="4" value="${mpManagerHp2 }" />
											-
											<input id="mpManagerHp3" name="mpManagerHp3" type="text" maxlength="4" value="${mpManagerHp3 }" />
											<input type="hidden" name="mpManagerHp" id="mpManagerHp" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">담당자 FAX</th>
										<td>
											<c:if test="${!empty memberInfo.mpManagerFax }">
												<c:set var="mpManagerFax" value="${fn:split(memberInfo.mpManagerFax,'-') }" />
												<c:set var="mpManagerFax1" value="${mpManagerFax[0] }" />
												<c:set var="mpManagerFax2" value="${mpManagerFax[1] }" />
												<c:set var="mpManagerFax3" value="${mpManagerFax[2] }" />
											</c:if>
											<input id="mpManagerFax1" name="mpManagerFax1" type="text" maxlength="4" value="${mpManagerFax1 }" />
											-
											<input id="mpManagerFax2" name="mpManagerFax2" type="text" maxlength="4" value="${mpManagerFax2 }" />
											-
											<input id="mpManagerFax3" name="mpManagerFax3" type="text" maxlength="4" value="${mpManagerFax3 }" />
											<input type="hidden" name="mpManagerFax" id="mpManagerFax" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">담당자 이메일주소</th>
										<td>
											<c:if test="${!empty memberInfo.mpManagerEmail }">
												<c:set var="mpManagerEmail" value="${fn:split(memberInfo.mpManagerEmail,'@') }" />
												<c:set var="mpManagerEmail1" value="${mpManagerEmail[0] }" />
												<c:set var="mpManagerEmail2" value="${mpManagerEmail[1] }" />
											</c:if>
											<input id="mpManagerEmail1" name="mpManagerEmail1" type="text" value="${mpManagerEmail1 }" />
											@
											<input id="mpManagerEmail2" name="mpManagerEmail2" type="text" value="${mpManagerEmail2 }" />
	
											<webcmm:combo items="${emailSelect }" type="select" id="emailSelect" />
											
											<input type="hidden" name="mpManagerEmail" id="mpManagerEmail" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">사업장 우편번호</th>
										<td>
											<c:if test="${!empty memberInfo.mpBusZipcode }">
												<c:set var="mpBusZipcode" value="${fn:split(memberInfo.mpBusZipcode,'-') }" />
												<c:set var="mpBusZipcode1" value="${mpBusZipcode[0] }" />
												<c:set var="mpBusZipcode2" value="${mpBusZipcode[1] }" />
											</c:if>
											<input id="mpBusZipcode1" name="mpBusZipcode1" type="text" maxlength="5" value="${mpBusZipcode1 }" />
											-
											<input id="mpBusZipcode2" name="mpBusZipcode2" type="text" maxlength="3" value="${mpBusZipcode2 }" />
											<input name="mpBusZipcode" id="mpBusZipcode" type="hidden" />
											<a href="#" class="btn_open_bus_zip_code"><img src="${resourcePrefix }/images/common/mr_btn_postsearch.gif" align="absmiddle" alt="우편번호검색" /></a>
											
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">사업장 주소</th>
										<td>
											<div class="div_margin3">
												<input name="mpBusAddr1" id="mpBusAddr1" type="text" value="${memberInfo.mpBusAddr1 }" style="width:400px;" />
											</div>
											<div class="">
												<input name="mpBusAddr2" id="mpBusAddr2" type="text" value="${memberInfo.mpBusAddr2 }" style="width:400px;" />
											</div>
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">우편물수령지 우편번호</th>
										<td>
											<c:if test="${!empty memberInfo.mpPerZipcode }">
												<c:set var="mpPerZipcode" value="${fn:split(memberInfo.mpPerZipcode,'-') }" />
												<c:set var="mpPerZipcode1" value="${mpPerZipcode[0] }" />
												<c:set var="mpPerZipcode2" value="${mpPerZipcode[1] }" />
											</c:if>
											<input name="mpPerZipcode1" id="mpPerZipcode1" type="text" maxlength="5" value="${mpPerZipcode1 }" />
											-
											<input name="mpPerZipcode2" id="mpPerZipcode2" type="text" maxlength="3" value="${mpPerZipcode2 }" />
											<input name="mpPerZipcode" id="mpPerZipcode" type="hidden" />
											<a href="#" class="btn_open_per_zip_code"><img src="${resourcePrefix }/images/common/mr_btn_postsearch.gif" align="absmiddle" alt="우편번호검색" /></a>
											<a href="#" class="btn_address_copy"><img src="${resourcePrefix }/images/common/mr_btn_addok.gif" align="absmiddle" alt="주소지 상동" /></a>
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">우편물수령지 주소</th>
										<td>
											<div class="div_margin3">
												<input name="mpPerAddr1" id="mpPerAddr1" type="text" value="${memberInfo.mpPerAddr1 }" style="width:400px;" />
											</div>
											<div class="">
												<input name="mpPerAddr2" id="mpPerAddr2" type="text" value="${memberInfo.mpPerAddr2 }" style="width:400px;" />
											</div>
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">보유면허등록</th>
										<td height="auto">
											<div>
												<a href="#" class="btn_add_license"><img src="${resourcePrefix }/images/common/mr_btn_add.gif" align="absmiddle" alt="추가하기" /></a>
											</div>
	
											<!--[보유면허 목록]-->
											<c:choose>
												<c:when test="${!empty memberInfo.mpConCode }">
													<c:set var="mpConCodeArr" value="${fn:split(memberInfo.mpConCode, '/') }" />
													<c:forEach var="mpConCode" items="${mpConCodeArr }" varStatus="mpConCodeStatus">
														<div class="div_margin10 div_margin14 licenseItem">
															<select name="part" style="width:80px;">
																<option value="0">시설</option>
															</select>
															<%-- <webcmm:combo type="select" items="${licenseSelect }" name="license" style="width:200px;" selected="${mpConCode }" /> --%>
															
															<select name="license" style="width:200px;">
															<c:forEach var="licenseCode" items="${licenseSelect}" varStatus="status">
															<option value="${licenseCode.code}" ${licenseCode.code eq mpConCode ? "selected":""} ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
															</c:forEach>
															</select>
				
															<a href="#" class="btn_del_license"><img src="${resourcePrefix }/images/common/mr_btn_cancel2.gif" align="absmiddle" alt="취소" /></a>
														</div>
													</c:forEach>
												</c:when>
												<c:otherwise>
													<div class="div_margin10 div_margin14 licenseItem">
														<select name="part" style="width:80px;">
															<option value="0">시설</option>
														</select>
			
														<%-- <webcmm:combo type="select" items="${licenseSelect }" name="license" style="width:200px;" /> --%>
														<select name="license" style="width:200px;">
														<c:forEach var="licenseCode" items="${licenseSelect}" varStatus="status">
														<option value="${licenseCode.code}" ${(4999>=licenseCode.code and licenseCode.code >= 4989) or (6203>=licenseCode.code and licenseCode.code >=6201) ? 'style="color:red"':''}>${licenseCode.name}</option>
														</c:forEach>
														</select>
			
														<a href="#" class="btn_del_license"><img src="${resourcePrefix }/images/common/mr_btn_cancel2.gif" align="absmiddle" alt="취소" /></a>
													</div>
												</c:otherwise>
											</c:choose>
											<!--[보유면허 목록 end]-->
	
										</td>
									</tr>
								</tbody>
	
							</table>
						</div>
	
						<div class="content_ico_div5">
							<img src="${resourcePrefix }/images/member/mr_title_member09.gif" alt="추가정보" />
						</div>
	
						<div class="div_margin11">
							<table width="100%" class="table07">
	
								<caption>
									추가정보 등록
								</caption>
	
								<tbody>
									<tr>
										<th scope="row" width="25%">조달청 등록여부</th>
										<td>
											<webcmm:combo items="${regSelect }" name="mpG2b" id="mpG2b" type="radio" selected="${memberInfo.mpG2b }" />
											(조달청 등록 및 전자입찰기관 등록대행 서비스를 받아 보실 수 있습니다.)
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">대표자SMS 수신여부</th>
										<td>
											<webcmm:combo items="${receiveSelect }" name="presidentSms" id="presidentSms" type="radio" selected="${memberInfo.presidentSms }" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">담당자SMS 수신여부</th>
										<td>
											<webcmm:combo items="${receiveSelect }" name="mpReceiveSms" id="mpReceiveSms" type="radio" selected="${memberInfo.mpReceiveSms }" />
										</td>
									</tr>
									<tr>
										<th scope="row" width="25%">FAX 수신여부</th>
										<td>
											<webcmm:combo items="${receiveSelect }" name="mpReceiveFax" id="mpReceiveFax" type="radio" selected="${memberInfo.mpReceiveFax }" />
										</td>
									</tr>
								</tbody>
	
							</table>
						</div>
					
					</form>

					<div style="width:134px; margin:auto;">
						<a href="###" class="btn_join_confirm"><img src="${resourcePrefix }/images/common/mr_btn_confirm.gif" alt="확인" /></a>
						<a href="/join/intro.do"><img src="${resourcePrefix }/images/common/mr_btn_cancel.gif" alt="취소" /></a>
					</div>

				</div>

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<!-- <div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script src="http://dmaps.daum.net/map_js_init/postcode.v2.js"></script>

<script type="text/javascript">
$(document).ready(function() {
	
	// 이메일 선택 바인딩
	$('#emailSelect').bind('change', function(e) {
		
		var value = $(this).val();
		
		if (value != '') {
			if (value == 'direct') {
				$('#mpManagerEmail2').val('').focus();
			} else {
				$('#mpManagerEmail2').val(value).focus();
			}
		}
	});
	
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
                
				$("#mpBusZipcode1").val(data.zonecode);
				//$("#mpBusZipcode2").val(data.address2);
				$("#mpBusAddr1").val(fullAddr);
				$("#mpBusAddr2").val(extraAddr);
			}
		});
	});
	
	// 우편물수령지 주소 찾기 버튼 바인딩
	$('.btn_open_per_zip_code').bind('click', function(e) {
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
                
				$("#mpPerZipcode1").val(data.zonecode);
				//$("#mpPerZipcode2").val(data.address2);
				$("#mpPerAddr1").val(fullAddr);
				$("#mpPerAddr2").val(extraAddr);
			}
		});
	});
	
	// 주소지 상동 버튼 바인딩
	$('.btn_address_copy').bind('click', function(e) {
		e.preventDefault();

		$("#mpPerZipcode1").val($("#mpBusZipcode1").val());
		$("#mpPerZipcode2").val($("#mpBusZipcode2").val());
		$("#mpPerAddr1").val($("#mpBusAddr1").val());
		$("#mpPerAddr2").val($("#mpBusAddr2").val());
	});
	
	// 라이센스 추가 버튼 바인딩
	$('.btn_add_license').bind('click', function(e) {
		e.preventDefault();
		
		var $licenseItem = $('.licenseItem:first').clone();		
		$licenseItem.find('select[name=license]').val('');

		// 라이센스 삭제 버튼 바인딩
		$licenseItem.find('.btn_del_license').bind('click', function(e) {
			e.preventDefault();
			deleteLicense(this);
		});
		
		$licenseItem.insertAfter('.licenseItem:last');
	});
	
	// 라이센스 삭제 버튼 바인딩
	$('.btn_del_license').bind('click', function(e) {
		e.preventDefault();
		deleteLicense(this);
	});

	// 회원 가입 버튼 바인딩
	$('.btn_join_confirm').bind('click', function(e) {
		e.preventDefault();
		
		// 분리된 데이터 조합
		// 1. 사업자등록번호
		ASM.util.joinInputTo('#mpBusyNum', '-', '#mpBusyNum1', '#mpBusyNum2', '#mpBusyNum3');
		// 2. 대표자 휴대폰번호
		ASM.util.joinInputTo('#mpPresidentHp', '-', '#mpPresidentHp1', '#mpPresidentHp2', '#mpPresidentHp3');
		// 3. 담당자 전화번호 
		ASM.util.joinInputTo('#mpManagerTel', '-', '#mpManagerTel1', '#mpManagerTel2', '#mpManagerTel3');
		// 4. 담당자 휴대폰번호 
		ASM.util.joinInputTo('#mpManagerHp', '-', '#mpManagerHp1', '#mpManagerHp2', '#mpManagerHp3');
		// 5. 담당자 FAX 
		ASM.util.joinInputTo('#mpManagerFax', '-', '#mpManagerFax1', '#mpManagerFax2', '#mpManagerFax3');
		// 6. 담당자 이메일주소 
		ASM.util.joinInputTo('#mpManagerEmail', '@', '#mpManagerEmail1', '#mpManagerEmail2');
		// 7. 사업장 우편번호 
		//ASM.util.joinInputTo('#mpBusZipcode', '-', '#mpBusZipcode1', '#mpBusZipcode2');
		$('#mpBusZipcode').val($('#mpBusZipcode1').val());
		// 8. 우편물수령지 우편번호 
		//ASM.util.joinInputTo('#mpPerZipcode', '-', '#mpPerZipcode1', '#mpPerZipcode2');
		$('#mpPerZipcode').val($('#mpPerZipcode1').val());
		
		// ajax 전송
		ASM.ajax.post('/mypage/myinfo/update.json', {
			formSelector : '#myInfoForm',
			enableMessage : false,
			success : function(data, processResult) {
				alert('회원 정보가 수정되었습니다.');
				ASM.send('/');
			},
			fail : function(data, processResult) {
				if (processResult.resultCode == 703) {
					alert('기존 비밀번호가 틀립니다.');
					$('#oldMpPw').focus();
				} else {
					alert(processResult.message);
				}
			},
			validate : {
				rules : {
					mpId : { required : true, validId : true, },
					oldMpPw : { required : true, validPassword : true },
					mpPw : { validPassword : true },
					mpPwCheck : { validPassword : true, equalTo : '#mpPw' },
					mpLevel : { required : true },
					mpCName : { required : true },
					 mpBusyNum1 : { required: true, digits: true },
					mpBusyNum2 : { required: true, digits: true },
					mpBusyNum3 : { required: true, digits: true }, 
					mpBusyNum : { bssn : true },
					mpPresident : { required: true },
					mpPresidentHp1 : { required: true, digits: true },
					mpPresidentHp2 : { required: true, digits: true },
					mpPresidentHp3 : { required: true, digits: true },
					mpPresidentHp : { mobile: true },
					mpManagerName : { required: true },
					mpManagerTel1 : { required: true, digits: true },
					mpManagerTel2 : { required: true, digits: true },
					mpManagerTel3 : { required: true, digits: true },
					mpManagerTel : { phone: true },
					mpManagerHp1 : { required: true, digits: true },
					mpManagerHp2 : { required: true, digits: true },
					mpManagerHp3 : { required: true, digits: true },
					mpManagerHp : { mobile: true },
					mpManagerFax1 : { required: true, digits: true },
					mpManagerFax2 : { required: true, digits: true },
					mpManagerFax3 : { required: true, digits: true },
					mpManagerFax : { fax: true },
					mpManagerEmail1 : { required: true },
					mpManagerEmail2 : { required: true },
					mpManagerEmail : { email: true },
					mpBusZipcode1 : { required: true, digits: true },
					//mpBusZipcode2 : { required: true, digits: true },
					//mpBusZipcode : { zipcode: true },
					mpBusZipcode : { required: true },
					mpBusAddr1 : { required: true },
					mpBusAddr2 : { required: true },
					mpPerZipcode1 : { required: true, digits: true },
					//mpPerZipcode2 : { required: true, digits: true },
					mpPerZipcode : { required: true },
					mpPerAddr1 : { required: true },
					mpPerAddr2 : { required: true }
				}
			}
		});
	});
	
	// 라이센스 삭제
	function deleteLicense(obj) {

		// 최소 1개는 있어야함.. 추가 버튼할때 사용해야 하므로..
		if ($('.licenseItem').length == 1) {
			alert('더이상 삭제할 수 없습니다.');
			return false;
		}
		
		$(obj).parents('.licenseItem').remove();
	}
});
</script>
</body>
</html>