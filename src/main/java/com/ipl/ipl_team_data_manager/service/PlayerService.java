package com.ipl.ipl_team_data_manager.service;

import java.util.Comparator;
import java.util.List;

import org.springframework.stereotype.Service;

import com.ipl.ipl_team_data_manager.model.Player;
import com.ipl.ipl_team_data_manager.repository.PlayerRepository;

@Service
public class PlayerService {

    private final PlayerRepository playerRepository;

    public PlayerService(PlayerRepository playerRepository) {
        this.playerRepository = playerRepository;
    }

    public Player addPlayer(Player player) {
        if (player.getName() == null || player.getName().isBlank()) {
            throw new IllegalArgumentException("Player name cannot be empty.");
        }
        if (player.getTeam() == null || player.getTeam().isBlank()) {
            throw new IllegalArgumentException("Team cannot be empty.");
        }
        player.setName(player.getName().trim());
        player.setTeam(player.getTeam().trim().toUpperCase());
        return playerRepository.save(player);
    }

    public List<Player> getAllPlayers() {
        return playerRepository.findAll();
    }

    public List<Player> getPlayersByTeam(String team) {
        return playerRepository.findByTeamIgnoreCase(team.trim());
    }

    public Player getHighestRunScorer(String team) {
        if (team != null && !team.isBlank()) {
            return playerRepository.findTopByTeamIgnoreCaseOrderByRunsScoredDesc(team.trim())
                    .orElseThrow(() -> new IllegalArgumentException("No players found for team: " + team));
        }
        return playerRepository.findTopByOrderByRunsScoredDesc()
                .orElseThrow(() -> new IllegalArgumentException("No players found in database."));
    }

    public List<Player> getTopRunScorers(int limit) {
        if (limit <= 0) {
            throw new IllegalArgumentException("Limit must be greater than 0.");
        }
        return playerRepository.findAll().stream()
                .sorted(Comparator.comparingInt(Player::getRunsScored).reversed())
                .limit(limit)
                .toList();
    }

    public Player updatePlayerStats(Long id, int runsScored, int wicketsTaken) {
        Player player = playerRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Player not found with ID: " + id));
        player.setRunsScored(runsScored);
        player.setWicketsTaken(wicketsTaken);
        return playerRepository.save(player);
    }

    public void deletePlayer(Long id) {
        if (!playerRepository.existsById(id)) {
            throw new IllegalArgumentException("Player not found with ID: " + id);
        }
        playerRepository.deleteById(id);
    }
}