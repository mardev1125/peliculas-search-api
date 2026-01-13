package com.meandme.searchmovie.controller;

import com.meandme.searchmovie.service.MovieSearchService;
import com.meandme.searchmovie.service.MovieSqlIndexingService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class MovieSearchController {

    private final MovieSearchService searchService;
    private final MovieSqlIndexingService indexingService;

    public MovieSearchController(MovieSearchService searchService,
                                 MovieSqlIndexingService indexingService) {
        this.searchService = searchService;
        this.indexingService = indexingService;
    }

    @GetMapping("/search")
    public ResponseEntity<?> searchMovies(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String genre,
            @RequestParam(required = false) String language,
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String tags,
            @RequestParam(required = false) Integer yearFrom,
            @RequestParam(required = false) Integer yearTo,
            @RequestParam(required = false) Double minRating,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size
    ) {
        try {
            var result = searchService.search(
                    q, genre, language, status, tags,
                    yearFrom, yearTo, minRating,
                    page, size
            );
            return ResponseEntity.ok(result);
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500)
                    .body(Map.of("error", "Error en búsqueda: " + e.getMessage()));
        }
    }

    @PostMapping("/reindex")
    public ResponseEntity<?> reindexFromSql() {
        try {
            long count = indexingService.reindexFromSql();
            return ResponseEntity.ok(Map.of(
                    "message", "Reindexación completada",
                    "indexed", count
            ));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500)
                    .body(Map.of("error", "Error en reindexación: " + e.getMessage()));
        }
    }
}