<%
 /**
  * @File Name : infomation_01.jsp
  * @Description : 이용안내_회사소개_미래입찰소개_회원사미래를책임질만한경력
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

<c:set var="menuid" value="010003" />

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
                <p class="tit">회사소개</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;회사소개&nbsp;&nbsp;>&nbsp;&nbsp;미래입찰 소개</p>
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
			<!-- <div class="fl Sub_body_cont"> -->
			<div class="content_box add_cont">

				<%-- <div class="Sub_body015 fr">
					회사소개 > 미래입찰 소개 > 회원사 미래를 책임질만한 경력
				</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/company/mr_title_company02.gif" alt="미래입찰 소개" />
				</div> --%>

				<!--[Content]-->
				<%-- <div class="txt_pad4">

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
							<li class="current"><a href="/front/intro/infomation_01.do"><span>회원사 미래를 책임질만한 경력</span></a></li>
							<li><a href="/front/intro/infomation_02.do"><span>미래입찰의 분석시스템</span></a></li>
							<li><a href="/front/intro/infomation_03.do"><span>미래입찰과 365일 함께해야할 일정</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<div class="div_margin9">
						<img src="${resourcePrefix }/images/company/mr_company_img01.gif" alt="회원사 미래를 책임질만한 경력" />
					</div>

				</div> --%>
				
				<!--[Tab]-->
	            <div class="tabs03 new_tab tab_04 div_margin11">
	                <ul>
	                    <li class="current"><a href="/front/intro/infomation_01.do"><span>회사소개</span></a></li><li><a class="center" href="/front/intro/history.do"><span>회사연혁</span></a></li><li><a href="/front/intro/position.do"><span>기구표</span></a></li><li><a class="m_left" href="/front/intro/visit.do"><span>찾아오시는길</span></a></li>
	                </ul>
	            </div>
	            <ul class="tab_s tab_s01">
	                <li class="first"><a class="on" href="/front/intro/infomation_01.do">회원사 미래를 책임질만한 경력</a></li> <li><a href="/front/intro/infomation_02.do">미래입찰의 분석시스템</a></li> <li class="last"><a href="/front/intro/infomation_03.do">미래입찰과 365일 함께해야할 일정</a></li>
	            </ul>
	            <div class="clear"></div>
	            <!--[Tab end]-->
	            
	            <div class="add_area area_2">
	            
	            	<div class="div_margin9">
						<img src="${resourcePrefix}/images/company/mr_company_01.jpg" alt="회원사 미래를 책임질만한 경력" />
					</div>
	            
	            </div>
	            
				<!--[Content end]-->

			</div>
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