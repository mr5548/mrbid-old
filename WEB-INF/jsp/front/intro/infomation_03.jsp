<%
 /**
  * @File Name : infomation_03.jsp
  * @Description : 이용안내_회사소개_미래입찰소개_미래입찰과 365일 함께해야할 일정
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

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->
			<div class="content_box add_cont">

				<%-- <div class="Sub_body015 fr">
					회사소개 > 미래입찰 소개 > 미래입찰과 365일 함께해야할 일정
				</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/company/mr_title_company02.gif" alt="미래입찰 소개" />
				</div> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li><a href="/front/intro/infomation_01.do"><span>회원사 미래를 책임질만한 경력</span></a></li>
							<li><a href="/front/intro/infomation_02.do"><span>미래입찰의 분석시스템</span></a></li>
							<li class="current"><a href="/front/intro/infomation_03.do"><span>미래입찰과 365일 함께해야할 일정</span></a></li>
						</ul>
					</div>
					<div class="clear"></div> -->
					<!--[Tab end]-->
					
					<!--[Tab]-->
		            <div class="tabs03 new_tab tab_04 div_margin11">
		                <ul>
		                    <li class="current"><a href="/front/intro/infomation_01.do"><span>회사소개</span></a></li><li><a class="center" href="/front/intro/history.do"><span>회사연혁</span></a></li><li><a href="/front/intro/position.do"><span>기구표</span></a></li><li><a class="m_left" href="/front/intro/visit.do"><span>찾아오시는길</span></a></li>
		                </ul>
		            </div>
		            <ul class="tab_s tab_s01">
		                <li class="first"><a href="/front/intro/infomation_01.do">회원사 미래를 책임질만한 경력</a></li> <li><a href="/front/intro/infomation_02.do">미래입찰의 분석시스템</a></li> <li class="last"><a class="on" href="/front/intro/infomation_03.do">미래입찰과 365일 함께해야할 일정</a></li>
		            </ul>
		            <div class="clear"></div>
		            <!--[Tab end]-->

					<div class="div_margin9">

						<%-- <div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_1.gif" alt="1월" />
							</div>
							<div class="contentbox_div05_02">
								실적신고 준비의 달
							</div>
							<div class="contentbox_div05_02">
								토지주택공사 발주전국공사(기계, 전기, 통신)
							</div>
						</div> --%>

						<%-- <div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_2.gif" alt="2월" />
							</div>
							<div class="contentbox_div05_02">
								1차 실적신고(2월 15일)
							</div>
							<div class="contentbox_div05_02">
								관내 철콘 상하수도 발주의 달
							</div>
						</div> --%>

						<%-- <div class="fl contentbox_div05">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_3.gif" alt="3월" />
							</div>
							<div class="contentbox_div05_02">
								결산보고서 확정의 달
							</div>
							<div class="contentbox_div05_02">
								상하수도 포장공사의 달
							</div>
							<div class="contentbox_div05_02">
								2차실적 신고준비의 달
							</div>
						</div> --%>

						<%-- <div class="clear"></div>

						<div class="contentbox_div05_03" style="width:256px;">
							<img src="${resourcePrefix }/images/company/mr_comm01.gif" alt="(주)미래입찰연구소가 함께 하겠습니다." />
						</div> --%>

						<%-- <div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_4.gif" alt="4월" />
							</div>
							<div class="contentbox_div05_02">
								2차실적신고(4.15일)
							</div>
							<div class="contentbox_div05_02">
								상반기 공고집중 발주의 달
							</div>
						</div>

						<div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_5.gif" alt="5월" />
							</div>
							<div class="contentbox_div05_02">
								건성업신인도 발표의 달
							</div>
							<div class="contentbox_div05_02">
								상반기공고 집중발주의 달
							</div>
						</div>

						<div class="fl contentbox_div05">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_6.gif" alt="6월" />
							</div>
							<div class="contentbox_div05_02">
								상호협력 신인도 확인
							</div>
							<div class="contentbox_div05_02">
								일반건설업 적격기준 수립의 달
							</div>
							<div class="contentbox_div05_02">
								일반건설업 통신실적 발표
							</div>
						</div>

						<div class="clear"></div> --%>

						<%-- <div class="contentbox_div05_03" style="width:256px;">
							<img src="${resourcePrefix }/images/company/mr_comm02.gif" alt="(주)미래입찰연구소가 책임 지겠습니다." />
						</div> --%>

						<%-- <div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_7.gif" alt="7월" />
							</div>
							<div class="contentbox_div05_02">
								전문.전기건설업.실적/경영 상태 발표
							</div>
							<div class="contentbox_div05_02">
								실내건축.전기집중공고의 달
							</div>
						</div>

						<div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_8.gif" alt="8월" />
							</div>
							<div class="contentbox_div05_02">
								소방경역.실적발표의 달
							</div>
							<div class="contentbox_div05_02">
								실내건축.전기.미방조 집중공고의 달
							</div>
						</div>

						<div class="fl contentbox_div05">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_9.gif" alt="9월" />
							</div>
							<div class="contentbox_div05_02">
								일반건설업 시공능력 발표의 달
							</div>
						</div>

						<div class="clear"></div>

						<div class="contentbox_div05_03" style="width:256px;">
							<img src="${resourcePrefix }/images/company/mr_comm03.gif" alt="(주)미래입찰연구소가 성공파트너입니다." />
						</div>

						<div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_10.gif" alt="10월" />
							</div>
							<div class="contentbox_div05_02">
								하반기 공고집중의 달
							</div>
						</div>

						<div class="fl contentbox_div05 div_margin8">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_11.gif" alt="11월" />
							</div>
							<div class="contentbox_div05_02">
								전기공사업연간단가(무정전) 한전공사의 해
							</div>
						</div>

						<div class="fl contentbox_div05">
							<div class="contentbox_div05_01">
								<img src="${resourcePrefix }/images/company/mr_12.gif" alt="12월" />
							</div>
							<div class="contentbox_div05_02">
								전면허 공고최고의 달
							</div>
							<div class="contentbox_div05_02">
								마지막 집중수주의 달
							</div>
						</div>

						<div class="clear"></div>

						<div class="contentbox_div05_03" style="width:256px;">
							<img src="${resourcePrefix }/images/company/mr_comm04.gif" alt="(주)미래입찰연구소가 한해 함께 하겠습니다." />
						</div> --%>
						
						<div class="div_margin9 div_margin">
							<br><img src="${resourcePrefix}/images/company/mr_company_03.jpg " alt="미래입찰과 365일 함께해야할 일정" />
						</div>

					</div>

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
	

</div>


</body>
</html>