package com.codegnan.dao;

import java.sql.*;
import java.util.*;

import com.codegnan.factories.ConnectionFactory;
import com.codegnan.model.CricketPlayer;

public class PlayerDaoImpl implements PlayerDao {

    public List<CricketPlayer> findAll() {
        List<CricketPlayer> list=new ArrayList<>();
        try(Connection con=ConnectionFactory.getConnection();
            PreparedStatement ps=con.prepareStatement("select * from cricket_player");
            ResultSet rs=ps.executeQuery()){
            while(rs.next()){
                list.add(new CricketPlayer(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("role"),
                    rs.getInt("matches"),
                    rs.getInt("runs"),
                    rs.getInt("wickets")
                ));
            }
        }catch(Exception e){ e.printStackTrace(); }
        return list;
    }

    public CricketPlayer findById(int id){
        CricketPlayer p=null;
        try(Connection con=ConnectionFactory.getConnection();
            PreparedStatement ps=con.prepareStatement("select * from cricket_player where id=?")){
            ps.setInt(1,id);
            ResultSet rs=ps.executeQuery();
            if(rs.next()){
                p=new CricketPlayer(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("role"),
                    rs.getInt("matches"),
                    rs.getInt("runs"),
                    rs.getInt("wickets")
                );
            }
        }catch(Exception e){ e.printStackTrace(); }
        return p;
    }

    public void save(CricketPlayer p){
        try(Connection con=ConnectionFactory.getConnection();
            PreparedStatement ps=con.prepareStatement("insert into cricket_player values(?,?,?,?,?,?)")){
            ps.setInt(1,p.getId());
            ps.setString(2,p.getName());
            ps.setString(3,p.getRole());
            ps.setInt(4,p.getMatches());
            ps.setInt(5,p.getRuns());
            ps.setInt(6,p.getWickets());
            ps.executeUpdate();
        }catch(Exception e){ e.printStackTrace(); }
    }

    public void update(CricketPlayer p){
        try(Connection con=ConnectionFactory.getConnection();
            PreparedStatement ps=con.prepareStatement(
                "update cricket_player set name=?,role=?,matches=?,runs=?,wickets=? where id=?")){
            ps.setString(1,p.getName());
            ps.setString(2,p.getRole());
            ps.setInt(3,p.getMatches());
            ps.setInt(4,p.getRuns());
            ps.setInt(5,p.getWickets());
            ps.setInt(6,p.getId());
            ps.executeUpdate();
        }catch(Exception e){ e.printStackTrace(); }
    }

    public void delete(int id){
        try(Connection con=ConnectionFactory.getConnection();
            PreparedStatement ps=con.prepareStatement("delete from cricket_player where id=?")){
            ps.setInt(1,id);
            ps.executeUpdate();
        }catch(Exception e){ e.printStackTrace(); }
    }
}
