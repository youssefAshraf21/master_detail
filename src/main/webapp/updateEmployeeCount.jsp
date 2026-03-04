<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<html>
<head>
<meta charset="UTF-8">
<title>Edit Department</title>
</head>
<body>

<%
String id = request.getParameter("DepartmentID");

if (id == null) {
    out.println("Department not found");
    return;
}

String url = "jdbc:mysql://localhost:3306/youssef";
String user = "root";
String pass = "2410";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(url, user, pass);

String sql = "SELECT * FROM department WHERE DepartmentID = ?";
PreparedStatement ps = con.prepareStatement(sql);
ps.setInt(1, Integer.parseInt(id));

ResultSet rs = ps.executeQuery();

if (!rs.next()) {
    out.println("Department not found");
    return;
}
%>

<h2>Edit Department</h2>

<form action="updateDep.jsp" method="post">

    <!-- Hidden ID -->
    <input type="hidden" name="DepartmentID" value="<%= rs.getInt("DepartmentID") %>">

    Department Name:
    <input type="text" name="DepartmentName"
           value="<%= rs.getString("DepartmentName") %>" required>
    <br><br>

    <input type="submit" value="Update Department">
</form>

<%
rs.close();
ps.close();
con.close();
%>

</body>
</html>
