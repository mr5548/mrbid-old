<%
 /**
  * @File Name : repair.jsp
  * @Description : 부가서비스_하자보수책임기간표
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
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;부가서비스&nbsp;&nbsp;>&nbsp;&nbsp;하자보수</p>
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

			<!-- <div class="Sub_body015 fr">부가서비스 &gt; 하자보수책임기간표</div>
				<div class="clear"></div> -->
			
			<%-- <!--[menu navi]-->
				<jsp:include url="/WEB-INF/jsp/include/frontNavi.jsp">
					<jsp:param name="menuid" value="${menuid}"/>
				</jsp:include>			
			<!--[menu navi end]--> --%>

				<!--[Content]-->
				<!-- <div class="txt_pad4"> -->
				<div class="content_box add_cont">

					<!-- <div class="content_ico_div5">하자보수</div>

					<div class="div_margin13 contentbox_div05_02">공종별 하자담보책임기간</div> -->
					 <div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">하자보수</p>
		                    <p>공종별 하자담보책임기간</p>
		                </div>
		            </div>

					<%-- <div class="contentbox_div06 div_margin11">
						<div class="file fb fl" style="margin-top:3px;"><strong>[별표 4]</strong> 개정 2007.12.28</div>
						<div class="fr">
							<a href="/common/download.do?filePath=/upload/addition/건설산업기본법시행령[별표4].HWP&fileName=건설산업기본법시행령[별표4].HWP"><img src="${resourcePrefix}/images/common/mr_btn_download.gif" align="absmiddle" alt="건설산업기본법시행령[별표4]" /></a>
						</div>
						<div class="clear"></div>
					</div> --%>
					<div class="down_box">
		            	<!-- <p>[별표 4] 개정 2007.12.28</p> <a href="/common/download.do?filePath=/upload/addition/건설산업기본법시행령[별표4].HWP&fileName=건설산업기본법시행령[별표4].HWP"><span>다운받기</span></a> -->
		            	<p>[별표 4] 개정 2021.08.03</p> <a href="/common/download.do?filePath=/upload/addition/건설공사의_종류별_하자담보책임기간(제30조관련)(건설산업기본법 시행령)[별표4].HWP&fileName=[별표_4]_건설공사의_종류별_하자담보책임기간(제30조관련).HWP"><span>다운받기</span></a>
		            </div>

					<!-- <div class="txt_pad4 txt_c"><strong>건설공사의 종류별 하자담보책임기간</strong> (제30조관련)</div>
					<div class="txt_pad4 div_margin11"> -->
					<div class="add_box">
		               	<div class="add_area area_2">
		                    <p class="s_tit">건설공사의 종류별 하자담보책임기간(제30조관련)</p>
						<table width="100%" class="table08 tb_08">

							<colgroup>
								<col style="width:25%;"/>
								<col style="width:auto;"/>
								<col style="width:10%;"/>
							</colgroup>

							<thead>
								<tr>
									<th scope="col">공사별</th>
									<th scope="col">세부공종별</th>
									<th scope="col">책임기간</th>
								</tr>
							</thead>

							<!-- <tbody>
								<tr>
									<td class="txt_l">1. 교량</td>
									<td class="txt_l" valign="top">
										① 기둥사이의 거리가 50m 이상이거나 길이가 500m 이상인 교량의 철근콘크리트 또는 철골구조부<br />
										② 길이가 500m 미만인 교량의 철근콘크리트 또는 철골구조부<br />
										③ 교량 중 ①ㆍ② 외의 공종(교면포장ㆍ이음부ㆍ난간시설 등)
									</td>
									<td class="txt_r" valign="top">
										10년<br /><br />
										7년<br />
										2년
									</td>
								</tr>
								<tr>
									<td class="txt_l">2. 터널</td>
									<td class="txt_l" valign="top">
										① 터널(지하철을 포함한다)의 철근콘크리트 또는 철골구조부<br />
										② 터널 중 ① 외의 공종
									</td>
									<td class="txt_r" valign="top">
										10년<br />
										5년
									</td>
								</tr>
								<tr>
									<td class="txt_l">3. 철도</td>
									<td class="txt_l" valign="top">
										① 교량ㆍ터널을 제외한 철도시설 중 철근콘크리트 또는 철골구조<br />
										② ① 외의 시설
									</td>
									<td class="txt_r" valign="top">
										7년<br />
										5년
									</td>
								</tr>
								<tr>
									<td class="txt_l">4. 공항ㆍ삭도</td>
									<td class="txt_l" valign="top">
										① 철근콘크리트ㆍ철골구조부<br />
										② ① 외의 시설
									</td>
									<td class="txt_r" valign="top">
										7년<br />
										5년
									</td>
								</tr>
								<tr>
									<td class="txt_l">5. 항만ㆍ사방간척</td>
									<td class="txt_l" valign="top">
										① 철근콘크리트ㆍ철골구조부<br />
										② ① 외의 시설
									</td>
									<td class="txt_r" valign="top">
										7년<br />
										5년
									</td>
								</tr>
								<tr>
									<td class="txt_l">6. 도로</td>
									<td class="txt_l" valign="top">
										① 콘크리트 포장 도로(암거 및 측구를 포함한다)<br />
										② 아스팔트 포장 도로(암거 및 측구를 포함한다)
									</td>
									<td class="txt_r" valign="top">
										3년<br />
										2년
									</td>
								</tr>
								<tr>
									<td class="txt_l">7. 댐</td>
									<td class="txt_l" valign="top">
										① 본체 및 여수로 부분<br />
										② ① 외의 시설
									</td>
									<td class="txt_r" valign="top">
										10년<br />
										5년
									</td>
								</tr>
								<tr>
									<td class="txt_l">8. 상ㆍ하수도</td>
									<td class="txt_l" valign="top">
										① 철근콘크리트ㆍ철골구조부<br />
										② 관로 매설ㆍ기기설치
									</td>
									<td class="txt_r" valign="top">
										7년<br />
										3년
									</td>
								</tr>
								<tr>
									<td class="txt_l">9. 관계수로ㆍ매립</td>
									<td class="txt_l" valign="top"></td>
									<td class="txt_r" valign="top">3년</td>
								</tr>
								<tr>
									<td class="txt_l">10. 부지정지</td>
									<td class="txt_l" valign="top"></td>
									<td class="txt_r" valign="top">2년</td>
								</tr>
								<tr>
									<td class="txt_l">11. 조경</td>
									<td class="txt_l" valign="top">조경시설물 및 조경식재</td>
									<td class="txt_r" valign="top">2년</td>
								</tr>
								<tr>
									<td class="txt_l">12. 발전ㆍ가스 및 산업설비</td>
									<td class="txt_l" valign="top">
										①철근콘크리트ㆍ철골구조부<br />
										②압력이 1제곱센티미터당 10킬로그램 이상인 고압가스의 관로(부대기기를 포함한다)설치공사<br />
										③ ①ㆍ② 외의 시설
									</td>
									<td class="txt_r" valign="top">
										7년<br />
										5년<br /><br />
										3년
									</td>
								</tr>
								<tr>
									<td class="txt_l">13. 기타 토목공사</td>
									<td class="txt_l" valign="top"></td>
									<td class="txt_r" valign="top">1년</td>
								</tr>
								<tr>
									<td class="txt_l">14. 건축</td>
									<td class="txt_l" valign="top">
										① 대형공공성 건축물(공동주택ㆍ종합병원ㆍ관광숙박시설ㆍ관람집회시설ㆍ대규모소매점과 16층 이상 기타 용도의 건축물)의 기둥 및 내력벽<br />
										② 대형공공성 건축물 중 기둥 및 내력벽 외의 구조상 주요부분과 ① 외의 건축물 중 구조상 주요부분<br />
										③ 건축물 중 ①ㆍ②와 제15호의 전문공사를 제외한 기타부분
									</td>
									<td class="txt_r" valign="top">
										10년<br /><br />
										5년<br /><br />
										1년
									</td>
								</tr>
								<tr>
									<td class="txt_l">15. 전문공사</td>
									<td class="txt_l" valign="top">
										① 실내의장<br />
										② 토공	<br />
										③ 미장ㆍ타일<br />
										④ 방수	<br />
										⑤ 도장<br />
										⑥ 석공사ㆍ조적<br />
										⑦ 창호설치<br />
										⑧ 지붕	<br />
										⑨ 판금	<br />
										⑩ 철물(제1호 내지 제14호에 해당하는 철골을 제외한다)<br />
										⑪ 철근콘크리트(제1호부터 제14호까지의 규정에 해당하는 철근콘크리트는 제외한다) 및 콘크리트 포장<br />
										⑫ 급배수ㆍ공동구ㆍ지하저수조ㆍ냉난방ㆍ환기ㆍ공기조화ㆍ자동제어ㆍ가스ㆍ배연설비<br />
										⑬ 승강기 및 인양기기 설비<br />
										⑭ 보일러 설치<br />
										⑮ ⑫ㆍ⑭ 외의 건물내 설비<br />
										16. 아스팔트 포장<br />
										17. 보링<br />
										18. 건축물조립(건축물의 기둥 및 내력벽의 조립을 제외하며, 이는 제14호에 따른다)<br />
										19. 온실설치
									</td>
									<td class="txt_r" valign="top">
										1년<br />
										2년<br />
										1년<br />
										3년 <br />
										1년<br />
										2년<br />
										1년<br />
										3년<br />
										1년<br />
										2년<br />
										3년<br /><br />
										2년<br /><br />
										3년<br />
										1년<br />
										1년<br />
										2년<br />
										1년<br />
										1년<br /><br />
										2년
									</td>
								</tr>
							</tbody> -->
							<tbody>
	                        	<tr>
	                            	<td class="txt_l">1. 교량</td>
	                                <td class="txt_l">1. 기둥사이의 거리가 50m 이상이거나 길이가 500m 이상인 교량의 철근콘크리트 또는 철골구조부<br />2. 길이가 500m 미만인 교량의 철근콘크리트 또는 철골구조부<br />3. 교량 중 1·2 외의 공종(교면포장·이음부·난간시설 등)</td>
	                                <td>10년<br />7년<br />2년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">2. 터널</td>
	                                <td class="txt_l">1. 터널(지하철을 포함한다)의 철근콘크리트 또는 철골구조부<br />2. 터널 중 1외의 공종</td>
	                                <td>10년<br />5년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">3. 철도</td>
	                                <td class="txt_l">1. 교량·터널을 제외한 철도시설 중 철근콘크리트 또는 철골구조<br />2. 1외의 시설</td>
	                                <td>7년<br />5년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">4. 공항·삭도</td>
	                                <td class="txt_l">1. 철근콘크리트·철골구조부<br />2. 1외의 시설</td>
	                                <td>7년<br />5년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">5. 항만·사방간척</td>
	                                <td class="txt_l">1. 철근콘크리트·철골구조부<br />2. 1외의 시설</td>
	                                <td>7년<br />5년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">6. 도로</td>
	                                <td class="txt_l">1. 콘크리트 포장 도로(암거 및 측구를 포함한다)<br />2. 아스팔트 포장 도로(암거 및 측구를 포함한다)</td>
	                                <td>3년<br />2년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">7. 댐</td>
	                                <td class="txt_l">1. 본체 및 여수로 부분<br />2. 1외의 시설</td>
	                                <td>10년<br />5년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">8. 상·하수도</td>
	                                <td class="txt_l">1. 철근콘크리트·철골구조부<br />2. 관로 매설·기기설치</td>
	                                <td>7년<br />3년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">9. 관계수로·매립</td>
	                                <td class="txt_l">&nbsp;</td>
	                                <td>3년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">10. 부지정지</td>
	                                <td class="txt_l">&nbsp;</td>
	                                <td>2년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">11. 조경</td>
	                                <td class="txt_l">조경시설물 및 조경식재</td>
	                                <td>2년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">12. 발전·가스 및 산업설비</td>
	                                <td class="txt_l">1. 철근콘크리트·철골구조부<br />2. 압력이 1제곱센티미터당 10킬로그램 이상인 고압가스의 관로(부대기기를 포함한다)설치공사<br />3. 1·2 외의 시설</td>
	                                <td>7년<br />5년<br />3년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">13. 기타 토목공사</td>
	                                <td class="txt_l">&nbsp;</td>
	                                <td>1년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">14. 건축</td>
	                                <td class="txt_l">1. 대형공공성 건축물(공동주택·종합병원·관광숙박시설·관람집회시설·대규모소매점과 16층 이상 기타 용도의 건축물)의 기둥 및 내력벽 2. 대형공공성 건축물 중 기둥 및 내력벽 외의 구조상<br />주요부분과 1. 외의 건축물 중 구조상 주요부분<br />3. 건축물 중 1·2와 제15호의 전문공사를 제외한 기타부분</td>
	                                <td>10년<br />5년<br />1년</td>
	                            </tr>
	                        	<tr>
	                            	<td class="txt_l">15. 전문공사</td>
	                                <td class="txt_l">1. 실내의장<br />2. 토공<br />3. 미장·타일<br />4. 방수<br />5. 도장<br />6. 석공사·조적<br />7. 창호설치<br />8. 지붕<br />9. 판금<br />10. 철물(제1호 내지 제14호에 해당하는 철골을 제외한다)<br />11. 철근콘크리트(제1호부터 제14호까지의 규정에 해당하는 철근콘크리트는 제외한다) 및 콘크리트 포장<br />12. 급배수·공동구·지하저수조·냉난방·환기·공기조화·자동제어·가스·배연설비<br />13. 승강기 및 인양기기 설비<br />14. 보일러 설치<br />15. 12·14 외의 건물내 설비<br />16. 아스팔트 포장<br />17. 보링<br />18.건축물조립(건축물의 기둥 및 내력벽의 조립을 제외하며, 이는 제14호에 따른다)<br />19. 온실설치</td>
	                                <td>1년<br />2년<br />1년<br />3년<br />1년<br />2년<br />1년<br />3년<br />1년<br />2년<br />3년<br />2년<br />3년<br />1년<br />1년<br />2년<br />1년<br />1년<br />2년</td>
	                            </tr>
	                        </tbody>

						</table>
						<span><strong>※비고 :</strong> 위 표 중 2 이상의 공종이 복합된 공사의 하자담보책임기간은 하자책임을 구분할 수 없는 경우를 제외하고는 각각의 세부 공종별 하자담보책임기간으로 한다.</span>
					</div>

					<!-- <div class="txt_pad4 div_margin11" style="line-height:18px;">
						<strong>비고:</strong> 위 표 중 2 이상의 공종이 복합된 공사의 하자담보책임기간은 하자책임을 구분할 수 없는 경우를 제외하고는 각각의 세부 공종별 하자담보책임기간으로 한다.
					</div> -->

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