
/**
 * 어드민 관련 링크 모음
 * 
 */
var AdminLink = {
		
		/**
		 * 분석 업체 상세
		 * 
		 * @param url
		 * @param mpNum
		 */
		analysisCompanyDetail : function(mpNum) {
			
			if (!mpNum) {
				alert('회원 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/admin/analysis/company/manage/detail.do';
			callUrl += '?mpNum=' + mpNum;
			
			ASM.send(callUrl, 'post', '_blank');
		}
		
		/**
		 * 입찰 공고 상세
		 * 
		 * @param url
		 * @param mpNum
		 */
		,announcementBiddingDetail : function(number) {
			
			if (!number) {
				alert('공고 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/admin/announcement/bidding/form.do';
			callUrl += '?number=' + number;
			
			ASM.send(callUrl, 'post', '_blank');
		}
		
		/**
		 * 회원 관리 상세
		 * 
		 * @param url
		 * @param mpNum
		 */
		,memberClientDetail : function(mpNum) {
			
			if (!mpNum) {
				alert('회원 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/admin/member/approved/clientDetail.do';
			callUrl += '?mpNum=' + mpNum;
			
			ASM.send(callUrl, 'post', '_blank');
		}
		
		,adminOrganBasicListNew : function(data) {
			
			var organOrder = ASM.getParameter('organOrder', data);
			var local1 = ASM.getParameter('local1', data);
			var local2 = ASM.getParameter('local2', data);
			var licenseCode = ASM.getParameter('licenseCode', data);
			var noticeOrgan = ASM.getParameter('noticeOrgan', data);
			var searchType = "organOrder";
			
			if (noticeOrgan!="") {
				searchType = "noticeOrgan";
			}
			
			var callUrl = '/admin/analysis/organ.do';
			callUrl += '?recordCountPerPage=100&autoStart=Y';
			callUrl += '&organOrder=' + organOrder;
			callUrl += '&noticeOrgan=' + noticeOrgan;
			callUrl += '&searchType=' + searchType;
			callUrl += '&local1=' + local1;
			callUrl += '&local2=' + local2;
			callUrl += '&licenseCode=' + licenseCode;
			
			//alert(callUrl);
			
			ASM.send(callUrl, 'post', '_blank');
		}
}

/**
 * 어드민 관련 링크 모음
 * 
 */
var AdminFrontLink = {
		
		/**
		 * 관리자로 사용자 로그인
		 * 
		 * @param url
		 * @param mpNum
		 */
		login : function(url, mpNum) {
			
			var callUrl = '/admin/frontLoginAction.do';
			callUrl += '?returnUrl=' + encodeURIComponent(url);
			
			if (!ASM.util.isEmpty(mpNum)) {
				callUrl += '&mpNum=' + mpNum;
			}
			
			ASM.send(callUrl, 'post', '_blank');
		}
		
		/**
		 * 서버 다른 경우 > 관리자로 사용자 로그인
		 * 
		 * @param url
		 * @param mpNum
		 */
		,
		loginServer : function(url, mpNum, serverSeq) {
			var callUrl = '';
			
			if(serverSeq=="1") {
				if("192.168.0.87".indexOf(location.host)>-1){
					callUrl = 'http://192.168.0.87/login/frontLoginAction.do';
				}else if("115.68.13.92".indexOf(location.host)>-1){
					callUrl = 'http://115.68.13.92/login/frontLoginAction.do';
				}else{
					callUrl = 'http://www.mrbid1.co.kr/login/frontLoginAction.do';
				}
			}else{
				if("192.168.0.87".indexOf(location.host)>-1){
					callUrl = 'http://192.168.0.87:81/login/frontLoginAction.do';
				}else{
					callUrl = 'http://www.bidcontrol.co.kr/login/frontLoginAction.do';
				}
			}
			
			callUrl += '?returnUrl=' + encodeURIComponent(url);
			
			if (!ASM.util.isEmpty(mpNum)) {
				callUrl += '&mpNum=' + mpNum + '&serverSeq=' + serverSeq;
			}
			
			ASM.send(callUrl, 'post', '_blank');
		}
		
		/**
		 * 사용자 입찰 정보 상세 바로 가기
		 * 
		 * @param number
		 */
		,biddingDetail : function(number) {
			
			if (!number) {
				alert('공고 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/bidding/detail.do';
			callUrl += '?number=' + number;
			
			this.login(callUrl);
		}

		/**
		 * 사용자 낙찰 정보 상세 바로가기
		 * 
		 * @param number
		 */
		,successBidDetail : function(number) {
			
			if (!number) {
				alert('공고 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/successbid/detail.do';
			callUrl += '?number=' + number;
			
			this.login(callUrl);
		}

		/**
		 * 사용자 나의 입찰실 > 투찰실 바로가기
		 * 
		 * @param mpNum
		 */
		,myBoxBidRoomList : function(mpNum, serverSeq) {
			
			if (!mpNum) {
				alert('회원 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/mybox/bidroom.do';
			
			//this.login(callUrl, mpNum);
			this.loginServer(callUrl, mpNum, serverSeq);
		}
		
		/**
		 * 맞춤정보 > 환경설정 바로가기
		 * 
		 * @param mpNum
		 */
		,customAnnouncementConfig : function(mpNum,serverSeq) {
			
			if (!mpNum) {
				alert('회원 일련번호가 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/custom/config.do';
			
			//this.login(callUrl, mpNum);
			this.loginServer(callUrl, mpNum, serverSeq);
		}

		/**
		 * 미래분석실 > 발주처 낙찰 분석 > 기본분석 바로가기
		 * 
		 * @param mpNum
		 */
		,analysisOrganBasicList : function(organOrder) {
			
			if (!organOrder) {
				alert('발주공고기관이 설정되지 않았습니다.');
				return false;
			}
			
			var callUrl = '/analysis/organ.do';
			callUrl += '?recordCountPerPage=100&autoStart=Y';
			callUrl += '&organOrder=' + encodeURIComponent(organOrder);
			
			this.login(callUrl);
		}
		
		,analysisOrganBasicListNew : function(data) {
			
			var organOrder = ASM.getParameter('organOrder', data);
			var local1 = ASM.getParameter('local1', data);
			var local2 = ASM.getParameter('local2', data);
			var licenseCode = ASM.getParameter('licenseCode', data);
			
			if (!organOrder) {
				alert('발주처가 설정되지 않았습니다.');
				return false;
			}
			
			console.log(ASM.getParameter('licenseCode', data));
			var callUrl = '/analysis/organ.do';
			callUrl += '?recordCountPerPage=100&autoStart=Y';
			callUrl += '&organOrder=' + encodeURIComponent(organOrder);
			callUrl += '&local1=' + local1;
			callUrl += '&local2=' + local2;
			callUrl += '&licenseCode=' + licenseCode;
			
			this.login(callUrl);
		}
		
		/**
		 * vip 낙찰사정율 분포조회
		 * 
		 * @param mpNum
		 */
		,vipAdmin : function() {
			var callUrl = '/vip/vipMain.do';
			
			this.login(callUrl);
		}
}