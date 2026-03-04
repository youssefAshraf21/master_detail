package master_detail;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ExportEmployeesHTML")
public class ExportEmployeesHTML extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/vnd.ms-excel");
        response.setHeader("Content-Disposition", "attachment; filename=Employees.xls");

        try (PrintWriter out = response.getWriter()) {

            out.println("<html>");
            out.println("<head><meta charset='UTF-8'></head>");
            out.println("<body>");

            // Table layout
            out.println("<table border='1' cellpadding='8' cellspacing='0' width='100%'>");

            /* ================= HEADER ================= */
            out.println("<tr bgcolor='#2E7D32'>");
            out.println("<th width='80'><font color='white'><b>ID</b></font></th>");
            out.println("<th width='120'><font color='white'><b>First Name</b></font></th>");
            out.println("<th width='120'><font color='white'><b>Last Name</b></font></th>");
            out.println("<th width='140'><font color='white'><b>Department</b></font></th>");
            out.println("<th width='200'><font color='white'><b>Email</b></font></th>");
            out.println("<th width='120'><font color='white'><b>Phone</b></font></th>");
            out.println("<th width='120'><font color='white'><b>Date Of Birth</b></font></th>");
            out.println("</tr>");

            /* ================= DATABASE ================= */
            String url = "jdbc:mysql://localhost:3306/youssef";
            String username = "root";
            String password = "2410";

            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection con = DriverManager.getConnection(url, username, password);
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(
                    "SELECT e.EmployeeID, e.EmployeeFName, e.EmployeeLName, " +
                    "d.DepartmentName, e.Email, e.Phone, e.DateOfBirth " +
                    "FROM employees e " +
                    "INNER JOIN department d ON e.DepartmentID = d.DepartmentID"
                )
            ) {

                boolean even = true;

                while (rs.next()) {
                    String rowColor = even ? "#F5F5F5" : "#FFFFFF";

                    out.println("<tr bgcolor='" + rowColor + "'>");
                    out.println("<td align='center'>" + rs.getInt("EmployeeID") + "</td>");
                    out.println("<td>" + rs.getString("EmployeeFName") + "</td>");
                    out.println("<td>" + rs.getString("EmployeeLName") + "</td>");
                    out.println("<td>" + rs.getString("DepartmentName") + "</td>");
                    out.println("<td>" + rs.getString("Email") + "</td>");
                    out.println("<td align='center'>" + rs.getString("Phone") + "</td>");
                    out.println("<td align='center'>" + rs.getDate("DateOfBirth") + "</td>");
                    out.println("</tr>");

                    even = !even;
                }
            }

            out.println("</table>");
            out.println("</body>");
            out.println("</html>");

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<h3>Error generating Excel file</h3>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
        }
    }
}