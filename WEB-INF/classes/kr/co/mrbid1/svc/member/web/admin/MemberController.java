package kr.co.mrbid1.svc.member.web.admin;

import java.io.UnsupportedEncodingException;
import java.util.Calendar;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.config.Constants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.analysis.service.AnalysisCompanyService;
import kr.co.mrbid1.svc.analysis.service.AnalysisMngService;
import kr.co.mrbid1.svc.common.service.LocalInfoService;
import kr.co.mrbid1.svc.common.service.PointService;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.MemberService;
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
import anselm.core.process.exception.ProcessResultException;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.IpUtil;
import anselm.core.util.JavaScriptUtil;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

/**
 * 관리자 회원관리용 컨트롤러 
 *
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
public class MemberController extends MrbidAbstarctController {

	@Resource(name = "memberService")
	private MemberService memberService;
 
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;

	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "localInfoService")
	private LocalInfoService localInfoService;

	@Resource(name = "licenseService")
	private LicenseService licenseService;
	
	@Resource(name = "analysisCompanyService")
	private AnalysisCompanyService analysisCompanyService;
	
	@Resource(name = "pointService")
	private PointService pointService;
	
	@Resource(name = "analysisMngService")
	private AnalysisMngService analysisMngService;

	/**
	 * 업체목록조회(팝업레이어용)
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/popup/clientList")
    public String clientListLayer( HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);

		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);

		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.setParameter("server_seq",adminStaff.getString("serverSeq"));
		
		// 총 개수 조회
		int resultListTotalCount = memberService.getClientListTotalCount(paramMap);
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(resultListTotalCount);

		// 목록 데이터 조회
		ResultDataList resultList = memberService.getClientList(paramMap);
		
		// 입찰 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		return processResultHelper.send(model, "/admin/member/popup/clientList");
    }

	/**
	 * 업체목록조회
	 * 
	 * @param approved : approved(고객관리,종료예정업체 mp_pay='Y'), noneApproved(회원신청관리 mp_pay='N')
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{approved}/clientList.do")
    public String clientList(@PathVariable String approved, HttpServletRequest request, Model model) {

		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);
		
		//회원신청관리인 경우만 파라메터 setting
		if("noneApproved".equals(approved)){
			paramMap.setParameter("searchMpPay", "N");
		}
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		int searchMpbidinManagerIdx = adminStaff.getInteger("idx");
		
		//영업당당자 로그인시는 자기 업체만 보여야한다.(유병수 팀장제외) //2015.08.02
		if(adminStaff.getInteger("partNum") == 12 && !"0809".equals(adminStaff.getString("idNum")) ){
			//검색어로 검색하는 경우는 제한없도록 함. 2015.10.05 
			if(!(StringUtils.isNotBlank(paramMap.getString("searchType"))&&StringUtils.isNotBlank(paramMap.getString("searchKeyword")))){
				paramMap.setParameter("searchSalesManagerIdx", searchMpbidinManagerIdx);
			}
		}
		
		paramMap.setParameter("partNum", adminStaff.getInteger("partNum"));


		// 페이지 사이즈 목록
		model.addAttribute("recordCountPerPageList", CodeConstants.RECORD_COUNT_PER_PAGE_LIST);
		
		//관리자(정지)업체 클릭시 상태는 '정지' 조건, 2022-11-30
		if("Y".equals(paramMap.getParameter("adminCheck"))){
			paramMap.setParameter("searchMpStat","Stop");
		}
		
		if(!StringUtils.equals(paramMap.getString("excelYn"), "Y")){
			// 총 개수 조회
			int resultListTotalCount = memberService.getClientListTotalCount(paramMap);
			// 총 개수 설정
			paginationInfo.setTotalRecordCount(resultListTotalCount);
		}

		// 목록 데이터 조회	
		ResultDataList resultList = memberService.getClientList(paramMap);
		
		 for (ResultDataMap resultMap : resultList) {
			 paramMap.setParameter("mpNum",resultMap.getString("mpNum"));
			 //투찰율-전달기준
		    ResultDataList fullList = pointService.getFulFillList3(paramMap);
		  
		    int t_cnt = fullList.size(); //총공고수
		    int t_yes = 0;
		    int t_rate = 0;
		    for (ResultDataMap fullMap : fullList) {
	    		if(fullMap.getString("tfl_fulfill_chk").equals("2")){
	    			t_yes = t_yes+1;
	    		}
	    	}
		    
		    t_rate = (int)Math.floor(((float)t_yes / (float)t_cnt)  * 100);
		    
		    resultMap.put("t_rate", t_rate);
		    
		    ResultDataList hstList = memberService.getClientHstCount(paramMap);
		    for (ResultDataMap hstMap : hstList) {
		    	resultMap.put("count_r", hstMap.get("countR"));
		    }
		 }
		
		
		// 입찰 목록
		model.addAttribute("resultList", resultList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);
		
		//사원목록
		paramMap.setParameter("isStaff","Y");
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		//분석담당자목록
		model.addAttribute("analysisManagerList",adminStaffService.getAnalysisManagerSimpleList());

		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());
		
		//회원상태 콤보
		model.addAttribute("clientStatusList", CodeConstants.CLIENT_STATUS_TYPE_LIST);

		//업태
		model.addAttribute("clientKindTypelList", CodeConstants.CLIENT_KIND_TYPE_LIST);

		//가입목적
		model.addAttribute("clientLevelList", CodeConstants.CLIENT_MP_LEVEL_LIST);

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
		
		model.addAttribute("approved",approved);
		
		if(StringUtils.isBlank(paramMap.getString("excelYn"))){
			return processResultHelper.send(model, "/admin/member/clientList");
		}else{
			return processResultHelper.send(model, "/admin/member/excel/clientList");
		}
    }

	/**
	 * 업체상세보기
	 * @param approved : approved(고객관리 mp_pay='Y'), noneApproved(회원신청관리 mp_pay='N')
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{approved}/clientDetail.do")
    public String clientDetail(@PathVariable String approved, HttpServletRequest request, Model model) {
		
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap result =  memberService.getClient(paramMap);
		
		ResultDataMap memberList = (ResultDataMap) result.get("base");
				
		model.addAttribute("result", result.get("base"));
		model.addAttribute("siljukList", result.get("siljukList"));
		//model.addAttribute("licenseSiljukList", result.get("licenseSiljukList"));

		model.addAttribute("phoneList", result.get("phoneList"));
		
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		
		// 관리부 메모 조회
		model.addAttribute("exeMemoList", result.get("exeMemoList"));
				
		// 분석부 메모 조회
		model.addAttribute("analysisMemoList", result.get("analysisMemoList"));
		
		// 영업부 메모 조회
		model.addAttribute("businessMemoList", result.get("businessMemoList"));

		// 분석 업체 계약 목록 조회
		model.addAttribute("contractList", analysisCompanyService.getAnalysisCompanyContractList(paramMap));
		
		// 분석 업체 미낙찰 목록 조회
		paramMap.setParameter("mpId",memberList.getString("mpId"));
		model.addAttribute("bidNotList", analysisCompanyService.getAnalysisCompanyBidNotList(paramMap));
		paramMap.setParameter("bidNotTotalPrice",analysisCompanyService.getAnalysisCompanyBidNotListTotalPrice(paramMap));
		
		// 분석 업체 낙찰 목록 조회
		ParamMap successBidparamMap = new ParamMap();
		successBidparamMap.setParameter("mpNum", memberList.getInteger("mpNum"));
		successBidparamMap.setParameter("noPage","Y");
		model.addAttribute("bidList", analysisMngService.getAnalysisSuccessBidStatusList(successBidparamMap));
		paramMap.setParameter("bidTotalPrice",analysisMngService.getAnalysisSuccessBidStatusListTotalPrice(successBidparamMap));
		
		//포인트 정보 조회, 2015.10.05
		model.addAttribute("pointInfo", pointService.select_tb_bidmember_info(paramMap));
		
		//회원상태 변경 count
		model.addAttribute("memberHstCount", memberService.getClientHstCount(paramMap));
		
		model.addAttribute("approved",approved);
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		return processResultHelper.send(model, "/admin/member/clientDetailView");
	}
	
	/**
	 * 업체수정전 View
	 * @param approved : approved(고객관리 mp_pay='Y'), noneApproved(회원신청관리 mp_pay='N')
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{approved}/clientModifyView.do")
    public String clientModifyView(@PathVariable String approved, HttpServletRequest request, Model model) {
		
		//파라메터세팅
		ParamMap paramMap = getParamMap(request);
		ResultDataMap result =  memberService.getClient(paramMap);
				
		model.addAttribute("result", result.get("base"));
		model.addAttribute("siljukList", result.get("siljukList"));
		//model.addAttribute("licenseSiljukList", result.get("licenseSiljukList"));
		model.addAttribute("memoList", result.get("memoList"));
		model.addAttribute("phoneList", result.get("phoneList"));
		
		//사원목록
		model.addAttribute("staffList",adminStaffService.getStaffSimpleList(paramMap));
		//회원상태 콤보
		model.addAttribute("clientStatusList", CodeConstants.CLIENT_STATUS_TYPE_LIST);
		//업태
		model.addAttribute("clientKindTypelList", CodeConstants.CLIENT_KIND_TYPE_LIST);
		//가입목적
		model.addAttribute("clientLevelList", CodeConstants.CLIENT_MP_LEVEL_LIST);
		//분석서비스신청여부
		model.addAttribute("mpAskSerList", CodeConstants.MP_ASK_SER_LIST);
		
		//면허
		model.addAttribute("licenseList",licenseService.getLicenseNameListByPart(LicensePartType.facilities));
		
		model.addAttribute("approved",approved);
		// 파라미터맵 설정
		model.addAttribute("search", paramMap);

		return processResultHelper.send(model, "/admin/member/clientDetailForm");
	}	
	
	/**
	 * 고객정보수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{approved}/clientUpdate")
	public String clientUpdate(@PathVariable String approved,HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 관리자 로그인 된 상태인 경우
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		paramMap.setParameter("tpl_ip",IpUtil.getIpFromRequest(request));
		
		paramMap.setParameter("serveSeq",adminStaff.getString("serverSeq"));
		
		if (memberService.updateClient(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/"+approved+"/clientDetail.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 회원상태 변경이력
	 * @param approved
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{approved}/clientUpdateHst")
	public String clientUpdateHst(@PathVariable String approved,HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		
		// 관리자 로그인 된 상태인 경우
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (memberService.updateClientHst(paramMap)) {

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/member/"+approved+"/clientDetail.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 회원상태이력삭제
	 * @param approved
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/{approved}/clientDeleteHst")
	public String clientDeleteHst(@PathVariable String approved,HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		ProcessResultData processResultData = new ProcessResultData();
		
		try{
			memberService.deleteMemberHst(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);

		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 고객 메모등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException 
	 */
	@RequestMapping(value="/memo/insert")
	public String memoInsert(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		paramMap.put("staffNm", adminStaff.getString("name"));
		paramMap.put("memoType", adminStaff.getInteger("partNum"));
		
		//이하연씨 하드코딩
		if("227".equals(adminStaff.getInteger("idx"))){
			paramMap.put("memoType", "2");
		}

		ProcessResultData processResultData = new ProcessResultData();
		
		if (memberService.insertMemo(paramMap)) {
			
			model.addAttribute("memoList", memberService.getMemoList(paramMap));

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	@RequestMapping(value="/memo/update")
	public String memoUpdate(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("adminIdx", adminStaff.getInteger("idx"));
		paramMap.put("staffNm", adminStaff.getString("name"));
		paramMap.put("memoType", adminStaff.getInteger("partNum"));
		
		//이하연씨 하드코딩
		if("227".equals(adminStaff.getInteger("idx"))){
			paramMap.put("memoType", "2");
		}

		ProcessResultData processResultData = new ProcessResultData();
		
		if (memberService.updateMemo(paramMap)) {
			
			model.addAttribute("memoList", memberService.getMemoList(paramMap));

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 고객 메모삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException 
	 */
	@RequestMapping(value="/memo/delete")
	public String memoDelete(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try{

			memberService.deleteMemo(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);

		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
		
	}
	
	/**
	 * 고객 메모 전체삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException 
	 */
	@RequestMapping(value="/memo/allDelete")
	public String memoDeleteAll(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try{

			memberService.deleteMemoByMpNum(paramMap); 

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);

		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
		
	}

	/**
	 * 고객 전화번호 등록
	 * 
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException 
	 */
	@RequestMapping(value="/phone/insert")
	public String phoneInsert(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("staffNm", adminStaff.getString("name"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (memberService.insertPhone(paramMap)) {
			
			model.addAttribute("phoneList", memberService.getPhoneList(paramMap));

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 회원상태변경이력 상세조회
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException
	 */
	@RequestMapping(value="/getClientHst")
	public Model getClientHst(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		//회원상태 변경이력(정지,진행)
		model.addAttribute("memberHst", memberService.getClientHst(paramMap));

		
		return model;
	}

	/**
	 * 고객 전화번호 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException 
	 */
	@RequestMapping(value="/phone/update")
	public String phoneUpdate(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		// 관리자 로그인 된 상태인 경우
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		paramMap.put("staffNm", adminStaff.getString("name"));

		ProcessResultData processResultData = new ProcessResultData();
		
		if (memberService.updatePhone(paramMap)) {
			
			model.addAttribute("phoneList", memberService.getPhoneList(paramMap));

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 고객 메모삭제
	 * 
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException 
	 */
	@RequestMapping(value="/phone/delete")
	public String phoneDelete(HttpServletRequest request, Model model) throws UnsupportedEncodingException {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		try{
			memberService.deletePhone(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);

		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setMessage(pre.getMessage());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
		
	}
	
	/**
	 * 면허별 실적 삭제
	 * @param request
	 * @param model
	 * @return
	 * @throws UnsupportedEncodingException
	 */
	@RequestMapping(value="/licenseDelete")
	public String licenseDelete(HttpServletRequest request, Model model)  {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		
		if (memberService.deleteLicenseResult(paramMap)) {
			
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			//processResultData.setReturnUrl("/admin/member/"+approved+"/clientDetail.do");
			
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	/**
	 * 지역별 회원사 현황 count
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/areaList")
	public String clientListBySido(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		
		paramMap.setParameter("ltype", LicensePartType.facilities.getCode());
		
		model.addAttribute("paramMap", paramMap);
		model.addAttribute("resultList", memberService.getClientListBySido(paramMap));
		
		

		return processResultHelper.send(model, "/admin/member/areaList");
		
	}

	/**
	 * 지역별 회원사 상세
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/area/detail")
	public String clientDetailSido(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		
		model.addAttribute("paramMap", paramMap);
		model.addAttribute("resultList", memberService.getClientDetailSido(paramMap));
		model.addAttribute("licenseList",licenseService.getLicenseListByPart(LicensePartType.facilities));

		return "/admin/member/ajax/areaDetailAjax";
		
	}

	/**
	 * 면허별 회원사 현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/licenseList")
	public String clientListByLicenseCategory(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("ltype", LicensePartType.facilities.getCode());

		model.addAttribute("paramMap", paramMap);
		
		// 목록 데이터 조회
		if(StringUtils.isBlank(paramMap.getString("report_cd"))){
			paramMap.setParameter("report_cd","W");
			
			// 시작시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
				Calendar calendar = Calendar.getInstance();
				calendar.add(Calendar.DATE, -7);
				paramMap.setParameter("searchStartDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
			
			// 종료시간 초기화
			if (StringUtils.isEmpty(paramMap.getParameter("endTimeInfo"))) {
				Calendar calendar = Calendar.getInstance();
				paramMap.setParameter("searchEndDay", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			}
		}
		
		model.addAttribute("resultList", memberService.getClientListByLicenseCategory(paramMap));
		
		return processResultHelper.send(model, "/admin/member/licenseList");
		
	}
	
	/**
	 * 지역별>면허별>공고수 확인
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/licenseList2")
	public String clientListByLicenseCategory2(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("ltype", LicensePartType.facilities.getCode());
		
		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());

		model.addAttribute("paramMap", paramMap);
		
		// 목록 데이터 조회
		model.addAttribute("resultList", memberService.getTNoticeByLicenseCategory2(paramMap));
		
		return processResultHelper.send(model, "/admin/member/licenseList2");
		
	}
	
	/**
	 * 세이버매트릭스>영업
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/licenseList3")
	public String clientListByLicenseCategory3(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
			calendar.add(Calendar.MONTH, -3);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		paramMap.setParameter("ltype", LicensePartType.facilities.getCode());
		
		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());

		model.addAttribute("paramMap", paramMap);
		
		//영업자 초기화
		/*if (StringUtils.isEmpty(paramMap.getParameter("businessManagerIdx"))) {
			paramMap.setParameter("businessManagerIdx","1");
		}*/
		
		//영업자별 전체목록
		model.addAttribute("resultTopSum", memberService.getClientListByLicenseCategoryTopSum(paramMap)); //총계,이름기준
		model.addAttribute("resultTop", memberService.getClientListByLicenseCategoryTop(paramMap));
		
		// 상세목록 합계
		paramMap.setParameter("resultListTopSum","Y");
		model.addAttribute("resultListTopSum", memberService.getClientListByLicenseCategoryTopSum(paramMap)); //총계,지역기준
		model.addAttribute("resultListTop", memberService.getClientListByLicenseCategory3(paramMap));
		
		// 영업담당자 목록
		List<CommonCode> businessManagerList = selectBoxHelper.getBusinessManagerList();
		businessManagerList.add(0, new CommonCode("", "전체"));
		model.addAttribute("businessManagerList", businessManagerList);
		
		//면허목록
		List<CommonCode> categoryList = selectBoxHelper.getLicenseList("facilities",false);
		model.addAttribute("categoryList", categoryList);
		
		return processResultHelper.send(model, "/admin/member/licenseList3");
		
	}
	
	/**
	 * 세이버매트릭스>영업자 개별지표
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/licenseList4")
	public String licenseList4(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		
		if (StringUtils.isEmpty(paramMap.getParameter("startTimeInfo"))) {
			Calendar calendar = Calendar.getInstance();
			paramMap.setParameter("endTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
			
			calendar.add(Calendar.MONTH, -3);
			paramMap.setParameter("startTimeInfo", DateFormatUtils.format(calendar, Constants.DATE_FORMAT));
		}
		
		paramMap.setParameter("ltype", LicensePartType.facilities.getCode());
		
		//local1List
		model.addAttribute("local1List",localInfoService.getLocalSidoSimpleList());

		model.addAttribute("paramMap", paramMap);
		
		// 상세목록 합계
		paramMap.setParameter("resultListTopSum","Y");
		model.addAttribute("resultListAll", memberService.getClientListAll(paramMap)); //총계,지역기준
		model.addAttribute("resultListTopSum", memberService.getClientListByLicenseCategoryTopSum(paramMap)); //총계,지역기준
		model.addAttribute("resultListTop", memberService.getClientListByLicenseCategory4(paramMap));
		
		// 영업담당자 목록
		List<CommonCode> businessManagerList = selectBoxHelper.getBusinessManagerList();
		businessManagerList.add(0, new CommonCode("", "전체"));
		model.addAttribute("businessManagerList", businessManagerList);
		
		//면허목록
		List<CommonCode> categoryList = selectBoxHelper.getLicenseList("facilities",false);
		model.addAttribute("categoryList", categoryList);
		
		return processResultHelper.send(model, "/admin/member/licenseList4");
		
	}
	
	/**
	 * 세이버매트릭스 회원사 현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/license/detail2")
	public String clientDetailByLicenseCategory2(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);

		model.addAttribute("resultList", memberService.getClientDetailByLicenseCategory2(paramMap));
		
		model.addAttribute("paramMap", paramMap);

		return  "/admin/member/ajax/licenseDetailAjax";
		
	}
	
	/**
	 * 면허별 회원사 현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/license/detail")
	public String clientDetailByLicenseCategory(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		paramMap.setParameter("ltype", LicensePartType.facilities.getCode());

		model.addAttribute("resultList", memberService.getClientDetailByLicenseCategory(paramMap));
		
		model.addAttribute("paramMap", paramMap);

		return  "/admin/member/ajax/licenseDetailAjax";
		
	}
	
	/**
	 * 회원사 건설사 구분 변경
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/companyType/modify")
	public String modifyCompanyType(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);

		ProcessResultData processResultData = new ProcessResultData();

		try {
			memberService.modifyCompanyType(paramMap);

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/admin/payment/salesPayList.do");
			
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
	}
	
	/**
	 * 투찰수 집계
	 */
	@RequestMapping(value="/bidCountStatistics")
	public String makeBidCountStatistics(HttpServletRequest request, Model model) {

		ProcessResultData processResultData = new ProcessResultData();

		try {
			memberService.insertBidCountStatistics();

			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
				
		} catch (ProcessResultException pre) {
			processResultData.setResultCodeType(pre.getResultCodeType());
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
		
	}
	
	/**
	 * 비드컨트롤 동의처리
	 * @param approved
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/agreeUpdate")
	public String agreeUpdate(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);

		ProcessResultData processResultData = new ProcessResultData();
		
		if (memberService.agreeUpdate(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA);
		}
		
		return processResultHelper.send(model, processResultData);
	}
}
