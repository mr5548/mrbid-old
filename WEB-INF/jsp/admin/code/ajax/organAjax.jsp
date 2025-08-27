<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_organ_detail" class="layer_open" style="width:600px; padding:10px;">

	<div class="open_div">

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
		<form name="layerForm" id="layerForm" method="post">
		<input type="hidden" name="idx"  id="idx" value="${result.idx}" />
		<table class="table06" style="width:100%">
			<tbody>
				<tr>
					<td class="tbg" width="100px;">발주처코드</td>
					<td>
						<c:if test="${empty result}">
						<input type="text" name="organKey" value="${result.organKey }" style="width: 50px;" maxlength="2"/>
						</c:if>
						<c:if test="${not empty result}">
						<input type="hidden" name="organKey" value="${result.organKey }"/>
						${result.organKey }
						</c:if>
					</td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">발주처명</td>
					<td><input type="text" name="organName" value="${result.organName }" style="width: 300px;" maxlength="70"/></td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">발주처 약어</td>
					<td><input type="text" name="shortName" value="${result.shortName }" style="width: 300px;" maxlength="70"/></td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">발주터링크</td>
					<td><input type="text" name="url" value="${result.url }" style="width: 400px;" maxlength="300" /></td>
				</tr>
				<tr>
					<td class="tbg" width="100px;">사정률</td>
					<td>
						<input type="text" name="nStart" value="${result.nStart }" style="width: 50px;" maxlength="5"/>
						~
						<input type="text" name="nEnd" value="${result.nEnd }" style="width: 50px;" maxlength="5"/>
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
		if('${result.idx}' == ''){
			
			callUrl = '/admin/code/organ/insert.json' ;
		}
		else
			callUrl = '/admin/code/organ/update.json' ;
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
					organKey : { required : true},
					organCode : { required : true}
				}
			}	 	
		});
	});

});

</script>