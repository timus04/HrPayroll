package controller;

import dao.DepartmentDAO;
import dao.EmployeeDAO;
import model.Department;
import model.Employee;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String deptIdStr = request.getParameter("department");
        String salaryStr = request.getParameter("salary");

        Integer deptId = (deptIdStr == null || deptIdStr.isEmpty()) ? null : Integer.parseInt(deptIdStr);
        Double salary = (salaryStr == null || salaryStr.isEmpty()) ? 0.0 : Double.parseDouble(salaryStr);

        Department dept = null;

        if (deptId != null) {
            DepartmentDAO ddao = new DepartmentDAO();
            dept = ddao.getById(deptId);
        }

        // Create employee object
        Employee emp = new Employee(name, email, phone, dept, salary);

        EmployeeDAO dao = new EmployeeDAO();

        // ✔ Correct method name: save(emp)
        if (dao.save(emp)) {
            response.sendRedirect("manageEmployees.jsp?msg=added");
        } else {
            response.sendRedirect("manageEmployees.jsp?msg=error");
        }
    }
}
