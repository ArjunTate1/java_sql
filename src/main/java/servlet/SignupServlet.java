package servlet;

import dao.UserDAO;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        User u = new User();
        u.setName(request.getParameter("name").trim());
        u.setEmail(request.getParameter("email").trim());
        u.setPassword(request.getParameter("password"));
        u.setRole(request.getParameter("role"));
        u.setPhone(request.getParameter("phone"));

        boolean success = new UserDAO().registerUser(u);

        if (success) {
            response.sendRedirect(request.getContextPath()
                    + "/login.jsp?success=Account+created+successfully");
        } else {
            response.sendRedirect(request.getContextPath()
                    + "/signup.jsp?error=Email+already+registered");
        }
    }
}