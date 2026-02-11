<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="crud.UserCrud" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="u" class="crud.Variables"></jsp:useBean>
<jsp:setProperty property="*" name="u"/>
<%
u.setId(Integer.parseInt(request.getParameter("stdid")));
UserCrud.delete(u);
response.sendRedirect("view.jsp");

%>
</body>
</html>