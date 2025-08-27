<%
 /**
  * @File Name : code.jsp
  * @Description : 부가서비스_업체별 나라장터 코드번호
  * @Modification Information
  * 
  * @author snup
  * @since 2014.07.09
  * @version 1.0
  * @see
  *  
  * Copyright (C) All right reserved.
  */
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<% request.setCharacterEncoding("UTF-8"); %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>

<body>


<div id="index" class="Layout01">

	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" >
		<jsp:param name="menuid" value="${menuid}"/>
	</jsp:include>			
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">부가서비스</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;업체별 나라장터 코드번호</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div>
		<div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 업체별 나라장터 코드번호</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<%-- <div class="contentbox_div06 div_margin11">
						<div class="file fb fl" style="margin-top:3px;">2010-05-11 업종현황</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/20100511_업종현황.xls&fileName=20100511_업종현황.xls"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06">
						<div class="file fb fl" style="margin-top:3px;">업종자료</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/업종자료.xls&fileName=업종자료.xls"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
						</div>
						<div class="clear"></div>
					</div> --%>
					<div class="down_box">
		            	<p>업종현황</p> <a href="/common/download.do?filePath=/upload/addition/20100511_업종현황.xls&fileName=20100511_업종현황.xls"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>업종자료</p> <a href="/common/download.do?filePath=/upload/addition/업종자료.xls&fileName=업종자료.xls"><span>다운받기</span></a>
		            </div>

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div>
		<div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


</body>
</html>