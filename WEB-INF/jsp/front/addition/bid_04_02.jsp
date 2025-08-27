<%
 /**
  * @File Name : code.jsp
  * @Description : 부가서비스_업체별 나라장터 코드번호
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
<% request.setCharacterEncoding("UTF-8"); %>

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
		
		<div class="content_box add_cont">
		
			 <!--[Tab]-->
            <div class="tabs03 new_tab tab_08 div_margin11">
                <ul>
                    <li><a href="/front/addition/bid_01_01.do"><span>국방부</span></a></li><li><a class="m_left" href="/front/addition/bid_02_01.do"><span>나라장터</span></a></li><li><a class="m_left" href="/front/addition/bid_03_01.do"><span>수력원자력</span></a></li><li class="current"><a class="m_left" href="/front/addition/bid_04_01.do"><span>토지주택공사</span></a></li><li><a class="m_left" href="/front/addition/bid_05_01.do"><span>한국도로공사</span></a></li><li><a class="m_left" href="/front/addition/bid_06_01.do"><span>한국전력공사</span></a></li>
                </ul>
            </div>
            
            <ul class="tab_s tab_s01">
                <li class="first"><a href="/front/addition/bid_04_01.do">이용자등록</a></li> <li><a class="on" href="/front/addition/bid_04_02.do">입찰방법</a></li> <li class="last"><a href="/front/addition/bid_04_03.do">공동수급협정</a></li>
            </ul>
            
            <div class="clear"></div>
            <!--[Tab end]-->
            
            <div class="add_box">
               	<div class="add_area area_2">
                    <p class="s_tit">전자입찰</p>
                    <span><strong class="number">1</strong> 입찰공고조회</span>
                    
                    <p>개요</p>
                    <span>한국토지주택공사의 업무별 입찰공고 내용을 조회 할 수 있습니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0196.gif" alt="" />

                    <p>업무설명</p>
                    <span>조달업체는 입찰참여를 위해 입찰 정보를 조회 하여 입찰 참여에 필요한 상세 정보를 확인한다.<br />현 입찰정보조회 화면은 모든 업무를 조회 할 수 있기 때문에 조달 업체에 맞는 조건을 검색하기 위해서는 검색 항목을 이용 하여야 한다.<br />입찰공고 목록에 출력되는 공고 건은 최근에 작성된 공고 리스트부터 확인 할 수 있습니다.<br />입찰공고 목록에서는 현재 입찰 공고의 진행 현황을 확인 할 수 있습니다.</span>

                    <p>주요항목 설명</p>
                    <span>1. 조회 조건에 해당하는 정보를 출력 할 수 있다.<br />2. 업무에는 “시설공사”,”용역”,”지급자재”,”물품”. 으로 구분 할 수 있습니다.<br />3. 입찰공고 목록에서의 업무 구분은 조달 업체가 입찰에 참여 할 때 원하는 입찰건을 쉽게 찾아 갈 수 있도록 제공 한 정보 이다.<br />입찰공고 목록에서의 진행 현황으로 화면에 출력된 입찰공고 가 현재 어느 단계에 진행 하고 있는지를 확인 할 수 있습니다.
</span>

					<p>참고사항</p>
                    <span class="bullet">입찰공고 진행 상태 별 처리 내용</span>
                   	<div class="area_3">
                        <ul>
                            <li><strong>작성중</strong> : 입찰담당자가 입찰공고를 작성하고 저장한 단계를 말하며, 수정 및 삭제가 가능하며, 결재의뢰를 통해 외부 시스템에 공지 할 수 있다.</li>
                            <li><strong>입찰진행중</strong> : 입찰담당자가 입찰공고를 작성하고 저장한 건에 대해 결재요청을 하여 결재권자가 승인된 건으로 외부에서 현재 입찰이 진행된 단계를 말한다. 이단계 에서는 정정공고,연기공고,취소공고가 가능하다.</li>
                            <li><strong>마감</strong> : 입찰공고 등록시 입찰서가 마감된 상태인 경우를 말하며, 입찰진행중에서 개찰이 처리되기 전 단계를 말한다. 마감된 상태에서는 입찰에 참여 할 수는 없다.</li>
                            <li><strong>개찰</strong> : 조달업체가 입찰진행중인 건에 대해 입찰서를 제출하고 입찰이 마감된 이후 개찰 시간에 개찰을 처리된 상태로 암호화된 입찰서를 복호화 처리한 시점을 말한다.</li>
                            <li><strong>심사중</strong> : 개찰 후에 입찰에 참여한 업체중에 낙찰하한율에 가장 근접한 업체들에 한해 심사대상자로 선정하고 심사기준을 등록하여 심사를 진행하고 있는 단계를 말한다.</li>
                            <li><strong>낙찰</strong> : 심사대상자 업체중에 심사처리를 통해 적격으로 처리된 업체로 낙찰자로 선정되어, 낙찰된 경우에는 관련 업체와 전자계약을 체결 할 수 있는 단계를 말 한다.</li>
                            <li><strong>유찰</strong> : 개찰 후에 입찰에 참여한 업체가 없거나, 입찰에 참여한 업체가 1개인 경우 등 심사를 진행 할 수 없는 상태일 때 입찰담당자 또는 심사대상자가 해당 건에 대해 더 이상 진행을 할 수 없는 단계로 유찰로 처리 된다.</li>
                        </ul>
                    </div><br /><br />

                    <span><strong class="number">2</strong> 입찰공고조회</span>
					<p>개요</p>
                    <span>한국토지주택공사의 업무별 입찰공고 내용을 조회 할 수 있습니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0197.gif" alt="" />

                    <p>업무설명</p>
                    <span>입찰정보 조회 목록에서 선택한 공고 건에 대해 상세하게 알려주는 제공을 한다.<br />입찰공고 상세 화면에서는 투찰정보(공동수급협정서,입찰참가신청서,입찰서)를 확인하여 입찰에 참여가 가능한다.</span>

                    <p>주요항목 설명</p>
                    <span>1. 상세 화면에서도 현재 조회한 입찰정보의 진행상태를 확인 할 수 있습니다.<br />2. 상세 화면에서 “입찰진행” 부분을 확인 하신 후 해당 입찰 건에 참여 할 수 있는 투찰에 참여 하시기 바랍니다.</span>

                    <p>참고사항</p>
                    <span><strong class="bullet_02">공동수급협정서, 입찰참가신청서 는 선택 적으로 참여 가능한다.</strong></span>
                    <span><strong class="bullet_02">입찰서는 반듯이 참여를 하셔야 한다.</strong></span><br /><br />

                    <span><strong class="number">3</strong> 입찰참가 신청서</span>
 					<p>개요</p>
                    <span>한국토지주택공사의 입찰참가신청서를 작성할 수 있는 공고 목록을 확인 하는 화면이다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0198.gif" alt="" />

                    <p>업무설명</p>
                    <span>입찰참가 신청서를 맺기 위한 입찰공고는 마감일시가 최근 일자 순으로 조회된다.<br />입찰참가 신청서를 맺고자 하는 건을 더블클릭하여 제출 화면이동 하여 입찰참가신청서를 작성한다.<br />입찰 건 중에 참가 신청서를 제출 받고 자 하는 건으로 입찰에 참여 할 수 있는지를 확인 하기 위한 업무 라 할 수 있습니다.<br />업체가 작성한 입찰 참가 신청서로 한국토지주택공사 업무 담당자는 적격여부를 판단하고 적격처리된 업체에 한해서 입찰서를 작성 할 수 있습니다.</span>

                    <p>주요항목 설명</p>
                    <span>1. 조회 조건에 해당하는 정보를 출력 할 수 있다.<br />2. 선택한 정보를 더블클릭 하면 상세 정보 화면으로 이동하여 확인 할 수 있다.</span>

                    <p>참고사항</p>
                    <span><strong class="bullet_02">입찰참가신청서는 입찰 건 마다 필수적으로 제출하는 투찰 항목은 아니므로 입찰공고 상세 화면에서 입찰참가신청 제출여부 및 제출 마감일시를 잘 확인하시 후에 참여 해 주시기 바랍니다.</strong></span>
                    <span><strong class="bullet_02">입찰 참여 여부를 사전에 판단 하는 자료로 사용 한다.</strong></span><br /><br />

                    <span><strong class="number">4</strong> 입찰참가신청서 작성</span>
 					<p>개요</p>
                    <span>한국토지주택공사의 시설공사 입찰참가신청서를 작성하는 상세 화면이다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0199.gif" alt="" />

                    <p>업무설명</p>
                    <span>공고건 중에 입찰참가신청서 제출 받는 건 인경우에 입찰참가신청서를 작성하는 화면 이다.<br />입찰참가신청서 작성화면은 동의여부를 선택 하는것으로 제출 절차를 간소화 하였습니다.<br />공동수급협정서를 맺는 건이라면, 대표업체에 한해서 제출 할 수 있습니다.<br />제출 후에는 입찰참가신청서의 적격여부에 따라 입찰서 제출에 제한을 받을 수 있습니다.</span>

                    <p>주요항목 설명</p>
                    <span>1. 입찰참가신청서를 작성한 후에 제출 할 수 있습니다.<br />2. 입찰참가신청서는 동의여부를 선택 한 후 “동의” 할 경우에 한해 제출이 가능한다.</span>

                    <p>참고사항</p>
                    <span><strong class="bullet_02">입찰참가신청서는 대표업체 만이 작성 할 수 있습니다.</strong></span>
                    <span><strong class="bullet_02">입찰참가신청서의 동의여부에만 표기 한후에 제출 하시면 된다.</strong></span>
                    <span><strong class="bullet_02">제출한 입찰참가신청서에 적격 처리 받은 업체에 한해서 입찰서를 제출 할 수 있습니다.</strong></span><br /><br />

                    <span><strong class="number">5</strong> 입찰서</span>
 					<p>개요</p>
                    <span>한국토지주택공사의 입찰에 참여하고자 입찰서 작성할 수 있는 공고 목록을 확인 하는화면이다.(현재 입찰 진행 목록)</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0200.gif" alt="" />

                    <p>업무설명</p>
                    <span>입찰서를 작성 위한 입찰공고는 마감일시가 최근 일자 순으로 조회된다.<br />입찰서를 작성 하는 건을 더블클릭하여 제출 화면이동 하여 입찰서를 작성한다.<br />입찰 건 중에 참가 신청서를 제출한 건인 경우에은 적격 처리 이후에 작성이 가능한다.</span>

                    <p>주요항목 설명</p>
                    <span>1. 조회 조건에 해당하는 정보를 출력 할 수 있다.<br />2. 선택한 정보를 더블클릭 하면 입찰서 상세 정보 화면으로 이동하여 확인 할 수 있다.</span>

                    <p>참고사항</p>
                    <span><strong class="bullet_02">입찰서는 입찰 건 마다 필수적으로 제출하는 항목으로 제출한 입찰서의 입찰 금액으로 적격여부를 판단 할 수 있습니다.</strong></span>
                    <span><strong class="bullet_02">입찰서 작성 여부를 사전에 판단 하여 제출 업체인 경우에는 제출 한 상세화면으로 이동한다.</strong></span><br /><br />

                    <span><strong class="number">6</strong> 입찰서 작성</span>
 					<p>개요</p>
                    <span>한국토지주택공사의 입찰에 참여하고자 입찰서를 작성할 수 있습니다.</span>
                    <img class="b_n" src="${resourcePrefix}/images/07service/img0201.gif" alt="" />

                    <p>업무설명</p>
                    <span>입찰에 참여하기 위해서는 반드시 제출해야 하는 입찰서 작성 화면이다.<br />입찰서 작성화면에서는 입찰금액 과 예정가격 선택을 해야 한다.<br />공동수급협정서를 맺는 건이라면, 대표업체에 한해서 제출 할 수 있습니다.<br />제출 후에는 입찰참가신청서의 적격여부에 따라 입찰서 제출에 제한을 받을 수 있습니다.</span>

                    <p>주요항목 설명</p>
                    <span>1. 입찰서의 금액정보의 입력 항목을 입력 한다. 한글 금액은 자동작성 된다.<br />2. 전자조달이용 업체는 2개의추첨번호를 선택 한다.(필수항목)<br />3. 입찰서에 필요한 정보를 모두 입력후에 제출한다.</span>

                    <p>참고사항</p>
                    <span><strong class="bullet_02">입찰서는 반드시 제출 해야 한다.</strong></span>
                    <span><strong class="bullet_02">입찰금액 입력 시 자동으로 한글 금액, 입찰보증금액이 입력된다.</strong></span>
                    <span><strong class="bullet_02">선택한 추첨번호는 개찰에 예정가격 선정에 필요한 데이터가 된다.</strong></span>
              </div>

            </div>
            
            
		</div><!-- contents_box -->
	
	</div><!-- content -->
	
	</div><!-- wrap -->
	
	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />			
	<!--[Copyright end]-->

</div><!-- index -->

</body>
</html>