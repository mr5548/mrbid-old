<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_license_detail" class="layer_open" style="width:500px; padding:10px;">

	<div class="open_div">

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
		<form name="layerForm" id="layerForm" method="post">
		<input type="hidden" name="part"  id="part" value="${paramMap.searchPart}" />
		<%-- <input type="hidden" name="category"  id="category" value="${result.category}" /> --%>
		<input type="hidden" name="category_code"  value="${result.grpno}" />
		<input type="hidden" name="number"  id="number" value="${result.number}" />
		<table class="table06" style="width:100%">
			<tbody>
				<tr>
					<td class="tbg" width="100px;">상위그룹명</td>
					<td>
						<select name="grpno" id="grpno">
						<option value="">=상위선택=</option>
						<option value="0" style="color:red">신규등록</option>
						<c:forEach items="${groupList}" var="row">
							<option value="${row.grpno}" <c:if test="${row.category eq result.category}">selected="selected"</c:if>>${row.category}</option>
						</c:forEach>
						</select>
					</td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">(변경)상위그룹명</td>
					<td>
					    <input type="text" name="category" id="category" value="${result.category}" style="width: 300px;" maxlength="30"/>
					</td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">면허명</td>
					<td><input type="text" name="licenseName" value="${result.licenseName }" style="width: 300px;" maxlength="30"/></td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">면허약어</td>
					<td><input type="text" name="shortName" value="${result.shortName }" style="width: 300px;" maxlength="30"/></td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">면허코드</td>
					<td><input type="text" name="code" value="${result.code}" style="width: 100px;" maxlength="30"/></td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">주력여부</td>
					<td>
						<select name="webView" id="webView">
						<option value="N" ${result.webView eq 'N' ? "selected":""}>미표시</option>
						<option value="Y" ${result.webView eq 'Y' ? "selected":""}>표시</option>
						</select>
					</td>
				</tr>
			</tbody>
	
		</table>
		</form>
	<!--[Button]-->
	<div style="margin:auto; padding-top:10px; padding-bottom:10px; widtd:100px; text-align:center;">
		<a href="#" class="btn27 btnGreen27 btn_save"><span>저장</span></a>
		<a href="#" class="btn27 btnGray27 bClose"><span>팝업 닫기</span></a>
	</div>
	<!--[Button end]-->

</div>

<script type="text/javascript">
$(document).ready(function() {
	//저장버튼클릭시 신규화면이동
	$('.btn_save').bind('click', function(e) {
		e.preventDefault();

		var callUrl;
		if('${result.number}' == ''){
			$('#category').val($("#grpno option:selected").text());
			callUrl = '/admin/code/license/insert.json' ;
		}
		else
			callUrl = '/admin/code/license/update.json' ;
		// 변경 요청
		ASM.ajax.post(callUrl, {
			formSelector : '#layerForm',
			before : function() {
				return confirm('저장 하시겠습니까?')	;
			},
			success : function(data, processResult) {
				ASM.reload();
				
			} ,
			validate : {
				rules : {
					grpno : { required : true},
					licenseName : { required : true},
					shortName : { required : true}
				}
			}	 	
		});
	});

});

</script>