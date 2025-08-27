package kr.co.mrbid1.svc.intro.web.front;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/front/intro")
public class IntroController extends MrbidAbstarctController {
	
	@RequestMapping("/stipulation")
	public String stipulation() throws Exception{// 이용안내_이용약관
		return "/front/intro/stipulation";
	}
	
	@RequestMapping("/privacy")
	public String privacy() throws Exception{// 이용안내_개인정보취급방침
		return "/front/intro/privacy";
	}
	
	@RequestMapping("/infomation_01")
	public String infomation_01() throws Exception{// 이용안내_회사소개_미래입찰소개_회원사미래를책임질만한경력
		return "/front/intro/infomation_01";
	}
	
	@RequestMapping("/infomation_02")
	public String infomation_02() throws Exception{// 이용안내_회사소개_미래입찰소개_미래입찰의분석시스템
		return "/front/intro/infomation_02";
	}
	
	@RequestMapping("/infomation_03")
	public String infomation_03() throws Exception{// 이용안내_회사소개_미래입찰소개_미래입찰과365일함께해야할일정
		return "/front/intro/infomation_03";
	}
	
	@RequestMapping("/history")
	public String history() throws Exception{// 이용안내_회사소개_회사연혁
		return "/front/intro/history";
	}
	
	@RequestMapping("/position")
	public String position() throws Exception{// 이용안내_회사소개_기구표
		return "/front/intro/position";
	}
	
	@RequestMapping("/visit")
	public String visit() throws Exception{// 이용안내_찾아오시는길
		return "/front/intro/visit";
	}
}
