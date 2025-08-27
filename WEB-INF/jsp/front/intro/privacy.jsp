<%
 /**
  * @File Name : privacy.jsp
  * @Description : 이용안내_개인정보취급방침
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

<c:set var="menuid" value="010002" />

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
                <p class="tit">이용약관</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;이용안내&nbsp;&nbsp;>&nbsp;&nbsp;개인정보취급방침</p>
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

				<%-- <div class="Sub_body015 fr">이용안내 &gt; 개인정보취급방침</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/guide/mr_title_guide03.gif" alt="개인정보취급방침" />
				</div> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4">

					<div class="contentbox_div06 div_margin11 txt_hit">
						'(주)미래입찰연구소'는 (이하 '회사'는)
						<br />고객님의 개인정보를 중요시하며, "정보통신망 이용촉진 및 정보보호"에 관한 법률을 준수하고 있습니다.
						<br />회사는 개인정보취급방침을 통하여 고객님께서 제공하시는 개인정보가 어떠한 용도와 방식으로 이용되고 있으며, 
						<br />개인정보보호를 위해 어떠한 조치가 취해지고 있는지 알려드립니다.
						<br />회사는 개인정보취급방침을 개정하는 경우 웹사이트 공지사항(또는 개별공지)을 통하여 공지할 것입니다.
						<br /><br /><strong>※ 본 방침은 : 2010 년 11 월 01 일 부터 시행됩니다.</strong>
					</div>

					<div class="content_ico_div5">
						수집하는 개인정보 항목
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 회원가입, 상담, 서비스 신청 등등을 위해 아래와 같은 개인정보를 수집하고 있습니다.
						<br /><br />ο 수집항목
						<br />&nbsp;&nbsp;&nbsp;이름, 생년월일, 성별, 로그인ID, 비밀번호, 자택 전화번호, 자택 주소, 휴대전화번호, 이메일, 직업, 결혼여부, 기념일,
						<br />&nbsp;&nbsp;&nbsp;주민등록번호, 사업자등록번호, 회사전화번호, 회사주소, 서비스 이용기록, 접속 로그, 쿠키, 접속 IP 정보, 결제기록
						<br /><br />ο 개인정보 수집방법
						<br />&nbsp;&nbsp;&nbsp;홈페이지(회원가입,게시판)의 이용조건및 절차에 관한 기본적인 권리, 책임, 의무사항들을 목적으로 합니다.
					</div>

					<div class="content_ico_div5">
						개인정보의 수집 및 이용목적
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 수집한 개인정보를 다음의 목적을 위해 활용합니다..
						<br /><br />ο 서비스 제공에 관한 계약 이행 및 서비스 제공에 따른 요금정산, 콘텐츠 제공, 구매 및 요금 결제, 물품배송 또는 청구지 등
						<br />&nbsp;&nbsp;&nbsp;발송 콘텐츠 제공
						<br /><br />ο 회원 관리
						<br />&nbsp;&nbsp;&nbsp;회원제 서비스 이용에 따른 본인확인, 개인 식별, 불량회원의 부정 이용 방지와 비인가 사용 방지, 가입 의사 확인, 연령확인,
						<br />&nbsp;&nbsp;&nbsp;불만처리 등 민원처리, 고지사항 전달
					</div>

					<div class="content_ico_div5">
						개인정보의 보유 및 이용기간
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 개인정보 수집 및 이용목적이 달성된 후에는 예외 없이 해당 정보를 지체 없이 파기합니다.
					</div>

					<div class="content_ico_div5">
						개인정보의 파기절차 및 방법
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 원칙적으로 개인정보 수집 및 이용목적이 달성된 후에는 해당 정보를 지체없이 파기합니다. 파기절차 및 방법은 다음과 
						<br />같습니다.
						<br /><br />ο 파기절차
						<br />&nbsp;&nbsp;&nbsp;회원님이 회원가입 등을 위해 입력하신 정보는 목적이 달성된 후 별도의 DB로 옮겨져(종이의 경우 별도의 서류함) 내부 방침 
						<br />&nbsp;&nbsp;&nbsp;및 기타 관련 법령에 의한 정보보호 사유에 따라(보유 및 이용기간 참조) 일정 기간 저장된 후 파기되어집니다.
						<br />&nbsp;&nbsp;&nbsp;별도 DB로 옮겨진 개인정보는 법률에 의한 경우가 아니고서는 보유되어지는 이외의 다른 목적으로 이용되지 않습니다.

						<br /><br />ο 파기방법 
						<br />&nbsp;&nbsp;&nbsp;- 전자적 파일형태로 저장된 개인정보는 기록을 재생할 수 없는 기술적 방법을 사용하여 삭제합니다.
					</div>

					<div class="content_ico_div5">
						개인정보 제공
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 이용자의 개인정보를 원칙적으로 외부에 제공하지 않습니다. 다만, 아래의 경우에는 예외로 합니다.
						<br />- 이용자들이 사전에 동의한 경우
						<br />- 법령의 규정에 의거하거나, 수사 목적으로 법령에 정해진 절차와 방법에 따라 수사기관의 요구가 있는 경우
					</div>

					<div class="content_ico_div5">
						수집한 개인정보의 위탁
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 고객님의 동의없이 고객님의 정보를 외부 업체에 위탁하지 않습니다. 향후 그러한 필요가 생길 경우, 위탁 대상자와 위탁 
						업무 내용에 대해 고객님에게 통지하고 필요한 경우 사전 동의를 받도록 하겠습니다.
					</div>

					<div class="content_ico_div5">
						이용자 및 법정대리인의 권리와 그 행사방법
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						이용자 및 법정 대리인은 언제든지 등록되어 있는 자신 혹은 당해 만 14세 미만아동의 개인정보를 조회하거나 수정할 수 있으며 
						가입해지를 요청할 수도 있습니다.
						<br />이용자 혹은 만 14세 미만 아동의 개인정보 조회?수정을 위해서는 '개인정보변경'(또는 '회원정보수정' 등)을 가입해지(동의철회)
						를 위해서는 "회원탈퇴"를 클릭하여 본인 확인 절차를 거치신 후 직접 열람, 정정 또는 탈퇴가 가능합니다.
						<br />혹은 개인정보관리책임자에게 서면, 전화 또는 이메일로 연락하시면 지체없이 조치하겠습니다.
						<br />귀하가 개인정보의 오류에 대한 정정을 요청하신 경우에는 정정을 완료하기 전까지 당해 개인정보를 이용 또는 제공하지 
						않습니다. 또한 잘못된 개인정보를 제3자에게 이미 제공한 경우에는 정정 처리결과를 제3자에게 지체없이 통지하여 정정이
						이루어지도록 하겠습니다.
						<br />회사는 이용자 혹은 법정 대리인의 요청에 의해 해지 또는 삭제된 개인정보는 "회사가 수집하는 개인정보의 보유 및 이용기간"에 
						명시된 바에 따라 처리하고 그 외의용도로 열람 또는 이용할 수 없도록 처리하고 있습니다.
					</div>

					<div class="content_ico_div5">
						개인정보 자동수집 장치의 설치, 운영 및 그 거부에 관한 사항
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 귀하의 정보를 수시로 저장하고 찾아내는 '쿠키(cookie)' 등을 운용합니다. 쿠키란 회사의 웹사이트를 운영하는데 이용되
						는 서버가 귀하의 브라우저에 보내는 아주 작은 텍스트 파일로서 귀하의 컴퓨터 하드디스크에 저장됩니다. 회사은(는) 다음과 
						같은 목적을 위해 쿠키를 사용합니다.

						<br /><br /><br />▶ 쿠키 등 사용 목적
						<br />&nbsp;&nbsp;&nbsp;&nbsp;- 회원과 비회원의 접속 빈도나 방문 시간 등을 분석, 이용자의 취향과 관심분야를 파악 및 자취 추적, 각종 이벤트 참여 정도 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;및 방문 회수 파악 등을 통한 타겟 마케팅 및 개인 맞춤 서비스 제공 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;귀하는 쿠키 설치에 대한 선택권을 가지고 있습니다. 따라서, 귀하는 웹브라우저에서 옵션을 설정함으로써 모든 쿠키를 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;허용하거나, 쿠키가 저장될 때마다 확인을 거치거나, 아니면 모든 쿠키의 저장을 거부할 수도 있습니다. 

						<br /><br />▶ 쿠키 설정 거부 방법
						<br />&nbsp;&nbsp;&nbsp;&nbsp;예: 쿠키 설정을 거부하는 방법으로는 회원님이 사용하시는 웹 브라우저의 옵션을 선택함으로써 모든 쿠키를 허용하거나 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;쿠키를 저장할 때마다 확인을 거치거나, 모든 쿠키의 저장을 거부할 수 있습니다. 
						<br /><br />&nbsp;&nbsp;&nbsp;설정방법 예(인터넷 익스플로어의 경우)
						<br />&nbsp;&nbsp;&nbsp;: 웹 브라우저 상단의 도구 &gt; 인터넷 옵션 &gt; 개인정보
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;단, 귀하께서 쿠키 설치를 거부하였을 경우 서비스 제공에 어려움이 있을 수 있습니다.
					</div>

					<div class="content_ico_div5">
						개인정보에 관한 민원서비스
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사는 고객의 개인정보를 보호하고 개인정보와 관련한 불만을 처리하기 위하여 아래와 같이 관련 부서 및 
						개인정보관리책임자를 지정하고 있습니다..


						<br /><br />개인정보관리책임자 성명 : 황혜진
						<br />전화번호 : 031-484-8878
						<br />이메일 : miraebid8878@hanmail.net

						<br /><br />귀하께서는 회사의 서비스를 이용하시며 발생하는 모든 개인정보보호 관련 민원을 개인정보관리책임자 혹은 담당부서로 
						신고하실 수 있습니다. 회사는 이용자들의 신고사항에 대해 신속하게 충분한 답변을 드릴 것입니다.

						<br /><br />기타 개인정보침해에 대한 신고나 상담이 필요하신 경우에는 아래 기관에 문의하시기 바랍니다.
						<br />1.개인분쟁조정위원회 (www.1336.or.kr/1336)
						<br />2.정보보호마크인증위원회 (www.eprivacy.or.kr/02-580-0533~4)
						<br />3.대검찰청 인터넷범죄수사센터 (http://icic.sppo.go.kr/02-3480-3600)
						<br />4.경찰청 사이버테러대응센터 (www.ctrc.go.kr/02-392-0330)
					</div>

				</div> -->
				
				<div class="top_box">'(주)미래입찰연구소'는 (이하 '회사'는) 고객님의 개인정보를 중요시하며, "정보통신망 이용촉진 및 정보보호"에 관한 법률을 준수하고 있습니다. 회사는 개인정보취급방침을 통하여 고객님께서 제공하시는 개인정보가 어떠한 용도와 방식으로 이용되고 있으며, 개인정보보호를 위해 어떠한 조치가 취해지고 있는지 알려드립니다. 회사는 개인정보취급방침을 개정하는 경우 웹사이트 공지사항(또는 개별공지)을 통하여 공지할 것입니다. <br /><strong>※ 본 방침은 : 2010 년 11 월 01 일 부터 시행됩니다.</strong></div>
           
	        	<div class="add_box">
	            
					<div class="add_area">
						<p class="s_tit">수집하는 개인정보 항목</p>
						<span>회사는 회원가입, 상담, 서비스 신청 등등을 위해 아래와 같은 개인정보를 수집하고 있습니다.</span>
	                    <div class="add_area">
	                        <p>수집항목</p>
	                        <span>이름, 생년월일, 성별, 로그인ID, 비밀번호, 자택 전화번호, 자택 주소, 휴대전화번호, 이메일, 직업, 결혼여부, 기념일, 주민등록번호, 사업자등록번호, 회사전화번호, 회사주소, 서비스 이용기록, 접속 로그, 쿠키, 접속 IP 정보, 결제기록</span><br />
	                        <p>개인정보 수집방법</p>
	                        <span>홈페이지(회원가입,게시판)의 이용조건및 절차에 관한 기본적인 권리, 책임, 의무사항들을 목적으로 합니다. </span>
	                    </div>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">개인정보의 수집 및 이용목적</p>
						<span>회사는 수집한 개인정보를 다음의 목적을 위해 활용합니다.</span>
						<div class="add_area">
	                        <p>서비스 제공에 관한 계약 이행 및 서비스 제공에 따른 요금정산, 콘텐츠 제공, 구매 및 요금 결제, 물품배송 또는 청구지 등 발송 콘텐츠 제공</p><br />
	                        <p>회원 관리</p>
	                        <span>회원제 서비스 이용에 따른 본인확인, 개인 식별, 불량회원의 부정 이용 방지와 비인가 사용 방지, 가입 의사 확인, 연령확인, 불만처리 등 민원처리, 고지사항 전달</span>
	                    </div>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">개인정보의 보유 및 이용기간</p>
						<span>회사는 개인정보 수집 및 이용목적이 달성된 후에는 예외 없이 해당 정보를 지체 없이 파기합니다.</span>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">개인정보의 파기절차 및 방법</p>
						<span>회사는 원칙적으로 개인정보 수집 및 이용목적이 달성된 후에는 해당 정보를 지체없이 파기합니다. 파기절차 및 방법은 다음과 같습니다.</span>
						<div class="add_area">
	                        <p>파기절차</p>
	                        <span>회원님이 회원가입 등을 위해 입력하신 정보는 목적이 달성된 후 별도의 DB로 옮겨져(종이의 경우 별도의 서류함) 내부 방침 및 기타 관련 법령에 의한 정보보호 사유에 따라(보유 및 이용기간 참조) 일정 기간 저장된 후 파기되어집니다. 별도 DB로 옮겨진 개인정보는 법률에 의한 경우가 아니고서는 보유되어지는 이외의 다른 목적으로 이용되지 않습니다.</span><br />
	                        <p>파기방법</p>
	                        <span>전자적 파일형태로 저장된 개인정보는 기록을 재생할 수 없는 기술적 방법을 사용하여 삭제합니다.</span>
	                    </div>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">수집한 개인정보의 위탁</p>
						<span>회사는 고객님의 동의없이 고객님의 정보를 외부 업체에 위탁하지 않습니다. 향후 그러한 필요가 생길 경우, 위탁 대상자와 위탁업무 내용에 대해 고객님에게 통지하고 필요한 경우 사전 동의를 받도록 하겠습니다.</span>
	                </div>                    
	
					<div class="add_area">
						<p class="s_tit">이용자 및 법정대리인의 권리와 그 행사방법</p>
						<span>이용자 및 법정 대리인은 언제든지 등록되어 있는 자신 혹은 당해 만 14세 미만아동의 개인정보를 조회하거나 수정할 수 있으며가입해지를 요청할 수도 있습니다.<br />이용자 혹은 만 14세 미만 아동의 개인정보 조회, 수정을 위해서는 '개인정보변경'(또는 '회원정보수정' 등)을 가입해지(동의철회) 를 위해서는 "회원탈퇴"를 클릭하여 본인 확인 절차를 거치신 후 직접 열람, 정정 또는 탈퇴가 가능합니다.<br />혹은 개인정보관리책임자에게 서면, 전화 또는 이메일로 연락하시면 지체없이 조치하겠습니다.<br />귀하가 개인정보의 오류에 대한 정정을 요청하신 경우에는 정정을 완료하기 전까지 당해 개인정보를 이용 또는 제공하지않습니다. 또한 잘못된 개인정보를 제3자에게 이미 제공한 경우에는 정정 처리결과를 제3자에게 지체없이 통지하여 정정이이루어지도록 하겠습니다.<br />회사는 이용자 혹은 법정 대리인의 요청에 의해 해지 또는 삭제된 개인정보는 "회사가 수집하는 개인정보의 보유 및 이용기간"에명시된 바에 따라 처리하고 그 외의용도로 열람 또는 이용할 수 없도록 처리하고 있습니다.</span>
	                </div> 
	                
					<div class="add_area">                
						<p class="s_tit">개인정보 자동수집 장치의 설치, 운영 및 그 거부에 관한 사항</p>
						<span>회사는 귀하의 정보를 수시로 저장하고 찾아내는 '쿠키(cookie)' 등을 운용합니다. 쿠키란 회사의 웹사이트를 운영하는데 이용되는 서버가 귀하의 브라우저에 보내는 아주 작은 텍스트 파일로서 귀하의 컴퓨터 하드디스크에 저장됩니다. 회사은(는) 다음과같은 목적을 위해 쿠키를 사용합니다.</span>
						<div class="add_area">
	                        <p>쿠키 등 사용 목적</p>
	                        <span>회원과 비회원의 접속 빈도나 방문 시간 등을 분석, 이용자의 취향과 관심분야를 파악 및 자취 추적, 각종 이벤트 참여 정도 및 방문 회수 파악 등을 통한 타겟 마케팅 및 개인 맞춤 서비스 제공<br />귀하는 쿠키 설치에 대한 선택권을 가지고 있습니다. 따라서, 귀하는 웹브라우저에서 옵션을 설정함으로써 모든 쿠키를 허용하거나, 쿠키가 저장될 때마다 확인을 거치거나, 아니면 모든 쿠키의 저장을 거부할 수도 있습니다.</span><br />
	                        <p>쿠키 설정 거부 방법</p>
	                        <span>예: 쿠키 설정을 거부하는 방법으로는 회원님이 사용하시는 웹 브라우저의 옵션을 선택함으로써 모든 쿠키를 허용하거나 쿠키를 저장할 때마다 확인을 거치거나, 모든 쿠키의 저장을 거부할 수 있습니다.</span><br />
	                        <p>설정방법 예(인터넷 익스플로어의 경우)</p>
	                        <span>: 웹 브라우저 상단의 도구 > 인터넷 옵션 > 개인정보<br />단, 귀하께서 쿠키 설치를 거부하였을 경우 서비스 제공에 어려움이 있을 수 있습니다.</span>
	                    </div>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">개인정보에 관한 민원서비스</p>
						<span>회사는 고객의 개인정보를 보호하고 개인정보와 관련한 불만을 처리하기 위하여 아래와 같이 관련 부서 및개인정보관리책임자를 지정하고 있습니다.</span><br />
						<span>개인정보관리책임자 성명 : 황혜진</span>
						<span>전화번호 : 031-484-8878</span>
						<span>이메일 : miraebid8878@hanmail.net</span><br />
						<span>귀하께서는 회사의 서비스를 이용하시며 발생하는 모든 개인정보보호 관련 민원을 개인정보관리책임자 혹은 담당부서로신고하실 수 있습니다. 회사는 이용자들의 신고사항에 대해 신속하게 충분한 답변을 드릴 것입니다.</span><br />
						<span>기타 개인정보침해에 대한 신고나 상담이 필요하신 경우에는 아래 기관에 문의하시기 바랍니다.</span>
	                    <span>1.개인분쟁조정위원회 (www.1336.or.kr/1336)</span>
	                    <span>2.정보보호마크인증위원회 (www.eprivacy.or.kr/02-580-0533~4)</span>
	                    <span>3.대검찰청 인터넷범죄수사센터 (http://icic.sppo.go.kr/02-3480-3600)</span>
	                    <span>4.경찰청 사이버테러대응센터 (www.ctrc.go.kr/02-392-0330) </span>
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