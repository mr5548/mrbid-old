<%
 /**
  * @File Name : periodic_01.jsp
  * @Description : 부가서비스_주기적신고_주기적신고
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

<c:set var="menuid" value="007014" />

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;주기적신고</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 주기적신고 &gt; 주기적신고</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!--[Tab]-->
					<div class="tabs03 new_tab tab_04 div_margin11">
						<ul>
							<li><a href="/front/addition/periodic_01.do"><span>관리지침 주요 개정</span></a></li>
							<li><a class="center" href="/front/addition/periodic_02.do"><span>주기적신고처리개정안</span></a></li>
							<li><a href="/front/addition/periodic_03.do"><span>등록기준 미달 건설사</span></a></li>
							<li class="current"><a class="m_left" href="/front/addition/periodic_04.do"><span>주기적신고</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<!-- <div class="div_margin9"> -->
					<div class="add_box">

						<!-- <div class="hed_tit2 div_margin11">주기적 신고</div>

						<div class="content_ico_div5_1"><strong>주기적 신고란?</strong></div>

						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px; line-height:18px;">
							건설산업기본법에 의해 매 3년마다 건설업 등록기준의 적격여부를 확인받기 위해 등록관청에 등록기준에 관한 사항을 신고하는 것.(*관계법령 : 건설산업기본법 제9조4항,시행령 제12조의2, 시행규칙 제10조의2)
						</div> -->
						
						<p class="tit">주기적 신고</p>
		               	<div class="add_area area_2">
		                    <p class="s_tit">주기적 신고란?</p>
		                	<p>건설산업기본법에 의해 매 3년마다 건설업 등록기준의 적격여부를 확인받기 위해 등록관청에 등록기준에 관한 사항을 신고하는 것.(*관계법령 : 건설산업기본법 제9조4항,시행령 제12조의2, 시행규칙 제10조의2)</p>
		                </div>					

						<!-- <div class="content_ico_div5_1"><strong>신고대상 및 시기등록관청 갱신 신고요령</strong></div>

						<div class="div_margin13" style="margin-bottom:15px; line-height:18px;">
							ⓐ  신고대상 및 시기 : 건설업 등록일 또는 주기적 신고후 3년이 된 업종보유업체가 건설업 등록후 3년이 경과한 날로부터<br />
							&nbsp;&nbsp;&nbsp;&nbsp;30일 이내에 해당 업종별로 신고. <br />
							ⓑ  등록관청 : 일반건설업(특별시,광역시,도청).전문건설업(갱신신고 당시 등기부등본상 본점소재지 관할 시, 군청)<br />
							ⓒ  건설업등록기준 갱신 신고요령<br />
							&nbsp;&nbsp;&nbsp;&nbsp;⑴  주기적 신고는 건설업종별로 신고하여야 함.<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;※ 2개이상 업종 겸유한 업체가 신고기한이 도래하지 아니한 업종과 함께 신고 할 수 있음.<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;⑵  건설업 등록기준의 주기적 신고 시 등록관청에서 확인하여야 하는 사항<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⊙ 법인(개인)이 2개 이상의 건설업종 및 주택, 전기, 정보통신, 소방시설공사업 증 여타 법률에 의한 등록기준이 있는
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;업종을 겸유하고 있는 경우, 건설업등록기준의 적격여부는 당해 법인(개인)이 보유한 전체 건설업종의 등록기준 및
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;여타 법률에 의한 등록기준을 함께 고려하여 판단하여야 한다.<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;⊙ 등록관청은 건설업자가 신고한 건설업종의 등록기준이 3년동안 적합했는지 여부를 확인하여야 한다. 다만, 건설산업
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;기본법 제 17조 1항 1호 및 2호의 규정에 의한 양도/양수, 합병의 경우에는 양수자 및 존속법인의 등록기준에 대 하여
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;확인한다.
						</div>

						<div class="content_ico_div5_1"><strong>신고요령(기술인력, 자본금)</strong></div>

						<div class="div_margin13" style="margin-bottom:15px; line-height:18px;">
							ⓐ  기술인력<br />
							&nbsp;&nbsp;&nbsp;&nbsp;①  최근 3년간 기술자보유현황표(별지1 작성).<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;②  건설기술인협회의 업체별 건설기술자 자료 및 업체로부터 제출받은 소득세 원천징수영수증 또는 국민연금, 고용보험,
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;건강보험 가입사실 등을 상호대조하 여 확인. <br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;③  3년간 재무제표가 등록기준에 적합한 경우라도, 건설업 등록관청은 해당업 체의 가장 최근결산일 기준의 재무제표를 검토
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;하여 [다음]의 기준에 따라 산정 한 금액이 자본금기준에 미달되는 경우에는 재무관리상태진단보고서(기업진단 서)를
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;제출하도록 하여야 하며 이 경우 주기적 신고일이 속하는 월의 직전월 말일 기준 재무진단보고서를 제출하도록 하고,
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;그 진단결과가 등록기준에 미달 하는 경우 재제처분절차에 착수한다.<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;④  단, 가장 최근결산일 이후 '건설산업기본법' 제 17조 1항 1호 및 2호의 양도/ 양수, 합병 또는 업종추가 등의 사유로
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;재무관리상태진단보고서를 작성한 사실 이 있는 경우에는 이 진단결과를 기준으로 등록기준 충족여부를 판단 할 수 있 다.<br /><br />
							<div class="contentbox_div06">
								(1)  다음 자산을 자본총계에 차감. (별지2 건설업체 진단지침 제 7조의 규정에 의한 방법으로 부실자산이 아님을 객관적인
								&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;자료로 소명하는 경우에는 차감하지 아니할 수 있다.)<br /><br />
								&nbsp;&nbsp;&nbsp;&nbsp;①  장, 단기대여금 ② 미수금, 가지급금 ③ 선급금, 선급비용, 선급세금 <br />
								&nbsp;&nbsp;&nbsp;&nbsp;④  재고자산(용지, 완성주택 등 소유권이 인정되는 부동산은 제외한다.)<br />
								&nbsp;&nbsp;&nbsp;&nbsp;⑤  부도어음, 장기성매출채권 ⑥ 영업권, 창업비, 개발비<br />
								&nbsp;&nbsp;&nbsp;&nbsp;⑦  기타 부실우려가 있다고 인정되는 자산<br /><br />
								(2)  공제조합으로부터 대출, 융자받은 금액이 부채에 포함되지 않은 경우에는 이를 자본총계에서 차감 (부채총계에 가산)
							</div>
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">신고대상 및 시기등록관청 갱신 신고요령</p>
		                    <span>ⓐ 신고대상 및 시기 : 건설업 등록일 또는 주기적 신고후 3년이 된 업종보유업체가 건설업 등록후 3년이 경과한 날로부터 30일 이내에 해당 업종별로 신고.</span>
		                    <span>ⓑ 등록관청 : 일반건설업(특별시,광역시,도청).전문건설업(갱신신고 당시 등기부등본상 본점소재지 관할 시, 군청)</span>
		                    <span>ⓒ 건설업등록기준 갱신 신고요령</span>
		                    
		                        <span>⑴ 주기적 신고는 건설업종별로 신고하여야 함.</span>
		                        <span>※ 2개이상 업종 겸유한 업체가 신고기한이 도래하지 아니한 업종과 함께 신고 할 수 있음.</span>
		                        <span>⑵ 건설업 등록기준의 주기적 신고 시 등록관청에서 확인하여야 하는 사항</span>
		                        <span>⊙ 법인(개인)이 2개 이상의 건설업종 및 주택, 전기, 정보통신, 소방시설공사업 증 여타 법률에 의한 등록기준이 있는 업종을 겸유하고 있는 경우, 건설업등록기준의 적격여부는 당해 법인(개인)이 보유한 전체 건설업종의 등록기준 및 여타 법률에 의한 등록기준을 함께 고려하여 판단하여야 한다.</span>
		                        <span>⊙ 등록관청은 건설업자가 신고한 건설업종의 등록기준이 3년동안 적합했는지 여부를 확인하여야 한다. 다만, 건설산업 기본법 제 17조 1항 1호 및 2호의 규정에 의한 양도/양수, 합병의 경우에는 양수자 및 존속법인의 등록기준에 대 하여 확인한다.</span>
		                    </div>
		                    <p class="s_tit">신고요령(기술인력, 자본금)</p>
		                    <span>ⓐ 기술인력</span>
		                    <div class="area_3">
		                        <span>① 최근 3년간 기술자보유현황표(별지1 작성).</span>
		                        <span>② 건설기술인협회의 업체별 건설기술자 자료 및 업체로부터 제출받은 소득세 원천징수영수증 또는 국민연금, 고용보험, 건강보험 가입사실 등을 상호대조하여 확인.</span>
		                        <span>③ 3년간 재무제표가 등록기준에 적합한 경우라도, 건설업 등록관청은 해당업 체의 가장 최근결산일 기준의 재무제표를 검토하여 [다음]의 기준에 따라 산정 한 금액이 자본금기준에 미달되는 경우에는 재무관리상태진단보고서(기업진단 서)를 제출하도록 하여야 하며 이 경우 주기적 신고일이 속하는 월의 직전월 말일 기준 재무진단보고서를 제출하도록 하고, 그 진단결과가 등록기준에 미달 하는 경우 재제처분절차에 착수한다.</span>
		                        <span>④ 단, 가장 최근결산일 이후 '건설산업기본법' 제 17조 1항 1호 및 2호의 양도/ 양수, 합병 또는 업종추가 등의 사유로 재무관리상태진단보고서를 작성한 사실 이 있는 경우에는 이 진단결과를 기준으로 등록기준 충족여부를 판단 할 수 있 다.</span>
		                        <div class="top_box">
		                        	<span>(1) 다음 자산을 자본총계에 차감. (별지2 건설업체 진단지침 제 7조의 규정에 의한 방법으로 부실자산이 아님을 객관적인 자료로 소명하는 경우에는 차감하지 아니할 수 있다.)</span>
		                            <div class="area_3">
		                            	<span>① 장, 단기대여금&nbsp;&nbsp;&nbsp;&nbsp;② 미수금, 가지급금&nbsp;&nbsp;&nbsp;&nbsp;③ 선급금, 선급비용, 선급세금<br />④ 재고자산(용지, 완성주택 등 소유권이 인정되는 부동산은 제외한다.)<br />⑤ 부도어음, 장기성매출채권&nbsp;&nbsp;&nbsp;&nbsp;⑥ 영업권, 창업비, 개발비<br />⑦ 기타 부실우려가 있다고 인정되는 자산</span>
		                            </div>
		                            <span>(2) 공제조합으로부터 대출, 융자받은 금액이 부채에 포함되지 않은 경우에는 이를 자본총계에서 차감 (부채총계에 가산)</span>
		                        </div>
		                    </div>
		                </div>

						<!-- <div class="content_ico_div5_1"><strong>신고요령(시설 및 장비)</strong></div>

						<div class="div_margin13" style="margin-bottom:15px; line-height:18px;">ⓐ  시설(사무실), 장비</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">부실건설업체 퇴출을 위한 기타 등록기준(기술능력, 자본금 등)의 적격여부 확인 보완필요</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">신고요령(시설 및 장비)</p>
		                    <span>ⓐ 시설(사무실), 장비</span>
		                    <div class="area_3">
		                        <p>부실건설업체 퇴출을 위한 기타 등록기준(기술능력, 자본금 등)의 적격여부 확인 보완필요</p>
		                    </div>
		                </div>

						<!-- <div class="content_ico_div5_1"><strong>신고요령(보증가능금액확인서)</strong></div>

						<div class="div_margin13" style="margin-bottom:15px; line-height:18px;">ⓐ  보증가능금액확인서</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">
							건설행정정보시스템(CIS) 또는 직접접수, 보증가능금액확인서 발급기관을 통 하여 확인한다.<br /><br />
							⊙ 건설업등록관청은 기타 등록기준 적격여부 확인을 위해 필요한 사항을 별 도로 정하여 운영 할 수 있으며, 주기적 신고를
                            &nbsp;&nbsp;&nbsp;&nbsp;수리한 경우 차가 신고기한 을 건설업등록증 또는 등록수첩에 기재하여 교부하여야 한다.
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">신고요령(보증가능금액확인서)</p>
		                    <span>ⓐ 보증가능금액확인서</span>
		                    <div class="area_3">
		                        <p>건설행정정보시스템(CIS) 또는 직접접수, 보증가능금액확인서 발급기관을 통하여 확인한다.</p>
		                        <span>⊙ 건설업등록관청은 기타 등록기준 적격여부 확인을 위해 필요한 사항을 별도로 정하여 운영 할 수 있으며, 주기적 신고를 수리한 경우 차가 신고기한 을 건설업등록증 또는 등록수첩에 기재하여 교부하여야 한다.</span>
		                    </div>
		                </div>

						<!-- <div class="content_ico_div5_1"><strong>신고요령(구비서류)</strong></div>

						<div class="div_margin13" style="margin-bottom:15px; line-height:18px;">
							ⓐ  주기적 신고 구비서류<br />
							&nbsp;&nbsp;&nbsp;&nbsp;※ 관할관청에 따라 상이할 수 있음
						</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">건설업등록사항신고서 - [별지 제 9호 서식]</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">법인인 경우 법인등기부등본</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">최근 3개년도 결산 재무제표</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">
							사무실을 갖추었음을 증명하는 다음 1에 해당하는 서류<br /><br />
							⊙ 자기소유인 경우 : 건축물대장 및 건물등기부등본<br />
							⊙ 임대차인 경우 : 임대차계약서 사본 및 건물등기부등본
						</div>
						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">
							기술인력보유현황표 - [별지서식] - (다음 각 호의 서류 모두 첨부)<br /><br />
							⊙ 자격수첩 사본<br />
							⊙ 기사, 인정기술자 : 기술인협회에서 발행하는 [건설기술자 보유증명서]<br />
							⊙ 국민연금, 건강보험, 고용보험가입사실확인서류 중 택1
						</div>

						<div class="div_margin13 contentbox_div05_02" style="margin-bottom:15px;">
							시설 및 장비보유현황표<br /><br />
							⊙ 시설물유지관리업인 경우<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 시설 및 장비보유현황표 작성<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 장비등록원부 사본(장비별 매매계약서, 세금계산서 등)<br />
							 &nbsp;&nbsp;&nbsp;&nbsp;- 장비별 사진<br /><br />
							⊙ 조경식재공사업의 경우<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 시설 및 장비보유현황표 작성<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 지적도, 인근현황도(약도) 각 1부<br />
							&nbsp;&nbsp;&nbsp;&nbsp;- 토지는 자기소유로 등기된 것이나, 계속 사용가능한 지상권 또는 임차권이 설정된 토지증명(토지등기부등본)
						</div> -->
						<div class="add_area area_2">
		                    <p class="s_tit">신고요령(구비서류)</p>
		                    <span>ⓐ 주기적 신고 구비서류</span>
		                    <span>※ 관할관청에 따라 상이할 수 있음</span>
		                    <div class="area_3">
		                        <p>건설업등록사항신고서 - [별지 제 9호 서식]</p>
		                        <p>법인인 경우 법인등기부등본</p>
		                        <p>최근 3개년도 결산 재무제표</p>
		                        <p>사무실을 갖추었음을 증명하는 다음 1에 해당하는 서류</p>
		                        <span>⊙ 자기소유인 경우 : 건축물대장 및 건물등기부등본<br />⊙ 임대차인 경우 : 임대차계약서 사본 및 건물등기부등본</span>
		                        <p>기술인력보유현황표 - [별지서식] - (다음 각 호의 서류 모두 첨부)</p>
		                        <span>⊙ 자격수첩 사본<br />⊙ 기사, 인정기술자 : 기술인협회에서 발행하는 [건설기술자 보유증명서]<br />⊙ 국민연금, 건강보험, 고용보험가입사실확인서류 중 택1</span>
		                        <p>시설 및 장비보유현황표</p>
		                        <span>⊙ 시설물유지관리업인 경우<br />- 시설 및 장비보유현황표 작성<br />- 장비등록원부 사본(장비별 매매계약서, 세금계산서 등)<br />- 장비별 사진</span><br />
		                        <span>⊙ 조경식재공사업의 경우<br />- 시설 및 장비보유현황표 작성<br />- 지적도, 인근현황도(약도) 각 1부<br />- 토지는 자기소유로 등기된 것이나, 계속 사용가능한 지상권 또는 임차권이 설정된 토지증명(토지등기부등본)</span>
		                    </div>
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