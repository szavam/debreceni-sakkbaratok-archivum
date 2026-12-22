PRAGMA foreign_keys = ON;

-- 1. Bajnokságok és csoportok
CREATE TABLE competitions (
    id INTEGER PRIMARY KEY,
    season TEXT NOT NULL,
    class TEXT NOT NULL,
    name TEXT NOT NULL,
    UNIQUE (season, class, name)
);

-- 2. Klubok
CREATE TABLE teams (
    id INTEGER PRIMARY KEY,
    club TEXT NOT NULL,
    city TEXT
);

-- 3. Klubok bajnoki szereplései
CREATE TABLE team_entries (
    id INTEGER PRIMARY KEY,
    competition_id INTEGER NOT NULL,
    team_id INTEGER NOT NULL,
    name TEXT NOT NULL,

    FOREIGN KEY (competition_id)
        REFERENCES competitions(id),

    FOREIGN KEY (team_id)
        REFERENCES teams(id),

    UNIQUE (id, competition_id)
);

-- 4. Mérkőzések
CREATE TABLE matches (
    id INTEGER PRIMARY KEY,
    competition_id INTEGER NOT NULL,
    round INTEGER NOT NULL,
    home_team_entry_id INTEGER NOT NULL,
    away_team_entry_id INTEGER NOT NULL,
    home_match_points REAL,
    away_match_points REAL,
    home_board_points REAL,
    away_board_points REAL,

    CHECK (round > 0),
    CHECK (home_team_entry_id <> away_team_entry_id),

    CHECK (
        (
            home_match_points IS NULL
            AND away_match_points IS NULL
            AND home_board_points IS NULL
            AND away_board_points IS NULL
        )
        OR
        (
            home_match_points IS NOT NULL
            AND away_match_points IS NOT NULL
            AND home_board_points IS NOT NULL
            AND away_board_points IS NOT NULL
        )
    ),

    FOREIGN KEY (competition_id)
        REFERENCES competitions(id),

    FOREIGN KEY (home_team_entry_id, competition_id)
        REFERENCES team_entries(id, competition_id),

    FOREIGN KEY (away_team_entry_id, competition_id)
        REFERENCES team_entries(id, competition_id)
);

-- 5. Játékosok
CREATE TABLE players (
    fide_id TEXT PRIMARY KEY,
    name TEXT NOT NULL
);

-- 6. Egyéni, táblánkénti eredmények
CREATE TABLE board_results (
    id INTEGER PRIMARY KEY,
    match_id INTEGER NOT NULL,
    board_number INTEGER NOT NULL,
    white_player_id TEXT NOT NULL,
    black_player_id TEXT NOT NULL,
    result TEXT,

    CHECK (board_number > 0),
    CHECK (white_player_id <> black_player_id),

    CHECK (
        result IS NULL
        OR result IN (
            '1-0',
            '0-1',
            '1/2-1/2',
            '+-',
            '-+',
            '0-0'
        )
    ),

    FOREIGN KEY (match_id)
        REFERENCES matches(id),

    FOREIGN KEY (white_player_id)
        REFERENCES players(fide_id),

    FOREIGN KEY (black_player_id)
        REFERENCES players(fide_id),

    UNIQUE (match_id, board_number)
);

-- 7. Tabellák
CREATE TABLE standings (
    id INTEGER PRIMARY KEY,
    competition_id INTEGER NOT NULL,
    round INTEGER,
    team_entry_id INTEGER NOT NULL,
    place INTEGER NOT NULL,

    CHECK (round IS NULL OR round > 0),
    CHECK (place > 0),

    FOREIGN KEY (competition_id)
        REFERENCES competitions(id),

    FOREIGN KEY (team_entry_id, competition_id)
        REFERENCES team_entries(id, competition_id)
);

-- Egy csapatnak egy fordulóban csak egy helyezése lehet.
-- A NULL forduló a végleges tabellát jelenti.
CREATE UNIQUE INDEX idx_standings_team_round
ON standings (
    competition_id,
    COALESCE(round, -1),
    team_entry_id
);

-- Egy helyezést ugyanabban a tabellában csak egy csapat kaphat.
CREATE UNIQUE INDEX idx_standings_place_round
ON standings (
    competition_id,
    COALESCE(round, -1),
    place
);

-- 8. Büntetések
CREATE TABLE penalties (
    id INTEGER PRIMARY KEY,
    team_entry_id INTEGER NOT NULL,
    round INTEGER NOT NULL,
    points REAL NOT NULL,
    point_type TEXT NOT NULL,
    note TEXT,

    CHECK (round > 0),
    CHECK (point_type IN ('match', 'board')),

    FOREIGN KEY (team_entry_id)
        REFERENCES team_entries(id)
);

-- 9. Adatforrások
CREATE TABLE sources (
    id INTEGER PRIMARY KEY,
    competition_id INTEGER NOT NULL UNIQUE,
    url TEXT NOT NULL,

    FOREIGN KEY (competition_id)
        REFERENCES competitions(id)
);

-- Lekérdezéseket segítő indexek
CREATE INDEX idx_team_entries_competition
ON team_entries(competition_id);

CREATE INDEX idx_matches_competition_round
ON matches(competition_id, round);

CREATE INDEX idx_board_results_match
ON board_results(match_id);

CREATE INDEX idx_penalties_team_round
ON penalties(team_entry_id, round);
