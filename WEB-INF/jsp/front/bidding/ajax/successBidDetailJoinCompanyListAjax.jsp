<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<c:if test="${not empty paramMap.searchKeyword}">
<div>검색업체 수 :<fmt:formatNumber value="${paginationInfo.totalRecordCount}" pattern="#,###" />개사</div>
</c:if>

<table width="100%" class="table06 tb_06">
	<caption>투찰참여업체 목록</caption>
	

	<colgroup>
		<col style="width:5%;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:8%;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:auto;"/>
		<col style="width:8%;"/>
		<col style="width:auto;"/>
	</colgroup>

	<thead>
		<tr>
			<th scope="col">순위</th>
			<th scope="col">사업자등록번호</th>
			<th scope="col">업체명</th>
			<th scope="col">대표</th>
			<th scope="col">투찰금액</th>
			<th scope="col">예가대비 투찰율(%)</th>
			<th scope="col">기초대비 투찰율(%)</th>
			<th scope="col">기초대비 사정율(%)</th>
			<th scope="col">추첨번호</th>
			<th scope="col">비고</th>
		</tr>
	</thead>
	<tbody>
		<c:choose>
			<c:when test="${!empty joinCompanyList }">
				<c:forEach var="joinCompany" items="${joinCompanyList }" varStatus="joinCompanyStatus">
					<c:choose>
					<c:when test="${noticeBase.aPrice>0}">
					<c:set var="mySoldRate" value="${((((joinCompany.bidPrice-noticeBase.aPrice)/(noticeBase.noticeLowLimit*0.01))+noticeBase.aPrice)/noticeBase.basePrice)*100}"/>
					</c:when>
					<c:otherwise>
					<c:set var="mySoldRate" value="${(joinCompany.bidPrice / noticeBase.basePrice) / (noticeBase.noticeLowLimit / 100) * 100}"/>
					</c:otherwise>
					</c:choose>
					
					<tr <c:if test="${joinCompany.companyName eq noticeBase.nfCompanyName and joinCompany.bidGrade > 1}">style="border:2px solid red"</c:if>>
					
						<td class="blue2">
						<c:choose>
							<c:when test="${joinCompany.bidGrade eq 1 }">낙찰</c:when>
							<c:when test="${noticeBase.noticeOrgan eq '1' and joinCompany.etc != '' and  mySoldRate>0}">
								<c:if test="${joinCompany.bidGrade>0}">${joinCompany.bidGrade -1 - paramMap.companyCnt+paramMap.miCompanySize}</c:if>
							</c:when>
							<c:when test="${(noticeBase.noticeOrgan eq '1' or noticeBase.noticeOrgan eq '2' or noticeBase.noticeOrgan eq '9' or noticeBase.noticeOrgan eq '5' or noticeBase.noticeOrgan eq '15' or noticeBase.noticeOrgan eq '16' or noticeBase.noticeOrgan eq '17' or noticeBase.noticeOrgan eq '18' or noticeBase.noticeOrgan eq '19' or noticeBase.noticeOrgan eq '23' or noticeBase.noticeOrgan eq '24' or noticeBase.noticeOrgan eq '56') and noticeBase.confirmRateString gt mySoldRate and mySoldRate>0}">
								<c:if test="${joinCompany.bidGrade<0}">${joinCompany.bidGrade}</c:if>
								<c:if test="${joinCompany.bidGrade>0}">${joinCompany.bidGrade -1 - paramMap.companyCnt+paramMap.miCompanySize}</c:if>
							</c:when>
							<c:when test="${(noticeBase.noticeOrgan eq '4' or noticeBase.noticeOrgan eq '3' or noticeBase.noticeOrgan eq '6' or noticeBase.noticeOrgan eq '7' or noticeBase.noticeOrgan eq '10' or noticeBase.noticeOrgan eq '11' or noticeBase.noticeOrgan eq '12' or noticeBase.noticeOrgan eq '13') and noticeBase.confirmRateString gt mySoldRate}">  <!-- noticeBase.soldRate gt mySoldRate (2021.12.15)-김지현과장,순위 2등이 1등으로 나와서 조건 변경-->
								<c:if test="${joinCompany.bidGrade<0}">${joinCompany.bidGrade}</c:if>
								<c:if test="${joinCompany.bidGrade>0}">${joinCompany.bidGrade-1}</c:if>
							</c:when>
							<c:otherwise>
								${joinCompany.bidGrade}
							</c:otherwise>
						</c:choose>
						<c:if test="${joinCompany.companyName eq noticeBase.nfCompanyName and joinCompany.bidGrade > 1}"><br/><font color="red"><b>최종낙찰</b></font></c:if>
						</td>
						<td>${joinCompany.bizNumber }</td>
						<td>
							<%-- <c:choose>
							<c:when test="${joinCompany.bidGrade >0 and joinCompany.bidGrade < 4}"> --%>
							<a href="javascript:companyInfo('${joinCompany.companyName}','${joinCompany.bizNumber}','${joinCompany.companyCeo}')"><font style="color:blue">${joinCompany.companyName}</font></a>
							<%-- </c:when>
							<c:otherwise>${joinCompany.companyName }</c:otherwise>
							</c:choose> --%>
						</td>
						<td>${joinCompany.companyCeo }</td>
						<td><fmt:formatNumber value="${joinCompany.bidPrice }" pattern="#,###.##" /></td>
						<td>${joinCompany.trateByYega }</td>
						<td>${joinCompany.trateByBase }</td>
						<td class="blue2">${joinCompany.rotRateByBase }</td>
						<td>${joinCompany.rotNumber }</td>
						<td>${joinCompany.etc }</td>
					</tr>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<tr>
					<td colspan="10">투찰참여업체가 없습니다.</td>
				</tr>
			</c:otherwise>
		</c:choose>
	</tbody>

</table>

<!--[Paging]-->
<!-- <div style="width:300px; padding-top:10px; margin:auto;"> -->
<div class="page">
	<div class="page_box">
		<ui:pagination paginationInfo = "${paginationInfo}" type="admin" jsFunction="goJoinCompanyListAjax"/>
		<div class="clear"></div>
	</div>
</div>
<!--[Paging end]-->

<form name="frm" id="frm" method="post">
<input type="hidden" name="companyName" id="companyName" value=""/>
<input type="hidden" name="companyCeo" id="companyCeo" value=""/>
<input type="hidden" name="companyBusyNum" id="companyBusyNum" value=""/>
</form>

<div id="dialog" title="업체정보" style="display:none;background-color: #FFFFFF;overflow: hidden">
	<table width="100%" class="table09 tb_09">
	<tr>
	<!-- <td class="tbg txt_c fb" width="30%">업체명</td> -->
	<th width="30%">업체명</th>
	<td><span id="infoComName"></span></td>
	</tr>
	<tr>
	<th scope="col" style="width:5%;">사업자등록번호</th>
	<td><span id="infoComBusyNum"></span></td>
	</tr>
	<tr>
	<th scope="col">대표</th>
	<td><span id="infoComCeo"></span></td>
	</tr>
	<tr>
	<th scope="col">전화번호</th>
	<td><span id="infoComTel"></span></td>
	</tr>
	<tr>
	<th scope="col">팩스번호</th>
	<td><span id="infoComFax"></span></td>
	</tr>
	<tr>
	<th scope="col">주소</th>
	<td><span id="infoComAddr"></span></td>
	</tr>
	</table>
</div>

<script type="text/javascript">
function goJoinCompanyListAjax(pageIndex) {
	ASM.ajax.html('/successbid/detail/joincompany.do', '#joinCompanyContainer', {
		number : '${paramMap.number}',
		noticeNumber : '${paramMap.noticeNumber}',
		companyCnt : '${paramMap.companyCnt}',
		miCompanySize : '${paramMap.miCompanySize}',
		searchType : $('#searchType').val(),
		searchKeyword : $('#searchKeyword').val(),
		pageIndex : pageIndex
	});
}

function companyInfo(companyName,bizNumber,companyCeo){
	$( "#dialog" ).dialog({
		modal: true,		
		minWidth: 600,
		autoOpen: false
    });
	
	$("#companyName").val(companyName);
	$("#companyCeo").val(companyCeo);
	$("#companyBusyNum").val(bizNumber);
	$("#infoComAddr").text('');
	$("#infoComFax").text('');
	$("#infoComTel").text('');
	
	ASM.ajax.post('/successbid/detail/joincompanyInfo.json', {
		enableMessage : false,
		formSelector : '#frm',
		success : function(data, processResult) {
			if(data.companyMap==null){
				alert("등록 정보가 없습니다.");
			}else{
				$("#infoComName").text(data.companyMap.mpCName);
				$("#infoComBusyNum").text(data.companyMap.mpBusyNum);
				$("#infoComCeo").text(data.companyMap.mpPresident);
				if(data.companyMap.mpBusAddr1 != undefined){
					var zip=data.companyMap.mpBusZipcode;
					if(zip == undefined){zip="";}
					$("#infoComAddr").html(zip +"<br/>"+data.companyMap.mpBusAddr1+"<br/>"+data.companyMap.mpBusAddr2);
				}
				
				$("#infoComFax").html(data.companyMap.mpManagerFax);
				$("#infoComTel").html(data.companyMap.mpManagerTel);
				$( "#dialog" ).dialog( "open" );
			}
			
			//ASM.reload();
		},
		fail : function(data, processResult) {
			alert(processResult.message);
			return;
		}
	});
}
</script>