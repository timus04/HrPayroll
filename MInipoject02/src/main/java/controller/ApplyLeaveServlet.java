package controller;

import dao.EmployeeDAO;
import dao.LeaveDAO;
import model.Employee;
import model.LeaveRequest;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/ApplyLeaveServlet")
public class ApplyLeaveServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {

            // Get form data
            String type = request.getParameter("leaveType");
            String reason = request.getParameter("reason");
            String from = request.getParameter("fromDate");
            String to = request.getParameter("toDate");

            // Convert dates
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            java.util.Date fromD = sdf.parse(from);
            java.util.Date toD = sdf.parse(to);

            // 🔥 GET EMPLOYEE BY USER EMAIL
            Employee emp = new EmployeeDAO().findByEmail(user.getEmail());

            // 🔥 CRITICAL CHECK (This was missing earlier)
            if (emp == null) {
                System.out.println("ERROR: Employee not found for email = " + user.getEmail());
                response.sendRedirect("leave.jsp?msg=error");
                return;
            }

            // Create LeaveRequest object
            LeaveRequest lr = new LeaveRequest(
                    emp,           // Employee must NOT be null
                    type,
                    fromD,
                    toD,
                    reason,
                    "PENDING"
            );

            LeaveDAO dao = new LeaveDAO();

            // Save leave request
            if (dao.applyLeave(lr)) {
                response.sendRedirect("leave.jsp?msg=success");
            } else {
                response.sendRedirect("leave.jsp?msg=error");
            }

        } catch (Exception e) {
            System.out.println("LEAVE SUBMISSION ERROR: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect("leave.jsp?msg=error");
        }
    }
}
