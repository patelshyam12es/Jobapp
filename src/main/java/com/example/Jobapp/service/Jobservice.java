package com.example.Jobapp.service;

import com.example.Jobapp.model.Jobpost;
import com.example.Jobapp.repo.JobRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class Jobservice {
    @Autowired
    private JobRepo jobRepo;

    public void jobsave(Jobpost jobpost){
        System.out.println("adding data..");
        jobRepo.save(jobpost);
    }

}
