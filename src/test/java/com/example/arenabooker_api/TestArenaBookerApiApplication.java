package com.example.arenabooker_api;

import org.springframework.boot.SpringApplication;

public class TestArenaBookerApiApplication {

    public static void main(String[] args) {
        SpringApplication.from(ArenaBookerApiApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
