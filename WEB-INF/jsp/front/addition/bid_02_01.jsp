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
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            
            <ul class="tab_s tab_s01">
                <li class="first"><a class="on" href="/front/addition/bid_02_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_02_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_02_03.do">공동수급협정</a></li>
            </ul>
            
            <div class="clear"></div>
            <!--[Tab end]-->
            
            <div class="add_box">
               	<div class="add_area area_2">
                    <p class="s_tit">조달청 이용자등록</p>
                    <img src="${resourcePrefix}/images/07service/img073.gif" alt="" />

                    <span><strong class="number">1</strong> 나라장터 (www.g2b.go.kr)로 접속 합니다. - 상단에 [ 이용자 등록 ]을 클릭합니다. (로그인하지 마십시오)</span><br />
                    <img src="${resourcePrefix}/images/07service/img074.gif" alt="" />

                    <span><strong class="number">2</strong> 조달업체 이용자를 클릭합니다.</span><br />
                    <img src="${resourcePrefix}/images/07service/img075.gif" alt="" />

                    <span><strong class="number">3</strong> 경쟁입찰참가자격 등록신청서를 작성합니다. (*는 필수항목입니다.)</span><br />
                    <img src="${resourcePrefix}/images/07service/img076.gif" alt="" />

                    <span><strong class="number">4</strong> 송신하신 후 [ 시행문을 출력 ] 하셔서 조달청으로 보냅니다.</span>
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