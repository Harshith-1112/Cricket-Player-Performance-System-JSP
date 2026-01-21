package com.codegnan.web;

import java.io.IOException;

import com.codegnan.model.CricketPlayer;
import com.codegnan.service.PlayerService;
import com.codegnan.service.PlayerServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/edit-player")
public class EditPlayerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private PlayerService service = new PlayerServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        CricketPlayer p = service.getPlayerById(id);

        req.setAttribute("player", p);
        req.getRequestDispatcher("edit-player.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        CricketPlayer p = new CricketPlayer(
                Integer.parseInt(req.getParameter("id")),
                req.getParameter("name"),
                req.getParameter("role"),
                Integer.parseInt(req.getParameter("matches")),
                Integer.parseInt(req.getParameter("runs")),
                Integer.parseInt(req.getParameter("wickets"))
        );

        service.updatePlayer(p);
        res.sendRedirect("players");
    }
}
