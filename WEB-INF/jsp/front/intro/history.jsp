<%
 /**
  * @File Name : history.jsp
  * @Description : 이용안내_회사소개_회사연혁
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
					회사소개 > 회사연혁
				</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/company/mr_title_company03.gif" alt="회사연혁" />
				</div> --%>

				<!--[Tab]-->
	            <div class="tabs03 new_tab tab_04 div_margin11">
	                <ul>
	                    <li><a href="/front/intro/infomation_01.do"><span>회사소개</span></a></li><li class="current"><a class="center" href="/front/intro/history.do"><span>회사연혁</span></a></li><li><a href="/front/intro/position.do"><span>기구표</span></a></li><li><a class="m_left" href="/front/intro/visit.do"><span>찾아오시는길</span></a></li>
	                </ul>
	            </div>
	            <div class="clear"></div>
	            <!--[Tab end]-->
	            
				<!--[Content]-->
				<%-- <div class="txt_pad4">

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy01.gif" alt="2013. 05" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								기술혁신형 중소기업 (INNO-BIZ) 인증 획득(이노비즈협회)
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy02.gif" alt="2013. 03" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								전자 입찰 정보 솔루션 개발 및 업데이트 구축
							</div>
							<div class="contentbox_div05_02">
								나라장터(조달청) 보안업데이트로 인한 솔루션개발 및 업무제휴
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy03.gif" alt="2012. 12" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								낙찰 수주액 700억 성과 (해당년도 목표치 달성)
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy04.gif" alt="2012. 04" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								벤처기업인증 (KIBO) 벤처기업확인서 발급
							</div>
							<div class="contentbox_div05_02">
								전자 지명원 서비스 개발 및 서비스 개시
							</div>
							<div class="contentbox_div05_02">
								(주)미래입찰연구소본사 확장이전
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy05.gif" alt="2011. 03" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								입찰정보 시스템 분양 서비스 개시
							</div>
							<div class="contentbox_div05_02">
								(주)미래입찰연구소 Web 기반으로 홈페이지 리뉴얼
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy06.gif" alt="2010. 12" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								(주)미래입찰연구소 서울지점 오픈
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy07.gif" alt="2010. 06" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								기업신용평가기관 SCI서울신용평가정보(주) 업무제휴
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy08.gif" alt="2010. 05" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								(주)미래입찰연구소 법인 전환
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy09.gif" alt="2010. 03" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								B.A.P 입찰 분석 프로그램 개발
							</div>
							<div class="contentbox_div05_02">
								통신 판매업 신고
							</div>
							<div class="contentbox_div05_02">
								공인인증서관리기관 (주)코스콤 업무제휴
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy010.gif" alt="2010. 01" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								(주)안셈 (http://www.anselm.co.kr) 업무 제휴 (보안서버구축관리)
							</div>
							<div class="contentbox_div05_02">
								(주)미래입찰연구소 사이트 오픈 (http://www.mrbid1.co.kr)
							</div>
							<div class="contentbox_div05_02">
								나라장터 정보 유료서비스 개시
							</div>
							<div class="contentbox_div05_02">
								조달청 시설공사 정보제공 이용계약 체결
							</div>
							<div class="contentbox_div05_02">
								정부조달 (G2B) 나라장터 입찰 분석 서비스 지원
							</div>
						</div>
						<div class="clear"></div>
					</div>

					<div class="div_margin6">
						<div class="fl div_margin">
							<img src="${resourcePrefix }/images/company/mr_yy011.gif" alt="2009. 12" />
						</div>
						<div class="fl div_margin10">
							<div class="contentbox_div05_02">
								미래입찰연구소 설립
							</div>
							<div class="contentbox_div05_02">
								공공 조달시장 분석
							</div>
							<div class="contentbox_div05_02">
								나라장터 정보 유료서비스 개시
							</div>
							<div class="contentbox_div05_02">
								전자입찰 정보수집
							</div>
							<div class="contentbox_div05_02">
								로봇시스템 개발착수
							</div>
						</div>
						<div class="clear"></div>
					</div>

				</div> --%>
				
				<div class="div_margin9 div_margin">
					<br><img src="${resourcePrefix}/images/company/mr_company_04.jpg " alt="미래입찰 연혁" />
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
</div>


</body>
</html>