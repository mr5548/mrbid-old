package kr.co.mrbid1.svc.payment.web.admin;

import java.io.UnsupportedEncodingException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.List;
import java.util.Locale;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;
import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;
import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.announcement.service.AnnouncementService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.MemberService;
import kr.co.mrbid1.svc.payment.service.PaymentService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;
import kr.co.mrbid1.cmm.config.Constants;

import org.apache.commons.lang.time.DateFormatUtils;

import kr.co.mrbid1.svc.util.CommonUtil;

/**
 * 
 * 결제관리용 컨트롤러
 * @author yeomisuk
 * @since 2014. 9. 15.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 9. 15.  yeomisuk          최초 생성
 * </pre>
 */
@Controller
@RequestMapping("/admin/payment")
public class PaymentController extends MrbidAbstarctController {

	@Resource(name = "paymentService")
	private PaymentService paymentService;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;

	@Resource(name = "memberService")
	private MemberService memberService;

	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;
	
	@Resource(name = "pointService")
	private PointService pointService;
	
	@Resource(name = "localInfoService")
	private LocalInfoService localInfoService;
	
	@Resource(name = "licenseService")
	private LicenseService licenseService;

	protected Logger logger = LogManager.getLogger(getClass());

	/**
	 * 결제관리 목록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/payManageList.do","/excel/payManageList.do"})
    public String payManageList(HttpServletRequest request, Model model) {

	
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		// 시작시간 초기화
		if (StringUtils.isEmpty(paramMap.getString("searchStartDay"))) {
			Calendar calendar = Calendar.getInstance();
			calendar.add(Calendar.MONTH, -3);
			
			paramMap.setParameter("searchStartDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}
		// 종료시간 초기화
		if (StringUtils.isEmpty(paramMap.getParameter("searchEndDay"))) {
			Calendar calendar = Calendar.getInstance();
			
			paramMap.setParameter("searchEndDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
		}

		//상세보기에서 초기화
		if("/admin/payment/payManageDetail.do".equals(request.getRequestURI())){
			paramMap.setParameter("limitFirst",0);
		}
		
		List<Integer> searchNaStatus = paramMap.getIntegerList("searchNaStatus");
		paramMap.setParameter("searchNaStatusList",searchNaStatus);
		
		//결제목록
		ResultDataList list =  paymentService.getPayList(paramMap);
		
		// 총 개수 조회
		int successBidListTotalCount = paymentService.getPayListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(successBidListTotalCount);
		
		paramMap.setParameter("searchNaStatusList",searchNaStatus);
		
		//결과목록
		model.addAttribute("resultList",list);
		
	
		//paging정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		//회원상태 콤보
		model.addAttribute("clientStatusList", CodeConstants.CLIENT_STATUS_TYPE_LIST);
		
		// 영업담당자 목록
		model.addAttribute("businessManagerList", adminStaffService.getBusinessManagerSimpleList());
		
		//분석담당자목록
		model.addAttribute("analysisManagerList",adminStaffService.getAnalysisManagerSimpleList());
		
		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());
		
		//업태
		model.addAttribute("clientKindTypelList", CodeConstants.CLIENT_KIND_TYPE_LIST);
		
        ParamMap localParamMap = new ParamMap();
		
		if(StringUtils.isNotBlank(paramMap.getString("searchLocal1")))
			localParamMap.put("local1", paramMap.getString("searchLocal1"));
		
		model.addAttribute("local2List",localInfoService.getLocal2SimpleList((StringUtils.isNotBlank(paramMap.getString("searchLocal1")))? paramMap.getString("searchLocal1") : null));
		
		if("건설".equals(paramMap.getString("searchMpKindType")))
			model.addAttribute("licenseList",licenseService.getLicenseListByPart(LicensePartType.facilities));
		else if("용역".equals(paramMap.getString("searchMpKindType")))
			model.addAttribute("licenseList",licenseService.getLicenseListByPart(LicensePartType.service));
		else if("구매".equals(paramMap.getString("searchMpKindType")))
			model.addAttribute("licenseList",licenseService.getLicenseListByPart(LicensePartType.purchase));
		

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		logger.debug(request.getRequestURI());
		String returnUrl = "/admin/payment/payManageList";
		
		//상세보기 화면인 경우 메모조회
		if("/admin/payment/payManageDetail.do".equals(request.getRequestURI())){
			//메모리스트
			ParamMap memoParamMap = new ParamMap();
			memoParamMap.put("mpNum", list.get(0).getString("mpNum"));
			
			model.addAttribute("memoList", memberService.getMemoList(memoParamMap));
			
			//포인트조회,2015-10-15
			ParamMap pointParamMap = new ParamMap();
			pointParamMap.put("mpNum", list.get(0).getString("mpNum"));
			pointParamMap.put("tpl_pay_seq", list.get(0).getString("seq"));
			model.addAttribute("pointList", pointService.getPointList(pointParamMap));

			returnUrl = "/admin/payment/payManageDetail";
		}else if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			returnUrl = "/admin/payment/excel_payManageList";
		}
		
		//총미수금 확인용
		paramMap.setParameter("excelYn","Y");
		ResultDataList list2 =  paymentService.getPayList(paramMap);
		model.addAttribute("list2",list2);

		return processResultHelper.send(model, returnUrl);
		
	}
	
	/**
	 * 결제관리 > 상세조회
	 * 2018-07-09
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/payManageDetail.do"})
    public String payManageDetail(HttpServletRequest request, Model model) {
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		ResultDataMap resultMap = paymentService.getPayDetail(paramMap);
		
		//결과목록
		model.addAttribute("resultMap",resultMap);
				
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);


		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		//수금담당자
		paramMap.setParameter("adminPart","1");
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
	
		
		//결제목록
		ResultDataList list =  paymentService.getBillDetail(paramMap);
		model.addAttribute("resultList",list);
	
		//수금메모 리스트
		model.addAttribute("memoList", paymentService.getMemoList(paramMap));
		
		//포인트조회,2015-10-15
		ParamMap pointParamMap = new ParamMap();
		pointParamMap.put("mpNum", resultMap.getString("mpNum"));
		pointParamMap.put("tpl_pay_seq", resultMap.getString("seq"));
		model.addAttribute("pointList", pointService.getPointList(pointParamMap));

		return processResultHelper.send(model, "/admin/payment/payManageDetail");
	}

	/**
	 * 결제 업체관리
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/payCompanyList.do")
    public String payCompanyList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		//결제목록
		ResultDataList list =  paymentService.getPayCompanyList(paramMap);
		// 총 개수 조회
		int totalCount = paymentService.getPayCompanyListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		//결과목록
		model.addAttribute("resultList",list);
		
	
		//paging정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		//회원상태 콤보
		model.addAttribute("clientStatusList", CodeConstants.CLIENT_STATUS_TYPE_LIST);
		

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			return processResultHelper.send(model, "/admin/payment/excel_payCompanyList");
		}else{
			return processResultHelper.send(model, "/admin/payment/payCompanyList");
		}
		
	}
	
	/**
	 * 영업인센티브 기초자료생성
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/salesMake.do")
    public String makeSalesPayList(HttpServletRequest request, Model model) {
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		paymentService.insertSalesIncentiveBase(paramMap);
		
		return null;
    
    }
	
	/**
	 * 월별 투찰개수 기초자료생성
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/make.do")
    public String makeAnalyzeMonth(HttpServletRequest request, Model model) {
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		paymentService.makeAnalyzeMonth(paramMap);
		
		return null;
    
    }
	
	/**
	 * 관리용 성과관리(영업인센티브)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/salesPayList.do")
    public String salesPayList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		//당월 계약회원목록
		if(StringUtils.isNotBlank(paramMap.getString("searchYearMonth"))){
			paramMap.put("searchStartDay", paramMap.getString("searchYearMonth") + "01");
		}else{
			
			Calendar calendar = Calendar.getInstance();
			SimpleDateFormat formatter = new SimpleDateFormat ( "yyyyMM", Locale.KOREA );

			//지급년월
			calendar.set( Calendar.YEAR, calendar.get(Calendar.YEAR));
			calendar.set( Calendar.MONTH, calendar.get(Calendar.MONTH)-1 );//지급월 -1
			paramMap.put("searchYearMonth", formatter.format ( calendar.getTime() ) );
			
			//조회 시작일 
			paramMap.put("searchStartDay", formatter.format ( calendar.getTime() ) + "01");

		}
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		//당월분
		paramMap.put("preMonthCheck", "N");
		model.addAttribute("resultList", paymentService.getSalesPayList(paramMap));

		
		//전월미지급분
		paramMap.put("preMonthCheck", "Y");
		model.addAttribute("preResultList", paymentService.getSalesPayList(paramMap));
		
		if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			return processResultHelper.send(model, "/admin/payment/excel_salesPayList");
		}else{
			return processResultHelper.send(model, "/admin/payment/salesPayList");
		}
		
	}
	

	
	/**
	 * 관리용 성과관리(낙찰인센티브)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/successPayList.do")
    public String successPayList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		Calendar calendar = Calendar.getInstance();
		SimpleDateFormat formatter = new SimpleDateFormat ( "yyyyMM", Locale.KOREA );
		
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));

		//지급년월
		calendar.set( Calendar.YEAR, calendar.get(Calendar.YEAR));
		calendar.set( Calendar.MONTH, calendar.get(Calendar.MONTH)-1 );//지급월 -1
		paramMap.put("searchYearMonth", formatter.format ( calendar.getTime() ) );
		
		//조회 시작일 
		paramMap.put("searchStartDay", formatter.format ( calendar.getTime() ) + "01");
		
		if(StringUtils.isNotBlank(paramMap.getString("searchYearMonth"))){
			paramMap.put("searchStartDay", paramMap.getString("searchYearMonth") + "01");
		}
		
		model.addAttribute("search", paramMap);
		model.addAttribute("resultList", paymentService.getSuccessPayList(paramMap));
		
		if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			return processResultHelper.send(model, "/admin/payment/excel_successPayList");
		}else{
			return processResultHelper.send(model, "/admin/payment/successPayList");
		}
		
	}
	
	
	/**
	 * 직원용 영업인센티브(영업팀)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/mySalesPayList.do")
    public String mySalesPayList(HttpServletRequest request, Model model) {

		ResultDataMap loginStaff = loginUserHelper.getAdminStaffInfo();

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		paramMap.put("searchAdminIdx", loginStaff.getString("idx"));
		
		//당월 계약회원목록
		if(StringUtils.isNotBlank(paramMap.getString("searchYearMonth"))){
			paramMap.put("searchStartDay", paramMap.getString("searchYearMonth") + "01");
		}else{
			
			Calendar calendar = Calendar.getInstance();
			SimpleDateFormat formatter = new SimpleDateFormat ( "yyyyMM", Locale.KOREA );

			//지급년월
			calendar.set( Calendar.YEAR, calendar.get(Calendar.YEAR));
			calendar.set( Calendar.MONTH, calendar.get(Calendar.MONTH)-1 );//지급월 -1
			paramMap.put("searchYearMonth", formatter.format ( calendar.getTime() ) );
			
			//조회 시작일 
			paramMap.put("searchStartDay", formatter.format ( calendar.getTime() ) + "01");

		}
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		//당월분
		paramMap.put("preMonthCheck", "N");
		model.addAttribute("resultList", paymentService.getSalesPayList(paramMap));

		
		//전월미지급분
		paramMap.put("preMonthCheck", "Y");
		model.addAttribute("preResultList", paymentService.getSalesPayList(paramMap));

		
		paramMap.put("searchSalesAdmin", loginStaff.getString("idx"));
		model.addAttribute("successBidResultList", paymentService.getSuccessPayList(paramMap));
		
		
		if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			return processResultHelper.send(model, "/admin/payment/excel_mySalesPayList");
		}else{
			return processResultHelper.send(model, "/admin/payment/mySalesPayList");
		}
	}
	/**
	 * 직원용 낙찰인센티브(분석팀)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/mySucessPayList.do")
    public String mySuccessBidPayList(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		Calendar calendar = Calendar.getInstance();
		SimpleDateFormat formatter = new SimpleDateFormat ( "yyyyMM", Locale.KOREA );

		//지급년월
		calendar.set( Calendar.YEAR, calendar.get(Calendar.YEAR));
		calendar.set( Calendar.MONTH, calendar.get(Calendar.MONTH)-1 );//지급월 -1
		paramMap.put("searchYearMonth", formatter.format ( calendar.getTime() ) );
		
		//조회 시작일 
		paramMap.put("searchStartDay", formatter.format ( calendar.getTime() ) + "01");
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		ResultDataMap loginStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("searchBidAdmin", loginStaff.getString("idx"));
		model.addAttribute("resultList", paymentService.getSuccessPayList(paramMap));
		
		
		if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			return processResultHelper.send(model, "/admin/payment/excel_mySuccessPayList");
		}else{
			return processResultHelper.send(model, "/admin/payment/mySuccessPayList");
		}
	}
	
	/**
	 * 결제정보 저장 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/payManage/save")
    public String savePayList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		
		ProcessResultData processResultData = new ProcessResultData();
		
		if (paymentService.savePayList(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/payment/myPayList");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
		
	}
	
	/**
	 * 결제 상세화면에서 기본정보 수정
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/payManage/payManageUpdate2")
    public String payManageUpdate2(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		
		ProcessResultData processResultData = new ProcessResultData();
		paramMap.setParameter("seq",paramMap.getParameter("ref_seq"));
		
		//수금메모 등록
		ResultDataMap loginStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", loginStaff.getString("idx"));
		paramMap.put("adminName", loginStaff.getString("name"));
		
		if(StringUtils.isNotBlank(paramMap.getString("bill_memo"))){
			paymentService.insertMemo(paramMap);
		}
		
		if(StringUtils.isEmpty(paramMap.getString("notice_date"))){
			paramMap.setParameter("notice_date",null);
		}
		
		if(StringUtils.isEmpty(paramMap.getString("pay_date"))){
			paramMap.setParameter("pay_date",null);
		}
		
		if(StringUtils.isEmpty(paramMap.getString("bill_date"))){
			paramMap.setParameter("bill_date",null);
		}
		
		if(StringUtils.isEmpty(paramMap.getString("due_date"))){
			paramMap.setParameter("due_date",null);
		}
		
		
		if (paymentService.updateStatus(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
		
	}
	/**
	 * 결제정보 삭제 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/payManage/delete")
    public String deletePayList(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		
		ProcessResultData processResultData = new ProcessResultData();
		
		if (paymentService.deletePayList(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/payment/myPayList");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
		
	}
	
	/**
	 * 수금메모삭제
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/payManage/deleteMemo")
    public String deleteMemo(HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		if (paymentService.deleteMemo(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
		
	}
	
	/**
	 * 비드컨트롤 PG결제목록
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value={"/bidPayList.do"})
    public String bidPayList(HttpServletRequest request, Model model) {

	
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		//결제목록
		ResultDataList list =  paymentService.getBidPayList(paramMap);
		// 총 개수 조회
		int successBidListTotalCount = paymentService.getBidPayListCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(successBidListTotalCount);
		
		//결과목록
		model.addAttribute("resultList",list);
		
	
		//paging정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		logger.debug(request.getRequestURI());
		String returnUrl = "/admin/payment/bidPayList";
		
		if(StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			returnUrl = "/admin/payment/excel_payManageList";
		}

		return processResultHelper.send(model, returnUrl);
		
	}
	
	/**
	 * 수금 완료 여부 (목록)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/payManageUpdate")
	public String payManageUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try {
			paymentService.updateStatus(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}


}
