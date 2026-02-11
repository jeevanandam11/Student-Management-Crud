<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="crud.UserCrud,crud.Variables" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<center>
<jsp:useBean id="obj" class="crud.Variables"></jsp:useBean>
<h1>Edit Your Details</h1>
<%

int v=(Integer.parseInt(request.getParameter("id")));
Variables u=UserCrud.getRecordByID(v);
%>
<form action="edituser.jsp" method="post">
<table border="1">
<tr><td>Name:</td><td><input type="text" name="name" value="<%=u.getName() %>"></td></tr>
<tr><td>Email:</td><td><input type="email" name="email" value="<%=u.getEmail() %>"></td></tr>
<tr><td>Address:</td><td><input type="text" name="address" value="<%=u.getAddress() %>"></td></tr>
<tr><td>Gender:</td><td><input type="text" name="gender" value="<%=u.getGender() %>"></td></tr>
<tr><td>Country:</td><td><input type="text" name="country" value="<%=u.getCountry() %>"></td></tr>
</table><br>
<input type="hidden" name="id" value="<%=u.getId() %>">
<input type="submit" value="save">
</form>
</center>

</body>
</html>