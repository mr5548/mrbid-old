package kr.co.mrbid1.svc.member.web.front;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.config.CodeConstants;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.cmm.security.helper.LoginUserHelper;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;
import kr.co.mrbid1.svc.license.type.LicensePartType;
import kr.co.mrbid1.svc.member.service.MemberService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;

@Controller
@RequestMapping("/join")
public class MemberJoinController extends MrbidAbstarctController {

	@Resource(name = "loginUserHelper")
	private LoginUserHelper loginUserHelper;
	
	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	@Resource(name = "memberService")
	private MemberService memberService;
	
	@RequestMapping("/intro")
	public String joinIntro() {
		return processResultHelper.send("front/join/memberJoinIntro");
	}
	
	@RequestMapping("/form")
	public String joinForm(HttpServletRequest request, Model model) {
		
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

		ParamMap paramMap = getParamMap(request);
		model.addAttribute("paramMap", paramMap);
		
		return processResultHelper.send(model, "front/join/memberJoinForm");
	}
	
	@RequestMapping("/register")
	public String joinAction(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		paramMap.put("serverSeq", "1");
		String serverIp = request.getServerName()+":"+request.getServerPort();
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			paramMap.put("serverSeq", "4"); //비드컨트롤
		}
		
		// 회원 아이디 중복 검사(2021.7.28 해킹 시도...확인후 추가)
		if (memberService.duplicationIdCheck(paramMap.getString("mpId"), paramMap.getString("serverSeq"))) {
			// 회원 사업자등록번호 중복 검사(2021.7.28 해킹 시도...확인후 추가)
			if (memberService.duplicationBusyCheck(paramMap.getString("mpBusyNum"), paramMap.getString("serverSeq"))) {
				// 회원 가입 요청
				if (memberService.memberJoin(paramMap)) {
					processResultData.setResultCodeType(ResultCodeType.SUCCESS);
					processResultData.setReturnUrl("/login.do");
				} else {
					processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
					processResultData.setCallback(JavaScriptUtil.historyBack());
				}
			}else {
				processResultData.setResultCodeType(ResultCodeType.ERROR_DATA_DUPLICATE);
			}
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA_DUPLICATE);
		}
				
		return processResultHelper.send(model, processResultData);
	}
	
	@RequestMapping("/idCheck")
	public String idCheck(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		String mpId = paramMap.getString("mpId");
		
		String serverSeq = "1";
		String serverIp = request.getServerName()+":"+request.getServerPort();
		if("192.168.0.87:81".equals(serverIp) || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			serverSeq = "4"; //비드컨트롤
		}
		
		// 회원 가입 요청
		if (memberService.duplicationIdCheck(mpId, serverSeq)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA_DUPLICATE);
		}
		
		return processResultHelper.send(model, processResultData);
	}
	
	@RequestMapping("/busyCheck")
	public String busyCheck(HttpServletRequest request, Model model){
		
		ParamMap paramMap = getParamMap(request);
		
		ProcessResultData processResultData = new ProcessResultData();
		
		String mpBusyNum = paramMap.getString("mpBusyNum");
		
		String serverSeq = "1";
		String serverIp = request.getServerName()+":"+request.getServerPort();
		if("192.168.0.87:81".equals(serverIp) || "115.68.13.92:81".equals(serverIp)  || "www.bidcontrol.co.kr:80".equals(serverIp) || "bidcontrol.co.kr:80".equals(serverIp)){
			serverSeq = "4"; //비드컨트롤
		}
		
		if (memberService.duplicationBusyCheck(mpBusyNum, serverSeq)) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
		} else {
			ResultDataList resultList = memberService.getMemberList(paramMap);
			//ResultDataList resultList = memberService.getClientList(paramMap);
			model.addAttribute("memberMap", resultList);
			processResultData.setResultCodeType(ResultCodeType.ERROR_DATA_DUPLICATE);
		}
		
		
		return processResultHelper.send(model, processResultData);
	}
}
