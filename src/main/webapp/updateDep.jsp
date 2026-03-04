<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
String idStr = request.getParameter("DepartmentID");
String depName = request.getParameter("DepartmentName");

if (idStr == null || depName == null) {
    out.println("Invalid request");
    return;
}

int deptId = Integer.parseInt(idStr);

String url = "jdbc:mysql://localhost:3306/youssef";
String user = "root";
String pass = "2410";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(url, user, pass);

String sql = "UPDATE department SET DepartmentName = ? WHERE DepartmentID = ?";
PreparedStatement ps = con.prepareStatement(sql);

ps.setString(1, depName);
ps.setInt(2, deptId);

ps.executeUpdate();

ps.close();
con.close();

// Redirect back to departments list
response.sendRedirect("departments.jsp");
%>
