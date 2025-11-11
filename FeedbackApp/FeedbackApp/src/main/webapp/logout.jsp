<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
/* End the session so User/Admin both log out */
session.invalidate();
response.sendRedirect("index.jsp");
%>