<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/layout/includeCommon.jsp" %>

<div id="layer_detail" class="layer_open" style="width:1200px; padding:10px;">

	<div class="open_div">
		<div class="fl open_title">${paramMap.searchCategery} 상세</div>

		<div class="fr open_btn">
			<a href="#" class="bClose"><img src="${resourcePrefix}/images/common/btn_close_s2.gif" alt="닫기" /></a>
		</div>
		<div class="clear"></div>
	</div>
<!--[Table content area]-->
	<form name="layerForm" id="layerForm" action="/admin/member/rivalUpdate.do" method="post">
	<input type="hidden" name="pageIndex" id="pageIndex" value="${search.pageIndex }" />
	<input type="hidden" name="searchLocal1" id="searchLocal1" value="${search.searchLocal1}" />
	<input type="hidden" name="searchLocal2" id="searchLocal2" value="${search.searchLocal2}" />
	<input type="hidden" name="searchSalesManagerIdx" id="searchSalesManagerIdx" value="${search.searchSalesManagerIdx}" />
	<input type="hidden" name="searchLicense" id="searchLicense" value="${search.searchLicense}" />
	<input type="hidden" name="searchType" id="searchType" value="${search.searchType}" />
	<input type="hidden" name="searchKeyword" id="searchKeyword" value="${search.searchKeyword}" />
	<input type="hidden" name="searchCompanyType" id="searchCompanyType" value="${search.searchCompanyType}" />
	<input type="hidden" name="searchStatus" id="searchStatus" value="${search.searchStatus}" />
	<input type="hidden" name="mpNum" id="mpNum" value="${search.mpNum}" />
	<input type="hidden" id="mpIdCheckYn" value="Y" />
	<div class="table_box">
		<%-- 
		<div style="margin-bottom:10px;">
			<table width="100%" class="table06">
				<caption>
					목록
				</caption>

				<tbody>
					<tr>
						<td class="tbg" style="width:90px;">아이디</td>
						<td>
							<input type="text" name="mp_id" id="mpId" value="${result.mpId}"/>
							<a href="#" class='idCheck'><img src="${resourcePrefix }/images/common/an_btn_searchid_s.gif" align="absmiddle" alt="아이디검색" /></a>
							(4자이상~12자이하 영문자/숫자)
						</td>
						<td class="tbg" style="width:90px;">비밀번호</td>
						<td>
							<input type="text" name="mp_pw" value="${result.mpPw}" style="width:80px;"/>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
		--%>
		<div style="margin-bottom:10px;">
			<table width="100%" class="table06">
				<caption>
					목록
				</caption>
				<tbody>
					<tr>
						<td class="tbg" style="width:90px;">회원사명</td>
						<td style="width:270px;"><input type="text" name="mp_c_name" value="${result.mpCName}" style="width:250px;"/></td>
						<td class="tbg" style="width:90px;">사업자번호</td>
						<td><input type="text" name="mp_busy_num" id="mp_busy_num" value="${result.mpBusyNum}" style="width:100px;"/></td>
						<td class="tbg"  style="width:90px;">대표자</td>
						<td><input type="text" name="mp_president" id="mp_president" value="${result.mpPresident}" style="width:100px;"/></td>
					</tr>
					<tr>
						<td class="tbg" style="width:100px;">대표자핸드폰</td>
						<td><input type="text" name="mp_president_hp" id="mp_president_hp" value="${result.mpManagerHp}" style="width:100px;"/></td>
						<td class="tbg" style="width:90px;">전화</td>
						<td><input type="text" name="mp_manager_tel" value="${result.mpManagerTel}" style="width:100px;"/></td>
						<td class="tbg" style="width:90px;">팩스</td>
						<td><input type="text" name="mp_manager_fax" id="mp_manager_fax" value="${result.mpManagerFax}" style="width:100px;"/></td>
					</tr>
					<tr>
						<td class="tbg" style="width:9px;">사업장주소</td>
						<td colspan="5">
							<input type="text" name="mp_bus_zipcode" id="mp_bus_zipcode" type="text" value="${result.mpBusZipcode }" style="width:70px;" />
							<span><a href="#" class="btn_open_bus_zip_code"><img src="${resourcePrefix}/images/common/an_btn_search_s.gif" align="absmiddle" alt="우편번호검색" /></a></span>
							<input type="text" name="mp_bus_addr1" id="mp_bus_addr1" type="text" value="${result.mpBusAddr1 }" style="width:250px;" />
							<input type="text" name="mp_bus_addr2" id="mp_bus_addr2" type="text" value="${result.mpBusAddr2 }" style="width:250px;" />
						</td>
					</tr>
					<tr>
						<td class="tbg" style="width:9px;">경쟁사상태</td>
						<td colspan="5">
							<input type="radio" name="mp_stat" value="Y" <c:if test="${result.mpStat eq 'Y'}">checked="checked"</c:if> />회원
							<input type="radio" name="mp_stat" value="N" <c:if test="${result.mpStat eq 'N'}">checked="checked"</c:if> />비회원
						</td>
					</tr>
				</tbody>
			</table>
		</div>
		<div style="margin-bottom:10px;">
			<table width="100%" class="table06">
				<caption>
					목록
				</caption>

				<tbody>
					<tr>
						<td class="tbg" style="width:90px;">지역</td>
						<td>${result.local1}</td>
						<td style="width:90px;" class="tbg" >관내</td>
						<td>${result.local2}</td>
						<td style="width:90px;" class="tbg" >영업담당자</td>
						<td>
							<select name="mp_bidin_manager_idx" id="mp_bidin_manager_idx">
								<option value="" label="-미정-" />
								<c:forEach var="analysisManager" items="${staffList}" varStatus="status">
								<option value="${analysisManager.idx}" label="${analysisManager.name}" <c:if test="${analysisManager.idx == result.mpBidinManager}"> selected</c:if> />
								</c:forEach>
							</select>
						</td>
					</tr>
					<tr>
						<td class="tbg" style="width:90px;">면허</td>
						<td colspan="3">${result.mpCKind}</td>
						<td class="tbg" style="width:90px;">건설사구분</td>
						<td>
		                   <c:forEach items="${companyType}" var="row">
		                   <input type="radio" name="construction_company_type" value="${row.code}" <c:if test="${result.constructionCompanyType eq row.code}">checked="checked"</c:if> />${row.name}
		                   </c:forEach>
						</td>
					</tr>
					<tr>
						<td class="tbg" style="width:90px;">시공능력평가</td>
						<td>${result.sigong}</td>
						<td class="tbg" style="width:90px;">순위</td>
						<td>전국순위:${result.allPosition} / 지역순위 :${result.areaPosition}</td>
						<td class="tbg" style="width:90px;">낙찰횟수</td>
						<td>${result.successBidCount}</td>
					</tr>

				</tbody>

			</table>
		</div>
		<div style="margin-bottom:10px;">
			<table width="100%" class="table06">
				<caption>
					목록
				</caption>

				<tbody>
					<%-- <tr>
						<td class="tbg" style="width:90px;">문자발송일자</td>
						<td colspan="7">
						<input name="sendDate" id="sendDate" type="text" style="width:80px;" readonly="readonly" class="clendar"/>
						<a href="#" class="btn27 btnBase27" id="sms_btn"><span>문자보내기</span></a>
						</td>
					</tr>
					<tr>
						<td class="tbg" style="width:90px;">영업자메모</td>
						<td colspan="7">
							<input type="text" name="memo2" style="width:100%;" maxlength="100" value="${result.memo2} "/>
						</td>
					</tr> --%>
					<tr>
						<td class="tbg" style="width:90px;">업체메모</td>
						<td colspan="7">
							<div id="memoList">
							<c:forEach items="${memoList}" var="row">
								<div style="margin-bottom:10px; padding-right:10px;width:180px;float: left;" class="txt_l">
								${row.registDate} ${row.name} 
								<c:if test="${adminStaff.idx eq row.idx}">
								<a href="javascript:fnMemoDelete(${row.seq })">[삭제]</a>
								</c:if>
								</div>
								<div>${row.memo}</div>
								<div style="clear: both;"></div>
							</c:forEach>
							</div>
							<div  style="margin-bottom:10px; padding-right:10px;">
							<textarea name="memo" style="width:98%; height:80px;">${result.mpLevelDetail}</textarea>
							</div>
						</td>
					</tr>
				</tbody>

			</table>
		</div>
		<div class="fr" style="margin-bottom:10px; padding-right:10px;">
			<a href="#" class="btn27 btnRed27" id="modify_btn"><span>저장</span></a>
			<a href="#" class="btn27 btnGray27" id="goDelete"><span>삭제</span></a>
		</div>

	</div>
	<!--[Table content area end]-->
	</form>

</div>


<script type="text/javascript">

 
	$(document).ready( function() {
		//달력
		ASM.comp.calendar($("#sendDate"),{showOn: "both"});
	    $("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
	    
		//사업자번호 마스킹
		$("#mp_busy_num").mask("999-99-99999");

		ASM.comp.calendar($("#mp_f_date, #mp_end_time, input[name='licenseDate'],input[name='corpDate'] "),{showOn: "both"});
		//면허등록일
		//ASM.comp.calendar($("input[name='licenseDate']"),{showOn: "both"});
		//법인설립일
		//ASM.comp.calendar($("input[name='corpDate']"),{showOn: "both"});

		$("img.ui-datepicker-trigger").attr("style","margin-left:5px; vertical-align:middle; cursor:pointer;"); //이미지버튼 style적용
 
	    $( "#dialog" ).dialog({
		      autoOpen: false,
		      resizable: false,
		      height:300,
		      modal: true,
		      buttons: {
		        "등록": function() {
		        	fnMemoSubmit();
		            $( this ).dialog( "close" );
		        },
		         "취소": function() {
		          $( this ).dialog( "close" );
		        }
		      }		     
		    });
		 
		// 메모등록 바인딩
	      $( "#memo_btn" ).bind('click', function(e) {
	    	  e.preventDefault();
	       	 $( "#dialog" ).dialog( "open" );
	      });
	      
	  	// 목록버튼 바인딩
	  	$('#list_btn').bind('click', function(e) {
	  		
	  		e.preventDefault();
			$('#layerForm').attr("action","/admin/member/rivalList.do");
			$('#layerForm').submit();
	  	});
	  	
	  	// 자장버튼 바인딩
	  	$('#modify_btn').bind('click', function(e) {

			e.preventDefault();

			if ($('#mpIdCheckYn').val() != 'Y' && '${result.mpId}' != $('#mpId').val()) {
				alert('아이디 체크를 해주세요.');
				$('.idCheck').focus();
				return false;
			}
			
			var data = $(this).attr('data');
			
			// 변경 요청
			ASM.ajax.post('/admin/member/updateRivalInfo.json', {
				formSelector : '#layerForm',
				before : function() {
					return confirm('저장 하시겠습니까?')	;
				},
				success : function(data, processResult) {
					/*
					$('#layer_detail .bClose:eq(0)').click();
					
					ASM.ajax.layer({
						url : '/admin/member/rivalModifyView.do',
						data : {
							mpNum : '${search.mpNum}'
						}
					});
					*/
					//ASM.reload();
					
					$('#layerForm').attr("action","/admin/member/rivalList.do");
					$('#layerForm').submit();
					
				}/* ,
				validate : {
					rules : {
						mp_id : { required : true},
						mp_pw : { required : true, validPassword : true }
					}
				}	 */			
			});

	  	});
	  	
	  	// 취소버튼 바인딩
	  	$('#view_btn').bind('click', function(e) {
	  		e.preventDefault();
			$('#layerForm').attr("action","/admin/member/rivalModifyView.do");
			$('#layerForm').submit();
	  	});


	  	
		// 사업장 주소 찾기 버튼 바인딩
		$('.btn_open_bus_zip_code').bind('click', function(e) {
			e.preventDefault();
			
			ASM.comp.addressPopup({
			
				oncomplete : function(data) {
					var fullAddr = ''; // 최종 주소 변수
	                var extraAddr = ''; // 조합형 주소 변수

	                // 사용자가 선택한 주소 타입에 따라 해당 주소 값을 가져온다.
	                if (data.userSelectedType === 'R') { // 사용자가 도로명 주소를 선택했을 경우
	                    fullAddr = data.roadAddress;

	                } else { // 사용자가 지번 주소를 선택했을 경우(J)
	                    fullAddr = data.jibunAddress;
	                }

	                // 사용자가 선택한 주소가 도로명 타입일때 조합한다.
	                if(data.userSelectedType === 'R'){
	                    //법정동명이 있을 경우 추가한다.
	                    if(data.bname !== ''){
	                        extraAddr += data.bname;
	                    }
	                    // 건물명이 있을 경우 추가한다.
	                    if(data.buildingName !== ''){
	                        extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
	                    }
	                    // 조합형주소의 유무에 따라 양쪽에 괄호를 추가하여 최종 주소를 만든다.
	                    //fullAddr += (extraAddr !== '' ? ' ('+ extraAddr +')' : '');
	                }
	                
					$("#mp_bus_zipcode").val(data.zonecode);
					$("#mp_bus_addr1").val(fullAddr);
					$("#mp_bus_addr2").val(extraAddr);
				}
			});
		});
		
		//삭제버튼 바인딩
	  	$('#goDelete').bind('click', function(e) {

			e.preventDefault();

			var data = $(this).attr('data');
			
			// 변경 요청
			ASM.ajax.post('/admin/member/deleteRivalInfo.json', {
				formSelector : '#layerForm',
				before : function() {
					return confirm('삭제 하시겠습니까?')	;
				},
				success : function(data, processResult) {
					ASM.reload();
				}	
			});

	  	});
		
	  //SMS전송 버튼 바인딩
		$('#sms_btn').bind('click', function(e){
			
			if ($('input[name=sendDate]').val() == 0) {
				alert('날짜를 선택해 주세요.');
				return false;
			}
			if ($('input[name=memo2]').val() == 0) {
				alert('영업자메모 입력해 주세요.');
				return false;
			}
			
			if (!confirm('SMS를 발송 하시겠습니까?')) return false;
			
			// ajax 전송
			ASM.ajax.post('/admin/member/rival/memo2.json', {
				formSelector : '#layerForm',
				success : function(data, processResult) {
					ASM.reload();
				}
			});
			
		});
		
	});


	
	function fnMemoDelete(seq){
		
  		// 삭제 요청
  		ASM.ajax.post('/admin/member/rival/memo/delete.json', {
  			data : {
  				seq : seq
			},
			before : function() {
  				return confirm('메모를 삭제 하시겠습니까?');
  			},
   			success : function(data, processResult) {
				$('#layer_detail .bClose:eq(0)').click();
				
				ASM.ajax.layer({
					url : '/admin/member/rivalModifyView.do',
					data : {
						mpNum : '${search.mpNum}'
					}
				});
  			}
  		});
	}


</script>
