package com.ipl.ipl_team_data_manager.controller;

import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.ipl.ipl_team_data_manager.model.Player;
import com.ipl.ipl_team_data_manager.service.PlayerService;

@Controller
public class PlayerController {

    private final PlayerService playerService;

    public PlayerController(PlayerService playerService) {
        this.playerService = playerService;
    }

    @GetMapping("/")
    public String homePage() {
        return "index";
    }

    @PostMapping("/api/players")
    @ResponseBody
    public ResponseEntity<Player> addPlayer(@RequestBody Player player) {
        return ResponseEntity.status(HttpStatus.CREATED).body(playerService.addPlayer(player));
    }

    @GetMapping("/api/players")
    @ResponseBody
    public List<Player> getAllPlayers() {
        return playerService.getAllPlayers();
    }

    @GetMapping("/api/players/team/{team}")
    @ResponseBody
    public List<Player> getPlayersByTeam(@PathVariable String team) {
        return playerService.getPlayersByTeam(team);
    }

    @GetMapping("/api/players/top-scorer")
    @ResponseBody
    public Player getHighestRunScorer(@RequestParam(required = false) String team) {
        return playerService.getHighestRunScorer(team);
    }

    @GetMapping("/api/players/leaderboard")
    @ResponseBody
    public List<Player> getTopRunScorers(@RequestParam(defaultValue = "5") int limit) {
        return playerService.getTopRunScorers(limit);
    }

    @PutMapping("/api/players/{id}/stats")
    @ResponseBody
    public Player updateStats(
            @PathVariable Long id,
            @RequestParam int runsScored,
            @RequestParam int wicketsTaken) {
        return playerService.updatePlayerStats(id, runsScored, wicketsTaken);
    }

    @DeleteMapping("/api/players/{id}")
    @ResponseBody
    public ResponseEntity<Void> deletePlayer(@PathVariable Long id) {
        playerService.deletePlayer(id);
        return ResponseEntity.noContent().build();
    }

    @ExceptionHandler(IllegalArgumentException.class)
    @ResponseBody
    public ResponseEntity<Object> handleBadRequest(IllegalArgumentException ex) {
        return ResponseEntity.badRequest().body(Map.of("error", ex.getMessage()));
    }
}
