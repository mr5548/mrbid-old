<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
Success!
<%
String serverIp = request.getServerName()+":"+request.getServerPort();
out.print(serverIp);
%>
