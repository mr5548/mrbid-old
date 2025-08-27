<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트 쇼핑몰
 * @since 2021.11.03
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   수정일      		수정자           수정내용
 *  -------    		--------    ---------------------------
 * </pre>
 */
--%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div class="">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content 2021.09.17]-->
	<div id="content" class="Middle print_target">
    
    	<div class="sub_visual">
        	<div>
                <p class="tit">미래 쇼핑몰</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;미래 쇼핑몰</p>
            </div>
		</div> <!-- //navi -->
		
		<div class="content_box_2">
        	
            <div class="mall_box">
                <p class="mall_tit">
                	<c:choose>
                		<c:when test="${empty paramMap.mallcode}">상품전체</c:when>
                		<c:otherwise>${paramMap.mallcode }</c:otherwise>
                	</c:choose>
                </p>	
                <form name="searchForm" id="searchForm" method="post" action="/myMallMain.do">
                <div class="mall_search">
		            <webcmm:combo items="${mallCodeList}" type="select" name="mallcode" selected="${paramMap.mallcode}" onchange="goList();"/>
                    <a href="javascript:goList()"><img src="${resourcePrefix}/images/point/btn_search.gif" alt="검색" /></a>
                </div> <!-- //mall_search -->
                </form>
                    <c:forEach var="rowList" items="${resultList}" varStatus="status">
                    <c:if test="${status.index%4 eq 0}">
                    <ul class="mall_area">
                    </c:if>
                    <li>
                        <a href="javascript:mallView('${rowList.idx}')"><img src="${rowList.img_url}" /><p>${rowList.giveaway}<br />${rowList.give_amt}P</p></a>
                    </li>
                    <c:if test="${status.index%4 eq 3}">
                    </ul> <!-- //mall_area -->
                    </c:if>
                    </c:forEach>
                
			</div> <!-- //mall_box -->

	</div>
		
		
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
<script type="text/javascript">
function goList() {
	$('#searchForm').submit();
}

function mallView(idx) {
	location.href="/myMallView.do?idx="+idx;
}
</script>
</body>
</html>