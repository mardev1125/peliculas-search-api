package com.meandme.searchmovie.config;

import com.meandme.searchmovie.domain.MovieDocument;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.elasticsearch.core.ElasticsearchOperations;
import org.springframework.data.elasticsearch.core.IndexOperations;

@Configuration
public class ElasticsearchIndexConfig {

    @Bean
    CommandLineRunner createMoviesIndex(ElasticsearchOperations operations) {
        return args -> {
            IndexOperations indexOps = operations.indexOps(MovieDocument.class);
            if (!indexOps.exists()) {
                indexOps.create();
                indexOps.putMapping(indexOps.createMapping());
            }
        };
    }
}