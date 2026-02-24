CREATE EXTENSION IF NOT EXISTS "uuid-ossp";



DROP TABLE IF EXISTS set_logged CASCADE;
DROP TABLE IF EXISTS work_out_session CASCADE;
DROP TABLE IF EXISTS set_structure CASCADE;
DROP TABLE IF EXISTS work_out_structure CASCADE;
DROP TABLE IF EXISTS split CASCADE;
DROP TABLE IF EXISTS exercise CASCADE;
DROP TABLE IF EXISTS muscle CASCADE;
DROP TABLE IF EXISTS muscle_function CASCADE;
DROP TABLE IF EXISTS user_profile CASCADE;



CREATE TABLE user_profile (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(100),
    surname VARCHAR(100),
    role VARCHAR(20) DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE muscle_function (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);


CREATE TABLE muscle (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) UNIQUE NOT NULL
);


CREATE TABLE exercise (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    image_url VARCHAR(255)
);


CREATE TABLE split (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE
);


CREATE TABLE work_out_structure (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL
);


CREATE TABLE set_structure (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    reps_target INTEGER NOT NULL CHECK (reps_target > 0),
    rest_target INTEGER CHECK (rest_target >= 0),
    weight_target DECIMAL(6,2) CHECK (weight_target >= 0),

    fk_work_out_structure UUID NOT NULL REFERENCES work_out_structure(id) ON DELETE CASCADE,
    fk_exercise UUID NOT NULL REFERENCES exercise(id)
);


CREATE TABLE work_out_session (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    fk_work_out_structure UUID REFERENCES work_out_structure(id) ON DELETE SET NULL
);


CREATE TABLE set_logged (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    reps INTEGER NOT NULL CHECK (reps >= 0),
    weight_actual DECIMAL(6,2) NOT NULL CHECK (weight_actual >= 0),
    rest_actual INTEGER CHECK (rest_actual >= 0),
    rpe DECIMAL(3,1) CHECK (rpe >= 1.0 AND rpe <= 10.0),
    notes TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    fk_set_structure UUID REFERENCES set_structure(id) ON DELETE SET NULL,
    fk_work_out_session UUID REFERENCES work_out_session(id) ON DELETE SET NULL
);


-- Junction tables for many-to-many relationships

CREATE TABLE split_user_profile (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    fk_split UUID NOT NULL REFERENCES split(id) ON DELETE CASCADE,
    UNIQUE (fk_user_profile, fk_split)
);


CREATE TABLE exercise_user_profile (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    fk_exercise UUID NOT NULL REFERENCES exercise(id) ON DELETE CASCADE,
    fk_user_profile UUID NOT NULL REFERENCES user_profile(id) ON DELETE CASCADE,
    UNIQUE (fk_exercise, fk_user_profile)
);


CREATE TABLE split_work_out_structure (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    fk_split UUID NOT NULL REFERENCES split(id) ON DELETE CASCADE,
    fk_work_out_structure UUID NOT NULL REFERENCES work_out_structure(id) ON DELETE CASCADE,
    UNIQUE (fk_split, fk_work_out_structure)
);


CREATE TABLE exercise_muscle (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    role VARCHAR(20) NOT NULL CHECK (role IN ('primary', 'secondary', 'stabilizer')),
    fk_exercise UUID NOT NULL REFERENCES exercise(id) ON DELETE CASCADE,
    fk_muscle UUID NOT NULL REFERENCES muscle(id) ON DELETE CASCADE,
    UNIQUE (fk_exercise, fk_muscle)
);


CREATE TABLE function_muscle (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    fk_muscle_function UUID NOT NULL REFERENCES muscle_function(id) ON DELETE CASCADE,
    fk_muscle UUID NOT NULL REFERENCES muscle(id) ON DELETE CASCADE,
    UNIQUE (fk_muscle_function, fk_muscle)
);



-- Sample data insertion
INSERT INTO user_profile (email, name, surname, role) VALUES
('test1@email.com', 'Test', 'Test', 'admin'),
('test2@email.com', 'Test2', 'Test2', 'user');

INSERT INTO muscle_function (name, description) VALUES
('Shoulder extension', 'Muscles involved in lifting the arm backward'),
('Shoulder flexion', 'Muscles involved in lifting the arm forward'),
('Shoulder abduction', 'Muscles involved in lifting the arm away from the body'),
('Shoulder adduction', 'Muscles involved in bringing the arm towards the body'),

('Horizontal abduction', 'Muscles involved in moving the arm away from the midline in a horizontal plane'),
('Horizontal adduction', 'Muscles involved in moving the arm towards the midline in a horizontal plane'),

('Scapular elevation', 'Muscles involved in lifting the shoulder blade upwards'),
('Scapular depression', 'Muscles involved in pulling the shoulder blade downwards'),
('Scapular protraction', 'Muscles involved in moving the shoulder blade forward'),
('Scapular retraction', 'Muscles involved in moving the shoulder blade backward'),

('Elbow pronation', 'Muscles involved in rotating the forearm inward'),
('Elbow supination', 'Muscles involved in rotating the forearm outward'),
('Elbow flexion', 'Muscles involved in bending the elbow'),
('Elbow extension', 'Muscles involved in straightening the elbow'),

('Trunk flexion', 'Muscles involved in bending the torso forward'),
('Trunk extension', 'Muscles involved in straightening the torso or bending it backward'),
('Trunk rotation', 'Muscles involved in twisting the torso'),

('Hip hinge', 'Muscles involved in hip extension movements'),
('Hip flexion', 'Muscles involved in hip flexion movements'),
('Hip abduction', 'Muscles involved in moving the leg away from the midline'),
('Hip adduction', 'Muscles involved in moving the leg towards the midline'),
('Squat pattern', 'Muscles involved in squatting movements'),

('Knee extension', 'Muscles involved in leg extension movements'),
('Knee flexion', 'Muscles involved in leg flexion movements'),

('Plantar flexion', 'Muscles involved in pointing the foot downwards'),
('Dorsiflexion', 'Muscles involved in lifting the foot upwards');



INSERT INTO muscle (name) VALUES
('Front delts'),
('Middle delts'),
('Rear delts'),
('Rotator cuff muscles'),

('Upper pec'),
('Pec major'),

('Upper traps'),
('Upper back'),
('Lats'),
('Lower lats'),
('Erectors'),

('Biceps'),
('Triceps'),
('Brachioradialis'),

('Forearm flexors'),
('Forearm extensors'),

('Rectus abdominis'),
('Obliques'),

('Gluteus maximus'),
('Gluteus medius'),

('Quadriceps'),
('Rectus femoris'),

('Adductors'),

('Hamstrings long head'),
('Hamstrings short head'),

('Gastrocnemius'),
('Soleus');



INSERT INTO function_muscle (fk_muscle_function, fk_muscle) VALUES
-- Shoulders
((SELECT id FROM muscle_function WHERE name = 'Shoulder flexion'), (SELECT id FROM muscle WHERE name = 'Front delts')),
((SELECT id FROM muscle_function WHERE name = 'Shoulder abduction'), (SELECT id FROM muscle WHERE name = 'Middle delts')),
((SELECT id FROM muscle_function WHERE name = 'Shoulder extension'), (SELECT id FROM muscle WHERE name = 'Rear delts')),
((SELECT id FROM muscle_function WHERE name = 'Horizontal abduction'), (SELECT id FROM muscle WHERE name = 'Rear delts')),

-- Chest
((SELECT id FROM muscle_function WHERE name = 'Horizontal adduction'), (SELECT id FROM muscle WHERE name = 'Pec major')),
((SELECT id FROM muscle_function WHERE name = 'Shoulder flexion'), (SELECT id FROM muscle WHERE name = 'Upper pec')),

-- Back
((SELECT id FROM muscle_function WHERE name = 'Scapular elevation'), (SELECT id FROM muscle WHERE name = 'Upper traps')),
((SELECT id FROM muscle_function WHERE name = 'Scapular retraction'), (SELECT id FROM muscle WHERE name = 'Upper back')),
((SELECT id FROM muscle_function WHERE name = 'Shoulder extension'), (SELECT id FROM muscle WHERE name = 'Lats')),
((SELECT id FROM muscle_function WHERE name = 'Shoulder adduction'), (SELECT id FROM muscle WHERE name = 'Lats')),
((SELECT id FROM muscle_function WHERE name = 'Shoulder extension'), (SELECT id FROM muscle WHERE name = 'Lower lats')),
((SELECT id FROM muscle_function WHERE name = 'Trunk extension'), (SELECT id FROM muscle WHERE name = 'Erectors')),

-- Arms and Forearms
((SELECT id FROM muscle_function WHERE name = 'Elbow flexion'), (SELECT id FROM muscle WHERE name = 'Biceps')),
((SELECT id FROM muscle_function WHERE name = 'Elbow supination'), (SELECT id FROM muscle WHERE name = 'Biceps')),
((SELECT id FROM muscle_function WHERE name = 'Elbow extension'), (SELECT id FROM muscle WHERE name = 'Triceps')),
((SELECT id FROM muscle_function WHERE name = 'Elbow flexion'), (SELECT id FROM muscle WHERE name = 'Brachioradialis')),
((SELECT id FROM muscle_function WHERE name = 'Elbow flexion'), (SELECT id FROM muscle WHERE name = 'Forearm flexors')),

((SELECT id FROM muscle_function WHERE name = 'Elbow extension'), (SELECT id FROM muscle WHERE name = 'Forearm extensors')),

-- Abdomen
((SELECT id FROM muscle_function WHERE name = 'Trunk flexion'), (SELECT id FROM muscle WHERE name = 'Rectus abdominis')),
((SELECT id FROM muscle_function WHERE name = 'Trunk rotation'), (SELECT id FROM muscle WHERE name = 'Obliques')),

-- Glutes and Legs
((SELECT id FROM muscle_function WHERE name = 'Hip hinge'), (SELECT id FROM muscle WHERE name = 'Gluteus maximus')),
((SELECT id FROM muscle_function WHERE name = 'Hip abduction'), (SELECT id FROM muscle WHERE name = 'Gluteus medius')),
((SELECT id FROM muscle_function WHERE name = 'Knee extension'), (SELECT id FROM muscle WHERE name = 'Quadriceps')),
((SELECT id FROM muscle_function WHERE name = 'Hip flexion'), (SELECT id FROM muscle WHERE name = 'Rectus femoris')),
((SELECT id FROM muscle_function WHERE name = 'Knee extension'), (SELECT id FROM muscle WHERE name = 'Rectus femoris')),
((SELECT id FROM muscle_function WHERE name = 'Hip adduction'), (SELECT id FROM muscle WHERE name = 'Adductors')),
((SELECT id FROM muscle_function WHERE name = 'Knee flexion'), (SELECT id FROM muscle WHERE name = 'Hamstrings long head')),
((SELECT id FROM muscle_function WHERE name = 'Hip hinge'), (SELECT id FROM muscle WHERE name = 'Hamstrings long head')),
((SELECT id FROM muscle_function WHERE name = 'Knee flexion'), (SELECT id FROM muscle WHERE name = 'Hamstrings short head')),

-- Calves
((SELECT id FROM muscle_function WHERE name = 'Plantar flexion'), (SELECT id FROM muscle WHERE name = 'Gastrocnemius')),
((SELECT id FROM muscle_function WHERE name = 'Plantar flexion'), (SELECT id FROM muscle WHERE name = 'Soleus'));



INSERT INTO exercise (name, description) VALUES
-- Shoulders
('Barbell shoulder press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
('Dumbbell shoulder press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
('Arnold press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
('Shoulder press machine', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
('Smith machine shoulder press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
('Barbell upright rows', 'A compound exercise that targets the shoulders and traps.'),
('Dumbbell front raises', 'An isolation exercise that targets the front delts.'),
('Dumbbell lateral raises', 'An isolation exercise that targets the middle delts.'),
('Cable front raises', 'An isolation exercise that targets the front delts.'),
('Cable lateral raises', 'An isolation exercise that targets the middle delts.'),
('Cable reverse fly', 'An isolation exercise that targets the rear delts.'),
('Reverse pec deck fly', 'An isolation exercise that targets the rear delts.'),

-- Chest
('Barbell bench press', 'A compound exercise that targets the chest, shoulders, and triceps.'),
('Dumbbell bench press', 'A compound exercise that targets the chest, shoulders, and triceps.'),
('Incline barbell bench press', 'A compound exercise that targets the upper chest, shoulders, and triceps.'),
('Incline dumbbell bench press', 'A compound exercise that targets the upper chest, shoulders, and triceps.'),
('Pec deck fly', 'An isolation exercise that targets the chest muscles.'),
('Cybex pec deck fly', 'An isolation exercise that targets the chest muscles.'),
('Cable pec fly', 'An isolation exercise that targets the chest muscles.'),

-- Back
('Barbell rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
('Dumbbell rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
('Cable rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
('T-bar rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
('Lat pulldown', 'A compound exercise that targets the lats and upper back.'),
('Lat pulldown machine', 'A compound exercise that targets the lats and upper back.'),
('Machine lat row', 'An isolation exercise that targets the lats.'),
('Pull-ups', 'A compound exercise that targets the lats, upper back, and biceps.'),
('Chin-ups', 'A compound exercise that targets the lats, upper back, and biceps.'),
('Face pulls', 'An isolation exercise that targets the rear delts and upper traps.'),
('Smith machine shrugs', 'An isolation exercise that targets the upper traps.'),
('Dumbbell shrugs', 'An isolation exercise that targets the upper traps.'),
('Barbell shrugs', 'An isolation exercise that targets the upper traps.'),
('Back extensions', 'An isolation exercise that targets the lower back and erectors.'),

-- Arms and Forearms
('Barbell curls', 'A compound exercise that targets the biceps and forearms.'),
('Dumbbell curls', 'A compound exercise that targets the biceps and forearms.'),
('Cable curls', 'A compound exercise that targets the biceps and forearms.'),
('Dumbbell preacher curls', 'An isolation exercise that targets the biceps.'),
('Cable preacher curls', 'An isolation exercise that targets the biceps.'),
('Concentration curls', 'An isolation exercise that targets the biceps.'),
('Tricep pushdowns', 'A compound exercise that targets the triceps.'),
('Overhead tricep extensions', 'A compound exercise that targets the triceps.'),
('Skull crushers', 'A compound exercise that targets the triceps.'),
('Dips', 'A compound exercise that targets the triceps, chest, and shoulders.'),
