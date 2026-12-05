package com.example.startcon.conference;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service 
@RequiredArgsConstructor 
public class Conferences {

    private final ConferenceRepository repository;

    public Conference current() {
        return this.repository.findFirstByOrderByStartsOnDesc().orElseThrow(() -> new IllegalStateException("No conference yet. Load the sample data first."));
    }
}
