package kr.co.mrbid1.cmm.security.web;

import java.io.IOException;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import kr.co.mrbid1.cmm.code.domain.CommonCode;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.IpCheckHelper;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.cmm.security.service.LoginService;
import kr.co.mrbid1.svc.member.service.MemberService;
import kr.co.mrbid1.svc.staff.service.AdminStaffService;

import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.util.IpUtil;
import anselm.spring.security.servlet.HttpServletHolder;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class LoginController extends MrbidAbstarctController {

	@Resource(name = "loginService")
	private LoginService loginService;

	@Resource(name = "memberService")
	private MemberService memberService;
	
	@Resource(name = "ipCheckHelper")
	private IpCheckHelper ipCheckHelper;
	
	@Resource(name = "adminStaffService")
	private AdminStaffService adminStaffService;
	
	@Resource(name = "loginUserHelper")
    private LoginUserHelper loginUserHelper;
	
	/**
	 * 사용자 페이지 로그인 화면
	 * 
	 * @return
	 */
	@RequestMapping("/login")
	public String login() {
		return "/front/login/frontLogin";
	}

	/**
	 * 관리자 페이지 로그인 화면
	 * 
	 * @return
	 */
	@RequestMapping("/admin/login")
	public String adminLogin(HttpServletRequest request, Model model) {
		
		logger.debug("[ADMIN LOGIN]");
		logger.debug("IP : " + IpUtil.getIpFromRequest(request));
		
		if (ipCheckHelper.isAllowAdminIp(request)) {
			
			logger.debug("Admin Login Page");
			
			return "/admin/login/adminLogin";
		} else {
			
			logger.debug("External Login Page");

			Integer countAccessAuthNumber = adminStaffService.getCountAccessAuthNumber();
			
			model.addAttribute("countAccessAuthNumber", countAccessAuthNumber);
			
			return "/admin/login/externalLogin";
		}
	}

	/**
	 * 관리자로 사용자 페이지 로그인 하기
	 * 
	 * - 사용자 계정중 test가 있어야함...
	 * 
	 * @return
	 */
	@RequestMapping("/admin/frontLoginAction")
	public String adminFrontLogin(HttpServletRequest request
			, HttpServletResponse response
			, Model model) throws ServletException, IOException {
		
		logger.debug("[FRONT LOGIN BY ADMIN]"); 
		
		ParamMap paramMap = getParamMap(request);
		
		String returnUrl = paramMap.getString("returnUrl");
		String mpNum = paramMap.getString("mpNum");
		
		logger.debug("returnUrl : " + returnUrl);
		logger.debug("mpNum : " + mpNum); 
		
		String loginId = "";
		String loginPwd = "";
		
		// 회원번호가 있으면 그 회원으로 로그인 시도 
		if (StringUtils.isNotEmpty(mpNum)) {
			if(StringUtils.isEmpty(paramMap.getParameter("serverSeq"))){
				paramMap.put("serverSeq","1"); //미래입찰연구소
				String serverIp = request.getServerName()+":"+request.getServerPort();
				if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp) || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
					paramMap.put("serverSeq","4"); //비드컨트롤
				}
			}
			
			ResultDataMap member = memberService.getMember(paramMap);
			loginId = member.getString("mpId");
			loginPwd = member.getString("mpPw");
			
		// 없으면 관리자 임시로 로그인 시도
		} else {
			
			loginId = "test";
			loginPwd = "1357";
			
		}
		
		logger.debug("loginId : " + loginId); 
		logger.debug("loginPwd : " + loginPwd);
		
		model.addAttribute("returnUrl", returnUrl);
		model.addAttribute("loginId", loginId);
		model.addAttribute("loginPwd", loginPwd);
		
		return "/webcmm/common/support/loginTempAction";
	}
	
	@RequestMapping("/login/frontLoginAction")
	public String frontLoginAction(HttpServletRequest request
			, HttpServletResponse response
			, Model model) throws ServletException, IOException {
		
		logger.debug("[FRONT LOGIN BY ADMIN]"); 
		
		ParamMap paramMap = getParamMap(request);
		
		String returnUrl = paramMap.getString("returnUrl");
		String mpNum = paramMap.getString("mpNum");
		
		logger.debug("returnUrl : " + returnUrl);
		logger.debug("mpNum : " + mpNum); 
		
		String loginId = "";
		String loginPwd = "";
		
		// 회원번호가 있으면 그 회원으로 로그인 시도 
		if (StringUtils.isNotEmpty(mpNum)) {
			if(StringUtils.isEmpty(paramMap.getParameter("serverSeq"))){
				paramMap.put("serverSeq","1"); //미래입찰연구소
				String serverIp = request.getServerName()+":"+request.getServerPort();
				if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp) || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
					paramMap.put("serverSeq","4"); //비드컨트롤
				}
			}
			
			ResultDataMap member = memberService.getMember(paramMap);
			loginId = member.getString("mpId");
			loginPwd = member.getString("mpPw");
			
		// 없으면 관리자 임시로 로그인 시도
		} else {
			
			loginId = "test";
			loginPwd = "1357";
			
		}
		
		logger.debug("loginId : " + loginId); 
		logger.debug("loginPwd : " + loginPwd);
		
		model.addAttribute("serverLogin", "true"); //서버다른경우 로그인
		model.addAttribute("returnUrl", returnUrl);
		model.addAttribute("loginId", loginId);
		model.addAttribute("loginPwd", loginPwd);
		
		return "/webcmm/common/support/loginTempAction";
	}
	
	@RequestMapping("/findId")
	public String findId() {
		return "/front/login/findId";
	}
	
	/**
	 * 면허별 회원사 현황
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping(value="/admin/loginHistory")
	public String frontUserLoginHistoryPopup(HttpServletRequest request, Model model){

		/************************************************************************************************
		 * ParamMap 세팅
		 ************************************************************************************************/
		ParamMap paramMap = getParamMap(request);
		
		PaginationInfo paginationInfo = pageHelper.getPaginationInfo(paramMap);


		/************************************************************************************************
		 * 기본 데이터 설정
		 ************************************************************************************************/
		// 분석담당자 목록
		List<CommonCode> analysisManagerList = selectBoxHelper.getAnalysisManagerList();
		analysisManagerList.add(0, new CommonCode("0000", "전체"));
		model.addAttribute("analysisManagerList", analysisManagerList);
		
		// 영업담당자 목록
		List<CommonCode> businessManagerList = selectBoxHelper.getBusinessManagerList();
		businessManagerList.add(0, new CommonCode("0000", "전체"));
		model.addAttribute("businessManagerList", businessManagerList);
		
		
		
		
		ResultDataMap adminStaff = loginUserHelper.getAdminStaffInfo();
		int searchMpbidinManagerIdx = adminStaff.getInteger("idx");
		logger.debug("=========================================================");
		logger.debug("========================= Session Idx :"+searchMpbidinManagerIdx);
		logger.debug("=========================================================");
		// 분석담당자 목록 - 담당자 지정용
		if(StringUtils.isEmpty(paramMap.getParameter("analysisManagerIdx"))){
			for(CommonCode  list : analysisManagerList){
				logger.debug("Session Idx : "+searchMpbidinManagerIdx+", analysisManagerList : "+list.getCode());
				if(list.getCode().equals(String.valueOf(searchMpbidinManagerIdx))){
					paramMap.setParameter("analysisManagerIdx",searchMpbidinManagerIdx);
				}
			}
		}
		if(StringUtils.isEmpty(paramMap.getParameter("businessManagerIdx"))){
			for(CommonCode  list : businessManagerList){
				logger.debug("Session Idx : "+searchMpbidinManagerIdx+", businessManagerList : "+list.getCode());
				if(list.getCode().equals(String.valueOf(searchMpbidinManagerIdx))){
					paramMap.setParameter("businessManagerIdx",searchMpbidinManagerIdx);
				}
			}
		}
		
		/************************************************************************************************
		 * 데이터 처리
		 ************************************************************************************************/
		// 목록 데이터 조회
		ResultDataList loginHistoryList = loginService.getFrontUserLoginHistoryList(paramMap);
		// 총 개수 조회
		int totalCount = loginService.getFrontUserLoginHistoryListTotalCount(paramMap);
		
		// 총 개수 설정
		paginationInfo.setTotalRecordCount(totalCount);
		
		// 입찰 목록
		model.addAttribute("loginHistoryList", loginHistoryList);
		
		// 페이지 정보
		model.addAttribute("paginationInfo", paginationInfo);
		
		// 파라미터맵 설정
		model.addAttribute("paramMap", paramMap);
		
		
		return processResultHelper.send(model, "/admin/login/popup/frontUserLoginHistoryPopup");
		
	}
}
