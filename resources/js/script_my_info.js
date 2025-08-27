	function	OpenBoxWindow(theURL,winName,features)
	{
		MM_openBrWindow(theURL,winName,features);
		document.boxForm.action = "./inputMybox.php";
		document.boxForm.submit();
	}//End function			


	function	OpenBoxWindowPriceCheck(theURL,winName,features)
	{
		MM_openBrWindow(theURL,winName,features);
		document.boxForm.action = "./inputMyboxPriceCheck.php";
		document.boxForm.submit();
	}//End function			

	
	function	OpenBoxWindow2(theURL,winName,features)
	{
		MM_openBrWindow(theURL,winName,features);
		document.boxForm.action = "./printList.php";
		document.boxForm.submit();
	}//End function
	
	function	OpenBoxWindow3(theURL,winName,features)
	{
		MM_openBrWindow(theURL,winName,features);
		document.boxForm.action = "./calcul1.php";
		document.boxForm.submit();
	}//End function

	function goCalculPop()//금액 계산을 여러개 할 때..
	{
		var len = 0;
		
		if( document.boxForm.chkDelete.length  )
		{	
				 
	      	for (var i = 0 ; i <	document.boxForm.chkDelete.length ; i++ )
			{
				
				if( document.boxForm.chkDelete[ i ].checked == true )	
				{				
					len++;				
				}			
			}
			
			if( len < 1 )
			{
				alert('목록을 선택하셔야 합니다.');
				return;
			}
			else
			{
				OpenBoxWindow3('','pop_win','status=0,scrollbars=yes,left=0,top=0,width=616,height=359,resizable=yes');		
			}
		}
		else
		{						
			if( document.boxForm.chkDelete.checked == true )	
				OpenBoxWindow3('','pop_win','status=0,scrollbars=yes,left=0,top=0,width=616,height=359,resizable=yes');	
			else
				alert('목록을 선택하셔야 합니다.');return;			
		}
		
	}// End function 

	function checkTuchal(obj)
	{
		var f = document.boxForm;
		//투찰버튼눌렀을때
		tnum=arguments[5];			
		if(arguments[4] == 1 ) {
			//아누것도눌러있지않을때
			if(arguments[3] == 0) document.boxForm.tuchalYesNo.value = 1;
			//투찰버튼만
			else if(arguments[3] == 1) document.boxForm.tuchalYesNo.value = 1;
			//등록확인 이나 둘다눌러져있을때
			else if(arguments[3] == 2 || arguments[3] == 3) document.boxForm.tuchalYesNo.value = 3;
			else document.boxForm.tuchalYesNo.value = 3;
			f.chkTuchal[tnum].checked = true;
		}
		//체크박스체크할때
		else {
			if(f.chkTuchal[tnum]) { //리스트가 1개 이상일때
				if(f.chkTuchal[tnum].checked==false && f.chkJoin[tnum].checked==false) document.boxForm.tuchalYesNo.value = 0;
				else if(f.chkTuchal[tnum].checked==true && f.chkJoin[tnum].checked==false) document.boxForm.tuchalYesNo.value = 1;
				else if(f.chkTuchal[tnum].checked==false && f.chkJoin[tnum].checked==true) document.boxForm.tuchalYesNo.value = 2;
				else if(f.chkTuchal[tnum].checked==true && f.chkJoin[tnum].checked==true) document.boxForm.tuchalYesNo.value = 3;
				else document.boxForm.tuchalYesNo.value = 3;
			}
			else {  //리스트가 1개일때
				if(f.chkTuchal.checked==false && f.chkJoin.checked==false) document.boxForm.tuchalYesNo.value = 0;
				else if(f.chkTuchal.checked==true && f.chkJoin.checked==false) document.boxForm.tuchalYesNo.value = 1;
				else if(f.chkTuchal.checked==false && f.chkJoin.checked==true) document.boxForm.tuchalYesNo.value = 2;
				else if(f.chkTuchal.checked==true && f.chkJoin.checked==true) document.boxForm.tuchalYesNo.value = 3;
				else document.boxForm.tuchalYesNo.value = 3;
			}
		}
		document.boxForm.mode.value = 1; // mode = 1이면 투찰확인 체크.. 2면 삭제모드..
		document.boxForm.gonggoNumVal.value = arguments[2];
		
		OpenBoxWindow('','pop_win','scrollbars=no,resizable=1,left=2000,top=2000,width=10,height=10');	
		//document.body.scrollTop=800;		
		//location.reload();	
		//scroll(100,100);
		
	}
	
	
	function clickprice(obj)
	{
		var f = document.boxForm;
		tnum=arguments[2];
		tval = arguments[5];
		priceok=eval("document.boxForm.chkPrice"+tnum+".value");
		if(priceok != "분석완료") return false;
                eval("document.boxForm.chkPrice"+tnum+".value="+"tval");
		document.boxForm.gonggoNumVal.value = arguments[2];
		OpenBoxWindowPriceCheck('','pop_win','scrollbars=no,resizable=1,left=2000,top=2000,width=10,height=10');	
	}


	function checkTuchal_2(obj)
	{       
		var f = document.boxForm;
		//투찰버튼눌렀을때
		tnum=arguments[5];			
		if(arguments[4] == 1 ) {
			//아누것도눌러있지않을때
			if(arguments[3] == 0) document.boxForm.tuchalYesNo.value = 1;
			//투찰버튼만
			else if(arguments[3] == 1) document.boxForm.tuchalYesNo.value = 1;
			//등록확인 이나 둘다눌러져있을때
			else if(arguments[3] == 2 || arguments[3] == 3) document.boxForm.tuchalYesNo.value = 3;
			else document.boxForm.tuchalYesNo.value = 3;
			f.chkTuchal[tnum].checked = true;
		}	
		//체크박스체크할때
		else {

			//투찰체크버튼클릭 
			if(arguments[1] == 1 ) {
				//아무것도눌러져있지않을때
				if(arguments[3] == 0) document.boxForm.tuchalYesNo.value = 1;
				//둘다눌러져있을때 투찰체크해제
				else if(arguments[3] == 3) document.boxForm.tuchalYesNo.value = 2;
				//등록버튼만
				else if(arguments[3] == 2) document.boxForm.tuchalYesNo.value = 3;
				//투찰체크해제
				else document.boxForm.tuchalYesNo.value = 0;		
			}
			else {
				//아무것도눌러져있지않을때
				if(arguments[3] == 0) document.boxForm.tuchalYesNo.value = 2;
				//둘다눌러져있을때 등록체크해제
				else if(arguments[3] == 3) document.boxForm.tuchalYesNo.value = 1;
				//투찰버튼만
				else if(arguments[3] == 1) document.boxForm.tuchalYesNo.value = 3;
				//투찰체크해제
				else document.boxForm.tuchalYesNo.value = 0;		
			}	
		}	
		document.boxForm.mode.value = 1; // mode = 1이면 투찰확인 체크.. 2면 삭제모드..
		document.boxForm.gonggoNumVal.value = arguments[2];
		OpenBoxWindow('','pop_win','scrollbars=no,resizable=0,left=3000,top=5000,width=2,height=2');	
		
	}


	
	function chkDelete()
	{
		document.boxForm.mode.value = 2; // mode = 1이면 투찰확인 체크.. 2면 삭제모드..
		
		OpenBoxWindow('','pop_win','scrollbars=no,resizable=0,left=3000,top=5000,width=2,height=2');		
	}	

 	//프린트..
 		
	function printList( mode ) //리스트 프린트 팝업
	{			
		var len = 0; 
		var f	=	document.boxForm;
		
		switch( mode )
		{
			case 0 :	//전체인쇄의 경우
			
				if( f.chkDelete.length  )
				{
					for (var i = 0 ; i <	f.chkDelete.length ; i++ )
					{					
						 f.chkDelete[ i ].checked = true; 						
					}					
					
					 OpenBoxWindow2('','pop_win','scrollbars=yes,resizable=yes,left=500,top=100,width=1000,height=550')
					
					for (var i = 0 ; i <	f.chkDelete.length ; i++ )
					{					
						 f.chkDelete[ i ].checked = false; 						
					}
				}
				else
				{
					f.chkDelete.checked = true; 						
					OpenBoxWindow2('','pop_win','scrollbars=yes,resizable=yes,left=50,top=100,width=1000,height=550')
					f.chkDelete.checked = false; 						
				}
			break;
		   case 1 :	//선택인쇄의 경우
		      	if( f.chkDelete.length  )
				{	
						 
			      	for (var i = 0 ; i <	f.chkDelete.length ; i++ )
					{
						
						if( f.chkDelete[ i ].checked == true )	
						{				
							len++;				
						}			
					}
					
					if( len < 1 )
					{
						alert('인쇄할 목록을 선택하셔야 합니다.');
						return;
					}
					else
					{
						OpenBoxWindow2('','pop_win','scrollbars=yes,resizable=yes,left=50,top=100,width=1000,height=550');		
					}	
				}
				else
				{						
					if( f.chkDelete.checked == true )	
						OpenBoxWindow2('','pop_win','scrollbars=yes,resizable=yes,left=50,top=100,width=1000,height=550');	
					else
						alert('인쇄할 목록을 선택하셔야 합니다.');return;			
				}	
		   break;	
		}//End switch    
	}//End function 
	//
	function goDirect( num )	
	{
		var f	=	document.myboxForm;
		
		if( num == 1 )//초기화면일때
		{
			f.sYear.value	=	'';
			f.sMon.value	=	'';
			//f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
			//f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
			//f.sGrade.value	=	'';		//등급의 값을 없앤다...
			//f.searchFrom.value	=	'';	//
			//f.searchTo.value	=	'';	//
			//f.selBidtype.value	=	'';
			//f.sBidtype.value	=	'';
		}
		
		f.submit();
	}
	
	//	진행공고/낙찰공고 전체보기 버튼을 눌렀을 경우 처리하는 함수
	function viewAllContents( )
	{
		var f	=	document.myboxForm;
			
		f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
		f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
		f.sGrade.value	=	'';		//등급의 값을 없앤다...
		f.searchFrom.value	=	'';	//
		f.searchTo.value	=	'';	//
			
		f.viewall.value	=	1;	//
		
		goDirect();
	}
	
	//	등급보기 
	function selectGrade()
	{
		var f	=	document.myboxForm;
		
		f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
		f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
		f.viewall.value	=	'';		//전체보기의 값을 없앤다..
		
		
		f.sGrade.value	=	f.selGrade.value;		
		
		goDirect();	
	}
	
	//	진행,지난,낙찰공고 보기..
	function selectBidtype()
	{
		var f	=	document.myboxForm;
		
		//f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
		//f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
		f.viewall.value	=	'';		//전체보기의 값을 없앤다..		
		//f.sGrade.value	=	'';		//등급의 값을 없앤다..
		
		f.sBidtype.value	=	f.selBidtype.value;
		
		goDirect();	
	}
	
	function selectBidtype2()
	{
		var f	=	document.myboxForm;
		
		//f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
		//f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
		//f.viewall.value	=	'';		//전체보기의 값을 없앤다..		
		//f.sGrade.value	=	'';		//등급의 값을 없앤다..
		
		f.selBidtype.value	=	4;
		f.sBidtype.value	=	f.selBidtype.value;;
		
		goDirect();	
	}
	
	//	기간검색
	function dateSearch()	
	{
		var f	=	document.myboxForm;
		
		f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
		f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
		f.viewall.value	=	'';		//전체보기의 값을 없앤다..		
		f.sGrade.value	=	'';		//등급의 값을 없앤다..
		//f.selBidtype.value	=	'';
		//f.sBidtype.value	=	f.selBidtype.value;
		
		goDirect();	
	}
	
	function selectEtc()
	{
		var f	=	document.myboxForm;
		
		//f.selectedType.value	=	'';	//선택타입의 값을 없앤다..
		//f.selectedDay.value	=	'';	//선택일의 값을 없앤다..
		//f.viewall.value	=	'';		//전체보기의 값을 없앤다..		
		//f.sGrade.value	=	'';		//등급의 값을 없앤다..
		
		//f.selBidtype.value	=	'';
		//f.sBidtype.value	=	'';
			
		goDirect();	
	}

	function chk_all( num )
	{
		var f = document.boxForm;
		var len = f.chkDelete.length;
		
		if ( !f.chkDelete.length )
		{
			if( num == 1 )
				f.chkDelete.checked = true;
			else
				f.chkDelete.checked = false;
		}
		else
		{	
			if( num == 1 )
			{
				for (var i = 0 ; i < len ; i++ )
					f.chkDelete[ i ].checked = true;
			}		
			else
			{
				for (var i = 0 ; i < len ; i++ )
					f.chkDelete[ i ].checked = false;
			}	
		}	
	}//End function 

	//상세로 넘어가기..
	function DetailGo( Part, Type, Number, nResult, newWin )
	{
		var url;
		if( nResult == 1 ) //진행공고일때
		{
			if( Type == 0 ) //자동
			{
				switch( Part )
				{
					case '0':url = "../ipchal/detail_con.php";break;
					case '1':url = "../ipchal/detail_ser.php";break;
					case '2':url = "../ipchal/detail_pro.php";break;
				}
			}
			else //수동
			{
				url = "../ipchal/detail_hand.php";
			}	
		}
		else //낙찰결과 상세..
		{
			url = "../nakchal/detail_result.php";
		}
		
		url = "../"+url+"?&bPart="+Part+"&Type="+Type+"&Number="+Number;
		
		// 새창으로 열기
		if (newWin == "1") {
			window.open(url, "", "");	
		} else {
			location.href=url;
		}	
	}
	
	function showtip2(current,e,text)
	{
	  if (document.all&&document.readyState=="complete")
	  {
	    //document.all.tooltip2.innerHTML='<marquee style="border:1px solid black">'+text+'</marquee>'
	    document.all.tooltip2.innerHTML='<b>Memo </b><hr size="1" style="border:1px solid black;">' + text;
	    //document.all.tooltip2.innerHTML=text
	    document.all.tooltip2.style.pixelLeft=event.clientX+document.body.scrollLeft-180
	    document.all.tooltip2.style.pixelTop=event.clientY+document.body.scrollTop-200
	    document.all.tooltip2.style.visibility="visible"
	  }
	  else if (document.layers)
	  {
	    document.tooltip2.document.nstip.document.write('<b>'+text+'</b>')
	    document.tooltip2.document.nstip.document.close()
	    document.tooltip2.document.nstip.left=0
	    currentscroll=setInterval("scrolltip()",100)
	    document.tooltip2.left=e.pageX+10
	    document.tooltip2.top=e.pageY+10
	    document.tooltip2.visibility="show"
	  }
	}//end function
	
	function hidetip2(){
	  if (document.all)
	    document.all.tooltip2.style.visibility="hidden"
	    else if (document.layers){
	    clearInterval(currentscroll)
	    document.tooltip2.visibility="hidden"
		}
	}//end function 





/* 문자열 처리 함수 */
function StringScript(){}

/* 회폐단위 값 반환 */
StringScript.prototype.NumberFormat = function( str ){
	str = str.replace( /[^0-9]/g, "" );

	if( str.length < 4 ) return str;
	buffer = "";
	for( i=str.length; i>=0; i-- )
	{
		buffer = str.substring( i-1, i ) + buffer; 			
		if( i > 1 )
		{
			tmp = buffer.replace( /,/g, "" );
			if( tmp.length != 0 && tmp.length%3 == 0 )
				buffer = ","+buffer;
		}else
			return buffer
	}
	return buffer;
}

/* 여러가지 컴포넌트를 관리하는 함수 */
function ComponentScript(){}

/* Textbox 에 Int형만 입력되고 금액형식인경우 , (콤마) 처리 */
ComponentScript.prototype.IntegerBox = function(){
	TextBoxs = document.all.tags( "INPUT" );
	
	if( TextBoxs.length == 0 ) return;

	if( ComponentScript.EventScriptObj == null )
		ComponentScript.EventScriptObj = new EventScript();
	if( ComponentScript.StringScriptObj == null )
		ComponentScript.StringScriptObj = new StringScript();

	for( i=0; i<TextBoxs.length; i++ ){
		if( TextBoxs[i].type != "text" || TextBoxs[i].getAttribute( "BoxMode" ) == null) continue;

		TextBoxs[i].oldOnkeydown = TextBoxs[i].onkeydown;
		TextBoxs[i].onkeydown = new Function( "ComponentScript.EventScriptObj.CatchString( this );this.oldOnkeydown()" );
		
		if( TextBoxs[i].getAttribute( "BoxMode" ) == "MoneyBox" ){
			//TextBoxs[i].oldOnkeyup = TextBoxs[i].onkeyup;
			TextBoxs[i].oldOnfocusout = TextBoxs[i].onfocusout;
			//TextBoxs[i].onkeyup = new Function( "if(ComponentScript.EventScriptObj.CatchString()){this.value = ComponentScript.StringScriptObj.NumberFormat( this.value );this.oldOnkeyup();}" );
			TextBoxs[i].onfocusout = new Function( "this.value = ComponentScript.StringScriptObj.NumberFormat( this.value ); this.oldOnfocusout();" );
		}
	}
}

ComponentScript.EventScriptObj=null;
ComponentScript.StringScriptObj=null;

/* 이벤트를 처리하는 함수 */
function EventScript(){}

/* 문자입력인경우 취소시키기 */
EventScript.prototype.CatchString = function(){

	if( event.keyCode < 229 )
	{
		if( event.ctrlKey || event.ctrlLeft || event.altKey || event.altLeft ) //특수 키인경우 허용
			return;

		if( 36 < event.keyCode && event.keyCode < 41 )	// 방향 키인경우 허용
			return;

		if( event.keyCode == 35 || event.keyCode == 36 ) // Home End 키인경우 허용
			return;

		if( event.keyCode == 8 || event.keyCode == 9 )	// 백스페이스 탭 키인경우 허용
			return;

		if( event.keyCode == 46 || event.keyCode == 45 )	// Insert Delete 키인경우 허용
			return;

		// 숫자키인경우 허용
		if( (47 < event.keyCode && event.keyCode < 58) || ( 95 < event.keyCode && event.keyCode < 106 ))
			return;
	}

	event.returnValue = false;
}

 /*
 * 투찰 버튼 처리
*/
 // New Version ┐ 여기부터
function Go_G2B(){
	Go_G2B.Args = arguments;
	PopStatus	=	"left=50, top=0, width=1024, height=710, toolbar=no, scrollbars=yes, menubar=no, resizable=yes";
	Go_G2B.Window = window.open( "http://www.g2b.go.kr","Win",PopStatus );
	g2b_page		=	window.open("/ipchal/bid_info_popup.php","WinCorver",PopStatus);

	setTimeout( "Go_G2B.Init()", 500 );
}

Go_G2B.Init = function(){
	while( true ){
		if( Go_G2B.Window != null ){
			if( Go_G2B.Window.frames.length == 3 ) break;
		}
	}
	//Go_G2B.Window.frames[0].location.href="http://www.g2b.go.kr/main/pt_maj_login_new.jsp";
	Go_G2B.Window.frames[0].location.href="http://www.g2b.go.kr/new_main/html/main_top.html";
	Go_G2B.Window.frames[1].location.href="about:blank";
	setTimeout( "Go_G2B.Last()", 1500 );
}
//Num, Cha, Part, Noticet1, Noticet2, Opent1, Opent2
Go_G2B.Last = function(){
	var Num = Go_G2B.Args[0];
	var Cha = Go_G2B.Args[1];
	var Part = Go_G2B.Args[2];
	var Notice1 = Go_G2B.Args[3];
	var Notice2 = Go_G2B.Args[4];
	var Opent1 = Go_G2B.Args[5];
	var Opent2 = Go_G2B.Args[6];

	var urlAdd,urlPart;
	switch(Part) {
		case "0" :
			urlAdd = "http://www.g2b.go.kr:8091/construct/TA_NOJ_202s.jsp"; 
			urlPart = 2;
		break;
		case "1" :
			urlAdd = "http://www.g2b.go.kr:8091/service/TA_NOJ_302s.jsp";
			urlPart = 3;
		break;
		case "2" :
			urlAdd = "http://www.g2b.go.kr:8091/product/TA_NOJ_102s.jsp"; 
			urlPart = 1;
		break;
	}

	url = encodeURI( urlAdd+"?noticeDate1="+Notice1+"&noticeDate2="+Notice2+"&openbidDate1="+Opent1+"&openbidDate2="+Opent2+"&notice_num="+Num );

	Go_G2B.Window.frames[1].location.href="http://www.g2b.go.kr:8091/general_main.jsp?smenu="+urlPart+"&ssmenu=2&url="+url;
	g2b_page.close();
	Go_G2B.Window.focus();
}
Go_G2B.Window = null;
Go_G2B.Args = null;

// New Version ┘ 여기까지
var g2bwindow;

function g2bobjectload()
{
	var id = 'BID1_GoG2B';
	var classid='clsid:E6D88736-7652-4421-917C-9B7D3F1688AA';
	var codebase='http://www.bidall.co.kr/common/GoG2B.cab#version=1,0,0,4';

	document.write('<object id="'+id+'" width="0" height="0" classid="'+classid+'" codebase="'+codebase+'" style="display:none"></object>');
}

// 조달청 투찰가기..창열기 공공번호/차수/파트/게시일시/개찰일시
function	goBid1( Num, Cha, Part, Noticet1, Noticet2, Opent1, Opent2  )
{
   var navName = navigator.appName; //브라우져 이름...
   var brVer = navigator.userAgent;//브라우져 정보
   var brVerId = brVer.indexOf('MSIE');//브라우져 정보에서 'MSIE'라는 부분의 문자열
   brNum = brVer.substr(brVerId,8);//브라우져 버전('MSIE' 포함..)..
   brNum2 = brNum.substr(5,3)//브라우져 버번. 숫자만...
 
	switch(parseInt(Part)) {
		case 0 :
			urlAdd = "http://www.g2b.go.kr:8091/construct/TA_NOJ_202s.jsp?notice_num="+Num;
			urlPart = 2;
		break;
		case 1 :
			urlAdd = "http://www.g2b.go.kr:8091/service/TA_NOJ_302s.jsp?notice_num="+Num;
			urlPart = 3;
		break;
		case 2 :
			urlAdd = "http://www.g2b.go.kr:8091/product/TA_NOJ_102s.jsp?notice_num="+Num; 
			urlPart = 1;
		break;
	}

    //if (brNum2 == "8.0")
    //{
	//	window.open(urlAdd,'_g2b');
    //}
	//else 
    //{
        window.open('http://www.g2b.go.kr');
		window.open('/g2b.php?type='+urlPart+'&notice_num='+Num,'g2bmain');
        return;
	
        //g2bwindow = window.open('http://www.g2b.go.kr');

        if(g2bwindow)
        {
            //alert(g2bwindow);
            setTimeout('g2bwindow.location=urlAdd',1500); 
        }else{
            //alert('ie7');
            setTimeout("goBidf(urlAdd)",1500); 
        }
	
        if (navigator.appVersion.indexOf('MSIE 7.0') > -1)
        {
            window.open("http://www.g2b.go.kr");
            return;
        }
    //}

}
function goBidf(urlAdd)
{
	
	g2bwindow = window.open(urlAdd);
}

function gonggo_go( part, gonggoNum, Noticet1, Noticet2, Opent1, Opent2 )
{
	//var f	=	document.SEARCH_FORM2;

	var myForm = document.createElement( "FORM" );
	myForm.target = "main";
	myForm.method = "get";
	myForm.style.display = "none";

	myElement = document.createElement( "INPUT" );
	myElement.type = "TEXT";
	myElement.name = "notice_num";
	myElement.value = gonggoNum;
	
	myForm.appendChild( myElement );
	
	myElement = document.createElement( "INPUT" );
	myElement.type = "TEXT";
	myElement.name = "noticeDate1";
	myElement.value = Noticet1;
	
	myForm.appendChild( myElement );

	myElement = document.createElement( "INPUT" );
	myElement.type = "TEXT";
	myElement.name = "noticeDate2";
	myElement.value = Noticet2;
	
	myForm.appendChild( myElement );

	myElement = document.createElement( "INPUT" );
	myElement.type = "TEXT";
	myElement.name = "openbidDate1";
	myElement.value = Opent1;
	
	myForm.appendChild( myElement );

	myElement = document.createElement( "INPUT" );
	myElement.type = "TEXT";
	myElement.name = "openbidDate2";
	myElement.value = Opent2;
	
	myForm.appendChild( myElement );

	document.body.insertAdjacentElement( "beforeEnd", myForm );
	
	switch( part )
	{
		case 0 : 
			//myForm.notice_num.value	=	gonggoNum;
			myForm.action = "http://www.g2b.go.kr:8091/construct/TA_NOJ_202s.jsp"; 
		break;
		case 1 : 
			//myForm.notice_num.value	=	gonggoNum;
			myForm.action = "http://www.g2b.go.kr:8091/service/TA_NOJ_302s.jsp"; 
		break;
		case 2 : 
			//myForm.notice_num.value	=	gonggoNum;
			myForm.action = "http://www.g2b.go.kr:8091/product/TA_NOJ_102s.jsp"; 
		break;
	}	
	//alert( f.notice_num.value );
	myForm.submit();
	
}

// 투찰가기
function goBid2( Part, Num, Cha, Noticet1, Noticet2, Opent1, Opent2  )
{
	switch( Part )
	{
		case '0':
			g2b_base.frames[0].location.href = 'http://www.g2b.go.kr/new_main/html/main_top.html';
			g2b_base.frames[1].location.href = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=2&ssmenu=2&url=construct/TA_NOJ_201s.jsp";
			//g2b_base.frames[1].location.href = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=2&ssmenu=2";
			/*var f = document.SEARCH_FORM;
			f.notice_num.value = Num;
			f.action = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=2&ssmenu=2&url=construct/TA_NOJ_201s.jsp";
			f.submit();*/
			g2b_page.close();
			setTimeout("gonggo_go( 0,'"+Num+"','"+Noticet1+"','"+Noticet2+"','"+Opent1+"','"+Opent2+"')","1000");
		break;
		case '1':
			g2b_base.frames[0].location.href = 'http://www.g2b.go.kr/new_main/html/main_top.html';
			g2b_base.frames[1].location.href = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=3&ssmenu=2&url=service/TA_NOJ_301s.jsp";
			/*var f = document.SEARCH_FORM;
			f.notice_num.value = Num;
			f.action = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=3&ssmenu=2&url=service/TA_NOJ_301s.jsp";
			f.submit();*/
			g2b_page.close();
			setTimeout("gonggo_go( 1,'"+Num+"','"+Noticet1+"','"+Noticet2+"','"+Opent1+"','"+Opent2+"')","1000");
		break;
		case '2':
			g2b_base.frames[0].location.href = 'http://www.g2b.go.kr/new_main/html/main_top.html';
			g2b_base.frames[1].location.href = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=1&ssmenu=2&url=product/TA_NOJ_101s.jsp";
			/*var f = document.SEARCH_FORM;
			f.notice_num.value = Num;
			f.action = "http://www.g2b.go.kr:8091/general_main.jsp?smenu=1&ssmenu=2&url=product/TA_NOJ_101s.jsp";
			f.submit();
			*/
			g2b_page.close();
			setTimeout("gonggo_go( 2,'"+Num+"','"+Noticet1+"','"+Noticet2+"','"+Opent1+"','"+Opent2+"')","1000");
		break;
	}
}


function PopControl( Msg, Case, posX, posY ){
	if (posX == null) {posX = 0}
	if (posY == null) {posY= 0}
	PopControl.PopMessage( Msg, Case );
	document.body.onmousemove = function(){ PopControl.Move(posX, posY); };
}

function PopControl2( Msg, Case, posX, posY , tchk,tOrgan){
	if (posX == null) {posX = 0}
	if (posY == null) {posY= 0}

	if(tchk == 1) {  //투찰버튼
		if(document.boxForm.chkJoin.checked==true || document.boxForm.chkJoin.checked==false) {
			if(!document.boxForm.chkJoin.checked) {
				Msg = "신청확인 여부가 확인 되지 않았습니다.<br>신청확인 체크 란 을 확인해 주세요.";
				PopControl.PopMessage( Msg, Case );
				document.body.onmousemove = function(){ PopControl.Move(posX, posY); };
			}	
		}	
		else if(!document.boxForm.chkJoin[tOrgan].checked)  {
				Msg = "신청확인 여부가 확인 되지 않았습니다.<br>신청확인 체크 란 을 확인해 주세요.";
				PopControl.PopMessage( Msg, Case );
				document.body.onmousemove = function(){ PopControl.Move(posX, posY); };
		}	
	}
	else if(tchk==2) {  //등록버튼
		if(document.boxForm.chkJoin.checked==true || document.boxForm.chkJoin.checked==false) {
			if(!document.boxForm.chkJoin.checked) {
				Msg = "해당업체에 입찰등록 및 참가신청을 하신 후<br>반드시신청확인란에 체크해 주시기 바랍니다.";
				PopControl.PopMessage( Msg, Case );
				document.body.onmousemove = function(){ PopControl.Move(posX, posY); };
			}
		}	
		else if(!document.boxForm.chkJoin[tOrgan].checked) {
			Msg = "해당업체에 입찰등록 및 참가신청을 하신 후<br>반드시신청확인란에 체크해 주시기 바랍니다.";
			PopControl.PopMessage( Msg, Case );
			document.body.onmousemove = function(){ PopControl.Move(posX, posY); };
		}	
	}		

}


// 움직여주자.
PopControl.Move = function(posX, posY)
{
	if (posX == null) {posX = 0}
	if (posY == null) {posY= 0}
	
	popBox.style.pixelLeft = event.clientX+document.body.scrollLeft-110 + posX;
	popBox.style.pixelTop = event.clientY+document.body.scrollTop-270 + posY;
	popBox.style.display = "block";
}

// 팝업박스 닫기
PopControl2.Disable = function()
{
	popBox.style.display = 'none';
	document.body.onmousemove = null;
}

PopControl.Disable = function()
{
	popBox.style.display = 'none';
	document.body.onmousemove = null;
}

// 팝업박스에 들어갈 내용
PopControl.PopMessage = function( Msg, Case )
{
	switch( Case )
	{
		case 0:
			innerBuffer = "<table border='1' bordercolor='#9EB1CF' style='border-collapse:collapse;border:2px solid #9EB1CF' width='100%' cellpadding='2' cellspacing='0'>\n";	
			innerBuffer += "<tr>\n";
			innerBuffer += "<td><b><font color='#5071A3' align='center'>카테고리</font></b></td>\n";
			innerBuffer += "</tr>\n";
			innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>"+Msg+"</font></b></td></tr>\n";
			innerBuffer += "</table>\n";
			break;
		case 1:
			innerBuffer = "<table border='1' bordercolor='#9EB1CF' style='border-collapse:collapse;border:2px solid #9EB1CF' width='100%' cellpadding='2' cellspacing='0'>\n";	
			innerBuffer += "<tr>\n";
			innerBuffer += "<td><b><font color='#5071A3' align='center'>제한지역</font></b></td>\n";
			innerBuffer += "</tr>\n";
			innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>"+Msg+"</font></b></td></tr>\n";
			innerBuffer += "</table>\n";
			break;
		case 2:
			innerBuffer = "<table border='1' bordercolor='#9EB1CF' style='border-collapse:collapse;border:2px solid #9EB1CF' width='100%' cellpadding='2' cellspacing='0'>\n";	
			innerBuffer += "<tr>\n";
			innerBuffer += "<td><b><font color='#5071A3' align='center'>투찰확인</font></b></td>\n";
			innerBuffer += "</tr>\n";
			innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>"+Msg+"</font></b></td></tr>\n";
			innerBuffer += "</table>\n";
			break;
		case 3:
			innerBuffer = "<table border='1' bordercolor='#9EB1CF' style='border-collapse:collapse;border:2px solid #9EB1CF' width='100%' cellpadding='2' cellspacing='0'>\n";	
			innerBuffer += "<tr>\n";
			innerBuffer += "<td><b><font color='red' align='center'>신청확인</font></b></td>\n";
			innerBuffer += "</tr>\n";
			innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>"+Msg+"</font></b></td></tr>\n";
			innerBuffer += "</table>\n";
			break;
		case 4:
			innerBuffer = "<table border='1' bordercolor='#9EB1CF' style='border-collapse:collapse;border:2px solid #9EB1CF' width='100%' cellpadding='2' cellspacing='0'>\n";	
			innerBuffer += "<tr>\n";
			innerBuffer += "<td><b><font color='red' align='center'>신청확인</font></b></td>\n";
			innerBuffer += "</tr>\n";
			innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>"+Msg+"</font></b></td></tr>\n";
			innerBuffer += "</table>\n";
			break;
	}
	
	forPop.innerHTML = innerBuffer;
}



/**********************************************************************/

// 1순위 업체 위에 팝업
function CompanyInfo( BZnum, Person, Tel, addr ){ //사업자등록번호,대표자,전화,주소 
	
	CompanyInfo.PopMessage( BZnum, Person, Tel, addr );	
	CompanyInfo.ShowPopBox();

}

CompanyInfo.ShowPopBox = function()
{
	popBox.style.display = 'block';	//보이기
	// Y 위치
	if( (event.clientY+document.body.scrollTop - popBox.offsetHeight - 50 ) < document.body.scrollTop )
		popBox.style.pixelTop = document.body.scrollTop;
	else
		popBox.style.pixelTop = event.clientY+document.body.scrollTop - popBox.offsetHeight - 10;
	
	// X 위치
	if( (event.clientX+document.body.scrollLeft + 10 + popBox.offsetWidth) > document.body.clientWidth+document.body.scrollLeft )
		popBox.style.pixelLeft = document.body.clientWidth + document.body.scrollLeft - popBox.offsetWidth ;
	else
		popBox.style.pixelLeft = event.clientX+document.body.scrollLeft + 10;
}

CompanyInfo.Disable = function()
{
	popBox.style.display = 'none';
}

CompanyInfo.PopMessage = function( BZnum, Person, Tel, addr )
{
	
	if(BZnum){

		innerBuffer = "<table border='1' bordercolor='#9EB1CF' style='border-collapse:collapse;border:5px solid #9EB1CF' width='100%' cellpadding='2' cellspacing='0'>\n";	
		innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>사업자등록번호</font></b></td>\n";
		innerBuffer += "<td><b><font color='#5071A3' align='center'>"+BZnum+"</font></b></td>\n";
		innerBuffer += "</tr>\n";
		innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>대표자</font></b></td>\n";
		innerBuffer += "<td><b><font color='#5071A3' align='center'>"+ Person+"</font></b></td>\n";
		innerBuffer += "</tr>\n";
		innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>전화번호</font></b></td>\n";
		innerBuffer += "<td><b><font color='#5071A3' align='center'>"+Tel+"</font></b></td>\n";
		innerBuffer += "</tr>\n";
		innerBuffer += "<tr><td><b><font color='#5071A3' align='center'>주소</font></b></td>\n";
		innerBuffer += "<td><b><font color='#5071A3' align='center'>"+addr+"</font></b></td>\n";
		innerBuffer += "</tr>\n";
		innerBuffer += "</table>\n";
	
	}else{
	  innerBuffer = "";
	}

	forPop.innerHTML = innerBuffer;
}

CompanyInfo.sPercent = null;

/**********************************************************************/


function OpenRival( companyNumber ){
	if(companyNumber){
	window.open('gbs/rival_info.php?license='+companyNumber, '', 'width=950, height=600, scrollbars=1,left=20,top=20,resizable=1')
	}
}

/**********************************************************************/

/*			 프린트 처리 			*/
function printDiv()
{
	//document.setLocal.viewMode.value	=	viewObject1.innerHTML + viewObject2.innerHTML + viewObject3.innerHTML + viewObject4.innerHTML + viewObject5.innerHTML + viewObject6.innerHTML + viewObject7.innerHTML + viewObject8.innerHTML;
	document.setLocal.viewMode.value	=	viewObject1.innerHTML + viewObject2.innerHTML;
	document.setLocal.selMode.value = 3;
	document.setLocal.action = './viewMode.php';
	document.setLocal.submit()
		
}

function viewWord( ) //word 보기
{	
	//document.setLocal.viewMode.value = viewObject1.innerHTML + viewObject2.innerHTML + viewObject3.innerHTML + viewObject4.innerHTML + viewObject5.innerHTML + viewObject6.innerHTML + viewObject7.innerHTML + viewObject8.innerHTML;
	document.setLocal.viewMode.value	=	viewObject1.innerHTML + viewObject2.innerHTML;
	document.setLocal.selMode.value = 1;
	document.setLocal.action = './viewMode.php';
	document.setLocal.submit()
}

function viewExcel( ) //excel보기.
{	
	//document.setLocal.viewMode.value = viewObject1.innerHTML + viewObject2.innerHTML + viewObject3.innerHTML + viewObject4.innerHTML + viewObject5.innerHTML + viewObject6.innerHTML + viewObject7.innerHTML + viewObject8.innerHTML;
	document.setLocal.viewMode.value	=	viewObject1.innerHTML + viewObject2.innerHTML;
	document.setLocal.selMode.value = 2;
	document.setLocal.action = './viewMode.php';
	document.setLocal.submit()
}	

