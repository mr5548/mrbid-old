package kr.co.mrbid1.svc.analysis.web.front;


import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.analysis.service.VipAnalysisService;
import kr.co.mrbid1.svc.util.CommonUtil;

import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang.time.DateFormatUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;
import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;


@Controller
@RequestMapping("/vip")
public class VipAnalysisController extends MrbidAbstarctController {

	@Resource(name = "vipAnalysisService")
	private VipAnalysisService vipAnalysisService;
	
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;
	
	/**
	 * 분포조회 사용유무 확인
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException
	 */
	@RequestMapping(value="/check")
	public String phoneInsert(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		if(adminStaff==null){
			if (vipAnalysisService.getCount(paramMap)>0) {
				processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			}else{
				processResultData.setResultCodeType(ResultCodeType.ERROR_DATA);
			}
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * VIP 낙찰분석
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/vipMain","/vipLarge"})
	public String main( HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		String action = request.getRequestURI() ;
		String returnURL = "/front/vip/vip";
		paramMap.setParameter("searchLargeYn", "N");
		
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
		
		//사용자 로그인일때만 사용유무 체크
		if(adminStaff==null){
			if (vipAnalysisService.getCount(paramMap)<=0) {
				return processResultHelper.send(model,"/front/main/frontMain");
			}
		}
		
		//고액건
		if(StringUtils.equals("/vip/vipLarge.do" , action)){
			//paramMap.setParameter("vipLarge", "Y");
			paramMap.setParameter("searchLargeYn", "Y");
			returnURL = "/front/vip/vipLarge";
		}
		
		Calendar today = Calendar.getInstance();
		paramMap.setParameter("toYear", today.get(Calendar.YEAR));
		
		if(paramMap.getString("report_cd").isEmpty()){
			paramMap.setParameter("report_cd", "M");
		}
		
		if(paramMap.getString("viewType").isEmpty()){
			paramMap.setParameter("viewType", "list");
		}
		
		if(paramMap.getString("searchYear").isEmpty()){
			paramMap.setParameter("searchYear", today.get(Calendar.YEAR));
		}
		
		if(paramMap.getString("searchMonth1").isEmpty()){
			paramMap.setParameter("searchMonth1", DateFormatUtils.format(today, "yyyy-MM"));
		}
		
		if(paramMap.getString("searchMonth2").isEmpty()){
			paramMap.setParameter("searchMonth2", DateFormatUtils.format(today, "yyyy-MM"));
		}
		
		// 시작시간 초기화
		Calendar calendar = Calendar.getInstance();
		
		if (StringUtils.isEmpty(paramMap.getParameter("searchEndDay"))) {
			paramMap.setParameter("searchEndDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		if (StringUtils.isEmpty(paramMap.getParameter("searchStartDay"))) {
			paramMap.setParameter("searchStartDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		// 검색 시간 주기 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);

		/************************************************************************************************
		 * top 50개 list
		 ************************************************************************************************/
		paramMap.setParameter("limit",50);
		model.addAttribute("top50List", vipAnalysisService.getTopList(paramMap));
		
		//(차트)요일별데이터 목록
		if(paramMap.getString("searchEx").equals("Y")){
			//예외구간 2개로 구분
			paramMap.setParameter("weekDayChart1","Y");
			paramMap.setParameter("weekDayChart2","N");
			model.addAttribute("weekDayChart1", vipAnalysisService.getChartByWeekDay(paramMap));
			model.addAttribute("valueChart1", vipAnalysisService.getChartValue(paramMap));
			
			paramMap.setParameter("weekDayChart1","N");
			paramMap.setParameter("weekDayChart2","Y");
			model.addAttribute("weekDayChart2", vipAnalysisService.getChartByWeekDay(paramMap));
			model.addAttribute("valueChart2", vipAnalysisService.getChartValue(paramMap));
		}else{
			model.addAttribute("weekDayChart", vipAnalysisService.getChartByWeekDay(paramMap));
			model.addAttribute("valueChart", vipAnalysisService.getChartValue(paramMap));
		}
		
		// 기초 데이터 세팅
		setAnnouncementSearchComboList(paramMap, model);
		
		//요일별데이터 목록
		model.addAttribute("weekDayList", vipAnalysisService.getListByWeekDay(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model,returnURL);
	}	
	
	/**
	 * VIP 낙찰분석-발주처,지역별,면허별
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/vipSearch"})
	public String vipSearch( HttpServletRequest request, Model model, ParamMap paramMap) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		String action = request.getRequestURI() ;
		String returnURL = "/front/vip/vipSearch";
		
		ResultDataMap frontUser = loginUserHelper.getFrontUserInfo();
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("mpNum",frontUser.getString("mpNum"));
		
		//사용자 로그인일때만 사용유무 체크
		if(adminStaff==null){
			if (vipAnalysisService.getCount(paramMap)<=0) {
				return processResultHelper.send(model,"/front/main/frontMain");
			}
		}
		
		Calendar today = Calendar.getInstance();
		paramMap.setParameter("toYear", today.get(Calendar.YEAR));
		
		if(paramMap.getString("report_cd").isEmpty()){
			paramMap.setParameter("report_cd", "M");
		}
		
		if(paramMap.getString("viewType").isEmpty()){
			paramMap.setParameter("viewType", "list");
		}
		
		if(paramMap.getString("searchYear").isEmpty()){
			paramMap.setParameter("searchYear", today.get(Calendar.YEAR));
		}
		
		if(paramMap.getString("searchMonth1").isEmpty()){
			paramMap.setParameter("searchMonth1", DateFormatUtils.format(today, "yyyy-MM"));
		}
		
		if(paramMap.getString("searchMonth2").isEmpty()){
			paramMap.setParameter("searchMonth2", DateFormatUtils.format(today, "yyyy-MM"));
		}
		
		// 시작시간 초기화
		Calendar calendar = Calendar.getInstance();
		
		if (StringUtils.isEmpty(paramMap.getParameter("searchEndDay"))) {
			paramMap.setParameter("searchEndDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		if (StringUtils.isEmpty(paramMap.getParameter("searchStartDay"))) {
			paramMap.setParameter("searchStartDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		// 검색 시간 주기 목록
		model.addAttribute("searchTimeList", CodeConstants.ADMIN_ANNOUNCEMENT_SEARCH_TIME_LIST);
		
		if("O".equals(paramMap.getString("searchCode"))){
			//발주처별
			if (StringUtils.isEmpty(paramMap.getParameter("noticeOrgan"))) {
				paramMap.setParameter("noticeOrgan","1"); //초기값
			}
		}else if("LO".equals(paramMap.getString("searchCode"))){
			//지역별
			if (StringUtils.isEmpty(paramMap.getParameter("local1"))) {
				paramMap.setParameter("local1","0000"); //초기값
			}
		}else if("LI".equals(paramMap.getString("searchCode"))){
			//면허별
			if (StringUtils.isEmpty(paramMap.getParameter("license"))) {
				paramMap.setParameter("license","1"); //초기값
			}
		}

		/************************************************************************************************
		 * top 50개 list
		 ************************************************************************************************/
		paramMap.setParameter("limit",50);
		model.addAttribute("top50List", vipAnalysisService.getSearchTopList(paramMap));
		
		//(차트)요일별데이터 목록
		if(paramMap.getString("searchEx").equals("Y")){
			//예외구간 2개로 구분
			paramMap.setParameter("weekDayChart1","Y");
			paramMap.setParameter("weekDayChart2","N");
			model.addAttribute("weekDayChart1", vipAnalysisService.getSearchChartByWeekDay(paramMap));
			model.addAttribute("valueChart1", vipAnalysisService.getSearchChartValue(paramMap));
			
			paramMap.setParameter("weekDayChart1","N");
			paramMap.setParameter("weekDayChart2","Y");
			model.addAttribute("weekDayChart2", vipAnalysisService.getSearchChartByWeekDay(paramMap));
			model.addAttribute("valueChart2", vipAnalysisService.getSearchChartValue(paramMap));
		}else{
			model.addAttribute("weekDayChart", vipAnalysisService.getSearchChartByWeekDay(paramMap));
			model.addAttribute("valueChart", vipAnalysisService.getSearchChartValue(paramMap));
		}
		
		// 기초 데이터 세팅
		setAnnouncementSearchComboList(paramMap, model);
		
		//요일별데이터 목록
		model.addAttribute("weekDayList", vipAnalysisService.getSearchListByWeekDay(paramMap));
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model,returnURL);
	}	
	
	/**
	 * 자동금액 1순위 목록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/firstReal"})
	public String firstRealList(HttpServletRequest request, Model model) {

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -1);
			
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, "yyyy-MM"));
			
		}

		//분석담당자:테스트
		paramMap.setParameter("vipReal","vipReal");
		
		// 등급이 없을 경우 세팅
		paramMap.setParameter("position", 1);
		paramMap.setParameter("searchGrade","1"); //제시가순위
		//근사치 없을경우 10,000 세팅
		paramMap.setParameter("approxResultPrice", 10000);
		//최저하한가 없을경우 0 세팅
		paramMap.setParameter("lowResultPrice", 0);

		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		paramMap.setParameter("server_seq","4");
		ResultDataList firstApproxList = analysisMngService.getFrontFirstRealList(paramMap);
		
		// 총 개수 조회
		/*paramMap.put("countYN", "Y"); 
		ResultDataList countList = new ResultDataList();
		countList = analysisMngService.getAnalysisFirstApproxListReal(paramMap);
		int totalCount = countList.size();
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);*/
		
		// 입찰 목록
		model.addAttribute("firstApproxList", firstApproxList);
		
		// 페이지 정보
		//model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);

		return processResultHelper.send(model, "/front/vip/bidinformation");
	}
}
