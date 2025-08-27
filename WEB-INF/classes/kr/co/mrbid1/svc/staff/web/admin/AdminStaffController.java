package kr.co.mrbid1.svc.staff.web.admin;

import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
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
 * 
 *
 * @author yeomisuk
 * @since 2014. 11. 11.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 11. 11.  yeomisuk          최초 생성
 * </pre>
 */
@Controller
@RequestMapping("/admin/staff")
@SuppressWarnings({ "rawtypes", "unchecked" })
public class AdminStaffController extends MrbidAbstarctController {
    private static final Logger LOG = LogManager.getLogger(AdminStaffController.class);

    @Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;

    @RequestMapping(value="/adminStaffList.do")
    public String adminStaffList(HttpServletRequest request, Model model) throws Exception {

    	//파라메터
    	ParamMap paramMap = getParamMap(request);
        
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);

		//재직여부
        if(StringUtils.isBlank(paramMap.getParameter("adminExist"))){
        	paramMap.setParameter("adminExist","Y");
        }
        //소속 : 무조건 미래입찰연구소
        paramMap.setParameter("adminGroup","1");
        
    	PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
    	
    	//로그인일자-조화영 과장만 사용, 2022.5.17
    	if(StringUtils.isBlank(paramMap.getParameter("startDt"))){
    		Calendar calendar = Calendar.getInstance();
        	String toDay = DateFormatUtils.format(calendar, "yyyy-MM-dd");
        	paramMap.setParameter("startDt", toDay);
        	paramMap.setParameter("endDt",toDay);
    	}
    	
		// 사원목록 데이터 조회
		ResultDataList resultList = adminStaffService.getAdminStaffList(paramMap);
		// 총 개수 조회
		int resultListTotalCount = adminStaffService.getAdminStaffListTotalCount(paramMap);


		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotalCount);

		// 사원 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("searchVO", paramMap);
		
		//소속조회
		model.addAttribute("adminGroupList", adminStaffService.getAdminGroup(paramMap));
		//부서조회
		model.addAttribute("adminPartList", adminStaffService.getAdminPart(paramMap));
		
		model.addAttribute("adminLevel", selectBoxHelper.getMenuAuthGroupList());


		return processResultHelper.send(model, "/admin/staff/adminStaffList");
    }
    


    @RequestMapping(value="/adminStaffDetail.do")
    public String adminStaffDetail(  HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		//사원정보조회
        model.addAttribute("detail", adminStaffService.getStaffSimpleInfo(paramMap));

        //소속조회
		model.addAttribute("adminGroupList", adminStaffService.getAdminGroup(paramMap));
		
		//default 기본소속 - 미래입찰(1)로 세팅
		paramMap.put("adminGroup", 1) ;
		
		//부서조회
		model.addAttribute("adminPartList", adminStaffService.getAdminPart(paramMap));
		
		//직급정보
		model.addAttribute("positionList", CodeConstants.ADMIN_POSITION_LIST);
        
		model.addAttribute("idx", paramMap.getString("idx"));
		// 파라미터맵 설정
		model.addAttribute("searchVO", paramMap);

		model.addAttribute("adminLevel", selectBoxHelper.getMenuAuthGroupList());
		
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
        return processResultHelper.send(model, "/admin/staff/adminStaffDetail");
    }
    
    
    

    @RequestMapping(value="/adminStaffUpdate")
    public String adminStaffUpdate(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		//사원정보 수정
		ProcessResultData processResultData = new ProcessResultData();
		
	
		try {
			
			adminStaffService.modifyAdminStaff(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		
		return processResultHelper.send(model, processResultData);
    }

    /**
     * 퇴사처리
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminStaffRetire")
    public String adminStaffRetire( HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		model.addAttribute("idx", paramMap.getString("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (adminStaffService.adminStaffRetire(paramMap) ) {
			//고객관리 영업담당자 관리자로 수정, 2022-2-28 관리부요청
			adminStaffService.updateClient(paramMap);
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/staff/adminStaffList.do");
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		
		return processResultHelper.send(model, processResultData);
   }
    
    
    /**
     * 부서조회
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminPart")
    public String adminGroup(  HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		//부서조회
		model.addAttribute("adminPartList", adminStaffService.getAdminPart(paramMap));

		ProcessResultData processResultData = new ProcessResultData();
		
		processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		processResultData.setReturnUrl("/admin/staff/adminStaffList.do");

		return processResultHelper.send(model, processResultData);
    }
     
    /**
     * 사원 삭제
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminStaffDelete")
    public String adminStaffDelete( HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		model.addAttribute("idx", paramMap.getString("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		//고객관리 영업담당자 관리자로 수정
		if (adminStaffService.updateClient(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/staff/adminStaffList.do");
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		if (adminStaffService.adminStaffDelete(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/staff/adminStaffList.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
   }

    /**
     * 부서목록
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminPartList.do")
    public String adminPartList(HttpServletRequest request, Model model) throws Exception {

    	//파라메터
        ParamMap paramMap = new ParamMap(request);
        
        //소속 : 무조건 미래입찰연구소
        paramMap.setParameter("adminGroup","1");
       	
		// 부서 목록
		model.addAttribute("resultList", adminStaffService.getAdminPart(paramMap));
		
       return processResultHelper.send(model, "/admin/staff/adminPartList");
     }
    
    /**
     * 부서명변경
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminPartUpdate")
    public String adminPartUpdate(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		try {
			
			adminStaffService.modifyAdminPart(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 부서삭제
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminPartDelete")
    public String adminPartDelete(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
	
		try {
			
			adminStaffService.deleteAdminPart(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		
		return processResultHelper.send(model, processResultData);
    }
    @RequestMapping(value="/adminPartInsert")
    public String adminPartInsert(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
 		
		ProcessResultData processResultData = new ProcessResultData();
	
		try {
			
			adminStaffService.insertAdminPart(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		
		return processResultHelper.send(model, processResultData);
    }

    
    /**
     * 인증번호 조회
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAuthNumber.do")
    public String adminAuthNumber(HttpServletRequest request, Model model) throws Exception {

    	ResultDataMap detail = adminStaffService.getAccessAuthNumber();
    	
    	if(detail != null)
    		detail.put("authCount",adminStaffService.getCountAccessAuthNumber());
        
        model.addAttribute("detail", detail);

        return processResultHelper.send(model, "/admin/staff/adminAuthNumber");
    }
   
    /**
     * 인증번호 삭제
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAuthNumberDelete")
    public String adminAuthNumberDelete(HttpServletRequest request, Model model) throws Exception {
		ProcessResultData processResultData = new ProcessResultData();
	
		try {
			
			adminStaffService.deleteAuthNumberDelete();
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 인증번호 생성
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAuthNumberUpdate")
    public String adminAuthNumberUpdate(HttpServletRequest request, Model model) throws Exception {
		ProcessResultData processResultData = new ProcessResultData();
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
	
		try {
			
			adminStaffService.modifyAuthNumberUpdate(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 전자결재진행
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAppList.do")
    public String adminAppList(HttpServletRequest request, Model model) throws Exception {

    	//파라메터
    	ParamMap paramMap = getParamMap(request);
    	String returnURL = "/admin/staff/adminApprovalList"; 
    	
    	//인수함 목록
    	if(StringUtils.isNotBlank(paramMap.getParameter("subTab"))){
			returnURL = "/admin/staff/adminApprovalSubList"; 
    	}
    		
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
        
    	PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
    	
    	if(StringUtils.isBlank(paramMap.getParameter("startDt"))){
    		Calendar calendar = Calendar.getInstance();
        	calendar.add(Calendar.DATE, -7);
        	paramMap.setParameter("startDt", DateFormatUtils.format(calendar, "yyyy-MM-dd"));
        	
        	calendar.add(Calendar.DATE, 21);
        	paramMap.setParameter("endDt",DateFormatUtils.format(calendar, "yyyy-MM-dd"));
        	
    	}
    	
    	if (StringUtils.equals(paramMap.getString("printYn"), "Y")||StringUtils.equals(paramMap.getString("excelYn"), "Y")) {
			List<String> chkReloadList = paramMap.getStringList("chkReload");
			if(chkReloadList!=null){
				paramMap.setParameter("chkReloadList",chkReloadList);
			}
		}
    	
    	if (StringUtils.equals(paramMap.getString("printYn"), "Y")){
    		returnURL = "/admin/staff/excel/adminAppDetailExcel"; 
    	}else if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
    		returnURL = "/admin/staff/excel/adminAppDetailExcel2"; 
    	}else if(StringUtils.equals(paramMap.getString("excelYn"), "L")){
    		returnURL = "/admin/staff/excel/adminApprovalListExcel"; 
    		paramMap.setParameter("count","Y");
    	}
    	
    	ParamMap calParamMap = new ParamMap();
    	Long millis = System.currentTimeMillis();
		
		model.addAttribute("nowtime", (Long)millis/1000);
		// 연도 초기화
		if (StringUtils.isEmpty(paramMap.getString("year"))) {
			paramMap.setParameter("year", DateFormatUtils.format(millis, "yyyy"));
			calParamMap.setParameter("code", "init");
		}
		
		// 월 초기화
		if (StringUtils.isEmpty(paramMap.getString("month"))) {
			paramMap.setParameter("month", DateFormatUtils.format(millis, "MM"));
		}
		
		calParamMap.setParameter("year", paramMap.getInteger("year"));
		calParamMap.setParameter("month", paramMap.getInteger("month"));
		
		// 날짜 정보 조회
		ResultDataMap dailyInfo = adminStaffService.getAdminAppMonthCountInfo(calParamMap);
		model.addAttribute("dailyInfo", dailyInfo);
    			
		// 목록
		ResultDataList resultList = adminStaffService.getAdminAppList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("count","Y");
		ResultDataList resultListTotalCount = adminStaffService.getAdminAppList(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotalCount.size());

		// 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("searchVO", paramMap);
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		model.addAttribute("appCodeList", CodeConstants.APP_CODE_LIST); //전자결재 문서 구분 코드
		
		return processResultHelper.send(model, returnURL);
		
    }
    
    //인수상태 등록
    @RequestMapping(value="/updateAppSubTake")
    public String updateAppSubTake(HttpServletRequest request, Model model) throws Exception {
    	//파라메터
    	ParamMap paramMap = getParamMap(request);
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			List<String> chkReloadList = paramMap.getStringList("chkReload");
			if(chkReloadList!=null){
				paramMap.setParameter("chkReloadList",chkReloadList);
				//adminStaffService.updateAdminAppTake(paramMap);
			}
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
		}
		
		return processResultHelper.send(model, processResultData);
    }
    	
    
    /**
     * 전자결재 등록
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAppDetail.do")
    public String adminAppDetail(  HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		model.addAttribute("appCodeList", CodeConstants.APP_CODE_LIST); //전자결재 문서 구분 코드
		
		if(StringUtils.isBlank(paramMap.getParameter("appCode"))){
			paramMap.setParameter("appCode","1"); //근태신청서 기본값
		}
		
		//사원정보조회
        model.addAttribute("detail", adminStaffService.getStaffAppInfo(paramMap));
        model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));

		model.addAttribute("idx", paramMap.getString("idx"));
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		model.addAttribute("adminLevel", selectBoxHelper.getMenuAuthGroupList());
        return processResultHelper.send(model, "/admin/staff/adminAppDetail");
    }
    
    /**
     * 전자결재 등록
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAppUpdate")
    public String adminAppUpdate(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("Admin_Idx", adminStaff.getString("idx")); //작성자
		paramMap.setParameter("partName", adminStaff.getString("adminPartName")); //작성부서
		paramMap.setParameter("position", adminStaff.getString("position")); //직위	
		paramMap.setParameter("adminName", adminStaff.getString("name")); //작성자 이름
		
		ParamMap searchMap = new ParamMap();
		searchMap.setParameter("idx", adminStaff.getString("confirm0"));
		ResultDataMap staffMap = adminStaffService.getStaffSimpleInfo(searchMap);
		if(staffMap!=null){
			paramMap.setParameter("confirm0", staffMap.getString("name")); //결재담당
		}
		
		searchMap.setParameter("idx", adminStaff.getString("confirm1"));
		staffMap = adminStaffService.getStaffSimpleInfo(searchMap);
		if(staffMap!=null){
			paramMap.setParameter("confirm1", staffMap.getString("name")); //과장,차장
		}
			
		if("74".equals(adminStaff.getString("confirm2"))){
			paramMap.setParameter("confirm2", "박은광"); //부장
		}
		
		if("4".equals(adminStaff.getString("confirm3"))){
			paramMap.setParameter("confirm3", "현성식"); //이사
		}
		
		if("3".equals(adminStaff.getString("confirm4"))){
			paramMap.setParameter("confirm4", "오영문학"); //대표이사
		}
		
		
		//사원정보 수정
		ProcessResultData processResultData = new ProcessResultData();
		
	
		try {
			adminStaffService.adminAppUpdate(paramMap);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 승인처리
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAppConfirm")
    public String adminAppConfirm(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		//paramMap.setParameter("Admin_Idx", adminStaff.getString("idx")); //작성자
		
		//사원정보 수정
		ProcessResultData processResultData = new ProcessResultData();
		model.addAttribute("searchVO", paramMap);
		
		if (adminStaffService.adminAppUpdate(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/staff/adminAppList.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 전자결재 삭제
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAppDel")
    public String adminAppDel(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("delAdminIdx", adminStaff.getString("idx")); //작성자
		
		//사원정보 수정
		ProcessResultData processResultData = new ProcessResultData();
		
		if (adminStaffService.adminAppDelete(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/staff/adminAppList.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 전자결재 취소
     * @param request
     * @param model
     * @return
     * @throws Exception
     */
    @RequestMapping(value="/adminAppCancel")
    public String adminAppCancel(HttpServletRequest request, Model model) throws Exception {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("cancelAdminIdx", adminStaff.getString("idx")); //작성자
		
		//사원정보 수정
		ProcessResultData processResultData = new ProcessResultData();
		
		if (adminStaffService.adminAppCancel(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/staff/adminAppList.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
    }
    
    /**
     * 전자결재 통계
     * @param request
     * @param model
     * @return
     */
    @RequestMapping("/adminAppSumList")
	public String adminAppSumList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 기간검색 초기화
		int interval = 12;
		if (StringUtils.isEmpty(paramMap.getParameter("searchMonth"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("searchMonth", DateFormatUtils.format(calendar, "yyyy-MM"));
			paramMap.setParameter("interval",interval);
		}else{
			interval = paramMap.getInteger("interval");
		}		
		
		Calendar calendar = Calendar.getInstance();
		String searchMonth = paramMap.getString("searchMonth"); //종료월
		calendar.set(Integer.parseInt(searchMonth.split("-")[0]),Integer.parseInt(searchMonth.split("-")[1]),0);
		paramMap.setParameter("searchYear", DateFormatUtils.format(calendar, "yyyy"));
		calendar.add(Calendar.MONTH, -interval);
		paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM")); //시작월
		
		ArrayList<String> monList = new ArrayList<String>();
		monList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
		for(int i=0; i<interval; i++){
			calendar.add(Calendar.MONTH, 1);
			monList.add(DateFormatUtils.format(calendar, "yyyy-MM"));
		}

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회			
		ResultDataList adminSumList = adminStaffService.getAdminSumList(paramMap); //신청자목록
		ResultDataList adminSumList2 = adminStaffService.getAdminSumList2(paramMap); //합계목록
		ResultDataList appMonthList = adminStaffService.getAdminAppMonthList(paramMap); //월별
		
		model.addAttribute("adminSumList", adminSumList);
		model.addAttribute("adminSumList2", adminSumList2);
		model.addAttribute("appMonthList", appMonthList);
		
		model.addAttribute("monList", monList);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		String returnURL = "/admin/staff/adminAppSumList";
				
		return processResultHelper.send(model, returnURL);
	}
}
