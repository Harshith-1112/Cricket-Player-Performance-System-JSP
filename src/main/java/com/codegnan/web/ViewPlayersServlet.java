package com.codegnan.web;

import java.io.IOException;

import com.codegnan.service.PlayerService;
import com.codegnan.service.PlayerServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/players")
public class ViewPlayersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private PlayerService service = new PlayerServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setAttribute("players", service.getAllPlayers());
        req.getRequestDispatcher("players.jsp").forward(req, res);
    }
}
