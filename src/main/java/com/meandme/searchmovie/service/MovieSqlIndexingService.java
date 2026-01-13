package com.meandme.searchmovie.service;

import com.meandme.searchmovie.domain.MovieDocument;
import com.meandme.searchmovie.repository.MovieRepository;
import com.meandme.searchmovie.repository.sql.MovieIndexFeedRepository;
import org.springframework.data.elasticsearch.core.ElasticsearchOperations;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Arrays;
import java.util.List;

@Service
public class MovieSqlIndexingService {

    private final MovieIndexFeedRepository feedRepo;
    private final MovieRepository esRepo;
    private final ElasticsearchOperations operations;

    public MovieSqlIndexingService(MovieIndexFeedRepository feedRepo,
                                   MovieRepository esRepo,
                                   ElasticsearchOperations operations) {
        this.feedRepo = feedRepo;
        this.esRepo = esRepo;
        this.operations = operations;
    }

    public long reindexFromSql() {
        var rows = feedRepo.fetchAllPublished();
        if (rows.isEmpty()) return 0;

        List<MovieDocument> docs = rows.stream().map(this::toDocument).toList();
        esRepo.saveAll(docs);
        operations.indexOps(MovieDocument.class).refresh();
        return docs.size();
    }

    private MovieDocument toDocument(MovieIndexFeedRepository.MovieFeedRow r) {
        MovieDocument d = new MovieDocument();
        d.setSlug(r.slug());
        d.setTitle(r.title());
        d.setDirector(r.director());
        d.setGenre(r.genre());
        d.setLanguage(r.language());
        d.setYear(r.year());
        d.setDuration(r.duration());
        d.setRating(r.rating());
        d.setRent_price(r.rentPrice());
        d.setBuy_price(r.buyPrice());
        d.setCover_url(r.coverUrl());
        d.setSynopsis(r.synopsis());
        d.setUpdated_at(r.updatedAt() != null ? r.updatedAt() : Instant.now());

        // en el SP no traes status (ya filtras published); lo seteamos fijo
        d.setStatus("published");

        // tags: CSV -> List<String>
        d.setTags(parseTags(r.tagsCsv()));

        return d;
    }

    private List<String> parseTags(String csv) {
        if (csv == null || csv.isBlank()) return List.of();
        return Arrays.stream(csv.split(","))
                .map(String::trim)
                .filter(s -> !s.isBlank())
                .distinct()
                .toList();
    }
}