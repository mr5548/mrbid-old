package kr.co.mrbid1.cmm.menu.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.menu.service.MenuAuthService;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.process.type.ResultCodeType;

@Controller
@RequestMapping("/admin/system/menu")
public class MenuAuthController extends MrbidAbstarctController {

	@Resource(name = "menuAuthService")
	private MenuAuthService menuAuthService;
	
	@RequestMapping("/auth")
	public String menuAuthList(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("menuAuthList", menuAuthService.getMenuAuthList(paramMap));
		
		return processResultHelper.send(model, "/admin/system/menu/popup/menuAuthListPopup");
	}

	@RequestMapping("/auth/form")
	public String menuAuthForm(HttpServletRequest request, Model model) {
		return processResultHelper.send(model, "/admin/system/menu/popup/menuAuthFormPopup");
	}

	@RequestMapping("/auth/insert")
	public String menuAuthInsert(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;

		menuAuthService.insertMenuAuth(paramMap);
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}

	@RequestMapping("/auth/delete")
	public String menuAuthDelete(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuAuthService.deleteMenuAuth(paramMap);
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
}
