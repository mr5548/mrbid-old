<%
 /**
  * @File Name : visit.jsp
  * @Description : 이용안내_찾아오시는길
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

<c:set var="menuid" value="010004" />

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
					회사소개 > 찾아오시는 길
				</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/company/mr_title_company05.gif" alt="찾아오시는 길" />
				</div> --%>
				
				<!--[Tab]-->
	            <div class="tabs03 new_tab tab_04 div_margin11">
	                <ul>
	                    <li><a href="/front/intro/infomation_01.do"><span>회사소개</span></a></li><li><a class="center" href="/front/intro/history.do"><span>회사연혁</span></a></li><li><a href="/front/intro/position.do"><span>기구표</span></a></li><li class="current"><a class="m_left" href="/front/intro/visit.do"><span>찾아오시는길</span></a></li>
	                </ul>
	            </div>
	            <div class="clear"></div>
	            <!--[Tab end]-->

				<!--[Content]-->
				<!-- <div class="txt_pad4" style="text-align:center;">
				
					<table cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td align="center">
								
<table cellpadding="0" cellspacing="0" width="462"> <tr> <td style="border:1px solid #cecece;"><a href="http://map.naver.com/?menu=location&mapMode=0&lat=37.4012878&lng=126.9900946&dlevel=12&enc=b64" target="_blank"><img src="http://prt.map.naver.com/mashupmap/print?key=p1438061324479_1598450611" width="460" height="340" alt="지도 크게 보기" title="지도 크게 보기" border="0" style="vertical-align:top;"/></a></td> </tr> <tr> <td>  <table cellpadding="0" cellspacing="0" width="100%">  <tr>  <td height="30" bgcolor="#f9f9f9" align="left" style="padding-left:9px; border-left:1px solid #cecece; border-bottom:1px solid #cecece;">   <span style="font-family: tahoma; font-size: 11px; color:#666;">2015.7.28</span>&nbsp;<span style="font-size: 11px; color:#e5e5e5;">|</span>&nbsp;<a style="font-family: dotum,sans-serif; font-size: 11px; color:#666; text-decoration: none; letter-spacing: -1px;" href="http://map.naver.com/?menu=location&mapMode=0&lat=37.4012878&lng=126.9900946&dlevel=12&enc=b64" target="_blank">지도 크게 보기</a>  </td>  <td width="98" bgcolor="#f9f9f9" align="right" style="text-align:right; padding-right:9px; border-right:1px solid #cecece; border-bottom:1px solid #cecece;">   <span style="float:right;"><span style="font-size:9px; font-family:Verdana, sans-serif; color:#444;">&copy;&nbsp;</span>&nbsp;<a style="font-family:tahoma; font-size:9px; font-weight:bold; color:#2db400; text-decoration:none;" href="http://www.nhncorp.com" target="_blank">NAVER Corp.</a></span>  </td>  </tr>  </table> </td> </tr>  </table>								
								
							</td>
						</tr>
					</table>
				</div> -->
				
				<div class="infomation_box">
                	<div class="address_box">
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3169.495271222801!2d126.98951495122874!3d37.40176697973003!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x357b5e54787f03bd%3A0xd03f6da7db7462b2!2z7J24642V7JuQSVTrsLjrpqw!5e0!3m2!1sko!2skr!4v1540349410047" width="998" height="400" frameborder="0" style="border:0" allowfullscreen></iframe>    
                    </div>
                    
                    <div class="bottom_box">
                    	<ul>
                        	<li><strong class="icon_01">회사명</strong>(주)미래입찰연구소</li>
                        	<li><strong class="icon_02">주소</strong>경기도 의왕시 이미로40(포일동, 인덕원아이티밸리디동 815호)</li>
                        	<li><strong class="icon_03">연락처</strong>031-484-8878</li>
                        	<li><strong class="icon_04">오시는 방법</strong>인덕원역 2번출구 한국농어촌공사방향 직진 50m 인덕원역 4호선 정유장에서 12(마을버스)번 이나 6-3(일반버스)번 승차, 인덕원 IT밸리 정류장 하차</li>
                        </ul>
                    </div>
                </div> <!-- //infomation_box -->
	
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