<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div id="index" class="Layout02">
	<div id="wrap">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTopNew.jsp" />
	<!--[Top End]-->

	<!--[Content]-->
	<div id="content" class="Middle">


		<%-- <div style="margin-bottom:10px;">
			<table width="100%">

				<tbody>
					<tr>
						<td width="180"><img src="${resourcePrefix}/images/03custominfo/mr_title_custominfo01.gif" alt="맞춤정보" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">
								맞춤정보
							</div>
							<div class="clear"></div>


						</td>
						<td class="Sub_body014"></td>
					</tr>
				</tbody>

			</table>
		</div> --%>
		
		<!-- 18.05 만듬 -->
		<div class="sub_visual">
        	<div>
                <p class="tit">맞춤정보</p>
        	</div>
            <p class="left_bg"></p>
        	<p class="right_bg"></p>
        </div> <!-- //sub_visual -->

		<div class="navi">
        	<div class="navi_box">
            	<p>Home&nbsp;&nbsp;>&nbsp;&nbsp;맞춤정보</p>
            </div>
		</div>
		
		<div class="content_box">
			<table width="100%">

				<tbody>
					<!-- <tr>
						<td class="Sub_body04"></td>
						<td class="Sub_body06"></td>
						<td class="Sub_body05"></td>
					</tr> -->
					<tr>
						<!-- <td class="Sub_body010"></td> -->
						<td class="Sub_body012" valign="top">

							<!-- 탭영역 -->
							<jsp:include page="./include/customBidTab.jsp" >
								<jsp:param name="tabType" value="config" />
							</jsp:include>
							
							<div class="fl content_ico_div5 search_bullet">공사</div>

							<form name="myInfoForm" id="myInfoForm" method="post" action="/custom/config/register.do">
								<div class="fr tb_right">
									<webcmm:combo items="${configTypeList }" type="select" name="configType" id="configType" selected="${paramMap.configType }" />
								</div>
								<!-- <div class="fr txt_pad3 div_margin2"> -->
								<div class="fr txt_pad3 mr_10">
									- <span class="red">7</span>종목까지 선택가능
								</div>
								<div class="clear"></div>
	
								<div id="configContainer" style="min-height:498px;">


								
								</div>
							</form>

							<div class="txt_c">
								<%-- <a href="#" class="btn_myinfo_register"><img src="${resourcePrefix}/images/common/mr_btn_custom_ok.gif" alt="환경설정 완료" /></a> --%>
								<a href="#" class="btn_myinfo_register btn_set"><img src="${resourcePrefix}/images/common/mr_btn_custom_ok.gif" alt="환경설정 완료" /></a>
							</div>


						</td>
						<!-- <td class="Sub_body011"></td> -->
					</tr>
					<!-- <tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr> -->
				</tbody>

			</table>
		</div>
	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooterNew.jsp" />
	<!--[Copyright end]-->
	
	</div> <!-- //warp -->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	// 등록 버튼 바인딩
	$('.btn_myinfo_register').bind('click', function(e) {
		e.preventDefault();
		
		$('.input_price').each(function() {
			var value = ASM.util.replaceAll($(this).val(), ',', '');

			$(this).val(value);
		});
		
		
		ASM.ajax.post('/custom/config/register.json', {
			formSelector : '#myInfoForm',
			before : function() {
				return confirm('저장 하시겠습니까?');
			},
			success : function(data) {
				console.log(data);
			}
		});
		
	});
	
	// 환경 설정 변경 바인딩
	$('#configType').bind('change', function(e) {
		
		var configType = $(this).val();
		
		ASM.ajax.post('/custom/config/myinfo.do', {
			data : {
				configType : configType
			},
			success : function(html) {
				$('#configContainer').html(html);
			}
		});
		
	});
	
	// 초기 데이터 설정

	ASM.ajax.post('/custom/config/myinfo.do', {
		data : {
			configType : 1
		},
		success : function(html) {
			$('#configContainer').html(html);
		}
	});
 
});
</script>

</body>
</html>