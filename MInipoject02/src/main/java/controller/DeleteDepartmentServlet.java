package controller;

import dao.DepartmentDAO;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/DeleteDepartmentServlet")
public class DeleteDepartmentServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        DepartmentDAO dao = new DepartmentDAO();
        if (dao.deleteDepartment(id))
            response.sendRedirect(request.getContextPath()+"/manageDepartments.jsp?msg=deleted");
        else
            response.sendRedirect(request.getContextPath()+"/manageDepartments.jsp?msg=error");
    }
}
