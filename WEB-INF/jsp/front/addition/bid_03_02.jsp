<%
 /**
  * @File Name : bid_03_02.jsp
  * @Description : 부가서비스_전자입찰관리지침_조달청 이용자등록,투찰방법,공동도급_투찰하는방법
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 조달청 이용자등록,투찰방법,공동도급 &gt; 투찰하는 방법</div>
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
						<a href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a href="/front/addition/bid_02.do"><span>수자원공사</span></a>
						<span>&nbsp;l&nbsp;</span>
						<a class="fb" href="/front/addition/bid_03_01.do"><span>조달청 이용자등록,투찰방법,공동도급</span></a>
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
		                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
		                </ul>
		            </div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<!-- <div class="tabs03">
						<ul>
							<li><a href="/front/addition/bid_03_01.do"><span>이용자등록</span></a></li>
							<li class="current"><a href="/front/addition/bid_03_02.do"><span>투찰하는방법</span></a></li>
							<li><a href="/front/addition/bid_03_03.do"><span>공동수급협정서 작성방법</span></a></li>
							<li><a href="/front/addition/bid_03_04.do"><span>공동수급협정서 승인하는 방법</span></a></li>
						</ul>
					</div> -->
					
					<ul class="tab_s tab_s01">
		                <li class="first"><a href="/front/addition/bid_03_01.do">이용자등록</a></li> <li><a class="on" href="/front/addition/bid_03_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_03_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<%-- <div class="content_ico_div5">
							 조달청 투찰하는 방법
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img069.gif" alt="" />

							<br /><br />
							1. 나라장터 (www.g2b.go.kr)로 접속 후 인증서(법인)으로 로그인 후, - 상단에 [ 시설 ]을 클릭합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img070.gif" alt="" />

							<br /><br />
							2. 시설공고현황 - 공고명 또는 입찰공고번호로 검색합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img071.gif" alt="" />

							<br /><br />
							3. 공고가 검색되었으면 해당공고의 [투찰] 버튼을 누릅니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img072.gif" alt="" />

							<br /><br />
							4.법인인증서를 선택하고 비밀번호를 입력합니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img073.gif" alt="" />

							<br /><br />
							5. 입찰서에 입찰금액을 넣고 저장 후 송신합니다. (첨부문서는 별도로 첨부안하셔도 됩니다.)

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img074.gif" alt="" />

							<br /><br />
							6. 투찰금액을 확인하시고 확인버튼을 누릅니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img075.gif" alt="" />

							<br /><br />
							7. 2개의 예가번호를 선택하시면 됩니다 .( 예가번호는 랜덤입니다.)

							<br />
							&nbsp;&nbsp;&nbsp;- 예가번호 송신 후 개인인증서를 선택후 송신하시면 투찰이 완료가 됩니다.

							<br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img076.gif" alt="" />

							<br /><br />
							8. 제출하신 입찰서는 나라장터 [보낸문서]함에서 확인이 가능합니다.
						</div> --%>
						
						<div class="add_area area_2">
		                    <p class="s_tit">전자입찰 시스템이란?</p>
		                    <p>시행배경</p>
		                    <span>입찰공고건이 전자입찰인 경우에 한하여 Web 으로 전자입찰에 참여하실 수 있다. 현장입찰인 건에 대하여서는 한수원에 직접 방문하여서 입찰 신청 및 입찰서를 제출하면 된다.<br />전자입찰에 참여하려면 먼저 <strong>사업자용 (범용) 인증서</strong>를 등록하여야 입찰이 가능하다. 입찰 보증금을 서울보증에서 납부할 경우에는 입찰 신청서를 제출하기전 먼저 서울보증에 입찰보증금을 납부하여야만 입찰 신청이 가능하다.<br />전자입찰서류함은 전자입찰과 관련하여 한수원에서 입찰 건별로 진행사항 통보를 확인할 수 있는 화면으로서 입찰건이 규격/가격 동시 입찰인 경우 가격영향금액을 입력할 수도 있으며, 낙찰자 선정 후 계약 보증금을 입력할 수도 있는 화면이다.</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">전자입찰 업무 흐름도</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0178.gif" alt="" />
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">전자입찰 이용 설명</p>
		                    <span><strong class="number">1</strong> 입찰공고 조회(리스트)</span>
		                    <img src="${resourcePrefix}/images/07service/img0179.gif" alt="" />
		
		                    <p>화면개요</p>
		                    <span>1. 메인화면 중간의 [입찰공고] 탭에서 [more] 클릭 (세부 입찰건명을 클릭하면 입찰공고 보기 상세화면으로 이동) 또는 top 메뉴 [입찰참가] -> 좌측메뉴 [입찰공고 보기] 클릭으로 [입찰공고보기] 화면으로 이동<br />2. 화면상단에서 입찰공고일, 사업소, 계약구분 또는 공고번호와 입찰명으로 검색이 가능<br />3. 단, 지명경쟁입찰은 지명된 업체만 해당 입찰공고 상세내용 열람 가능<br />4. 입찰구분이 전자입찰의 경우에만 전자상거래시스템(K-pro)을 통해 입찰가능<br />5. 공고번호를 알아두면 전자상거래시스템(K-pro) 및 계약업무, 상담시 유용하게 쓰임<br />6. [입찰공고 보기] 메뉴는 로그인 하지 않아도 이용가능</span><br /><br />
		
		                    <span><strong class="number">2</strong> 입찰공고 내역보기(상세)</span>
		                    <img src="${resourcePrefix}/images/07service/img0180.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰공고 상세내역 확인<br />2. 해당 입찰건에 관한 일반정보와 상세내용, 입찰대상품목을 조회<br />3. 담당자 이름과 연락처는 입찰공고문에서 확인 가능<br />4. 품목이 있는 경우, 입찰대상품목에서 일련번호, 자재식별번호, 품명, 단위, 수량을 확인<br />5. 해당 품목의 자재식별번호를 클릭하면 해당품목의 규격 및 사양을 조회 가능</span><br /><br />
		
		                    <span><strong class="number">3</strong> 입찰서 제출</span>
		                    <img src="${resourcePrefix}/images/07service/img0181.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰서를 제출할 수 있는 입찰건을 조회하는 화면<br />2. 화면 상단에서 입찰명, 공고번호 등으로 검색이 가능<br />3. 입찰명을 클릭하면 해당 입찰건에 대한 입찰공고 상세내역 확인 페이지로 이동<br />4. [투찰] 버튼을 눌러 입찰서 제출<br />5. 상태가 [투찰]로 된 건만 입찰에 참여 가능<br />6. - 자격제한 (입찰 참가자격에 해당되지 않는 경우 : 공고문의 참가자격과 공급자 등록내역 확인)<br />&nbsp;&nbsp;&nbsp;&nbsp;- 지역제한 (사업장 소재지가 참가자격에 해당하지 않는 경우 : 공고문의 참가자격과 공급자 등록시 입력한 주소지, 우편번호 확인)<br />&nbsp;&nbsp;&nbsp;&nbsp;- 마감 (입찰제출시간이 마감된 경우)<br />&nbsp;&nbsp;&nbsp;&nbsp;에는 입찰에 참여할 수 없음</span><br /><br />
		
		                    <span><strong class="number">3</strong> 입찰서 제출 – 입찰금액 입력</span>
		                    <img src="${resourcePrefix}/images/07service/img0182.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰금액 입력 및 제출화면<br />2. 금액을 숫자로 작성하고 [확인] 버튼을 누르면 오른쪽에 자동으로 한글변환<strong>(페이지오류시 팝업차단 제거 및 프로그램 설치요망)</strong><br /><b>3. 한번 제출된 입찰서는 어떠한 방법으로도 수정이 불가하므로 금액입력시 요주의</b><br />4. 입찰 방법별로 입찰서 제출 화면 및 첨부문서가 상이함</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 제출 – 각서, 서약서 제출 및 파일첨부</p>
		                    <img src="${resourcePrefix}/images/07service/img0183.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰금액 입력 및 제출화면(계속)<br />2. 지급각서, 청렴각서, 윤리서약서, 확인각서 제출버튼을 클릭하여 팝업창이 뜨면 동의버튼을 눌러 제출 완료<br />3. 제출할 첨부문서가 있다면 On-Line/ Off-Line, 필수여부를 참고해 해당 문서를 첨부<br />4. 입찰금액과 주소, 상호. 사업자번호, 대표자명을 확인후 이상이 없을시 [제출] 버튼을 눌러 입찰서를 제출<br />5. [이전화면으로] 버튼 클릭시 제출이 초기화(취소) 됨</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 제출 – 확인</p>
		                    <img src="${resourcePrefix}/images/07service/img0184.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰금액 입력 및 제출화면<br />2. [제출] 버튼을 클릭시 뜨는 팝업창으로 입찰금액이 맞는지 최종적으로 확인<br />3. 한번 투찰한 입찰건에 대해서는 어떠한 수정도 할 수 없으므로 <strong>다시한번 모든 내용을 확인 후 맞으면 확인버튼</strong> 클릭<br />4. [확인] 버튼을 누르면 인증서 창이 뜨고 비밀번호 입력 후 잠시 기다리면 입찰서가 접수 됨<br /><b>5. 한번 제출된 입찰서는 어떠한 방법으로도 수정이 불가하므로 다시 한번 확인</b><br />6. 지문인식 입찰서 제출과 전자서명에 관한 내용은 해당 매뉴얼 참조</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 제출 – 완료</p>
		                    <img src="${resourcePrefix}/images/07service/img0185.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰서 제출 확인 화면<br />2. 입찰서 제출결과가 보여지는 화면으로, 이 화면은 다시 조회가 불가능하기 때문에 인쇄하여 보관하는 것이 좋음. 시스템 장애 등 <strong>추후 문제 발생시 참고자료</strong>가 될 수 있음<br />3. [확인] 버튼을 누르면 기 등록된 e-mail 주소로 입찰서 접수 통보 메일이 나감</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 제출 – 완료확인</p>
		                    <img src="${resourcePrefix}/images/07service/img0186.gif" alt="" />
		                    <p>화면개요</p>
		                    <span>1. 입찰서 접수 완료 확인화면<br />2. [입찰참가] -> [전자입찰서류함] 에서 입찰서 접수완료통보를 확인<br />3. 추후 진행되는 프로세스도 [전자입찰서류함] 에서 확인 가능</span>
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