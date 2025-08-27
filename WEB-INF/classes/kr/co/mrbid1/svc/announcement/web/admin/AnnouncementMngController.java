package kr.co.mrbid1.svc.announcement.web.admin;

import kr.co.mrbid1.cmm.mvc.web.MrbidAbstarctController;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/admin/announcement")
public class AnnouncementMngController extends MrbidAbstarctController {
    @Resource(name = "myBoxJobBean")
    private MyBoxJobBean myBoxJobBean;

    @RequestMapping("/runRange.json")
    @ResponseBody
    public String runAutoPriceRange() {
        try {
            myBoxJobBean.runAutoPriceForRange();
            return "✅ 빈 기간 자동금액 계산 완료 (2025-02-13 ~ 2025-06-10)";
        } catch (Exception e) {
            e.printStackTrace();
            return "❌ 실행 중 오류 발생: " + e.getMessage();
        }
    }
}
