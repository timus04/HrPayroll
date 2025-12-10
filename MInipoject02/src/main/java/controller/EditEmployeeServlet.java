package controller;

import dao.DepartmentDAO;
import dao.EmployeeDAO;
import model.Department;
import model.Employee;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/EditEmployeeServlet")
public class EditEmployeeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        String deptIdStr = request.getParameter("department");
        String salaryStr = request.getParameter("salary");

        Integer deptId = (deptIdStr == null || deptIdStr.isEmpty())
                ? null : Integer.parseInt(deptIdStr);

        Double salary = (salaryStr == null || salaryStr.isEmpty())
                ? 0.0 : Double.parseDouble(salaryStr);

        EmployeeDAO edao = new EmployeeDAO();
        Employee e = edao.getById(id);

        if (e != null) {

            e.setName(name);
            e.setEmail(email);
            e.setPhone(phone);
            e.setSalary(salary);

            if (deptId != null) {
                DepartmentDAO ddao = new DepartmentDAO();
                Department d = ddao.getById(deptId);
                e.setDepartment(d);
            } else {
                e.setDepartment(null);
            }

            // ✔ Correct method name
            boolean updated = edao.update(e);

            if (updated)
                response.sendRedirect("manageEmployees.jsp?msg=updated");
            else
                response.sendRedirect("manageEmployees.jsp?msg=error");

        } else {
            response.sendRedirect("manageEmployees.jsp?msg=error");
        }
    }
}
