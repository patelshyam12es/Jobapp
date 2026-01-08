package com.example.Jobapp;

import com.example.Jobapp.model.Jobpost;
import com.example.Jobapp.repo.JobRepo;
import com.example.Jobapp.service.Jobservice;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class JobappContorller {

    @Autowired
    private JobRepo viewjob;
    @Autowired
    private Jobservice jobservice;


    @GetMapping({"/","/home"})
    public String home(){
        System.out.println("hello");
        return "home";
    }

    @GetMapping("/addjob")
    public  String addjob(){
        return "addjob";
    }

    @PostMapping("/success")
    public ModelAndView jobpost(Jobpost jobpost, ModelAndView md){
        md.addObject("jobpost",jobpost);
        md.setViewName("successx`");
        try {
            jobservice.jobsave(jobpost);
        }
        catch (Exception e){
            System.out.println("got some error in string data");
            md.setViewName("error");
            return md;
        }
        return md;
    }

    @GetMapping("/alljobs")
    public ModelAndView viewalljob(){
        ModelAndView mv = new ModelAndView();
        mv.addObject("jobs",viewjob.findAll());
        mv.setViewName("viewalljob");
        System.out.println(viewjob.findAll());
        return mv;

    }
}
