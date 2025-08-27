<%
 /**
  * @File Name : kiscon_01.jsp
  * @Description : 부가서비스_키스콘신고_03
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;키스콘신고</p>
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

			<div class="Sub_body015 fr">부가서비스 &gt; 키스콘신고 &gt; 사용자매뉴얼 다운로드</div>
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
							<li><a href="/front/addition/kiscon_01.do"><span>건설공사대장 전자통보제도</span></a></li>
							<li><a class="center" href="/front/addition/kiscon_02.do"><span>건설공사대장전자통보 FAQ</span></a></li>
							<li class="current"><a href="/front/addition/kiscon_03.do"><span>사용자매뉴얼 다운로드</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">(2013)관리자용사용자매뉴얼</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/관리자요청메뉴얼(건설업체&발주자)-2012.pdf&fileName=관리자요청메뉴얼(건설업체&발주자)-2012.pdf"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">(2013)발주자용사용자매뉴얼</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/03.(2012)발주자용사용자매뉴얼.pdf&fileName=03.(2012)발주자용사용자매뉴얼.pdf"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

						<div class="contentbox_div06 div_margin11">
							<div class="file fb fl" style="margin-top:3px;">(2013)원도급건설업체용사용자매뉴얼</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/01.(2012)원도급건설업체용사용자매뉴얼.pdf&fileName=01.(2012)원도급건설업체용사용자매뉴얼.pdf"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

						<div class="contentbox_div06">
							<div class="file fb fl" style="margin-top:3px;">(2013)하도급건설업체용사용자매뉴얼</div>
							<div class="fr">
								<a href="/common/download.do?filePath=/upload/addition/02.(2012)하도급건설업체용사용자매뉴얼.pdf&fileName=02.(2012)하도급건설업체용사용자매뉴얼.pdf"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="다운로드" /></a>
							</div>
							<div class="clear"></div>
						</div>

					</div> --%>
					<div class="down_box">
		            	<p>(2013)관리자용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/관리자요청메뉴얼(건설업체&발주자)-2012.pdf&fileName=관리자요청메뉴얼(건설업체&발주자)-2012.pdf"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>(2014)발주자용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/발주자용사용자매뉴얼.HWP&fileName=발주자용사용자매뉴얼.HWP"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>(2014)원도급건설업체용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/원도급건설업체용사용자매뉴얼.HWP&fileName=원도급건설업체용사용자매뉴얼.HWP"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>(2014)하도급건설업체용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/하도급건설업체용사용자매뉴얼.HWP&fileName=하도급건설업체용사용자매뉴얼.HWP"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>(2018)원도급건설업체용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/kiscon_03201801.pdf&fileName=(2018)원도급건설업체용사용자매뉴얼.pdf"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>(2018)하도급건설업체용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/kiscon_03201802.pdf&fileName=(2018)하도급건설업체용사용자매뉴얼.pdf"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>(2018)발주자용사용자매뉴얼</p> <a href="/common/download.do?filePath=/upload/addition/kiscon_03201803.pdf&fileName=(2018)발주자용사용자매뉴얼.pdf"><span>다운받기</span></a>
		            </div>
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div> -->
		<!-- <div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>


</body>
</html>