-- =====================================================================
-- V13: YouTube links for the exercise video library (V12 entries).
-- Every video ID was checked against YouTube's oEmbed endpoint (public + embeddable).
-- Played through youtube-nocookie.com embeds; content stays on YouTube and belongs to its creators.
-- Only fills rows that have no link yet, so links an admin already set are kept.
-- =====================================================================

-- push-up: https://www.youtube.com/watch?v=IODxDxX7oi4
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/IODxDxX7oi4',
    thumbnail_url = 'https://i.ytimg.com/vi/IODxDxX7oi4/hqdefault.jpg',
    license_note = 'YouTube embed: "The Perfect Push Up | Do it right!" by Calisthenicmovement', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'push-up') AND embed_url IS NULL;

-- incline-push-up: https://www.youtube.com/watch?v=cfns5VDVVvk
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/cfns5VDVVvk',
    thumbnail_url = 'https://i.ytimg.com/vi/cfns5VDVVvk/hqdefault.jpg',
    license_note = 'YouTube embed: "How To Do An Incline Push Up" by Train With Adby - Personal Training Gym', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'incline-push-up') AND embed_url IS NULL;

-- machine-chest-press: https://www.youtube.com/watch?v=P8Hx90LdGH4
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/P8Hx90LdGH4',
    thumbnail_url = 'https://i.ytimg.com/vi/P8Hx90LdGH4/hqdefault.jpg',
    license_note = 'YouTube embed: "How to Use the Chest Press Machine (Proper Form)" by Colossus Fitness', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'machine-chest-press') AND embed_url IS NULL;

-- dumbbell-row: https://www.youtube.com/watch?v=gfUg6qWohTk
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/gfUg6qWohTk',
    thumbnail_url = 'https://i.ytimg.com/vi/gfUg6qWohTk/hqdefault.jpg',
    license_note = 'YouTube embed: "STOP F*cking Up Dumbbell Rows (PROPER FORM!)" by ATHLEAN-X™', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dumbbell-row') AND embed_url IS NULL;

-- lat-pulldown: https://www.youtube.com/watch?v=SALxEARiMkw
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/SALxEARiMkw',
    thumbnail_url = 'https://i.ytimg.com/vi/SALxEARiMkw/hqdefault.jpg',
    license_note = 'YouTube embed: "How to do Lat Pulldowns (AVOID MISTAKES!)" by ATHLEAN-X™', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'lat-pulldown') AND embed_url IS NULL;

-- band-row: https://www.youtube.com/watch?v=LSkyinhmA8k
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/LSkyinhmA8k',
    thumbnail_url = 'https://i.ytimg.com/vi/LSkyinhmA8k/hqdefault.jpg',
    license_note = 'YouTube embed: "How To Do A Resistance Band Row" by Get Healthy U - with Chris Freytag', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'band-row') AND embed_url IS NULL;

-- bodyweight-squat: https://www.youtube.com/watch?v=Ul2idJKmpAc
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/Ul2idJKmpAc',
    thumbnail_url = 'https://i.ytimg.com/vi/Ul2idJKmpAc/hqdefault.jpg',
    license_note = 'YouTube embed: "Bodyweight Squats | How To | Proper Form & Technique" by FITTR', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bodyweight-squat') AND embed_url IS NULL;

-- glute-bridge: https://www.youtube.com/watch?v=wPM8icPu6H8
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/wPM8icPu6H8',
    thumbnail_url = 'https://i.ytimg.com/vi/wPM8icPu6H8/hqdefault.jpg',
    license_note = 'YouTube embed: "How To Do A Glute Bridge | The Right Way | Well+Good" by Well+Good', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'glute-bridge') AND embed_url IS NULL;

-- reverse-lunge: https://www.youtube.com/watch?v=Ry-wqegeKlE
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/Ry-wqegeKlE',
    thumbnail_url = 'https://i.ytimg.com/vi/Ry-wqegeKlE/hqdefault.jpg',
    license_note = 'YouTube embed: "How To Perform The Reverse Lunge" by Dr. Carl Baird', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'reverse-lunge') AND embed_url IS NULL;

-- goblet-squat: https://www.youtube.com/watch?v=Mu7aVOjEBdA
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/Mu7aVOjEBdA',
    thumbnail_url = 'https://i.ytimg.com/vi/Mu7aVOjEBdA/hqdefault.jpg',
    license_note = 'YouTube embed: "How To: Goblet Squats" by Mobility Doc', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'goblet-squat') AND embed_url IS NULL;

-- leg-press: https://www.youtube.com/watch?v=FNTd_mxtWmo
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/FNTd_mxtWmo',
    thumbnail_url = 'https://i.ytimg.com/vi/FNTd_mxtWmo/hqdefault.jpg',
    license_note = 'YouTube embed: "Proper Leg Press Form • Weight Lifting Exercises for Osteoporosis" by Margaret Martin, Physical Therapist', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'leg-press') AND embed_url IS NULL;

-- dumbbell-shoulder-press: https://www.youtube.com/watch?v=rO_iEImwHyo
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/rO_iEImwHyo',
    thumbnail_url = 'https://i.ytimg.com/vi/rO_iEImwHyo/hqdefault.jpg',
    license_note = 'YouTube embed: "How to do the SEATED DUMBBELL SHOULDER PRESS! | 2 Minute Tutorial" by Max Euceda', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dumbbell-shoulder-press') AND embed_url IS NULL;

-- dumbbell-curl: https://www.youtube.com/watch?v=XE_pHwbst04
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/XE_pHwbst04',
    thumbnail_url = 'https://i.ytimg.com/vi/XE_pHwbst04/hqdefault.jpg',
    license_note = 'YouTube embed: "Bicep Curls — (DUMBBELL FORM & TECHNIQUE)" by Fit Father Project - Fitness For Busy Fathers', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dumbbell-curl') AND embed_url IS NULL;

-- hammer-curl: https://www.youtube.com/watch?v=8XLxfXROrTo
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/8XLxfXROrTo',
    thumbnail_url = 'https://i.ytimg.com/vi/8XLxfXROrTo/hqdefault.jpg',
    license_note = 'YouTube embed: "HOW TO: Dumbbell Hammer Curl (BICEPS PEAK BUILDER!) || PERFECT FORM" by ScottHermanFitness', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'hammer-curl') AND embed_url IS NULL;

-- bench-dip: https://www.youtube.com/watch?v=jdFzYGmvDyg
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/jdFzYGmvDyg',
    thumbnail_url = 'https://i.ytimg.com/vi/jdFzYGmvDyg/hqdefault.jpg',
    license_note = 'YouTube embed: "Stop Doing Bench Dips Like This!" by ATHLEAN-X™', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bench-dip') AND embed_url IS NULL;

-- plank: https://www.youtube.com/watch?v=6LqqeBtFn9M
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/6LqqeBtFn9M',
    thumbnail_url = 'https://i.ytimg.com/vi/6LqqeBtFn9M/hqdefault.jpg',
    license_note = 'YouTube embed: "How to do the perfect PLANK: technique and common mistakes" by Get Exercise Confident', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'plank') AND embed_url IS NULL;

-- dead-bug: https://www.youtube.com/watch?v=GbSC02oU3To
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/GbSC02oU3To',
    thumbnail_url = 'https://i.ytimg.com/vi/GbSC02oU3To/hqdefault.jpg',
    license_note = 'YouTube embed: "How to Do a Dead Bug: A Guide from Physical Therapists" by Hinge Health', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dead-bug') AND embed_url IS NULL;

-- bird-dog: https://www.youtube.com/watch?v=QABW99qPiNM
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/QABW99qPiNM',
    thumbnail_url = 'https://i.ytimg.com/vi/QABW99qPiNM/hqdefault.jpg',
    license_note = 'YouTube embed: "Bird Dog Exercise | Improve Your Core and Balance" by Muscle & Motion', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'bird-dog') AND embed_url IS NULL;

-- side-plank: https://www.youtube.com/watch?v=iNbH7_edNI8
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/iNbH7_edNI8',
    thumbnail_url = 'https://i.ytimg.com/vi/iNbH7_edNI8/hqdefault.jpg',
    license_note = 'YouTube embed: "Side Plank Tutorial - Proper Form and Technique" by Runna', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'side-plank') AND embed_url IS NULL;

-- brisk-walk: https://www.youtube.com/watch?v=tVpUCkMLgms
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/tVpUCkMLgms',
    thumbnail_url = 'https://i.ytimg.com/vi/tVpUCkMLgms/hqdefault.jpg',
    license_note = 'YouTube embed: "10 Minute BRISK WALK | At Home Workouts" by Walk at Home', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'brisk-walk') AND embed_url IS NULL;

-- jumping-jacks: https://www.youtube.com/watch?v=lWMw6uppiFc
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/lWMw6uppiFc',
    thumbnail_url = 'https://i.ytimg.com/vi/lWMw6uppiFc/hqdefault.jpg',
    license_note = 'YouTube embed: "Beginner Jumping Jacks #shorts" by WeShape', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'jumping-jacks') AND embed_url IS NULL;

-- march-in-place: https://www.youtube.com/watch?v=4oocsgoTJY0
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/4oocsgoTJY0',
    thumbnail_url = 'https://i.ytimg.com/vi/4oocsgoTJY0/hqdefault.jpg',
    license_note = 'YouTube embed: "How to Do: March In Place" by Global Fitness Club', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'march-in-place') AND embed_url IS NULL;

-- stationary-bike: https://www.youtube.com/watch?v=csNeUKYBW0E
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/csNeUKYBW0E',
    thumbnail_url = 'https://i.ytimg.com/vi/csNeUKYBW0E/hqdefault.jpg',
    license_note = 'YouTube embed: "How to Set up your Spinning® Bike | Quick, Easy & Proper Indoor Cycling Bike Setup & Basic Bike Fit" by Studio SWEAT', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'stationary-bike') AND embed_url IS NULL;

-- cat-cow: https://www.youtube.com/watch?v=PGDnZ-sCC_o
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/PGDnZ-sCC_o',
    thumbnail_url = 'https://i.ytimg.com/vi/PGDnZ-sCC_o/hqdefault.jpg',
    license_note = 'YouTube embed: "Do This 1 Stretch Daily to Improve Back Mobility (Cat Cow Explained)" by Doctor O''Donovan', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'cat-cow') AND embed_url IS NULL;

-- childs-pose: https://www.youtube.com/watch?v=kH12QrSGedM
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/kH12QrSGedM',
    thumbnail_url = 'https://i.ytimg.com/vi/kH12QrSGedM/hqdefault.jpg',
    license_note = 'YouTube embed: "Child Pose" by Baptist Health', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'childs-pose') AND embed_url IS NULL;

-- hamstring-stretch: https://www.youtube.com/watch?v=T_l0AyZywjU
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/T_l0AyZywjU',
    thumbnail_url = 'https://i.ytimg.com/vi/T_l0AyZywjU/hqdefault.jpg',
    license_note = 'YouTube embed: "How to do a hamstring stretch | Bupa Health" by Bupa Health', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'hamstring-stretch') AND embed_url IS NULL;

-- hip-flexor-stretch: https://www.youtube.com/watch?v=34SlL-PPCWQ
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/34SlL-PPCWQ',
    thumbnail_url = 'https://i.ytimg.com/vi/34SlL-PPCWQ/hqdefault.jpg',
    license_note = 'YouTube embed: "Kneeling Hip Flexor Stretch" by MGHOrthopaedics', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'hip-flexor-stretch') AND embed_url IS NULL;

-- chest-doorway-stretch: https://www.youtube.com/watch?v=CEQMx4zFwYs
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/CEQMx4zFwYs',
    thumbnail_url = 'https://i.ytimg.com/vi/CEQMx4zFwYs/hqdefault.jpg',
    license_note = 'YouTube embed: "Doorway Pec Stretch" by MidwestOrtho', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'chest-doorway-stretch') AND embed_url IS NULL;

-- T:5-minute Full-body Warm-up: https://www.youtube.com/watch?v=f3zOrYCwquE
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/f3zOrYCwquE',
    thumbnail_url = 'https://i.ytimg.com/vi/f3zOrYCwquE/hqdefault.jpg',
    license_note = 'YouTube embed: "5 MIN WARM UP FOR AT HOME WORKOUTS (Full Body)" by MadFit', updated_at = now()
WHERE exercise_id IS NULL AND title = '5-minute Full-body Warm-up' AND embed_url IS NULL;

-- T:Lower-body Warm-up: https://www.youtube.com/watch?v=DgjiFOKWsfg
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/DgjiFOKWsfg',
    thumbnail_url = 'https://i.ytimg.com/vi/DgjiFOKWsfg/hqdefault.jpg',
    license_note = 'YouTube embed: "LEG DAY WARM UP ROUTINE (dynamic stretching, hip openers, & glute activation)" by MadFit', updated_at = now()
WHERE exercise_id IS NULL AND title = 'Lower-body Warm-up' AND embed_url IS NULL;

-- T:Upper-body Warm-up: https://www.youtube.com/watch?v=mf6CZ5_7dfc
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/mf6CZ5_7dfc',
    thumbnail_url = 'https://i.ytimg.com/vi/mf6CZ5_7dfc/hqdefault.jpg',
    license_note = 'YouTube embed: "5 MIN UPPER BODY WARM UP ROUTINE - total upper body warm up" by MadFit', updated_at = now()
WHERE exercise_id IS NULL AND title = 'Upper-body Warm-up' AND embed_url IS NULL;

-- dumbbell-bench-press: https://www.youtube.com/watch?v=QsYre__-aro
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/QsYre__-aro',
    thumbnail_url = 'https://i.ytimg.com/vi/QsYre__-aro/hqdefault.jpg',
    license_note = 'YouTube embed: "STOP Doing Dumbbell Press Like This (5 Mistakes Slowing Your Chest Gains)" by Jeremy Ethier', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'dumbbell-bench-press') AND embed_url IS NULL;

-- lateral-raise: https://www.youtube.com/watch?v=pgrWjBfaFe8
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/pgrWjBfaFe8',
    thumbnail_url = 'https://i.ytimg.com/vi/pgrWjBfaFe8/hqdefault.jpg',
    license_note = 'YouTube embed: "How to PROPERLY Dumbbell Lateral Raise For Bigger Shoulders (FIX THIS!)" by Colossus Fitness', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'lateral-raise') AND embed_url IS NULL;

-- cable-pushdown: https://www.youtube.com/watch?v=-zLyUAo1gMw
UPDATE exercise_videos SET embed_url = 'https://www.youtube-nocookie.com/embed/-zLyUAo1gMw',
    thumbnail_url = 'https://i.ytimg.com/vi/-zLyUAo1gMw/hqdefault.jpg',
    license_note = 'YouTube embed: "How to do the CABLE TRICEP PUSHDOWN! | 2 Minute Tutorial" by Max Euceda', updated_at = now()
WHERE exercise_id = (SELECT id FROM exercises WHERE slug = 'cable-pushdown') AND embed_url IS NULL;
