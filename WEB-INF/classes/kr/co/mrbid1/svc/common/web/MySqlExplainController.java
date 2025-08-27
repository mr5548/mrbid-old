package kr.co.mrbid1.svc.common.web;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.common.service.MySqlExplainService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;

@Controller("mySqlExplainController")
@RequestMapping("/mysql")
public class MySqlExplainController extends MrbidAbstarctController {

	@Resource(name="mySqlExplainService")
	private MySqlExplainService mySqlExplainService;
	
	@RequestMapping("/form")
	public String sqlForm(HttpServletRequest request, Model model) {
		return processResultHelper.send("/common/mysql/sqlForm");
	}
	
	@RequestMapping("/explain")
	public String explainResult(HttpServletRequest request, Model model) {
		
		ParamMap paramMap = getParamMap(request);
		
		pageHelper.getPaginationInfo(paramMap);
		
		model.addAttribute("result", mySqlExplainService.explain(paramMap));

		return processResultHelper.send("/common/mysql/explainResult");
	}
	
}
