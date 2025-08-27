package kr.co.mrbid1.svc.license.web.front;

import javax.annotation.Resource;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;
import kr.co.mrbid1.svc.license.service.LicenseService;
import kr.co.mrbid1.svc.license.type.LicensePartType;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;

@Controller
@RequestMapping("/license")
public class LicenseController extends MrbidAbstarctController {

	@Resource(name = "licenseService")
	protected LicenseService licenseService;

	/**
	 * 맞춤 정보 설정 화면
	 * 
	 * @param request
	 * @param model
	 * @return
	 */
	@RequestMapping("/detail/layer")
	public String licenseDetailLayer(ParamMap paramMap, Model model) {
		
		// 시군구 정보 조회
		model.addAttribute("licenseDetailList", licenseService.getLicenseDetailListByPart(LicensePartType.facilities));
		
		model.addAttribute("codeList", paramMap.getIntegerList("code"));
		model.addAttribute("paramMap", paramMap);
		
		return "/front/license/layer/licenseDetailListLayer";
	}
}
