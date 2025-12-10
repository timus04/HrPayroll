package controller;

import dao.EmployeeDAO;
import model.Employee;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/AssignSalaryServlet")
public class AssignSalaryServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String empId = request.getParameter("empId");
        String salaryStr = request.getParameter("salary");

        try {
            int id = Integer.parseInt(empId);
            double sal = Double.parseDouble(salaryStr);

            EmployeeDAO edao = new EmployeeDAO();
            Employee e = edao.getById(id);

            if (e != null) {
                e.setSalary(sal);
                edao.update(e);   // <-- FIXED (correct method)
                response.sendRedirect("manageSalary.jsp?msg=assigned");
            } else {
                response.sendRedirect("manageSalary.jsp?msg=error");
            }

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("manageSalary.jsp?msg=error");
        }
    }
}
