package com.example.startcon.schedule;

import org.springframework.data.annotation.Id;

import java.time.Instant;

public record ScheduleBreak(
    @Id Long id, 
    Long conferenceId, 
    String label, 
    Instant startsAt, 
    Instant endsAt
) {

}