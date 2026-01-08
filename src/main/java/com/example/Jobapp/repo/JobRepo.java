package com.example.Jobapp.repo;

import com.example.Jobapp.model.Jobpost;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class JobRepo {

    private final JdbcTemplate jdbcTemplate;

    public JobRepo(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Insert job using SQL
    public int save(Jobpost jobpost) {
        System.out.println("doing");
        String sql = "INSERT INTO job_posts (post_id, post_profile, post_description, requirement_experience, technology) VALUES (?, ?, ?, ?, ?)";
        return jdbcTemplate.update(sql,
                jobpost.getPostId(),
                jobpost.getPostProfile(),
                jobpost.getPostDescription(),
                jobpost.getRequirementExperience(),
                jobpost.getTechnology());
    }

    // Fetch all jobs
    public List<Jobpost> findAll() {
        String sql = "SELECT post_id AS postId, post_profile AS postProfile, post_description AS postDescription, requirement_experience AS requirementExperience, technology FROM job_posts";
        return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(Jobpost.class));
    }
    }
