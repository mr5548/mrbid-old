package kr.co.mrbid1.svc.addition.web.front;

import javax.servlet.http.HttpServletRequest;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/front/addition")
public class AdditionServiceController extends MrbidAbstarctController {

	@RequestMapping("/capital_01")
	public String capital_01() throws Exception{//건설업자본금중요도 - 자본금증명
		return "/front/addition/capital_01";
	}
	
	@RequestMapping("/capital_02")
	public String capital_02() throws Exception{//건설업자본금중요도 - 개정안
		return "/front/addition/capital_02";
	}
	
	@RequestMapping("/capital_03")
	public String capital_03() throws Exception{//건설업자본금중요도 - Q&A
		return "/front/addition/capital_03";
	}
	
	@RequestMapping("/regulations")
	public String regulations() throws Exception{//건설업관리규정
		return "/front/addition/regulations";
	}
	
	@RequestMapping("/technician_01")
	public String technician_01() throws Exception{//기술자인정범위확인표 - 건설업관리지침 별지5 명칭변경 및 통폐합 직종
		return "/front/addition/technician_01";
	}
	
	@RequestMapping("/technician_02")
	public String technician_02() throws Exception{//기술자인정범위확인표 - 건설업관리지침 주요개정내용
		return "/front/addition/technician_02";
	}
	
	@RequestMapping("/technician_03")
	public String technician_03() throws Exception{//건설업관리규정 - 자본금
		return "/front/addition/technician_03";
	}
	
	@RequestMapping("/technician_04")
	public String technician_04() throws Exception{//건설업관리규정 - 인정범위확인표
		return "/front/addition/technician_04";
	}
	
	@RequestMapping("/technician_05")
	public String technician_05() throws Exception{//건설업관리규정 - 법령변화연혁
		return "/front/addition/technician_05";
	}
	
	@RequestMapping("/qualification_01")
	public String qualification_01() throws Exception{//발주처별 투찰율.적격심사표 - 일반건설업
		return "/front/addition/qualification_01";
	}
	
	@RequestMapping("/qualification_02")
	public String qualification_02() throws Exception{//발주처별 투찰율.적격심사표 - 전문건설업
		return "/front/addition/qualification_02";
	}
	
	@RequestMapping("/qualification_03")
	public String qualification_03() throws Exception{//발주처별 투찰율.적격심사표 - 전,소,통 공사업
		return "/front/addition/qualification_03";
	}
	
	@RequestMapping("/nonmember")
	public String nonmember() throws Exception{//비회원 조달청 정보등록
		return "/front/addition/nonmember";
	}
	
	@RequestMapping("/result")
	public String result() throws Exception{//실적신고개요
		return "/front/addition/result";
	}
	
	@RequestMapping("/category_01")
	public String category_01() throws Exception{//업종별 적격기준 경영상태 평균비율표 - 2012 년
		return "/front/addition/category_01";
	}
	
	@RequestMapping("/category_02")
	public String category_02() throws Exception{//업종별 적격기준 경영상태 평균비율표 - 2011 년
		return "/front/addition/category_02";
	}
	
	@RequestMapping("/category_03")
	public String category_03() throws Exception{//업종별 적격기준 경영상태 평균비율표 - 2010 년 
		return "/front/addition/category_03";
	}
	
	@RequestMapping("/category_04")
	public String category_04() throws Exception{//업종별 적격기준 경영상태 평균비율표 - 2009 년 
		return "/front/addition/category_04";
	}
	
	@RequestMapping("/category_05")
	public String category_05() throws Exception{//업종별 적격기준 경영상태 평균비율표 - 업종별 평균비율의 의미 및 적용기간 
		return "/front/addition/category_05";
	}
	
	@RequestMapping("/category_06")
	public String category_06(HttpServletRequest request,Model model) throws Exception{//업종별 적격기준 경영상태 평균비율표 - 2013 년
        model.addAttribute("search", request.getParameter("tab"));
		
		return processResultHelper.send(model, "/front/addition/category_06");
	}
	
	@RequestMapping("/bid_01_01")
	public String bid_01_01() throws Exception{//전자입찰관리지침 - 국방부 공동수급협정서 제출 절차
		return "/front/addition/bid_01_01";
	}
	
	@RequestMapping("/bid_01_02")
	public String bid_01_02() throws Exception{//전자입찰관리지침 - 국방부 - 공동도급-분담이행 방법
		return "/front/addition/bid_01_02";
	}
	
	@RequestMapping("/bid_01_03")
	public String bid_01_03() throws Exception{//전자입찰관리지침 - 국방부 - 공동수급 협정서 제출
		return "/front/addition/bid_01_03";
	}
	
	@RequestMapping("/bid_01_04")
	public String bid_01_04() throws Exception{//전자입찰관리지침 - 국방부 - 국방부이용자 등록하는 방법 
		//return "/front/addition/bid_01_04";
		return "redirect:/";
	}
	
	@RequestMapping("/bid_01_05")
	public String bid_01_05() throws Exception{//전자입찰관리지침 - 국방부 - 국방부 투찰하는 방법 
		return "/front/addition/bid_01_05";
	}
	
	@RequestMapping("/bid_02_01")
	public String bid_02_01() throws Exception{//전자입찰관리지침 - 나라장터 
		return "/front/addition/bid_02_01";
	}
	
	@RequestMapping("/bid_02_02")
	public String bid_02_02() throws Exception{//전자입찰관리지침 - 나라장터 
		return "/front/addition/bid_02_02";
	}
	
	@RequestMapping("/bid_02_03")
	public String bid_02_03() throws Exception{//전자입찰관리지침 - 나라장터 
		return "/front/addition/bid_02_03";
	}
	
	@RequestMapping("/bid_02")
	public String bid_02() throws Exception{//전자입찰관리지침 - 수자원공사 
		return "/front/addition/bid_02";
	}
	
	@RequestMapping("/bid_03_01")
	public String bid_03_01() throws Exception{//전자입찰관리지침 - 조달청 - 이용자 등록
		return "/front/addition/bid_03_01";
	}
	
	@RequestMapping("/bid_03_02")
	public String bid_03_02() throws Exception{//전자입찰관리지침 - 조달청 - 투찰하는 방법 
		return "/front/addition/bid_03_02";
	}
	
	@RequestMapping("/bid_03_03")
	public String bid_03_03() throws Exception{//전자입찰관리지침 - 조달청 - 공동수급협정서 작성방법 
		return "/front/addition/bid_03_03";
	}
	
	@RequestMapping("/bid_03_04")
	public String bid_03_04() throws Exception{//전자입찰관리지침 - 조달청 - 공동수급 협정서 승인하는 방법 
		return "/front/addition/bid_03_04";
	}
	
	@RequestMapping("/bid_04")
	public String bid_04() throws Exception{//전자입찰관리지침 - 철도시설공단 
		return "/front/addition/bid_04";
	}
	
	@RequestMapping("/bid_04_01")
	public String bid_04_01() throws Exception{//전자입찰관리지침 - 토지주택공사 - 이용자등록
		return "/front/addition/bid_04_01";
	}
	
	@RequestMapping("/bid_04_02")
	public String bid_04_02() throws Exception{//전자입찰관리지침 - 토지주택공사 - 입찰방법
		return "/front/addition/bid_04_02";
	}
	
	@RequestMapping("/bid_04_03")
	public String bid_04_03() throws Exception{//전자입찰관리지침 - 토지주택공사 - 공동수급협정
		return "/front/addition/bid_04_03";
	}
	
	@RequestMapping("/bid_05_01")
	public String bid_05_01() throws Exception{//전자입찰관리지침 - 주택공사,도로공사 - 주택공사 
		return "/front/addition/bid_05_01";
	}
	
	@RequestMapping("/bid_05_02")
	public String bid_05_02() throws Exception{//전자입찰관리지침 - 주택공사,도로공사 - 도로공사
		return "/front/addition/bid_05_02";
	}
	
	@RequestMapping("/bid_05_03")
	public String bid_05_03() throws Exception{//전자입찰관리지침 - 한국도로공사 - 공동수급협정
		return "/front/addition/bid_05_03";
	}
	
	@RequestMapping("/bid_06")
	public String bid_06() throws Exception{//전자입찰관리지침 - 한국가스공사
		return "/front/addition/bid_06";
	}
	
	@RequestMapping("/bid_06_01")
	public String bid_06_01() throws Exception{//전자입찰관리지침 - 한국전력공사 - 이용자등록
		return "/front/addition/bid_06_01";
	}
	
	@RequestMapping("/bid_06_02")
	public String bid_06_02() throws Exception{//전자입찰관리지침 - 한국전력공사 - 입찰방법
		return "/front/addition/bid_06_02";
	}
	
	@RequestMapping("/bid_06_03")
	public String bid_06_03() throws Exception{//전자입찰관리지침 - 한국전력공사 - 공동수급협정
		return "/front/addition/bid_06_03";
	}
	
	@RequestMapping("/bid_07_01")
	public String bid_07_01() throws Exception{//전자입찰관리지침 - 한전 - 한전 공동도급
		return "/front/addition/bid_07_01";
	}
	
	@RequestMapping("/bid_07_02")
	public String bid_07_02() throws Exception{//전자입찰관리지침 - 한전 - 등록방법
		return "/front/addition/bid_07_02";
	}
	
	@RequestMapping("/bid_07_03")
	public String bid_07_03() throws Exception{//전자입찰관리지침 - 한전 - 투찰방법
		return "/front/addition/bid_07_03";
	}
	
	@RequestMapping("/participate_01")
	public String participate_01() throws Exception{//입찰참가방법 - 공동수급협정
		return "/front/addition/participate_01";
	}
	
	@RequestMapping("/participate_02")
	public String participate_02() throws Exception{//입찰참가방법 - 전자수의시담
		return "/front/addition/participate_02";
	}
	
	@RequestMapping("/participate_03")
	public String participate_03() throws Exception{//입찰참가방법 - 지문입찰
		return "/front/addition/participate_03";
	}
	
	@RequestMapping("/certificate")
	public String certificate() throws Exception{//조달청 인증서 등록방법
		return "/front/addition/certificate";
	}
	
	@RequestMapping("/grade")
	public String grade() throws Exception{//조달청 등급별유자격명부
		return "/front/addition/grade";
	}
	
	@RequestMapping("/g2bEnter_01")
	public String g2bEnter_01() throws Exception{//조달청업체정보등록방법 - 공사용역업체안내
		return "/front/addition/g2bEnter_01";
	}
	
	@RequestMapping("/g2bEnter_02")
	public String g2bEnter_02() throws Exception{//조달청업체정보등록방법 - 물품업체등록안내
		return "/front/addition/g2bEnter_02";
	}
	
	@RequestMapping("/g2bEnter_03")
	public String g2bEnter_03() throws Exception{//조달청업체정보등록방법 - 신규등록 절차 안내자료
		return "/front/addition/g2bEnter_03";
	}
	
	@RequestMapping("/g2bEnter_04")
	public String g2bEnter_04() throws Exception{//조달청업체정보등록방법 - 신청서 작성요령
		return "/front/addition/g2bEnter_04";
	}
	
	@RequestMapping("/g2bEnter_05")
	public String g2bEnter_05() throws Exception{//조달청업체정보등록방법 - 전자입찰참가안내
		return "/front/addition/g2bEnter_05";
	}
	
	@RequestMapping("/operation")
	public String operation() throws Exception{//조달청 일반공사업유자격 운영기준
		return "/front/addition/operation";
	}
	
	@RequestMapping("/periodic_01")
	public String periodic_01() throws Exception{//주기적신고- 관리지침 주요개정
		return "/front/addition/periodic_01";
	}
	
	@RequestMapping("/periodic_02")
	public String periodic_02() throws Exception{//주기적신고 - 주기적신고처리개정안
		return "/front/addition/periodic_02";
	}
	
	@RequestMapping("/periodic_03")
	public String periodic_03() throws Exception{//주기적신고 - 등록기준 미달 건설사
		return "/front/addition/periodic_03";
	}
	
	@RequestMapping("/periodic_04")
	public String periodic_04() throws Exception{//주기적 신고 - 주기적 신고
		return "/front/addition/periodic_04";
	}
	
	@RequestMapping("/tax")
	public String tax() throws Exception{//지자체계약시 인지세목록표
		return "/front/addition/tax";
	}
	
	@RequestMapping("/repair")
	public String repair() throws Exception{//하자보수 책임기간표
		return "/front/addition/repair";
	}
	
	@RequestMapping("/code")
	public String code() throws Exception{//업체별 나라장터 코드번호
		return "/front/addition/code";
	}
	
	@RequestMapping("/kiscon_01")
	public String kiscon_01() throws Exception{//키스콘 신고 - 건설공사대장 전자통보제도
		return "/front/addition/kiscon_01";
	}
	
	@RequestMapping("/kiscon_02")
	public String kiscon_02() throws Exception{//키스콘 신고 - 건설공사대장전자통보 FAQ
		return "/front/addition/kiscon_02";
	}
	
	@RequestMapping("/kiscon_03")
	public String kiscon_03() throws Exception{//키스콘 신고 - 사용자매뉴얼 다운로드
		return "/front/addition/kiscon_03";
	}
	
	@RequestMapping("/onlinesystem")
	public String onlinesystem() throws Exception{//나라장터이외가입방법
		return "/front/addition/onlinesystem";
	}
}
