package kr.co.mrbid1.svc.sample.batch;

import kr.co.mrbid1.svc.staff.service.AdminStaffService;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.quartz.QuartzJobBean;

import anselm.core.collection.ResultDataMap;

public class SampleJobBean extends QuartzJobBean {

	protected Logger logger = LogManager.getLogger(getClass());
	
	private AdminStaffService adminStaffService;
	
     @Autowired
     public void setAdminStaffService(AdminStaffService boardService) {
            this.adminStaffService = boardService;
     }
	
	@Override
	protected void executeInternal(JobExecutionContext context)
			throws JobExecutionException {
	/*	
		ResultDataMap accessAuthNumber = adminStaffService.getAccessAuthNumber();
		
		logger.debug("---------------- SAMPLE JOB ----------------------");
		logger.debug("authentication : " + accessAuthNumber.get("authentication"));
		logger.debug("startDate : " + accessAuthNumber.get("startDate"));
		logger.debug("endDate : " + accessAuthNumber.get("endDate"));
	*/	
	}

}
