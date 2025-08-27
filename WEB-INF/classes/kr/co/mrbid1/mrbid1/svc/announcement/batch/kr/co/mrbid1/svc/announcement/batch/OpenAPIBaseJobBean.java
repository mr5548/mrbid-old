/*
 * Decompiled with CFR 0.152.
 * 
 * Could not load the following classes:
 *  anselm.core.collection.ParamMap
 *  anselm.core.collection.ResultDataList
 *  anselm.core.collection.ResultDataMap
 *  javax.servlet.http.HttpServletRequest
 *  org.apache.commons.lang.time.DateFormatUtils
 *  org.apache.logging.log4j.LogManager
 *  org.apache.logging.log4j.Logger
 *  org.jsoup.Jsoup
 *  org.jsoup.nodes.Document
 *  org.jsoup.nodes.Element
 *  org.jsoup.select.Elements
 *  org.quartz.JobExecutionContext
 *  org.quartz.JobExecutionException
 *  org.springframework.beans.factory.annotation.Autowired
 *  org.springframework.scheduling.quartz.QuartzJobBean
 *  org.springframework.stereotype.Controller
 *  org.springframework.web.bind.annotation.RequestMapping
 *  org.xmlpull.v1.XmlPullParser
 *  org.xmlpull.v1.XmlPullParserFactory
 */
package kr.co.mrbid1.svc.announcement.batch;

import anselm.core.collection.ParamMap;
import anselm.core.collection.ResultDataList;
import anselm.core.collection.ResultDataMap;
import java.io.BufferedInputStream;
import java.io.InputStream;
import java.net.URL;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import javax.servlet.http.HttpServletRequest;
import kr.co.mrbid1.svc.announcement.service.AnnouncementMngService;
import kr.co.mrbid1.svc.announcement.service.ApiService;
import org.apache.commons.lang.time.DateFormatUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.jsoup.nodes.Element;
import org.jsoup.select.Elements;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.quartz.QuartzJobBean;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserFactory;

@Controller
public class OpenAPIBaseJobBean
extends QuartzJobBean {
    protected Logger logger = LogManager.getLogger(((Object)((Object)this)).getClass());
    public static String PHARM_URL = "";
    public static String PHARM_DATA = "";
    public static String KEY = "RS916uiME%2FiVDVDru63nZCVCkLZBXmldMbYvKfRIMrMTUw%2FPTAliNG3GVKfS5Rpw2jaUNdNBMadJC4KmevH1JA%3D%3D";
    private ApiService apiService;
    private AnnouncementMngService announcementMngService;
    public static String startDt = "";
    public static String endDt = "";
    public static int insertCnCnt = 0;
    public static int errorCnCnt = 0;
    public static int noticeCnt = 0;
    public static int errorNoticeCnt = 0;
    String debug = "";
    String testTable = "";

    protected void executeInternal(JobExecutionContext context) throws JobExecutionException {
        this.logger.info("**********************************************************************");
        this.logger.info("\ub098\ub77c\uc7a5\ud130 API \uc2dc\uc791 \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
        Calendar calendar = Calendar.getInstance();
        endDt = DateFormatUtils.format((Calendar)calendar, (String)"yyyyMMdd");
        calendar.add(5, -4);
        startDt = DateFormatUtils.format((Calendar)calendar, (String)"yyyyMMdd");
        try {
            this.getBidPublicInfoService("cn");
            this.selectBidPblancInfoService("cn");
            this.logger.info("API \uc785\ucc30\uacf5\uace0(\uacf5\uc0ac) \ub4f1\ub85d\uac74\uc218 : " + insertCnCnt);
            this.logger.info("API \uc785\ucc30\uacf5\uace0(\uacf5\uc0ac) \uc624\ub958\uac74\uc218 : " + errorCnCnt);
            this.logger.info("\ub098\ub77c\uc7a5\ud130 API \uc785\ucc30\uacf5\uace0 \uc885\ub8cc \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
            this.logger.info("============================================================================");
            this.apiService.insertServiceLog("OAB\uc785\ucc30");
        }
        catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Autowired
    public void setAnnouncementMngService(AnnouncementMngService announcementMngService) {
        this.announcementMngService = announcementMngService;
    }

    @Autowired
    public void setApiService(ApiService apiService) {
        this.apiService = apiService;
    }

    @RequestMapping(value={"/apiParam"})
    public void autoParam(HttpServletRequest request) throws Exception {
        this.testTable = "";
        String code = request.getParameter("c");
        String bidNtceNo = request.getParameter("no");
        String bidNtceOrd = request.getParameter("ord");
        Calendar calendar = Calendar.getInstance();
        endDt = "20250107";
        startDt = "20250107";
        this.logger.info("\ub098\ub77c\uc7a5\ud130 API \uc2dc\uc791 \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
        this.logger.info("\uac80\uc0c9\uae30\uac04 : " + startDt + "-" + endDt);
        this.getBidPublicInfoService("cn");
        this.selectBidPblancInfoService("cn");
        this.logger.info("API \uc785\ucc30\uacf5\uace0(\uacf5\uc0ac) \ub4f1\ub85d\uac74\uc218 : " + insertCnCnt);
        this.logger.info("API \uc785\ucc30\uacf5\uace0(\uacf5\uc0ac) \uc624\ub958\uac74\uc218 : " + errorCnCnt);
        this.logger.info("\ub098\ub77c\uc7a5\ud130 API \uc885\ub8cc \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
        this.logger.info("============================================================================");
    }

    public void getBidPublicInfoService(String code) throws Exception {
        try {
            this.logger.info("\uc785\ucc30\uacf5\uace0 \uae30\ubcf8\uc815\ubcf4 getBidPublicInfoService start...");
            int pageNo = 1;
            int i = 1;
            while (i <= pageNo) {
                if (code.equals("cn")) {
                    PHARM_URL = "http://apis.data.go.kr/1230000/ad/BidPublicInfoService/getBidPblancListInfoCnstwkPPSSrch";
                    PHARM_DATA = "inqryDiv=1&inqryBgnDt=" + startDt + "0000&inqryEndDt=" + endDt + "2359&numOfRows=100&pageNo=" + i;
                }
                URL url = new URL(this.getURLParam(null));
                LinkedHashMap<String, String> paramMap = new LinkedHashMap<String, String>();
                XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
                factory.setNamespaceAware(true);
                XmlPullParser xpp = factory.newPullParser();
                BufferedInputStream bis = new BufferedInputStream(url.openStream());
                xpp.setInput((InputStream)bis, "utf-8");
                String tag = null;
                int event_type = xpp.getEventType();
                ArrayList list = new ArrayList();
                LinkedList<LinkedHashMap<String, String>> resultList = new LinkedList<LinkedHashMap<String, String>>();
                ParamMap paramMap2 = new ParamMap();
                double totalCount = 0.0;
                while (event_type != 1) {
                    if (event_type == 2) {
                        tag = xpp.getName();
                    } else if (event_type == 4) {
                        if (xpp.getText().trim().isEmpty()) {
                            event_type = xpp.next();
                            continue;
                        }
                        if (tag.equals("totalCount")) {
                            totalCount = Double.parseDouble(xpp.getText()) / 100.0;
                            pageNo = (int)Math.ceil(totalCount);
                        }
                        paramMap.put(tag, xpp.getText());
                        paramMap2.addParameter((Object)tag, (Object)xpp.getText());
                    } else if (event_type == 3 && (tag = xpp.getName()).equals("item")) {
                        block16: {
                            resultList.add(paramMap);
                            paramMap = new LinkedHashMap();
                            if (paramMap2.getParameter("bidMethdNm") != null && paramMap2.getString("bidMethdNm").indexOf("\uc804\uc790\uc785\ucc30") >= 0) {
                                paramMap2.setParameter("code", (Object)code);
                                paramMap2.setParameter("url", (Object)this.getURLParam(null));
                                try {
                                    Boolean isDuplication = this.apiService.isDuplicationBidNtceNo(paramMap2);
                                    if (!isDuplication.booleanValue() && this.apiService.insertBidPblancListInfoCnstwk(paramMap2) && code.equals("cn")) {
                                        ++insertCnCnt;
                                    }
                                }
                                catch (Exception e) {
                                    System.out.println("242error!");
                                    e.printStackTrace();
                                    if (!code.equals("cn")) break block16;
                                    ++errorCnCnt;
                                }
                            }
                        }
                        paramMap2 = new ParamMap();
                    }
                    event_type = xpp.next();
                }
                ++i;
            }
        }
        catch (Exception e) {
            System.out.println(e.getMessage());
            this.logger.info(e.getMessage());
            return;
        }
        this.logger.info("\uc785\ucc30\uacf5\uace0 \uae30\ubcf8\uc815\ubcf4 getBidPublicInfoService end...");
    }

    public void getBidPblancListInfoLicenseLimit(String code, String bidNtceNo, String bidNtceOrd) throws Exception {
        int pageNo = 1;
        String licenseStr = "";
        bidNtceOrd = String.format("%3s", bidNtceOrd).replace(" ", "0");
        int i = 1;
        while (i <= pageNo) {
            if (code.equals("cn")) {
                PHARM_URL = "http://apis.data.go.kr/1230000/ad/BidPublicInfoService/getBidPblancListInfoLicenseLimit";
                PHARM_DATA = "inqryDiv=2&bidNtceNo=" + bidNtceNo + "&bidNtceOrd=" + bidNtceOrd + "&numOfRows=100&pageNo=" + i;
            }
            URL url = new URL(this.getURLParam(null));
            LinkedHashMap<String, String> paramMap = new LinkedHashMap<String, String>();
            XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
            factory.setNamespaceAware(true);
            XmlPullParser xpp = factory.newPullParser();
            BufferedInputStream bis = new BufferedInputStream(url.openStream());
            xpp.setInput((InputStream)bis, "utf-8");
            String tag = null;
            int event_type = xpp.getEventType();
            ArrayList list = new ArrayList();
            LinkedList<LinkedHashMap<String, String>> resultList = new LinkedList<LinkedHashMap<String, String>>();
            ParamMap paramMap2 = new ParamMap();
            double totalCount = 0.0;
            while (event_type != 1) {
                if (event_type == 2) {
                    tag = xpp.getName();
                } else if (event_type == 4) {
                    if (xpp.getText().trim().isEmpty()) {
                        event_type = xpp.next();
                        continue;
                    }
                    if (tag.equals("totalCount")) {
                        totalCount = Double.parseDouble(xpp.getText()) / 100.0;
                        pageNo = (int)Math.ceil(totalCount);
                    }
                    if (tag.equals("lcnsLmtNm") || tag.equals("permsnIndstrytyList")) {
                        if (licenseStr.length() > 0) {
                            licenseStr = licenseStr.concat("^");
                        }
                        licenseStr = licenseStr.concat(xpp.getText().replace("[", "").replace("]", ""));
                    }
                    paramMap.put(tag, xpp.getText());
                    paramMap2.addParameter((Object)tag, (Object)xpp.getText());
                } else if (event_type == 3 && (tag = xpp.getName()).equals("items")) {
                    resultList.add(paramMap);
                    paramMap = new LinkedHashMap();
                    paramMap2.setParameter("code", (Object)code);
                    paramMap2.setParameter("url", (Object)this.getURLParam(null));
                    paramMap2.setParameter("licenseLimit", (Object)licenseStr);
                    try {
                        Boolean isDuplication = this.apiService.isDuplicationBidNtceNo(paramMap2);
                        if (!isDuplication.booleanValue()) {
                            this.apiService.updateBidPblancListInfo(paramMap2);
                        }
                    }
                    catch (Exception e) {
                        System.out.println("354error!");
                    }
                    paramMap2 = new ParamMap();
                }
                event_type = xpp.next();
            }
            ++i;
        }
    }

    public void getBidPblancListInfoCnstwkBsisAmount(String code, String bidNtceNo, String bidNtceOrd) throws Exception {
        int pageNo = 1;
        bidNtceOrd = String.format("%3s", bidNtceOrd).replace(" ", "0");
        int i = 1;
        while (i <= pageNo) {
            if (code.equals("cn")) {
                PHARM_URL = "http://apis.data.go.kr/1230000/ad/BidPublicInfoService/getBidPblancListInfoCnstwkBsisAmount";
                PHARM_DATA = "inqryDiv=2&bidNtceNo=" + bidNtceNo + "&bidNtceOrd=" + bidNtceOrd + "&numOfRows=100&pageNo=" + i;
            }
            URL url = new URL(this.getURLParam(null));
            LinkedHashMap<String, String> paramMap = new LinkedHashMap<String, String>();
            XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
            factory.setNamespaceAware(true);
            XmlPullParser xpp = factory.newPullParser();
            BufferedInputStream bis = new BufferedInputStream(url.openStream());
            xpp.setInput((InputStream)bis, "utf-8");
            String tag = null;
            int event_type = xpp.getEventType();
            ArrayList list = new ArrayList();
            ParamMap paramMap2 = new ParamMap();
            double totalCount = 0.0;
            while (event_type != 1) {
                if (event_type == 2) {
                    tag = xpp.getName();
                } else if (event_type == 4) {
                    if (xpp.getText().trim().isEmpty()) {
                        event_type = xpp.next();
                        continue;
                    }
                    if (tag.equals("totalCount")) {
                        totalCount = Double.parseDouble(xpp.getText()) / 100.0;
                        pageNo = (int)Math.ceil(totalCount);
                    }
                    paramMap.put(tag, xpp.getText());
                    paramMap2.addParameter((Object)tag, (Object)xpp.getText());
                } else if (event_type == 3 && (tag = xpp.getName()).equals("items")) {
                    paramMap = new LinkedHashMap();
                    paramMap2.setParameter("code", (Object)code);
                    paramMap2.setParameter("url", (Object)this.getURLParam(null));
                    Long aPrice = paramMap2.getLong("sftyMngcst") + paramMap2.getLong("rtrfundNon") + paramMap2.getLong("mrfnHealthInsrprm");
                    aPrice = aPrice + (paramMap2.getLong("npnInsrprm") + paramMap2.getLong("odsnLngtrmrcprInsrprm") + paramMap2.getLong("sftyChckMngcst"));
                    if ("Y".equals(paramMap2.getString("qltyMngcstAObjYn"))) {
                        aPrice = aPrice + paramMap2.getLong("qltyMngcst");
                    }
                    paramMap2.setParameter("aPrice", (Object)aPrice);
                    try {
                        ResultDataList resultList = this.apiService.isDuplicationBssamt(paramMap2);
                        for (ResultDataMap map : resultList) {
                            if ("Y".equals(map.getString("amountYN"))) {
                                paramMap2.setParameter("BasePrice_YN", (Object)"Y");
                            } else {
                                paramMap2.setParameter("BasePrice_YN", (Object)"N");
                            }
                            if (this.apiService.updateBidPblancListInfo(paramMap2)) {
                                this.logger.info("api \uae30\ucd08\uae08\uc561==>\uacf5\uace0\ubc88\ud638:" + paramMap2.getParameter("bidNtceNo") + " \uacf5\uace0\ucc28\uc218:" + paramMap2.getString("bidNtceOrd"));
                                continue;
                            }
                            this.logger.error("api \uae30\ucd08\uae08\uc561==>\uacf5\uace0\ubc88\ud638:" + paramMap2.getParameter("bidNtceNo") + " \uacf5\uace0\ucc28\uc218:" + paramMap2.getString("bidNtceOrd"));
                        }
                    }
                    catch (Exception e) {
                        System.out.println("461error!");
                    }
                    paramMap2 = new ParamMap();
                }
                event_type = xpp.next();
            }
            ++i;
        }
    }

    public void getBidPblancListInfoPrtcptPsblRgn(String code, String bidNtceNo, String bidNtceOrd) throws Exception {
        int pageNo = 1;
        String prtcptPsblRgnNmStr = "";
        bidNtceOrd = String.format("%3s", bidNtceOrd).replace(" ", "0");
        int i = 1;
        while (i <= pageNo) {
            if (code.equals("cn")) {
                PHARM_URL = "http://apis.data.go.kr/1230000/ad/BidPublicInfoService/getBidPblancListInfoPrtcptPsblRgn";
                PHARM_DATA = "inqryDiv=2&bidNtceNo=" + bidNtceNo + "&bidNtceOrd=" + bidNtceOrd + "&numOfRows=100&pageNo=" + i;
            }
            URL url = new URL(this.getURLParam(null));
            LinkedHashMap<String, String> paramMap = new LinkedHashMap<String, String>();
            XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
            factory.setNamespaceAware(true);
            XmlPullParser xpp = factory.newPullParser();
            BufferedInputStream bis = new BufferedInputStream(url.openStream());
            xpp.setInput((InputStream)bis, "utf-8");
            String tag = null;
            int event_type = xpp.getEventType();
            ArrayList list = new ArrayList();
            LinkedList<LinkedHashMap<String, String>> resultList = new LinkedList<LinkedHashMap<String, String>>();
            ParamMap paramMap2 = new ParamMap();
            double totalCount = 0.0;
            while (event_type != 1) {
                if (event_type == 2) {
                    tag = xpp.getName();
                } else if (event_type == 4) {
                    if (xpp.getText().trim().isEmpty()) {
                        event_type = xpp.next();
                        continue;
                    }
                    if (tag.equals("totalCount")) {
                        totalCount = Double.parseDouble(xpp.getText()) / 100.0;
                        pageNo = (int)Math.ceil(totalCount);
                    }
                    if (tag.equals("prtcptPsblRgnNm")) {
                        if (prtcptPsblRgnNmStr.length() > 0) {
                            prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat("^");
                        }
                        prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat(xpp.getText());
                    }
                    paramMap.put(tag, xpp.getText());
                    paramMap2.addParameter((Object)tag, (Object)xpp.getText());
                } else if (event_type == 3 && (tag = xpp.getName()).equals("items")) {
                    resultList.add(paramMap);
                    paramMap = new LinkedHashMap();
                    paramMap2.setParameter("code", (Object)code);
                    paramMap2.setParameter("url", (Object)this.getURLParam(null));
                    paramMap2.setParameter("prtcptPsblRgnNm", (Object)prtcptPsblRgnNmStr);
                    try {
                        Boolean isDuplication = this.apiService.isDuplicationBidNtceNo(paramMap2);
                        if (!isDuplication.booleanValue()) {
                            this.apiService.updateBidPblancListInfo(paramMap2);
                        }
                    }
                    catch (Exception e) {
                        System.out.println("560error!");
                    }
                    paramMap2 = new ParamMap();
                }
                event_type = xpp.next();
            }
            ++i;
        }
    }

    public void selectBidPblancInfoService(String code) throws Exception {
        String bidNtceOrd;
        String bidNtceNo;
        ParamMap paramMap = new ParamMap();
        paramMap.setParameter("code", (Object)code);
        paramMap.setParameter("startDt", (Object)startDt);
        paramMap.setParameter("endDt", (Object)endDt);
        this.logger.info("\ucd94\uac00\uc815\ubcf4 API \uc2dc\uc791 \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
        this.logger.info("\uac80\uc0c9\uae30\uac04 : " + startDt + "-" + endDt);
        ResultDataList resultList = new ResultDataList();
        paramMap.setParameter("searchKey", (Object)"licenseLimit");
        resultList = this.apiService.selectBidPublicInfoService2(paramMap);
        for (ResultDataMap map : resultList) {
            bidNtceNo = map.getString("bidNtceNo");
            bidNtceOrd = map.getString("bidNtceOrd");
            try {
                this.getBidPblancListInfoLicenseLimit(code, bidNtceNo, bidNtceOrd);
            }
            catch (Exception exception) {
                // empty catch block
            }
        }
        paramMap.setParameter("searchKey", (Object)"bssamt");
        resultList = this.apiService.selectBidPublicInfoService2(paramMap);
        for (ResultDataMap map : resultList) {
            bidNtceNo = map.getString("bidNtceNo");
            bidNtceOrd = map.getString("bidNtceOrd");
            try {
                this.getBidPblancListInfoCnstwkBsisAmount(code, bidNtceNo, bidNtceOrd);
            }
            catch (Exception exception) {
                // empty catch block
            }
        }
        paramMap.setParameter("searchKey", (Object)"prtcptPsblRgnNm");
        resultList = this.apiService.selectBidPublicInfoService2(paramMap);
        for (ResultDataMap map : resultList) {
            bidNtceNo = map.getString("bidNtceNo");
            bidNtceOrd = map.getString("bidNtceOrd");
            try {
                this.getBidPblancListInfoPrtcptPsblRgn(code, bidNtceNo, bidNtceOrd);
            }
            catch (Exception exception) {
                // empty catch block
            }
        }
        this.setTNoticeBase("cn", "", "");
    }

    public void setTNoticeBase(String code, String bidNtceNo, String bidNtceOrd) {
        ParamMap paramMap = new ParamMap();
        paramMap.setParameter("code", (Object)code);
        if (!bidNtceNo.equals("")) {
            paramMap.setParameter("bidNtceNo", (Object)bidNtceNo);
            paramMap.setParameter("bidNtceOrd", (Object)bidNtceOrd);
        }
        paramMap.setParameter("testTable", (Object)this.testTable);
        paramMap.setParameter("startDt", (Object)startDt);
        paramMap.setParameter("endDt", (Object)endDt);
        this.logger.info("API \uc6f9DB \uc774\uad00 \uc2dc\uc791 \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
        if (!this.debug.equals("Y")) {
            paramMap.setParameter("webYN", (Object)"N");
        }
        this.getTNoticeBaseWebYN(paramMap);
        if (!this.debug.equals("Y")) {
            paramMap.setParameter("webYN", (Object)"");
            paramMap.setParameter("AmountYN", (Object)"N");
        }
        this.getTNoticeBaseAmountYN(paramMap);
        if (!this.debug.equals("Y")) {
            paramMap.setParameter("AmountYN", (Object)"");
            paramMap.setParameter("licenseLimitYN", (Object)"N");
        }
        this.getTNoticeBaselicenseLimitYN(paramMap);
        if (!this.debug.equals("Y")) {
            paramMap.setParameter("licenseLimitYN", (Object)"");
            paramMap.setParameter("prtcptPsblRgnNmYN", (Object)"N");
        }
        this.getTNoticeBasePrtcptPsblRgnNmYN(paramMap);
        this.logger.info("API \uc6f9DB \uc774\uad00 \ub4f1\ub85d\uac74\uc218 : " + noticeCnt);
        this.logger.info("API \uc6f9DB \uc774\uad00 \uc624\ub958\uac74\uc218 : " + errorNoticeCnt);
        this.logger.info("API \uc6f9DB \uc774\uad00 \uc885\ub8cc \uc2dc\uac04 : " + new Timestamp(System.currentTimeMillis()));
    }

    public void getTNoticeBaseWebYN(ParamMap paramMap) {
        String code = paramMap.getString("code");
        ResultDataList resultList = this.apiService.selectBidPublicInfoService(paramMap);
        for (ResultDataMap map : resultList) {
            ParamMap tempMap = new ParamMap();
            tempMap.addParameter((Object)"noticeNumber", (Object)map.getString("bidNtceNo"));
            tempMap.addParameter((Object)"noticeChasu", (Object)map.getString("bidNtceOrd"));
            tempMap.addParameter((Object)"testTable", (Object)this.testTable);
            try {
                Boolean isDuplication = this.announcementMngService.isDuplicationNoticeNumber(tempMap);
                if (this.debug.equals("Y")) {
                    isDuplication = false;
                }
                if (!isDuplication.booleanValue()) {
                    String dcmtgOprtnDt;
                    String opengDt;
                    String bidPartcptRegistClosDt;
                    String biddocPresentnClosDt;
                    tempMap.addParameter((Object)"noticeName", (Object)map.getString("bidNtceNm"));
                    if (map.getString("rgstTyNm").trim().equals("\uc5f0\uacc4\uae30\uad00 \uacf5\uace0\uac74")) {
                        if (map.getString("ntceInsttNm").trim().equals("\ud55c\uad6d\uc218\ub825\uc6d0\uc790\ub825\uc8fc\uc2dd\ud68c\uc0ac")) {
                            paramMap.setParameter("organName", (Object)"\ud55c\uad6d\uc218\ub825\uc6d0\uc790\ub825");
                        } else {
                            paramMap.setParameter("organName", (Object)map.getString("ntceInsttNm"));
                        }
                        ResultDataMap organMap = this.apiService.selectOrgan(paramMap);
                        if (organMap != null) {
                            tempMap.addParameter((Object)"noticeOrgan", (Object)organMap.getString("organKey"));
                            tempMap.setParameter("perLowLimit", (Object)organMap.getDouble("nStart"));
                            tempMap.setParameter("perHighLimit", (Object)organMap.getDouble("nEnd"));
                        } else {
                            tempMap.addParameter((Object)"noticeOrgan", (Object)"0");
                            tempMap.setParameter("perLowLimit", (Object)98);
                            tempMap.setParameter("perHighLimit", (Object)102);
                        }
                    } else if (map.getString("aplBssCntnts").trim().equals("\ud589\uc790\ubd80")) {
                        tempMap.addParameter((Object)"noticeOrgan", (Object)"2");
                        tempMap.setParameter("perLowLimit", (Object)97);
                        tempMap.setParameter("perHighLimit", (Object)103);
                    } else {
                        tempMap.addParameter((Object)"noticeOrgan", (Object)"1");
                        tempMap.setParameter("perLowLimit", (Object)98);
                        tempMap.setParameter("perHighLimit", (Object)102);
                    }
                    if (map.getString("bidMethdNm").equals("\uc804\uc790\uc785\ucc30")) {
                        tempMap.addParameter((Object)"bidType", (Object)"0");
                    } else {
                        tempMap.addParameter((Object)"bidType", (Object)"1");
                    }
                    paramMap.setParameter("cntrctMth", (Object)map.getString("cntrctCnclsMthdNm"));
                    ResultDataMap resultMap = this.apiService.getContractMethod(paramMap);
                    if (resultMap != null) {
                        tempMap.addParameter((Object)"contractMethod", (Object)resultMap.getString("number"));
                    }
                    if (map.getString("ntceKindNm").equals("\ubcc0\uacbd")) {
                        tempMap.addParameter((Object)"noticeType", (Object)"1");
                    } else if (map.getString("ntceKindNm").equals("\ucde8\uc18c")) {
                        tempMap.addParameter((Object)"noticeType", (Object)"2");
                    } else if (map.getString("ntceKindNm").equals("\uc5f0\uae30")) {
                        tempMap.addParameter((Object)"noticeType", (Object)"3");
                    } else if (map.getString("ntceKindNm").equals("\uae34\uae09")) {
                        tempMap.addParameter((Object)"noticeType", (Object)"0");
                        tempMap.addParameter((Object)"noticeName", (Object)map.getString("bidNtceNm").concat("(\uae34\uae09)"));
                    } else {
                        tempMap.addParameter((Object)"noticeType", (Object)"0");
                    }
                    tempMap.addParameter((Object)"organOrder", (Object)map.getString("ntceInsttNm"));
                    tempMap.addParameter((Object)"organReal", (Object)map.getString("dminsttNm"));
                    tempMap.addParameter((Object)"assumPrice", (Object)map.getString("presmptPrce"));
                    tempMap.addParameter((Object)"evaluationStandard", (Object)map.getString("aplBssCntnts"));
                    if (map.getString("sucsfbidLwltRate").length() == 0) {
                        tempMap.addParameter((Object)"noticeLowLimit", (Object)0);
                    } else {
                        tempMap.addParameter((Object)"noticeLowLimit", (Object)map.getString("sucsfbidLwltRate"));
                    }
                    String bidBeginDt = map.getString("bidBeginDt");
                    if (bidBeginDt.length() >= 12) {
                        tempMap.addParameter((Object)"startBidTimeDate", (Object)bidBeginDt.substring(0, 10));
                        tempMap.addParameter((Object)"startBidTimeHour", (Object)bidBeginDt.substring(11, 13));
                        tempMap.addParameter((Object)"startBidTimeMin", (Object)bidBeginDt.substring(14, 16));
                    }
                    if ((biddocPresentnClosDt = map.getString("bidClseDt")).length() >= 12) {
                        tempMap.addParameter((Object)"closeBidTimeDate", (Object)biddocPresentnClosDt.substring(0, 10));
                        tempMap.addParameter((Object)"closeBidTimeHour", (Object)biddocPresentnClosDt.substring(11, 13));
                        tempMap.addParameter((Object)"closeBidTimeMin", (Object)biddocPresentnClosDt.substring(14, 16));
                    }
                    if ((bidPartcptRegistClosDt = map.getString("bidQlfctRgstDt")).length() >= 12) {
                        tempMap.addParameter((Object)"bidJoinFinishTimeDate", (Object)bidPartcptRegistClosDt.substring(0, 10));
                        tempMap.addParameter((Object)"bidJoinFinishTimeHour", (Object)bidPartcptRegistClosDt.substring(11, 13));
                        tempMap.addParameter((Object)"bidJoinFinishTimeMin", (Object)bidPartcptRegistClosDt.substring(14, 16));
                    }
                    if ((opengDt = map.getString("opengDt")).length() >= 12) {
                        tempMap.addParameter((Object)"openBidTimeDate", (Object)opengDt.substring(0, 10));
                        tempMap.addParameter((Object)"openBidTimeHour", (Object)opengDt.substring(11, 13));
                        tempMap.addParameter((Object)"openBidTimeMin", (Object)opengDt.substring(14, 16));
                    }
                    if ((dcmtgOprtnDt = map.getString("dcmtgOprtnDt")).length() >= 12) {
                        tempMap.addParameter((Object)"explainTimeDate", (Object)dcmtgOprtnDt.substring(0, 10));
                        tempMap.addParameter((Object)"explainTimeHour", (Object)dcmtgOprtnDt.substring(11, 13));
                        tempMap.addParameter((Object)"explainTimeMin", (Object)dcmtgOprtnDt.substring(14, 16));
                        tempMap.addParameter((Object)"explainLimit", (Object)"1");
                    }
                    tempMap.addParameter((Object)"explainPlace", (Object)map.getString("dcmtgOprtnPlce"));
                    tempMap.addParameter((Object)"coWorkAccept", (Object)map.getString("cmmnSpldmdAgrmntRcptdocMethd"));
                    String NoticeDocument = "";
                    if (map.getString("ntceSpecDocUrl1").length() > 0) {
                        NoticeDocument = String.valueOf(map.getString("ntceSpecDocUrl1")) + "^" + map.getString("ntceSpecFileNm1");
                    }
                    if (map.getString("ntceSpecDocUrl2").length() > 0) {
                        NoticeDocument = NoticeDocument.concat("|" + map.getString("ntceSpecDocUrl2") + "^" + map.getString("ntceSpecFileNm2"));
                    }
                    if (map.getString("ntceSpecDocUrl3").length() > 0) {
                        NoticeDocument = NoticeDocument.concat("|" + map.getString("ntceSpecDocUrl3") + "^" + map.getString("ntceSpecFileNm3"));
                    }
                    if (map.getString("ntceSpecDocUrl4").length() > 0) {
                        NoticeDocument = NoticeDocument.concat("|" + map.getString("ntceSpecDocUrl4") + "^" + map.getString("ntceSpecFileNm4"));
                    }
                    if (map.getString("ntceSpecDocUrl5").length() > 0) {
                        NoticeDocument = NoticeDocument.concat("|" + map.getString("ntceSpecDocUrl5") + "^" + map.getString("ntceSpecFileNm5"));
                    }
                    if (map.getString("ntceSpecDocUrl6").length() > 0) {
                        NoticeDocument = NoticeDocument.concat("|" + map.getString("ntceSpecDocUrl6") + "^" + map.getString("ntceSpecFileNm6"));
                    }
                    tempMap.addParameter((Object)"NoticeDocument", (Object)NoticeDocument);
                    tempMap.addParameter((Object)"inputType", (Object)"0");
                    tempMap.addParameter((Object)"area1", (Object)"00");
                    tempMap.addParameter((Object)"noticeCheckYn", (Object)"N");
                    tempMap.setParameter("debug", (Object)this.debug);
                    if (this.announcementMngService.insertBidPblancInfoAPI(tempMap)) {
                        ++noticeCnt;
                        this.logger.info("web==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
                        continue;
                    }
                    ++errorNoticeCnt;
                    this.logger.error("web==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
                    continue;
                }
                ParamMap isMap = new ParamMap();
                isMap.setParameter("webYN", (Object)"R");
                isMap.setParameter("bidNtceNo", (Object)tempMap.getString("noticeNumber"));
                isMap.setParameter("bidNtceOrd", (Object)tempMap.getString("noticeChasu"));
                this.announcementMngService.updateBidPblancInfoWeb(isMap);
            }
            catch (Exception e) {
                this.logger.error("web==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
            }
        }
    }

    public void getTNoticeBaseAmountYN(ParamMap paramMap) {
        ResultDataList resultList = this.apiService.selectBidPublicInfoServiceNoticeNumber(paramMap);
        for (ResultDataMap map : resultList) {
            ParamMap tempMap = new ParamMap();
            tempMap.setParameter("number", (Object)map.getString("number"));
            tempMap.addParameter((Object)"noticeNumber", (Object)map.getString("bidNtceNo"));
            tempMap.addParameter((Object)"noticeChasu", (Object)map.getString("bidNtceOrd"));
            tempMap.setParameter("BasePrice_YN", (Object)map.getString("basePriceYN"));
            tempMap.addParameter((Object)"basePrice", (Object)map.getString("bssamt"));
            if (map.getDouble("rsrvtnPrceRngBgnRate") != null && !map.getString("rsrvtnPrceRngBgnRate").equals("")) {
                tempMap.setParameter("perLowLimit", (Object)(100.0 - Math.abs(map.getDouble("rsrvtnPrceRngBgnRate"))));
            } else {
                tempMap.setParameter("perLowLimit", (Object)0);
            }
            if (map.getDouble("rsrvtnPrceRngEndRate") != null && !map.getString("rsrvtnPrceRngEndRate").equals("")) {
                tempMap.setParameter("perHighLimit", (Object)(100.0 + Math.abs(map.getDouble("rsrvtnPrceRngEndRate"))));
            } else {
                tempMap.setParameter("perHighLimit", (Object)0);
            }
            tempMap.setParameter("A_price", (Object)map.getLong("aPrice"));
            tempMap.setParameter("costPrice", (Object)map.getLong("bssAmtPurcnstcst"));
            tempMap.setParameter("debug", (Object)this.debug);
            tempMap.setParameter("runCode", (Object)"Amount");
            tempMap.setParameter("testTable", (Object)this.testTable);
            if (this.announcementMngService.updateBidPblancInfoAPI(tempMap)) {
                this.logger.info("Amount==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
                continue;
            }
            this.logger.error("Amount==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
        }
    }

    public void getTNoticeBaselicenseLimitYN(ParamMap paramMap) {
        ResultDataList resultList = this.apiService.selectBidPublicInfoServiceNoticeNumber(paramMap);
        for (ResultDataMap map : resultList) {
            try {
                ParamMap tempMap = new ParamMap();
                tempMap.setParameter("number", (Object)map.getString("number"));
                tempMap.addParameter((Object)"noticeNumber", (Object)map.getString("bidNtceNo"));
                tempMap.addParameter((Object)"noticeChasu", (Object)map.getString("bidNtceOrd"));
                tempMap.addParameter((Object)"lcnsLmttList", (Object)map.getString("licenseLimit"));
                tempMap.setParameter("debug", (Object)this.debug);
                tempMap.setParameter("runCode", (Object)"licenseLimit");
                tempMap.setParameter("testTable", (Object)this.testTable);
                if (this.announcementMngService.updateBidPblancInfoAPI(tempMap)) {
                    this.logger.info("licenseLimit==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
                    continue;
                }
                this.logger.error("licenseLimit==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
            }
            catch (Exception exception) {
                // empty catch block
            }
        }
    }

    public void getTNoticeBasePrtcptPsblRgnNmYN(ParamMap paramMap) {
        ResultDataList resultList = this.apiService.selectBidPublicInfoServiceNoticeNumber(paramMap);
        for (ResultDataMap map : resultList) {
            try {
                ParamMap tempMap = new ParamMap();
                tempMap.setParameter("number", (Object)map.getString("number"));
                tempMap.addParameter((Object)"noticeNumber", (Object)map.getString("bidNtceNo"));
                tempMap.addParameter((Object)"noticeChasu", (Object)map.getString("bidNtceOrd"));
                String prtcptPsblRgnNmStr = map.getString("prtcptPsblRgnNm");
                if (map.getString("jntcontrctDutyRgnNm1").length() > 0) {
                    if (prtcptPsblRgnNmStr.length() > 0) {
                        prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat("^");
                    }
                    prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat(map.getString("jntcontrctDutyRgnNm1"));
                }
                if (map.getString("jntcontrctDutyRgnNm2").length() > 0) {
                    if (prtcptPsblRgnNmStr.length() > 0) {
                        prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat("^");
                    }
                    prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat(map.getString("jntcontrctDutyRgnNm2"));
                }
                if (map.getString("jntcontrctDutyRgnNm3").length() > 0) {
                    if (prtcptPsblRgnNmStr.length() > 0) {
                        prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat("^");
                    }
                    prtcptPsblRgnNmStr = prtcptPsblRgnNmStr.concat(map.getString("jntcontrctDutyRgnNm3"));
                }
                tempMap.addParameter((Object)"prtcptPsblRgnNm", (Object)prtcptPsblRgnNmStr);
                tempMap.setParameter("debug", (Object)this.debug);
                tempMap.setParameter("runCode", (Object)"prtcptPsblRgnNm");
                tempMap.setParameter("testTable", (Object)this.testTable);
                if (this.announcementMngService.updateBidPblancInfoAPI(tempMap)) {
                    this.logger.info("localLimit==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
                    continue;
                }
                this.logger.error("localLimit==>\uacf5\uace0\ubc88\ud638:" + tempMap.getParameter("noticeNumber") + " \uacf5\uace0\ucc28\uc218:" + tempMap.getString("noticeChasu"));
            }
            catch (Exception exception) {
                // empty catch block
            }
        }
    }

    public ParamMap getEbidKwater(String url) throws Exception {
        ParamMap rateMap = new ParamMap();
        String paramURL = "https://ebid.kwater.or.kr/wq/index.do?w2xPath=/ui/index.xml&view=/bidpblanc/bidpblancsttus/BIDBD32000002.xml&tndrPbanno=B3202000351";
        Document doc = Jsoup.connect((String)paramURL).get();
        return rateMap;
    }

    @RequestMapping(value={"/apiUserTest"})
    public void getTestUser(ParamMap paramMap) throws Exception {
        ResultDataList resultList = this.apiService.selectTest(paramMap);
        for (ResultDataMap map : resultList) {
            paramMap.setParameter("mp_c_kind", (Object)this.getPrcrmntCorpIndstrytyInfo(map.getString("mpBusyNum")));
            paramMap.setParameter("mp_busy_num", (Object)map.getString("mpBusyNum"));
            this.apiService.updateTCompanyInfoAPI2(paramMap);
        }
    }

    @RequestMapping(value={"/apiUserTestCode"})
    public void apiUserTestCode(HttpServletRequest request) throws Exception {
        ParamMap paramMap = new ParamMap();
        ResultDataList resultList = this.apiService.selectTestCode(paramMap);
        for (ResultDataMap map : resultList) {
            paramMap.setParameter("indstrytyCdStr", (Object)this.getPrcrmntCorpIndstrytyInfo(map.getString("mpBusyNum")));
            paramMap.setParameter("mp_busy_num", (Object)map.getString("mpBusyNum"));
            this.apiService.updateTCompanyInfoAPICode(paramMap);
        }
    }

    @RequestMapping(value={"/apiUser"})
    public void getUsrInfoService(String in, String s1, String s2) throws Exception {
        int pageNo = 1;
        String licenseStr = "";
        int i = 1;
        while (i <= pageNo) {
            String param_data = "inqryDiv=2&inqryBgnDt=" + s1 + "&inqryEndDt=" + s2 + "&numOfRows=500&pageNo=" + i;
            if (in.equals("3")) {
                param_data = "inqryDiv=3&bizno=" + s1 + "&numOfRows=500&pageNo=" + i;
            }
            String param_url = "http://apis.data.go.kr/1230000/ao/UsrInfoService/getPrcrmntCorpBasicInfo?" + param_data + "&ServiceKey=RS916uiME%2FiVDVDru63nZCVCkLZBXmldMbYvKfRIMrMTUw%2FPTAliNG3GVKfS5Rpw2jaUNdNBMadJC4KmevH1JA%3D%3D";
            URL url = new URL(param_url);
            XmlPullParserFactory factory = XmlPullParserFactory.newInstance();
            factory.setNamespaceAware(true);
            XmlPullParser xpp = factory.newPullParser();
            BufferedInputStream bis = new BufferedInputStream(url.openStream());
            xpp.setInput((InputStream)bis, "utf-8");
            String tag = null;
            int event_type = xpp.getEventType();
            ArrayList list = new ArrayList();
            ParamMap paramMap = new ParamMap();
            double totalCount = 0.0;
            while (event_type != 1) {
                if (event_type == 2) {
                    tag = xpp.getName();
                } else if (event_type == 4) {
                    if (xpp.getText().trim().isEmpty()) {
                        event_type = xpp.next();
                        continue;
                    }
                    if (tag.equals("totalCount")) {
                        totalCount = Double.parseDouble(xpp.getText()) / 500.0;
                        pageNo = (int)Math.ceil(totalCount);
                    }
                    if (tag.equals("bizno")) {
                        tag = "mp_busy_num";
                    } else if (tag.equals("corpNm")) {
                        tag = "mp_c_name";
                    } else if (tag.equals("ceoNm")) {
                        tag = "mp_president";
                    }
                    paramMap.put((Object)tag, (Object)xpp.getText());
                } else if (event_type == 3 && (tag = xpp.getName()).equals("item")) {
                    try {
                        if (paramMap.getString("corpBsnsDivNm").indexOf("\uacf5\uc0ac") > -1) {
                            Boolean isDuplication = this.apiService.isDuplicationCompany2(paramMap);
                            Boolean isDuplication2 = this.apiService.isDuplicationCompany3(paramMap);
                            Boolean isDuplication3 = this.apiService.isDuplicationCompany4(paramMap);
                            if (isDuplication3.booleanValue()) {
                                paramMap.setParameter("mp_c_kind", (Object)this.getPrcrmntCorpIndstrytyInfo(paramMap.getParameter("mp_busy_num")));
                                this.apiService.updateTCompanyInfoAPI2(paramMap);
                            }
                            if (!isDuplication.booleanValue() || isDuplication2.booleanValue()) {
                                String localStr = paramMap.getString("rgnNm");
                                if (localStr.length() > 0) {
                                    String local1 = localStr.split(" ")[0];
                                    String local2 = "";
                                    if (localStr.split(" ").length > 1) {
                                        local2 = localStr.split(" ")[1];
                                    }
                                    local1 = local1.equals("\uacbd\uc0c1\ub0a8\ub3c4") ? "\uacbd\ub0a8" : (local1.equals("\uacbd\uc0c1\ubd81\ub3c4") ? "\uacbd\ubd81" : (local1.equals("\ucda9\uccad\ubd81\ub3c4") ? "\ucda9\ubd81" : (local1.equals("\ucda9\uccad\ub0a8\ub3c4") ? "\ucda9\ub0a8" : (local1.equals("\uc804\ub77c\ubd81\ub3c4") ? "\uc804\ubd81" : (local1.equals("\uc804\ub77c\ub0a8\ub3c4") ? "\uc804\ub0a8" : (local1.equals("\uc138\uc885\ud2b9\ubcc4\uc790\uce58\uc2dc") ? "\uc138\uc885" : (local1.equals("\uac15\uc6d0\ub3c4") ? "\uac15\uc6d0" : (local1.equals("\uacbd\uae30\ub3c4") ? "\uacbd\uae30" : (local1.equals("\uc11c\uc6b8\ud2b9\ubcc4\uc2dc") ? "\uc11c\uc6b8" : (local1.equals("\uc778\ucc9c\uad11\uc5ed\uc2dc") ? "\uc778\ucc9c" : (local1.equals("\ub300\uad6c\uad11\uc5ed\uc2dc") ? "\ub300\uad6c" : (local1.equals("\ubd80\uc0b0\uad11\uc5ed\uc2dc") ? "\ubd80\uc0b0" : (local1.equals("\uad11\uc8fc\uad11\uc5ed\uc2dc") ? "\uad11\uc8fc" : (local1.equals("\ub300\uc804\uad11\uc5ed\uc2dc") ? "\ub300\uc804" : (local1.equals("\uc6b8\uc0b0\uad11\uc5ed\uc2dc") ? "\uc6b8\uc0b0" : (local1.equals("\uc81c\uc8fc\ud2b9\ubcc4\uc790\uce58\ub3c4") ? "\uc81c\uc8fc" : local1.substring(0, 2)))))))))))))))));
                                    ParamMap localMap = new ParamMap();
                                    localMap.addParameter((Object)"local1", (Object)local1);
                                    localMap.addParameter((Object)"local2", (Object)"");
                                    ResultDataMap resultMap = this.apiService.getLocalInfo2(localMap);
                                    String local1Code = "";
                                    if (resultMap != null) {
                                        local1Code = resultMap.getString("charCode");
                                    }
                                    paramMap.setParameter("mp_local1", (Object)local1Code);
                                    localMap.addParameter((Object)"local2", (Object)local2);
                                    ResultDataMap resultMap2 = this.apiService.getLocalInfo2(localMap);
                                    String local2Code = "";
                                    if (resultMap2 != null) {
                                        local2Code = resultMap2.getString("charCode");
                                    }
                                    paramMap.setParameter("mp_local2", (Object)local2Code);
                                }
                                paramMap.setParameter("mp_c_kind", (Object)this.getPrcrmntCorpIndstrytyInfo(paramMap.getParameter("mp_busy_num")));
                                if (!isDuplication.booleanValue()) {
                                    this.apiService.insertTCompanyInfoAPI(paramMap);
                                }
                            }
                        }
                    }
                    catch (Exception e) {
                        System.out.println("1265error!");
                    }
                    paramMap = new ParamMap();
                }
                event_type = xpp.next();
            }
            ++i;
        }
    }

    @RequestMapping(value={"/apiUser1"})
    public String getPrcrmntCorpIndstrytyInfo(String bizno) throws Exception {
        ParamMap paramMap = new ParamMap();
        String licenseStr = "";
        String paramURL = "http://apis.data.go.kr/1230000/ao/UsrInfoService/getPrcrmntCorpIndstrytyInfo?inqryDiv=1&bizno=" + bizno + "&numOfRows=100&pageNo=1&ServiceKey=RS916uiME%2FiVDVDru63nZCVCkLZBXmldMbYvKfRIMrMTUw%2FPTAliNG3GVKfS5Rpw2jaUNdNBMadJC4KmevH1JA%3D%3D";
        Document doc = Jsoup.connect((String)paramURL).get();
        Elements titles = doc.select("item");
        for (Element e : titles) {
            String indstrytyNm = e.getElementsByTag("indstrytyNm").text();
            String indstrytyCd = e.getElementsByTag("indstrytyCd").text();
            try {
                paramMap.setParameter("searchKeyword", (Object)indstrytyCd);
                Boolean isDuplication = this.apiService.getLicenseCount(paramMap);
                if (!isDuplication.booleanValue()) continue;
                if (licenseStr.length() > 0) {
                    licenseStr = licenseStr.concat(",");
                }
                licenseStr = licenseStr.concat(indstrytyCd);
            }
            catch (Exception exception) {
                // empty catch block
            }
        }
        return licenseStr;
    }

    @RequestMapping(value={"/rivalList2Cnt"})
    public void rivalList2Cnt() throws Exception {
        ResultDataList resultList = this.apiService.getRivalList2();
        System.out.println(resultList.size());
    }

    private String getURLParam(String search) {
        String url = String.valueOf(PHARM_URL) + "?" + PHARM_DATA + "&ServiceKey=" + KEY;
        if (search != null) {
            url = String.valueOf(url) + "&yadmNm" + search;
        }
        return url;
    }
}
