<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
	<!--[관심종목 팝업 ]-->
	<!-- <div class="popup_viewDIV" style="width:850px; top:207px; left:110px;" id="license_setting"> -->
	<div class="popup_viewDIV popup_view" id="license_setting">
	
		<div class="popup_title popup_tit">
				관심종목
		</div>
	
		<!-- <div class="fr txt_pad4"> -->
		<div class="pop_box">
			<div class="fr txt_pad4">
				<span class="div_margin4"><input name="btn_all_license" id="btn_all_license1" type="radio" value="Y" class="btn_all_license"> <label for="btn_all_license1">종목전체선택</label></span>
				<span class="div_margin4"><input name="btn_all_license" id="btn_all_license2" type="radio" value="N" class="btn_all_license"> <label for="btn_all_license2">종목전체해제</label></span>
			</div>
		
		<div class="clear"></div>
	
		<!--[List Table]-->
		<div class="div_margin10">
			<table width="100%" class="table09 tb_09">
				<caption>
					관심종목
				</caption>
	
				<tbody>
					<tr>
						<th scope="row" width="10%" class="th_bottom">일반건설</th>
						<td width="auto">
							<c:forEach items="${licenseCodeList1}" var="row" varStatus="status">
								<c:forEach items="${paramMap.searchLicenseCodeList}" var="search">
									<c:if test="${row.code eq  search}">
									<c:set var="check" value="Y" />
									</c:if>
								</c:forEach>
								<div class="fl wid15" style="margin-left: 5px;">
								<input type="checkbox" id="local1_${ status.index}" name="licenseCode" value="${row.code}" <c:if test="${check eq 'Y'}">checked="checked"</c:if>/> <label for="local1_${ status.index}">${row.name}</label>
								</div>
								<c:set var="check" value="N" />
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th scope="row" class="th_bottom">대업종</th>
						<td>
							<c:forEach items="${licenseCodeList4}" var="row" varStatus="status">
								<c:forEach items="${paramMap.searchLicenseCodeList}" var="search">
									<c:if test="${row.code eq  search}">
									<c:set var="check" value="Y" />
									</c:if>
								</c:forEach>
							<div class="fl wid15" style="margin-left: 5px;">
							<input type="checkbox" id="local2_${ status.index}" name="licenseCode" value="${row.code}" <c:if test="${check eq 'Y'}">checked="checked"</c:if>/> <label for="local2_${ status.index}">${row.name}</label>
							</div>
								<c:set var="check" value="N" />
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th scope="row" class="th_bottom">전문건설</th>
						<td>
							<c:forEach items="${licenseCodeList2}" var="row" varStatus="status">
								<c:forEach items="${paramMap.searchLicenseCodeList}" var="search">
									<c:if test="${row.code eq  search}">
									<c:set var="check" value="Y" />
									</c:if>
								</c:forEach>
							<div class="fl wid15" style="margin-left: 5px;">
							<input type="checkbox" id="local2_${ status.index}" name="licenseCode" value="${row.code}" <c:if test="${check eq 'Y'}">checked="checked"</c:if>/> <label for="local2_${ status.index}">${row.name}</label>
							</div>
								<c:set var="check" value="N" />
							</c:forEach>
						</td>
					</tr>
					<tr>
						<th scope="row">기타건설</th>
						<td>
							<c:forEach items="${licenseCodeList3}" var="row" varStatus="status">
								<c:forEach items="${paramMap.searchLicenseCodeList}" var="search">
									<c:if test="${row.code eq  search}">
									<c:set var="check" value="Y" />
									</c:if>
								</c:forEach>
							<div class="fl wid15" style="margin-left: 5px;">
							<input type="checkbox" id="local3_${ status.index}" name="licenseCode" value="${row.code}" <c:if test="${check eq 'Y'}">checked="checked"</c:if>/> <label for="local3_${ status.index}">${row.name}</label>
							</div>
								<c:set var="check" value="N" />
							</c:forEach>
						</td>
					</tr>
				</tbody>
	
			</table>
		</div>
		<!--[List Table end]-->
	
		<!--[Button]-->
		<!-- <div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;"> -->
		<div class="btn">
			<a href="#" class="btn27 btnBase27 btn_go_search btn_blue"><!-- <span>확인</span> -->확인</a>
			<a href="#" class="btn27 btnGray27 btn_show_license_setting btn_gray"><!-- <span>닫기</span> -->닫기</a>
		</div>
		<!--[Button end]-->
	</div>
	
	</div>
	<!--[관심종목 팝업 end]-->
