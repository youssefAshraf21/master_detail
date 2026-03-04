<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employees Management</title>

<style>
table {
    border-collapse: collapse;
    width: 100%;
}
th, td {
    padding: 8px;
    border: 1px solid #ccc;
    vertical-align: top; /* Keeps text aligned if an error appears */
}
button {
    padding: 4px 10px;
    cursor: pointer;
}
input {
    width: 100%;
}
/* New style for inline errors */
.error-text {
    color: red;
    font-size: 0.8em;
    display: block;
    margin-top: 2px;
}
</style>

<script>
function enableEdit(id) {
    document.getElementById("fn_" + id).disabled = false;
    document.getElementById("ln_" + id).disabled = false;
    document.getElementById("em_" + id).disabled = false;
    document.getElementById("ph_" + id).disabled = false;

    document.getElementById("editBtn_" + id).style.display = "none";
    document.getElementById("updateBtn_" + id).style.display = "inline";
}

function updateEmployee(id) {
    // Clear any previous error messages before starting
    document.getElementById("err_fn_" + id).innerHTML = "";
    document.getElementById("err_ln_" + id).innerHTML = "";
    document.getElementById("err_em_" + id).innerHTML = "";
    document.getElementById("err_ph_" + id).innerHTML = "";

    let xhr = new XMLHttpRequest();
    xhr.open("POST", "<%=request.getContextPath()%>/UpdateEmployeeAjax", true);
    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

    let data =
        "id=" + encodeURIComponent(id) +
        "&fname=" + encodeURIComponent(document.getElementById("fn_" + id).value) +
        "&lname=" + encodeURIComponent(document.getElementById("ln_" + id).value) +
        "&email=" + encodeURIComponent(document.getElementById("em_" + id).value) +
        "&phone=" + encodeURIComponent(document.getElementById("ph_" + id).value);

    xhr.onload = function () {
        let responseText = this.responseText.trim();
        if (responseText === "success") {
            alert("Employee updated successfully");

            document.getElementById("fn_" + id).disabled = true;
            document.getElementById("ln_" + id).disabled = true;
            document.getElementById("em_" + id).disabled = true;
            document.getElementById("ph_" + id).disabled = true;

            document.getElementById("editBtn_" + id).style.display = "inline";
            document.getElementById("updateBtn_" + id).style.display = "none";
        } else {
            // Check the error message sent from Servlet and put it in the right field
            if (responseText.toLowerCase().includes("name")) {
                document.getElementById("err_fn_" + id).innerHTML = "Invalid name";
                document.getElementById("err_ln_" + id).innerHTML = "Invalid name";
            } else if (responseText.toLowerCase().includes("email")) {
                document.getElementById("err_em_" + id).innerHTML = "Invalid email format";
            } else if (responseText.toLowerCase().includes("phone") || responseText.includes("11")) {
                document.getElementById("err_ph_" + id).innerHTML = "Use 11 digits";
            } else {
                // If it's a general database error, we show it as an alert
                alert("Update failed: " + responseText);
            }
        }
    };

    xhr.send(data);
}
</script>

</head>
<body>

<h2>Employees Detailed List</h2>

<table>
<tr>
    <th>ID</th>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Department</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>

<%
String url = "jdbc:mysql://localhost:3306/youssef";
String user = "root";
String pass = "2410";

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(url, user, pass);
Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
    "SELECT e.*, d.DepartmentName " +
    "FROM employees e " +
    "LEFT JOIN department d ON e.DepartmentID = d.DepartmentID"
);

while(rs.next()) {
    int id = rs.getInt("EmployeeID");
%>

<tr>
    <td><%= id %></td>

    <td>
        <input type="text" id="fn_<%=id%>" value="<%=rs.getString("EmployeeFName")%>" disabled>
        <span id="err_fn_<%=id%>" class="error-text"></span>
    </td>

    <td>
        <input type="text" id="ln_<%=id%>" value="<%=rs.getString("EmployeeLName")%>" disabled>
        <span id="err_ln_<%=id%>" class="error-text"></span>
    </td>

    <td>
        <input type="email" id="em_<%=id%>" value="<%=rs.getString("Email")%>" disabled>
        <span id="err_em_<%=id%>" class="error-text"></span>
    </td>

    <td>
        <input type="tel" id="ph_<%=id%>" value="<%=rs.getString("Phone")%>"
               pattern="[0-9]+" title="Numbers only" disabled>
        <span id="err_ph_<%=id%>" class="error-text"></span>
    </td>

    <td>
        <%= rs.getString("DepartmentName") %>
    </td>

    <td>
        <button id="editBtn_<%=id%>" onclick="enableEdit(<%=id%>)">Edit</button>
        <button id="updateBtn_<%=id%>" onclick="updateEmployee(<%=id%>)" style="display:none;">
            Update
        </button>
    </td>

    <td>
        <a href="deleteEmployee.jsp?EmployeeID=<%=id%>"
           onclick="return confirm('Are you sure?');">
            Delete
        </a>
    </td>
</tr>

<%
}
rs.close();
st.close();
con.close();
%>

</table>

<form action="departments.jsp">
    <input type="submit" value="Go to Departments" />
</form>

<hr><hr>

<h3>Add New Employee</h3>

<form action="AddEmployeeServlet" method="post">
<table style="width:auto;">
<tr>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Department</th>
    <th>Action</th>
</tr>

<tr>
    <td><input type="text" name="fname" required></td>
    <td><input type="text" name="lname" required></td>
    <td><input type="email" name="email" required></td>
    <td><input type="tel" name="phone" pattern="[0-9]+" required></td>

    <td>
        <select name="departmentId" required>
            <option value="">-- Select Department --</option>

            <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con2 = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/youssef", "root", "2410");

            Statement st2 = con2.createStatement();
            ResultSet rs2 = st2.executeQuery("SELECT * FROM department");

            while (rs2.next()) {
            %>
                <option value="<%=rs2.getInt("DepartmentID")%>">
                    <%=rs2.getString("DepartmentName")%>
                </option>
            <%
            }
            rs2.close();
            st2.close();
            con2.close();
            %>
        </select>
    </td>

    <td>
        <button type="submit" style="background-color:blue;color:white;padding:10px;">
            Save Employee
        </button>
    </td>
</tr>
</table>
</form>

<form>

<a href="ExportEmployeesHTML" style="text-decoration:none;">
<button type="button"
        style="background-color:blue;color:white;padding:10px;border:none;border-radius:5px;">
    Export to Excel
</button>
</a>

</form>

</body>
</html>