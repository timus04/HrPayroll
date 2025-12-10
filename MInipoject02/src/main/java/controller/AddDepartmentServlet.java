package controller;

import dao.DepartmentDAO;
import model.Department;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/AddDepartmentServlet")
public class AddDepartmentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        Department d = new Department(name);
        DepartmentDAO dao = new DepartmentDAO();
        if (dao.addDepartment(d))
            response.sendRedirect(request.getContextPath()+"/manageDepartments.jsp?msg=added");
        else
            response.sendRedirect(request.getContextPath()+"/manageDepartments.jsp?msg=error");
    }
}
