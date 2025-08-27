<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<jsp:include page="/WEB-INF/jsp/common/layout/includeAdminHead.jsp" />
<script type="text/javascript" src="/resources/js/XmlScript.js"></script>

<!-- jQuery datepicker -->
<link rel="stylesheet" href="http://code.jquery.com/ui/1.8.18/themes/base/jquery-ui.css" type="text/css" media="all" />
<script src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js" type="text/javascript"></script>
<script src="http://code.jquery.com/ui/1.8.18/jquery-ui.min.js" type="text/javascript"></script>

<SCRIPT type="text/javaScript" language="javascript" defer="defer">
$(document).ready( function() {
    $("#licenseDate").datepicker( {
        inline: true,
        dateFormat: "yy-mm-dd",    /* 날짜 포맷 */
        prevText: 'prev',
        nextText: 'next',
        showButtonPanel: true,    /* 버튼 패널 사용 */
        changeMonth: true,        /* 월 선택박스 사용 */
        changeYear: true,        /* 년 선택박스 사용 */
        showOtherMonths: true,    /* 이전/다음 달 일수 보이기 */
        selectOtherMonths: true,    /* 이전/다음 달 일 선택하기 */
        showOn: "button",
        buttonImage: "${resourcePrefix}/images/common/an_btn_cal_s.gif",
        buttonImageOnly: true,
        minDate: '-30y',
        closeText: '닫기',
        currentText: '오늘',
        showMonthAfterYear: true,        /* 년과 달의 위치 바꾸기 */
        /* 한글화 */
        monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
        monthNamesShort : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
        dayNames : ['일', '월', '화', '수', '목', '금', '토'],
        dayNamesShort : ['일', '월', '화', '수', '목', '금', '토'],
        dayNamesMin : ['일', '월', '화', '수', '목', '금', '토'],
        showAnim: 'slideDown',
        /* 날짜 유효성 체크 */
        onClose: function( selectedDate ) {
        //$('#fromDate').datepicker("option","minDate", selectedDate);
        }
    });
    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
});
</SCRIPT>
<!-- jQuery datepicker End -->

<style type="text/css">
.table100 {
	padding: 5px;
	border-width: 1px;
	border-style: outset;
	border-color: #75b3f2;
	border-collapse: collapse;
	background-color: transparent;
}
.table100 th {
	padding: 5px;
	border-width: 1px;
	border-style: inset;
	border-color: #75b3f2;
	background-color: #ecf6ff;
}
.table100 td {
	padding: 5px;
	border-width: 1px;
	border-style: inset;
	border-color: #75b3f2;
	background-color: white;
}
.table100 tbody .tbg {
	color:#0f79aa;
	background:#ecf6ff;
	text-align:center;
	font-weight:bold;
}
.table100 tbody .thb {
	border-right:none;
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

		<form name="modifyForm" method="post" target="_self">
		<input type="hidden" name="mpId" value="${mpId}">
		<input type="hidden" name="mpNum" value="${mpNum}">
		<input type="hidden" name="idx" value="">
        <input type=hidden name="pageIndex" id="pageIndex" />
        <!--[body]-->
        <div class="body">

            <!--[Local Map]-->
            <div class="localmap_box">
                <span  id="showMenu" class="fl cur"><img  src="${resourcePrefix}/images/common/an_btn_leftclose.gif" alt="메뉴닫기" /></span><!--[펼쳤을때]-->

                <div class="localmap">회원관리 > 고객관리</div>
                <div class="clear"></div>

            </div>
            <!--[Local Map End]-->

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">고객관리</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

				<!--[Content area]-->
				<div class="cont_box">

					<!--[Table content area]-->
					<div class="table_box">

						<div style="margin-bottom:10px;">
							<div class="fl fb">[업체정보]</div>
							<div class="fr">
								<input type="radio" name="mpFlag" value="0" <c:if test="${detail.mpFlag eq '0'}"> checked</c:if>> <span class="gray">정상업체</span>
								<input type="radio" name="mpFlag" value="1" <c:if test="${detail.mpFlag eq '1'}"> checked</c:if>> <span class="blue">신규업체</span>
								<input type="radio" name="mpFlag" value="2" <c:if test="${detail.mpFlag eq '2'}"> checked</c:if>> <span class="brown">정지대기업체</span>
								<input type="radio" name="mpFlag" value="3" <c:if test="${detail.mpFlag eq '3'}"> checked</c:if>> <span class="red">임의투찰업체</span>
								<input type="radio" name="mpFlag" value="4" <c:if test="${detail.mpFlag eq '4'}"> checked</c:if>> <span class="green">경영상태감점업체</span>
							</div>
							<div class="clear" style="margin-bottom:10px;"></div>

							<table width="100%" class="table100">
								<caption>
								목록
								</caption>

								<tbody>
									<tr>
										<td class="tbg" width="10%">업체명</td>
										<td><a href="javascript: go_Clientwrite(4604);">${detail.mpCName}</a> (ID : ${detail.mpId} / PW : ${detail.mpPw})</td>
										<td class="tbg" width="10%">사업자번호</td>
										<td class="thb">${detail.mpBusyNum}</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">업태</td>
										<td>${detail.mpCKindType}</td>
										<td class="tbg" width="10%">대표자</td>
										<td class="thb">${detail.mpPresident}</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">담당자</td>
										<td>${detail.mpManagerName}</td>
										<td class="tbg" width="10%">전화</td>
										<td class="thb">${detail.mpPhone}</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">팩스</td>
										<td>${detail.mpFax}</td>
										<td class="tbg" width="10%">휴대폰</td>
										<td class="thb">${detail.mpHp}</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">전자우편</td>
										<td>${detail.mpMail}</td>
										<td class="tbg" width="10%">주소</td>
										<td class="thb">${detail.mpPerAddr}</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">지역</td>
										<td><input name="sido" type="text" style="width:100px;" value="${clientServiceDetail.sido}"></td>
										<td class="tbg" width="10%">관내</td>
										<td class="thb"><input name="gugun" type="text" style="width:100px;" value="${clientServiceDetail.gugun}"></td>
									</tr>
									<tr>
										<td class="tbg" width="10%">의뢰일자</td>
										<td>
											<input name="regYear" type="text" style="width:70px;" value="${clientServiceDetail.regYear}"> 년
											<input name="regMonth" type="text" style="width:50px;" value="${clientServiceDetail.regMonth}"> 월
											<input name="regDay" type="text" style="width:50px;" value="${clientServiceDetail.regDay}"> 일
										</td>
										<td class="tbg" width="10%">종류</td>
										<td class="thb">

											<select name="initialCost" id="initialCost">
												<OPTION>=상품명=</OPTION>
												<c:forEach var="initialCost" items="${initialCostList}" varStatus="status">
													<option value="${initialCost.price}^${initialCost.bidpay}_${initialCost.name}_${initialCost.period}" label="${initialCost.name}" <c:if test="${initialCost.name == detail.initialCostName}"> selected</c:if> />
												</c:forEach>
											</select>
											<select name="commission" id="commission">
												<OPTION>====</OPTION>
												<c:forEach var="commission" items="${commissionList}" varStatus="status">
													<option value="${commission.code}" label="${commission.name}" <c:if test="${commission.code eq detail.commission}"> selected</c:if> />
												</c:forEach>
											</select>
											%
											<select name="vat" id="vat">
												<OPTION>====</OPTION>
												<c:forEach var="vat" items="${vatList}" varStatus="status">
													<option value="${vat.code}" label="${vat.name}" <c:if test="${vat.code eq detail.vat}"> selected</c:if> />
												</c:forEach>
											</select>
										</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">면허</td>
										<td>
											<input type="radio" name="licenseCount" value="1" <c:if test="${clientServiceDetail.licenseCount eq '1'}"> checked</c:if>> 1종
											<input type="radio" name="licenseCount" value="2" <c:if test="${clientServiceDetail.licenseCount eq '2'}"> checked</c:if>> 2종
											<input type="radio" name="licenseCount" value="3" <c:if test="${clientServiceDetail.licenseCount eq '3'}"> checked</c:if>> 3종
											<input type="radio" name="licenseCount" value="4" <c:if test="${clientServiceDetail.licenseCount eq '4'}"> checked</c:if>> 4종
											<input type="radio" name="licenseCount" value="5" <c:if test="${clientServiceDetail.licenseCount eq '5'}"> checked</c:if>> 5종
											<input type="radio" name="licenseCount" value="0" <c:if test="${clientServiceDetail.licenseCount eq '0'}"> checked</c:if>> <span class="fb">기타</span>
										</td>
										<td class="tbg" width="10%">종료일</td>
										<td class="thb">${detail.mpEndTime}</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">협회가입여부</td>
										<td>
											<input name="mpStat3" type="radio" value="YES" <c:if test="${detail.mpStat3 eq 'YES'}"> checked</c:if>> 가입
											<input name="mpStat3" type="radio" value="NO" <c:if test="${detail.mpStat3 eq 'NO'}"> checked</c:if>> <span class="fb">미가입</span>
										</td>
										<td class="tbg" width="10%">정보이용등록</td>
										<td class="thb">
											<input name="mpStat4" type="radio" value="YES" <c:if test="${detail.mpStat4 eq 'YES'}"> checked</c:if>> <span class="fb">등록</span>
											<input name="mpStat4" type="radio" value="NO" <c:if test="${detail.mpStat4 eq 'NO'}"> checked</c:if>> 미등록
										</td>
									</tr>
									<tr>
										<td class="tbg" width="10%">특이사항</td>
										<td colspan="3" class="thb">
											<input name="mpAdminMemo" type="text" style="width:98%;" value="${detail.mpAdminMemo}">
										</td>
									</tr>
									<tr>
										<td colspan="4" class="thb">
											<textarea name="mpLevelDetail" style="width:98%; height:80px;">${detail.mpLevelDetail}</textarea>
										</td>
									</tr>
								</tbody>

							</table>

							<!--[Button]-->
							<div style="padding-top:10px; margin-right:10px; text-align:right;">
								<a href="#" class="btn27 btnGray27"><span>통화</span></a>
								<a href="#" class="btn27 btnGray27"><span>나의입찰실 가기</span></a>
								<a href="javascript: update ();" class="btn27 btnGray27"><span>완료</span></a>
							</div>
							<!--[Button end]-->
						</div>

                        <div class="Board_viewDIV">
	
							<div style="margin-bottom:10px;">
								<div class="fb" style="margin-top:10px;margin-bottom:10px;">
									[경영상태 및 년도별실적]
								</div>
	
								<table width="100%" class="table100">
									<caption>
										목록
									</caption>
	
									<tbody>
										<tr>
											<th colspan="8" class="tbg thb">경영상태</th>
										</tr>
										<tr>
											<th colspan="4" class="tbg">경영상태</th>
											<th colspan="2" class="tbg">평균비율</th>
											<th colspan="2" class="tbg thb">진단비율</th>
										</tr>
										<tr>
											<th class="txt_c">유동자산</th>
											<th class="txt_c">유동부채</th>
											<th class="txt_c">부채총계</th>
											<th class="txt_c">자본총계</th>
											<th class="txt_c">유동</th>
											<th class="txt_c">부채</th>
											<th class="txt_c">유동비율(%)</th>
											<th class="txt_c thb">부채비율(%)</th>
										</tr>
										<tr>
											<td class="txt_c"><input name="currentAssets" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.currentAssets}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="floatingLiabilities" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.floatingLiabilities}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="totalLiabilities" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.totalLiabilities}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="totalAssets" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.totalAssets}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="tMoveRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.tMoveRate}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="tLiabilitiesRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.tLiabilitiesRate}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="moveRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.moveRate}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c thb"><input name="liabilitiesRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.liabilitiesRate}" pattern="###,###,###,##0"/>" disabled></td>
										</tr>
									</tbody>
	
								</table>
							</div>
	
							<div style="margin-bottom:10px;">
								<table width="100%" class="table100">
									<caption>
										목록
									</caption>
	
									<tbody>
										<tr>
											<th colspan="7" class="tbg thb">연도별실적</td>
										</tr>
										<tr>
											<th class="txt_c">2004</th>
											<th class="txt_c">2005</th>
											<th class="txt_c">2006</th>
											<th class="txt_c">2007</th>
											<th class="txt_c">2008</th>
											<th class="txt_c">3년간실적합계</th>
											<th class="txt_c thb">5년간실적합계</th>
										</tr>
										<tr>
											<td class="txt_c"><input name="result2001" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2001}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="result2002" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2002}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="result2003" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2003}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="result2004" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2004}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="result2005" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2005}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c"><input name="result3Year" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result3Year}" pattern="###,###,###,##0"/>" disabled></td>
											<td class="txt_c thb"><input name="result5Year" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result5Year}" pattern="###,###,###,##0"/>" disabled></td>
										</tr>
									</tbody>
	
								</table>
	
								<!--[Button]-->
								<div style="padding-top:10px; margin-right:10px; text-align:right;">
									<a href="javascript: popupState ();" class="btn27 btnGray27"><span>수정</span></a>
								</div>
								<!--[Button end]-->
							</div>

                        </div>
	
						<div class="fl fb" style="margin-top:30px;">[종목]</div>
						<div class="clear" style="margin-bottom:10px;"></div>
                        <div class="Board_viewDIV">
							<div style="margin-right:10px; text-align:right;">
								<a href="javascript: popupLicense ('');" class="btn27 btnGray27"><span>추가</span></a>
							</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	
							<div style="margin-bottom:10px;">
								<table width="100%" class="table100">
									<caption>
										목록
									</caption>
	
									<tbody>
										<tr>
											<th class="tbg">종목</th>
											<th class="tbg">면허</th>
											<th class="tbg">실적</th>
											<th class="tbg">5년실적</th>
											<th class="tbg">조달(구매:신용평가)</th>
											<th class="tbg">지방(구매:신인도)</th>
											<th class="tbg">시공능력(구매:기타)</th>
											<th class="tbg">면허취득일</th>
											<th class="tbg"></th>
										</tr>
										<c:forEach var="clientLicense" items="${detail.clientLicenseList}" varStatus="status">
											<tr>
												<td class="txt_c">
													<select name="" style="width:80px" disabled>
														<c:forEach var="noticeType" items="${noticeTypeList}" varStatus="status2">
															<option value="${noticeType.part}" label="${noticeType.name}" <c:if test="${noticeType.part eq clientLicense.ltype}"> selected</c:if> />
														</c:forEach>
													</select>
												</td>
												<td class="txt_c">
													<select name="" style="width:80px" disabled>
														<option value="" label="=업종=" />
														<c:if test="${clientLicense.ltype eq '0' or empty clientLicense.ltype}">
															<c:forEach var="license" items="${licenseListCon}" varStatus="status3">
																<option value="${license.code}" label="${license.name}" <c:if test="${license.code eq clientLicense.lname}"> selected</c:if> />
															</c:forEach>
														</c:if>
														<c:if test="${clientLicense.ltype eq '1'}">
															<c:forEach var="license" items="${licenseListSer}" varStatus="status3">
																<option value="${license.code}" label="${license.name}" <c:if test="${license.code eq clientLicense.lname}"> selected</c:if> />
															</c:forEach>
														</c:if>
														<c:if test="${clientLicense.ltype eq '2'}">
															<c:forEach var="license" items="${licenseListPro}" varStatus="status3">
																<option value="${license.code}" label="${license.name}" <c:if test="${license.code eq clientLicense.lname}"> selected</c:if> />
															</c:forEach>
														</c:if>
													</select>
												</td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.siljuk}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.siljuk5}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.jodal}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.jibang}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.sigongNungRuk}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c">
													<input name="" type="text" style="width:70px;" value="${clientLicense.licenseDate}" disabled>
												</td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="javascript: popupLicense ('${clientLicense.idx}');" class="btn27 btnGray27"><span>수정</span></a></span>
													<span><a href="javascript: deleteLicense ('${clientJoin.idx}');" class="btn27 btnGray27"><span>삭제</span></a></span>
												</td>
											</tr>
										</c:forEach>
									</tbody>
	
								</table>
							</div>

                        </div>

						<div class="fl fb" style="margin-top:30px;">[면허]</div>
						<div class="clear" style="margin-bottom:10px;"></div>
                        <div class="Board_viewDIV">
							<div style="margin-right:10px; text-align:right;">
								<a href="javascript: popupJoin ('');" class="btn27 btnGray27"><span>추가</span></a>
							</div>
							<div class="clear" style="margin-bottom:10px;"></div>
	
							<div style="margin-bottom:10px;">
								<table width="100%" class="table100">
									<caption>
										목록
									</caption>
	
									<tbody>
										<tr>
											<th class="tbg">면허</th>
											<th class="tbg">구분</th>
											<th class="tbg">투찰율</th>
											<th class="tbg">금액</th>
											<th class="tbg"></th>
										</tr>
										<c:forEach var="clientJoin" items="${detail.clientJoinList}" varStatus="status">
											<tr>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="${clientJoin.license}" disabled></td>
												<td class="txt_c">
													<select name="" id="" style="width:80px" disabled>
														<c:forEach var="licenseType" items="${licenseTypeList}" varStatus="status2">
															<option value="${licenseType.code}" label="${licenseType.name}" <c:if test="${licenseType.code eq clientJoin.licenseType}"> selected</c:if> />
														</c:forEach>
													</select>
												</td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientJoin.percent}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientJoin.price}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="javascript: popupJoin ('${clientJoin.idx}');" class="btn27 btnGray27"><span>수정</span></a></span>
													<span><a href="javascript: deleteJoin ('${clientJoin.idx}');" class="btn27 btnGray27"><span>삭제</span></a></span>
												</td>
											</tr>
										</c:forEach>
									</tbody>
	
								</table>
							</div>

                        </div>

						<div class="fl fb" style="margin-top:30px;">[미낙찰]</div>
						<div class="clear" style="margin-bottom:10px;"></div>
                        <div class="Board_viewDIV">
							<div style="margin-right:10px; text-align:right;">
								<a href="javascript: popupMinakchal ('');" class="btn27 btnGray27"><span>추가</span></a>
							</div>
							<div class="clear" style="margin-bottom:10px;"></div>

							<div style="margin-bottom:10px;">
								<table width="100%" class="table100">
									<caption>
										목록
									</caption>

									<tbody>
										<tr>
											<th class="tbg">날짜</th>
											<th class="tbg">발주처</th>
											<th class="tbg">금액</th>
											<th class="tbg" width="30%">메모</th>
											<th class="tbg"></th>
										</tr>
										<c:forEach var="clientMinakchal" items="${detail.clientMinakchalList}" varStatus="status">
											<tr>
												<td class="txt_c"><input name="" type="text" size="4" value="${clientMinakchal.regYear}" disabled>-<input name="" type="text" size="2" value="${clientMinakchal.regMonth}" disabled>-<input name="" type="text" size="2" value="${clientMinakchal.regDay}" disabled></td>
												<td class="txt_c"><textarea name="" ROWS="3" COLS="30" disabled>${clientMinakchal.orderingName}</textarea></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientMinakchal.bidPrice}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><textarea name="" ROWS="3" COLS="45" disabled>${clientMinakchal.memo}</textarea></td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="javascript: popupMinakchal ('${clientMinakchal.idx}');" class="btn27 btnGray27"><span>수정</span></a></span>
													<span><a href="javascript: deleteMinakchal ('${clientMinakchal.idx}');" class="btn27 btnGray27"><span>삭제</span></a></span>
												</td>
											</tr>
										</c:forEach>
									</tbody>

								</table>
							</div>

                        </div>

						<div class="fl fb" style="margin-top:30px;"><font color="red">[낙찰]</font> 총낙찰 수 :<fmt:formatNumber value="${detail.nakchalCount}" pattern="###,###,###,##0"/>건 / 총낙찰금액 : <fmt:formatNumber value="${detail.nakchalPriceSum}" pattern="###,###,###,##0"/></div>
						<div class="clear" style="margin-bottom:10px;"></div>
                        <div class="Board_viewDIV">
							<div style="margin-right:10px; text-align:right;">
								<a href="javascript: popupNakchal ('');" class="btn27 btnGray27"><span>추가</span></a>
							</div>
							<div class="clear" style="margin-bottom:10px;"></div>

							<div style="margin-bottom:10px;">
								<table width="100%" class="table100">
									<caption>
										목록
									</caption>

									<tbody>
										<tr>
											<th class="tbg">날짜</th>
											<th class="tbg">발주처</th>
											<th class="tbg">금액</th>
											<th class="tbg" width="30%">메모</th>
											<th class="tbg"></th>
										</tr>
										<c:forEach var="clientNakchal" items="${detail.clientNakchalList}" varStatus="status">
											<tr>
												<td class="txt_c"><input name="" type="text" size="4" value="${clientNakchal.regYear}" disabled>-<input name="" type="text" size="2" value="${clientNakchal.regMonth}" disabled>-<input name="" type="text" size="2" value="${clientNakchal.regDay}" disabled></td>
												<td class="txt_c"><textarea name="" ROWS="3" COLS="30" disabled>${clientNakchal.orderingName}</textarea></td>
												<td class="txt_c"><input name="" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientNakchal.bidPrice}" pattern="###,###,###,##0"/>" disabled></td>
												<td class="txt_c"><textarea name="" ROWS="3" COLS="45" disabled>${clientNakchal.memo}</textarea></td>
												<td class="txt_c thb" style="width:10%;">
													<span><a href="javascript: popupNakchal ('${clientNakchal.idx}');" class="btn27 btnGray27"><span>수정</span></a></span>
													<span><a href="javascript: deleteNakchal ('${clientNakchal.idx}');" class="btn27 btnGray27"><span>삭제</span></a></span>
												</td>
											</tr>
										</c:forEach>
									</tbody>

								</table>
							</div>

                        </div>

					</div>
					<!--[Table content area end]-->


					<!--[Button]-->
					<div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;">
						<a href="#" class="btn27 btnBase27"><span>목록으로</span></a>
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

<script type="text/javascript">

var xml = null;

function onChangeNoticeType(noticeType, target) {
    xml = new XmlParser();
    var part;

    if (noticeType == "Con" || noticeType == "") {
        part = 0;
    }
    else if (noticeType == "Ser") {
        part = 1;
    }
    else if (noticeType == "Pro") {
        part = 2;
    }

    target.options.length = 1;
    target.options[0].text = "로딩중...";

    elements = xml.ReadXml("/common/xml_licencelist.do?part=" + part);
    target.options.length = elements.length + 1;

    target.options[0].text = "=업종=";
    target.options[0].value = "";

    for (i = 0; i < elements.length; i++) {
        target.options[i + 1].text = elements[i].getAttribute("R0");
        target.options[i + 1].value = elements[i].getAttribute("R1");
    }
}

function update() {
	window.name = 'selfWin';
	document.modifyForm.target = 'selfWin';
	document.modifyForm.action = "<c:url value='/admin/member/clientNoticeUpdate.do'/>";
	document.modifyForm.submit();
}

function popupState () {
    var popOptions = "dialogWidth: 1200px; dialogHeight: 400px; center: yes; resizable: no; status: no; scroll: no;"; 
    if (window.showModalDialog("/admin/member/clientNoticeDetailState.do?mpId=${mpId}&mpNum=${mpNum}", window, popOptions) == 'ok') {
    }
}

function popupLicense (idx) {
    var popOptions = "dialogWidth: 1200px; dialogHeight: 400px; center: yes; resizable: no; status: no; scroll: no;"; 
    if (window.showModalDialog("/admin/member/clientNoticeDetailLicense.do?mpId=${mpId}&mpNum=${mpNum}&idx=" + idx, window, popOptions) == 'ok') {
    }
}

function popupJoin (idx) {
    var popOptions = "dialogWidth: 1200px; dialogHeight: 400px; center: yes; resizable: no; status: no; scroll: no;"; 
    if (window.showModalDialog("/admin/member/clientNoticeDetailJoin.do?mpId=${mpId}&mpNum=${mpNum}&idx=" + idx, window, popOptions) == 'ok') {
    }
}

function popupMinakchal (idx) {
    var popOptions = "dialogWidth: 1200px; dialogHeight: 400px; center: yes; resizable: no; status: no; scroll: no;"; 
    if (window.showModalDialog("/admin/member/clientNoticeDetailMinakchal.do?mpId=${mpId}&mpNum=${mpNum}&idx=" + idx, window, popOptions) == 'ok') {
    }
}

function popupNakchal (idx) {
    var popOptions = "dialogWidth: 1200px; dialogHeight: 400px; center: yes; resizable: no; status: no; scroll: no;"; 
    if (window.showModalDialog("/admin/member/clientNoticeDetailNakchal.do?mpId=${mpId}&mpNum=${mpNum}&idx=" + idx, window, popOptions) == 'ok') {
    }
}

function deleteLicense (idx) {
	if (confirm('삭제하시겠습니까?') == true) {
		window.name = 'selfWin';
		document.modifyForm.target = 'selfWin';
		document.modifyForm.idx.value = idx;
		document.modifyForm.action = "<c:url value='/admin/member/clientNoticeDeleteLicense.do'/>";
		document.modifyForm.submit();
	}
}

function deleteJoin (idx) {
	if (confirm('삭제하시겠습니까?') == true) {
		window.name = 'selfWin';
		document.modifyForm.target = 'selfWin';
		document.modifyForm.idx.value = idx;
		document.modifyForm.action = "<c:url value='/admin/member/clientNoticeDeleteJoin.do'/>";
		document.modifyForm.submit();
	}
}

function deleteMinakchal (idx) {
	if (confirm('삭제하시겠습니까?') == true) {
		window.name = 'selfWin';
		document.modifyForm.target = 'selfWin';
		document.modifyForm.idx.value = idx;
		document.modifyForm.action = "<c:url value='/admin/member/clientNoticeDeleteMinakchal.do'/>";
		document.modifyForm.submit();
	}
}

function deleteNakchal (idx) {
	if (confirm('삭제하시겠습니까?') == true) {
		window.name = 'selfWin';
		document.modifyForm.target = 'selfWin';
		document.modifyForm.idx.value = idx;
		document.modifyForm.action = "<c:url value='/admin/member/clientNoticeDeleteNakchal.do'/>";
		document.modifyForm.submit();
	}
}

</script>

</body>
</html>
