package master_detail;

import java.io.IOException;
import java.sql.*;
import java.util.regex.Pattern;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateEmployeeAjax")
public class UpdateEmployeeAjax extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/plain"); // plain text

        try {
        	String idStr = request.getParameter("id");
            String fname = request.getParameter("fname");
            String lname = request.getParameter("lname");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            
            
            if (idStr==null || fname == null || lname == null || email == null || phone == null
            		|| fname.trim().isEmpty() || lname.trim().isEmpty() || email.trim().isEmpty() || phone.trim().isEmpty()) {
            	
            	response.getWriter().print("emply failds");
            	return;
            }
            
            if (fname.matches(".*\\d.*") || lname.matches(".*\\d.*")) {
                response.getWriter().print("error: Name must be letters only.");
                return;
            }
            
            if(!phone.matches("[0-9]+")) {
            	response.getWriter().print("error: Phone must Be numbers only.");
                return;
            }
            if(phone.length()<11) {
            	response.getWriter().print("error: should be 11 number.");
            	return;
            }

         String regex = "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,6}$";

         if (email == null || !Pattern.matches(regex, email)) {
             response.getWriter().print("error: Invalid email format.");
             return;
         }
            
            int id = Integer.parseInt(idStr);
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/youssef", "root", "2410");

            String sql = "UPDATE employees SET EmployeeFName=?, EmployeeLName=?, Email=?, Phone=? WHERE EmployeeID=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, fname);
            ps.setString(2, lname);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setInt(5, id);

            int rows = ps.executeUpdate();
            ps.close();
            con.close();

            if (rows > 0) {
                response.getWriter().print("success");
            } else {
                response.getWriter().print("error: no rows updated");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("error: " + e.getMessage());
        }
    }
}

