package com.codegnan.service;

import java.util.List;
import com.codegnan.model.CricketPlayer;

public interface PlayerService {
    List<CricketPlayer> getAllPlayers();
    CricketPlayer getPlayerById(int id);
    void addPlayer(CricketPlayer p);
    void updatePlayer(CricketPlayer p);
    void deletePlayer(int id);
}
