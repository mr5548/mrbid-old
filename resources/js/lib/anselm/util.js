var ComFun = {

		/**
		 * ajax 응답 완료후에 실행되는 함수
		 * @param xhr
		 * @param textStatus
		 */
		completeFunction: function(xhr, textStatus){
			ComFun.actionFlag = false;
			$.unblockUI();
		}
		
		/**
		 * ajax 통신중에 오류가 발생되었을 경우에 실행되는 함수
		 * 
		 * 수정. 신희영
		 * Spring security 적용 ajax 통신 시 Session timeout 시 로그인 화면으로 이동 추가
		 * xhr.status == 901 : ajax 사용 시 Sesssion Timeout 일때 return 설정페이지 확인
		 * 
		 * @param xhr
		 * @param textStatus
		 * @param errorThrown
		 */
		,errorFunction: function(xhr, textStatus, errorThrown){
			ComFun.actionFlag = false;
			if(xhr.status == "901"){
				alert("로그인 세션이 만료되었습니다.\n다시 로그인 하세요.");
				location.href = context + "/";
			}else if(xhr.status == "500"){
				alert("에러가 발생하였습니다.");
			}else if(xhr.status == "404"){
				alert("존재하지 않은 url 호출입니다.");
			}
			$.unblockUI();
		}
}