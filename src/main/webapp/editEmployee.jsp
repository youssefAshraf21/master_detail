<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>
</head>
<body>

<%
    String id = request.getParameter("EmployeeID");

    String url = "jdbc:mysql://localhost:3306/youssef";
    String user = "root";
    String pass = "2410";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);

    String sql = "SELECT * FROM employees WHERE EmployeeID = ?";
    PreparedStatement ps = con.prepareStatement(sql);
    ps.setInt(1, Integer.parseInt(id));

    ResultSet rs = ps.executeQuery();
    rs.next(); // move to the row
%>

<h2>Edit Employee</h2>

<form action="updateEmployee.jsp" method="post">
    <input type="hidden" name="EmployeeID" value="<%= rs.getInt("EmployeeID") %>">

    First Name:
    <input type="text" name="EmployeeFName" value="<%= rs.getString("EmployeeFName") %>" required><br><br>

    Last Name:
    <input type="text" name="EmployeeLName" value="<%= rs.getString("EmployeeLName") %>" required><br><br>

    Department ID:
    <input type="number" name="DepartmentID" value="<%= rs.getInt("DepartmentID") %>" required><br><br>

    Email:
    <input type="email" name="Email" value="<%= rs.getString("Email") %>" required><br><br>

    Phone:
    <input type="text" name="Phone" value="<%= rs.getString("Phone") %>" required><br><br>

    Date of Birth:
    <input type="date" name="DateOfBirth" value="<%= rs.getDate("DateOfBirth") %>" required><br><br>

    <input type="submit" value="Update Employee">
</form>

<%
    rs.close();
    ps.close();
    con.close();
%>

</body>
</html>
