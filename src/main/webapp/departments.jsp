<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Departments Management</title>

<style>
table {
    border-collapse: collapse;
    width: 100%;
}
th, td {
    padding: 8px;
    border: 1px solid #ccc;
    text-align: left; 
}
button {
    padding: 4px 10px;
    cursor: pointer;
    margin-bottom: 10px; 
}
.nav-button {
    margin-top: 20px;
    width: auto; 
    padding: 10px 20px;
}
</style>
</head>
<body>

<h2>Department Employee Count</h2>

<a href="AddDepartment.jsp">
    <button type="button">Add New Department</button>
</a>

<table>
    <tr>
        <th>Department ID</th>
        <th>Department Name</th>
        <th>Total Employees</th>
        <th>Delete</th>
        <th>change Name</th>
    </tr>
<%
    String url = "jdbc:mysql://localhost:3306/youssef";
    String username = "root";
    String pass = "2410";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, username, pass);

        String sqlCount =
            "SELECT d.DepartmentID, d.DepartmentName, COUNT(e.EmployeeID) AS TotalEmployees " +
            "FROM department d " +
            "LEFT JOIN employees e ON d.DepartmentID = e.DepartmentID " +
            "GROUP BY d.DepartmentID, d.DepartmentName";

        Statement stCount = con.createStatement();
        ResultSet rsCount = stCount.executeQuery(sqlCount);

        while(rsCount.next()) {
            int deptId = rsCount.getInt("DepartmentID");
%>
<tr>
    <td><%= deptId %></td>
    <td><%= rsCount.getString("DepartmentName") %></td>
    <td><%= rsCount.getInt("TotalEmployees") %></td>
    <td>
        <a href="deleteDepartment.jsp?DepartmentID=<%= deptId %>" 
           onclick="return confirm('Are you sure you want to delete this department?');">
           Delete
        </a>
    </td>
    <td>
        <a href="updateEmployeeCount.jsp?DepartmentID=<%= deptId %>">
            <button type="button">Change</button>
        </a>
    </td>
</tr>
<%
        }
        rsCount.close();
        stCount.close();
        con.close();
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
</table>

<form action="index.jsp" style="margin-top: 20px;">
    <input type="submit" value="Back to Employees" style="width: auto; padding: 5px 15px; cursor:pointer;" />
</form>

</body>
</html>