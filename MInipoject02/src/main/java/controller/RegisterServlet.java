package controller;

import dao.UserDAO;
import dao.EmployeeDAO;
import model.User;
import model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // USER entry
        User user = new User(name, email, username, password, "USER");

        UserDAO dao = new UserDAO();

        if (dao.usernameExists(username)) {
            response.sendRedirect("register.jsp?msg=exists");
            return;
        }

        boolean created = dao.register(user);

        if (created) {

            // 🔥 CREATE EMPLOYEE ALSO
            Employee emp = new Employee();
            emp.setName(name);
            emp.setEmail(email);
            emp.setPhone("N/A");
            emp.setSalary(0.0);
            emp.setDepartment(null);

            new EmployeeDAO().save(emp);  // << IMPORTANT FIX

            response.sendRedirect("login.jsp?msg=registered");
        } else {
            response.sendRedirect("register.jsp?msg=error");
        }
    }
}
