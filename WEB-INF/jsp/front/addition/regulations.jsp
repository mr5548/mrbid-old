<%
 /**
  * @File Name : regulations.jsp
  * @Description : 부가서비스_건설업관리규정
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;건설업관리규정</p>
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

			<div class="Sub_body015 fr">부가서비스 &gt; 건설업관리규정</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<%-- <div class="txt_pad4">

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">건설업관리지침개정전문</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/건설업관리지침개정전문-최종.hwp&fileName=건설업관리지침개정전문-최종.hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="건설업관리지침개정전문-최종.hwp" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">공고 개정(신구대조표) 건설업관리규정</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/공고개정(신구대조표)건설업관리규정(최종).hwp&fileName=공고개정(신구대조표)건설업관리규정(최종).hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="공고개정(신구대조표)건설업관리규정(최종).hwp" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">공고 개정(신구대조표) 건설업관리규정(기업진단지침)</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/공고_개정(신구대조표)_건설업관리규정_(기업진단지침)_(최종).hwp&fileName=공고_개정(신구대조표)_건설업관리규정_(기업진단지침)_(최종).hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="공고_개정(신구대조표)_건설업관리규정_(기업진단지침)_(최종).hwp" /></a>
						</div>
						<div class="clear"></div>
					</div>

					<div class="contentbox_div06 div_margin5">
						<div class="file fb fl" style="margin-top:3px;">기술자격취득자범위개선신구대조표</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/기술자격취득자범위개선신구대조표(최종).hwp&fileName=기술자격취득자범위개선신구대조표(최종).hwp"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="기술자격취득자범위개선신구대조표(최종).hwp" /></a>
						</div>
						<div class="clear"></div>
					</div>

				</div> --%>
				<div class="content_box add_cont">
            
		            <div class="down_box">
		            	<p>건설업관리지침개정전문</p> <a href="http://www.mrbid1.co.kr/common/download.do?filePath=/upload/addition/건설업관리지침개정전문-최종.hwp&fileName=건설업관리지침개정전문-최종.hwp"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>공고 개정(신구대조표) &nbsp;<span>건설업관리규정</span></p> <a href="http://www.mrbid1.co.kr/common/download.do?filePath=/upload/addition/공고개정(신구대조표)건설업관리규정(최종).hwp&fileName=공고개정(신구대조표)건설업관리규정(최종).hwp"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>공고 개정(신구대조표) &nbsp;<span>건설업관리규정(기업진단지침)</span></p> <a href="http://www.mrbid1.co.kr/common/download.do?filePath=/upload/addition/공고_개정(신구대조표)_건설업관리규정_(기업진단지침)_(최종).hwp&fileName=공고_개정(신구대조표)_건설업관리규정_(기업진단지침)_(최종).hwp"><span>다운받기</span></a>
		            </div>
		            <div class="down_box">
		            	<p>기술자격취득자범위개선신구대조표</p> <a href="http://www.mrbid1.co.kr/common/download.do?filePath=/upload/addition/기술자격취득자범위개선신구대조표(최종).hwp&fileName=기술자격취득자범위개선신구대조표(최종).hwp"><span>다운받기</span></a>
		            </div>
		
				</div> <!-- //content_box -->
				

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

</div>


</body>
</html>