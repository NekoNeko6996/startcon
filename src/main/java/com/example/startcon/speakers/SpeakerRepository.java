package com.example.startcon.speakers;

import org.springframework.data.repository.ListCrudRepository;

import java.util.Optional;

public interface  SpeakerRepository extends ListCrudRepository<Speaker, Long> {

    Optional<Speaker> findByGithubUsername(String githubUsername);
}
