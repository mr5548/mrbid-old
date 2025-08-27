<%
 /**
  * @File Name : participate_02.jsp
  * @Description : 부가서비스_입찰참가방법_전자수의시담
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

<c:set var="menuid" value="007009" />

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>

<body>


<div id="index" class="Layout01">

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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;입찰참가방법</p>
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
			<!-- <div class="fl Sub_body_cont">

			<div class="Sub_body015 fr">부가서비스 &gt; 입찰참가방법 &gt; 전자수의시담</div>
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
					<div class="tabs03 new_tab tab_03 div_margin11">
						<ul>
							<li><a href="/front/addition/participate_01.do"><span>공동수급협정</span></a></li>
							<li class="current"><a class="center" href="/front/addition/participate_02.do"><span>전자수의시담</span></a></li>
							<li><a href="/front/addition/participate_03.do"><span>지문입찰</span></a></li>
						</ul>
					</div>
					<div class="clear"></div>
					<!--[Tab end]-->

					<!--[Txt]-->
					<%-- <div class="div_margin9">

						<div class="content_ico_div5">
							전자수의시담 사용방법 안내
						</div>
						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>1. 전자수의시담 전체 업무 흐름</strong>
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 공고등록(나라장터-집행관)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 입찰방법 : 전자시담
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 시담대상업체 선정
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 나머진 전자입찰과 동일
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 아래 공고등록 설명 참조

							<br /><br />

							&nbsp;&nbsp;&nbsp;&nbsp;2) 투찰(나라장터-조달업체)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고등록시 입력한 시담대상업체만 투찰가능함
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 나머진 전자입찰과 동일
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 아래 투찰 설명 참조

							<br /><br />

							&nbsp;&nbsp;&nbsp;&nbsp;3) 투찰(나라장터-집행관)
							<br />

							<br /><br />

							&nbsp;&nbsp;&nbsp;&nbsp;4) 개찰(나라장터-집행관)
							<br />

							<br /><br />

							&nbsp;&nbsp;&nbsp;&nbsp;5) 최종낙찰자선정(나라장터-집행관)
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 전자입찰과 동일

						</div>

						<br /><br />

						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>2. 공고등록(집행관)</strong>
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img012.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;입찰공고관리&gt;입찰공고입력</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 입찰공고서 입력 화면의 계약 및 입찰방식 부분에서 입찰방식을 <strong>전자시담</strong>을 선택한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 시담대상업체에서 찾기버튼을 클릭하여 조달업체를 선택한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 시담공개여부를 공고에 맞게 선택한다.
						</div>

						<br /><br />

						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>3. 투찰(조달업체)</strong>
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img013.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 조달업체업무&gt;물품/시설/용역&gt;투찰관리&gt;수의시담조회</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 시담대상업체로 지정된 업체만 투찰 가능하다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 입찰서개시일시 이전이면 '시담이전', 입찰서개시일시 이후는 '수의시담', 버튼이 생성됩니다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 수의시담 버튼을 클릭하면 수의시담진행 화면이 나타남

							<br /><br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img014.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 조달업체업무&gt;물품/시설/용역&gt;투찰관리>수의시담조회&gt;수의시담</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 투찰금액 항목에 금액을 입력하고 '입찰서제출'버튼을 클릭한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 최종 제출한 금액 이상을 제출할 수 없다.
						</div>

						<br /><br />

						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>4. 투찰(집행관)</strong>
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img015.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;입찰집행&gt;수의시담&gt;수의시담 대상리스트</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 수의시담을 진행할 해당 공고건 리스트들이 검색된다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 협상에 의한 계약 수의시담의 경우 '협상에 의한 계약' 체크박스를 선택하고 조회한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고명을 클릭하면 공고내용에 대한 상세조회가 가능하다
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 수의시담을 진행할 경우에는 입찰공고번호를 클릭한다.

							<br /><br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img016.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;입찰집행&gt;수의시담&gt;수의시담 대상리스트&gt;수의시담</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 업체가 제출한 투찰금액을 확인할 수 있다.
						</div>

						<br /><br />

						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>5. 개찰(집행관)</strong>
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img017.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;개찰관리&gt;수의시담개찰&gt;수의시담 개찰 리스트</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 수의시담 개찰 진행할 리스트들이 보여진다
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 공고명을 클릭하면 공고내용에 대한 상세조회가 가능하다
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 개찰을 진행하기 위해서는 입찰공고번호를 클릭한다.

							<br /><br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img018.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;개찰관리&gt;수의시담개찰&gt;수의시담 개찰 리스트&gt;금액조회</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 업체별, 금액별로 검색하고 싶은 경우에는 위의 '업체별','금액별' 버튼을 클릭한다.
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 개찰이 정상적으로 진행된 경우는 개찰완료 버튼을 클릭한다.

							<br /><br /><br /><br />
							<img src="${resourcePrefix}/images/07service/img019.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;개찰관리&gt;수의시담개찰&gt;수의시담 개찰 리스트&gt; 금액조회&gt;예정가격입력</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 개찰완료를 진행한 후 예정가격을 입력하고 저장버튼을 누른다.
						</div>

						<br /><br />

						<div class="txt_pad4 div_margin13 div_margin11 txt_hit">
							<strong>6. 최종낙찰자선정(나라장터-집행관)</strong>
							<br /><br />
							<img src="${resourcePrefix}/images/07service/img020.gif" alt="" />

							<br /><br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;1) 메뉴이동
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="blue">- 수요기관업무&gt;물품/시설/용역&gt;개찰관리&gt;최종낙찰자&gt;낙찰자선정 리스트</span>

							<br /><br />
							&nbsp;&nbsp;&nbsp;&nbsp;2) 세부설명
							<br />
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- 해당공고건의 선정버튼을 클릭하여 최종낙찰자를 선정한다.
						</div>

					</div> --%>
					
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">전자수의시담 사용방법 안내</p>
		                    <p>전자수의시담 전체 업무 흐름</p>
		                    <div class="area_3">
		                		<span><strong class="number">1</strong> 공고등록(나라장터-집행관)</span>
		                        <span>- 입찰방법 : 전자시담<br />- 시담대상업체 선정<br />- 나머진 전자입찰과 동일<br />- 아래 공고등록 설명 참조</span><br />
		                		<span><strong class="number">2</strong> 투찰(나라장터-조달업체)</span>
		                        <span>- 공고등록시 입력한 시담대상업체만 투찰가능함<br />- 나머진 전자입찰과 동일<br />- 아래 투찰 설명 참조</span><br />
		                		<span><strong class="number">3</strong> 투찰(나라장터-집행관)</span><br />
		                		<span><strong class="number">4</strong> 개찰(나라장터-집행관)</span><br />
		                		<span><strong class="number">5</strong> 최종낙찰자선정(나라장터-집행관)</span>
		                        <span>- 전자입찰과 동일</span>
							</div>
		                    <p>공고등록(집행관)</p>
		                    <div class="area_3">
		                        <img src="${resourcePrefix}/images/07service/img012.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>입찰공고관리>입찰공고입력</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 입찰공고서 입력 화면의 계약 및 입찰방식 부분에서 입찰방식을 <strong>전자시담</strong>을 선택한다.<br />- 시담대상업체에서 찾기버튼을 클릭하여 조달업체를 선택한다.<br />- 시담공개여부를 공고에 맞게 선택한다.</span>
							</div>
		
		                    <p>투찰(조달업체)</p>
		                    <div class="area_3">
		                        <img src="${resourcePrefix}/images/07service/img013.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 조달업체업무>물품/시설/용역>투찰관리>수의시담조회</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 시담대상업체로 지정된 업체만 투찰 가능하다.<br />- 입찰서개시일시 이전이면 '시담이전', 입찰서개시일시 이후는 '수의시담', 버튼이 생성됩니다.<br />- 수의시담 버튼을 클릭하면 수의시담진행 화면이 나타남</span><br />
		
		                        <img src="${resourcePrefix}/images/07service/img014.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 조달업체업무>물품/시설/용역>투찰관리>수의시담조회>수의시담</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 투찰금액 항목에 금액을 입력하고 '입찰서제출'버튼을 클릭한다.<br />- 최종 제출한 금액 이상을 제출할 수 없다.</span><br />
							</div>
		
		                    <p>투찰(조달업체)</p>
		                    <div class="area_3">
		                        <img src="${resourcePrefix}/images/07service/img015.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>입찰집행>수의시담>수의시담 대상리스트</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 수의시담을 진행할 해당 공고건 리스트들이 검색된다.<br />- 협상에 의한 계약 수의시담의 경우 '협상에 의한 계약' 체크박스를 선택하고 조회한다.<br />- 공고명을 클릭하면 공고내용에 대한 상세조회가 가능하다.<br />- 수의시담을 진행할 경우에는 입찰공고번호를 클릭한다.</span><br />
		
		                        <img src="${resourcePrefix}/07service/img016.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>입찰집행>수의시담>수의시담 대상리스트>수의시담</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 업체가 제출한 투찰금액을 확인할 수 있다.</span><br />
							</div>
		
		                    <p>개찰(집행관)</p>
		                    <div class="area_3">
		                        <img src="${resourcePrefix}/images/07service/img017.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>개찰관리>수의시담개찰>수의시담 개찰 리스트</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 수의시담 개찰 진행할 리스트들이 보여진다.<br />- 공고명을 클릭하면 공고내용에 대한 상세조회가 가능하다.<br />- 개찰을 진행하기 위해서는 입찰공고번호를 클릭한다.</span><br />
		
		                        <img src="${resourcePrefix}/images/07service/img018.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>개찰관리>수의시담개찰>수의시담 개찰 리스트>금액조회</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 업체별, 금액별로 검색하고 싶은 경우에는 위의 '업체별','금액별' 버튼을 클릭한다.<br />- 개찰이 정상적으로 진행된 경우는 개찰완료 버튼을 클릭한다.</span><br />
		
		                        <img src="${resourcePrefix}/images/07service/img019.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>개찰관리>수의시담개찰>수의시담 개찰 리스트> 금액조회>예정가격입력</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 개찰완료를 진행한 후 예정가격을 입력하고 저장버튼을 누른다.</span><br />
							</div>
		
		                    <p>최종낙찰자선정(나라장터-집행관)</p>
		                    <div class="area_3">
		                        <img src="${resourcePrefix}/images/07service/img020.gif" alt="" /><br /><br />
		                		<span><strong class="number">1</strong> 메뉴이동</span>
		                        <span><strong>- 수요기관업무>물품/시설/용역>개찰관리>최종낙찰자>낙찰자선정 리스트</strong></span><br />
		                		<span><strong class="number">2</strong> 세부설명</span>
		                        <span>- 해당공고건의 선정버튼을 클릭하여 최종낙찰자를 선정한다.</span><br />
							</div>
		            </div>
		            
				</div> <!-- //content_box -->
					<!--[Txt end]-->

				</div>
				<!--[Content end]-->
				
			</div>
			<!--[Body end]-->
			<div class="clear"></div>

		<!-- </div>
		<div class="Sub_body02"></div> -->
	</div>
	<!--[Content End]-->


	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->

</div>


</body>
</html>