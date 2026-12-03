package com.ipl.ipl_team_data_manager.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.ipl.ipl_team_data_manager.model.Player;

@Repository
public interface PlayerRepository extends JpaRepository<Player, Long> {
    List<Player> findByTeamIgnoreCase(String team);
    Optional<Player> findTopByOrderByRunsScoredDesc();
    Optional<Player> findTopByTeamIgnoreCaseOrderByRunsScoredDesc(String team);
}