package com.example.startcon.api;

import java.time.LocalDateTime;

public record Session(String title, String speaker, String room, LocalDateTime startAt) {

}
