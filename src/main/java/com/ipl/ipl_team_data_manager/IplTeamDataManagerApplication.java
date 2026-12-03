package com.ipl.ipl_team_data_manager;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication(scanBasePackages = "com.ipl.ipl_team_data_manager")
public class IplTeamDataManagerApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(IplTeamDataManagerApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(IplTeamDataManagerApplication.class, args);
    }
}