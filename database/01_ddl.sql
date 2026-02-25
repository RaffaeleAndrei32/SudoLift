CREATE EXTENSION IF NOT EXISTS "uuid-ossp";



DROP TABLE IF EXISTS exercise_attachment CASCADE;

DROP TABLE IF EXISTS exercise_muscle CASCADE;

DROP TABLE IF EXISTS workout_program_workout_structure CASCADE;

DROP TABLE IF EXISTS user_profile_exercise CASCADE;

DROP TABLE IF EXISTS user_profile_workout_program CASCADE;

DROP TABLE IF EXISTS set_logged CASCADE;

DROP TABLE IF EXISTS workout_session CASCADE;

DROP TABLE IF EXISTS set_structure CASCADE;

DROP TABLE IF EXISTS workout_structure CASCADE;

DROP TABLE IF EXISTS workout_program CASCADE;

DROP TABLE IF EXISTS attachment CASCADE;

DROP TABLE IF EXISTS exercise CASCADE;

DROP TABLE IF EXISTS muscle CASCADE;

DROP TABLE IF EXISTS user_profile CASCADE;



CREATE TABLE user_profile (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    surname VARCHAR(100) NOT NULL,
    role VARCHAR(20) DEFAULT 'user',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE muscle (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) UNIQUE NOT NULL
);


CREATE TABLE exercise (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    execution_type VARCHAR(20) NOT NULL CHECK (execution_type IN ('bilateral', 'unilateral')),
    image_url VARCHAR(255)
);


CREATE TABLE attachment (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    image_url VARCHAR(255)
);


CREATE TABLE workout_program (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE
);

    
CREATE TABLE workout_structure (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL
);


CREATE TABLE set_structure (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    reps_target INTEGER NOT NULL CHECK (reps_target > 0),
    rest_target INTEGER CHECK (rest_target >= 0),
    weight_initial DECIMAL(6,2) CHECK (weight_initial >= 0),

    fk_workout_structure UUID NOT NULL REFERENCES workout_structure(id) ON DELETE CASCADE,
    fk_exercise UUID NOT NULL REFERENCES exercise(id)
);


CREATE TABLE workout_session (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    fk_workout_structure UUID REFERENCES workout_structure(id) ON DELETE SET NULL
);


CREATE TABLE set_logged (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    reps_logged INTEGER NOT NULL CHECK (reps_logged >= 0),
    weight_logged DECIMAL(6,2) NOT NULL CHECK (weight_logged >= 0),
    rest_logged INTEGER CHECK (rest_logged >= 0),
    rpe DECIMAL(3,1) CHECK (rpe >= 1.0 AND rpe <= 10.0),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    fk_set_structure UUID REFERENCES set_structure(id) ON DELETE SET NULL,
    fk_workout_session UUID REFERENCES workout_session(id) ON DELETE SET NULL
);


-- Junction tables for many-to-many relationships

CREATE TABLE user_profile_workout_program (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    fk_workout_program UUID NOT NULL REFERENCES workout_program(id) ON DELETE CASCADE,
    UNIQUE (fk_user_profile, fk_workout_program)
);


CREATE TABLE user_profile_exercise (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    
    fk_exercise UUID NOT NULL REFERENCES exercise(id) ON DELETE CASCADE,
    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    UNIQUE (fk_exercise, fk_user_profile)
);


CREATE TABLE workout_program_workout_structure (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),

    fk_workout_program UUID NOT NULL REFERENCES workout_program(id) ON DELETE CASCADE,
    fk_workout_structure UUID NOT NULL REFERENCES workout_structure(id) ON DELETE CASCADE,
    UNIQUE (fk_workout_program, fk_workout_structure)
);


CREATE TABLE exercise_muscle (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    role VARCHAR(20) NOT NULL CHECK (role IN ('primary', 'secondary', 'stabilizer')),

    fk_exercise UUID NOT NULL REFERENCES exercise(id) ON DELETE CASCADE,
    fk_muscle UUID NOT NULL REFERENCES muscle(id) ON DELETE CASCADE,
    UNIQUE (fk_exercise, fk_muscle, role)
);


CREATE TABLE exercise_attachment (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),

    fk_exercise UUID NOT NULL REFERENCES exercise(id) ON DELETE CASCADE,
    fk_attachment UUID NOT NULL REFERENCES attachment(id) ON DELETE CASCADE,
    UNIQUE (fk_exercise, fk_attachment)
);