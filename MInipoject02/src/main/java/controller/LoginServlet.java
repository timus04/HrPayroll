package controller;

import dao.UserDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        HttpSession session = request.getSession();

        // 1️⃣ Fixed Admin Login
        if (username.equalsIgnoreCase("admin") && password.equals("admin123")) {

            User adminUser = new User();
            adminUser.setName("Admin");
            adminUser.setEmail("admin@gmail.com");
            adminUser.setRole("ADMIN");

            session.setAttribute("admin", adminUser);

            response.sendRedirect("adminHome.jsp");
            return;
        }

        // 2️⃣ Normal User Login
        UserDAO dao = new UserDAO();
        User user = dao.login(username, password);

        if (user != null) {

            if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                session.setAttribute("admin", user);
                response.sendRedirect("adminHome.jsp");
            } else {
                session.setAttribute("user", user);
                response.sendRedirect("userHome.jsp");
            }

        } else {
            response.sendRedirect("login.jsp?msg=wrong");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}
