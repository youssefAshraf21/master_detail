<%@ page import="java.sql.*" %>

<%
    int deptId = Integer.parseInt(request.getParameter("DepartmentID"));

    String url = "jdbc:mysql://localhost:3306/youssef";
    String username = "root";
    String pass = "2410";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, username, pass);

    String deleteEmployees = "DELETE FROM employees WHERE DepartmentID = ?";
    PreparedStatement psEmp = con.prepareStatement(deleteEmployees);
    psEmp.setInt(1, deptId);
    psEmp.executeUpdate();

    String deleteDept = "DELETE FROM department WHERE DepartmentID = ?";
    PreparedStatement psDept = con.prepareStatement(deleteDept);
    psDept.setInt(1, deptId);
    psDept.executeUpdate();

    psEmp.close();
    psDept.close();
    con.close();

    response.sendRedirect("departments.jsp");
%>
