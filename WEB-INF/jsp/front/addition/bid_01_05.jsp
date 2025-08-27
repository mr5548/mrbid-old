<%
 /**
  * @File Name : bid_01_05.jsp
  * @Description : 부가서비스_전자입찰관리지침_국방부 이용자 등록_국방부투찰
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

			<div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 국방부 이용자 등록 &gt; 국방부투찰</div>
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
							<li><a href="/front/addition/bid_01_04.do"><span>국방부이용자등록</span></a></li>
							<li class="current"><a href="/front/addition/bid_01_05.do"><span>국방부투찰</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="content_ico_div5">
							 (일반)경쟁입찰 절차
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							※ 경쟁입찰 절차에서 나의입찰등록은 생략되었습니다.('07.3.30)

							<br /><br />

							<img src="${resourcePrefix}/images/07service/img054.gif" alt="" />
						</div>

						<div class="content_ico_div5">
							 이용방법
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>1. 입찰공고 확인 및 입찰참가신청</strong>

							<br /><br />

							&nbsp;&nbsp;&nbsp;1) 입찰공고 조회 및 입찰참가신청

							<img src="${resourcePrefix}/images/07service/img055.gif" alt="" />

							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;발주기관에서 등록한 입찰공고를 조회할 수 있으며 입찰참가신청서를 작성할 수 있다. 
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달(시설공사) -> 경쟁입찰 -> 입찰공고
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰일자,발주기관,G2B공고번호,입찰건명을 설정하여 입찰건을 검색할 수 있다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰건명을 클릭하면 아래화면과 같이 공고세부내역을 조회 할 수 있으며 입찰참가신청을 할 수 있다.

							<br /><br />

							<img src="${resourcePrefix}/images/07service/img056.gif" alt="" />

							<br /><br /><br />

							&nbsp;&nbsp;&nbsp;2)입찰참가신청서 작성

							<img src="${resourcePrefix}/images/07service/img057.gif" alt="" />

							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰등록마감시간 전까지 입찰참가신청서를 작성한다. 
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달(시설공사) -> 경쟁입찰 -> 입찰공고 -> 입찰참가신청서 작성
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;[입찰공고목록]에서 입찰에 참여할 건의 앞에 체크하고, 하단의 "입찰참가신청서작성"버튼을 클릭하여 신청서를 작성하여 
							&nbsp;&nbsp;&nbsp;&nbsp;제출한다.
							<br /><br /><br />

							▣ 입찰보증금
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;투찰금액의 "5%이상",단가제의 경우에는"수량*투찰단가"의 5%이상
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 차후 입찰서 제출시 입찰보증금의 20배 까지만 투찰금액을 입력할수 있다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰보증금 면제업체는 보증금면제사유를 선택해야 한다. 
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;※ 입찰보증서 면제사항은 공고문안을 확인하고 문의사항은 발주기관으로 문의해야 한다.
							<br /><br /><br />
							▣ 전자보증서 제출방법
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰참가신청서 제출 전에 [입찰공고목록]에서 "G2B공고번호"를 보증회사에 통보하여 전자보증서 발급신청을 한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;보증사는 전자보증서를 전산망으로 전송하며, 약10분후에 국방전자조달(서버)에 도착한다. 
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰참여업체는 [입찰참가신청서작성] 화면에서 전자보증서를 신청한 경우는 "증권번호"와 "보증금액"이 입찰참가신청서에 
							&nbsp;&nbsp;&nbsp;&nbsp;자동 표시된다. 미도착시에는 발급보증사에 문의 해야한다.
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 전자보증서 발급회사 서울보증보험(주), 정보통신공제조합, 소프트웨어공제조합, 건설공제조합, 전문건설공제조합,대한
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;설비건설공제조합, 엔지니어링공제조합, 기계공제조합, 전기공사공제조합, 신용보증기금  
							<br /><br /><br />
							<strong>2. 입찰참가신청</strong>
							<br />
							&nbsp;&nbsp;&nbsp;1) 입찰참가신청서 목록
							<br />
							<img src="${resourcePrefix}/images/07service/img058.gif" alt="" />
							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰공고에서 입찰참가신청건이 조회된다.
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달 -> 경쟁입찰 -> 입찰참가신청
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰참가신청서를 제출하면 해당 발주기관의 입찰담당관이 수시로 등록심사하여, 심사결과를 입력하므로 진행상태를 수시로 
							&nbsp;&nbsp;&nbsp;&nbsp;확인해야 한다.
							<br /><br /><br />

							▣ 진행상태 설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;◈ 미신청 : 입찰참가신청서를 미제출한 상태로, 나의 입찰등록만 한 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;◈ 신청 : 입찰참가신청서를 제출한 상태,발주기관에서 등록심사를 할때까지 기다려야 하는 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;◈ 반려 : 입찰참가신청서 제출 후 취소한 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;◈ 등록확정 : 입찰참가신청서를 제출하여 입찰담당관이 심사후 승인한 상태로 입찰서를 제출할 수 있음
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;◈ 등록불가 : 입찰참가신청서를 제출하여 입찰담당관의 심사결과 미비점이 발견되어 등록을 불가한 경우
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 등록불가사유를 확인하고, 미비점을 보완하여 입찰등록마감일시 이전에 수정하여 제출한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;※ 입찰참가신청서 심사 및 등록확정, 입찰실시는 해당 발주부대에서 실시하니 관련사항 문의는 해당부대로 해야 한다.
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;2) 입찰참가신청서 조회/반려
							<br />
							<img src="${resourcePrefix}/images/07service/img059.gif" alt="" />
							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;조달업체가 작성한 입찰참가신청서를 조회할 수 있으며, 입찰참가신청서를 반려처리할 수 있다.
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달(시설공사) -> 경쟁입찰 -> 입찰참가신청 -> 입찰참가신청서 조회/반려
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰보증금 내역 및 첨부물을 확인할 수 있으며, 제출한 입찰참가신청서를 취소하고 싶은 경우 등록반려처리할 수 있다.
							<br /><br /><br />
							<strong>4. 입찰서 작성</strong>
							<br />
							&nbsp;&nbsp;&nbsp;1)입찰서 목록
							<br />
							<img src="${resourcePrefix}/images/07service/img060.gif" alt="" />
							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;입찰참가신청에 대한 진행상태가'등록확정'으로 처리된 공고건만 입찰서 목록에 조회되어 입찰서를 작성할 수 있다.
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달(시설공사) -> 경쟁입찰 -> 입찰서 제출 -> 입찰서 목록
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;[국내조달 또는 시설공사 > 경쟁입찰] 메뉴를 선택한후 화면 좌측의 [입찰서제출]메뉴를 클릭한다.입찰참가신청목록에서 입
							&nbsp;&nbsp;&nbsp;&nbsp;찰참가신청서가 "등록확정"된 건만 조회되며, 입찰서를 제출할수 있다.투찰할건에 체크 후 하단의"입찰서작성" 버튼을 클릭
							&nbsp;&nbsp;&nbsp;&nbsp;하여 입찰서를 작성하여 제출한다.
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;2) 입찰서 작성 
							<br />
							<img src="${resourcePrefix}/images/07service/img061.gif" alt="" />
							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;투찰서제출마감시간전까지 입찰서를 작성할 수 있으며, 입찰서는 수정할 수 없다.
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달(시설공사) -> 경쟁입찰 -> 입찰서 제출 -> 입찰서 작성
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;[입찰서제출]메뉴에서 투찰할건에 체크 후 하단의"입찰서작성" 버튼을 클릭하여 입찰서를 작성하여 제출한다.
							<br />
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;3)입찰서 조회/취소 
							<br />
							<img src="${resourcePrefix}/images/07service/img062.gif" alt="" />
							<br /><br />

							① 업무처리 개요
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;제출한 입찰서를 조회 할 수 있으며 입찰취소를 할 수 있다.
							<br /><br />
							② 화면기능설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;국내조달(시설공사) -> 경쟁입찰 -> 입찰서 제출 -> 입찰서 조회
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;제출한 입찰서는 수정할 수 없으며 입찰취소 후에는 해당건에 재입찰 할 수 없다.
						</div>

							<br /><br /><br />

						<div class="content_ico_div5">
							기 타(FAQ 자주묻는 질문)
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							1.예전의 나의입찰등록절차는 없어졌나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								네.나의입찰등록절차는 없어지고 입찰공고에서 바로 입찰참가신청을 할 수 있도록 '07.3.30부로 개선되었습니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							2.보증금 면제사유는 어떻게 알수 있나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								입찰보증금 면제여부는 해당 발주기관으로 문의해야 합니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							3.입찰보증금은 얼마를 납부해야 하나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								입찰보증금은 투찰금액의 5%이상을 입력해야 합니다. 차후 입찰서 제출시 입찰보증금의 20배까지만 투찰금액을 입력할 수 있습니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							4.언제 입찰참가신청서를 등록확정 받을 수 있나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								입찰등록심사는 각 발주기관의 입찰담당관이 직접 심사합니다.
								<br />
								등록심사문의는 각 발주기관으로 문의해야 합니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							5.입찰등록불가확인은 어떻게 알수 있나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								[입찰참가신청]메뉴의 "입찰등록결과 조회"버튼을 클릭하여 등록불가사유를 확인할 수 있으며 등록마감시간전에 보완하여 입찰참가신청서를 수정할 수 있다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							6. 입찰서제출은 어디서 하나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								입찰참가신청서를 제출 후 등록확정처리가 된 공고건을 [입찰서 제출]메뉴에서 입찰서를 작성할 수 있습니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							7. 입찰서는 1차에서 20차까지 모두 작성해야 하나요?
						</div>
						<div class="div_margin13 contentbox_div07 div_margin7">
							<div class="content_ico_div6" style="line-height:18px;">
								입찰참가신청서를 제출 후 등록확정처리가 된 공고건을 [입찰서 제출]메뉴에서 입찰서를 작성할 수 있습니다.
							</div>
						</div>

						<div class="div_margin13 contentbox_div05_02 fb div_margin11">
							8.복수예비가격은 어떻게 작성하나요?
						</div>
						<div class="div_margin13 contentbox_div07">
							<div class="content_ico_div6" style="line-height:18px;">
								기초예가 적용건은 2개를 임의로 선택해야 합니다. 업체가 선택한 2개의 복수예비번호가 예정가격을 만드는 자료가 됩니다.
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