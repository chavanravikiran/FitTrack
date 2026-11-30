-- =====================================================================
-- V15: male / female trainer versions of the exercise video library.
-- Same exercises for everyone - this only lets users choose who demonstrates.
-- 1) labels existing V13 videos whose channel has a single known presenter;
-- 2) inserts a MALE and/or FEMALE version per exercise where an exact-match tutorial exists.
-- Every video ID was checked via YouTube oEmbed (public + embeddable). Played via youtube-nocookie embeds;
-- content stays on YouTube and belongs to its creators. Safe to re-run: never duplicates or overwrites.
-- =====================================================================

-- 1) Label existing videos
UPDATE exercise_videos SET presenter = 'MALE', updated_at = now()
WHERE presenter IS NULL AND embed_url IN (
    'https://www.youtube-nocookie.com/embed/IODxDxX7oi4',
    'https://www.youtube-nocookie.com/embed/QsYre__-aro',
    'https://www.youtube-nocookie.com/embed/gfUg6qWohTk',
    'https://www.youtube-nocookie.com/embed/SALxEARiMkw',
    'https://www.youtube-nocookie.com/embed/Ry-wqegeKlE',
    'https://www.youtube-nocookie.com/embed/rO_iEImwHyo',
    'https://www.youtube-nocookie.com/embed/XE_pHwbst04',
    'https://www.youtube-nocookie.com/embed/8XLxfXROrTo',
    'https://www.youtube-nocookie.com/embed/jdFzYGmvDyg',
    'https://www.youtube-nocookie.com/embed/-zLyUAo1gMw',
    'https://www.youtube-nocookie.com/embed/PGDnZ-sCC_o');

UPDATE exercise_videos SET presenter = 'FEMALE', updated_at = now()
WHERE presenter IS NULL AND embed_url IN (
    'https://www.youtube-nocookie.com/embed/LSkyinhmA8k',
    'https://www.youtube-nocookie.com/embed/FNTd_mxtWmo',
    'https://www.youtube-nocookie.com/embed/f3zOrYCwquE',
    'https://www.youtube-nocookie.com/embed/DgjiFOKWsfg',
    'https://www.youtube-nocookie.com/embed/mf6CZ5_7dfc');

-- =====================================================================
-- 2) MALE trainer versions
-- =====================================================================

-- machine-chest-press (male): https://www.youtube.com/watch?v=xUm0BiZCWlQ
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/xUm0BiZCWlQ', t.instructions,
       'YouTube embed: "How To: Chest Press (Cybex)" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'machine-chest-press'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/xUm0BiZCWlQ')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- bodyweight-squat (male): https://www.youtube.com/watch?v=jQr-Zo4m0os
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/jQr-Zo4m0os', t.instructions,
       'YouTube embed: "How To: Air Squat" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bodyweight-squat'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/jQr-Zo4m0os')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- glute-bridge (male): https://www.youtube.com/watch?v=8bbE64NuDTU
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/8bbE64NuDTU', t.instructions,
       'YouTube embed: "How To: Glute Bridge" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'glute-bridge'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/8bbE64NuDTU')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- goblet-squat (male): https://www.youtube.com/watch?v=MeIiIdhvXT4
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/MeIiIdhvXT4', t.instructions,
       'YouTube embed: "How To: Goblet Squat" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'goblet-squat'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/MeIiIdhvXT4')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- leg-press (male): https://www.youtube.com/watch?v=oujca3_Shgw
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/oujca3_Shgw', t.instructions,
       'YouTube embed: "How To: Leg Press (Cybex)" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'leg-press'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/oujca3_Shgw')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- lateral-raise (male): https://www.youtube.com/watch?v=3VcKaXpzqRo
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/3VcKaXpzqRo', t.instructions,
       'YouTube embed: "How To: Dumbbell Side Lateral Raise" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'lateral-raise'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/3VcKaXpzqRo')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- plank (male): https://www.youtube.com/watch?v=kL_NJAkCQBg
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/kL_NJAkCQBg', t.instructions,
       'YouTube embed: "Mastering the Plank - In Just 2 Minutes" by Calisthenicmovement', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'plank'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/kL_NJAkCQBg')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- dead-bug (male): https://www.youtube.com/watch?v=0XVbn86Btj0
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/0XVbn86Btj0', t.instructions,
       'YouTube embed: "You''re Doing Dead Bugs WRONG! Fix This for Stronger Abs & a Bulletproof Core" by Squat University', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dead-bug'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/0XVbn86Btj0')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- bird-dog (male): https://www.youtube.com/watch?v=wGh2fZU20-M
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/wGh2fZU20-M', t.instructions,
       'YouTube embed: "How To PROPERLY Do The Bird Dog Exercise" by Mind Pump TV', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bird-dog'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/wGh2fZU20-M')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- side-plank (male): https://www.youtube.com/watch?v=YlF9mvIOo8I
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/YlF9mvIOo8I', t.instructions,
       'YouTube embed: "Side Plank Tutorial — (OBLIQUE WORKOUT FOR BEGINNERS)" by Fit Father Project - Fitness For Busy Fathers', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'side-plank'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/YlF9mvIOo8I')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- march-in-place (male): https://www.youtube.com/watch?v=_Ox0N-Ab3Sc
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/_Ox0N-Ab3Sc', t.instructions,
       'YouTube embed: "The Easiest Low-Impact Exercise You Can Do at Home | Marching on the Spot" by Doctor O''Donovan', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'march-in-place'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/_Ox0N-Ab3Sc')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- stationary-bike (male): https://www.youtube.com/watch?v=LT5QRdlkVTM
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/LT5QRdlkVTM', t.instructions,
       'YouTube embed: "Indoor Cycling with a Trainer Best Beginner "Set-Up" Demo for Excellent Cardio & Comfort" by Bob & Brad', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'stationary-bike'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/LT5QRdlkVTM')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- childs-pose (male): https://www.youtube.com/watch?v=6USdGiJ1BaA
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/6USdGiJ1BaA', t.instructions,
       'YouTube embed: "Correct Technique for Childs Pose Stretch | Plus Easier and Harder Variations" by Doctor O''Donovan', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'childs-pose'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/6USdGiJ1BaA')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- hamstring-stretch (male): https://www.youtube.com/watch?v=QoTkxUObhtE
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/QoTkxUObhtE', t.instructions,
       'YouTube embed: "Hamstring Stretching | Do It Right!" by Tom Merrick', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'hamstring-stretch'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/QoTkxUObhtE')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- hip-flexor-stretch (male): https://www.youtube.com/watch?v=cJSve88Yp4M
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/cJSve88Yp4M', t.instructions,
       'YouTube embed: "Hip Flexor Stretch | Do It Right!" by Tom Merrick', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'hip-flexor-stretch'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/cJSve88Yp4M')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- chest-doorway-stretch (male): https://www.youtube.com/watch?v=LB4CxC7Ckbw
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/LB4CxC7Ckbw', t.instructions,
       'YouTube embed: "The Best and Worst Stretches For Your Chest" by ATHLEAN-X™', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'chest-doorway-stretch'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/LB4CxC7Ckbw')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'MALE');

-- routine: 5-minute Full-body Warm-up (male): https://www.youtube.com/watch?v=MncQw-H3MPU
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/MncQw-H3MPU', t.instructions,
       'YouTube embed: "How to PROPERLY Warm Up Before Weights" by Jeremy Ethier', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id IS NULL AND title = '5-minute Full-body Warm-up')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id IS NULL AND x.title = t.title AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/MncQw-H3MPU')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id IS NULL AND x.title = t.title AND x.presenter = 'MALE');

-- routine: Lower-body Warm-up (male): https://www.youtube.com/watch?v=mDN5DnMkSw4
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/mDN5DnMkSw4', t.instructions,
       'YouTube embed: "Lower Body Warm-Up & Mobility Routine - Buff Dudes" by Buff Dudes', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id IS NULL AND title = 'Lower-body Warm-up')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id IS NULL AND x.title = t.title AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/mDN5DnMkSw4')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id IS NULL AND x.title = t.title AND x.presenter = 'MALE');

-- routine: Upper-body Warm-up (male): https://www.youtube.com/watch?v=JKXRiQI9Qq0
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/JKXRiQI9Qq0', t.instructions,
       'YouTube embed: "Ultimate Warm-Up: "UPPER" Muscle Activator!" by ScottHermanFitness', 'MALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id IS NULL AND title = 'Upper-body Warm-up')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id IS NULL AND x.title = t.title AND x.presenter = 'MALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/JKXRiQI9Qq0')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id IS NULL AND x.title = t.title AND x.presenter = 'MALE');

-- =====================================================================
-- 2) FEMALE trainer versions
-- =====================================================================

-- push-up (female): https://www.youtube.com/watch?v=zjn5i9547yg
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/zjn5i9547yg', t.instructions,
       'YouTube embed: "How To Do A Perfect Push-Up" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'push-up'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/zjn5i9547yg')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- bodyweight-squat (female): https://www.youtube.com/watch?v=DlS-GAF8Edg
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/DlS-GAF8Edg', t.instructions,
       'YouTube embed: "How To Do A Proper Squat (Bodyweight)" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bodyweight-squat'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/DlS-GAF8Edg')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- glute-bridge (female): https://www.youtube.com/watch?v=hDkhKi-5_sQ
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/hDkhKi-5_sQ', t.instructions,
       'YouTube embed: "10 MIN GLUTE BRIDGE BURNOUT - on the floor booty pump!" by MadFit', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'glute-bridge'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/hDkhKi-5_sQ')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- dumbbell-shoulder-press (female): https://www.youtube.com/watch?v=l3_JZHFVv1o
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/l3_JZHFVv1o', t.instructions,
       'YouTube embed: "How to do an Overhead Shoulder Press" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dumbbell-shoulder-press'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/l3_JZHFVv1o')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- lateral-raise (female): https://www.youtube.com/watch?v=-tHzpnOeez4
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/-tHzpnOeez4', t.instructions,
       'YouTube embed: "How To Do Lateral Raises" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'lateral-raise'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/-tHzpnOeez4')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- bench-dip (female): https://www.youtube.com/watch?v=l1itVZTVDDo
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/l1itVZTVDDo', t.instructions,
       'YouTube embed: "How to do a Perfect Tricep Dip with Proper Form" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bench-dip'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/l1itVZTVDDo')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- plank (female): https://www.youtube.com/watch?v=zqgJX0fHCeU
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/zqgJX0fHCeU', t.instructions,
       'YouTube embed: "How to do a Perfect Plank" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'plank'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/zqgJX0fHCeU')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- side-plank (female): https://www.youtube.com/watch?v=uV9WkRBa7kY
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/uV9WkRBa7kY', t.instructions,
       'YouTube embed: "Side Plank - Get Healthy U Workout How-To" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'side-plank'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/uV9WkRBa7kY')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- brisk-walk (female): https://www.youtube.com/watch?v=z8B02s3PVhI
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/z8B02s3PVhI', t.instructions,
       'YouTube embed: "10-Minute Beginner Walking Workout with Chris Freytag" by Get Healthy U - with Chris Freytag', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'brisk-walk'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/z8B02s3PVhI')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- stationary-bike (female): https://www.youtube.com/watch?v=8mhfeAChw8I
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/8mhfeAChw8I', t.instructions,
       'YouTube embed: "20 Minute FREE Beginner Spin Class" by Athlean-XX for Women', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'stationary-bike'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/8mhfeAChw8I')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- cat-cow (female): https://www.youtube.com/watch?v=y39PrKY_4JM
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/y39PrKY_4JM', t.instructions,
       'YouTube embed: "Cat-Cow Yoga Pose - Yoga With Adriene" by Yoga With Adriene', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'cat-cow'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/y39PrKY_4JM')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- childs-pose (female): https://www.youtube.com/watch?v=eqVMAPM00DM
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/eqVMAPM00DM', t.instructions,
       'YouTube embed: "Extended Child''s Pose - Yoga With Adriene" by Yoga With Adriene', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'childs-pose'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/eqVMAPM00DM')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- hamstring-stretch (female): https://www.youtube.com/watch?v=7ZQr_Um3Wlk
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/7ZQr_Um3Wlk', t.instructions,
       'YouTube embed: "Yoga For Tight Hamstrings & Lower Back | Yoga With Adriene" by Yoga With Adriene', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'hamstring-stretch'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/7ZQr_Um3Wlk')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

-- chest-doorway-stretch (female): https://www.youtube.com/watch?v=t8nyuSq0CCY
INSERT INTO exercise_videos (exercise_id, muscle_group_id, title, category, difficulty, provider, embed_url, instructions, license_note, presenter)
SELECT t.exercise_id, t.muscle_group_id, t.title, t.category, t.difficulty, 'YOUTUBE', 'https://www.youtube-nocookie.com/embed/t8nyuSq0CCY', t.instructions,
       'YouTube embed: "BACK, CHEST & SHOULDER STRETCH - 3 mins" by Lilly Sabri', 'FEMALE'
FROM exercise_videos t
WHERE t.id = (SELECT min(id) FROM exercise_videos WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'chest-doorway-stretch'))
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE' AND x.embed_url = 'https://www.youtube-nocookie.com/embed/t8nyuSq0CCY')
  AND NOT EXISTS (SELECT 1 FROM exercise_videos x WHERE x.exercise_id = t.exercise_id AND x.presenter = 'FEMALE');

