package kr.co.mrbid1.svc.member.web.admin;

import java.util.Calendar;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.report.service.ReportService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 관리자 통계관리용 컨트롤러 
 *
 * @author PHJ
 * @since 2016. 3. 18.
 * @version 1.0
 * @see
 */
@Controller
@RequestMapping("/admin/report")
public class ReportController extends MrbidAbstarctController {
	@Resource(name = "reportService")
	private ReportService reportService;
 
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;

	/**
	 * 업체목록조회
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/member/reportList.do")
    public String weekList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		// 목록 데이터 조회
		if(StringUtils.isBlank(paramMap.getString("report_cd"))){
			paramMap.setParameter("report_cd","D");
			
			// 시작시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
				Calendar calendar = Calendar.getInstance();
				calendar.add(Calendar.DATE, -1);
				paramMap.setParameter("searchStartDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
			
			// 종료시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
				Calendar calendar = Calendar.getInstance();
				calendar.add(Calendar.DATE, -1);
				paramMap.setParameter("searchEndDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
		}
		
		ResultDataList resultList = reportService.getReportList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = reportService.getReportList(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		// 입찰 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		//사원목록
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		if(StringUtils.isBlank(paramMap.getString("excelYn"))){
			return processResultHelper.send(model, "/admin/report/memberReport");
		}else{
			return processResultHelper.send(model, "/admin/report/excel/memberReport");
		}
    }
	
	/**
	 * 영업부 콜 통계
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/member/callList")
    public String callList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("searchStartDay"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("searchStartDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("searchEndDay"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("searchEndDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		ResultDataList resultList = reportService.getCallList(paramMap);
		
		// 총 개수 조회
		paramMap.setParameter("countYN","Y");
		ResultDataList resultListTotal = reportService.getCallList(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotal.size());
		
		// 입찰 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		
		if(StringUtils.isBlank(paramMap.getString("excelYn"))){
			return processResultHelper.send(model, "/admin/report/callReport");
		}else{
			return processResultHelper.send(model, "/admin/report/excel/callReportExcel");
		}
    }
	
	@RequestMapping(value="/member/callForm")
    public String callForm(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("saveDay"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("saveDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		//영업담당자
		paramMap.setParameter("isStaff","Y");
		paramMap.setParameter("adminPart","12");
		model.addAttribute("businessManagerList",adminStaffService.getStaffSimpleList(paramMap));
		
		ResultDataList resultList = reportService.getCallList(paramMap);
		
		// 입찰 목록
		model.addAttribute("resultList", resultList);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, "/admin/report/callForm");
    }
	
	@RequestMapping(value="/member/callUpdate")
    public String callUpdate(HttpServletRequest request, Model model) {
		ParamMap paramMap = getParamMap(request);
		ProcessResultData processResultData = new ProcessResultData();
		
		String memberList[] = paramMap.getParameterValues("member_idx");
		
		for (String memberIdx : memberList) {
			paramMap.setParameter("mp_bidin_manager_idx",memberIdx);
			
			String count1 = "0";
			String count2 = "0";
			String count3 = "0";
			String count4 = "0";
			String count5 = "0";
			if (!StringUtils.isEmpty(paramMap.getString(memberIdx+"_count1"))){
				count1 = paramMap.getString(memberIdx+"_count1");
			}
			if (!StringUtils.isEmpty(paramMap.getString(memberIdx+"_count2"))){
				count2 = paramMap.getString(memberIdx+"_count2");
			}
			if (!StringUtils.isEmpty(paramMap.getString(memberIdx+"_count3"))){
				count3 = paramMap.getString(memberIdx+"_count3");
			}
			if (!StringUtils.isEmpty(paramMap.getString(memberIdx+"_count4"))){
				count4 = paramMap.getString(memberIdx+"_count4");
			}
			if (!StringUtils.isEmpty(paramMap.getString(memberIdx+"_count5"))){
				count5 = paramMap.getString(memberIdx+"_count5");
			}
			
			paramMap.setParameter("count1",count1);
			paramMap.setParameter("count2",count2);
			paramMap.setParameter("count3",count3);
			paramMap.setParameter("count4",count4);
			paramMap.setParameter("count5",count5);
			
			if (reportService.callUpdate(paramMap)) {
				processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			}else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
				processResultData.setCallback(JavaScriptUtil.historyBack());
			}
		}
		
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, processResultData);
		
	}
}
