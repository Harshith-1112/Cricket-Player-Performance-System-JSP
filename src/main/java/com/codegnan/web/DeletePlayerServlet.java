package com.codegnan.web;

import java.io.IOException;

import com.codegnan.service.PlayerService;
import com.codegnan.service.PlayerServiceImpl;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/delete-player")
public class DeletePlayerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private PlayerService service = new PlayerServiceImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        service.deletePlayer(id);

        res.sendRedirect("players");
    }
}
