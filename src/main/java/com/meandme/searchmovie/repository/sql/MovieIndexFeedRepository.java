package com.meandme.searchmovie.repository.sql;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Timestamp;
import java.time.Instant;
import java.util.List;

@Repository
public class MovieIndexFeedRepository {

    private final JdbcTemplate jdbc;

    public MovieIndexFeedRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public List<MovieFeedRow> fetchAllPublished() {
        // tu SP sin parámetros
        String sql = "EXEC dbo.spMovies_IndexFeed";

        return jdbc.query(sql, (rs, rowNum) -> new MovieFeedRow(
                rs.getString("slug"),
                rs.getString("title"),
                rs.getString("director"),
                rs.getString("genre"),
                rs.getString("language"),
                rs.getObject("year") == null ? null : rs.getInt("year"),
                rs.getObject("duration") == null ? null : rs.getInt("duration"),
                rs.getObject("rating") == null ? null : rs.getDouble("rating"),
                rs.getObject("rent_price") == null ? null : rs.getDouble("rent_price"),
                rs.getObject("buy_price") == null ? null : rs.getDouble("buy_price"),
                rs.getString("cover_url"),
                rs.getString("synopsis"),
                rs.getTimestamp("updated_at") == null ? null : rs.getTimestamp("updated_at").toInstant(),
                rs.getString("tags")
        ));
    }

    public record MovieFeedRow(
            String slug,
            String title,
            String director,
            String genre,
            String language,
            Integer year,
            Integer duration,
            Double rating,
            Double rentPrice,
            Double buyPrice,
            String coverUrl,
            String synopsis,
            Instant updatedAt,
            String tagsCsv
    ) {}
}