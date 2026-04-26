package servlet;

import dao.BookDAO;
import model.Book;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddBookServlet")
public class AddBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User u = (User) session.getAttribute("user");
        if (!"admin".equals(u.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Book b = new Book();
        b.setTitle(request.getParameter("title").trim());
        b.setAuthor(request.getParameter("author").trim());
        b.setCategory(request.getParameter("category").trim());
        b.setIsbn(request.getParameter("isbn").trim());
        b.setQuantity(Integer.parseInt(request.getParameter("quantity")));

        boolean ok = new BookDAO().addBook(b);

        if (ok) {
            response.sendRedirect(request.getContextPath()
                    + "/viewBooks.jsp?success=Book+added+successfully");
        } else {
            response.sendRedirect(request.getContextPath()
                    + "/addBook.jsp?error=Failed+to+add+book+(ISBN+may+exist)");
        }
    }
}