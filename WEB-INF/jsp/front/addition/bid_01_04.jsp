<%
 /**
  * @File Name : bid_01_04.jsp
  * @Description : 부가서비스_전자입찰관리지침_국방부 이용자 등록_국방부 이용자 등록하는 방법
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

<c:set var="menuid" value="007008" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>

<body>


<div class="Layout01">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" >
		<jsp:param name="menuid" value="${menuid}"/>
	</jsp:include>			
	<!--[Top End]-->

	<!--[Content]-->
	<div class="Middle">

		<div class="Sub_body01"></div>
		<div class="Sub_body03">

			<!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]-->

			<!--[Body]-->
			<div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 국방부 이용자 등록 &gt; 국방부 이용자 등록하는 방법</div>
				<div class="clear"></div>
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<div class="txt_pad4">

					<!--[Box menu]-->
					<div class="contentbox_div06 div_margin11 txt_hit">
						<a class="fb" href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_02.do"><span>수자원공사</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_04.do"><span>철도시설공단</span></a> 

						<br /><br />

						<a href="/front/addition/bid_05_01.do"><span>주택공사, 도로공사 등록방법 및 투찰하는방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_06.do"><span>한국가스공사-협정방법</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
							<li><a href="/front/addition/bid_01_01.do"><span>공동수급협정서제출절차</span></a></li>
							<li><a href="/front/addition/bid_01_02.do"><span>공통도급분담이행</span></a></li>
							<li><a href="/front/addition/bid_01_03.do"><span>공동수급형정서제출</span></a></li>
							<li class="current"><a href="/front/addition/bid_01_04.do"><span>국방부이용자등록</span></a></li>
							<li><a href="/front/addition/bid_01_05.do"><span>국방부투찰</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="content_ico_div5">
							사전준비절차
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img048.gif" alt="" />

							<br /><br />
							국방전자조달(전자입찰)에 참여하기 전에 조달업체에서 준비하여야 할 사항입니다.
							<br />
							국방전자조달 입찰참여 및 기타 업무를 처리하고자 하는 모든 업체는 공인인증기관에서 인증서를 발급받은 후 정부전자조달(G2B)에 업체등록을 한 다음 국방전자조달 홈페이지에서 사용자등록을 해야 합니다.
							<br />
							중앙조달(방위사업청에서 집행)인 경우는 품목등록 후 입찰이 가능합니다. 
						</div>

						<div class="fb">
							1. 공인인증서 신청/발급
						</div>
						<br />
						<div class="div_margin13 contentbox_div05_02">
							공인인증기관에 신청하여 발급받음
						</div>
						<div class="div_margin13 txt_hit">
							&nbsp;&nbsp;⊙ 한국정보인증(주) : www.signgate.com
							<br />
							&nbsp;&nbsp;⊙ 한국증권전산(주) : www.signkorea.com
							<br />
							&nbsp;&nbsp;⊙ 금융결재원 : www.yessign.or.kr
							<br />
							&nbsp;&nbsp;⊙ 한국전자인증(주) : www.crosscert.com
							<br />
							&nbsp;&nbsp;⊙ 한국무역정보통신(주) : www.tradesign.net
							<br />
							&nbsp;&nbsp;※ 공인 인증서는 "신원확인(사업자번호등 수록)"이 가능한 인증서로 발급받아야 함
							<br />
							&nbsp;&nbsp;→ 문의처 : 발급받은 인증기관
						</div>

						<br /><br /><br />

						<div class="fb">
							2. 업체등록
						</div>
						<br />
						<div class="div_margin13 txt_hit">
							공공기관과 계약을 체결하고자 하는 사업자는 정부전자조달(G2B:www.g2b.go.kr)에 업체등록을 해야 합니다.
							<br />
							G2B(나라장터)에 업체등록 승인된 업체정보가 국방전자조달에 즉시 전송되지 않으니 미리 G2B에 업체등록 및 승인을 받아야 합니다.
							<br />
							→ 문의처 : 조달청 1588-0800
						</div>

						<br /><br /><br />

						<div class="fb">
							3. 사용자등록
						</div>
						<br />
						<div class="div_margin13 txt_hit">
							G2B(나라장터)에서 업체등록을 하고 승인을 받은 후 1일이 경과하여야 국방전자조달에서 사용자등록을 할 수 있습니다.

							<br /><br />

							1) 국방전자조달 초기화면의 오른쪽 로그인 버튼 밑의 사용자버튼을 클릭하면 아래화면으로 이동된다. 사업자등록번호입력 후 확인버튼 클릭
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img049.gif" alt="" />

							<br /><br />

							2) 인증서 선택
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img050.gif" alt="" />

							<br /><br />

							3) 조달업체 이용약관 동의
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img051.gif" alt="" />

							<br /><br />

							4) 청렴계약이행서약서 동의
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img052.gif" alt="" />

							<br /><br />

							5) 사용자정보등록
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img053.gif" alt="" />

							<br /><br /><br />
							※ 작성시 유의사항

							<br />

							<div class="contentbox_div05_02">
								아이디 : 사업자등록번호 + 숫자나 영문자1자리
							</div>

							<div class="contentbox_div05_02">
								담당자이름 : 사용자등록시의 담당자명 (대표자와 일치할 필요없음)
							</div>

							<div class="contentbox_div05_02">
								사용자유형
							</div>
							<div class="div_margin13 txt_hit">
								&nbsp;&nbsp;⊙ 조달업체마스터 : 최초 사용자는 필히 조달업체마스터
								<br />
								&nbsp;&nbsp;⊙ 조달업체 일반사용자 : 추가로 사용자아이디 생성시
							</div>

							<div class="contentbox_div05_02">
								비밀번호 : 영문,숫자,특수문자를 조합하여 만듬
							</div>

							<div class="contentbox_div05_02">
								주민등록번호 : 사용자의 주민등록번호 앞 6자리만 입력
							</div>

							<div class="contentbox_div05_02">
								E-mail : 방위사업처(ID+@dapa.go.kr) 자동부여
							</div>
						</div>

							<br /><br /><br />

						<div class="content_ico_div5">
							기 타(FAQ 자주묻는 질문)
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							1.정부전자조달(G2B)에 업체등록 후 바로 사용자등록이 가능하나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								정부전자조달(G2B)에서 업체등록을 하고 승인을 받은 후 1일이 경과하여야 국방전자조달에서 사용자등록을 할 수 있습니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							2.은행에서 발급받은 인증서는 가능한가요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								전자거래용 공인인증서만 가능합니다.금융기관 자체에서 발급하는 인증서는 공인인증서가 아닌 사설인증서로는 국방전자조달에서는 사용이 불가합니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							3.업체정보는 어디에서 확인가능하나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								 로그인 후 업체등록->업체정보관리->국내업체정보조회에서 하실 수 있습니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							4.대표자명, 주소 등 업체정보는 어디에서 변경하나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								 정부전자조달(G2B)에서 대표자명, 주소 등 업체일반정보를 변경하고 승인을 받은 후 1일이 경과하면 국방전자조달에 반영이 됩니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							5.대표자정보를 G2B에 변경했는데 로그인하면 기존 대표자로 나타납니다.
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								 로그인할 때 화면에 나타나는 이름은 [MYDAPA] 코너에서 변경하면 됩니다.실제로 G2B에서 넘어오는 대표자성명은 [업체등록] => [업체정보관리] => [국내업체정보조회]에서 확인하세요.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							6. 나의입찰 등록하려고 하는데 품목등록이 안됐다고 뜹니다.
						</div>
						<div class="div_margin13 contentbox_div07">
							<div class="content_ico_div6" style="line-height:18px;">
								 해당 입찰건에서 품목코드와 품명을 꼭 확인하시고, 국방전자조달 상단 메뉴 중 [업체등록] → [업체정보관리]클릭 → 좌측 [추가정보등록] 메뉴 클릭 → 하단 [추가정보등록] 버튼 클릭 → 기타 정보 입력하고 하단에 [등록품목명세]의 추가 버튼 클릭해서 입찰건에서 확인한 품명(품목코드)을 추가하고 [저장]버튼 클릭,[저장]버튼 클릭하면 알림창에 [제출서류], 팩스번호와 상담번호(2079-4115) 적혀있으니 30분후에 통화해서 승인해달라고 하시면 됩니다.
							</div>
						</div>

					</div>
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->

			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		</div>
		<div class="Sub_body02"></div>
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />			
	<!--[Copyright end]-->

</div>


</body>
</html>