CREATE TABLE Song (
  SongID    INTEGER NOT NULL,
  Name      VARCHAR(50),
  Composer  VARCHAR(50),
  PRIMARY KEY (SongID)
);

CREATE TABLE PerformanceGroup (
   GroupID     INTEGER NOT NULL,
   GroupName   VARCHAR(30),
   Status      VARCHAR(10),
   Genre       VARCHAR(30),
   EventID     INTEGER NOT NULL,
   PRIMARY KEY (GroupID)
) ;

CREATE TABLE Group_Song (
   GroupID    INTEGER NOT NULL,
   SongID     INTEGER NOT NULL,
   PRIMARY KEY (GroupID, SongID)
);

ALTER TABLE Group_Song
  ADD CONSTRAINT fk_group
  FOREIGN KEY (Group_ID)
    REFERENCES PerformanceGroup (Group_ID);

ALTER TABLE Group_Song
  ADD CONSTRAINT fk_song
  FOREIGN KEY (Song_ID)
    REFERENCES Song (Song_ID);

