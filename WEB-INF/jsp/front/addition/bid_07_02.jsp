<%
 /**
  * @File Name : bid_07_02.jsp
  * @Description : 부가서비스_전자입찰관리지침_한국전력 이용자등록, 투찰방법, 공동도급_한전 등록방법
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

			<div class="Sub_body015 fr">부가서비스 &gt; 전자입찰관리지침 &gt; 한국전력 이용자등록, 투찰방법, 공동도급 &gt; 한전 등록방법</div>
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
							<li><a href="/front/addition/bid_07_01.do"><span>한전 공동도급</span></a></li>
							<li class="current"><a href="/front/addition/bid_07_02.do"><span>한전 등록방법</span></a></li>
							<li><a href="/front/addition/bid_07_03.do"><span>한전 투찰방법</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<div class="div_margin9">

						<div class="txt_pad4 div_margin13 txt_hit">
							<img src="${resourcePrefix}/images/07service/img0124.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0125.gif" alt="" />
						</div>

						<br /><br /><br />

						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>3. 업체 및 회원 정보 공급업체 포탈에 등록</strong>
							<br /><br />
							&nbsp;&nbsp;3.1 회원가입 클릭
							<br />
							<img src="${resourcePrefix}/images/07service/img0126.gif" alt="" />
							<br /><br />
							&nbsp;&nbsp;3.2 회원 선택 화면에서 업체회원 클릭
							<br />
							<img src="${resourcePrefix}/images/07service/img0127.gif" alt="" />
							<br /><br />
							&nbsp;&nbsp;3.3 약관동의
							<br />
							<img src="${resourcePrefix}/images/07service/img0128.gif" alt="" />
							<br /><br />
							&nbsp;&nbsp;3.4 업체 등록확인을 위한 법인번호 및 사업자등록번호 입력
							<br />
							<img src="${resourcePrefix}/images/07service/img0129.gif" alt="" />
							<br /><br />
							업체 법인번호와 사업자 등록번호를 입력한 후 업체회원등록 버튼을 클릭하면 공급업체 포탈에 아직 등록되지 않은 경우에는 3.5의 업체정보입력 화면이 보여지고, 등록된 경우에는 3.6.2의 회원정보 입력화면이 보여집니다.
							<br /><br />
							&nbsp;&nbsp;3.5 업체 정보 입력
							<br />
							<img src="${resourcePrefix}/images/07service/img0130.gif" alt="" />
							<br /><br /><br /><br />

							<div class="contentbox_div05_02">
								<strong>업체 기본정보 입력사항</strong>
							</div>

							A. 업체명 : 업체의 한글 상호를 입력하여 주십시오.
							<br />
							B. 업체명(영문) : 업체의 영문 상호를 입력하여 주십시오.
							<br />
							C. 법인번호,사업자번호 : 업체등록확인에서 입력한 법인번호와 사업자번호가 기본적으로 입력됩니다.
							<br />
							D. 우편번호,주소,상세주소 : [찾기]버튼을 클릭하여 업체의 우편번호를 찾아서 선택하시면 우편번호에 해당되는 기본 주소가 입력되고, 이하 상세주소를 입력하여 주십시오.
							<br />
							E. 지역 : 우편번호를 선택하시면 자동으로 입력됩니다.
							<br />
							F. 전화번호, 팩스번호 : 3개의 텍스트 박스에 지역번호, 국번, 전화번호의 순서로 정확하게 입력하여 주십시오.
							<br />
							G. 업종,업태 : 업종과 업태는 업체의 업종과 업태를 기술하시면 됩니다.
							<br />
							H. 제조구분 : 업체의 제조구분을 선택하여 주십시오.
							<br />
							I. 업체형태 : 해당 사업자번호의 업체의 한전거래 업체형태를 선택을 하시고, 그 외의 업체는 기타업체를 선택하시면 됩니다.
							<br />
							&nbsp;&nbsp;&nbsp;* 업체형태가 여러건일 경우에는 다수의 선택을 하시면 됩니다.
							<br />
							J. 홈페이지 : 업체의 홈페이지 주소가 있으신 경우 해당 주소를 입력하시고, 없으시면 공란으로 비워두십시오.
							<br />
							K. 업체가 개인사업자인 경우에는 개인을 선택하시고, 법인사업자인 경우에는 법인을 선택하여 주십시오.
							<br />
							L. 입찰보증금 면제지급각서 제출대상 : 제출 대상 업체 여부에 따라 선택하여 주십시오.
							<br />
							M. 회사규모 : 업체의 종업원이 300인 이상인 경우에는 대기업을 선택하시고, 300인 미만일 경우에는 중소기업을 선택하여 주십
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;시오.
							<br />
							N. 자본금 : 원 단위로 숫자로 입력하여 주십시오.
							<br />
							O. 업체 이메일 : 업체의 대표 이메일을 입력하여 주십시오.
							<br />
							P. 국제위치번호 : 카탈로그 시스템에 등록하려는 업체이면서 국제위치번호가 있는 경우에 입력하여 주십시오.
							<br /><br /><br /><br />

							<div class="contentbox_div05_02">
								<strong>업체 대표자정보</strong>
							</div>

							A. 대표자명, 대표자의 주민등록번호, 주소를 입력하여 주십시오.
							<br />
							B. 반드시 1명 이상의 대표자에 대한 정보를 입력하여야 하며, 대표자가 2인 이상인 경우에는 [공동대표자추가]버튼을 클릭하시
							&nbsp;&nbsp;&nbsp;&nbsp;면 계속하여 대표자 정보를 입력하실 수 있습니다.
							<br /><br /><br />

							<div class="contentbox_div05_02">
								<strong>카탈로그 시스템 등록여부</strong>
							</div>

							A. 카탈로그 시스템에 등록함을 선택하시면 카탈로그 시스템에 공급사로 등록이 되고, 업체 회원들의 정보도 공급사 회원으로 
							&nbsp;&nbsp;&nbsp;&nbsp;등록됩니다.
							<br />
							B. 카탈로그 시스템에 등록안함을 선택하시면 카탈로그 시스템에 구매사로 등록이 되고, 업체 회원들의 정보도 구매사 회원으로 
							&nbsp;&nbsp;&nbsp;&nbsp;등록됩니다.
							<br /><br /><br />

							<div class="contentbox_div05_02">
								<strong>일반면허 정보</strong>
							</div>

							A. 공사입찰 시스템을 사용하려는 업체이면서 면허가 있으시다면 입력하여 주시고, 없으신 경우에는 입력하지 않으셔도 됩니다
							<br />
							B. 2개 이상의 면허가 있으신 경우에는 [면허추가]버튼을 클릭하시면 계속하여 면허정보를 입력하실 수 있습니다.
							<br />
							C. 면허종류 : 가지고 계신 면허의 종류를 선택하여 주십시오.
							<br />
							D. 기타면허명 : 면허종류가 기타공사 및 용역을 선택하신 경우에만 입력하십시오.
							<br />
							E. 시공능력평가액 : 원 단위로 숫자로 입력하여 주십시오.
							<br />
							F. 하한한도액 : 원 단위로 숫자로 입력하여 주십시오.
							<br />
							G. 면허(등록)번호 : 면허(등록)번호를 입력하여 주십시오.
							<br />
							H. 면허(등록)일자 : 면허(등록)일자를 1980-02-12의 형식으로 입력하여 주십시오.
							<br />
							I. 면허(등록)관청 : 면허가 등록된 명칭을 입력하여 주십시오.
							<br /><br /><br />
							3.6 회원정보입력
							<br /><br />
							3.6.1 업체정보를 입력하고 회원 정보를 입력하는 경우(업체와 회원을 최초로 공급업체 포탈에 등록하는 경우)
							<br />
							<img src="${resourcePrefix}/images/07service/img0131.gif" alt="" />
							<br /><br />
							A. ID : 사용하고자 하는 ID는 영문, 숫자를 조합하여 10자리까지 가능하며 ID를 입력하고 [중복체크]버튼을 누르시면 ID를 사용
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;할 수 있는지 확인 가능합니다. 사용하고자 반드시 중복여부를 확인하여 사용할 수 있는 ID를 입력하여 주십시오. 중복체
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;크 화면은 아래와 같습니다.
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0132.gif" alt="" />
							<br /><br />
							B. 비밀번호 : 사용하시고자 하는 비밀번호를 5~10자 사이의 문자 혹은 숫자로 입력하여 주십시오.
							<br />
							C. 비밀번호 확인 : 입력하신 비밀번호를 확인하기 위해 다시 한번 비밀번호를 입력하여 주십시오.
							<br />
							D. 이름 : 등록하시는 회원님의 성명을 입력하여 주십시오. 
							<br />
							E. 주민등록번호 : 등록신청하시는 회원 본인의 주민등록번호를 입력하여 주십시오. 또한 반드시 ID와 마찬가지로 중복 여부를 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;확인하여 주십시오. 중복체크 화면은 아래와 같습니다.
							<br />
							F. 전화번호,팩스번호 : 전화번호와 팩스번호를 지역번호, 국번, 전화번호의 순으로 입력하여 주십시오.
							<br />
							G. 우편번호,주소,상세주소 : 우편번호[찾기]버튼을 누르시어 회원님의 주소를 찾아 선택하시면 우편번호와 기본주소가 입력되
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;고, 이하 상세주소를 입력하여 주십시오.
							<br />
							H. 회원 이메일 : 회원 본인의 이메을 주소를 입력하여 주십시오.
							<br />
							I. 휴대폰 번호 : 회원 본인의 휴대폰 번호를 입력하여 주십시오.
							<br />
							J. 소속부서,직급,직책 : 회원 본인의 업체에서의 부서 직급, 직책을 입력하여 주십시오.
							<br /><br /><br />
							3.6.2 업체정보의 입력 없이 회원 정보를 입력하는 경우(이미 공급업체 포탈에 업체가 등록되어 회원만 새로 등록하는 경우)
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0133.gif" alt="" />
							<br /><br /><br />
							3.7 업체 및 회원 정보 확인
							<br />
							<img src="${resourcePrefix}/images/07service/img0134.gif" alt="" />
						</div>

						<br /><br /><br />

						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>4. 업체등록 관련 서류를 준비후 한국전력(사업소)및 공동이용사(본사, 사업소)에 방문하여 제출</strong>
							<br /><br />
							&nbsp;&nbsp;4.1 제출서류
							<br />
							&nbsp;&nbsp;⊙ 전자입찰용ID 발급(변경/폐기)신청서 
							<br />
							&nbsp;&nbsp;⊙ 법인(대표자)인감증명서 1부
							<br />
							&nbsp;&nbsp;⊙ 법인등기부등본(법인)및 사업자등록증명원 1부
							<br />
							&nbsp;&nbsp;⊙ 출입책임자(입찰대리인)재직증명서 각1부(인감도장 날인) *대리인을 여러 명 세울 경우에는 각각 1통씩 첨부,(신규등록시 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;대리인은 1명만 등록가능, 추후 여러명 추가가능)
							<br />
							&nbsp;&nbsp;⊙ 공사업 면허(등록)수첩 사본(서류제출시 원본을 제시하여 확인받아야 함) : 해당업체에 한함, 공사용역 전자입찰을 사용하
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;기 위해 필요함.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="red">(예외)신규업체가 특별 등급 인증 및 전자세금계산서만을 사용할 경우 제출서류 생략</span>
							<br />
							&nbsp;&nbsp;<span class="blue">⊙ 공급업체 포탈에 신규업체로 등록하신 후 승인절차 없이 화면 하단의 '전자세금계산서'를 클릭하시면 EDI전자세금계산서시
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;스템에 접근할 수 있습니다.(특별등급인증서 발급후 사용가능)</span>
							<br /><br /><br />
							&nbsp;&nbsp;4.2 서류제출처
							<br />
							&nbsp;&nbsp;⊙ 한전 인근사업소(본사제외) 및 전력그룹사의 본사 또는 인근 사업소로 직접 제출하시기 바랍니다.
							<br />
							&nbsp;&nbsp;⊙ 공사 및 용역업체중에서 전기공사면허(무정전포함), 토목, 토건, 건축 면허를 업체는 한전 인근사업소(본사제외)및 전력그
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;룹사 본사 및 인근사업소로 제출
							<br />
							&nbsp;&nbsp;⊙ 공사 및 용역업체중에서 제한입찰참가 자격(복도체, 4도체, 6도체, 터널, 발전정비, 변전소건설)을 소지한 업체는 한전의 경
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;우에는 전력관리처, 전력계통건설처, 제주지사로 제출하고, 전력그룹사의 경우 전력그룹사 본사로 제출
							<br />
							&nbsp;&nbsp;⊙ 공사 및 용역업체중에서 위의 사항에 해당이 없는 업체는 한전 인근사업소(본사제외)및 전력그룹사의 본사 및 인근사업소
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;로 제출
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;* 한전본사에서는 승인업무를 하지 않음(단, 한전공급유자격자등록을 추가로 하는 경우는 문의)
							<br /><br /><br />
							&nbsp;&nbsp;4.3 등록사항 변경
							<br />
							&nbsp;&nbsp;KEPCO-SRM승인 여부에 따라 정보 변경하는 방법이 다릅니다.
							<br /><br />
							&nbsp;&nbsp;1) KEPCO-SRM의 승인을 받아 사용 중일경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;이때에는 주소, 대표자정보 및 업체 정보와 개인정보의 대부분이 입찰에 영향을 주는 정보이므로 개인이 수정하실 수 없습
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;가까운 한전 및 전력그룹사 지사/지점(본사제외)총무파트에 방문하시어 수정 요청을 하셔야 합니다.
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;① 상호, 주소변경시
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 사업자등록증명원(세무서에서 발행)1부 제출
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;② 상호, 주소 이외 변경시
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;* 기본서류
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 법인 등기부등본 1부 : 법인인 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 법인 인감증명서 1부(개인사업자인 경우 대표자 인감증명서 1부)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 출입책임자(입찰대리인)재직증명서 1부 : 인감도장 날인
							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;* 변경 정보에 따른 서류
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공사업 면허(등록)수첩 사본 : 변경있을 경우, 사본 제출시 원본 제시
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 전자입찰용ID 발급(변경/폐기)신청서
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ 제출 서류는 업체 정보 상태에 따라 다르므로 승인받고자 하는 사업소에 확인이 필요합니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">※ 공사 및 용역업체중에서 제한입찰참가자격(복도체, 4도체, 6도체, 터널, 발전정비, 변전소건설)을 소지한 업체의 변경
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;사항이 있을때에는 반드시 주소지 관할 전력관리처, 전력계통건설처 제주지사, 전력그룹사의 경우에는 전력 그룹사 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;본사로 신청하시기 바랍니다.</span>
							<br /><br /><br />
							&nbsp;&nbsp;2) KEPCO-SRM의 승인 전일 경우
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;http://srm.kepco.net접속 후 좌측의 로그인 박스 밑에 회원정보수정을 클릭하여 업체기본정보 및 개인정보를 수정하실 수 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;있습니다.
						</div>

						<br /><br /><br />

						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>5. 관리자의 업체 기본정보 및 면허정보, 제한입찰참가자격 정보 승인</strong>
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;업체가 등록신청하고 제출된 서류를 확인하여 한국전력 또는 공동이용사의 응찰업체/응찰자 관리자가 업체 기본정보 또는 
							&nbsp;&nbsp;&nbsp;&nbsp;면허정보, 제한입찰참가자격 정보에 대한 정보를 승인합니다.
						</div>

						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>6. 업체 회원의 기본정보 승인</strong>
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;한국전력(본사제외)또는 공동이용사의 응찰업체/응찰자 관리자가 업체회원의 기본정보에 대하여 정보를 승인합니다.
						</div>

						<div class="txt_pad4 div_margin13 txt_hit">
							<strong>7. 전자인증서 등록 또는 발급</strong>
							<br />
							7.1 이미 한국정보인증의 1등급 범용 인증서를 보유하고 있거나 이에 상응하는 타 기관의 인증서를 가지고 있는 경우
							<br /><br />
							&nbsp;&nbsp;&nbsp;- 공급업체 포탈의 최초 화면에서 인증관리를 클릭하여 주십시오.
							<br />
							<img src="${resourcePrefix}/images/07service/img0135.gif" alt="" />
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;- 인증관리 화면에서 타 기관 인증서 등록을 눌러 주십시오. 그러면 다음과 같은 화면이 앞에 나타납니다. 앞쪽 화면에서 업체 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;회원을 선택하여 주시고 등록하신 ID와 비밀번호를 입력한 후 확인 버튼을 눌러주십시오.
							<br />
							<img src="${resourcePrefix}/images/07service/img0136.gif" alt="" />
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;- 입력하신 아이디와 비밀번호가 등록된 회원님의 그것과 일치한다면 한국정보인증의 인증서 선택 화면이 나타납니다. 등록
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;하시고자 하는 인증서를 선택하시고, 인증서의 비밀번호를 입력하신 후 확인 버튼을 눌러주십시오.
							<br />
							<img src="${resourcePrefix}/images/07service/img0137.gif" alt="" />
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0138.gif" alt="" />
							<br /><br /><br /><br />
							7.2 인증서를 가지고 있지 않은 경우
							<br />
							&nbsp;&nbsp;&nbsp;- 위의 인증서 관리화면에서 신규발급을 클릭하시면, 아래와 같은 새로운 화면이 나타납니다. 새로운 화면에서 ID와 비밀번호
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;를 입력하시고 확인 버튼을 눌러 주십시오.
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0139.gif" alt="" />
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;- 입력하신 ID와 패스워드가 등록하신 그것과 일치한다면 다음과 같은 질문창이 나타납니다. 확인을 눌러주십시오.
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img0140.gif" alt="" />
							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;- 아래와 같은 보안경고창이 나타나면 클릭하여 주십시오.
							<br />
							<img src="${resourcePrefix}/images/07service/img0141.gif" alt="" />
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