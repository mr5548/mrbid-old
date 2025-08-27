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
	<input type="hidden" name="tempStr" id="tempStr" value="" />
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
						<td><webcmm:combo items="${area1List}" type="select" name="mp_local1" id="mp_local1" selected="${areaCode1}" /></td>
						<td style="width:90px;" class="tbg" >관내</td>
						<td id="areaHtml"></td>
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
						<td colspan="3"><input type="text" name="mp_c_kind" value="" style="width:650px;"/></td>
						<td class="tbg" style="width:90px;">건설사구분</td>
						<td>
		                   <c:forEach items="${companyType}" var="row">
		                   <input type="radio" name="construction_company_type" value="${row.code}" <c:if test="${result.constructionCompanyType eq row.code}">checked="checked"</c:if> />${row.name}
		                   </c:forEach>
						</td>
					</tr>
					<tr>
						<td class="tbg" style="width:90px;">시공능력평가</td>
						<td><input type="text" name="sigong" value=""/></td>
						<td class="tbg" style="width:90px;">순위</td>
						<td>전국순위:<input type="text" name="allPosition" value="" style="width:80px;"/> / 지역순위 :<input type="text" name="areaPosition" value="" style="width:80px;"/></td>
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
					<tr>
						<td class="tbg" style="width:90px;">키스콘 변환</td>
						<td colspan="7">
							<div  style="margin-bottom:10px; padding-right:10px;">
							<textarea id="tempData" name="tempData" style="width:98%; height:80px;"></textarea>
							</div>
						</td>
					</tr>
				</tbody>

			</table>
		</div>
		<div class="fr" style="margin-bottom:10px; padding-right:10px;">
			<a href="#" class="btn27 btnRed27" id="modify_btn"><span>저장</span></a>
			<a href="javascript:tempParse();" class="btn27 btnGreen27"><span>키스콘 변환 저장</span></a>
		</div>

	</div>
	<!--[Table content area end]-->
	</form>

</div>

<script type="text/javascript">
	$(document).ready( function() {
		// 접근성 지역 조회 셀렉트 박스 변경 바인딩
		$('#mp_local1').bind('change', function(e) {
			
			// area2는 삭제
			$('#mp_local2').remove();
			
			var value = $(this).val();
			
			// 값이 없거나 전국인 경우
			if (value == '' || value == '0000') {
				return false;
			}
			
			// 시군구 조회시 시도 코드의 앞 2자리만 사용
			value = value.substring(0, 2);
			
			// 시군구 데이터 조회 요청
			ASM.ajax.get('/common/code/local/sigungu.json', {
				enableMessage : false,
				data : {
					sido : value
				},
				success : function(data, processResult) {
					
					var sigunguList = data.sigunguList;
					
					if (sigunguList.length > 0) {
						
						var $select = $('<select/>');
						
						// 시군구 셀렉트 박스 생성
						$select.attr({
							name : 'mp_local2',
							id : 'mp_local2'
						});
						
						$select.append($('<option/>').attr({ value : '' }).text('전체'));
						
						for (var i = 0; i < sigunguList.length; i++) {
							
							// 시군구만큼 옵션 생성
							var sigungu = sigunguList[i];
							var $option = $('<option />');
							
							$option.attr({
								value : sigungu.code
							}).text(sigungu.name);
							
							$select.append($option);
						}
						
						//$('#area2').after($select);
						$('#areaHtml').html($select);
					}
				}
			});
				
		});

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
	  	
	  	//저장버튼 바인딩
	  	$('#modify_btn').bind('click', function(e) {

			e.preventDefault();

			if ($('#mpIdCheckYn').val() != 'Y' && '${result.mpId}' != $('#mpId').val()) {
				alert('아이디 체크를 해주세요.');
				$('.idCheck').focus();
				return false;
			}
			
			var data = $(this).attr('data');
			
			// 변경 요청
			ASM.ajax.post('/admin/member/insertRivalInfo.json', {
				formSelector : '#layerForm',
				before : function() {
					return confirm('저장 하시겠습니까?')	;
				},
				success : function(data, processResult) {
					$('#layerForm').attr("action","/admin/member/rivalList.do");
					$('#layerForm').submit();
				},
				validate : {
					rules : {
						mp_c_name : { required : true},
						mp_president : { required : true}
					}
				}	 		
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
	
	//데이터변환
	function tempParse(){	
		console.log(navigator.userAgent);
		var myString = $('#tempData').val().replace(/(^\s*)|(\s*$)/gi, "");
		
		var myArray = myString.split("\n");
		var rankList= [];
		if(myArray){
			var joinStr = ""; //데이터 재정렬
			$.each(myArray, function(i, el){
				if(el.search("정상")>-1){
					joinStr += el.replace("정상","정상^");
				}else if(el.search("영업정지")>-1){
					joinStr += el.replace("영업정지","영업정지^");
				}else if(el.search("요약정보")>-1){
					joinStr += "^"+ el.replace("요약정보","^요약정보");
				}else{
					joinStr += " "+ el.trim();
				}
				
				console.log(joinStr);
				
				if(el.trim()=="상세정보") {
					var tempArr = joinStr.trim().split("^");
					var rank = [];

					$.each(tempArr, function(j, el2){
						console.log(j+":"+el2);
						
						//윈도우 버전 따라서....문자열 달라짐.
						if((navigator.userAgent).search("NT 10")>-1){
							if(j==0){
								var subArr = el2.split("\t");	
								$.each(subArr, function(j3, el3){
									console.log(j3+":"+el3);
								});
								rank[0] = subArr[0]; //상호
								rank[1] = subArr[1]; //사업자번호
								rank[2] = subArr[2].replace(/,/gi,"."); //대표자
								rank[3] = subArr[3]; //지역
								rank[4] = subArr[4]; //상태
							}else if(j==1){
								rank[5] = el2.trim(); //면허
							}else if(j==2){
								/* var subArr = el2.split("\t");	
								$.each(subArr, function(j3, el3){
									console.log("전화번호"+j3+":"+el3);
								}); */
								rank[6] = (el2.trim()).replace(/,/gi,"."); ;//전화번호
							}
						}else{
							if(j==0){
								var subArr = el2.split(" ");	
								$.each(subArr, function(j3, el3){
									console.log(j3+":"+el3);
								});
							}
						}
					});
					
					var rankStr = rank.join('|');
					rankList.push(rankStr);
					
					
					/* if(tempArr){
						if(tempArr.length == 4){
							//컬럼추출
							var rank = [];
							$.each(tempArr, function(j, el2){
								var subArr = el2.split(" ");	
								
								if(j==0){
									rank[0] = subArr[0]; //상호
									rank[1] = subArr[1]; //사업자번호
									rank[2] = subArr[2].replace(/,/gi,"."); //대표자
								}else if(j==1){
									//console.log(subArr.length);
									//예외처리........
									if(subArr[0]=="제주특별자치도"){
										rank[3] = subArr[0]; //지역
										rank[4] = subArr[1];
										
										var license = "";
										$.each(subArr, function(k, el3){
											
											if(k>=2){
												license += el3+" ";
											}
										});
										
										rank[5] = license; //면허
									}else{
										rank[3] = subArr[0]+" "+subArr[1]; //지역
										rank[4] = subArr[2]; //업체상태
										
										var license = "";
										$.each(subArr, function(k, el3){
											
											if(k>=3){
												license += el3+" ";
											}
										});
										
										rank[5] = license; //면허
									}
								}else if(j==2){
									rank[6] = subArr[0]; //전화번호
								}
								
								
								//console.log(j+":"+el2);
							});
							
							var rankStr = rank.join('|');
							rankList.push(rankStr);
						}else if(tempArr.length == 5){
							//컬럼추출
							var rank = [];
							$.each(tempArr, function(j, el2){
								var subArr = el2.split(" ");	
								console.log(subArr.length);
								if(j==0){
									rank[0] = subArr[0]; //상호
									rank[1] = subArr[1]; //사업자번호
									//rank[2] = subArr[2]; //대표자
								}else if(j==1){
									rank[2] = subArr[0].replace(/,/gi,"."); //대표자
								}else if(j==2){
									if(subArr[0]=="제주특별자치도"){
										rank[3] = subArr[0]; //지역
									}else{
										rank[3] = subArr[0]+" "+subArr[1]; //지역
									}
									
									rank[4] = subArr[2]; //업체상태
									
									var license = "";
									$.each(subArr, function(k, el3){
										
										if(k>=3){
											license += el3+" ";
										}
									});
									
									rank[5] = license; //면허
								}else if(j==3){
									rank[6] = subArr[0]; //전화번호
								}
								
								console.log(j+":"+el2);
							});
							
							var rankStr = rank.join('|');
							rankList.push(rankStr);
						}else if(tempArr.length == 6){
							//컬럼추출
							var rank = [];
							$.each(tempArr, function(j, el2){
								var subArr = el2.split(" ");	
								
								if(j==0){
									rank[0] = subArr[0]; //상호
									rank[1] = "";        //사업자번호
								}else if(j==1){
									rank[2] = subArr[0].replace(/,/gi,"."); //대표자
								}else if(j==2){
									if(subArr[0]=="제주특별자치도"){
										rank[3] = subArr[0]; //지역
									}else{
										rank[3] = subArr[0]+" "+subArr[1]; //지역
									}
								}else if(j==3){
									rank[4] = subArr[0]; 
									
									var license = "";
									$.each(subArr, function(k, el3){
										
										if(k>=1){
											license += el3+" ";
										}
									});
									
									rank[5] = license; //면허
								}else if(j==4){
									rank[6] = subArr[0]; //전화번호
								}
								
								//console.log(j+":"+el2);
							});
							var rankStr = rank.join('|');
							rankList.push(rankStr);
							//console.log(rankStr);
						}
					} */
					
					joinStr = ""; //문자열 초기화
					//console.log(joinStr);
				}
		    });
		}//end if
		
		//console.log(rankList);
		
		console.log(rankList.join('\t'));
		
		$("#tempStr").val(rankList);
		
		// 변경 요청
		ASM.ajax.post('/admin/member/insertRivalInfo.json', {
			formSelector : '#layerForm',
			before : function() {
				return confirm('저장 하시겠습니까?')	;
			},
			success : function(data, processResult) {
				$('#layerForm').attr("action","/admin/member/rivalList.do");
				$('#layerForm').submit();
			},validate : {
				rules : {
					tempData : { required : true}
				}
			}	
		});
	}


</script>
