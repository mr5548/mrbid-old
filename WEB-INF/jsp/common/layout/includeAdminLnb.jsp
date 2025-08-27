<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<c:set var="serverIp" value="${pageContext.request.serverName}:${pageContext.request.serverPort}"/>
<c:set var="viewMenuSeq" value="1"/> 
<c:if test="${'192.168.0.87:81' eq serverIp or 'www.bidcontrol.co.kr:80' eq serverIp}">
<c:set var="viewMenuSeq" value="4"/> 
</c:if>

<%--
	사용자가 lnb 숨김처리 했을 경우 lnb 숨김 처리
	- HTML이 테이블 코딩으로 되어 있어서 어쩔 수 없이 강제로 style을 먹임..
	- dispLnb는 cookie에 담겨 있고 AdminInterceptor에서 설정
	
	내업체 Q&A count , 종료예정업체 count 어쩔수 없이 하드코딩 들어감.
 --%>
<c:if test="${!empty dispLnb && dispLnb eq 'N' }">
<style>.lay_td02 {display:none;}</style>
</c:if>

<!--[left]-->
<div class="left">
    <div class="left_title">
        <mr:lnbTitle navi="${menuNavi }" type="admin"/>
    </div>

    <!--[Left Menuv]-->
    <div class="left_navi_box">

        <div id="left_navi">
            <ul>
				<c:if test="${!empty lnbList }">
					<c:forEach var="lnb" items="${lnbList }" varStatus="lnbStatus" >
					<c:if test="${lnb.serverSeq eq 0 or lnb.serverSeq eq viewMenuSeq}">
						<!-- 특정유저 메뉴 보이게  -->
						<c:if test="${adminStaff.idx eq 233 and lnb.url eq '/admin/report/member/callList.do'}">
							<li>
								<a href="${lnb.url}">${lnb.name}</a>
							</li>
						</c:if>
						<c:if test="${adminStaff.level eq '9' or webcmm:isAllowAccess(lnb.menuSeq, adminStaff.level) }">
							<c:set var="viewLI" value="T"/>
						    <c:if test="${lnb.menuSeq eq '140'}">
						    	 <c:if test="${!(adminStaff.idx eq 199 or adminStaff.idx eq 3 or adminStaff.idx eq 227 or adminStaff.partNum eq 2 or adminStaff.idx eq 294)}">
						    	 		<c:set var="viewLI" value="F"/>
						    	 </c:if>
						    </c:if>
						    <c:if test="${viewLI eq 'T'}">
							<li>
								<a href="${lnb.url}" <c:if test="${webcmm:isAccess(menuNavi, lnb.menuSeq) }">id="current"</c:if>>${lnb.name}
								<c:if test="${lnb.url eq '/admin/board/my/qna.do'}">(${myQnaCount})</c:if>
								<c:if test="${lnb.url eq '/admin/analysis/company/soon/manage.do'}">(${closeSoonCount})</c:if>
								<c:if test="${lnb.url eq '/admin/board/analysis/point.do '}">(${myPointCount})</c:if>
								</a>
								<c:if test="${!empty lnb.childs }">
									<ul>
										<c:forEach var="lnb2depth" items="${lnb.childs }" varStatus="lnbStatus" >
			                                <li><a href="${lnb2depth.url }" <c:if test="${webcmm:isAccess(menuNavi, lnb2depth.menuSeq) }">id="current2"</c:if>>${lnb2depth.name }</a></li>
		                                </c:forEach>
		                            </ul>
								</c:if>
							</li>
							</c:if>
						</c:if>
					</c:if>
					</c:forEach>
				</c:if>
            </ul>
        </div>

    </div>
    <!--[Left Menu end]-->

</div>
<!--[left End]-->
