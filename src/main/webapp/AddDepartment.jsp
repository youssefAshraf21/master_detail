<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Department</title>
</head>
<body>

<h2>Add New Department</h2>

<form method="post">
    Department Name:
    <input type="text" name="deptName" required>
    <br><br>
    <input type="submit" value="Add Department">
</form>

<br>
<a href="departments.jsp">Back</a> 

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String deptName = request.getParameter("deptName");

        if (deptName != null && !deptName.trim().isEmpty()) {

            String url = "jdbc:mysql://localhost:3306/youssef";
            String username = "root";
            String pass = "2410";

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, pass);

            String sql =
                "INSERT INTO department (DepartmentName) VALUES (?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, deptName);
            ps.executeUpdate();

            ps.close();
            con.close();

           
            response.sendRedirect("departments.jsp");
        }
    }
%>

</body>
</html>
