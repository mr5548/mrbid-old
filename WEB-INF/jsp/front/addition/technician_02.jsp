<%
 /**
  * @File Name : technician_02.jsp
  * @Description : 부가서비스_건설업관리지침 주요개정내용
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

<c:set var="menuid" value="007003" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;인정범위확인표</p>
            </div>

		</div> <!-- //navi -->

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->
		<div class="content_box add_cont">

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 기술자인정범위확인표 &gt; 건설업관리지침 주요개정내용</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->

					<!--[Tab]-->
					<!-- <div class="tabs03"> -->
					<div class="tabs03 new_tab tab_05 div_margin11">
						<ul>
							<li><a href="/front/addition/technician_01.do"><span>건설업관리지침 별지5 명칭변경 및 통폐합 직종</span></a></li>
							<li class="current"><a class="m_left" href="/front/addition/technician_02.do"><span>건설업관리지침 주요개정내용</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <div class="hed_tit2">
							1.「국가기술자격법」에 의한 관련종목의 기술자격취득자의 범위변경
						</div> -->
						<p class="tit">1.「국가기술자격법」에 의한 관련종목의 기술자격취득자의 범위변경</p>

						<!-- <br />

						<div class="content_ico_div5">
							신규 배출이 중지된 기능사1급 기능종목 신설(25종목)
						</div>
						<div class="div_margin13 contentbox_div05_02 txt_hit">
							국가기술자격법령 개정에 의하여 신규배출은 중지되었으나, 여전히 종전 자격에 의하여 활동하고 있는 기능사1급 관련 종목 취득자의 기술능력 인정을 위한 종목 신설(25종목)
						</div>

						<div class="txt_pad4 div_margin13 contentbox_div07 div_margin11 txt_hit">
							⊙ 기계 : 기중기, 굴삭기, 불도저, 롤러, 모터그레이더, 로더, 지게차, 공기압추기, 쇄석기, 준설선
							<br />
							⊙ 토목 : 토목제도, 방수, 포장, 석공
							<br />
							⊙ 건축 : 건축제도, 유리시공, 비계, 도배, 건축도장, 거푸집, 철근, 창호제작(금속재), 온수온돌
							<br />
							⊙ 광업자원 : 지하수, 굴착
						</div> -->
						<div class="add_area">
		                    <p class="s_tit">신규 배출이 중지된 기능사1급 기능종목 신설(25종목)</p>
		                	<p>국가기술자격법령 개정에 의하여 신규배출은 중지되었으나, 여전히 종전 자격에 의하여 활동하고 있는 기능사1급 관련 종목 취득자의 기술능력 인정을 위한 종목 신설(25종목)</p>
		                    <span>⊙ 기계 : 기중기, 굴삭기, 불도저, 롤러, 모터그레이더, 로더, 지게차, 공기압추기, 쇄석기, 준설선</span>
		                    <span>⊙ 토목 : 토목제도, 방수, 포장, 석공</span>
		                    <span>⊙ 건축 : 건축제도, 유리시공, 비계, 도배, 건축도장, 거푸집, 철근, 창호제작(금속재), 온수온돌</span>
		                    <span>⊙ 광업자원 : 지하수, 굴착</span>
		                </div>

						<!-- <div class="content_ico_div5">
							국가기술자격법령 개정에 의한 기술자격 명칭 변경(3종목)
						</div>

						<div class="txt_pad4 div_margin13 contentbox_div07 div_margin11">
							⊙ 로울러 ⇒ 롤러, 모우터그레이더 ⇒ 모터그레이더, 로우더 ⇒ 로더
						</div> -->
						<div class="add_area">
		                    <p class="s_tit">국가기술자격법령 개정에 의한 기술자격 명칭 변경(3종목)</p>
		                    <span>⊙ 로울러 ⇒ 롤러, 모우터그레이더 ⇒ 모터그레이더, 로우더 ⇒ 로더</span>
		                </div>

						<!-- <br /><br />

						<div class="hed_tit2">
							2. 건설업자 주기적신고 기산일 명확화
						</div>

						<br /> -->
						<p class="tit">2. 건설업자 주기적신고 기산일 명확화</p>

						<!-- <div class="div_margin13 contentbox_div05_02 txt_hit">
							등록일로부터 3년마다 등록기준을 확인하는 주기적 갱신신고와 관련하여 건설업 폐업후 재등록시 재등록일을 신고일로 하였으나,
							<br />
							⊙ 주기적신고를 회피하기 위하여 고의로 폐업하는 등의 폐단이 우려되어 기보유했던 건설업종의 등록일 또는 주기적신고 수
							&nbsp;&nbsp;&nbsp;&nbsp;리일부터 3년이 경과한 날로 함
						</div>

						<br />

						<div class="div_margin13 contentbox_div05_02 txt_hit">
							건설업체의 경영상태 진단의 기준일과 관련하여, 기존업체의 신규업종추가는 신규신청에 준하도록 하고,
							<br />
							⊙ 주기적 신고시 진단의 기준일은 종전 "주기적 신고일의 직전월 말일"에서 "주기적 신고를 하는 날이 속하는 달의 직전월 말
							&nbsp;&nbsp;&nbsp;&nbsp;일"로 명확히 함
						</div> -->
						<div class="add_area">
		                	<p>등록일로부터 3년마다 등록기준을 확인하는 주기적 갱신신고와 관련하여 건설업 폐업후 재등록시 재등록일을 신고일로 하였으나,</p>
		                    <span>⊙ 주기적신고를 회피하기 위하여 고의로 폐업하는 등의 폐단이 우려되어 기보유했던 건설업종의 등록일 또는 주기적신고 수리일부터 3년이 경과한 날로 함</span>
		                    <p>건설업체의 경영상태 진단의 기준일과 관련하여, 기존업체의 신규업종추가는 신규신청에 준하도록 하고,</p>
		                    <span>⊙ 주기적 신고시 진단의 기준일은 종전 "주기적 신고일의 직전월 말일"에서 "주기적 신고를 하는 날이 속하는 달의 직전월 말일"로 명확히 함</span>
		                </div>

					</div>
					<!--[Txt end]-->

				<!-- </div> -->
				<!--[Content end]-->

			<!-- </div> -->
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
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