package kr.co.mrbid1.cmm.menu.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.menu.service.MenuAuthGroupService;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.type.ResultCodeType;

@Controller
@RequestMapping("/admin/system/menu")
public class MenuAuthGroupController extends MrbidAbstarctController {

	@Resource(name = "menuAuthGroupService")
	private MenuAuthGroupService menuAuthGroupService;

	@RequestMapping("/group")
	public String authGroupList(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("menuAuthGroupList", menuAuthGroupService.getMenuAuthGrpList(paramMap));
		
		return processResultHelper.send(model, "/admin/system/menu/popup/menuAuthGroupListPopup");
	}
	
	@RequestMapping("/group/detail")
	public String authGroupDetail(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("menuAuthGroup", menuAuthGroupService.getMenuAuthGrp(paramMap));

		return processResultHelper.send(model, "/admin/system/menu/popup/menuAuthGroupDetailPopup");
	}
	
	@RequestMapping("/group/form")
	public String authGroupForm(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		if (paramMap.containsKey("menuAuthGrpSeq")) {
			
			ResultDataMap menuAuthGroup = menuAuthGroupService.getMenuAuthGrp(paramMap);
			
			model.addAttribute("menuAuthGroup", menuAuthGroup);
		}
		

		return processResultHelper.send(model, "/admin/system/menu/popup/menuAuthGroupFormPopup");
	}
	
	@RequestMapping("/group/insert")
	public String authGroupInsert(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuAuthGroupService.insertMenuAuthGrp(paramMap);
		
		model.addAttribute("menuAuthGrpSeq", paramMap.getInteger("menuAuthGrpSeq"));
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
	
	@RequestMapping("/group/update")
	public String authGroupUpdate(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuAuthGroupService.updateMenuAuthGrp(paramMap);

		model.addAttribute("menuAuthGrpSeq", paramMap.getInteger("menuAuthGrpSeq"));
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
	
	@RequestMapping("/group/delete")
	public String authGroupDelete(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuAuthGroupService.deleteMenuAuthGrp(paramMap);
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}

	@RequestMapping("/auth/member")
	public String authGroupMember(HttpServletRequest request, Model model) {
		return "/admin/system/menu/authGroupMember";
	}
}
