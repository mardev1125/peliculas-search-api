package com.meandme.searchmovie.domain;

import org.springframework.data.annotation.Id;
import org.springframework.data.elasticsearch.annotations.*;

import java.time.Instant;
import java.util.List;

import org.springframework.data.elasticsearch.annotations.Document;
import org.springframework.data.elasticsearch.annotations.WriteTypeHint;
import org.springframework.data.elasticsearch.annotations.Dynamic;

@Document(
        indexName = "movies",
        writeTypeHint = WriteTypeHint.FALSE,
        dynamic = Dynamic.STRICT
)
public class MovieDocument {
    @Id
    @Field(type = FieldType.Keyword)
    private String slug;   // este es el _id

    @Field(type = FieldType.Text)
    private String title;

    @Field(type = FieldType.Text)
    private String director;

    @Field(type = FieldType.Keyword)
    private String genre;

    @Field(type = FieldType.Keyword)
    private String language;

    @Field(type = FieldType.Keyword)
    private List<String> tags;

    @Field(type = FieldType.Integer)
    private Integer year;

    @Field(type = FieldType.Integer)
    private Integer duration;

    @Field(type = FieldType.Double)
    private Double rating;

    @Field(type = FieldType.Double, name = "rent_price")
    private Double rent_price;

    @Field(type = FieldType.Double, name = "buy_price")
    private Double buy_price;

    @Field(type = FieldType.Keyword)
    private String status;

    @Field(type = FieldType.Keyword, name = "cover_url")
    private String cover_url;

    @Field(type = FieldType.Text)
    private String synopsis;

    @Field(type = FieldType.Date, name = "updated_at")
    private Instant updated_at;

    // Getters/Setters

    public String getSlug() { return slug; }
    public void setSlug(String slug) { this.slug = slug; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDirector() { return director; }
    public void setDirector(String director) { this.director = director; }

    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }

    public String getLanguage() { return language; }
    public void setLanguage(String language) { this.language = language; }

    public List<String> getTags() { return tags; }
    public void setTags(List<String> tags) { this.tags = tags; }

    public Integer getYear() { return year; }
    public void setYear(Integer year) { this.year = year; }

    public Integer getDuration() { return duration; }
    public void setDuration(Integer duration) { this.duration = duration; }

    public Double getRating() { return rating; }
    public void setRating(Double rating) { this.rating = rating; }

    public Double getRent_price() { return rent_price; }
    public void setRent_price(Double rent_price) { this.rent_price = rent_price; }

    public Double getBuy_price() { return buy_price; }
    public void setBuy_price(Double buy_price) { this.buy_price = buy_price; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getCover_url() { return cover_url; }
    public void setCover_url(String cover_url) { this.cover_url = cover_url; }

    public String getSynopsis() { return synopsis; }
    public void setSynopsis(String synopsis) { this.synopsis = synopsis; }

    public Instant getUpdated_at() { return updated_at; }
    public void setUpdated_at(Instant updated_at) { this.updated_at = updated_at; }
}
