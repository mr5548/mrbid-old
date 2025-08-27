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

		<form name="modifyForm" method="post" target="_self">
		<input type="hidden" name="mpId" value="${mpId}">
		<input type="hidden" name="mpNum" value="${mpNum}">
		<input type="hidden" name="idx" value="${idx}">
            <div>&nbsp;</div>

            <!--[Title]-->
            <div class="body_ico_title body_cont_title body_cont_line">${detail.mpCName}</div>
            <div class="body_cont_line2"></div>
            <!--[Title End]-->

				<!--[Content area]-->
				<div class="cont_box">

					<!--[Table content area]-->
					<div class="table_box">

						<div style="margin-bottom:10px;">
							<div class="fb" style="margin-bottom:10px;">
								[종목]
							</div>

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
									</tr>
										<tr>
											<td class="txt_c">
												<select name="part" id="part" onChange="onChangePart (this.value, license)" style="width:80px">
													<c:forEach var="noticeType" items="${noticeTypeList}" varStatus="status2">
														<option value="${noticeType.part}" label="${noticeType.name}" <c:if test="${noticeType.part eq clientLicense.ltype}"> selected</c:if> />
													</c:forEach>
												</select>
											</td>
											<td class="txt_c">
												<select name="license" id="license" style="width:80px">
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
											<td class="txt_c"><input name="siljuk" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.siljuk}" pattern="###,###,###,##0"/>"></td>
											<td class="txt_c"><input name="siljuk5" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.siljuk5}" pattern="###,###,###,##0"/>"></td>
											<td class="txt_c"><input name="jodal" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.jodal}" pattern="###,###,###,##0"/>"></td>
											<td class="txt_c"><input name="jibang" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.jibang}" pattern="###,###,###,##0"/>"></td>
											<td class="txt_c"><input name="sigongNungRuk" type="text" style="width:100px;" value="<fmt:formatNumber value="${clientLicense.sigongNungRuk}" pattern="###,###,###,##0"/>"></td>
											<td class="txt_c">
												<input id="licenseDate" name="licenseDate" type="text" style="width:70px;" value="${clientLicense.licenseDate}">
											</td>
										</tr>
								</tbody>

							</table>

							<!--[Button]-->
							<div style="padding-top:10px; margin-right:10px; text-align:right;">
								<a href="javascript: update ();" class="btn27 btnGray27"><span><c:if test="${empty idx}">추가</c:if><c:if test="${not empty idx}">수정</c:if></span></a>
							</div>
							<!--[Button end]-->
						</div>

					</div>
					<!--[Table content area end]-->

				</div>
				<!--[Content area end]-->

        </form>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">

var xml = null;

function onChangePart(part, target) {
    xml = new XmlParser();

    if (part == "") {
        part = 0;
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

function update () {
	window.name = 'selfWin';
	document.modifyForm.target = 'selfWin';
	document.modifyForm.action = "<c:url value='/admin/member/clientNoticeUpdateLicense.do'/>";
	document.modifyForm.submit();
}

</script>

</body>
</html>
