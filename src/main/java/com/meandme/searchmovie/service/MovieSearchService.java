package com.meandme.searchmovie.service;

import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.elasticsearch.core.ElasticsearchOperations;
import org.springframework.data.elasticsearch.core.SearchHit;
import org.springframework.data.elasticsearch.core.SearchHits;
import org.springframework.data.elasticsearch.core.query.StringQuery;
import org.springframework.stereotype.Service;
import tools.jackson.databind.ObjectMapper;
import tools.jackson.databind.node.ArrayNode;
import tools.jackson.databind.node.ObjectNode;

import com.meandme.searchmovie.domain.MovieDocument;
import com.meandme.searchmovie.repository.MovieRepository;
import org.springframework.data.elasticsearch.core.IndexOperations;

import co.elastic.clients.elasticsearch._types.FieldValue;
import co.elastic.clients.json.JsonData;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.elasticsearch.client.elc.NativeQuery;
import org.springframework.data.elasticsearch.core.SearchHit;
import org.springframework.data.elasticsearch.core.SearchHits;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

import java.time.Instant;
import java.util.ArrayList;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

import com.meandme.searchmovie.domain.MovieDocument;

@Service
public class MovieSearchService {

    private final ElasticsearchOperations operations;
    private final tools.jackson.databind.ObjectMapper mapper;
    private final MovieRepository repository;

    public MovieSearchService(ElasticsearchOperations operations,
                              tools.jackson.databind.ObjectMapper mapper,
                              MovieRepository repository) {
        this.operations = operations;
        this.mapper = mapper;
        this.repository = repository;
    }
    public MovieSearchResult search(
            String q,
            String genre,
            String language,
            String status,
            String tagsCsv,
            Integer yearFrom,
            Integer yearTo,
            Double minRating,
            int page,
            int size
    ) {
        var pageable = PageRequest.of(page, size);

        List<String> tags = (tagsCsv == null || tagsCsv.isBlank())
                ? List.of()
                : Arrays.stream(tagsCsv.split(","))
                .map(String::trim)
                .filter(s -> !s.isBlank())
                .collect(Collectors.toList());

        var builder = NativeQuery.builder()
                .withQuery(qb -> qb.bool(b -> {

                    // MUST
                    if (q != null && !q.isBlank()) {
                        b.must(m -> m.multiMatch(mm -> mm
                                .query(q)
                                .fields("title^4", "synopsis^2", "director")
                                .fuzziness("AUTO")
                        ));
                    } else {
                        b.must(m -> m.matchAll(ma -> ma));
                    }

                    // FILTERS
                    if (genre != null && !genre.isBlank()) {
                        b.filter(f -> f.term(t -> t.field("genre").value(genre)));
                    }
                    if (language != null && !language.isBlank()) {
                        b.filter(f -> f.term(t -> t.field("language").value(language)));
                    }
                    if (status != null && !status.isBlank()) {
                        b.filter(f -> f.term(t -> t.field("status").value(status)));
                    }

                    if (!tags.isEmpty()) {
                        var values = tags.stream()
                                .map(FieldValue::of)
                                .collect(Collectors.toList());

                        b.filter(f -> f.terms(t -> t
                                .field("tags")
                                .terms(tv -> tv.value(values))
                        ));
                    }

                    if (yearFrom != null || yearTo != null) {
                        b.filter(f -> f.range(r -> r.number(n -> {
                            n.field("year");
                            if (yearFrom != null) n.gte(yearFrom.doubleValue());
                            if (yearTo != null)   n.lte(yearTo.doubleValue());
                            return n;
                        })));
                    }

                    if (minRating != null) {
                        b.filter(f -> f.range(r -> r.number(n -> {
                            n.field("rating");
                            n.gte(minRating);
                            return n;
                        })));
                    }

                    return b;
                }))
                .withPageable(pageable);

        // Si no hay q, ordena por updated_at desc y rating desc
        if (q == null || q.isBlank()) {
            builder.withSort(Sort.by(
                    Sort.Order.desc("updated_at"),
                    Sort.Order.desc("rating")
            ));
        }

        NativeQuery query = builder.build();

        SearchHits<MovieDocument> hits = operations.search(query, MovieDocument.class);

        var items = hits.getSearchHits()
                .stream()
                .map(SearchHit::getContent)
                .collect(Collectors.toList());

        return new MovieSearchResult(hits.getTotalHits(), page, size, items);
    }

    private ObjectNode term(String field, String value) {
        ObjectNode term = mapper.createObjectNode();
        term.putObject("term").putObject(field).put("value", value);
        return term;
    }
    public MovieDocument upsert(MovieDocument movie) {
        if (movie.getSlug() == null || movie.getSlug().isBlank()) {
            throw new IllegalArgumentException("slug es requerido");
        }

        if (movie.getUpdated_at() == null) {
            movie.setUpdated_at(Instant.now());
        }

        MovieDocument saved = repository.save(movie);
        operations.indexOps(MovieDocument.class).refresh();
        return saved;
    }
    public List<MovieDocument> bulkUpsert(List<MovieDocument> movies) {
        if (movies == null || movies.isEmpty()) return List.of();

        for (MovieDocument m : movies) {
            if (m.getSlug() == null || m.getSlug().isBlank()) {
                throw new IllegalArgumentException("slug es requerido en todos los elementos");
            }
            if (m.getUpdated_at() == null) {
                m.setUpdated_at(Instant.now());
            }
        }

        Iterable<MovieDocument> saved = repository.saveAll(movies);
        operations.indexOps(MovieDocument.class).refresh();

        List<MovieDocument> result = new ArrayList<>();
        saved.forEach(result::add);
        return result;
    }
    public MovieDocument getById(String id) {
        return repository.findById(id).orElse(null);
    }

    public record MovieSearchResult(long total, int page, int size, List<MovieDocument> items) {}
}
