package servlet;

import dao.IssueDAO;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/IssueBookServlet")
public class IssueBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = Integer.parseInt(request.getParameter("userId"));
        int bookId = Integer.parseInt(request.getParameter("bookId"));
        String returnDate = request.getParameter("returnDate");

        boolean ok = new IssueDAO().issueBook(userId, bookId, returnDate);

        if (ok) {
            response.sendRedirect(request.getContextPath()
                    + "/issueBook.jsp?success=Book+issued+successfully");
        } else {
            response.sendRedirect(request.getContextPath()
                    + "/issueBook.jsp?error=Book+not+available");
        }
    }
}