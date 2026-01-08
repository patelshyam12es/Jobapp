package com.example.Jobapp.model;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.stereotype.Component;

@Component
@NoArgsConstructor
@AllArgsConstructor
@Data
@Entity
public class Jobpost {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private String postId;
    private String postProfile;
    private String postDescription;
    private String requirementExperience;
    private String technology;

}
