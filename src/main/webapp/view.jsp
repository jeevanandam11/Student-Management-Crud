<%@page import="java.sql.ResultSet"%> <%@ page language="java"
contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%> <%@page
import="crud.UserCrud,crud.Variables,java.sql.ResultSet" %>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="ISO-8859-1" />
    <title>Insert title here</title>
  </head>
  <body>
    <center>
      <h1>Student Record Details!.....</h1>
      <% ResultSet rs=UserCrud.getAllRecords(); %>
      <table border="1">
        <tr>
          <th>StdId</th>
          <th>Name</th>
          <th>Email</th>
          <th>Gender</th>
          <th>Address</th>
          <th>Country</th>
          <th>Edit</th>
          <th>Delete</th>
        </tr>
        <% int y=1;
        while(rs.next()) {%>
        <tr><td><%=y %></td>
          
          <td><%=rs.getString("name") %></td>
          <td><%=rs.getString("email") %></td>
          <td><%=rs.getString("gender") %></td>
          <td><%=rs.getString("address") %></td>
          <td><%=rs.getString("country") %></td>
          <td>
            <form action="editform.jsp" >
              <input type="hidden" name="id" value="<%=rs.getInt("id")%>">
              <input type="submit" value="edit" />
            </form>
          </td>
          <td>
            <form action="deleteuser.jsp">
              <input type="hidden" name="stdid" value="<%=rs.getInt("id") %>">
              <input type="submit" value="delete" />
            </form>
          </td>
        </tr>
        <% ++y; }%>
      </table>
      <br>
      <a href="adduserform.jsp"
        ><button type="button" class="inputs">Add User</button></a
      >
      <a href="view.jsp"><button class="inputs">View all Records</button></a>
    </center>
  </body>
</html>
