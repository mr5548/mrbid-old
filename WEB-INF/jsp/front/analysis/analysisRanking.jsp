<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontHead.jsp" />
</head>
<body>

<div class="Layout02">

	<!--[Top]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontTop.jsp" />
	<!--[Top End]-->
	
		<div style="margin-bottom:10px;">
			<table width="100%">

				<tbody>
					<tr>
						<td width="180"><img src="${resourcePrefix}/images/05mranalysis/mr_title_analysis01.gif" alt="미래분석실" /></td>
						<td class="Sub_body013" align="right">

							<div class="Sub_body015 fr">
								미래분석실
							</div>
							<div class="clear"></div>


						</td>
						<td class="Sub_body014"></td>
					</tr>
				</tbody>

			</table>
		</div>

		<div>
			<table width="100%">

				<tbody>
					<tr>
						<td class="Sub_body04"></td>
						<td class="Sub_body06"></td>
						<td class="Sub_body05"></td>
					</tr>
					<tr>
						<td class="Sub_body010"></td>
						<td class="Sub_body012" valign="top">

							<!-- 탭영역 -->
							<jsp:include page="./include/analysisTypeTab.jsp" >
								<jsp:param name="tabType" value="ranking" />
							</jsp:include>

							<!--[검색옵션]-->
							<div class="contentbox_div">
								<table width="100%" class="table03">
									<caption>
										검색옵션
									</caption>

									<tbody>
										<tr>
											<td class="tds" width="10%" rowspan="3">검색옵션</td>
											<td>
												<span class="fb">발주처</span>
												<input name="" type="text">
												<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_baljusearch.gif" align="absmiddle" alt="발주처찾기" /></a>
											</td>
											<td>
												<select name="">
													<option selected>공사입찰</option>
												</select>
											</td>
											<td class="bod_r">
												<select name="">
													<option selected>업종선택</option>
												</select>
											</td>
										</tr>
										<tr>
											<td>
												<input name="" type="text"> 이상
												 ~ 
												<input name="" type="text"> 미만
											</td>
											<td>
												<select name="">
													<option selected>관내</option>
												</select>

												<select name="">
													<option selected>전체</option>
												</select>
											</td>
											<td class="bod_r">
												<select name="">
													<option selected>최근결과 10건</option>
												</select>
											</td>
										</tr>
										<tr>
											<td class="bod_r" colspan="3">
												<span class="div_margin2">
													<input name="" type="text">
													<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a>
												</span>

												<span class="div_margin2">
													<input name="" type="text">
													<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_cal_s.gif" align="absmiddle" alt="달력" /></a>
												</span>

												<span class="div_margin2">
													<select name="">
														<option selected>1개월</option>
													</select>
												</span>

												<span class="div_margin2">
													<select name="">
														<option selected>개찰일 기준</option>
													</select>
												</span>
											</td>
										</tr>
									</tbody>

								</table>

								<div class="fl txt_pad4">
									<span class="fb">경쟁사</span>
									<input name="" type="text">
									<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_competitor_search.gif" align="absmiddle" alt="경쟁사 찾기" /></a>
								</div>

								<div class="fr txt_pad4">
									<span>출력된 갯수: 10건</span>
									<input name="" type="text">
									 ~ 
									<input name="" type="text">
									<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_research.gif" align="absmiddle" alt="결과내 제검색" /></a>
									<a href="#"><img src="${resourcePrefix}/images/common/mr_btn_search2.gif" align="absmiddle" alt="검색" /></a>
								</div>
								<div class="clear"></div>
							</div>
							<!--[검색옵션 end]-->

							<!--[검색 코멘트]-->
							<div class="contentbox_div02">
								<div class="contentbox_div02_1">
									1순위 업체를 기준으로 조건을 검색해주세요.
								</div>
							</div>
							<!--[검색 코멘트 end]-->

						</td>
						<td class="Sub_body011"></td>
					</tr>
					<tr>
						<td class="Sub_body07"></td>
						<td class="Sub_body09"></td>
						<td class="Sub_body08"></td>
					</tr>
				</tbody>

			</table>
		</div>

	<!--[Content]-->
	<div class="Middle">

	</div>
	<!--[Content End]-->

	<!--[Copyright]-->
	<jsp:include page="/WEB-INF/jsp/common/layout/includeFrontFooter.jsp" />
	<!--[Copyright end]-->

</div>

<!-- Script Defined -->
<jsp:include page="/WEB-INF/jsp/common/layout/includeScript.jsp" />

<script type="text/javascript">
$(document).ready(function() {
	
	$('.btn_go_search').bind('click', function(e) {
		goResult();
	});
	
});

function goResult(url) {
	
	var actionurl = url || '/analysis/result/basic.do';
	
	
}
</script>

</body>
</html>