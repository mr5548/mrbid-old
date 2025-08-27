<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<div class="left_menu">
	<p class="tit">입찰교육</p>
	<ul>
    	<li><a <c:if test="${param.tabType eq 'pointInfo'}">class="on"</c:if> href="javascript:alert('준비중입니다')">서비스소개</a></li>
    	<li class="b_n"><p><a <c:if test="${param.tabType eq 'pointMng' }">class="on"</c:if> href="/myPointMng2.do">교육안내</a></p>
        	<c:if test="${param.tabType eq 'pointMng'}">
        	<ul class="left_sub">
            	<li><a href="/myPointMng2.do?subLnb=1">전자입찰 프로세스</a></li>
            	<li><a href="/myPointMng2.do?subLnb=2">공고문의 이해</a></li>
            	<li><a href="/myPointMng2.do?subLnb=3">공동도급의 이해</a></li>
            	<li><a href="/myPointMng2.do?subLnb=4">기타</a></li>
            </ul>
            </c:if>
        </li>
    	<li class="b_n"><p><a <c:if test="${param.tabType eq 'mainLnb2' }">class="on"</c:if> href="javascript:alert('준비중입니다')">지원센터</a></p>
        	<c:if test="${param.tabType eq 'mainLnb2'}">
        	<ul class="left_sub">
            	<li><a href="javascript:alert('준비중입니다')">무료강의</a></li>
            	<li><a href="javascript:alert('준비중입니다')">자료실</a></li>
            </ul>
            </c:if>
        </li>
    </ul>   
</div>
