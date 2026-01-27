BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "journal_entry" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "content" text NOT NULL,
    "moodScore" double precision
);

--
-- ACTION DROP TABLE
--
DROP TABLE "renewal_activity" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "renewal_activity" (
    "id" bigserial PRIMARY KEY,
    "userInfoId" bigint NOT NULL,
    "type" text NOT NULL,
    "sphere" text NOT NULL,
    "description" text NOT NULL,
    "impact" double precision NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isCompleted" boolean NOT NULL,
    "scheduledFor" timestamp without time zone
);

--
-- ACTION DROP TABLE
--
DROP TABLE "user_stats" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_stats" (
    "id" bigserial PRIMARY KEY,
    "userInfoId" bigint NOT NULL,
    "spiritual" double precision NOT NULL,
    "physical" double precision NOT NULL,
    "mental" double precision NOT NULL,
    "social" double precision NOT NULL,
    "lastNote" text,
    "lastUpdated" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_stats_user_id_idx" ON "user_stats" USING btree ("userInfoId");


--
-- MIGRATION VERSION FOR the_renewal_engine
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('the_renewal_engine', '20260125134650757', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260125134650757', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20251208110420531-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110420531-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth', '20250825102351908-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20250825102351908-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
