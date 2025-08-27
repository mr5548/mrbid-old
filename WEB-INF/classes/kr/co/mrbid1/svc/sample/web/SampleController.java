package kr.co.mrbid1.svc.sample.web;

import java.util.HashMap;
import java.util.Map;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * 샘플 컨트롤러 기능을 정의한다.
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
@RequestMapping("/sample")
public class SampleController extends MrbidAbstarctController {

	@RequestMapping("/jackson")
	public String jacksonSample(Model model) {
		
		Map<String, String> map = new HashMap<String, String>();
		
		map.put("a", "a");
		map.put("b", "b");
		map.put("c", "c");
		map.put("d", null);
//		map.put(null, "null");
		
		model.addAttribute("map", map);

		return "/sample/jackson";
	}
	
	@RequestMapping("/layout/full.do")
	public String fullLayout() {
		return "/sample/fullLayout";
	}
	
	@RequestMapping("/layout/sub.do")
	public String subLayout() {
		return "/sample/subLayout";
	}
	
	@RequestMapping("/layout/admin.do")
	public String adminLayout() {
		return "/sample/adminLayout";
	}
	
	@RequestMapping("/ckEditor")
	public String ckEditor() {
		return "/sample/ckEditor";
	}
}
