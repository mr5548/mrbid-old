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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;전자입찰관리지침</p>
            </div>

		</div> <!-- //navi -->
		
		<div class="content_box add_cont">
            <!--[Tab]-->
            <div class="tabs03 new_tab tab_08 div_margin11">
                <ul>
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            
            <ul class="tab_s tab_s01">
                <li class="first"><a class="on" href="/front/addition/bid_04_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_04_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_04_03.do">공동수급협정</a></li>
            </ul>
            
            <div class="clear"></div>
            <!--[Tab end]-->
            
            <div class="add_box">
               	<div class="add_area area_2">
                    <p class="s_tit">이용자등록</p>
                    <img src="${resourcePrefix}/images/07service/img0104.gif" alt="" />
                    <span>이용자 등록을 하기 위해서는 우선 사업자등록번호로 업체 등록 여부를 확인한다.<br />업체등록이 되어 있지 않은 경우에는 나라장터(G2B)에 업체등록을 먼저 하여야 한다.<br />업체등록이 되어 있고, 이용자 등록이 안되어 있는 경우에는 개인인증서 등록을 해야 한다.</span>
                    <img src="${resourcePrefix}/images/07service/img0105.gif" alt="" />
                    <span>이용자 등록을 위해서는 업체용 법인(공인) 인증서 등록과 동시에 입찰 담당자 인증서 등록을 해야한다.<br />인증서 등록 후 전자조달시스템을 이용 할 수 있습니다.</span>

                    <p>참고사항</p>
                    <span class="bullet"><strong>시스템을 이용하시려면 먼저 <b>“이용자등록”</b> 화면에서 법인용 인증서를 등록 해야 한다. <b>향후 불법입찰 참가 행위를 방지하기 위하여 입찰자 신원확인제도</b>를 실시 한다.<br />입찰참가를 위해서 등록된 대표자 또는 대리인의 <b>개인용 인증서를 등록</b> 해야 한다.</strong></span>
                    <span class="bullet"><strong>미리 등록하시면 향후 제도 시행시 편리하게 이용 하실 수 있습니다.</strong></span>
               </div>

            </div>
			
		</div> <!-- //content_box -->
	
	</div><!-- content -->
	
	</div><!-- wrap -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->

</div><!-- index -->

</body>
</html>