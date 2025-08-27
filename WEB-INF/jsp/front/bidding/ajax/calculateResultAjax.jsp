<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div class="txt_pad4 div_margin10">

	<div class="content_ico_div5">
		입찰금액산정
	</div>

	<div class="div_margin11">
		<table width="100%" class="table07">

			<tbody>
				<tr>
					<td class="td_bg">공사명</td>
					<td>${noticeBase.noticeName }</td>
					<td class="td_bg">입찰일</td>
					<td><mr:formatDate type="long" value="${noticeBase.bidJoinFinishTime }" default="-"/></td>
					<td class="td_bg">공고번호</td>
					<td>
						${noticeBase.noticeNumber }<c:if test="${!empty noticeBase.noticeChasu }">-${noticeBase.noticeChasu }</c:if>
					</td>
				</tr>
				<tr>
					<td class="td_bg">기초금액</td>
					<td><fmt:formatNumber value="${noticeBase.basePrice}" pattern="#,###"/>원</td>
					<td class="td_bg">추정가격</td>
					<td>${noticeBase.assumPrice}원</td>
					<td class="td_bg">발주(수요)기관</td>
					<td>${noticeBase.organReal}</td>
				</tr>
			</tbody>

		</table>

		<br />

		<table width="100%" class="table07">

			<tbody>
				<tr>
					<td class="td_bg" rowspan="3">복수예비가(원)</td>
					<c:forEach var="preview" items="${calculateResult.previewList }" varStatus="previewStatus">
						<c:if test="${previewStatus.count <= 5 }">
							<td>(${previewStatus.count }) <fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
						</c:if>
					</c:forEach>
				</tr>
				<tr>
					<c:forEach var="preview" items="${calculateResult.previewList }" varStatus="previewStatus">
						<c:if test="${previewStatus.count > 5 && previewStatus.count <= 10 }">
							<td>(${previewStatus.count }) <fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
						</c:if>
					</c:forEach>
				</tr>
				<tr>
					<c:forEach var="preview" items="${calculateResult.previewList }" varStatus="previewStatus">
						<c:if test="${previewStatus.count > 10 }">
							<td>(${previewStatus.count }) <fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
						</c:if>
					</c:forEach>
				</tr>
			</tbody>

		</table>
	</div>
	
	<c:choose>
	<c:when test="${paramMap.ajaxTab eq '1'}">
	<div class="fb div_margin14">
		⊙ 예가대비 : ${noticeBase.noticeLowLimit}%
	</div>
	<!--[1356 예가출력]-->
	<div class="div_margin11">
		<table width="100%">
			<tbody>
				<c:set var="previeResultCount" value="1" />
				<c:forEach var="previewResultFirstList" items="${calculateResult.previewResultDivideList }" varStatus="previewResultDivideStatus">
					<tr valign="top">
						<c:forEach var="previewResultSecondList" items="${previewResultFirstList }" varStatus="previewResultFirstStauts">
							<td>
								<table width="100%" class="table07">
									<tbody>
										<tr>
											<td class="td_bg txt_c">No</td>
											<td class="td_bg txt_c">%</td>
											<td class="td_bg txt_c">금액</td>
											<td class="td_bg txt_c">조합</td>
										</tr>
										<c:forEach var="preview" items="${previewResultSecondList }" varStatus="previewResultSecondStatus">
											<tr>
												<c:choose>
													<c:when test="${preview.odd }">
														<c:set var="rowCss" value="red" />
													</c:when>
													<c:otherwise>
														<c:set var="rowCss" value="blue" />
													</c:otherwise>
												</c:choose>
												<td class="txt_c ${rowCss }">${previeResultCount }</td>
												<td class="txt_c"><fmt:formatNumber value="${preview.previewRate }" pattern="#.####"/></td>
												<td class="txt_c ${rowCss }"><fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
												<td class="txt_c">
													<c:forEach var="number" items="${preview.number }" varStatus="numberStatus">
														${number + 1 }
													</c:forEach>
												</td>
											</tr>
											<c:set var="previeResultCount" value="${previeResultCount + 1 }"/>
										</c:forEach>
									</tbody>
								</table>
							</td>
						</c:forEach>
						<!-- </td>-->
					</tr>
				</c:forEach>
			</tbody>

		</table>
	
	</div>
	<!--[1356 예가출력 end]-->
	</c:when>
	<c:otherwise>
	<div class="txt_pad4 div_margin10">
		<div class="fb div_margin14">
			⊙ 동가확인
		</div>
	
		<div class="div_margin11">
		<%--
			<table width="100%" class="table04">
				<caption>
					목록
				</caption>
	
				<colgroup>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
					<col style="width:auto;"/>
				</colgroup>
	
				<thead>
					<tr>
						<th scope="col">동가</th>
						<th scope="col">뽑힌횟수</th>
						<th scope="col">사정율</th>
					</tr>
				</thead>
	
				<tbody>
					<c:forEach var="preview" items="${calculateResult.previewEqualsList }" varStatus="previewStatus">
						<tr>
							<td><fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
							<td>${preview.equalsCount }</td>
							<td><fmt:formatNumber value="${preview.previewRate }" pattern="#.####"/></td>
						</tr>
					</c:forEach>
				</tbody>
	
			</table> --%>
			<table width="100%" class="table04">
			<c:set var="previeResultCount" value="1" />
			<c:forEach var="previewEqualsFirstList" items="${calculateResult.previewEqualsDivideList }" varStatus="previewEqualsDivideStatus">
					<tr valign="top">
						<c:forEach var="previewEqualsSecondList" items="${previewEqualsFirstList }" varStatus="previewEqualsFirstStauts">
							<td>
								<table width="100%" class="table07">
									<tbody>
										<tr>
											<th scope="col">번호</th>
											<th scope="col">동가</th>
											<th scope="col">뽑힌횟수</th>
											<th scope="col">사정율</th>
										</tr>
										<c:forEach var="preview" items="${previewEqualsSecondList }" varStatus="previewEqualsSecondStatus">
											<tr>
												<td>${previeResultCount}</td>
												<td><fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
												<td>${preview.equalsCount }</td>
												<td><fmt:formatNumber value="${preview.previewRate }" pattern="#.####"/></td>
											</tr>
											<c:set var="previeResultCount" value="${previeResultCount + 1 }"/>
										</c:forEach>
									</tbody>
								</table>
							</td>
						</c:forEach>
						<!-- </td>-->
					</tr>
				</c:forEach>
			</table>
		</div>
	</div>
	</c:otherwise>
	</c:choose>
</div>



