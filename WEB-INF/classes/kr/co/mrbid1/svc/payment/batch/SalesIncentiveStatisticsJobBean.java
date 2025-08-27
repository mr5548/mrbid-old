package kr.co.mrbid1.svc.payment.batch;

import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Locale;

import kr.co.mrbid1.svc.payment.service.PaymentService;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;

/**
 * 성과관리 기초자료 생성을 위한 스케쥴러실행
 * 기준월은 현재시점의 전월이다.
 *
 * @author yeomisuk
 * @since 2014. 11. 24.
 * @version 1.0
 * @see
 * <pre>
 *  == 개정이력(Modification Information) ==
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2014. 11. 24.  yeomisuk          최초 생성
 * </pre>
 */
@Controller
public class SalesIncentiveStatisticsJobBean extends QuartzJobBean {

	protected Logger logger = LogManager.getLogger(getClass());
	
	private PaymentService paymentService;
	

	@Override
	protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
		
		logger.info("성과관리 기초데이터 start 시간 : " + new Timestamp( System.currentTimeMillis() ));
		Calendar calendar = Calendar.getInstance();
		SimpleDateFormat formatter = new SimpleDateFormat ( "yyyyMM", Locale.KOREA );
			
		//조회 시작일 (자료추출대상)
		calendar.set( Calendar.YEAR, calendar.get(Calendar.YEAR));
		calendar.set( Calendar.MONTH, calendar.get(Calendar.MONTH)-1 );//지급월 -1
		
		String payMonth = formatter.format ( calendar.getTime() ) ;
		
		ParamMap paramMap = new ParamMap();	
		paramMap.put("payMonth", payMonth);
		

		//영업인센티브 기초자료를 생성한다.
		paymentService.insertSalesIncentiveBase(paramMap);

		logger.info("성과관리 기초데이터 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
		
	}

    @Autowired
	public void setPaymentService(PaymentService paymentService) {
		this.paymentService = paymentService;
	}
    
    @RequestMapping("/batchSales")
	public void batchSales() {
    	logger.info("성과관리 기초데이터 start 시간 : " + new Timestamp( System.currentTimeMillis() ));
		Calendar calendar = Calendar.getInstance();
		SimpleDateFormat formatter = new SimpleDateFormat ( "yyyyMM", Locale.KOREA );
			
		//조회 시작일 (자료추출대상)
		calendar.set( Calendar.YEAR, calendar.get(Calendar.YEAR));
		calendar.set( Calendar.MONTH, calendar.get(Calendar.MONTH)-1 );//지급월 -1
		
		String payMonth = formatter.format ( calendar.getTime() ) ;
		
		ParamMap paramMap = new ParamMap();	
		paramMap.put("payMonth", payMonth);
		

		//영업인센티브 기초자료를 생성한다.
		paymentService.insertSalesIncentiveBase(paramMap);

		logger.info("성과관리 기초데이터 종료 시간 : " + new Timestamp( System.currentTimeMillis() ));
	}

}
