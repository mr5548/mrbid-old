<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div class="txt_pad4 div_margin10">
    <c:set var="step1Num" value=""/>
    <c:forEach var="caseA1" items="${caseA1Result}" varStatus="rows">
	<c:if test="${caseA1.stepIdx eq '1'}"><c:set var="step1Num" value="<font color='blue'>(첫번째 입력값 : ${caseA1.vipDetail})</font>"/></c:if>										
	</c:forEach>
	<h3>입찰금액산정 ${step1Num}</h3>
	<c:choose>
	<c:when test="${paramMap.ajaxTab eq '1'}">
	<!--[1356 예가출력]-->
	<div class="div_margin11">
		<table width="100%">
			<tbody>
				<c:set var="previeResultCount" value="1" />
				<c:forEach var="previewResultFirstList" items="${calculateResult.previewResultDivideList }" varStatus="previewResultDivideStatus">
					<tr valign="top">
						<c:forEach var="previewResultSecondList" items="${previewResultFirstList }" varStatus="previewResultFirstStauts">
							<td>
								<table width="100%" class="table07 tb_07">
									<tbody>
										<tr>
                                            <th>No</th>
                                            <th>%</th>
                                            <th>금액</th>
                                            <th>조합</th>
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
												
												<c:set var="numcss" value=""/>
												<c:set var="numstr" value="${preview.number[0]+1}${preview.number[1]+1}${preview.number[2]+1}${preview.number[3]+1}"/>
												<c:forEach var="caseA1" items="${caseA1Result}" varStatus="rows">
												<c:choose>
													<c:when test="${caseA1.stepIdx eq '1' and numstr eq fn:replace(caseA1.vipDetail,' ','')}">
													<c:set var="numcss" value='style="background-color: orange"'/>
													</c:when>
													<c:when test="${numstr eq fn:replace(caseA1.vipDetail,' ','')}">
													<c:set var="numcss" value='style="background-color: yellow"'/>
													</c:when>
												</c:choose>												
												</c:forEach>
												
												<td class="txt_c ${rowCss}" ${numcss}>${previeResultCount }</td>
												<td class="txt_c" ${numcss}><fmt:formatNumber value="${preview.previewRate }" pattern="#.####"/></td>
												<td class="txt_c ${rowCss}" ${numcss}><fmt:formatNumber value="${preview.previewPrice }" pattern="#,###"/></td>
												<td class="txt_c" ${numcss}>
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
	
		<div class="bottom_tb">
			<table width="100%">
               <tbody>
			<c:set var="previeResultCount" value="1" />
			<c:forEach var="previewEqualsFirstList" items="${calculateResult.previewEqualsDivideList }" varStatus="previewEqualsDivideStatus">
					<tr valign="top">
						<c:forEach var="previewEqualsSecondList" items="${previewEqualsFirstList }" varStatus="previewEqualsFirstStauts">
							<td>
								<table class="table07 tb_07" width="100%">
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
					</tr>
				</c:forEach>
				</tbody>
			</table>
		</div>
	</div>
	</c:otherwise>
	</c:choose>
</div>



