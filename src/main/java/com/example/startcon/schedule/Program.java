package com.example.startcon.schedule;

import com.example.startcon.conference.Conference;
import com.example.startcon.speakers.Speaker;
import com.example.startcon.speakers.SpeakerRepository;
import com.example.startcon.submission.Submission;
import com.example.startcon.submission.SubmissionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service 
@RequiredArgsConstructor 
public class Program {

    private final SessionRepository sessions;
    private final SubmissionRepository submissions;
    private final SpeakerRepository speakers;

    public List<ScheduledTalk> talks(Conference conference) {
        List<Session> scheduled = sessions.findByConferenceIdOrderByStartsAt(conference.id());
        Map<Long, Submission> talks = byId(submissions.findAllById(scheduled.stream().map(Session::submissionId).toList()), Submission::id);
        Map<Long, Speaker> people = byId(speakers.findAllById(talks.values().stream().map(Submission::speakerId).toList()), Speaker::id);
        
        return scheduled.stream().map(session -> {
            Submission talk = talks.get(session.submissionId());
            return new ScheduledTalk(session, talk, people.get(talk.speakerId()));
        }).toList();
    }

    public static <T> Map<Long, T> byId(List<T> items, Function<T, Long> id) {
        return items.stream().collect(Collectors.toMap(id, Function.identity()));
    }
}
