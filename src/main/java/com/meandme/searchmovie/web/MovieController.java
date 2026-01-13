package com.meandme.searchmovie.web;

import com.meandme.searchmovie.domain.MovieDocument;
import com.meandme.searchmovie.service.MovieSearchService;
import com.meandme.searchmovie.service.MovieSqlIndexingService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/movies")
public class MovieController {

    private final MovieSearchService service;
    private final MovieSqlIndexingService sqlIndexingService;

    public MovieController(MovieSearchService service, MovieSqlIndexingService sqlIndexingService) {
        this.service = service;
        this.sqlIndexingService = sqlIndexingService;
    }

    @GetMapping("/search")
    public MovieSearchService.MovieSearchResult search(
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
        return service.search(q, genre, language, status, tags, yearFrom, yearTo, minRating, page, size);
    }

    // Ejecuta el SP en SQL Server y mete todo a Elasticsearch
    @PostMapping("/reindex-sql")
    public ReindexResult reindexSql() {
        long indexed = sqlIndexingService.reindexFromSql();
        return new ReindexResult(indexed);
    }

    // Crear / actualizar 1 película (directo en ES)
    @PostMapping
    public MovieDocument upsert(@RequestBody MovieDocument movie) {
        return service.upsert(movie);
    }

    // Crear / actualizar varias (directo en ES)
    @PostMapping("/bulk")
    public BulkResult bulk(@RequestBody List<MovieDocument> movies) {
        var saved = service.bulkUpsert(movies);
        var ids = saved.stream().map(MovieDocument::getSlug).toList();
        return new BulkResult(saved.size(), ids);
    }

    // Consultar por id (slug)
    @GetMapping("/{id}")
    public MovieDocument getById(@PathVariable String id) {
        return service.getById(id);
    }

    public record BulkResult(int count, List<String> ids) {}
    public record ReindexResult(long indexed) {}
}