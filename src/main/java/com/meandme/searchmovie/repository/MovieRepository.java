package com.meandme.searchmovie.repository;

import com.meandme.searchmovie.domain.MovieDocument;
import org.springframework.data.elasticsearch.repository.ElasticsearchRepository;

public interface MovieRepository extends ElasticsearchRepository<MovieDocument, String> {
}
