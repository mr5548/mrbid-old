<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
	<!--[지역 팝업]-->
	<!-- <div class="popup_viewDIV" style="width:850px; top:252px; left:110px;" id="local_setting"> -->
	<div class="popup_viewDIV popup_view view_02" id="local_setting">
	
		<div class="popup_title popup_tit">
				지역
		</div>
	
		<div class="clear"></div>
	
		<!--[List Table]-->
		
		<div class="pop_box">
		<div class="div_margin10">
			<table width="100%" class="table09 tb_09">
				<caption>
					지역
				</caption>
	
				<tbody>
					<tr>
						<th scope="row" width="10%">지역</th>
						<td width="auto">
	
							<table width="100%" class="border">
								<tbody>
									<c:choose>
										<c:when test="${!empty localSidoList }">
												
											<c:set var="checked" value="N" />
											<c:forEach var="localSido" items="${localSidoList }" varStatus="localSidoStatus">
												<c:forEach var="local" items="${myInfo.localList  }" varStatus="localStatus">
													<c:if test="${checked ne 'Y' && localSido.code eq local }">
														<c:set var="checked" value="Y" />
													</c:if>
												</c:forEach>
											
												<%--TR 생성 --%>
												<c:if test="${localSidoStatus.index == 0 || localSidoStatus.index % 5 == 0 }">
													<c:if test="${localSidoStatus.index != 0 }">
														</tr>
													</c:if>
													<tr>
													
													<%-- td 개수 초기화 --%>
													<c:set var="tdCount" value="0" />
												</c:if>
												
												<td style="padding:5px;">
													<input name="localCode" type="checkbox" id="sidoCode_${localSido.code }" class="sidoCode" value="${localSido.code }" <c:if test="${checked eq 'Y' }">checked</c:if> />
													<label for="sidoCode_${localSido.code }">${localSido.name }</label>
												</td>
												
												<c:set var="checked" value="N" />
												
												<%-- td 개수 증가 --%>
												<c:set var="tdCount" value="${tdCount + 1 }" />
												
												<%-- TR 닫기 --%>
												<c:if test="${fn:length(localSidoList) eq localSidoStatus.count }">
													<%--TD 개수 부족한 만큼 생성 --%>
													<c:forEach begin="1" end="${5 - tdCount }">
														<td></td>
													</c:forEach>
													</tr>
												</c:if>
												
											</c:forEach>
										</c:when>
									</c:choose>
								</tbody>
							</table>
						</td>
					</tr>
				</tbody>
			</table>
	
			<br />
	
			<!--[관내 목록]-->
			<div id="localSigunguContainer"></div>
			<!--[관내 목록 end]-->
	
		</div>
		<!--[List Table end]-->
	
		<!--[Button]-->
		<!-- <div style="margin:auto; padding-top:10px; widtd:100px; text-align:center;"> -->
		<div class="btn">
			<a href="#" class="btn27 btnBase27 btn_go_search btn_blue"><!-- <span>확인</span> -->확인</a>
			<a href="#" class="btn27 btnGray27 btn_show_local_setting btn_gray"><!-- <span>닫기</span> -->닫기</a>
		</div>
		<!--[Button end]-->
	</div>
	
	</div>
	<!--[지역 팝업 end]-->
