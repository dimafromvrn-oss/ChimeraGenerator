CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;
CREATE TABLE "Actions" (
    id_action uuid NOT NULL,
    "Name" VARCHAR(40) NOT NULL,
    "Description" VARCHAR(255) NOT NULL,
    CONSTRAINT "PK_Actions" PRIMARY KEY (id_action)
);

CREATE TABLE "Creature_types" (
    id_type uuid NOT NULL,
    "Name" VARCHAR(20) NOT NULL,
    CONSTRAINT "PK_Creature_types" PRIMARY KEY (id_type)
);

CREATE TABLE "Damage_types" (
    id_damage uuid NOT NULL,
    "Name" VARCHAR(30) NOT NULL,
    CONSTRAINT "PK_Damage_types" PRIMARY KEY (id_damage)
);

CREATE TABLE "Feats" (
    id_feat uuid NOT NULL,
    "Name" VARCHAR(50) NOT NULL,
    "Description" VARCHAR(255) NOT NULL,
    CONSTRAINT "PK_Feats" PRIMARY KEY (id_feat)
);

CREATE TABLE "Generation_tables" (
    id_table uuid NOT NULL,
    "Name" VARCHAR(50) NOT NULL,
    CONSTRAINT "PK_Generation_tables" PRIMARY KEY (id_table)
);

CREATE TABLE "Languages" (
    id_language uuid NOT NULL,
    "Name" VARCHAR(40) NOT NULL,
    CONSTRAINT "PK_Languages" PRIMARY KEY (id_language)
);

CREATE TABLE "Roles" (
    id_role uuid NOT NULL,
    "Name" VARCHAR(20) NOT NULL,
    CONSTRAINT "PK_Roles" PRIMARY KEY (id_role)
);

CREATE TABLE "Saving_throws" (
    id_save uuid NOT NULL,
    "Name" VARCHAR(20) NOT NULL,
    CONSTRAINT "PK_Saving_throws" PRIMARY KEY (id_save)
);

CREATE TABLE "Skills" (
    id_skill uuid NOT NULL,
    "Name" VARCHAR(30) NOT NULL,
    "Related_characteristic" VARCHAR(20) NOT NULL,
    CONSTRAINT "PK_Skills" PRIMARY KEY (id_skill)
);

CREATE TABLE "Speed" (
    id_speed uuid NOT NULL,
    "Type_speed" VARCHAR(20) NOT NULL,
    CONSTRAINT "PK_Speed" PRIMARY KEY (id_speed)
);

CREATE TABLE "Users" (
    id_user uuid NOT NULL,
    "Login" VARCHAR(100) NOT NULL,
    "Password_hash" VARCHAR(255) NOT NULL,
    id_role uuid NOT NULL,
    CONSTRAINT "PK_Users" PRIMARY KEY (id_user)
);

CREATE TABLE "Creatures" (
    id_creature uuid NOT NULL,
    "Name" VARCHAR(50) NOT NULL,
    "Size" VARCHAR(20) NOT NULL,
    "AC" integer NOT NULL,
    "HP" integer NOT NULL,
    "HP_formula" VARCHAR(20) NOT NULL,
    "CR" real NOT NULL,
    "Strength" SMALLINT NOT NULL,
    "Dexterity" SMALLINT NOT NULL,
    "Constitution" SMALLINT NOT NULL,
    "Intelligence" SMALLINT NOT NULL,
    "Wisdom" SMALLINT NOT NULL,
    "Charisma" SMALLINT NOT NULL,
    "ProficiencyBonus" SMALLINT NOT NULL,
    id_type uuid NOT NULL,
    CONSTRAINT "PK_Creatures" PRIMARY KEY (id_creature),
    CONSTRAINT "FK_Creatures_Creature_types_id_type" FOREIGN KEY (id_type) REFERENCES "Creature_types" (id_type) ON DELETE CASCADE
);

CREATE TABLE "Actions_Creatures" (
    id uuid NOT NULL,
    id_action uuid NOT NULL,
    id_creature uuid NOT NULL,
    CONSTRAINT "PK_Actions_Creatures" PRIMARY KEY (id),
    CONSTRAINT "FK_Actions_Creatures_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

CREATE TABLE "Attacks" (
    id_attack uuid NOT NULL,
    "Attack_bonus" integer NOT NULL,
    "Damage" VARCHAR(20) NOT NULL,
    "Description" VARCHAR(255) NOT NULL,
    "Characteristic" VARCHAR(20) NOT NULL,
    "Name" VARCHAR(40) NOT NULL,
    id_creature uuid NOT NULL,
    id_damage uuid,
    CONSTRAINT "PK_Attacks" PRIMARY KEY (id_attack),
    CONSTRAINT "FK_Attacks_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

CREATE TABLE "Creatures_Feats" (
    id uuid NOT NULL,
    id_creature uuid NOT NULL,
    id_feat uuid NOT NULL,
    "Feat_type" VARCHAR(30) NOT NULL,
    CONSTRAINT "PK_Creatures_Feats" PRIMARY KEY (id),
    CONSTRAINT "FK_Creatures_Feats_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

CREATE TABLE "Generation_tables_Creatures" (
    id uuid NOT NULL,
    id_table uuid NOT NULL,
    id_creature uuid NOT NULL,
    "Range_min" integer NOT NULL,
    "Range_max" integer NOT NULL,
    CONSTRAINT "PK_Generation_tables_Creatures" PRIMARY KEY (id),
    CONSTRAINT "FK_Generation_tables_Creatures_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE,
    CONSTRAINT "FK_Generation_tables_Creatures_Generation_tables_id_table" FOREIGN KEY (id_table) REFERENCES "Generation_tables" (id_table) ON DELETE CASCADE
);

CREATE TABLE "Languages_Creatures" (
    id uuid NOT NULL,
    id_language uuid NOT NULL,
    id_creature uuid NOT NULL,
    "Can_speak" boolean NOT NULL,
    CONSTRAINT "PK_Languages_Creatures" PRIMARY KEY (id),
    CONSTRAINT "FK_Languages_Creatures_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

CREATE TABLE "Saved" (
    id_saved uuid NOT NULL,
    id_user uuid NOT NULL,
    id_hybrid uuid,
    id_base uuid,
    id_donor uuid,
    CONSTRAINT "PK_Saved" PRIMARY KEY (id_saved),
    CONSTRAINT "FK_Saved_Creatures_id_base" FOREIGN KEY (id_base) REFERENCES "Creatures" (id_creature) ON DELETE RESTRICT,
    CONSTRAINT "FK_Saved_Creatures_id_donor" FOREIGN KEY (id_donor) REFERENCES "Creatures" (id_creature) ON DELETE RESTRICT,
    CONSTRAINT "FK_Saved_Creatures_id_hybrid" FOREIGN KEY (id_hybrid) REFERENCES "Creatures" (id_creature) ON DELETE RESTRICT,
    CONSTRAINT "FK_Saved_Users_id_user" FOREIGN KEY (id_user) REFERENCES "Users" (id_user) ON DELETE CASCADE
);

CREATE TABLE "Saving_throws_creatures" (
    id uuid NOT NULL,
    id_save uuid NOT NULL,
    id_creature uuid NOT NULL,
    CONSTRAINT "PK_Saving_throws_creatures" PRIMARY KEY (id),
    CONSTRAINT "FK_Saving_throws_creatures_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

CREATE TABLE "Skills_Creatures" (
    id uuid NOT NULL,
    id_skill uuid NOT NULL,
    id_creature uuid NOT NULL,
    "Double_proficiency" boolean NOT NULL,
    CONSTRAINT "PK_Skills_Creatures" PRIMARY KEY (id),
    CONSTRAINT "FK_Skills_Creatures_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

CREATE TABLE "Speed_Creatures" (
    id uuid NOT NULL,
    id_speed uuid NOT NULL,
    id_creature uuid NOT NULL,
    "Value" integer NOT NULL,
    CONSTRAINT "PK_Speed_Creatures" PRIMARY KEY (id),
    CONSTRAINT "FK_Speed_Creatures_Creatures_id_creature" FOREIGN KEY (id_creature) REFERENCES "Creatures" (id_creature) ON DELETE CASCADE
);

INSERT INTO "Roles" (id_role, "Name")
VALUES ('11111111-1111-1111-1111-111111111111', 'user');
INSERT INTO "Roles" (id_role, "Name")
VALUES ('22222222-2222-2222-2222-222222222222', 'admin');

CREATE UNIQUE INDEX "IX_Actions_Creatures_id_creature_id_action" ON "Actions_Creatures" (id_creature, id_action);

CREATE INDEX "IX_Attacks_id_creature" ON "Attacks" (id_creature);

CREATE INDEX "IX_Creatures_id_type" ON "Creatures" (id_type);

CREATE UNIQUE INDEX "IX_Creatures_Feats_id_creature_id_feat" ON "Creatures_Feats" (id_creature, id_feat);

CREATE INDEX "IX_Generation_tables_Creatures_id_creature" ON "Generation_tables_Creatures" (id_creature);

CREATE UNIQUE INDEX "IX_Generation_tables_Creatures_id_table_id_creature" ON "Generation_tables_Creatures" (id_table, id_creature);

CREATE UNIQUE INDEX "IX_Languages_Creatures_id_creature_id_language" ON "Languages_Creatures" (id_creature, id_language);

CREATE INDEX "IX_Saved_id_base" ON "Saved" (id_base);

CREATE INDEX "IX_Saved_id_donor" ON "Saved" (id_donor);

CREATE INDEX "IX_Saved_id_hybrid" ON "Saved" (id_hybrid);

CREATE INDEX "IX_Saved_id_user" ON "Saved" (id_user);

CREATE UNIQUE INDEX "IX_Saving_throws_creatures_id_creature_id_save" ON "Saving_throws_creatures" (id_creature, id_save);

CREATE UNIQUE INDEX "IX_Skills_Creatures_id_creature_id_skill" ON "Skills_Creatures" (id_creature, id_skill);

CREATE UNIQUE INDEX "IX_Speed_Creatures_id_creature_id_speed" ON "Speed_Creatures" (id_creature, id_speed);

CREATE UNIQUE INDEX "IX_Users_Login" ON "Users" ("Login");

INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
VALUES ('20261121111803_НазваниеВашейМиграции', '9.0.9');

COMMIT;

