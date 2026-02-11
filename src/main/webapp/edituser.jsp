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
u.setId(Integer.parseInt(request.getParameter("id")));
u.setName(request.getParameter("name"));
u.setEmail(request.getParameter("email"));
u.setAddress(request.getParameter("address"));
u.setGender(request.getParameter("gender"));
u.setCountry(request.getParameter("country"));
int i=UserCrud.update(u);
System.out.println(i);
response.sendRedirect("view.jsp");
%>


</body>
</html>