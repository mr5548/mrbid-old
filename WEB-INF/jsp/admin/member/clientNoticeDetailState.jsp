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
								[경영상태 및 년도별실적]
							</div>

							<table width="100%" class="table100">
								<caption>
									목록
								</caption>

								<tbody>
									<tr>
										<th colspan="8">경영상태</th>
									</tr>
									<tr>
										<th colspan="4">경영상태</th>
										<th colspan="2">평균비율</th>
										<th colspan="2">진단비율</th>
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
										<td class="txt_c"><input name="currentAssets" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.currentAssets}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="floatingLiabilities" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.floatingLiabilities}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="totalLiabilities" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.totalLiabilities}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="totalAssets" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.totalAssets}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="tMoveRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.tMoveRate}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="tLiabilitiesRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.tLiabilitiesRate}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="moveRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.moveRate}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c thb"><input name="liabilitiesRate" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.liabilitiesRate}" pattern="###,###,###,##0"/>"></td>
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
										<td class="txt_c"><input name="result2001" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2001}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="result2002" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2002}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="result2003" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2003}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="result2004" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2004}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="result2005" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result2005}" pattern="###,###,###,##0"/>"></td>
										<td class="txt_c"><input name="result3Year" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result3Year}" pattern="###,###,###,##0"/>" disabled></td>
										<td class="txt_c thb"><input name="result5Year" type="text" style="width:100px;" value="<fmt:formatNumber value="${detail.result5Year}" pattern="###,###,###,##0"/>" disabled></td>
									</tr>
								</tbody>

							</table>

							<!--[Button]-->
							<div style="padding-top:10px; margin-right:10px; text-align:right;">
								<a href="javascript: update ();" class="btn27 btnGray27"><span>적용</span></a>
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

function update () {
	window.name = 'selfWin';
	document.modifyForm.target = 'selfWin';
	document.modifyForm.action = "<c:url value='/admin/member/clientNoticeUpdateState.do'/>";
	document.modifyForm.submit();
}

</script>

</body>
</html>
