<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String idStr = request.getParameter("EmployeeID");
    if (idStr == null) {
        out.println("EmployeeID is missing");
        return;
    }

    int id = Integer.parseInt(idStr);

    String fname = request.getParameter("EmployeeFName");
    String lname = request.getParameter("EmployeeLName");
    String deptStr = request.getParameter("DepartmentID");
    String email = request.getParameter("Email");
    String phone = request.getParameter("Phone");
    String dob = request.getParameter("DateOfBirth");

    if (deptStr == null || deptStr.isEmpty()) {
        out.println("DepartmentID is missing");
        return;
    }

    int dept = Integer.parseInt(deptStr);

    String url = "jdbc:mysql://localhost:3306/youssef";
    String user = "root";
    String pass = "2410";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);

    String sql = "UPDATE employees SET EmployeeFName=?, EmployeeLName=?, DepartmentID=?, Email=?, Phone=?, DateOfBirth=? WHERE EmployeeID=?";
    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1, fname);
    ps.setString(2, lname);
    ps.setInt(3, dept);
    ps.setString(4, email);
    ps.setString(5, phone);
    ps.setString(6, dob);
    ps.setInt(7, id);

    ps.executeUpdate();

    ps.close();
    con.close();

    response.sendRedirect("employees.jsp");
%>
