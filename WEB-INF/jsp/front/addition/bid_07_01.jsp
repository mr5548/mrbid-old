<%
 /**
  * @File Name : bid_07_01.jsp
  * @Description : 부가서비스_전자입찰관리지침_한국전력 이용자등록, 투찰방법, 공동도급_한전공동도급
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

			<div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 한국전력 이용자등록, 투찰방법, 공동도급 &gt; 한전공동도급</div>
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
						<a href="/front/addition/bid_01_01.do"><span>국방부 이용자 등록,투찰방법, 공동도급</span></a>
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
						<a class="fb" href="/front/addition/bid_07_01.do"><span>한국전력 이용자등록,투찰방법,공동도급</span></a>
					</div>
					<!--[Box menu end]-->

					<!--[Tab]-->
					<div class="tabs03">
						<ul>
							<li class="current"><a href="/front/addition/bid_07_01.do"><span>한전 공동도급</span></a></li>
							<li><a href="/front/addition/bid_07_02.do"><span>한전 등록방법</span></a></li>
							<li><a href="/front/addition/bid_07_03.do"><span>한전 투찰방법</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img0118.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0119.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0120.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0121.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0122.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0123.gif" alt="" />
						</div>

						<br /><br /><br /><br />

						<div class="content_ico_div5">
							 한전 공동도급 에 대해
						</div>
						<div class="txt_pad4 div_margin13">
							조달청과는 작성방법이 다르므로 반드시 순서를 지켜십시오.
						</div>

						<br />

						<div class="div_margin13 contentbox_div06 txt_hit">
							공동도급은 반드시 <strong>입찰신청이전에 공동도급신청서를 작성</strong> 하셔야 합니다.
							<br />
							만약 이전에 입찰신청을 했다면 <strong>입찰신청을 취소</strong>하시고 하시면 됩니다.
						</div>

						<br /><br />

						<div class="txt_pad4 div_margin13 txt_hit">
							개괄적인 내용만 말씀드리고 실제 자세한 내용은 게시판-->자료실의 108번 '공동수급(분담,공동이행) 업체 메뉴얼' 을 참조하시기 바랍니다. (주의 : 반드시 아래 한글 2002에서만 다운로드 됩니다.)
						</div>

						<br /><br /><br /><br />

						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>1. 먼저 해당 공고가 공동도급이 가능한지 확인한 후 공동수급협정서 작성으로 들어갑니다.</strong>
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;(1) 반드시 입찰신청이전에 해야 합니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;(2) 메뉴에서 공사입찰 --> 공고목록 을 선택한 후 해당 공고 찾습니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;(3) 공고명을 클릭합니다.(입찰신청을 클릭하지 마세요)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;(4) 해당 공고가 공동도급이 가능한지 확인해야 합니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;(5) 분담 혹은 공동이행 방식에 있는 작성을 선택하여 작성화면으로 갑니다.
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;→ 현재는 작성 화면으로 오신 것으로 위까지는 공동수급 작성화면까지의 설명이며 실제로는 아래의 2 번 부터 작업을 하시
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;면 됩니다.
							<br /><br /><br />
							<strong>2. 자료를 입력합니다.</strong>
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;(1) 작성화면으로 와서 검색버튼을 클릭하여 공동도급업체를 검색합니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(주의) 참여업체가 검색되지 않는 경우는 아래와 같습니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 참여사 단독으로 입찰 신청한 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 참여사가 다른 회사와 공동수급한 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 참여사가 발주회사(한전,중부발전,남부발전단위)에 등록되지 않거나 등록되었다 하더라도 승인받지 않았을 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 검색오류
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;예를 들어 '(주)세이브'를 검색하는데 '주식회사세이브'라고 입력하거나 '세이브(주)' 혹은 '세이브주식회사' 라고 입력했
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;을 경우 검색이 안됩니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;☞ 세이브' 라고 회사명을 입력하고 검색한다.
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;(2) 공동이행일 경우 : 지분율을 반드시 입력
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;지분율은 85, 15 이런식으로 입력해서 반드시 두업체의 지분율이 100% 가 되어야 합니다.
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;분담이행일 경우 : 분담내역을 반드시 입력
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;분담 내용은 '전기', '소방' 이런식으로 입력합니다.
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;(3) 기타 나머지 데이타 입력를 합니다.
							<br /><br /><br />
							<strong>4. 작성버튼을 클릭하여 공동수급 작성 확인 화면으로 갑니다.</strong>
							<br /><br />
							<strong>5. 확인 화면에서 확인을 클릭하여 전자서명합니다.</strong>
							<br /><br />
							<strong>6. 공동도급업체(을사)의 전자서명을사(참여사)는 협정서를 작성하지 않습니다</strong>.
							<br /><br />
							<strong>&nbsp;&nbsp;&nbsp;&nbsp;단지 갑사(대표사)가 작성한 협정서를 승인만 하면 됩니다.</strong>
							<br /><br />

							<div class="contentbox_div06 txt_hit">
								(1) 참여사가 로그인 후
								<br />
								(2) 메뉴에서 공사입찰 메뉴 밑에 공동수급을 클릭합니다.
								<br />
								&nbsp;&nbsp;&nbsp;&nbsp;(주의) 반드시 <span class="red fb">메뉴에서 공사입찰 ==> 공동수급</span>으로 가야 합니다.
								<br />
								&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue fb">대표사처럼 공고목록에서 공고명을 클릭하면 안됩니다.</span>
								<br />
								(3) 협정서 리스트를 확인 후 미승인 클릭 하면 해당 협정서를 볼 수 있슴 → 승인을 클릭하면 협정서 승인 됨
							</div>

							<br />

							<div class="contentbox_div06 txt_hit">
								7. 공동도급 갑사 제출 혹은 입찰신청하면서 바로 제출
								<br />
								<span class="red fb">을사 승인 대표사가 입찰신청</span>을 하면 공동수급협정서와 입찰신청서가 같이 제출됩니다.
								<br />
								이상과 같습니다.
							</div>

							<br /><br />
							<strong>공동수급협정서의 수정(혹은 삭제)은 아래와 같습니다.</strong>
							<br /><br />
							먼저 입찰신청 기간 내에만 가능합니다. 이경우
							<br /><br />
							1. 대표사가 입찰신청 취소를 합니다. ☞ 이때 공동수급 협정서가 삭제 됩니다.
							<br />
							2. 다시 처음부터 위와 같이 대표사가 공동수급 협정서를 작성
							<br />
							3. 참여사 승인.
							<br />
							4. 대표사가 입찰신청
							<br /><br />
							위와 같이 하시면 될것 같습니다.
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