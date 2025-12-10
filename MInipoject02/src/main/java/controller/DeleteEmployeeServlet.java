package controller;

import dao.EmployeeDAO;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/DeleteEmployeeServlet")
public class DeleteEmployeeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        EmployeeDAO dao = new EmployeeDAO();

        // ✔ Correct method name is: delete(id)
        boolean deleted = dao.delete(id);

        if (deleted) {
            response.sendRedirect("manageEmployees.jsp?msg=deleted");
        } else {
            response.sendRedirect("manageEmployees.jsp?msg=error");
        }
    }
}
