package com.example.startcon.schedule;

import org.springframework.data.annotation.Id;

import java.time.Instant;

public record Session(
    @Id Long id, 
    Long conferenceId, 
    Long submissionId, 
    String room, 
    Instant startsAt,
	Instant endsAt
) {
}