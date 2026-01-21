package com.codegnan.service;

import java.util.List;

import com.codegnan.dao.PlayerDao;
import com.codegnan.dao.PlayerDaoImpl;
import com.codegnan.model.CricketPlayer;

public class PlayerServiceImpl implements PlayerService {

    private PlayerDao dao = new PlayerDaoImpl();

    @Override
    public List<CricketPlayer> getAllPlayers() {
        return dao.findAll();
    }

    @Override
    public CricketPlayer getPlayerById(int id) {
        return dao.findById(id);
    }

    @Override
    public void addPlayer(CricketPlayer p) {
        dao.save(p);
    }

    @Override
    public void updatePlayer(CricketPlayer p) {
        dao.update(p);
    }

    @Override
    public void deletePlayer(int id) {
        dao.delete(id);
    }
}
