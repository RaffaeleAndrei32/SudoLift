INSERT INTO user_profile (email, name, surname, role) VALUES
('test1@email.com', 'Test', 'Test', 'admin'),
('test2@email.com', 'Test2', 'Test2', 'user');



INSERT INTO muscle (name) VALUES
('Front delts'),
('Lateral delts'),
('Rear delts'),

('Upper back'),
('Lats'),
('Traps'),
('Erectors'),

('Pectorals'),

('Biceps'),
('Triceps'),
('Forearms'),

('Abdominals'),

('Gluteus'),
('Quadriceps'),
('Adductors'),
('Hamstrings'),

('Calves');


-- ('Barbell shoulder press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
-- ('Dumbbell shoulder press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
-- ('Arnold press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
-- ('Shoulder press machine', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
-- ('Smith machine shoulder press', 'A compound exercise that targets the shoulders, triceps, and upper chest.'),
-- ('Barbell upright rows', 'A compound exercise that targets the shoulders and traps.'),
-- ('Dumbbell front raises', 'An isolation exercise that targets the front delts.'),
-- ('Dumbbell lateral raises', 'An isolation exercise that targets the lateral delts.'),
-- ('Cable front raises', 'An isolation exercise that targets the front delts.'),
-- ('Cable lateral raises', 'An isolation exercise that targets the lateral delts.'),
-- ('Cable reverse fly', 'An isolation exercise that targets the rear delts.'),
-- ('Cable one arm reverse fly', 'An isolation exercise that targets the rear delts.'),
-- ('Machine one arm lateral raises', 'An isolation exercise that targets the lateral delts.'),
-- ('Reverse pec deck fly', 'An isolation exercise that targets the rear delts.'),

-- ('Barbell bench press', 'A compound exercise that targets the chest, shoulders, and triceps.'),
-- ('Dumbbell bench press', 'A compound exercise that targets the chest, shoulders, and triceps.'),
-- ('Incline barbell bench press', 'A compound exercise that targets the upper chest, shoulders, and triceps.'),
-- ('Incline dumbbell bench press', 'A compound exercise that targets the upper chest, shoulders, and triceps.'),
-- ('Incline chest press machine', 'A compound exercise that targets the upper chest, shoulders, and triceps.'),
-- ('Pec deck fly', 'An isolation exercise that targets the chest muscles.'),
-- ('Cybex pec deck fly', 'An isolation exercise that targets the chest muscles.'),
-- ('Cable pec fly', 'An isolation exercise that targets the chest muscles.'),

-- ('Barbell rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
-- ('Dumbbell rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
-- ('Cable rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
-- ('T bar rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
-- ('T-bar chest supported rows', 'A compound exercise that targets the upper back, lats, and biceps.'),
-- ('Lat pulldown', 'A compound exercise that targets the lats and upper back.'),
-- ('Lat pulldown machine', 'A compound exercise that targets the lats and upper back.'),
-- ('Machine one arm lat row', 'An isolation exercise that targets the lats.'),
-- ('Pull-ups', 'A compound exercise that targets the lats, upper back, and biceps.'),
-- ('Chin-ups', 'A compound exercise that targets the lats, upper back, and biceps.'),
-- ('Face pulls', 'An isolation exercise that targets the rear delts and upper traps.'),
-- ('Smith machine shrugs', 'An isolation exercise that targets the upper traps.'),
-- ('Dumbbell shrugs', 'An isolation exercise that targets the upper traps.'),
-- ('Barbell shrugs', 'An isolation exercise that targets the upper traps.'),
-- ('Back extensions', 'An isolation exercise that targets the lower back and erectors.'),

-- ('Barbell curls', 'A compound exercise that targets the biceps and forearms.'),
-- ('Dumbbell curls', 'A compound exercise that targets the biceps and forearms.'),
-- ('Dumbbell preacher curls', 'An isolation exercise that targets the biceps.'),
-- ('Dumbbell one arm preacher curls', 'An isolation exercise that targets the biceps.'),
-- ('Cable curls', 'A compound exercise that targets the biceps and forearms.'),
-- ('Cable one arm curls', 'A compound exercise that targets the biceps and forearms.'),
-- ('Cable one arm hammer curls', 'A compound exercise that targets the biceps and forearms.'),
-- ('Cable preacher curls', 'An isolation exercise that targets the biceps.'),
-- ('Concentration curls', 'An isolation exercise that targets the biceps.'),
-- ('Machine preacher curls', 'An isolation exercise that targets the biceps.'),
-- ('Machine one arm preacher curls', 'An isolation exercise that targets the biceps.'),

-- ('Tricep pushdowns', 'An isolation exercise that targets the triceps.'),
-- ('One arm cuffed tricep pushdowns', 'An isolation exercise that targets the triceps.'),
-- ('Overhead tricep extensions', 'An isolation exercise that targets the triceps.'),
-- ('Dumbbell skull crushers', 'An isolation exercise that targets the triceps.'),
-- ('Barbell skull crushers', 'An isolation exercise that targets the triceps.'),
-- ('Dips', 'A compound exercise that targets the triceps, chest, and shoulders.'),

-- ('Cybex ab crunch machine', 'An isolation exercise that targets the rectus abdominis.'),
-- ('Cable crunches', 'An isolation exercise that targets the rectus abdominis.'),
-- ('Hanging leg raises', 'An isolation exercise that targets the lower abs and hip flexors.'),
-- ('Planks', 'An isometric exercise that targets the entire core.'),
-- ('Russian twists', 'An isolation exercise that targets the obliques.'),
-- ('Bicycle crunches', 'An isolation exercise that targets the rectus abdominis and obliques.'),

-- ('Leg extension', 'An isolation exercise that targets the quadriceps.'),
-- ('Single leg extension', 'An isolation exercise that targets the quadriceps.'),
-- ('Matrix leg curl', 'An isolation exercise that targets the hamstrings.'),
-- ('Barbell squats', 'A compound exercise that targets the quadriceps, glutes, and hamstrings.'),
-- ('Barbell front squats', 'A compound exercise that targets the quadriceps, glutes, and hamstrings.'),
-- ('Deadlifts', 'A compound exercise that targets the entire posterior chain, including the glutes, hamstrings, and lower back.'),
-- ('Romanian deadlifts', 'A compound exercise that targets the hamstrings and glutes.'),
-- ('Hip thrusts', 'A compound exercise that targets the glutes.'),
-- ('Glute bridges', 'A compound exercise that targets the glutes.'),
-- ('Lunges', 'A compound exercise that targets the quadriceps, glutes, and hamstrings.'),
-- ('Step-ups', 'A compound exercise that targets the quadriceps, glutes, and hamstrings.'),


INSERT INTO exercise (name, description) VALUES
('Leg press calf raises', 'An isolation exercise that targets the gastrocnemius and soleus muscles.');
