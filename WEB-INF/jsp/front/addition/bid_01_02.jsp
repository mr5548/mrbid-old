<%
 /**
  * @File Name : bid_01_02.jsp
  * @Description : 부가서비스_전자입찰관리지침_국방부 이용자 등록_공동도급분담이행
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 국방부 이용자 등록 &gt; 공동도급분담이행</div>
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
							<li><a href="/front/addition/bid_01_01.do"><span>공동수급협정서제출절차</span></a></li>
							<li class="current"><a href="/front/addition/bid_01_02.do"><span>공통도급분담이행</span></a></li>
							<li><a href="/front/addition/bid_01_03.do"><span>공동수급형정서제출</span></a></li>
							<li><a href="/front/addition/bid_01_04.do"><span>국방부이용자등록</span></a></li>
							<li><a href="/front/addition/bid_01_05.do"><span>국방부투찰</span></a></li>
						</ul>
					</div> -->
					<ul class="tab_s tab_s01">
		                <li class="first"><a href="/front/addition/bid_01_01.do">이용자등록</a></li> <li><a class="on" href="/front/addition/bid_01_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_01_03.do">공동수급협정</a></li>
		            </ul>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<%-- <div class="content_ico_div5">
							국방부 공동도급 (분담이행 방법 - 전기, 소방)
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<img src="${resourcePrefix}/images/07service/img028.gif" alt="" />

							<br /><br />
							1. 로그인 후 시설공사 - 경쟁입찰- 입찰참가 신청서 작성에 들어갑니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img029.gif" alt="" />

							<br /><br />
							2. 청렴 계약 이행서약서에 동의합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img030.gif" alt="" />

							<br /><br />
							3.보증금 내역에 1년이상된 업체 (법인 사업자 5번, 개인사업자 6번) 는 [보증금 면제]를 선택한후 , 공동수급업체에 추가합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img031.gif" alt="" />

							<br /><br />
							4. 공동수급업체를 선택후 업종등을 작성합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img032.gif" alt="" />

							<br /><br />
							5. 공동수급업체를 사업자 번호로 검색 후 조회 합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img033.gif" alt="" />

							<br /><br />
							6. 공동수급 업체를 확인합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img034.gif" alt="" />

							<br /><br />
							7. 공동수급업체에 입찰참가신청업체도 추가 합니다.

							<br /><br />
							<img src="${resourcePrefix}/images/07service/img035.gif" alt="" />

							<br /><br />
							8. 대표업체와 구성업체 모두 추가 되어야 하며, 대표업체의 신청이 완료되면 [미동의]를 구성업체에서 [동의]로 변경되면 공동도급이 완료됩니다.
						</div> --%>
						
						<div class="add_area area_2">
		                	<p class="tit">(일반)경쟁입찰 절차</p>
		                    <span>※ 경쟁입찰 절차에서 나의입찰등록은 생략되었습니다.('07.3.30)</span>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img054.gif" alt="" />
		                </div>
		                
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰공고 확인 및 입찰참가신청</p>
		                    <span><strong class="number">1</strong> 입찰공고 조회 및 입찰참가신청</span>
		                    <img src="${resourcePrefix}/images/07service/img055.gif" alt="" />
		                    
		                    <p>업무처리 개요</p>
		                    <span>발주기관에서 등록한 입찰공고를 조회할 수 있으며 입찰참가신청서를 작성할 수 있다.</span>
		                    
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰공고<br />입찰일자,발주기관,G2B공고번호,입찰건명을 설정하여 입찰건을 검색할 수 있다.<br />입찰건명을 클릭하면 아래화면과 같이 공고세부내역을 조회 할 수 있으며 입찰참가신청을 할 수 있다.</span><br />
		                    <img src="${resourcePrefix}/images/07service/img056.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">2</strong> 서약서 동의</span>
		                    <img src="${resourcePrefix}/images/07service/img056_2.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">3</strong> 입찰참가신청서 작성</span>
		                    <img src="${resourcePrefix}/images/07service/img057.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>입찰등록마감시간 전까지 입찰참가신청서를 작성한다.</span>
		                    
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰공고 -> 입찰참가신청서 작성<br />[입찰공고목록]에서 입찰에 참여할 건의 앞에 체크하고, 하단의 "입찰참가신청서작성"버튼을 클릭하여 신청서를 작성하여 제출한다.</span><br />
		                    <span><strong>▶ 입찰보증금</strong></span>
		                    <div class="area_3">
		                        <span>투찰금액의 "5%이상",단가제의 경우에는"수량*투찰단가"의 5%이상</span><br />
		                        <span>→ 차후 입찰서 제출시 입찰보증금의 20배 까지만 투찰금액을 입력할수 있다.<br />입찰보증금 면제업체는 보증금면제사유를 선택해야 한다.<br />※ 입찰보증서 면제사항은 공고문안을 확인하고 문의사항은 발주기관으로 문의해야 한다.</span>
		                    </div>
		                    <span><strong>▶ 전자보증서 제출방법</strong></span>
		                    <div class="area_3">
		                        <span>입찰참가신청서 제출 전에 [입찰공고목록]에서 "G2B공고번호"를 보증회사에 통보하여 전자보증서 발급신청을 한다.<br />보증사는 전자보증서를 전산망으로 전송하며, 약10분후에 국방전자조달(서버)에 도착한다. <br />입찰참여업체는 [입찰참가신청서작성] 화면에서 전자보증서를 신청한 경우는 "증권번호"와 "보증금액"이 입찰참가신청서에 자동 표시된다. 미도착시에는 발급보증사에 문의 해야한다.</span><br />
		                        <span>→ 전자보증서 발급회사 서울보증보험(주), 정보통신공제조합, 소프트웨어공제조합, 건설공제조합, 전문건설공제조합,대한설비건설공제조합, 엔지니어링공제조합, 기계공제조합, 전기공사공제조합, 신용보증기금</span>
		                    </div><br />
		
		                    <span><strong class="number">4</strong> 보증금선택</span>
		                    <img src="${resourcePrefix}/images/07service/img057_2.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>입찰 참가등록서 작성시 보증금납부방법을 선택한다.</span>
		                    <p>화면기능설명</p>
		                    <span>보증금 납부방법 선택시 입찰보증금 지급확약서에 동의하여야 진행이된다.</span><br />
		
		                    <span><strong class="number">5</strong> 보증금면제여부상세설명</span>
		                    <img src="${resourcePrefix}/images/07service/img057_3.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>면제여부 상세설명을 확인한다.</span>
		                    <p>화면기능설명</p>
		                    <span>면제여부상세설명을 클릭하면 상세내용을 확인할 수 있다.</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰참가신청</p>
		                    
		                    <span><strong class="number">1</strong> 입찰참가신청서 목록</span>
		                    <img src="${resourcePrefix}/images/07service/img058.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>입찰공고에서 입찰참가신청건이 조회된다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달 -> 경쟁입찰 -> 입찰참가신청<br />입찰참가신청서를 제출하면 해당 발주기관의 입찰담당관이 수시로 등록심사하여, 심사결과를 입력하므로 진행상태를 수시로 확인해야 한다.</span><br />
		                    <span><strong>▶ 진행상태 설명</strong></span>
		                    <div class="area_3">
		                    	<span>- 미신청 : 입찰참가신청서를 미제출한 상태로, 나의 입찰등록만 한 경우<br />- 신청 : 입찰참가신청서를 제출한 상태, 발주기관에서 등록심사를 할때까지 기다려야 하는 경우<br />- 반려 : 입찰참가신청서 제출 후 취소한 경우<br />- 등록확정 : 입찰참가신청서를 제출하여 입찰담당관이 심사후 승인한 상태로 입찰서를 제출 할 수 있음<br />- 등록불가 : 입찰참가신청서를 제출하여 입찰담당관의 심사결과 미비점이 발견되어 등록을 불가한 경우<br />※ 입찰참가신청서 심사 및 등록확정, 입찰실시는 해당 발주부대에서 실시하니 관련사항 문의는 해당부대로 해야 한다.</span>
		                    </div><br />
		
		                    <span><strong class="number">2</strong> 입찰참가신청서 조회/반려</span>
		                    <img src="${resourcePrefix}/images/07service/img059.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>조달업체가 작성한 입찰참가신청서를 조회할 수 있으며, 입찰참가신청서를 반려처리할 수 있다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰참가신청 -> 입찰참가신청서 조회/반려<br />입찰보증금 내역 및 첨부물을 확인할 수 있으며, 제출한 입찰참가신청서를 취소하고 싶은 경우 등록반려처리할 수 있다.</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">입찰서 작성</p>
		                    <span><strong class="number">1</strong> 입찰서 목록</span>
		                    <img src="${resourcePrefix}/images/07service/img060.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>입찰참가신청에 대한 진행상태가'등록확정'으로 처리된 공고건만 입찰서 목록에 조회되어 입찰서를 작성할 수 있다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰서 제출 -> 입찰서 목록<br />[국내조달 또는 시설공사 > 경쟁입찰] 메뉴를 선택한후 화면 좌측의 [입찰서제출]메뉴를 클릭한다.입찰참가신청목록에서 입찰참가신청서가 "등록확정"된 건만 조회되며, 입찰서를 제출할수 있다.투찰할건에 체크 후 하단의"입찰서작성" 버튼을 클릭하여 입찰서를 작성하여 제출한다.<br />* 입찰참가 업체수 - 사후등록 심사건 중 참가신청마감시간 이후에 성원/미성원 여부를 보여준다.</span><br />
		
		                    <span><strong class="number">2</strong> 입찰서 작성</span>
		                    <img src="${resourcePrefix}/images/07service/img061.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>투찰서제출마감시간전까지 입찰서를 작성할 수 있으며, 입찰서는 수정할 수 없다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰서 제출 -> 입찰서 작성<br />[입찰서제출]메뉴에서 투찰할건에 체크 후 하단의"입찰서작성" 버튼을 클릭하여 입찰서를 작성하여 제출한다.</span><br />
		                    <img src="${resourcePrefix}/images/07service/img061_2.gif" alt="" />
		                    <p>기초예비가격 20%이하 투찰시 확인창이 나온다.</p><br />
		
		                    <span><strong class="number">3</strong> 입찰서 조회/취소</span>
		                    <img src="${resourcePrefix}/images/07service/img062.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>제출한 입찰서를 조회 할 수 있으며 입찰취소를 할 수 있다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰서 제출 -> 입찰서 조회<br />제출한 입찰서는 수정할 수 없으며 입찰취소 후에는 해당건에 재입찰 할 수 없다.</span><br />
		
		                    <span><strong class="number">4</strong> 입찰결과 조회</span>
		                    <img src="${resourcePrefix}/images/07service/img062_2.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>입찰결과를 조회한다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 경쟁입찰 -> 입찰결과 -> 입찰결과 조회<br />개찰 완려된 공고건의 입찰결과를 확인한다.</span>
		               </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">기타 (FAQ 자주하는 질문)</p>
		                    <span><strong class="number">1</strong> 예전의 나의입찰등록절차는 없어졌나요?</span>
		                    <div class="top_box">네.나의입찰등록절차는 없어지고 입찰공고에서 바로 입찰참가신청을 할 수 있도록 '07.3.30부로 개선되었습니다.</div>
		
		                    <span><strong class="number">2</strong> 보증금 면제사유는 어떻게 알수 있나요?</span>
		                    <div class="top_box">입찰보증금 면제여부는 해당 발주기관으로 문의해야 합니다.</div>
		
		                    <span><strong class="number">3</strong> 입찰보증금은 얼마를 납부해야 하나요?</span>
		                    <div class="top_box">입찰보증금은 투찰금액의 5%이상을 입력해야 합니다. 차후 입찰서 제출시 입찰보증금의 20배까지만 투찰금액을 입력할 수 있습니다.</div>
		
		                    <span><strong class="number">4</strong> 언제 입찰참가신청서를 등록확정 받을 수 있나요?</span>
		                    <div class="top_box">입찰등록심사는 각 발주기관의 입찰담당관이 직접 심사합니다.<br />등록심사문의는 각 발주기관으로 문의해야 합니다.</div>
		
		                    <span><strong class="number">5</strong> 입찰등록불가확인은 어떻게 알수 있나요?</span>
		                    <div class="top_box">[입찰참가신청]메뉴의 "입찰등록결과 조회"버튼을 클릭하여 등록불가사유를 확인할 수 있으며 등록마감시간전에 보완하여 입찰참가신청서를 수정할 수 있다.</div>
		
		                    <span><strong class="number">6</strong> 입찰서제출은 어디서 하나요?</span>
		                    <div class="top_box">입찰참가신청서를 제출 후 등록확정처리가 된 공고건을 [입찰서 제출]메뉴에서 입찰서를 작성할 수 있습니다.</div>
		
		                    <span><strong class="number">7</strong> 입찰서는 1차에서 20차까지 모두 작성해야 하나요?</span>
		                    <div class="top_box">입찰참가신청서를 제출 후 등록확정처리가 된 공고건을 [입찰서 제출]메뉴에서 입찰서를 작성할 수 있습니다.</div>
		
		                    <span><strong class="number">8</strong> 복수예비가격은 어떻게 작성하나요?</span>
		                    <div class="top_box">기초예가 적용건은 2개를 임의로 선택해야 합니다. 업체가 선택한 2개의 복수예비번호가 예정가격을 만드는 자료가 됩니다.</div>
		               </div>
		
		               	<div class="add_area area_2">
		                	<p class="tit">공개 수의계약(업체용)</p>
		                    <p class="s_tit">처리 절차</p>
		                    <img class="b_n" src="${resourcePrefix}/images/07service/img0152.gif" alt="" />
		                </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">공개협상계획 조회</p>
		                    <span><strong class="number">1</strong> 공개협상계획 조회</span>
		                    <img src="${resourcePrefix}/images/07service/img0152_2.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>발주기관에서 등록한 공개협상계획을 조회할 수 있다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 공개수의계약 -> 공개협상계획<br />공개협상건명을 클릭하면 아래의 화면과 같이 협상계획을 확인할 수 있다.</span><br />
		                    <img src="${resourcePrefix}/images/07service/img0153.gif" alt="" />
		                    <p>진행상태</p>
		                    <span>1. 미제출 : 견적서를 제출하지 않은 상태<br />2. 견적서조회 : 견적서를 제출한 상태<br />3. 견적서취소 : 견적서를 제출 후 견적취소한 상태<br />4. 공개협상취소 : 입찰건이 취소된 상태<br />5. 공개협상완료 : 입찰건이 완료(유찰/순위확정/낙찰)된 상태</span>
		                </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">견적서 제출</p>
		                    <span><strong class="number">1</strong> 견적서제출</span>
		                    <img src="${resourcePrefix}/images/07service/img0154.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>조달업체에서는 입찰에 참여시 미제출 버튼을 클릭한다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 공개수의계약 -> 공개협상목록<br />진행상태의 미제출을 클릭하면 아래화면과 같이 청렴계약이행서약서에 동의 후 견적서를 작성할 수 있다.</span><br />
		                    <img src="${resourcePrefix}/images/07service/img0155.gif" alt="" /><br /><br />
		
		                    <span><strong class="number">2</strong> 견적서 작성</span>
		                    <img src="${resourcePrefix}/images/07service/img0156.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>견적서를 작성한다.</span>
		                    <p>화면기능설명</p>
		                    <span>내자 -> 공개수의계약 -> 공개협상목록 -> 미제출<br />견적금액을 입력하고 제출서류가 있는 경우 첨부를 할 수 있으며, 기초예가 적용 건인 경우 복수예비가격을 2개 선택 후 제출버튼을 클릭하면 제출된다.</span><br />
		
		                    <span><strong class="number">3</strong> 견적서 조회</span>
		                    <img src="${resourcePrefix}/images/07service/img0157.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img0158.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>제출한 견적서를 조회할 수 있다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 공개수의계약 -> 공개협상목록<br />공개협상계획목록에서 진행상태의 견적서조회를 클릭하면 제출한 견적서를 조회할 수 있다.</span><br />
		
		                    <span><strong class="number">4</strong> 견적서 취소</span>
		                    <img src="${resourcePrefix}/images/07service/img0159.gif" alt="" />
		                    <img src="${resourcePrefix}/images/07service/img0158.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>제출한 견적서를 취소할 수 있다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 공개수의계약 -> 공개협상목록<br />공개협상계획목록에서 진행상태의 견적서조회를 클릭하면 제출한 견적서를 조회할 수 있다. 견적서 취소를 하고 싶은 경우는 견적서취소버튼을 클릭 후 취소사유를 입력하면 된다.(견적서를 취소 후 재입찰이 불가하니 유의하시기 바랍니다.)<br />공개협상계획목록의 진행상태는 견적서취소로 변경된다.</span>
		                </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">공개협상결과</p>
		                    <img src="${resourcePrefix}/images/07service/img0160.gif" alt="" />
		                    <p>업무처리 개요</p>
		                    <span>협상결과를 조회한다.</span>
		                    <p>화면기능설명</p>
		                    <span>국내조달(시설공사) -> 공개수의계약 -> 공개협상목록<br />공개협상건명을 클릭하면 아래화면과 같이 협상결과를 조회할 수 있다.</span><br />
		                    <img src="${resourcePrefix}/images/07service/img0161.gif" alt="" />
		                </div>
		
		               	<div class="add_area area_2">
		                    <p class="s_tit">기타 (FAQ 자주하는 질문)</p>
		                    <span><strong class="number">v1</strong> 견적서 제출은 어떻게 하나요?</span>
		                    <div class="top_box">사용자 로그인 후 견적서 제출 목록에서 진행상태가 "미제출"건을 클릭하여 제출합니다.</div>
		
		                    <span><strong class="number">2</strong> 보증금 납부는 하지 않나요?</span>
		                    <div class="top_box">공개수의계약은 계약방법이 수의계약으로 보증금을 납부하지 않습니다.</div>
		
		                    <span><strong class="number">3</strong> 견적서 수정 및 취소 후 다시 제출할 수 있나요?</span>
		                    <div class="top_box">제출한 견적서는 변경할 수 없으며 견적서취소 후에는 다시 제출할 수 없습니다.</div>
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