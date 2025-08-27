<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
			<div class="fl Sub_body_left">
				<div>
        			<mr:lnbTitle navi="${menuNavi }" type="front"/>
				</div>

				<!--[Left Menu]-->
				<div id="left_navi">
					<ul>
						<c:if test="${!empty lnbList }">
							<c:forEach var="lnb" items="${lnbList }" varStatus="lnbStatus" >
							<c:if test="${lnb.serverSeq ne 4}">
								<li>
									<a href="${lnb.url }" <c:if test="${webcmm:isAccess(menuNavi, lnb.menuSeq) }">id="current"</c:if>>${lnb.name }</a>
									<c:if test="${!empty lnb.childs }">
										<ul>
											<c:forEach var="lnb2depth" items="${lnb.childs }" varStatus="lnbStatus" >
				                                <li><a href="${lnb2depth.url }" <c:if test="${webcmm:isAccess(menuNavi, lnb2depth.menuSeq) }">id="current2"</c:if>>${lnb2depth.name }</a></li>
			                                </c:forEach>
			                            </ul>
									</c:if>
								</li>
							</c:if>
							</c:forEach>
						</c:if>
					</ul>
				</div>
				<!--[Left Menu end]-->

				<!--[Left Button]-->
				<div class="div_margin9">
					<ul>
						<li class="div_margin3"><a href="http://ezh.kr/mr5548/" target="_blank"><img src="${resourcePrefix}/images/common/mr_btn_left01.gif" alt="PC 원격요청" /></a></li>
					</ul>
				</div>
				<!--[Left Button end]-->

			</div>