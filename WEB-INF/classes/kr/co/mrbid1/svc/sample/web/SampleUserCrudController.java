package kr.co.mrbid1.svc.sample.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.sample.service.SampleUserCrudService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.process.domain.ProcessResultData;
import anselm.core.process.type.ResultCodeType;
import anselm.core.util.JavaScriptUtil;

/**
 * 샘플 회원을 통한 CRUD 기능을 정의한다.
 * @author 안셈 개발팀 김태현
 * @since 2014.07.02
 * @version 1.0
 * @see 
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014.07.02  김태현          최초 생성
 * 
 * </pre>
 */
@Controller
@RequestMapping("/anselm/sample")
public class SampleUserCrudController extends MrbidAbstarctController {
	
	@Resource(name="sampleUserCrudService")
	private SampleUserCrudService sampleUserCrudService;
	
	/**
	 * 회원 목록 조회 화면을 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/list")
	public String listSampleUser(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("userList", sampleUserCrudService.listSampleUser(paramMap));
		
		return processResultHelper.send(model, "/anselm/sample/sampleUserCrud/sampleUserCrud_list");
	}

	/**
	 * 회원 상세 화면을 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/view")
	public String getSampleUser(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("user", sampleUserCrudService.getSampleUser(paramMap));
		
		return processResultHelper.send(model, "/anselm/sample/sampleUserCrud/sampleUserCrud_view");
	}

	/**
	 * 회원 수 개수를 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/count")
	public String countSampleUser(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("count", sampleUserCrudService.countSampleUser(paramMap));
		
		return processResultHelper.send(model, "/anselm/sample/sampleUserCrud/sampleUserCrud_count");
	}

	/**
	 * 회원 등록 화면을 정의한다.
	 * 
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/add/form")
	public String addFormSampleUser(Model model) {

		return processResultHelper.send(model, "/anselm/sample/sampleUserCrud/sampleUserCrud_add");
	}

	/**
	 * 회원 수정 화면을 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/modify/form")
	public String modifyFormSampleUser(HttpServletRequest request
			, Model model) {

		ParamMap paramMap = getParamMap(request);;
		
		// 회원 정보 수정인 경우 회원 정보 조회
		model.addAttribute("user", sampleUserCrudService.getSampleUser(paramMap));
		
		return processResultHelper.send(model, "/anselm/sample/sampleUserCrud/sampleUserCrud_modify");
	}

	/**
	 * 회원 수정 기능을 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/update")
	public String updateSampleUser(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
//		AssertUtil.notNull(paramMap.get("idx"), "회원 일련번호가 없습니다.");
//		AssertUtil.notNull(paramMap.get("user_name"), "회원 이름이 없습니다.");
//		AssertUtil.notNull(paramMap.get("user_age"), "회원 나이가 없습니다.");
//		AssertUtil.notNull(paramMap.get("description"), "설명이 없습니다.");
		
		ProcessResultData processResultData = new ProcessResultData();
		
		int result = sampleUserCrudService.updateSampleUser(paramMap);
		
		if (result == 1) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/anselm/sample/user/view.do?idx=" + paramMap.getInt("idx"));
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 회원 등록 기능을 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/insert")
	public String insertSampleUser(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		ProcessResultData processResultData = new ProcessResultData();

		int result = sampleUserCrudService.insertSampleUser(paramMap);
		
		if (result == 1) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/anselm/sample/user/list.do");
			processResultData.setMessage(messageHelper.getMessage("success.common.insert"));
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setMessage(messageHelper.getMessage("success.common.select"));
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}
		
		return processResultHelper.send(model, processResultData);
	}

	/**
	 * 회원 삭제 기능을 정의한다.
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/user/delete")
	public String deleteSampleUser(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		ProcessResultData processResultData = new ProcessResultData();

		int result = sampleUserCrudService.deleteSampleUser(paramMap);
		
		if (result == 1) {
			processResultData.setResultCodeType(ResultCodeType.SUCCESS);
			processResultData.setReturnUrl("/anselm/sample/user/list.do");
		} else {
			processResultData.setResultCodeType(ResultCodeType.ERROR_SYSTEM);
			processResultData.setCallback(JavaScriptUtil.historyBack());
		}

		return processResultHelper.send(model, processResultData);
	}
	
}
