package controller;

import dao.LeaveDAO;
import model.LeaveRequest;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/RejectLeaveServlet")
public class RejectLeaveServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            LeaveDAO dao = new LeaveDAO();
            LeaveRequest lr = dao.getById(id);   // ← NOW WORKING

            if (lr != null) {
                lr.setStatus("Rejected");
                dao.update(lr);
            }

            response.sendRedirect("adminLeaves.jsp?msg=rejected");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminLeaves.jsp?msg=error");
        }
    }
}
