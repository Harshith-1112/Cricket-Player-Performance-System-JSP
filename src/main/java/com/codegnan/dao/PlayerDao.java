package com.codegnan.dao;

import java.util.List;
import com.codegnan.model.CricketPlayer;

public interface PlayerDao {
    List<CricketPlayer> findAll();
    CricketPlayer findById(int id);
    void save(CricketPlayer p);
    void update(CricketPlayer p);
    void delete(int id);
}
