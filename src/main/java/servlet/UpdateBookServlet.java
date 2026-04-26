package servlet;

import dao.BookDAO;
import model.Book;
import model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateBookServlet")
public class UpdateBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Book b = new Book();
        b.setBookId(Integer.parseInt(request.getParameter("bookId")));
        b.setTitle(request.getParameter("title").trim());
        b.setAuthor(request.getParameter("author").trim());
        b.setCategory(request.getParameter("category").trim());
        b.setIsbn(request.getParameter("isbn").trim());
        b.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        b.setAvailable(Integer.parseInt(request.getParameter("available")));

        boolean ok = new BookDAO().updateBook(b);

        response.sendRedirect(request.getContextPath()
                + "/viewBooks.jsp?"
                + (ok ? "success=Book+updated" : "error=Update+failed"));
    }
}