package kr.co.mrbid1.cmm.rest.web;

import java.io.IOException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.io.IOUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.http.Header;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import anselm.core.collection.ParamMap;
import anselm.core.http.HttpResult;
import anselm.core.util.HttpUtil;
import anselm.spring.mvc.controller.BasicAbstractController;

@Controller
@RequestMapping("/webcmm/rest/proxy")
public class RestfulProxyController extends BasicAbstractController {

	private final String REQUEST_URL_KEY = "proxy_request_url";
	
	@RequestMapping("/send")
	public void proxySend(HttpServletRequest request, HttpServletResponse response) throws IOException {
		
		ParamMap paramMap = new ParamMap(request);
		
		// 요청 URL 조회
		String url = paramMap.getParameter(REQUEST_URL_KEY);
		
		// 요청 URL 삭제 (파라미터로 날릴 필요가 없으므로...)
		paramMap.removeParameter(REQUEST_URL_KEY);
		
		String method = request.getMethod();
		Header[] requestHeaders = HttpUtil.getHeaderArray(request);
		
		HttpResult httpResult = new HttpResult();
		
		if (StringUtils.equalsIgnoreCase(method, "post")) {
			httpResult = httpCaller.sendPost(url, requestHeaders, paramMap);
		} else if (StringUtils.equalsIgnoreCase(method, "get")) {
			httpResult = httpCaller.sendGet(url, paramMap);
		}

		IOUtils.write(httpResult.getBody(), response.getOutputStream());
	}
	
}
