<%
 /**
  * @File Name : participate_03.jsp
  * @Description : 부가서비스_입찰참가방법_지문입찰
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;입찰참가방법</p>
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

			<div class="Sub_body015 fr">부가서비스 &gt; 입찰참가방법 &gt; 지문입찰</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Tab]-->
					<div class="tabs03 new_tab tab_03 div_margin11">
						<ul>
							<li><a href="/front/addition/participate_01.do"><span>공동수급협정</span></a></li>
							<li><a class="center" href="/front/addition/participate_02.do"><span>전자수의시담</span></a></li>
							<li class="current"><a href="/front/addition/participate_03.do"><span>지문입찰</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">지문입찰 사용자메뉴얼 조달업체</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/지문입찰사용자메뉴얼_조달업체V2.0.ppt&fileName=지문입찰사용자메뉴얼_조달업체V2.0.ppt"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

					</div> --%>
					
					<div class="content_box add_cont">
            
			            <div class="down_box">
			            	<p>지문입찰 사용자메뉴얼 조달업체</p> <a href="/common/download.do?filePath=/upload/addition/지문입찰사용자메뉴얼_조달업체V2.0.ppt&fileName=지문입찰사용자메뉴얼_조달업체V2.0.ppt"><span>다운받기</span></a>
			            </div>
			            
					</div> <!-- //content_box -->
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div>
		<div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>


</body>
</html>