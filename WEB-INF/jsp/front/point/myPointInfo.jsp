<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<%--
/**
 * 포인트 적립안내
 * @since 2021.10.22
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
                <p class="tit">포인트 적립안내</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;포인트&nbsp;&nbsp;>&nbsp;&nbsp;포인트 적립안내</p>
            </div>
		</div> <!-- //navi -->

		<div class="content_box_2">
		    <!-- left_menu -->
		    <jsp:include page="/WEB-INF/jsp/common/layout/includePointLnb.jsp">
		    <jsp:param name="tabType" value="pointInfo" />
		    </jsp:include>
        	<!-- //left_menu -->
            
            <div class="cont_point_01" style="text-align:center">
                <img src="/resources/front/images/point/popup_Info3.jpg" width="90%"/>
            </div> <!-- //cont_point_01 -->

		</div>
		</div>
		<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />
</body>
</html>