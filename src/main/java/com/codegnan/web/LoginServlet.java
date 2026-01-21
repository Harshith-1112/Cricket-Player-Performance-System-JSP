package com.codegnan.web;

import java.io.IOException;

import com.codegnan.service.UserService;
import com.codegnan.service.UserServiceImpl;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private UserService service = new UserServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        String role = service.login(username, password);

        if (role != null) {
            HttpSession session = req.getSession();
            session.setAttribute("loggedIn", true);
            session.setAttribute("role", role);
            session.setAttribute("username", username);

            res.sendRedirect("players"); // go to list
        } else {
            res.sendRedirect("login.jsp?error=true");
        }
    }
}
