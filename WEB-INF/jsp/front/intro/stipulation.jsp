<%
 /**
  * @File Name : stipulation.jsp
  * @Description : 이용안내_이용약관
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

<c:set var="menuid" value="010001" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;이용안내&nbsp;&nbsp;>&nbsp;&nbsp;이용약관</p>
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
			<%-- <div class="fl Sub_body_cont">
			

				<div class="Sub_body015 fr">이용안내 &gt; 이용약관</div>
				<div class="clear"></div>

				<div class="Sub_body016">
					<img src="${resourcePrefix }/images/guide/mr_title_guide02.gif" alt="이용약관" />
				</div> --%>
				
			<div class="content_box add_cont">

				<!--[Content]-->
				<!-- <div class="txt_pad4">

					<div class="content_ico_div5">
						제 1 조 (목적)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이 약관은 (주)미래입찰연구소(이하 회사라고 합니다)가 제공하는 입찰정보서비스((주)미래입찰연구소.www.mrbid1.co.kr)
						<br />&nbsp;&nbsp;&nbsp;&nbsp;의 이용조건및 절차에 관한 기본적인 권리,책임,의무사항들을 목적으로 합니다.
					</div>

					<div class="content_ico_div5">
						제 2 조 (이용약관의 효력 및 변경)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이 약관은 서비스에 대해 공지하거나 기타의 방법으로 회사가 회원에게 공지함으로써 효력이 발생합니다.
						<br />2) 회사는 합리적인 사유가 발생될 경우에는 이 약관을 변경할 수 있으며, 약관이 변경된 경우에는 지체없이 이를 공지합니다.
						<br />3) 회원제 서비스 이용고객은 변경된 약관 사항에 동의하지 않으면 서비스 이용을 중단하고 이용 계약을 해지 할 수 있습니다.
						<br />&nbsp;&nbsp;&nbsp;&nbsp;약관의 효력발생일 이후의 계속적인 서비스 이용은 약관의 변경 사항에 동의한 것으로 간주됩니다.
					</div>

					<div class="content_ico_div5">
						제 3 조 (약관 이외의 준칙)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이 약관에 명시되지 않은 사항은 전기통신기본법,전기통신사업법,정보통신윤리위원회심의규정,기타관련법령에 규정되어
						<br />&nbsp;&nbsp;&nbsp;&nbsp;있는 경우 그 규정에 따라 적용될 수 있습니다.
					</div>

					<div class="content_ico_div5">
						제 4 조 (용어의 정의)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이 약관에서 사용하는 용어의 정의는 다음과 같습니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. '이용고객' 이라 함은 회원제 서비스를 이용하는 이용자를 말합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. '이용계약' 이라 함은 서비스 이용과 관련하여 회사와 이용고객 간에 체결하는 계약을 말합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. '이용자 번호(ID)'라 함은 이용고객의 식별과 이용고객의 서비스 이용을 위하여 이용고객이 선정하고 회사가 부여하는
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;문자와 숫자의 조합을 말합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;4. '비밀번호'라 함은 이용고객이 부여 받은 이용자 번호와 일치된 이용고객 임을 확인하고 이용고객의 권익보호를 위하여
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;이용 고객이 선정한 문자와 숫자의 조합을 말합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;5. 무료회원이란 (주)미래입찰연구소입찰정보의 공고확인, 일반서식,자료실 등 기타 10%로의 서비스를이용하는 것을
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;말합니다.
						<br />&nbsp;&nbsp;&nbsp;&nbsp;6. 유료회원이란 (주)미래입찰연구소입찰정보의 모든 홈페이지 기능을 이용하실 수 있는 것을 말합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;7. 해지는 서비스 개통후 (주)미래입찰연구소과 이용계약을 종료시키는 행위를 말합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;8. 'vip' , premium' ,'gold' 회원이란 유료회원의 모든 서비스와 당사가 제공하는 전문 입찰분석컨설팅및 홈페이지기능을
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;이용할 수 있는 것을 말합니다.
						<br />2) 그 외 이 약관에서 사용하는 용어의 의미는 일반적인 거래관행에 의합니다.
					</div>

					<div class="content_ico_div5">
						제 5 조 (이용계약의 성립)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이용계약은 정상적으로 이용하고자 하는 고객의 신청에 한하여 (주)미래입찰연구소의 승낙으로 인하여 성립합니다.
					</div>

					<div class="content_ico_div5">
						제 6 조 (이용 신청 및 약관의 동의)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이용신청자는 회사가 정한 양식에 따라 회원정보를 기입한 후 본 약관에 동의한다는 의사표시를 함으로써 회원가입을
						<br />&nbsp;&nbsp;&nbsp;&nbsp;신청합니다.
					</div>

					<div class="content_ico_div5">
						제 7 조 (이용신청의 승낙)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 회사는 제6조 1항에 따른 이용신청 고객에 한하여 서비스 이용신청을 승낙할 수 있습니다.
						<br />2) 회사는 다음에 해당하는 경우에 그 신청에 대한 승낙 제한사유가 해소될 때까지 승낙을 유보 할 수 있습니다.
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 서비스 관련 설비에 여유가 없는 경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. 기술상 지장이 있는 경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. 기타 회사가 필요하다고 인정되는 경우
						<br />3) 회사는 다음에 해당하는 경우에는 이를 승낙하지 아니할 수 있습니다.
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 다른 사람의 명의를 사용하여 신청한 경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. 이용신청 시 이용자 정보를 허위로 기재하여 신청한 경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. 사회의 안녕질서 또는 미풍양속을 저해할 목적으로 신청한 경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;4. 기타 회사 소정의 이용신청요건을 충족하지 못하는 경우
					</div>

					<div class="content_ico_div5">
						제 8 조 (이용자ID 부여 및 변경)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 회사는 회원제서비스 이용고객에 대하여 약관에 정하는 바에 따라 이용자ID를 부여합니다.
						<br />2) 이용자ID는 다음 각 호에 해당하는 경우에는 이용고객 또는 회사의 요청에 의하여 변경할 수 있습니다.
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 이용자ID가 이용자의 전화번호 또는 주민등록번호 등으로 등록되어 사생활 침해가 우려 되는경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. 타인에게 혐오감을 주거나 미풍양속에 어긋나는 경우
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. 기타 합리적인 사유가 있는 경우
						<br />3) 이용고객은 이용자ID를 제3자에게 사용하게 할 수 없으며, 이용자ID 및 비밀번호관리에 주의를 다하여야 합니다.
					</div>

					<div class="content_ico_div5">
						제 9 조 (이용자 정보의 변경)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이용고객은 이용신청시 기재한 이용자정보가 변경되었을 경우에는, 온라인으로 수정을 하거나 회사에 통보하여야 하며 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;미변경으로 인하여 발생되는 문제의 책임은이용자에게 있습니다.
					</div>

					<div class="content_ico_div5">
						제 10 조 (회사의 의무)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 회사는 서비스 제공과 관련하여 취득한 회원의 개인정보를 본인의 사전 승낙없이타인에게 누설, 공개 또는 배포할 수 없으며, 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;서비스관련 업무 이외의 상업적 목적으로 사용할 수 없습니다. 단, 다음 각 호에 해당하는 경우는 예외입니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 전기통신기본법 등 법률의 규정에 의해 국가기관의 요구가 있는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. 범죄에 대한 수사상의 목적이 있거나 정보통신윤리 위원회의 요청이 있는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. 기타 관계법령에서 정한 절차에 따른 요청이 있는 경우 
						<br />2) 회사는 특별한 사유가 없는 한 서비스 제공설비를 항상 운용가능한 상태로 유지,보수하여야 합니다. 
					</div>

					<div class="content_ico_div5">
						제 11 조 (이용고객의 의무)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이용고객은 서비스 이용시 다음 각 호의 행위를 하지 않아야 합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 다른 회원의 ID를 부정하게 사용하는 행위 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. 서비스에서 얻은 정보를 회사의 사전승낙없이 이용고객의 이용이외의 목적으로 복제하거나 이를 변경, 출판 및 방송 등에 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;사용하거나 타인에게 제공하는행위 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. 회사의 저작권, 타인의 저작권 등 기타 권리를 침해하는 행위 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;4. 공공질서 및 미풍양속에 위반되는 내용의 정보, 문장, 도형 등을 타인에게 유포하는 행위 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;5. 범죄와 결부된다고 객관적으로 판단되는 행위 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;6. 관계법령에 위배되는 행위 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;7. 기타 회사가 부적절하다고 판단하는 행위 
						<br />2) 이용고객은 관계법령, 이 약관에서 규정하는 사항, 서비스 이용안내 및 주의 사항을 준수 하여야 합니다. 
						<br />3) 이용고객은 내용별로 회사가 서비스 공지사항에 게시하거나 별도로 공지한 이용제한 사항을 준수하여야 합니다. 
						<br />4) 이용고객은 회사의 사전 승낙없이 서비스를 이용하여 어떠한 영리행위도 할 수 없습니다.
					</div>

					<div class="content_ico_div5">
						제 12 조 (서비스의 제공 및 변경)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) (주)미래입찰연구소는 다음과 같은 서비스를 제공합니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 관공서 입찰정보를 제공합니다.
					</div>

					<div class="content_ico_div5">
						제 13 조 (서비스의 요금)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 서비스 요금은 무료정보와 유료정보로 구분되며, 유료 정보서비스에 대한 자세한내용은 고객센터 결제안내를 참고하시기
						<br />&nbsp;&nbsp;&nbsp;&nbsp;바랍니다.
					</div>

					<div class="content_ico_div5">
						제 14 조 (서비스 이용시간)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 서비스는 회사의 업무상 또는 기술상의 장애, 기타 특별한 사유가 없는 한 연중무휴,1일 24시간 이용할 수 있습니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;다만 설비의 점검 등 회사가 필요한 경우 또는 설비의 장애,서비스 이용의 전부 또는 일부에 대하여 제한할 수 있습니다.
					</div>

					<div class="content_ico_div5">
						제 16 조 (서비스의 해지)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 이용고객이 이용계약을 해지하고자 하는 때에는 이용고객 본인이 담당자에게 해지신청을 하여야 합니다. 또한 유료회원 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;가입신청후 7일이내에 해지가 가능합니다. 가입신청후 7일이 경과하면 해지가 불가능합니다. 1개월 결제는 해지가 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;되지않습니다. 해지시 3달결재 금액의 50%환불, 6달결재 금액의 60% 12개월 결재시 65% 24개월 70% 환불이 됩니다. 
						<br />2) 해지시 수반되는 수수료는 회원부담을 원칙으로 합니다.
					</div>

					<div class="content_ico_div5">
						제 17 조 (서비스 이용제한)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 회사는 이용고객이 다음 각 호에 해당하는 행위를 행위를 하였을 경우 사전통지 없이 서비스 이용에 제한을 둘 수 있습니다. 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;1. 타인의 서비스 ID 및 비밀번호를 도용한 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;2. 서비스 운영을 고의로 방해한 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;3. 공공질서 및 미풍양속에 저해되는 내용을 고의로 유포시킨 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;4. 이용고객이 국익 또는 사회적 공익을 저해할 목적으로 서비스 이용을 계획 또는 실행하는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;5. 타인의 명예를 손상시키거나 불이익을 주는 행위를 한 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;6. 서비스의 안정적운영을 방해할 목적으로 다량의 정보를 전송하거나 광고성 정보를 전송 하는경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;7. 정보통신설비의 오작동이나 정보 등의 파괴를 유발시키는 컴퓨터 바이러스 프로그램등을 유포하는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;8. 회사, 다른 이용고객 또는 타인의 지적재산권을 침해하는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;9. 정보통신윤리위원회등 외부기관의 시정요구가있거나 불법선거운동과 관련하여 선거 관리 위원회의 유권해석을 받은 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;10. 타인의 개인정보, 이용자 ID 및 비밀번호를 부정하게 사용하는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;11. 회사의 서비스 정보를 이용하여 얻은 정보를 회사의 사전 승낙없이 복제 또는유통시키거나 상업적으로 이용하는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;12. 이용고객이 게시판에 음란물을 게재하거나 음란사이트를 링크하는 경우 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;13. 본 약관을 포함하여 기타 회사가 정한 이용조건 및 관계법령에 위반한 경우
					</div>

					<div class="content_ico_div5">
						제 18 조 (면책)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) 회사는 이용고객이 회사의 서비스 제공으로부터 기대되는 이익을 얻지 못하였거나서비스 자료에 대한 취사선택 또는 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;이용으로 발생하는 손해 등에 대해서는 책임이면제됩니다. 
						<br />2) 회사는 이용고객의 귀책사유로 인하여 서비스 이용의 장애가 발생한 경우에는 책임이 면제 됩니다 
						<br />3) 회사는 이용자가 게시 또는 전송한 자료의 내용에 대해서는 책임이 면제됩니다. 
						<br />4) 회사는 이용자 상호간 또는 이용자와 제3자 상호간에 서비스를 매개로 하여 물품거래등을 한 경우에는 책임이 면제됩니다. 
						<br />5) 회사는 모든 서비스의 자료 보관 및 전송에 관한 책임이 없으며 자료의 손실이 있는 경우 에도 책임이 면제 됩니다. 
						<br />6) 회사는 천재지변 기타 이에 준하는 불가항력으로 인하여 서비스를 제공할 수 없을경우에는 서비스 제공 중지에 관한 책임을 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;면합니다. 
						<br />7) 회사는 이용자들의 귀책사유로 인한 서비스이용의 장애에 대하여 책임을 면합니 다. 
						<br />8) 회사는 회사가 제공하는 서비스망을 통해 제공하는 정보의 신뢰도나 정확성에 대하여는 책임을 면합니다. 
						<br />9) 회사는 입찰공고 누락건에 대하여 책임을 면합니다. 
						<br />10) 회사는 서비스를 통하여 기대하는 손익이나 서비스를 통하여 얻은 자료로 인한 손해에 관하여 책임을 지지 않습니다.
					</div>

					<div class="content_ico_div5">
						제 19 조 (회원탈퇴와 자격상실)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						1) "회원"과 "회사"간 분쟁이 발생하였을 시 
						<br />2) 정상적인 이용이 불가능한 경우 (부도,파산,강제화의,회사정리절차,폐업등)의 경우 회사는 이용회원의 회원자격을 제한 및 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;정지시킬수 있다. 
						<br />3) 이용회원이 이용약관에 명시되어 있는 어느 조항을 위반 시정을 요구받도서도 7일이내에 위반사항을 시정하지 아니하는 
						<br />&nbsp;&nbsp;&nbsp;&nbsp;경우 회사는 회원탈퇴를 처리합니다. 
						<br />4) 타인의 개인 명의를 도용하여 신청한 경우 
						<br />5) 회사 싸이트의 정보를 도용하려는 의도로 신청하는 경우
					</div>

					<div class="content_ico_div5">
						제 20 조 (분쟁의 발생,해결및 관할 법원)
					</div>
					<div class="txt_pad6 txt_hit div_margin11">
						회사와 이용고객사이에 수수료및 이용요금등 서비스이용에 관련하여 발생된 분쟁에 대해서는 회사의 본사소재지가 관할하는 
						<br />법원을 관할 법원으로 합니다. 
						<br />부칙 1) 이 약관은 공시한 날로부터 시행을 원칙으로 합니다. 
						<br />부칙 2) 본 약관의 시작일은 2009년 12월 1일로 이날 이후부터 적용됨을 원칙으로 합니다.
					</div>

				</div> -->
				
				<div class="add_box">
            
					<div class="add_area">
						<p class="s_tit">제 1 조 (목적)</p>
						<span>1) 이 약관은 (주)미래입찰연구소(이하 회사라고 합니다)가 제공하는 입찰정보서비스((주)미래입찰연구소.www.mrbid1.co.kr)의 이용조건및 절차에 관한 기본적인 권리,책임,의무사항들을 목적으로 합니다.</span>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">제 2 조 (이용약관의 효력 및 변경)</p>
						<span>1) 이 약관은 서비스에 대해 공지하거나 기타의 방법으로 회사가 회원에게 공지함으로써 효력이 발생합니다.</span>
						<span>2) 회사는 합리적인 사유가 발생될 경우에는 이 약관을 변경할 수 있으며, 약관이 변경된 경우에는 지체없이 이를 공지합니다.</span>
						<span>3) 회원제 서비스 이용고객은 변경된 약관 사항에 동의하지 않으면 서비스 이용을 중단하고 이용 계약을 해지 할 수 있습니다. 약관의 효력발생일 이후의 계속적인 서비스 이용은 약관의 변경 사항에 동의한 것으로 간주됩니다.</span>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">제 3 조 (약관 이외의 준칙)</p>
						<span>1) 이 약관에 명시되지 않은 사항은 전기통신기본법,전기통신사업법,정보통신윤리위원회심의규정,기타관련법령에 규정되어 있는 경우 그 규정에 따라 적용될 수 있습니다.</span>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">제 4 조 (용어의 정의)</p>
						<span>1) 이 약관에서 사용하는 용어의 정의는 다음과 같습니다.</span>
						<span><strong class="number">1</strong> '이용고객' 이라 함은 회원제 서비스를 이용하는 이용자를 말합니다.</span>
						<span><strong class="number">2</strong> '이용계약' 이라 함은 서비스 이용과 관련하여 회사와 이용고객 간에 체결하는 계약을 말합니다.</span> 
						<span><strong class="number">3</strong> '이용자 번호(ID)'라 함은 이용고객의 식별과 이용고객의 서비스 이용을 위하여 이용고객이 선정하고 회사가 부여하는 문자와 숫자의 조합을 말합니다.</span> 
						<span><strong class="number">4</strong> '비밀번호'라 함은 이용고객이 부여 받은 이용자 번호와 일치된 이용고객 임을 확인하고 이용고객의 권익보호를 위하여 이용 고객이 선정한 문자와 숫자의 조합을 말합니다.</span>
						<span><strong class="number">5</strong> 무료회원이란 (주)미래입찰연구소입찰정보의 공고확인, 일반서식,자료실 등 기타 10%로의 서비스를이용하는 것을 말합니다.</span>
						<span><strong class="number">6</strong> 유료회원이란 (주)미래입찰연구소입찰정보의 모든 홈페이지 기능을 이용하실 수 있는 것을 말합니다.</span> 
						<span><strong class="number">7</strong> 해지는 서비스 개통후 (주)미래입찰연구소과 이용계약을 종료시키는 행위를 말합니다.</span> 
						<span><strong class="number">8</strong> 'vip' , premium' ,'gold' 회원이란 유료회원의 모든 서비스와 당사가 제공하는 전문 입찰분석컨설팅및 홈페이지기능을 이용할 수 있는 것을 말합니다.</span>
						<span>2) 그 외 이 약관에서 사용하는 용어의 의미는 일반적인 거래관행에 의합니다.</span>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">제 5 조 (이용계약의 성립)</p>
						<span>1) 이용계약은 정상적으로 이용하고자 하는 고객의 신청에 한하여 (주)미래입찰연구소의 승낙으로 인하여 성립합니다.</span>
	                </div>                    
	
					<div class="add_area">
						<p class="s_tit">제 6 조 (이용 신청 및 약관의 동의)</p>
						<span>1) 이용신청자는 회사가 정한 양식에 따라 회원정보를 기입한 후 본 약관에 동의한다는 의사표시를 함으로써 회원가입을 신청합니다.</span>
	                </div> 
	                
					<div class="add_area">                
						<p class="s_tit">제 7 조 (이용신청의 승낙)</p>
						<span>1) 회사는 제6조 1항에 따른 이용신청 고객에 한하여 서비스 이용신청을 승낙할 수 있습니다.</span>
						<span>2) 회사는 다음에 해당하는 경우에 그 신청에 대한 승낙 제한사유가 해소될 때까지 승낙을 유보 할 수 있습니다.</span>
						<span><strong class="number">1</strong> 서비스 관련 설비에 여유가 없는 경우</span>
						<span><strong class="number">2</strong> 기술상 지장이 있는 경우</span>
						<span><strong class="number">3</strong> 기타 회사가 필요하다고 인정되는 경우</span>
						<span>3) 회사는 다음에 해당하는 경우에는 이를 승낙하지 아니할 수 있습니다.</span>
						<span><strong class="number">1</strong> 다른 사람의 명의를 사용하여 신청한 경우</span>
						<span><strong class="number">2</strong> 이용신청 시 이용자 정보를 허위로 기재하여 신청한 경우</span>
						<span><strong class="number">3</strong> 사회의 안녕질서 또는 미풍양속을 저해할 목적으로 신청한 경우</span>
						<span><strong class="number">4</strong> 기타 회사 소정의 이용신청요건을 충족하지 못하는 경우</span>
	                </div>
	
					<div class="add_area">
						<p class="s_tit">제 8 조 (이용자ID 부여 및 변경)</p>
						<span>1) 회사는 회원제서비스 이용고객에 대하여 약관에 정하는 바에 따라 이용자ID를 부여합니다.</span>
						<span>2) 이용자ID는 다음 각 호에 해당하는 경우에는 이용고객 또는 회사의 요청에 의하여 변경할 수 있습니다.</span>
						<span><strong class="number">1</strong> 이용자ID가 이용자의 전화번호 또는 주민등록번호 등으로 등록되어 사생활 침해가 우려 되는경우</span>
						<span><strong class="number">2</strong> 타인에게 혐오감을 주거나 미풍양속에 어긋나는 경우</span>
						<span><strong class="number">3</strong> 기타 합리적인 사유가 있는 경우</span>
						<span>3) 이용고객은 이용자ID를 제3자에게 사용하게 할 수 없으며, 이용자ID 및 비밀번호관리에 주의를 다하여야 합니다.</span>
					</div>
	
					<div class="add_area">
						<p class="s_tit">제 9 조 (이용자 정보의 변경)</p>
						<span>1) 이용고객은 이용신청시 기재한 이용자정보가 변경되었을 경우에는, 온라인으로 수정을 하거나 회사에 통보하여야 하며 미변경으로 인하여 발생되는 문제의 책임은이용자에게 있습니다.</span>
					</div>                    
	
					<div class="add_area">
						<p class="s_tit">제 10 조 (회사의 의무)</p>
						<span>1) 회사는 서비스 제공과 관련하여 취득한 회원의 개인정보를 본인의 사전 승낙없이타인에게 누설, 공개 또는 배포할 수 없으며, 서비스관련 업무 이외의 상업적 목적으로 사용할 수 없습니다. 단, 다음 각 호에 해당하는 경우는 예외입니다.</span>
						<span><strong class="number">1</strong> 전기통신기본법 등 법률의 규정에 의해 국가기관의 요구가 있는 경우</span> 
						<span><strong class="number">2</strong> 범죄에 대한 수사상의 목적이 있거나 정보통신윤리 위원회의 요청이 있는 경우</span> 
						<span><strong class="number">3</strong> 기타 관계법령에서 정한 절차에 따른 요청이 있는 경우</span>
						<span>2) 회사는 특별한 사유가 없는 한 서비스 제공설비를 항상 운용가능한 상태로 유지,보수하여야 합니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 11 조 (이용고객의 의무)</p>
						<span>1) 이용고객은 서비스 이용시 다음 각 호의 행위를 하지 않아야 합니다.</span> 
						<span><strong class="number">1</strong> 다른 회원의 ID를 부정하게 사용하는 행위</span> 
						<span><strong class="number">2</strong> 서비스에서 얻은 정보를 회사의 사전승낙없이 이용고객의 이용이외의 목적으로 복제하거나 이를 변경, 출판 및 방송 등에 사용하거나 타인에게 제공하는행위</span> 
						<span><strong class="number">3</strong> 회사의 저작권, 타인의 저작권 등 기타 권리를 침해하는 행위</span> 
						<span><strong class="number">4</strong> 공공질서 및 미풍양속에 위반되는 내용의 정보, 문장, 도형 등을 타인에게 유포하는 행위</span> 
						<span><strong class="number">5</strong> 범죄와 결부된다고 객관적으로 판단되는 행위</span> 
						<span><strong class="number">6</strong> 관계법령에 위배되는 행위</span> 
						<span><strong class="number">7</strong> 기타 회사가 부적절하다고 판단하는 행위</span> 
						<span>2) 이용고객은 관계법령, 이 약관에서 규정하는 사항, 서비스 이용안내 및 주의 사항을 준수 하여야 합니다.</span> 
						<span>3) 이용고객은 내용별로 회사가 서비스 공지사항에 게시하거나 별도로 공지한 이용제한 사항을 준수하여야 합니다.</span> 
						<span>4) 이용고객은 회사의 사전 승낙없이 서비스를 이용하여 어떠한 영리행위도 할 수 없습니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 12 조 (서비스의 제공 및 변경)</p>
						<span>1) (주)미래입찰연구소는 다음과 같은 서비스를 제공합니다.</span>
						<span><strong class="number">1</strong> 관공서 입찰정보를 제공합니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 13 조 (서비스의 요금)</p>
						<span>1) 서비스 요금은 무료정보와 유료정보로 구분되며, 유료 정보서비스에 대한 자세한내용은 고객센터 결제안내를 참고하시기 바랍니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 14 조 (서비스 이용시간)</p>
						<span>1) 서비스는 회사의 업무상 또는 기술상의 장애, 기타 특별한 사유가 없는 한 연중무휴,1일 24시간 이용할 수 있습니다. 다만 설비의 점검 등 회사가 필요한 경우 또는 설비의 장애,서비스 이용의 전부 또는 일부에 대하여 제한할 수 있습니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 16 조 (서비스의 해지)</p>
						<span>1) 이용고객이 이용계약을 해지하고자 하는 때에는 이용고객 본인이 담당자에게 해지신청을 하여야 합니다. 또한 유료회원 가입신청후 7일이내에 해지가 가능합니다. 가입신청후 7일이 경과하면 해지가 불가능합니다. 1개월 결제는 해지가 되지않습니다. 해지시 3달결재 금액의 50%환불, 6달결재 금액의 60% 12개월 결재시 65% 24개월 70% 환불이 됩니다.</span>
						<span>2) 해지시 수반되는 수수료는 회원부담을 원칙으로 합니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 17 조 (서비스 이용제한)</p>
						<span>1) 회사는 이용고객이 다음 각 호에 해당하는 행위를 행위를 하였을 경우 사전통지 없이 서비스 이용에 제한을 둘 수 있습니다.</span>
						<span><strong class="number">1</strong> 타인의 서비스 ID 및 비밀번호를 도용한 경우</span> 
						<span><strong class="number">2</strong> 서비스 운영을 고의로 방해한 경우</span>
						<span><strong class="number">3</strong> 공공질서 및 미풍양속에 저해되는 내용을 고의로 유포시킨 경우</span> 
						<span><strong class="number">4</strong> 이용고객이 국익 또는 사회적 공익을 저해할 목적으로 서비스 이용을 계획 또는 실행하는 경우</span> 
						<span><strong class="number">5</strong> 타인의 명예를 손상시키거나 불이익을 주는 행위를 한 경우</span> 
						<span><strong class="number">6</strong> 서비스의 안정적운영을 방해할 목적으로 다량의 정보를 전송하거나 광고성 정보를 전송 하는경우</span> 
						<span><strong class="number">7</strong> 정보통신설비의 오작동이나 정보 등의 파괴를 유발시키는 컴퓨터 바이러스 프로그램등을 유포하는 경우</span> 
						<span><strong class="number">8</strong> 회사, 다른 이용고객 또는 타인의 지적재산권을 침해하는 경우</span> 
						<span><strong class="number">9</strong> 정보통신윤리위원회등 외부기관의 시정요구가있거나 불법선거운동과 관련하여 선거 관리 위원회의 유권해석을 받은 경우</span> 
						<span><strong class="number">10</strong> 타인의 개인정보, 이용자 ID 및 비밀번호를 부정하게 사용하는 경우</span> 
						<span><strong class="number">11</strong> 회사의 서비스 정보를 이용하여 얻은 정보를 회사의 사전 승낙없이 복제 또는유통시키거나 상업적으로 이용하는 경우</span> 
						<span><strong class="number">12</strong> 이용고객이 게시판에 음란물을 게재하거나 음란사이트를 링크하는 경우</span> 
						<span><strong class="number">13</strong> 본 약관을 포함하여 기타 회사가 정한 이용조건 및 관계법령에 위반한 경우</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 18 조 (면책)</p>
						<span>1) 회사는 이용고객이 회사의 서비스 제공으로부터 기대되는 이익을 얻지 못하였거나서비스 자료에 대한 취사선택 또는 이용으로 발생하는 손해 등에 대해서는 책임이면제됩니다.</span> 
						<span>2) 회사는 이용고객의 귀책사유로 인하여 서비스 이용의 장애가 발생한 경우에는 책임이 면제 됩니다.</span>
						<span>3) 회사는 이용자가 게시 또는 전송한 자료의 내용에 대해서는 책임이 면제됩니다.</span> 
						<span>4) 회사는 이용자 상호간 또는 이용자와 제3자 상호간에 서비스를 매개로 하여 물품거래등을 한 경우에는 책임이 면제됩니다.</span> 
						<span>5) 회사는 모든 서비스의 자료 보관 및 전송에 관한 책임이 없으며 자료의 손실이 있는 경우 에도 책임이 면제 됩니다.</span>
						<span>6) 회사는 천재지변 기타 이에 준하는 불가항력으로 인하여 서비스를 제공할 수 없을경우에는 서비스 제공 중지에 관한 책임을 면합니다.</span> 
						<span>7) 회사는 이용자들의 귀책사유로 인한 서비스이용의 장애에 대하여 책임을 면합니다.</span> 
						<span>8) 회사는 회사가 제공하는 서비스망을 통해 제공하는 정보의 신뢰도나 정확성에 대하여는 책임을 면합니다.</span> 
						<span>9) 회사는 입찰공고 누락건에 대하여 책임을 면합니다.</span> 
						<span>10) 회사는 서비스를 통하여 기대하는 손익이나 서비스를 통하여 얻은 자료로 인한 손해에 관하여 책임을 지지 않습니다.</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 19 조 (회원탈퇴와 자격상실)</p>
						<span>1) "회원"과 "회사"간 분쟁이 발생하였을 시</span>
						<span>2) 정상적인 이용이 불가능한 경우 (부도,파산,강제화의,회사정리절차,폐업등)의 경우 회사는 이용회원의 회원자격을 제한 및 정지시킬수 있다.</span> 
						<span>3) 이용회원이 이용약관에 명시되어 있는 어느 조항을 위반 시정을 요구받도서도 7일이내에 위반사항을 시정하지 아니하는 경우 회사는 회원탈퇴를 처리합니다.</span> 
						<span>4) 타인의 개인 명의를 도용하여 신청한 경우</span>
						<span>5) 회사 싸이트의 정보를 도용하려는 의도로 신청하는 경우</span>
					</div>
	                
	                <div class="add_area">
						<p class="s_tit">제 20 조 (분쟁의 발생,해결및 관할 법원)</p>
						<span>회사와 이용고객사이에 수수료및 이용요금등 서비스이용에 관련하여 발생된 분쟁에 대해서는 회사의 본사소재지가 관할하는 법원을 관할 법원으로 합니다.</span> 
						<span>부칙 1) 이 약관은 공시한 날로부터 시행을 원칙으로 합니다.</span> 
						<span>부칙 2) 본 약관의 시작일은 2009년 12월 1일로 이날 이후부터 적용됨을 원칙으로 합니다.</span>
					</div>
				</div>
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