package servlet;

import dao.IssueDAO;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ReturnBookServlet")
public class ReturnBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int issueId = Integer.parseInt(request.getParameter("issueId"));

        boolean ok = new IssueDAO().returnBook(issueId);

        if (ok) {
            response.sendRedirect(request.getContextPath()
                    + "/returnBook.jsp?success=Book+returned+and+fine+calculated");
        } else {
            response.sendRedirect(request.getContextPath()
                    + "/returnBook.jsp?error=Return+failed");
        }
    }
}