<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
	경쟁사관리만 신규(2023.3.28)
	비드서버로 별도 구축 요청.
 --%>
<c:if test="${!empty dispLnb && dispLnb eq 'N' }">
<style>.lay_td02 {display:none;}</style>
</c:if>

<!--[left]-->
<div class="left">
    <div class="left_title">
        경쟁사관리
    </div>

    <!--[Left Menuv]-->
    <div class="left_navi_box">

        <div id="left_navi">
            <ul>
            	<li><a href="/admin/member/rivalList2.do" id="current">경쟁사관리</a></li>
            	<li><a href="/admin/member/callMemoList.do" id="current">영업부 통화관리</a></li>
            </ul>
        </div>

    </div>
    <!--[Left Menu end]-->

</div>
<!--[left End]-->
