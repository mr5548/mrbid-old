package kr.co.mrbid1.svc.member.web.admin;

import java.io.UnsupportedEncodingException;
import java.util.Calendar;
import java.util.Iterator;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.service.ApiService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.RivalMemberService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 관리자 회원관리용 컨트롤러 
 * 관리자중 level 0:최고관리자, 1:분석담당자
 * @author yeomisuk
 * @since 2014. 8. 13.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 8. 13.  yeomisuk          최초 생성
 * </pre>
 */
@Controller
@RequestMapping("/admin/member")
public class RivalMemberController extends MrbidAbstarctController {

	@Resource(name = "rivalMemberService")
	private RivalMemberService rivalMemberService;
 
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "localInfoService")
	private LocalInfoService localInfoService;

	@Resource(name = "licenseService")
	private LicenseService licenseService;
	
	@Resource(name = "apiService")
	private ApiService apiService;

	/**
	 * 경쟁업체목록조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rivalList.do")
    public String rivalList( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		if(StringUtils.equals(adminStaff.getString("partNum"), "12")){
			//영업관리자는 자기업체만 보여야 한다.(마케팅팀)
			paramMap.put("loginIdx", adminStaff.getString("idx"));
		}

		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		// 총 개수 조회
		int resultListTotalCount = rivalMemberService.getRivalListTotalCount(paramMap);

		// 목록 데이터 조회
		ResultDataList resultList = rivalMemberService.getRivalList(paramMap);

		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotalCount);
		
		// 경쟁사목록 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		
		//영업담당자목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());

		
		if(StringUtils.isNotBlank(paramMap.getString("searchLocal1"))){
			//local2List
			model.addAttribute("local2List",localInfoService.getLocalSigunguSimpleList(paramMap.getString("searchLocal1").substring(0,2)));
		}
		
		//건설사구분
		model.addAttribute("companyType", CodeConstants.COMPANY_TYPE);

		//경쟁사회원상태구분
		model.addAttribute("rivalStatus", CodeConstants.RIVAL_STATUS);
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		//면허리스트
//		model.addAttribute("licenseList",licenseService.getLicenseListByPart(LicensePartType.facilities));
		
	
		return processResultHelper.send(model, "/admin/member/rivalList");
    }
	
	/**
	 * 영업부 통화관리
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/callMemoList.do")
    public String callMemoList( HttpServletRequest request, Model model) {

		//파라메터
    	ParamMap paramMap = getParamMap(request);
    	ParamMap calParamMap = new ParamMap();
    	String returnURL = "/admin/member/callMemoList"; 
    		
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
        
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		if(StringUtils.isBlank(paramMap.getParameter("master"))){
			paramMap.put("adminIdx", adminStaff.getString("idx"));
		}
		
    	if(StringUtils.isBlank(paramMap.getParameter("dateStr"))){
    		Calendar calendar = Calendar.getInstance();
    		paramMap.setParameter("dateStr", DateFormatUtils.format(calendar, "yyyy-MM"));
    	}
    	
    	
    	Long millis = System.currentTimeMillis();
		
		model.addAttribute("nowtime", (Long)millis/1000);
		// 연도 초기화
		if (StringUtils.isEmpty(paramMap.getString("year"))) {
			paramMap.setParameter("year", DateFormatUtils.format(millis, "yyyy"));
			paramMap.setParameter("code", "init");
		}
		
		// 월 초기화
		if (StringUtils.isEmpty(paramMap.getString("month"))) {
			paramMap.setParameter("month", DateFormatUtils.format(millis, "MM"));
		}
		
		/*calParamMap.setParameter("year", paramMap.getInteger("year"));
		calParamMap.setParameter("month", paramMap.getInteger("month"));*/
		
		// 날짜 정보 조회
		ResultDataMap dailyInfo = adminStaffService.getMemoMonthCountInfo(paramMap);
		model.addAttribute("dailyInfo", dailyInfo);
    			
		// 목록
		ResultDataList resultList = adminStaffService.getCallMemoList(paramMap);
		
		// 목록
		model.addAttribute("resultList", resultList);
		
		// 파라미터맵 설정
		model.addAttribute("searchVO", paramMap);
		
		return processResultHelper.send(model, returnURL);
    }
	
	/**
	 * 로그인 메인 화면 팝업표시
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/callMemoListPopup.do")
    public String callMemoListPopup( HttpServletRequest request, Model model) {

		//파라메터
    	ParamMap paramMap = getParamMap(request);
    		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		if(StringUtils.isBlank(paramMap.getParameter("master"))){
			paramMap.put("adminIdx", adminStaff.getString("idx"));
		}
		
    	if(StringUtils.isBlank(paramMap.getParameter("todayStr"))){
    		Calendar calendar = Calendar.getInstance();
    		paramMap.setParameter("todayStr", DateFormatUtils.format(calendar, "yyyyMMdd"));
    	}
		
		// 목록
		ResultDataList resultList = adminStaffService.getCallMemoList(paramMap);
		
		// 목록
		model.addAttribute("resultList", resultList);
		
		// 파라미터맵 설정
		model.addAttribute("searchVO", paramMap);
		
		return processResultHelper.send(model, "/admin/member/popup/callMemoListPopup");
    }
	
	/**
	 * 영업부 통화관리 > 업체메모등록
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException
	 */
	@RequestMapping(value="/insertCall")
	public String memoCallInsert(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		paramMap.put("staffNm", adminStaff.getString("name"));
		paramMap.put("memoType", adminStaff.getInteger("partNum"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (adminStaffService.insertCallMemo(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	@RequestMapping(value="/updateCall")
	public String memoCallUpdate(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		paramMap.put("staffNm", adminStaff.getString("name"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (adminStaffService.updateCallMemo(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	@RequestMapping(value="/deleteCall")
	public String memoCallDelete(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		paramMap.put("staffNm", adminStaff.getString("name"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (adminStaffService.deleteCallMemo(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 경쟁업체목록조회
	 * 2023.03.13 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rivalList2.do")
    public String rivalList2( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		/*if(StringUtils.equals(adminStaff.getString("partNum"), "12")){
			//영업관리자는 자기업체만 보여야 한다.(마케팅팀)
			paramMap.put("loginIdx", adminStaff.getString("idx"));
		}*/

		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		// 총 개수 조회
		int resultListTotalCount = rivalMemberService.getRivalListTotalCount2(paramMap);

		// 목록 데이터 조회
		ResultDataList resultList = rivalMemberService.getRivalList2(paramMap);
		

		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotalCount);
		
		// 경쟁사목록 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		
		//영업담당자목록
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());

		
		if(StringUtils.isNotBlank(paramMap.getString("searchLocal1"))){
			//local2List
			model.addAttribute("local2List",localInfoService.getLocalSigunguSimpleList(paramMap.getString("searchLocal1").substring(0,2)));
		}
		
		//건설사구분
		model.addAttribute("companyType", CodeConstants.COMPANY_TYPE);
		
		//면허리스트
		model.addAttribute("licenseList",licenseService.getLicenseListByPart(LicensePartType.facilities));

		//경쟁사회원상태구분
		model.addAttribute("rivalStatus", CodeConstants.RIVAL_STATUS);
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		return processResultHelper.send(model, "/admin/member/rivalList2");
    }

	/**
	 * 업체수정전 View
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rivalModifyView.do")
    public String rivalModifyView(HttpServletRequest request, Model model) {
		
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		model.addAttribute("result", rivalMemberService.getRivalInfo(paramMap));
				
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));

		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		//건설사구분
		model.addAttribute("companyType", CodeConstants.COMPANY_TYPE);
		
		//경쟁사회원상태구분
		model.addAttribute("rivalStatus", CodeConstants.RIVAL_STATUS);
		
		//메모List
		model.addAttribute("memoList", rivalMemberService.getMemoList(paramMap));
		
		return processResultHelper.send(model, "/admin/member/rivalDetailForm");
	}	
	
	/**
	 * 업체수정전 View
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rivalModifyView2.do")
    public String rivalModifyView2(HttpServletRequest request, Model model) {
		
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		model.addAttribute("result", rivalMemberService.getRivalInfo2(paramMap));
				
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));

		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		//건설사구분
		model.addAttribute("companyType", CodeConstants.COMPANY_TYPE);
		
		//경쟁사회원상태구분
		model.addAttribute("rivalStatus", CodeConstants.RIVAL_STATUS);
		
		//메모List
		model.addAttribute("memoList", rivalMemberService.getMemoList(paramMap));
		
		//메모 등록 200개 제한
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		model.addAttribute("memoCount", rivalMemberService.getMemoCount(paramMap));
		
		return processResultHelper.send(model, "/admin/member/rivalDetailForm2");
	}
	
	/**
	 * 경쟁사관리 신규등록 화면
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rivalForm.do")
    public String rivalForm(HttpServletRequest request, Model model) {
		
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));

		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		//건설사구분
		model.addAttribute("companyType", CodeConstants.COMPANY_TYPE);
		
		//경쟁사회원상태구분
		model.addAttribute("rivalStatus", CodeConstants.RIVAL_STATUS);
		
		//메모List
		model.addAttribute("memoList", rivalMemberService.getMemoList(paramMap));
		
		// 접근성1 목록
		List<CommonCode> area1List = selectBoxHelper.getLocalSidoList();
		model.addAttribute("area1List", area1List);
		
		// 접근성 값이 있는 경우
//		if (noticeBase != null && StringUtils.isNotEmpty(noticeBase.getString("areaCode"))) {
//
//			String sido = StringUtils.substring(noticeBase.getString("areaCode"), 0, 2);
//			String sigungu = StringUtils.substring(noticeBase.getString("areaCode"), 2);
//			
//			logger.debug("sido : " + sido);
//			logger.debug("sigungu : " + sigungu);
//			
//			// 전국이 아닌 경우
//			if (!StringUtils.equals(sido, "00")) {
//
//				// 지역2 목록
//				List<CommonCode> area2List = selectBoxHelper.getLocalSigunguList(sido);
//				area2List.add(0, new CommonCode("", "전체"));
//				model.addAttribute("area2List", area2List);
//			}
//			
//			// 접근성1 값 세팅
//			model.addAttribute("areaCode1", sido + "00");
//			
//			// 접근성2 값 세팅
//			model.addAttribute("areaCode2", sido + sigungu);
//		}
		
		return processResultHelper.send(model, "/admin/member/rivalInsertForm");
	}
	
	@RequestMapping(value="/rivalForm2.do")
    public String rivalForm2(HttpServletRequest request, Model model) {
		
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));

		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		//건설사구분
		model.addAttribute("companyType", CodeConstants.COMPANY_TYPE);
		
		//경쟁사회원상태구분
		model.addAttribute("rivalStatus", CodeConstants.RIVAL_STATUS);
		
		//메모List
		//model.addAttribute("memoList", rivalMemberService.getMemoList(paramMap));
		
		// 접근성1 목록
		List<CommonCode> area1List = selectBoxHelper.getLocalSidoList();
		model.addAttribute("area1List", area1List);
				
		return processResultHelper.send(model, "/admin/member/rivalInsertForm2");
	}

	/**
	 * 경쟁사 기본정보 수정
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/updateRivalInfo")
    public String updateRivalInfo(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			rivalMemberService.updateTCompanyInfoNew(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalList.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	@RequestMapping(value="/updateRivalInfo2")
    public String updateRivalInfo2(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			rivalMemberService.updateTCompanyInfoNew2023(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalList2.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 영업자메모 문자발송
	 * 2023.02.01
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rival/memo2")
	public String smsMemo2(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		try {
			rivalMemberService.updateTCompanyInfoNew2023(paramMap);
			
			//관리자 정보에 등록된 번호로 문자보내기
			ResultDataMap resultMap = rivalMemberService.getAdminPhone(paramMap);
			String trPhone = "";
			if(resultMap!=null){
				trPhone = resultMap.getString("mobile").replaceAll("-", "");
			}
			
			if(trPhone.length()>0){
				ParamMap insertMap = new ParamMap();
	    		insertMap.setParameter("trMsg", paramMap.getString("memo"));
	    		insertMap.setParameter("trSenddate", paramMap.getString("sendDate")+" 09:00:00");
	    		insertMap.setParameter("trCallback","0314848878");
				insertMap.setParameter("trPhone",trPhone); 
	    		rivalMemberService.memoSmsSend(insertMap);
			}
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalList2.do");
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 경쟁사 기본정보 등록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/insertRivalInfo")
    public String insertRivalInfo(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("modify_id", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			String[] companyArr = null;
			
			if(!StringUtils.isEmpty(paramMap.getString("tempStr"))){
				companyArr = paramMap.getString("tempStr").split(",");
			}
			
			if(companyArr!=null){
				for (String companyInfo : companyArr) {
					String[] companyInfoArr = StringUtils.splitPreserveAllTokens(companyInfo, "|");
					if (companyInfoArr.length > 0) {
						ParamMap dataMap = new ParamMap();
						dataMap.setParameter("mp_c_name",companyInfoArr[0]);
						dataMap.setParameter("mp_busy_num",companyInfoArr[1]);
						dataMap.setParameter("mp_president",companyInfoArr[2]);
						dataMap.setParameter("mp_c_kind",StringUtils.trim(companyInfoArr[5])); //면허
						dataMap.setParameter("mp_manager_tel",companyInfoArr[6]); //전화번호
						
						String localStr = StringUtils.trim(companyInfoArr[3]); //지역
						String local1 = localStr.split(" ")[0];
						String local2 = "";
						if(localStr.split(" ").length>1) local2 = localStr.split(" ")[1];
						
						if(local1.equals("경상남도")) local1 = "경남";
						else if(local1.equals("경상북도")) local1 = "경북";
						else if(local1.equals("충청북도")) local1 = "충북";
						else if(local1.equals("충청남도")) local1 = "충남";
						else if(local1.equals("전라북도")) local1 = "전북";
						else if(local1.equals("전라남도")) local1 = "전남";
						else if(local1.equals("세종특별자치시")) local1 = "세종";
						else if(local1.equals("강원도")) local1 = "강원";
						else if(local1.equals("경기도")) local1 = "경기";
						else if(local1.equals("서울특별시")) local1 = "서울";
						else if(local1.equals("인천광역시")) local1 = "인천";
						else if(local1.equals("대구광역시")) local1 = "대구";
						else if(local1.equals("부산광역시")) local1 = "부산";
						else if(local1.equals("광주광역시")) local1 = "광주";
						else if(local1.equals("대전광역시")) local1 = "대전";
						else if(local1.equals("울산광역시")) local1 = "울산";
						else if(local1.equals("제주특별자치도")) local1 = "제주";
						else local1 = local1.substring(0,2);
						ParamMap localMap = new ParamMap();
						localMap.addParameter("local1", local1);
						localMap.addParameter("local2", "");
						
						ResultDataMap resultMap = localInfoService.getLocalInfo(localMap);
						String local1Code = "";
						if(resultMap!=null){
							local1Code = resultMap.getString("charCode");
						}
						dataMap.setParameter("mp_local1",local1Code);
						
						localMap.addParameter("local2", local2);
						ResultDataMap resultMap2 = localInfoService.getLocalInfo(localMap);
						String local2Code = "";
						if(resultMap2!=null){
							local2Code = resultMap2.getString("charCode");
						}
						dataMap.setParameter("mp_local2",local2Code);
						dataMap.setParameter("modify_id",adminStaff.getInteger("idx"));
						
						//중복 검색
				    	Boolean isDuplication = rivalMemberService.isDuplicationCompany(dataMap);
				    	if(!isDuplication){
				    		try {
				    			rivalMemberService.insertTCompanyInfoNew(dataMap);
							} catch (Exception e) {
								// TODO: handle exception
							}
				    		
				    	}
					}//end if
				}//end for
			}//end if
			else{
				//form 등록 저장
				//중복 검색
		    	Boolean isDuplication = rivalMemberService.isDuplicationCompany(paramMap);
		    	if(!isDuplication){
		    		try {
		    			rivalMemberService.insertTCompanyInfoNew(paramMap);
					} catch (Exception e) {
						// TODO: handle exception
					}
		    	}
			}
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalModifyView.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}	
	
	
	/**
	 * 경쟁사 기본정보 등록2
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/insertRivalInfo2")
    public String insertRivalInfo2(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("modify_id", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			String[] companyArr = null;
			
			if(!StringUtils.isEmpty(paramMap.getString("tempStr"))){
				companyArr = paramMap.getString("tempStr").split(",");
			}
			
			if(companyArr!=null){
				for (String companyInfo : companyArr) {
					String[] companyInfoArr = StringUtils.splitPreserveAllTokens(companyInfo, "|");
					if (companyInfoArr.length > 0) {
						ParamMap dataMap = new ParamMap();
						dataMap.setParameter("mp_c_name",companyInfoArr[0]);
						dataMap.setParameter("mp_busy_num",companyInfoArr[1]);
						dataMap.setParameter("mp_president",companyInfoArr[2]);
						dataMap.setParameter("mp_c_kind",StringUtils.trim(companyInfoArr[5])); //면허
						dataMap.setParameter("mp_manager_tel",companyInfoArr[6]); //전화번호
						
						String localStr = StringUtils.trim(companyInfoArr[3]); //지역
						String local1 = localStr.split(" ")[0];
						String local2 = "";
						if(localStr.split(" ").length>1) local2 = localStr.split(" ")[1];
						
						if(local1.equals("경상남도")) local1 = "경남";
						else if(local1.equals("경상북도")) local1 = "경북";
						else if(local1.equals("충청북도")) local1 = "충북";
						else if(local1.equals("충청남도")) local1 = "충남";
						else if(local1.equals("전라북도")) local1 = "전북";
						else if(local1.equals("전라남도")) local1 = "전남";
						else if(local1.equals("세종특별자치시")) local1 = "세종";
						else if(local1.equals("강원도")) local1 = "강원";
						else if(local1.equals("경기도")) local1 = "경기";
						else if(local1.equals("서울특별시")) local1 = "서울";
						else if(local1.equals("인천광역시")) local1 = "인천";
						else if(local1.equals("대구광역시")) local1 = "대구";
						else if(local1.equals("부산광역시")) local1 = "부산";
						else if(local1.equals("광주광역시")) local1 = "광주";
						else if(local1.equals("대전광역시")) local1 = "대전";
						else if(local1.equals("울산광역시")) local1 = "울산";
						else if(local1.equals("제주특별자치도")) local1 = "제주";
						else local1 = local1.substring(0,2);
						ParamMap localMap = new ParamMap();
						localMap.addParameter("local1", local1);
						localMap.addParameter("local2", "");
						
						ResultDataMap resultMap = localInfoService.getLocalInfo(localMap);
						String local1Code = "";
						if(resultMap!=null){
							local1Code = resultMap.getString("charCode");
						}
						dataMap.setParameter("mp_local1",local1Code);
						
						localMap.addParameter("local2", local2);
						ResultDataMap resultMap2 = localInfoService.getLocalInfo(localMap);
						String local2Code = "";
						if(resultMap2!=null){
							local2Code = resultMap2.getString("charCode");
						}
						dataMap.setParameter("mp_local2",local2Code);
						dataMap.setParameter("modify_id",adminStaff.getInteger("idx"));
						
						//중복 검색
				    	Boolean isDuplication = rivalMemberService.isDuplicationCompanyWeb(dataMap);
				    	if(!isDuplication){
				    		try {
				    			rivalMemberService.insertTCompanyInfoNewWeb(dataMap);
							} catch (Exception e) {
								// TODO: handle exception
							}
				    		
				    	}
					}//end if
				}//end for
			}//end if
			else{
				//form 등록 저장
				//중복 검색
		    	Boolean isDuplication = rivalMemberService.isDuplicationCompanyWeb(paramMap);
		    	if(!isDuplication){
		    		try {
		    			rivalMemberService.insertTCompanyInfoNewWeb(paramMap);
					} catch (Exception e) {
						// TODO: handle exception
					}
		    	}
			}
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalModifyView.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}	
	
	/**
	 * 경쟁사 삭제 처리
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/deleteRivalInfo")
    public String deleteRivalInfo(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("modify_id", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			rivalMemberService.deleteTCompanyInfoNew(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalModifyView.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 경쟁사 삭제 처리
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/deleteRivalInfo2")
    public String deleteRivalInfo2(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("modify_id", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			
			rivalMemberService.deleteTCompanyInfoNewWeb(paramMap);
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalModifyView.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 경쟁사 메모등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rivalMemoInsert")
	public String memoInsert(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		if (loginUserHelper.isAdminLogin()) {
			ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
			
			paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		}

		ProcessResultData processResultData = new ProcessResultData();
		
		if (rivalMemberService.insertMemo(paramMap)) {
			
			model.addAttribute("memoList", rivalMemberService.getMemoList(paramMap));

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/rivalModifyView.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	
	/**
	 * 경쟁사 메모등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/rival/memo/delete")
	public String deleteMemo(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		try {
				rivalMemberService.deleteMemo(paramMap);
	
				processResultData.setResultCodeType(ResultCodeType.SUCCESS);
				processResultData.setReturnUrl("/admin/member/rivalModifyView.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 경쟁사 투찰성향 팝업
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/popup/analysisCompetitor")
	public String getCompetitors(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		
		ProcessResultData processResultData = new ProcessResultData();
		
		if(StringUtils.isBlank(paramMap.getString("bizNum")) || paramMap.getString("bizNum").length() != 10){
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback("self.close();");
			processResultData.setMessage("잘못된 사업자 번호 입니다.");
			 
			return processResultHelper.send(model, processResultData);
			
		}else {

			/************************************************************************************************
			 * ParamMap 세팅
			 ************************************************************************************************/
			// 시작시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))
					|| StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
				
				Calendar calendar = Calendar.getInstance();

				paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));

				calendar.add(Calendar.DATE, -7);
				paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}

			String startTimeInfo = paramMap.getParameter("startTimeInfo");
			String endTimeInfo = paramMap.getParameter("endTimeInfo");

			// 시작시간 설정
			paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
			paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
			
			/************************************************************************************************
			 * 기본 데이터 설정
			 ************************************************************************************************/
		
			
			//excel or word 아닌경우 = 화면조회인 경우
			if(StringUtils.isBlank(paramMap.getString("mediaType"))){
				PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
				// 총 개수 조회
				int resultListTotalCount = rivalMemberService.getCountNoticeList(paramMap);
				
				// 총 개수 설정
				paginationInfo.setTotalRecordCount(resultListTotalCount);

				//총카테고리
				model.addAttribute("categoryList", rivalMemberService.getCategoryList(paramMap));
	
				//총지역
				model.addAttribute("localList", rivalMemberService.getLocalList(paramMap));
	
				// 페이지 정보
				model.addAttribute("paginationInfo", paginationInfo);
				// 페이지 사이즈 목록
				//model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
			
				// 기간 조회 조건 목록
				model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
			}

			// 경쟁사투찰성향 목록 목록
			model.addAttribute("resultList", rivalMemberService.getResultList(paramMap));
			
			//경쟁사 업체정보
			model.addAttribute("companyInfo", rivalMemberService.getRivalInfo(paramMap));

			//조회조건
			model.addAttribute("paramMap", paramMap);
	
		String jspPath = "/admin/member/popup/analysisCompetitor";
		if (StringUtils.equals(paramMap.getString("mediaType"), "excel") || StringUtils.equals(paramMap.getString("mediaType"), "word")) {
			jspPath = "/admin/member/popup/analysisCompetitorExcel" ;
		} 
			
			return processResultHelper.send(model, processResultData , jspPath);
		}
		
	}
	
	/**
	 * 경쟁사 투찰성향 팝업2
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/popup/analysisCompetitor2")
	public String getCompetitors2(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		
		ProcessResultData processResultData = new ProcessResultData();
		
		if(StringUtils.isBlank(paramMap.getString("bizNum")) || paramMap.getString("bizNum").length() != 10){
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback("self.close();");
			processResultData.setMessage("잘못된 사업자 번호 입니다.");
			 
			return processResultHelper.send(model, processResultData);
			
		}else {

			/************************************************************************************************
			 * ParamMap 세팅
			 ************************************************************************************************/
			// 시작시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))
					|| StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
				
				Calendar calendar = Calendar.getInstance();

				paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));

				calendar.add(Calendar.DATE, -7);
				paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}

			String startTimeInfo = paramMap.getParameter("startTimeInfo");
			String endTimeInfo = paramMap.getParameter("endTimeInfo");

			// 시작시간 설정
			paramMap.setParameter("startTime", CommonUtil.getStartTime(startTimeInfo));
			paramMap.setParameter("endTime", CommonUtil.getEndTime(endTimeInfo));
			
			/************************************************************************************************
			 * 기본 데이터 설정
			 ************************************************************************************************/
		
			//경쟁사 업체정보
			ResultDataMap companyInfo = rivalMemberService.getRivalInfoPop2(paramMap);
			model.addAttribute("companyInfo", companyInfo);
			
			//입찰정보
			if(paramMap.getString("tabType").equals("notice")){
				paramMap.setParameter("indstrytyCd",companyInfo.getString("indstrytyCd"));
				paramMap.setParameter("local1",companyInfo.getString("local1"));
				paramMap.setParameter("local2",companyInfo.getString("local2"));
			}
			
			//excel or word 아닌경우 = 화면조회인 경우
			if(StringUtils.isBlank(paramMap.getString("mediaType"))){
				PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
				
				//입찰정보
				if(paramMap.getString("tabType").equals("notice")){
					//건수확인
					paramMap.setParameter("mediaType","count");
					paginationInfo.setTotalRecordCount(rivalMemberService.getRivalInfoNotice(paramMap).size());
					paramMap.setParameter("mediaType","");
					
					//총카테고리
					if(StringUtils.isNotEmpty(paramMap.getString("indstrytyCd"))){
						model.addAttribute("categoryList", rivalMemberService.noticeCategoryListPop(paramMap));
					}
					
					//총지역
					if(StringUtils.isNotEmpty(paramMap.getString("local1"))){
						model.addAttribute("localList", rivalMemberService.getLocalListPop(paramMap));
					}
				}else{
					//1순위 조건
					if(paramMap.getString("tabType").equals("btn_1_search")){
						paramMap.setParameter("searchPosition","1");
					}
					
					
					// 총 개수 조회
					int resultListTotalCount = rivalMemberService.getCountNoticeList(paramMap);
			
					// 총 개수 설정
					paginationInfo.setTotalRecordCount(resultListTotalCount);
					
			
					//총카테고리
					model.addAttribute("categoryList", rivalMemberService.getCategoryList(paramMap));
					
					
					//총지역
					model.addAttribute("localList", rivalMemberService.getLocalList(paramMap));
					
				
				}
	
				// 페이지 정보
				model.addAttribute("paginationInfo", paginationInfo);
				// 페이지 사이즈 목록
				//model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
			
				// 기간 조회 조건 목록
				model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
			}
			
			//입찰정보
			if(paramMap.getString("tabType").equals("notice")){
				model.addAttribute("resultList", rivalMemberService.getRivalInfoNotice(paramMap));
			}else if(paramMap.getString("tabType").equals("btn_1_search")){
				
				model.addAttribute("resultList", rivalMemberService.getResultList(paramMap));
				
			}
			else{
				// 경쟁사투찰성향 목록 목록
				model.addAttribute("resultList", rivalMemberService.getResultList(paramMap));
			}
			
			//조회조건
			model.addAttribute("paramMap", paramMap);
	
		String jspPath = "/admin/member/popup/analysisCompetitor2";
		if (StringUtils.equals(paramMap.getString("mediaType"), "excel") || StringUtils.equals(paramMap.getString("mediaType"), "word")) {
			jspPath = "/admin/member/popup/analysisCompetitorExcel" ;
		} 
			
			return processResultHelper.send(model, processResultData , jspPath);
		}
		
	}
	
	/**
     * 전기업체정보>경쟁사관리 등록
     * @throws Exception
     */
    @RequestMapping(value="/getEcic")
    public void getEcic() throws Exception {
    	String debug = ""; //테스트 Y
    	
    	Calendar calendar = Calendar.getInstance();
    	String startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	String endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, 30);
    	
    	//전체페이지수 확인
    	String paramURL = "http://www.ecic.kr/AD/AD0101_01.jsp?SM_PROGRAMID=AD0101&BO_GROUPCODE=&BO_CODE=";
        Document doc = Jsoup.connect(paramURL).get();
    	
    	Elements titlesPage = doc.select("td");
    	String tempStr = titlesPage.get(57).getElementsByTag("span").text();
    	int totalPage = (int) Math.ceil(Double.parseDouble(tempStr)/15);
        
    	//페이지수만큼 목록정보 가져오기
    	for(int pageNo=1;pageNo<=totalPage; pageNo++){
            doc = Jsoup.connect(paramURL+"&page="+pageNo).get();
            Element titles = doc.select("tbody").get(20);
            
            Iterator<Element> iterElem = titles.getElementsByTag("tr").iterator();
            while(iterElem.hasNext()){
            	Elements titles2 = iterElem.next().getAllElements();
            	
            	if(titles2.size()>3){
            		ParamMap dataMap = new ParamMap();
	            	String mp_c_name = (titles2.get(3).getElementsByTag("a").text()); //업체명
	            	String mp_president = (titles2.get(4).getElementsByTag("td").text()); //대표자
	            	String addr = (titles2.get(5).getElementsByTag("td").text()); //주소
	            	String local1 = addr.split(" ")[0];
	            	String local2 = "";
	            	if(addr.split(" ").length>1) local2 = addr.split(" ")[1];
					
					if(local1.equals("경상남도")) local1 = "경남";
					else if(local1.equals("경상북도")) local1 = "경북";
					else if(local1.equals("충청북도")) local1 = "충북";
					else if(local1.equals("충청남도")) local1 = "충남";
					else if(local1.equals("전라북도")) local1 = "전북";
					else if(local1.equals("전라남도")) local1 = "전남";
					else if(local1.equals("세종특별자치시")) local1 = "세종";
					else if(local1.equals("강원도")) local1 = "강원";
					else if(local1.equals("경기도")) local1 = "경기";
					else if(local1.equals("서울특별시")) local1 = "서울";
					else if(local1.equals("인천광역시")) local1 = "인천";
					else if(local1.equals("대구광역시")) local1 = "대구";
					else if(local1.equals("부산광역시")) local1 = "부산";
					else if(local1.equals("광주광역시")) local1 = "광주";
					else if(local1.equals("대전광역시")) local1 = "대전";
					else if(local1.equals("울산광역시")) local1 = "울산";
					else if(local1.equals("제주특별자치도")) local1 = "제주";
					else local1 = local1.substring(0,2);
					ParamMap localMap = new ParamMap();
					localMap.addParameter("local1", local1);
					localMap.addParameter("local2", "");
					
					ResultDataMap resultMap = localInfoService.getLocalInfo(localMap);
					String local1Code = "";
					if(resultMap!=null){
						local1Code = resultMap.getString("charCode");
					}
					dataMap.setParameter("mp_local1",local1Code);
					
					localMap.addParameter("local2", local2);
					ResultDataMap resultMap2 = localInfoService.getLocalInfo(localMap);
					String local2Code = "";
					if(resultMap2!=null){
						local2Code = resultMap2.getString("charCode");
					}
					dataMap.setParameter("mp_local2",local2Code);
					
	            	String mp_bus_addr1 = addr.split(",")[0]; 
	            	String mp_bus_addr2 = "";
	            	if(addr.split(",").length>1) mp_bus_addr2 = addr.split(",")[1]; 
	            	String mp_manager_tel = (titles2.get(6).getElementsByTag("td").text()); //전화
	            	
					dataMap.setParameter("mp_c_name",mp_c_name);
					dataMap.setParameter("mp_president",mp_president);
					dataMap.setParameter("mp_bus_addr1",mp_bus_addr1);
					dataMap.setParameter("mp_bus_addr2",mp_bus_addr2);
					dataMap.setParameter("mp_manager_tel",mp_manager_tel);
					dataMap.setParameter("mp_c_kind","전기공사업");
					
					//중복 검색
			    	Boolean isDuplication = rivalMemberService.isDuplicationCompany(dataMap);
			    	if(!isDuplication){
			    		try {
			    			rivalMemberService.insertTCompanyInfoNew(dataMap);
						} catch (Exception e) {
							// TODO: handle exception
						}
			    	}/*else{
			    		try {
			    			rivalMemberService.updateTCompanyInfoNew2(dataMap);
						} catch (Exception e) {
							// TODO: handle exception
						}
			    	}*/
					
					
            	}
            }
    	}//end for 목록
    }
    
    /**
     * 대한기계설비건설협회>경쟁사관리 등록
     * @throws Exception
     */
    @RequestMapping(value="/getKmcca")
    public void getKmcca() throws Exception {
    	String debug = ""; //테스트 Y
    	
    	/*Calendar calendar = Calendar.getInstance();
    	String startDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	String endDt = DateFormatUtils.format(calendar, "yyyyMMdd");
    	calendar.add(Calendar.DATE, 30);*/
    	
    	//전체페이지수 확인
    	String paramURL = "http://www.kmcca.or.kr/ks/memberStatus/memberStatusList.do";
        Document doc = Jsoup.connect(paramURL).get();
    	
    	Elements titlesPage = doc.select("td");
    	String tempStr = titlesPage.get(1).text();
    	int totalPage = (int) Math.ceil(Double.parseDouble(tempStr)/10);
        
    	//페이지수만큼 목록정보 가져오기
    	for(int pageNo=1;pageNo<=totalPage; pageNo++){
            doc = Jsoup.connect(paramURL+"?pageIndex="+pageNo).get();
            Element titles = doc.select("tbody").get(1);
//            Elements titles = doc.select("tr");
            
            Iterator<Element> iterElem = titles.getElementsByTag("tr").iterator();
            while(iterElem.hasNext()){
            	Elements titles2 = iterElem.next().getAllElements();
            	
            	if(titles2.size()>3){
            		ParamMap dataMap = new ParamMap();
	            	String mp_c_name = (titles2.get(3).getElementsByTag("a").text()); //업체명
	            	String memberNo = titles2.get(3).getElementsByTag("a").attr("onclick").substring(10,titles2.get(3).getElementsByTag("a").attr("onclick").lastIndexOf("'"));
	            	String mp_president = (titles2.get(4).getElementsByTag("td").text()); //대표자
	            	String addr = (titles2.get(5).getElementsByTag("td").text()); //주소
	            	String mp_c_kind = (titles2.get(7).getElementsByTag("td").text()); //등록업종
	            	String local1 = addr.split(" ")[0];
	            	String local2 = "";
	            	if(addr.split(" ").length>1) local2 = addr.split(" ")[1];
					
					if(local1.equals("경상남도")) local1 = "경남";
					else if(local1.equals("경상북도")) local1 = "경북";
					else if(local1.equals("충청북도")) local1 = "충북";
					else if(local1.equals("충청남도")) local1 = "충남";
					else if(local1.equals("전라북도")) local1 = "전북";
					else if(local1.equals("전라남도")) local1 = "전남";
					else if(local1.equals("세종특별자치시")) local1 = "세종";
					else if(local1.equals("강원도")) local1 = "강원";
					else if(local1.equals("경기도")) local1 = "경기";
					else if(local1.equals("서울특별시")) local1 = "서울";
					else if(local1.equals("인천광역시")) local1 = "인천";
					else if(local1.equals("대구광역시")) local1 = "대구";
					else if(local1.equals("부산광역시")) local1 = "부산";
					else if(local1.equals("광주광역시")) local1 = "광주";
					else if(local1.equals("대전광역시")) local1 = "대전";
					else if(local1.equals("울산광역시")) local1 = "울산";
					else if(local1.equals("제주특별자치도")) local1 = "제주";
					else local1 = local1.substring(0,2);
					ParamMap localMap = new ParamMap();
					localMap.addParameter("local1", local1);
					localMap.addParameter("local2", "");
					
					ResultDataMap resultMap = localInfoService.getLocalInfo(localMap);
					String local1Code = "";
					if(resultMap!=null){
						local1Code = resultMap.getString("charCode");
					}
					dataMap.setParameter("mp_local1",local1Code);
					
					localMap.addParameter("local2", local2);
					ResultDataMap resultMap2 = localInfoService.getLocalInfo(localMap);
					String local2Code = "";
					if(resultMap2!=null){
						local2Code = resultMap2.getString("charCode");
					}
					dataMap.setParameter("mp_local2",local2Code);
					
	            	String mp_bus_addr1 = "";
	            	String mp_bus_addr2 = "";
	            	if(addr.indexOf("(")!=-1) {
	            		mp_bus_addr1 = addr.substring(0,addr.indexOf("(")); 
	            		mp_bus_addr2 = addr.substring(addr.indexOf("(")); 
	            	}else{
	            		mp_bus_addr1 = addr; 
	            	}
	            	
	            	
	            	String subURL = "http://www.kmcca.or.kr/ks/memberStatus/memberStatusDetail.do?memberNo="+memberNo;
	                Document docSub = Jsoup.connect(subURL).get();
	                Elements detail = docSub.select("td");
	                String mp_manager_tel = detail.get(4).text(); //전화
	                String mp_manager_fax = detail.get(5).text(); //fax번호
	                
					dataMap.setParameter("mp_c_name",mp_c_name);
					dataMap.setParameter("mp_president",mp_president);
					dataMap.setParameter("mp_bus_addr1",mp_bus_addr1);
					dataMap.setParameter("mp_bus_addr2",mp_bus_addr2);
					dataMap.setParameter("mp_manager_tel",mp_manager_tel);
					dataMap.setParameter("mp_c_kind",mp_c_kind);
					dataMap.setParameter("mp_manager_fax",mp_manager_fax);
					
					//중복 검색
			    	Boolean isDuplication = rivalMemberService.isDuplicationCompany(dataMap);
			    	if(!isDuplication){
			    		try {
			    			rivalMemberService.insertTCompanyInfoNew(dataMap);
						} catch (Exception e) {
							// TODO: handle exception
						}
			    	}/*else{
			    		try {
			    			rivalMemberService.updateTCompanyInfoNew2(dataMap);
						} catch (Exception e) {
							// TODO: handle exception
						}
			    	}*/
					
					
            	}
            }
    	}//end for 목록
    }

}
