<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<c:set var="serverIp" value="${pageContext.request.serverName}:${pageContext.request.serverPort}"/>
<c:set var="viewMenuSeq" value="1"/> 
<c:if test="${'192.168.0.87:81' eq serverIp or 'www.bidcontrol.co.kr:80' eq serverIp or '115.68.114.150:80' eq serverIp}">
<c:set var="viewMenuSeq" value="4"/> 
</c:if>
<!--[header]-->
<div class="header">
	<%-- <div class="logo"><a href="/admin"><img src="${resourcePrefix }/images/common/an_ad_logo.gif" /></a></div> --%>
	<div class="logo"><a href="/admin"><img src="${resourcePrefix }/images/common/logo_main.png" width="40"/></a></div>
	<div class="login_info">
		<ul>
			<li><a href="/admin/logout.do"><img src="${resourcePrefix }/images/common/an_btn_logout.gif" /></a></li>
			<c:if test="${viewMenuSeq ne '4'}">
			<li><a href="#" class="btn_open_login_history"><img src="${resourcePrefix }/images/common/an_btn_openpop.gif" /></a></li>
			</c:if>
			<li class="login_txt"><strong>${adminStaff.name }</strong>님 반갑습니다.</li>
		</ul>
	</div>
	<div class="clear"></div>
</div>
<!--[header end]-->

<!--[top menu]-->
<div class="gnbArea">
	<ul class="gnb">
		<c:choose>
			<c:when test="${viewMenuSeq eq '4'}">
				<li class="on"><a href="/admin/member/rivalList2.do">경쟁사관리</a></li>
			</c:when>
			<c:otherwise>
				<c:if test="${!empty gnbList }">
					<c:forEach var="gnb" items="${gnbList }" varStatus="gnbStatus" >
						<c:if test="${gnb.serverSeq eq 0 or gnb.serverSeq eq viewMenuSeq}">
							<c:choose>
								<c:when test="${gnb.name eq '결제관리'}">
									<c:if test="${adminStaff.level eq '9' or adminStaff.idx eq 3 or adminStaff.idx eq 74 or adminStaff.idx eq 227 or adminStaff.idx eq 233}">
										<li <c:if test="${webcmm:isAccess(menuNavi, gnb.menuSeq) }">class="on"</c:if>><a href="${gnb.url }">${gnb.name }</a></li>
									</c:if>
								</c:when>
								<c:otherwise>
									<c:if test="${adminStaff.level eq '9' or webcmm:isAllowAccess(gnb.menuSeq, adminStaff.level) }">
										<li <c:if test="${webcmm:isAccess(menuNavi, gnb.menuSeq) }">class="on"</c:if>><a href="${gnb.url }">${gnb.name }</a></li>
								    </c:if>
								</c:otherwise>
							</c:choose>
						</c:if>
					</c:forEach>
				</c:if>
			</c:otherwise>
		</c:choose>
		
	</ul>
	
</div>
<!--[top menu end]-->

<script type="text/javascript">
$(document).ready(function() {
	$('.btn_open_login_history').bind('click', function(e) {
		e.preventDefault();
		
		ASM.open('/admin/loginHistory.do', {
			width : 833,
			height : 512
		});
	});
});
</script>