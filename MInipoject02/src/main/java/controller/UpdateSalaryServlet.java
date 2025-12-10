package controller;

import dao.EmployeeDAO;
import model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateSalaryServlet")
public class UpdateSalaryServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            double salary = Double.parseDouble(req.getParameter("salary"));
            String phone = req.getParameter("phone");

            EmployeeDAO dao = new EmployeeDAO();
            Employee emp = dao.getById(id);

            if(emp != null) {
                emp.setSalary(salary);
                emp.setPhone(phone);

                dao.updateEmployee(emp);

                resp.sendRedirect("updateSalary.jsp?id=" + id + "&msg=updated");
            } else {
                resp.sendRedirect("updateSalary.jsp?id=" + id + "&msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("updateSalary.jsp?id=" + req.getParameter("id") + "&msg=error");
        }
    }
}
