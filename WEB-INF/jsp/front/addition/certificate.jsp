<%
 /**
  * @File Name : certificate.jsp
  * @Description : 부가서비스_조달청인증서등록방법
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

<c:set var="menuid" value="007010" />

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
	<div class="Middle">
	
		<div class="sub_visual">
        	<div>
                <p class="tit">부가서비스</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;인증서등록방법</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 조달청인증서등록방법</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!-- <div class="content_ico_div5">
						인증서 등록방법
					</div>
					<div class="div_margin13 contentbox_div05_02">
						<strong>공인인증서 신청방법(법인)</strong>
					</div>
					<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
						◎ http://www.mrbid1.co.kr 에 접속, 공인인증서비스를 클릭한다.
						<br />
						◎ 인증서 발급절차 미리보기를 클릭하여 발급절차과정을 둘러본다.
						<br />
						◎ 하단에 사업장명, 사업자등록번호를 입력한 후 신청버튼을 누른다. 
						<br />
						◎ 화면에 출력되는 신청서에 입력란을 모두 작성하고 신청서출력을 눌러 신청서 한부를 먼서 인쇄한다.
						<br />
						◎ 신청서 출력이 완료되면 화면상의 인증서신청버튼을 클릭한다.
						<br />
						◎ 공인인증신청이 완료되면, 인증서발급에 필요한 서류들을 접수처로 발송한다.
						<br />
						◎ 공인인증서 신청비용 88,000원을 입금한다.(입금완료와 서류접수가 모두 완료되어야 발급이 가능하다.)
					</div>

					<br /> -->
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">인증서등록방법</p>
		                    <p>공인인증서 신청방법(법인)</p>
		                    <span>◎ http://www.bidcontrol.co.kr 에 접속, 공인인증서비스를 클릭한다.</span>
		                    <span>◎ 인증서 발급절차 미리보기를 클릭하여 발급절차과정을 둘러본다.</span>
		                    <span>◎ 하단에 사업장명, 사업자등록번호를 입력한 후 신청버튼을 누른다.</span>
		                    <span>◎ 화면에 출력되는 신청서에 입력란을 모두 작성하고 신청서출력을 눌러 신청서 한부를 먼서 인쇄한다.</span>
		                    <span>◎ 신청서 출력이 완료되면 화면상의 인증서신청버튼을 클릭한다.</span>
		                    <span>◎ 공인인증신청이 완료되면, 인증서발급에 필요한 서류들을 접수처로 발송한다.</span>
		                    <span>◎ 공인인증서 신청비용 88,000원을 입금한다.(입금완료와 서류접수가 모두 완료되어야 발급이 가능하다.)</span>
		                </div>

					<!-- <div class="div_margin13 contentbox_div05_02">
						<strong>공인인증서 발급방법(법인)</strong>
					</div>
					<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
						◎ 공인인증서 신청시 기재한 E-Mail을 확인한다.(입금 및 서류접수완료시 E-mail로 전송)
						<br />
						◎ E-Mail에 명시된 참조번호와 인가코드를 확인한다.
						<br />
						◎ http://www.crosscert.com 한국전자인증 홈페이지로 이동한다.
						<br />
						◎ 메인페이지 메뉴의 [공인인증서비스]→[발급관리]→[발급]을 클릭한다.
						<br />
						◎ 이용약관에 동의한 후 참조번호와 인가코드를 입력한다.
						<br />
						◎ 저장매체를 선택한 후 비밀번호를 입력한다.
						<br />
						◎ 신뢰성 확인여부에서 예를 클릭하면 인증서발급이 완료된다.
					</div>

					<br /> -->
						<div class="add_area area_2">
		                    <p>공인인증서 발급방법(법인)</p>
		                    <span>◎ 공인인증서 신청시 기재한 E-Mail을 확인한다.(입금 및 서류접수완료시 E-mail로 전송)</span>
		                    <span>◎ E-Mail에 명시된 참조번호와 인가코드를 확인한다.</span>
		                    <span>◎ http://www.crosscert.com 한국전자인증 홈페이지로 이동한다.</span>
		                    <span>◎ 메인페이지 메뉴의 [공인인증서비스]→[발급관리]→[발급]을 클릭한다.</span>
		                    <span>◎ 이용약관에 동의한 후 참조번호와 인가코드를 입력한다.</span>
		                    <span>◎ 저장매체를 선택한 후 비밀번호를 입력한다.</span>
		                    <span>◎ 신뢰성 확인여부에서 예를 클릭하면 인증서발급이 완료된다.</span>
		                </div>

					<!-- <div class="div_margin13 contentbox_div05_02">
						<strong>공인인증서 발급방법(개인)</strong>
					</div>
					<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
						ⓐ 개인인증제도 도입
						<br />
						&nbsp;&nbsp;&nbsp;◎ 조달청은 2007년 10월 1일부터 나라장터를 이용한 입찰참여시 개인용 공인인 증서 절차(즉, 사전에 나라장터에 등록된 자
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;격 있는 입찰자)를 거쳐야만 유효한 입찰서를 제출할 수 있게끔 변경되었다. 또한, 개인용 공인인증서는 사업자용 공인인
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;증서와는 달리 무료로 받을 수 있다.
						<br /><br />
						ⓑ 개인용 공인인증서 발급절차
						<br />
						<table width="100%" class="table07">
							<caption>
								개인용 공인인증서 발급절차
							</caption>

							<tbody>
								<tr>
									<th class="txt_l" width="35%" scope="row">01. 약관동의</th>
									<td class="txt_l">
										전자금융거래기본약관, 전자금융서비스이용약관, 공인인증서비스(YESSIGN)이용약관을 확인하고 동의한다.
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">02. 사용자 본인확인</th>
									<td class="txt_l">
										지점에서 인터넷뱅킹 신청시 지정한 사용자ID와 사용자암호, 주민등록번호를 입력한다.
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">03. 발급대상 인증서 선택</th>
									<td class="txt_l">
										발급하고자 하는 개인용인증서의 종류와 그 사용내역을 확인하고 선택한다. 개인범용을 선택하는 경우 공인인증기관을 선택하고 약관에 동의하여야 한다.(개인범용[연 4,400원] 똔즌 개인은행/신용카드/보험용(무료)
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">04. 출금계좌 및 보안카드 입력</th>
									<td class="txt_l">
										본인의 인터넷뱅킹에 등록된 출금계좌번호와 계좌비밀번호, 지점에서 수령한 보안카드의 지정번호를 입력한다.
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">05. 수수료 출금 및 예약확인</th>
									<td class="txt_l">
										개인범용인증서 수수료 유료화에 따른 수수료금액 및 출금계좌번호를 확인한다.
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">06. 고객세부정보 입력</th>
									<td class="txt_l">
										고객의 주소, 전화번호등의 세부정보를 입력한다. 본페이지에서 입력한 고객정보는 공인인증서 발급용도로 사용된다.
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">07. 인증서암호 및 저장위치 선정</th>
									<td class="txt_l">
										공인인증서를 저장한 위치를 선택한 후, 앞으로 인증서 로그인시 사용할 암호 8자리 이상을 입력한다.
									</td>
								</tr>
								<tr>
									<th class="txt_l" scope="row">08. 인증서발급 완료</th>
									<td class="txt_l">
										공인인증서 발급이 완료되면, 인증서암호를 입력하고 로그인하면 편리한 인터넷뱅킹이 가능하다.
									</td>
								</tr>
							</tbody>

						</table>
					</div>

					<br /> -->
						<div class="add_area area_2">
		                    <p>공인인증서 발급방법(개인)</p>
		                    <span>ⓐ 개인인증제도 도입</span>
		                        <div class="area_3">◎ 조달청은 2007년 10월 1일부터 나라장터를 이용한 입찰참여시 개인용 공인인 증서 절차(즉, 사전에 나라장터에 등록된 자격 있는 입찰자)를 거쳐야만 유효한 입찰서를 제출할 수 있게끔 변경되었다. 또한, 개인용 공인인증서는 사업자용 공인인증서와는 달리 무료로 받을 수 있다.</div>
		                    <span>ⓑ 개인용 공인인증서 발급절차</span><br />
		                    <table width="100%" class="table07 tb_07">
		                        <colgroup>
		                            <col width="210px" />
		                            <col width="" />
		                        </colgroup>
		                        <tbody>
		                            <tr>
		                                <th class="txt_l">01. 약관동의</th>
		                                <td>전자금융거래기본약관, 전자금융서비스이용약관, 공인인증서비스(YESSIGN)이용약관을 확인하고 동의한다.</td>
		                            </tr>
		                            <tr>
		                                <th class="txt_l">02. 사용자 본인확인</th>
		                                <td>지점에서 인터넷뱅킹 신청시 지정한 사용자ID와 사용자암호, 주민등록번호를 입력한다.</td>
		                            </tr>
		                            <tr>
		                                <th class="txt_l">03. 발급대상 인증서 선택</th>
		                                <td>발급하고자 하는 개인용인증서의 종류와 그 사용내역을 확인하고 선택한다. 개인범용을 선택하는 경우 공인인증기관을 선택하고 약관에 동의하여야 한다.(개인범용[연 4,400원] 똔즌 개인은행/신용카드/보험용(무료)</td>
		                            </tr>
		                            <tr>
		                                <th class="txt_l">04. 출금계좌 및 보안카드 입력</th>
		                                <td>본인의 인터넷뱅킹에 등록된 출금계좌번호와 계좌비밀번호, 지점에서 수령한 보안카드의 지정번호를 입력한다.</td>
		                            </tr>
		                            <tr>
		                                <th class="txt_l">05. 수수료 출금 및 예약확인</th>
		                                <td>개인범용인증서 수수료 유료화에 따른 수수료금액 및 출금계좌번호를 확인한다.</td>
		                            </tr>
		
		                            <tr>
		                                <th class="txt_l">06. 고객세부정보 입력</th>
		                                <td>고객의 주소, 전화번호등의 세부정보를 입력한다. 본페이지에서 입력한 고객정보는 공인인증서 발급용도로 사용된다.</td>
		                            </tr>
		                            <tr>
		                                <th class="txt_l">07. 인증서암호 및 저장위치 선정</th>
		                                <td>공인인증서를 저장한 위치를 선택한 후, 앞으로 인증서 로그인시 사용할 암호 8자리 이상을 입력한다.</td>
		                            </tr>
		                            <tr>
		                                <th class="txt_l">08. 인증서발급 완료</th>
		                                <td>공인인증서 발급이 완료되면, 인증서암호를 입력하고 로그인하면 편리한 인터넷뱅킹이 가능하다.</td>
		                            </tr>
		                        </tbody>
		                    </table>
		                    
		                </div>

					<!-- <div class="div_margin13 contentbox_div05_02">
						<strong>공인인증서 등록방법(나라장터)</strong>
					</div>
					<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
						◎ 좌측에 있는 인증서관리메뉴의 인증서 신규 등록을 클릭한다.
						<br />
						◎ 사업자등록번호를 입력하고 확인을 누르면 이용약관이 나타난다.
						<br />
						◎ 동의함 버튼을 클릭하면 다음화면으로 이동한다. 이용약관을 반드시 읽어보고 동의버튼을 누른다.
						<br />
						◎ 기본정보의 내용에 사용자의 업체인지 확인한다.
						<br />
						◎  인증서 정보란에 사용자정보를 입력한다. 
						<br />
						◎ 등록버튼을 클릭하면 인증서 선택창이 나온다.
					</div> -->
						<div class="add_area area_2">
		                    <p>공인인증서 등록방법(나라장터)</p>
		                    <span>◎ 좌측에 있는 인증서관리메뉴의 인증서 신규 등록을 클릭한다.</span>
		                    <span>◎ 사업자등록번호를 입력하고 확인을 누르면 이용약관이 나타난다.</span>
		                    <span>◎ 동의함 버튼을 클릭하면 다음화면으로 이동한다. 이용약관을 반드시 읽어보고 동의버튼을 누른다.</span>
		                    <span>◎ 기본정보의 내용에 사용자의 업체인지 확인한다.</span>
		                    <span>◎ 인증서 정보란에 사용자정보를 입력한다.</span>
		                    <span>◎ 등록버튼을 클릭하면 인증서 선택창이 나온다.</span>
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
	
	</div> <!-- //warp -->

</div>


</body>
</html>