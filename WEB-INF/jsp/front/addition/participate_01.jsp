<%
 /**
  * @File Name : participate_01.jsp
  * @Description : 부가서비스_입찰참가방법_공동수급협정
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

			<div class="Sub_body015 fr">부가서비스 &gt; 입찰참가방법 &gt; 공동수급협정</div>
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
							<li class="current"><a href="/front/addition/participate_01.do"><span>공동수급협정</span></a></li>
							<li><a class="center" href="/front/addition/participate_02.do"><span>전자수의시담</span></a></li>
							<li><a href="/front/addition/participate_03.do"><span>지문입찰</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">사용자매뉴얼 공동수급협정 조달업체 용역</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/사용자매뉴얼_공동수급협정_조달업체_용역_20110128.ppt&fileName=사용자매뉴얼_공동수급협정_조달업체_용역_20110128.ppt"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">사용자메뉴얼 공동수급협정 조달업체 물품 일반용역중앙조달</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/사용자메뉴얼_공동수급협정_조달업체_물품_일반용역중앙조달.ppt&fileName=사용자메뉴얼_공동수급협정_조달업체_물품_일반용역중앙조달.ppt"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">사용자메뉴얼 공동수급협정 조달업체 시설</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/사용자메뉴얼_공동수급협정_조달업체_시설.hwp&fileName=사용자메뉴얼_공동수급협정_조달업체_시설.hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

					</div> --%>
					
					<div class="content_box add_cont">
            
			            <div class="down_box">
			            	<p>사용자매뉴얼 공동수급협정 조달업체 용역</p> <a href="/common/download.do?filePath=/upload/addition/사용자매뉴얼_공동수급협정_조달업체_용역_20110128.ppt&fileName=사용자매뉴얼_공동수급협정_조달업체_용역_20110128.ppt"><span>다운받기</span></a>
			            </div>
			            <div class="down_box">
			            	<p>사용자메뉴얼 공동수급협정 조달업체 물품 일반용역중앙조달</p> <a href="/common/download.do?filePath=/upload/addition/사용자메뉴얼_공동수급협정_조달업체_물품_일반용역중앙조달.ppt&fileName=사용자메뉴얼_공동수급협정_조달업체_물품_일반용역중앙조달.ppt"><span>다운받기</span></a>
			            </div>
			            <div class="down_box">
			            	<p>사용자메뉴얼 공동수급협정 조달업체 시설</p> <a href="/common/download.do?filePath=/upload/addition/사용자메뉴얼_공동수급협정_조달업체_시설.hwp&fileName=사용자메뉴얼_공동수급협정_조달업체_시설.hwp"><span>다운받기</span></a>
			            </div>
			            
					</div> <!-- //content_box -->
					<!--[Txt end]-->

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