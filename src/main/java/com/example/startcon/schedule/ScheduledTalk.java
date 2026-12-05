package com.example.startcon.schedule;

import com.example.startcon.speakers.Speaker;
import com.example.startcon.submission.Submission;

public record ScheduledTalk(Session session, Submission submission, Speaker speaker) {
}