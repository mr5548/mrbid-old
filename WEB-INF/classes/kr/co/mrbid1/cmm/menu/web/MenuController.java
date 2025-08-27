package kr.co.mrbid1.cmm.menu.web;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.js.jstree.domain.JsTreeJson;
import kr.co.mrbid1.cmm.menu.cache.MenuCache;
import kr.co.mrbid1.cmm.menu.service.MenuService;
import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.common.helper.SelectBoxHelper;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import anselm.core.process.type.ResultCodeType;

@Controller
@RequestMapping("/admin/system/menu")
public class MenuController extends MrbidAbstarctController {

	@Resource(name = "menuService")
	private MenuService menuService;

	@Resource(name = "selectBoxHelper")
	private SelectBoxHelper selectBoxHelper;
	
	@Resource(name = "menuCache")
	private MenuCache menuCache;
	
	@RequestMapping("/manage")
	public String menuList(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("menuList", menuService.getMenuList(paramMap));
		
		return processResultHelper.send(model, "/admin/system/menu/menuManage");
	}

	@RequestMapping("/detail")
	public String menuDetail(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		model.addAttribute("menu", menuService.getMenu(paramMap));
		model.addAttribute("menuUrlList", menuService.getMenuUrlList(paramMap));
		model.addAttribute("menuAuthGrpMappingList", menuService.getMenuAuthGrpMappingList(paramMap));
		
		model.addAttribute("menuAuthSelect", selectBoxHelper.getMenuAuthList());
		model.addAttribute("menuAuthGroupSelect", selectBoxHelper.getMenuAuthGroupList());
		
		return processResultHelper.send(model, "/admin/system/menu/ajax/menuDetailAjax");
	}

	@RequestMapping("/form")
	public String menuForm(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		if (paramMap.containsKey("menuSeq")) {
			
			ResultDataMap menu = menuService.getMenu(paramMap);
			
			model.addAttribute("menu", menu);
		}
		
		
		return processResultHelper.send(model, "/admin/system/menu/ajax/menuFormAjax");
	}
	
	@RequestMapping("/insert")
	public String insertMenu(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuService.insertMenu(paramMap);
		
		model.addAttribute("menuSeq", paramMap.getInteger("menuSeq"));
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
	
	@RequestMapping("/update")
	public String updateMenu(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuService.updateMenu(paramMap);
		
		model.addAttribute("menuSeq", paramMap.getInteger("menuSeq"));
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
	
	@RequestMapping("/delete")
	public String deleteMenu(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuService.deleteMenu(paramMap);
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}

	@RequestMapping("/url/insert")
	public String insertMenuUrl(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuService.insertMenuUrl(paramMap);
		
		model.addAttribute("menuUrlSeq", paramMap.getInteger("menuUrlSeq"));
		
		return processResultHelper.send(model, "/admin/system/menu/menuList");
	}

	@RequestMapping("/url/delete")
	public String deleteMenuUrl(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);;
		
		menuService.deleteMenuUrl(paramMap);
		
		return processResultHelper.send(model, "/admin/system/menu/menuList");
	}

	@RequestMapping("/mapping/insert")
	public String insertMenuAuthGrpMapping(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		
		menuService.insertMenuAuthGrpMapping(paramMap);
		
		return processResultHelper.send(model, "/admin/system/menu/menuList");
	}

	@RequestMapping("/mapping/delete")
	public String deleteMenuAuthGrpMapping(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);;
		
		menuService.deleteMenuAuthGrpMapping(paramMap);
		
		return processResultHelper.send(model, "/admin/system/menu/menuList");
	}

	@RequestMapping("/cache/refresh")
	public String menuCacheRefresh(HttpServletRequest request, Model model) {
		
		menuCache.refresh();
		
		return processResultHelper.send(model, ResultCodeType.SUCCESS);
	}
	
	@RequestMapping("/root")
	@ResponseBody
	public List<JsTreeJson> rootMenuList(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);;
		paramMap.setParameter("uppMenuSeq", 0);
		
		ResultDataList menuList = menuService.getMenuList(paramMap);
		
		List<JsTreeJson> list = new ArrayList<JsTreeJson>();
		
		for (ResultDataMap menu : menuList) {
			JsTreeJson json = new JsTreeJson();
			
			json.setId(menu.getString("menuSeq"));
			json.setParent("#");
			json.setChildren(menu.getInt("childMenuCount") > 0);
			json.setText(menu.getString("menuNm"));
			
			list.add(json);
		}
		
		return list;
	}

	@RequestMapping("/child")
	@ResponseBody
	public List<JsTreeJson> childMenuList(HttpServletRequest request, Model model) {

		ParamMap paramMap = getParamMap(request);;
		paramMap.setParameter("uppMenuSeq", paramMap.getInt("id"));
		
		ResultDataList menuList = menuService.getMenuList(paramMap);
		
		List<JsTreeJson> list = new ArrayList<JsTreeJson>();

		for (ResultDataMap menu : menuList) {
			JsTreeJson json = new JsTreeJson();
			
			json.setId(menu.getString("menuSeq"));
			json.setParent(menu.getString("uppMenuSeq"));
			json.setChildren(menu.getInt("childMenuCount") > 0);
			json.setText(menu.getString("menuNm"));
			
			list.add(json);
		}

		return list;
	}
	
}
