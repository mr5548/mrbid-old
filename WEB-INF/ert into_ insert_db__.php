#!/usr/local/php/bin/php
<?php
//라이브러리
include "Lib.php";

//1. 로봇 - 로봇 서버 주소를 배열로 저장
$robotadres = array("115.68.13.54");

//배열에 저장된 주소를 하나씩 접속한다
foreach($robotadres as $robotaddr)
{
   /*************** bidok → bid1 *******************/
   //로봇 서버로부터 필요한 자료를 쿼리해서 가져온다
   include "get_bidok.php";

   /******************** DB 연결 ********************/

   $db_server = "115.68.13.54";//자료를 입력할 서버로 접속한다.
   $db_user = "bid1db";
   $db_pwd = "tjfakgozldgkfurn";
   $db_use = "NewBidin";
   //$db_use = "TestDB";

   $connect_1 = mysql_connect($db_server, $db_user, $db_pwd);
   $db = mysql_select_db($db_use, $connect_1);
   include "insert_db_req.php"; // 조달청 요청서

   //include "insert_db.php"; // 조달청 공고
   include "insert_db_t.php"; // 조달청 공고 (외부)
   include "insert_db_kep.php"; // 한전 공고
   include "insert_db_khnp.php"; // 한수원 공고
   include "insert_db_dpa.php"; // 국방부 공고
   include "insert_db_dpa_open.php"; // 국방부 공개수의 공고
   include "insert_db_ju.php";//주택공사 공고

   include "insert_db_korail.php";//철도공사 공고 *
   include "insert_db_kwater.php";//수자원공사 공고 *
   include "insert_db_airportic.php";//인천공항공사 공고 *
   include "insert_db_kra.php";//마사회 공고 * 
   include "insert_db_ktx.php";//철도시설공단 공고 *
   include "insert_db_fr.php"; //도로공사 공고

   //include "insert_db_ga.php"; // 조달청 개찰
   include "insert_db_ga_kep.php"; // 한전 개찰
   include "insert_db_ga_khnp.php"; // 한수원 개찰
   //include "insert_db_ga_dpa_open.php"; // 국방부 공개수의 개찰
   include "insert_db_ga_ju.php"; // 주택공사 개찰

   include "insert_db_ga_fr.php"; // 도로공사 개찰
   include "insert_db_ga_kra.php"; // 마사회 개찰
   include "insert_db_ga_korail.php"; //한국철도공사 개찰
   include "insert_db_ga_kwater.php"; //한국수자원공사 개찰
   include "insert_db_ga_ktx.php"; //한국수자원공사 개찰

   @mysql_close($connect_1);
   echo "최종업데이트 ".date("Y/m/d-H:i:s",time());
   echo "\n";
}


include "kep_gaechal_cn.php"; //한전 투찰업체 사업자번호 등록
//include "./mapper/main.php"; //새로운 매핑프로그램
?>
