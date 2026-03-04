<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String idStr = request.getParameter("EmployeeID");

    if (idStr != null) {
        int id = Integer.parseInt(idStr);

        String url = "jdbc:mysql://localhost:3306/youssef";
        String user = "root";
        String pass = "2410";

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pass);

        String sql = "DELETE FROM employees WHERE EmployeeID = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);

        ps.executeUpdate();

        ps.close();
        con.close();
    }

    // Redirect BACK immediately
    response.sendRedirect("index.jsp");
%>
