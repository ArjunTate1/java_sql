package servlet;

import dao.UserDAO;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email").trim();
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setMaxInactiveInterval(30 * 60); // 30 min timeout

            if ("admin".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath()
                        + "/adminDashboard.jsp");
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/studentDashboard.jsp");
            }
        } else {
            response.sendRedirect(request.getContextPath()
                    + "/login.jsp?error=Invalid+email+or+password");
        }
    }
}