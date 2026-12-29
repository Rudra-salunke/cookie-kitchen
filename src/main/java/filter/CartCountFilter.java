package filter;

import dao.CartDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import model.User;

import java.io.IOException;
import java.sql.SQLException;

@WebFilter("/*")
public class CartCountFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        String path = req.getRequestURI().substring(req.getContextPath().length());

        if ("GET".equals(req.getMethod())
                && !path.startsWith("/css/") && !path.startsWith("/js/")) {
            HttpSession session = req.getSession(false);
            if (session != null && session.getAttribute("user") != null) {
                User user = (User) session.getAttribute("user");
                try {
                    req.setAttribute("cartCount", new CartDAO().getItemCount(user.getId()));
                } catch (SQLException | ClassNotFoundException e) {
                    throw new ServletException("Database error", e);
                }
            }
        }
        chain.doFilter(request, response);
    }
}

