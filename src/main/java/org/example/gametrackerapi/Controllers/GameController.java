package org.example.gametrackerapi.Controllers;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/games/")
public class GameController {
    @GetMapping("/getall")
    public String getAllGames(){
        return "Hello World! It's a Game Library";
    }
    @GetMapping("/id")
    public String getIdGame(@RequestParam int gameId){
        return "Game ID: " + gameId;
    }
    @GetMapping("/title")
    public String getGameTitle(@RequestParam String TitleGame){
        return "Game Title: " + TitleGame;
    }
    @GetMapping("/genre")
    public String getGameGenre(@RequestParam String Genre){
        return "Game Genre: " + Genre;
    }
    @GetMapping("/stats")
    public String getStatsGame(@RequestParam String Title,
                               @RequestParam int hours,
                               @RequestParam String genre){
        return "Game Title: " + Title + "\nHours: " + hours + "\nGenre: " + genre;
    }
}
