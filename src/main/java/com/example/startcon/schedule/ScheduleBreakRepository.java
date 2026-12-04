package com.example.startcon.schedule;

import org.springframework.data.repository.ListCrudRepository;

import java.util.List;

public interface ScheduleBreakRepository extends ListCrudRepository<ScheduleBreak, Long> {

	List<ScheduleBreak> findByConferenceIdOrderByStartsAt(Long conferenceId);

}