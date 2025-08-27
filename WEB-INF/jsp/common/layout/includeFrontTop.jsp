<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>
<c:set var="serverIp" value="${pageContext.request.serverName}:${pageContext.request.serverPort}"/>
<c:set var="viewMenuSeq" value="1"/> 
<c:if test="${'192.168.0.87:81' eq serverIp or 'www.bidcontrol.co.kr:80' eq serverIp}">
<c:set var="viewMenuSeq" value="4"/> 
</c:if>
	<div class="Header">

		<div class="top_link">
			<div class="left"></div>
			<div class="logo_n">
				<a href="/"><img src="${resourcePrefix}/images/common/mr_logo.gif" alt="(주)미래입찰연구소" /></a>
			</div>

			<div class="top_link_div">
				<div class="vip"><a href="#" <%-- class="vip_check" --%>><img src="${resourcePrefix}/images/vip/btn_vip.png" alt="vip" /></a></div>
				<div class="top_linkbox_n"><a href="/"><img src="${resourcePrefix}/images/common/mr_btn_top01.gif" alt="홈" /></a></div>
				<c:choose>
					<c:when test="${isFrontLogin }">
						<div class="top_linkbox_n"><a href="/logout.do"><img src="${resourcePrefix}/images/common/mr_btn_top02_1.gif" alt="로그아웃" /></a></div>
					</c:when>
					<c:otherwise>
						<div class="top_linkbox_n"><a href="/login.do"><img src="${resourcePrefix}/images/common/mr_btn_top02.gif" alt="로그인" /></a></div>
						<div class="top_linkbox_n"><a href="/join/intro.do"><img src="${resourcePrefix}/images/common/mr_btn_top03.gif" alt="회원가입" /></a></div>
					</c:otherwise>
				</c:choose>
				
				<div class="top_linkbox_n"><a href="#" class="btn_bookmark" ><img src="${resourcePrefix}/images/common/mr_btn_top04.gif" alt="즐겨찾기" /></a></div>
				<div class="top_linkbox_n"><a href="http://ezh.kr/mr5548/" target="_blank"><img src="${resourcePrefix}/images/common/mr_btn_top05.gif" alt="PC 원격접속" /></a></div>
			</div>

			<div class="right clear"></div>
		</div>
		
		<div class="top_menu">
			<div class="left"></div>
			<div class="top_menu_div">

				<!--[Top Navi]-->
				<div class="navi_div">
					<ul id="navi">
					<c:if test="${!empty gnbList }">
						<c:forEach var="gnb" items="${gnbList }" varStatus="gnbStatus" >
							<c:if test="${gnb.serverSeq eq 0 or gnb.serverSeq eq viewMenuSeq}">
							<li>
								<a href="${gnb.url }" <c:if test="${webcmm:isAccess(menuNavi, gnb.menuSeq) }">id="present"</c:if>><img src="${resourcePrefix}/images/common/mr_navi_0${gnbStatus.count }.png" alt="${gnb.name }"></a>
								<c:if test="${!empty gnb.childs }">
									<div class="navi-column" id="menu_control_1" style="display:none;">
										<c:set var="childs" value="0"/>
		                            	<c:forEach var="gnb2depth" items="${gnb.childs }" varStatus="gnb2depthStatus">
				                            <c:if test="${gnb2depth.serverSeq eq 0 or gnb2depth.serverSeq eq viewMenuSeq}">
				                            <c:set var="childs" value="${childs+1}"/>
				                            </c:if>
				                        </c:forEach>
				                        
										<c:forEach var="gnb2depth" items="${gnb.childs }" varStatus="gnb2depthStatus">
											<c:if test="${gnb2depth.serverSeq eq 0 or gnb2depth.serverSeq eq viewMenuSeq}">
											<span><a href="${gnb2depth.url }">${gnb2depth.name }</a></span>
											<c:if test="${childs > gnb2depthStatus.count or gnb2depthStatus.count == 5}">
												<span>l</span>
											</c:if>
											</c:if>
										</c:forEach>
									</div>
								</c:if>
							</li>
							</c:if>
						</c:forEach>
					</c:if>
					<%--
						<li>
							<a href="#"><img src="${resourcePrefix}/images/common/mr_navi_04.png" alt="나의입찰실" onMouseOut="hide();" onmouseover="javascript:show('1');"></a>
							<div class="navi-column" id="menu_control_1" style="display:none" onMouseOut="hide();" onmouseover="show('1');">
								<span class="sub_mem01"><a href="#">투찰실</a></span>
								<span>l</span>
								<span><a href="#">내입찰결과</a></span>
							</div>
						</li>
				 --%>
					</ul>

				</div>
				<!--[Top Navi End]-->

			</div>
			<div class="right"></div>
		</div>

	</div>
	
<script type="text/javascript">
$(document).ready(function() {
	
	// 마우스 오버시 이벤트
	$('#navi li').mouseenter(function() {
		$(this).find('.navi-column').show();
	});
	
	// 마우스 리브시 이벤트
	$('#navi li').mouseleave(function () {
		$(this).find('.navi-column').hide();
	});
	
	// 서브 메뉴 위치 조정
	$('.navi-column').each(function() {
		
		var $parent = $(this).prev();
		var left = $parent.position().left;
		
		// 첫번째 서브 메뉴에 margin값 설정
		$(this).find('span:first').css({
			'margin-left' : left
		});

		// 만약 영역이 20px 보다 커지면 margin값 초기화
		if ($(this).height() > 20) {
			$(this).find('span:first').css({
				'margin-left' : 0
			});
		}
	});
	
	// 즐겨찾기 버튼 바인딩
	$('.btn_bookmark').bind('click', function(e) {
		e.preventDefault();
		
		ASM.bookmark(ASM.getProtocolDomainPort(), '▩ 미래입찰연구소 ▩');
	});
	
	// 마우스 리브시 이벤트
	$('.vip_check').bind('click', function(e) {
		e.preventDefault();
		// ajax 전송
		ASM.ajax.post('/vip/check.json', {
			enableMessage : false,
			data : {
				mpNum : '${frontUser.mpNum}'
			},
			success : function(data, processResult) {
				location.href="/vip/vipMain.do?searchEx=N";
			},
			fail : function(data, processResult) {
				alert("VIP전용 유료서비스 입니다.");
				if("${pointInfo.tmi_point}">=3000){
					if(confirm("유료신청 하시겠습니까? 1일 포인트 1,000P 차감됩니다.")){
						vipPoint();
					}
				}
				
			}
		});
	});

});

//vip 유료 결제 처리
function vipPoint(){
	ASM.ajax.post('/point/vipInsert.json', {
		enableMessage : false,
		data : {
			lid : '${frontUser.mpId}',
			tpl_point_send1 : '1000'
		},
		success : function(data, processResult) {
			alert(processResult.message);
			location.href="/vip/vipMain.do?searchEx=N";
		},
		fail : function(data, processResult) {
			alert(processResult.message);
			return;
		}
	});
	
}
</script>