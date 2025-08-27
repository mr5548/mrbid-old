package kr.co.mrbid1.svc.member.web.front;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.MemberService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;

@Controller
@RequestMapping("/mypage")
public class MyPageController extends MrbidAbstarctController {

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	@Resource(name = "memberService")
	private MemberService memberService;
	
	@Resource(name = "licenseService")
	private LicenseService licenseService;
	
	/**
	 * 동의 처리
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
	
	/**
	 * 정보 수정 폼
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/myinfo")
	public String myInfo(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 라이센스 목록 조회
		model.addAttribute("licenseSelect", selectBoxHelper.getLicenseList(LicensePartType.facilities, true));
		
		// 이메일 목록 조회
		model.addAttribute("emailSelect", CodeConstants.EMAIL);
		
		// 수신여부 목록 조회
		model.addAttribute("receiveSelect", CodeConstants.RECEIVE_YN);
		
		// 등록여부 목록 조회
		model.addAttribute("regSelect", CodeConstants.REG_YN);
		
		// 회원 가입목적 
		model.addAttribute("mpLevelSelect", CodeConstants.CLIENT_MP_LEVEL_LIST);
		
		// 로그인 회원 정보
		ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
		
		// 회원 아이디 설정
		paramMap.setParameter("mpId", frontUserInfo.getString("mpId"));

		// 회원 정보 조회
		model.addAttribute("memberInfo", memberService.getMember(paramMap));
		
		return processResultHelper.send("front/mypage/myInfoForm");
	}

	/**
	 * 정보 수정
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/myinfo/update")
	public String myInfoUpdate(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);

		// 로그인 회원 정보
		ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
		
		String mpId = frontUserInfo.getString("mpId");
		String oldMpPw = paramMap.getParameter("oldMpPw");

		paramMap.setParameter("mpId", mpId);
		
		ProcessResultData processResultData = new ProcessResultData();

		// 비밀번호 검증
		if (!memberService.equalsPasswordCheck(mpId, oldMpPw)) {
			processResultData.setResultCodeType(ResultCodeType.ERROR_PERMISSION_UPDATE);
			return processResultHelper.send(model, processResultData);
		}
		
		// 회원 수정 요청
		paramMap.put("serverSeq",'1');
		String serverIp = request.getServerName()+":"+request.getServerPort();
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			paramMap.put("serverSeq",'4'); //비드컨트롤
		}
		if (memberService.memberUpdate(paramMap)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/login.do");
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 비밀번호 체크
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/passwordCheck")
	public String passwordCheck(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		// 로그인 회원 정보
		ResultDataMap frontUserInfo = loginUserHelper.getFrontUserInfo();
		
		String mpId = frontUserInfo.getString("mpId");
		String mpPw = paramMap.getParameter("mpPw");
		
		ProcessResultData processResultData = new ProcessResultData();
		
		boolean result = memberService.equalsPasswordCheck(mpId, mpPw);
		
		if (result) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_PERMISSION);
		}
		
		model.addAttribute("result", result);
		
		return processResultHelper.send(model, processResultData);
	}

	@RequestMapping("/secession")
	public String secession(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		return processResultHelper.send("front/mypage/secessionCheck");
	}
}
