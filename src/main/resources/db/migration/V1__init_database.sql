CREATE TABLE conference (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(255) NOT NULL,
    city          VARCHAR(255) NOT NULL,
    venue         VARCHAR(255) NOT NULL,
    time_zone     VARCHAR(100) NOT NULL,
    starts_on     DATE         NOT NULL,
    ends_on       DATE         NOT NULL,
    cfp_opens_at  TIMESTAMP    NOT NULL,
    cfp_closes_at TIMESTAMP    NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE speaker (
    id              BIGINT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(255) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    job_title       VARCHAR(255),
    company         VARCHAR(255),
    bio             TEXT,
    github_username VARCHAR(100) UNIQUE,
    avatar_url      TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE submission (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    conference_id BIGINT       NOT NULL,
    speaker_id    BIGINT       NOT NULL,
    title         VARCHAR(255) NOT NULL,
    description   TEXT         NOT NULL,
    level         VARCHAR(100) NOT NULL,
    format        VARCHAR(100) NOT NULL,
    track         VARCHAR(100) NOT NULL,
    status        VARCHAR(50)  NOT NULL,
    submitted_at  TIMESTAMP    NOT NULL,
    CONSTRAINT fk_submission_conference FOREIGN KEY (conference_id) REFERENCES conference (id),
    CONSTRAINT fk_submission_speaker    FOREIGN KEY (speaker_id)    REFERENCES speaker (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE session (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    conference_id BIGINT       NOT NULL,
    submission_id BIGINT       NOT NULL UNIQUE,
    room          VARCHAR(255) NOT NULL,
    starts_at     TIMESTAMP    NOT NULL,
    ends_at       TIMESTAMP    NOT NULL,
    CONSTRAINT fk_session_conference FOREIGN KEY (conference_id) REFERENCES conference (id),
    CONSTRAINT fk_session_submission FOREIGN KEY (submission_id) REFERENCES submission (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE schedule_break (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    conference_id BIGINT       NOT NULL,
    label         VARCHAR(255) NOT NULL,
    starts_at     TIMESTAMP    NOT NULL,
    ends_at       TIMESTAMP    NOT NULL,
    CONSTRAINT fk_schedule_break_conference FOREIGN KEY (conference_id) REFERENCES conference (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
