<%
 /**
  * @File Name : bid_01_01.jsp
  * @Description : 부가서비스_전자입찰관리지침_국방부 이용자 등록_공동수급협정서제출절차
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

		<!-- <div class="Sub_body01"></div> -->
		<!-- <div class="Sub_body03"> -->

			<%-- <!--[Left]--> 
				<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontLnb.jsp" >
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[Left end]--> --%>

			<!--[Body]-->
			<!-- <div class="fl Sub_body_cont"> -->

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 국방부 이용자 등록 &gt; 공동수급협정서제출절차</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Box menu]-->
					<!-- <div class="contentbox_div06 div_margin11 txt_hit">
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
					</div> -->
					<div class="tabs03 new_tab tab_08 div_margin11">
		                <ul>
		                    <li class="current"><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
		                </ul>
		            </div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li class="current"><a href="/front/addition/bid_01_01.do"><span>공동수급협정서제출절차</span></a></li>
							<li><a href="/front/addition/bid_01_02.do"><span>공통도급분담이행</span></a></li>
							<li><a href="/front/addition/bid_01_03.do"><span>공동수급형정서제출</span></a></li>
							<li><a href="/front/addition/bid_01_04.do"><span>국방부이용자등록</span></a></li>
							<li><a href="/front/addition/bid_01_05.do"><span>국방부투찰</span></a></li>
						</ul>
					</div> -->
					<ul class="tab_s tab_s01">
		                <li class="first"><a class="on" href="/front/addition/bid_01_01.do">이용자등록</a></li> <li><a href="/front/addition/bid_01_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_01_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<%-- <div class="content_ico_div5">
							국내조달 공동수급협정서 제출 절차
						</div>
						<div class="div_margin13 contentbox_div05_02">
							입찰공고내역 조회
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img021.gif" alt="" />

							<br /><br />
							① 공동계약방식 여부 확인
							<br />
							② 입찰참가신청서 작성 : 대표업체만 입찰참가신청서를 제출한다.(구성업체는 아래화면의 3번만 처리한다.)
						</div>

						<div class="div_margin13 contentbox_div05_02">
							입찰참가신청서 작성(대표업체)
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img022.gif" alt="" />

							<br /><br />
							① 입찰보증금 작성
							<br />
							② 공동수급업체 설정 : "추가"버튼을 클릭하여 대표업체와 구성업체 선택 후 출자비율을 입력
							<br />
							③ 첨부서류 : 제출할 서류가 있을 경우 작성
						</div>

						<div class="div_margin13 contentbox_div05_02">
							공동수급동의(구성업체)
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img023.gif" alt="" />

							<br /><br />
							① 구성업체 선택 후 [조회]버튼을 클릭한다.
							<br />
							② 구성업체 미동의시는 진행상태가 "미동의"
							<br />
							③ [입찰참가신청서 조회/반려]버튼을 클릭하면 아래화면으로 이동

							<br /><br />

							<img src="${resourcePrefix}/images/07service/img024.gif" alt="" />

							<br /><br />
							① 공동수급업체 조회 : 대표업체가 작성한 입찰참가신청서를 조회
							<br />
							② 공동수급동의 : 구성업체가 공동수급협정에 동의
						</div>

						<div class="div_margin13 contentbox_div05_02">
							협정서 제출(대표업체)
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img025.gif" alt="" />

							<br /><br />
							① 공동수급업체 동의여부 확인
							<br />
							② [협정서제출]버튼을 클릭하면 입찰참가신청서가 신청됨.
						</div>

						<div class="div_margin13 contentbox_div05_02">
							공동수급협정서 출력(대표업체)
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img026.gif" alt="" />

							<br /><br />
							① 공동수급협정서 출력 : 계약체결시 공동수급협정서를 출력하여 제출

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img027.gif" alt="" />
						</div> --%>
						
						<div class="add_area area_2">
		                    <p class="s_tit">사전준비절차</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img048.gif" alt="" />
							<span>국방전자조달(전자입찰)에 참여하기 전에 조달업체에서 준비하여야 할 사항입니다.<br />국방전자조달 입찰참여 및 기타 업무를 처리하고자 하는 모든 업체는 공인인증기관에서 인증서를 발급받은 후 정부전자조달(G2B)에 업체등록을 한 다음 국방전자조달 홈페이지에서 사용자등록을 해야 합니다.<br />중앙조달(방위사업청에서 집행)인 경우는 품목등록 후 입찰이 가능합니다.</span>
		                </div>
		                
		               	<div class="add_area area_2">
		                    <p class="s_tit">공인인증서 신청/발급</p>
		                    <p>공인인증기관에 신청하여 발급받음</p>
		                    <span>한국정보인증(주) : www.signgate.com<br />한국증권전산(주) : www.signkorea.com<br />금융결재원 : www.yessign.or.kr<br />한국전자인증(주) : www.crosscert.com<br />한국무역정보통신(주) : www.tradesign.net<br />※ 공인 인증서는 "신원확인(사업자번호등 수록)"이 가능한 인증서로 발급받아야 함<br />⊙ 문의처 : 발급받은 인증기관</span>
		                </div>
		                
		               	<div class="add_area area_2">
		                    <p class="s_tit">업체등록</p>
							<span>공공기관과 계약을 체결하고자 하는 사업자는 정부전자조달(G2B:www.g2b.go.kr)에 업체등록을 해야 합니다.<br />G2B(나라장터)에 업체등록 승인된 업체정보가 국방전자조달에 즉시 전송되지 않으니 미리 G2B에 업체등록 및 승인을 받아야 합니다.<br />⊙ 문의처 : 조달청 1588-0800</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">사용자등록</p>
							<span>G2B(나라장터)에서 업체등록을 하고 승인을 받은 후 1일이 경과하여야 국방전자조달에서 사용자등록을 할 수 있습니다.</span><br />
		                    <span><strong class="number">1</strong> 국방전자조달 초기화면의 오른쪽 로그인 버튼 밑의 사용자버튼을 클릭하면 아래화면으로 이동된다. 사업자등록번호입력 후 확인버튼 클릭</span>
		                    <img src="${resourcePrefix}/images/07service/img049.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">2</strong> 인증서 선택</span>
		                    <img src="${resourcePrefix}/images/07service/img050.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">3</strong> 조달업체 이용약관 동의</span>
		                    <img src="${resourcePrefix}/images/07service/img051.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">4</strong> 청렴계약이행서약서 동의</span>
		                    <img src="${resourcePrefix}/images/07service/img052.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img052_2.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img052_3.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">5</strong> 청렴계약 이행 서약서 동의</span>
		                    <img src="${resourcePrefix}/images/07service/img052_4.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">6</strong> 사용자정보등록</span>
		                    <img src="${resourcePrefix}/images/07service/img053.gif" alt="" />
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">품목등록</p>
							<span>방위사업청에서 집행(공고 및 계약)하는 것을 중앙조달이라 하며 품목등재후 입찰이 가능합니다.<br />로그인→[업체등록→업체정보관리→국내업체관리→추가정보등록]메뉴에서 화면하단의 "추가정보등록"버튼 클릭하면 아래화면에서</span>
		                    <img src="${resourcePrefix}/images/07service/img053_2.gif" alt="" /><br /><br />
							<span>"추가" 버튼 클릭→품류 또는 품명으로 조회 후 선택 체크(복수선택 가능)<br />확인버튼을 클릭하면 등록품목명세 목록에서 선택한 품목이 추가됨.<br />첨부할 서류가 있을시 파일등록 버튼을 클릭하여 첨부한다.<br />기타 정보입력 후 저장 버튼 클릭하면 품목등재 신청 완료<br />품목등재 신청 후 증빙서류 제출 방법 : FAX, 인편, 우편으로 제출(FAX : 02-773-7587 / TEL : 02-2079-4115 제출부서 : 조달기획팀 국내조달원담당 : FAX전송시 반드시 기재)</span>
		                    
		                    <p>증빙서류 목록</p>
		                    <span>제조품목의 경우 : 공장등록증명서만 제출<br />판매품목의 경우 : 사업자등록증명원만 제출<br />* 식품, 의약품 등 정보 인,허가에 의해 제조하는 품목인 경우에는 인,허가증 추가 제출</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">기타 (FAQ 자주묻는 질문)</p>
		                    <span><strong class="number">1</strong> 정부전자조달(G2B)에 업체등록 후 바로 사용자등록이 가능하나요?</span>
		                    <div class="top_box">정부전자조달(G2B)에서 업체등록을 하고 승인을 받은 후 1일이 경과하여야 국방전자조달에서 사용자등록을 할 수 있습니다.</div>
		
		                    <span><strong class="number">2</strong> 은행에서 발급받은 인증서는 가능한가요?</span>
		                    <div class="top_box">전자거래용 공인인증서만 가능합니다.금융기관 자체에서 발급하는 인증서는 공인인증서가 아닌 사설인증서로는 국방전자조달에서는 사용이 불가합니다.</div>
		
		                    <span><strong class="number">3</strong> 업체정보는 어디에서 확인가능하나요?</span>
		                    <div class="top_box">로그인 후 업체등록->업체정보관리->국내업체정보조회에서 하실 수 있습니다.</div>
		
		                    <span><strong class="number">4</strong> 대표자명, 주소 등 업체정보는 어디에서 변경하나요?</span>
		                    <div class="top_box">정부전자조달(G2B)에서 대표자명, 주소 등 업체일반정보를 변경하고 승인을 받은 후 1일이 경과하면 국방전자조달에 반영이 됩니다.</div>
		
		                    <span><strong class="number">5</strong> 대표자정보를 G2B에 변경했는데 로그인하면 기존 대표자로 나타납니다.</span>
		                    <div class="top_box">로그인할 때 화면에 나타나는 이름은 [MYDAPA] 코너에서 변경하면 됩니다.실제로 G2B에서 넘어오는 대표자성명은 [업체등록] => [업체정보관리] => [국내업체정보조회]에서 확인하세요.</div>
		
		                    <span><strong class="number">6</strong> 나의입찰 등록하려고 하는데 품목등록이 안됐다고 뜹니다.</span>
		                    <div class="top_box">해당 입찰건에서 품목코드와 품명을 꼭 확인하시고, 국방전자조달 상단 메뉴 중 [업체등록] → [업체정보관리]클릭 → 좌측 [추가정보등록] 메뉴 클릭 → 하단 [추가정보등록] 버튼 클릭 → 기타 정보 입력하고 하단에 [등록품목명세]의 추가 버튼 클릭해서 입찰건에서 확인한 품명(품목코드)을 추가하고 [저장]버튼 클릭,[저장]버튼 클릭하면 알림창에 [제출서류], 팩스번호와 상담번호(2079-4115) 적혀있으니 30분후에 통화해서 승인해달라고 하시면 됩니다.</div>
		               </div>

					</div>
					<!--[Txt end]-->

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