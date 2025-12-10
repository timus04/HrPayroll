package controller;

import dao.EmployeeDAO;
import dao.DepartmentDAO;
import model.Employee;
import model.Department;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        double salary = Double.parseDouble(request.getParameter("salary"));
        String deptIdStr = request.getParameter("department");

        EmployeeDAO edao = new EmployeeDAO();
        Employee emp = edao.getById(id);

        if(emp == null){
            response.sendRedirect("manageEmployees.jsp?msg=notfound");
            return;
        }

        emp.setName(name);
        emp.setEmail(email);
        emp.setPhone(phone);
        emp.setSalary(salary);

        if(deptIdStr != null && !deptIdStr.isEmpty()){
            int deptId = Integer.parseInt(deptIdStr);
            DepartmentDAO ddao = new DepartmentDAO();
            Department dept = ddao.getById(deptId);
            emp.setDepartment(dept);
        }

        edao.update(emp);

        response.sendRedirect("manageEmployees.jsp?msg=updated");
    }
}
