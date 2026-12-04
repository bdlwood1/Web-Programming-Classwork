-- LEGO Star Wars Hub: 100 catalog minifigures
-- Source: Rebrickable downloadable catalog (https://rebrickable.com/downloads/).
-- figure_number stores Rebrickable IDs, not BrickLink IDs.
-- Release year is earliest associated set year in supplied catalog.
-- BrickLink and LEGO URLs are searches, not verified item listings.
USE web_programming;
INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, White Robe, Yellow Skin (3626b Head)', 'fig-001419', 1999, 'https://cdn.rebrickable.com/media/sets/fig-001419.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/7110-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-001419');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, Black Robes, Black Eyes', 'fig-003552', 2006, 'https://cdn.rebrickable.com/media/sets/fig-003552.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/6210-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003552');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, Bacta Tank Outfit, Tan Hair', 'fig-003701', 2011, 'https://cdn.rebrickable.com/media/sets/fig-003701.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/7879-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003701');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, Final Duel Outfit, Short Dark Tan Hair', 'fig-002530', 2015, 'https://cdn.rebrickable.com/media/sets/fig-002530.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/75093-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-002530');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, White Robe, Utility Belt, Neck Bracket', 'fig-004418', 2019, 'https://cdn.rebrickable.com/media/sets/fig-004418.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/75229-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004418');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, Orange Rebel Pilot Outfit, Arm Print', 'fig-013748', 2023, 'https://cdn.rebrickable.com/media/sets/fig-013748.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/75355-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-013748');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Luke Skywalker, White Robe (SMART Play)', 'fig-017503', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017503.jpg', 'https://www.bricklink.com/v2/search.page?q=Luke%20Skywalker', 'https://www.lego.com/en-us/search?q=Luke%20Skywalker', 'https://brickset.com/sets/75420-1' FROM characters c
WHERE c.name = 'Luke Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017503');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Vader, Light Gray Skin', 'fig-003517', 1999, 'https://cdn.rebrickable.com/media/sets/fig-003517.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Vader', 'https://www.lego.com/en-us/search?q=Darth%20Vader', 'https://brickset.com/sets/7150-1' FROM characters c
WHERE c.name = 'Darth Vader' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003517');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Vader, Light Bluish Gray Skin, Scarred Right Cheek, Eyebrows', 'fig-000516', 2008, 'https://cdn.rebrickable.com/media/sets/fig-000516.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Vader', 'https://www.lego.com/en-us/search?q=Darth%20Vader', 'https://brickset.com/sets/10188-1' FROM characters c
WHERE c.name = 'Darth Vader' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-000516');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Vader with Medal (Celebration)', 'fig-011203', 2013, 'https://cdn.rebrickable.com/media/sets/fig-011203.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Vader', 'https://www.lego.com/en-us/search?q=Darth%20Vader', 'https://brickset.com/sets/5002198-1' FROM characters c
WHERE c.name = 'Darth Vader' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-011203');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Vader, White Skin, 19888 Cape (Rebels)', 'fig-004230', 2016, 'https://cdn.rebrickable.com/media/sets/fig-004230.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Vader', 'https://www.lego.com/en-us/search?q=Darth%20Vader', 'https://brickset.com/sets/75150-1' FROM characters c
WHERE c.name = 'Darth Vader' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004230');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Vader, White Skin, 50231 Cape, Robe Hem and Stripes on Legs, Plain Arms', 'fig-011126', 2021, 'https://cdn.rebrickable.com/media/sets/fig-011126.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Vader', 'https://www.lego.com/en-us/search?q=Darth%20Vader', 'https://brickset.com/sets/75302-1' FROM characters c
WHERE c.name = 'Darth Vader' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-011126');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Vader (SMART Play)', 'fig-017459', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017459.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Vader', 'https://www.lego.com/en-us/search?q=Darth%20Vader', 'https://brickset.com/sets/75421-1' FROM characters c
WHERE c.name = 'Darth Vader' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017459');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Ahsoka Tano, Padawan, Light Bluish Gray Legs', 'fig-003724', 2008, 'https://cdn.rebrickable.com/media/sets/fig-003724.jpg', 'https://www.bricklink.com/v2/search.page?q=Ahsoka%20Tano', 'https://www.lego.com/en-us/search?q=Ahsoka%20Tano', 'https://brickset.com/sets/7675-1' FROM characters c
WHERE c.name = 'Ahsoka Tano' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003724');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Ahsoka Tano, Adult', 'fig-004204', 2016, 'https://cdn.rebrickable.com/media/sets/fig-004204.jpg', 'https://www.bricklink.com/v2/search.page?q=Ahsoka%20Tano', 'https://www.lego.com/en-us/search?q=Ahsoka%20Tano', 'https://brickset.com/sets/75158-1' FROM characters c
WHERE c.name = 'Ahsoka Tano' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004204');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Ahsoka Tano (Adult)', 'fig-010294', 2020, 'https://cdn.rebrickable.com/media/sets/fig-010294.jpg', 'https://www.bricklink.com/v2/search.page?q=Ahsoka%20Tano', 'https://www.lego.com/en-us/search?q=Ahsoka%20Tano', 'https://brickset.com/sets/75283-1' FROM characters c
WHERE c.name = 'Ahsoka Tano' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-010294');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Ahsoka Tano', 'fig-014293', 2023, 'https://cdn.rebrickable.com/media/sets/fig-014293.jpg', 'https://www.bricklink.com/v2/search.page?q=Ahsoka%20Tano', 'https://www.lego.com/en-us/search?q=Ahsoka%20Tano', 'https://brickset.com/sets/75362-1' FROM characters c
WHERE c.name = 'Ahsoka Tano' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-014293');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Ahsoka Tano, Padawan, Medium Legs', 'fig-015719', 2025, 'https://cdn.rebrickable.com/media/sets/fig-015719.jpg', 'https://www.bricklink.com/v2/search.page?q=Ahsoka%20Tano', 'https://www.lego.com/en-us/search?q=Ahsoka%20Tano', 'https://brickset.com/sets/75401-1' FROM characters c
WHERE c.name = 'Ahsoka Tano' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-015719');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Obi-Wan Kenobi, Old, Yellow Skin, Light Gray Hair', 'fig-003618', 1999, 'https://cdn.rebrickable.com/media/sets/fig-003618.jpg', 'https://www.bricklink.com/v2/search.page?q=Obi-Wan%20Kenobi', 'https://www.lego.com/en-us/search?q=Obi-Wan%20Kenobi', 'https://brickset.com/sets/7110-1' FROM characters c
WHERE c.name = 'Obi-Wan Kenobi' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003618');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Obi-Wan Kenobi, Padawan, Reddish Brown Hood and Cape, Black Eyes', 'fig-003684', 2007, 'https://cdn.rebrickable.com/media/sets/fig-003684.jpg', 'https://www.bricklink.com/v2/search.page?q=Obi-Wan%20Kenobi', 'https://www.lego.com/en-us/search?q=Obi-Wan%20Kenobi', 'https://brickset.com/sets/7665-1' FROM characters c
WHERE c.name = 'Obi-Wan Kenobi' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003684');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Obi-Wan Kenobi, Old, Tan Robes, Hair, White Pupils, Gray Beard, 3626bpr0638', 'fig-003832', 2010, 'https://cdn.rebrickable.com/media/sets/fig-003832.jpg', 'https://www.bricklink.com/v2/search.page?q=Obi-Wan%20Kenobi', 'https://www.lego.com/en-us/search?q=Obi-Wan%20Kenobi', 'https://brickset.com/sets/8092-1' FROM characters c
WHERE c.name = 'Obi-Wan Kenobi' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003832');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Obi-Wan Kenobi, Tan Legs, Mid-Length Parted Hair', 'fig-004006', 2013, 'https://cdn.rebrickable.com/media/sets/fig-004006.jpg', 'https://www.bricklink.com/v2/search.page?q=Obi-Wan%20Kenobi', 'https://www.lego.com/en-us/search?q=Obi-Wan%20Kenobi', 'https://brickset.com/sets/75021-1' FROM characters c
WHERE c.name = 'Obi-Wan Kenobi' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004006');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Obi-Wan Kenobi, Old, Yellow Skin, Light Bluish Gray Hair (3626c Head) (20th Anniversary)', 'fig-002066', 2019, 'https://cdn.rebrickable.com/media/sets/fig-002066.jpg', 'https://www.bricklink.com/v2/search.page?q=Obi-Wan%20Kenobi', 'https://www.lego.com/en-us/search?q=Obi-Wan%20Kenobi', 'https://brickset.com/sets/30624-1' FROM characters c
WHERE c.name = 'Obi-Wan Kenobi' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-002066');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Obi-Wan Kenobi, Old (SMART Play)', 'fig-017509', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017509.jpg', 'https://www.bricklink.com/v2/search.page?q=Obi-Wan%20Kenobi', 'https://www.lego.com/en-us/search?q=Obi-Wan%20Kenobi', 'https://brickset.com/sets/75425-1' FROM characters c
WHERE c.name = 'Obi-Wan Kenobi' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017509');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Anakin Skywalker, Child, Yellow Skin, Brown Helmet', 'fig-003627', 1999, 'https://cdn.rebrickable.com/media/sets/fig-003627.jpg', 'https://www.bricklink.com/v2/search.page?q=Anakin%20Skywalker', 'https://www.lego.com/en-us/search?q=Anakin%20Skywalker', 'https://brickset.com/sets/7141-1' FROM characters c
WHERE c.name = 'Anakin Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003627');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Anakin Skywalker, Light-up Lightsaber [Complete Assembly]', 'fig-007681', 2005, 'https://cdn.rebrickable.com/media/sets/fig-007681.jpg', 'https://www.bricklink.com/v2/search.page?q=Anakin%20Skywalker', 'https://www.lego.com/en-us/search?q=Anakin%20Skywalker', 'https://brickset.com/sets/7257-1' FROM characters c
WHERE c.name = 'Anakin Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-007681');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Anakin Skywalker, Child, Light Bluish Gray Helmet', 'fig-003770', 2011, 'https://cdn.rebrickable.com/media/sets/fig-003770.jpg', 'https://www.bricklink.com/v2/search.page?q=Anakin%20Skywalker', 'https://www.lego.com/en-us/search?q=Anakin%20Skywalker', 'https://brickset.com/sets/7962-1' FROM characters c
WHERE c.name = 'Anakin Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003770');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Anakin Skywalker, Black Robe, Angry Face with Shadowed Eyes and Cape', 'fig-003921', 2012, 'https://cdn.rebrickable.com/media/sets/fig-003921.jpg', 'https://www.bricklink.com/v2/search.page?q=Anakin%20Skywalker', 'https://www.lego.com/en-us/search?q=Anakin%20Skywalker', 'https://brickset.com/sets/9526-1' FROM characters c
WHERE c.name = 'Anakin Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003921');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Anakin Skywalker, Transformation, White Pupils', 'fig-004265', 2017, 'https://cdn.rebrickable.com/media/sets/fig-004265.jpg', 'https://www.bricklink.com/v2/search.page?q=Anakin%20Skywalker', 'https://www.lego.com/en-us/search?q=Anakin%20Skywalker', 'https://brickset.com/sets/75183-1' FROM characters c
WHERE c.name = 'Anakin Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004265');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Anakin Skywalker, Dark Brown Robe', 'fig-015722', 2025, 'https://cdn.rebrickable.com/media/sets/fig-015722.jpg', 'https://www.bricklink.com/v2/search.page?q=Anakin%20Skywalker', 'https://www.lego.com/en-us/search?q=Anakin%20Skywalker', 'https://brickset.com/sets/75401-1' FROM characters c
WHERE c.name = 'Anakin Skywalker' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-015722');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Maul, Black Hood and Cape', 'fig-003516', 1999, 'https://cdn.rebrickable.com/media/sets/fig-003516.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Maul', 'https://www.lego.com/en-us/search?q=Darth%20Maul', 'https://brickset.com/sets/7101-1' FROM characters c
WHERE c.name = 'Darth Maul' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003516');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Maul in Santa Outfit', 'fig-000270', 2012, 'https://cdn.rebrickable.com/media/sets/fig-000270.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Maul', 'https://www.lego.com/en-us/search?q=Darth%20Maul', 'https://brickset.com/sets/9509-1' FROM characters c
WHERE c.name = 'Darth Maul' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-000270');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Maul, Horns, Printed Legs, Cape', 'fig-004137', 2015, 'https://cdn.rebrickable.com/media/sets/fig-004137.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Maul', 'https://www.lego.com/en-us/search?q=Darth%20Maul', 'https://brickset.com/sets/75096-1' FROM characters c
WHERE c.name = 'Darth Maul' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004137');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Maul, Horns, Printed Mechanical Legs, Red Chest', 'fig-011632', 2021, 'https://cdn.rebrickable.com/media/sets/fig-011632.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Maul', 'https://www.lego.com/en-us/search?q=Darth%20Maul', 'https://brickset.com/sets/75310-1' FROM characters c
WHERE c.name = 'Darth Maul' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-011632');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Darth Maul, Pearl Titanium Body', 'fig-016487', 2025, 'https://cdn.rebrickable.com/media/sets/fig-016487.jpg', 'https://www.bricklink.com/v2/search.page?q=Darth%20Maul', 'https://www.lego.com/en-us/search?q=Darth%20Maul', 'https://brickset.com/sets/75411-1' FROM characters c
WHERE c.name = 'Darth Maul' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-016487');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Yoda, Plain Sand Green Head', 'fig-003534', 2002, 'https://cdn.rebrickable.com/media/sets/fig-003534.jpg', 'https://www.bricklink.com/v2/search.page?q=Yoda', 'https://www.lego.com/en-us/search?q=Yoda', 'https://brickset.com/sets/7103-1' FROM characters c
WHERE c.name = 'Yoda' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003534');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Yoda, Olive Green Head, Neck Bracket', 'fig-004021', 2013, 'https://cdn.rebrickable.com/media/sets/fig-004021.jpg', 'https://www.bricklink.com/v2/search.page?q=Yoda', 'https://www.lego.com/en-us/search?q=Yoda', 'https://brickset.com/sets/75017-1' FROM characters c
WHERE c.name = 'Yoda' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004021');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Yoda, Olive Green Head, Belt and Flute', 'fig-004305', 2018, 'https://cdn.rebrickable.com/media/sets/fig-004305.jpg', 'https://www.bricklink.com/v2/search.page?q=Yoda', 'https://www.lego.com/en-us/search?q=Yoda', 'https://brickset.com/sets/75208-1' FROM characters c
WHERE c.name = 'Yoda' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004305');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Yoda, Sand Green Head with Gray Hair, Dark Red Sash (Clone Wars)', 'fig-003765', 2009, 'https://cdn.rebrickable.com/media/sets/fig-003765.jpg', 'https://www.bricklink.com/v2/search.page?q=Yoda', 'https://www.lego.com/en-us/search?q=Yoda', 'https://brickset.com/sets/8018-1' FROM characters c
WHERE c.name = 'Yoda' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003765');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Yoda, Olive Green Head (SMART Play)', 'fig-017491', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017491.jpg', 'https://www.bricklink.com/v2/search.page?q=Yoda', 'https://www.lego.com/en-us/search?q=Yoda', 'https://brickset.com/sets/75422-1' FROM characters c
WHERE c.name = 'Yoda' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017491');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Han Solo, Black Vest, Yellow Skin, Brown Legs', 'fig-003515', 2000, 'https://cdn.rebrickable.com/media/sets/fig-003515.jpg', 'https://www.bricklink.com/v2/search.page?q=Han%20Solo', 'https://www.lego.com/en-us/search?q=Han%20Solo', 'https://brickset.com/sets/3341-1' FROM characters c
WHERE c.name = 'Han Solo' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003515');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Han Solo, White Shirt, Reddish Brown Legs, Single Sided Head', 'fig-003850', 2010, 'https://cdn.rebrickable.com/media/sets/fig-003850.jpg', 'https://www.bricklink.com/v2/search.page?q=Han%20Solo', 'https://www.lego.com/en-us/search?q=Han%20Solo', 'https://brickset.com/sets/8097-1' FROM characters c
WHERE c.name = 'Han Solo' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003850');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Han Solo, White Shirt, Reddish Brown Legs, Dual Sided Head Open Mouth / Closed Eyes', 'fig-004084', 2015, 'https://cdn.rebrickable.com/media/sets/fig-004084.jpg', 'https://www.bricklink.com/v2/search.page?q=Han%20Solo', 'https://www.lego.com/en-us/search?q=Han%20Solo', 'https://brickset.com/sets/75060-1' FROM characters c
WHERE c.name = 'Han Solo' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004084');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Han Solo, White Jacket', 'fig-004303', 2018, 'https://cdn.rebrickable.com/media/sets/fig-004303.jpg', 'https://www.bricklink.com/v2/search.page?q=Han%20Solo', 'https://www.lego.com/en-us/search?q=Han%20Solo', 'https://brickset.com/sets/75209-1' FROM characters c
WHERE c.name = 'Han Solo' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004303');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Han Solo, Black Vest (SMART Play)', 'fig-017502', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017502.jpg', 'https://www.bricklink.com/v2/search.page?q=Han%20Solo', 'https://www.lego.com/en-us/search?q=Han%20Solo', 'https://brickset.com/sets/75426-1' FROM characters c
WHERE c.name = 'Han Solo' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017502');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Princess Leia, White Robe, Yellow Skin (3626b Head)', 'fig-003658', 2000, 'https://cdn.rebrickable.com/media/sets/fig-003658.jpg', 'https://www.bricklink.com/v2/search.page?q=Princess%20Leia', 'https://www.lego.com/en-us/search?q=Princess%20Leia', 'https://brickset.com/sets/7190-1' FROM characters c
WHERE c.name = 'Princess Leia' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003658');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Princess Leia, Hoth Outfit, Tan Jacket, Dark Brown Hair', 'fig-003700', 2011, 'https://cdn.rebrickable.com/media/sets/fig-003700.jpg', 'https://www.bricklink.com/v2/search.page?q=Princess%20Leia', 'https://www.lego.com/en-us/search?q=Princess%20Leia', 'https://brickset.com/sets/7879-1' FROM characters c
WHERE c.name = 'Princess Leia' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003700');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Princess Leia, White Robe, Dark Brown Hair, Decorative Belt, Dual Sided Head Closed Mouth / Smile', 'fig-002522', 2016, 'https://cdn.rebrickable.com/media/sets/fig-002522.jpg', 'https://www.bricklink.com/v2/search.page?q=Princess%20Leia', 'https://www.lego.com/en-us/search?q=Princess%20Leia', 'https://brickset.com/sets/75159-1' FROM characters c
WHERE c.name = 'Princess Leia' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-002522');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Princess Leia, White Robe, Skirt', 'fig-004422', 2019, 'https://cdn.rebrickable.com/media/sets/fig-004422.jpg', 'https://www.bricklink.com/v2/search.page?q=Princess%20Leia', 'https://www.lego.com/en-us/search?q=Princess%20Leia', 'https://brickset.com/sets/75244-1' FROM characters c
WHERE c.name = 'Princess Leia' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004422');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Princess Leia, White Robe (SMART Play)', 'fig-017468', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017468.jpg', 'https://www.bricklink.com/v2/search.page?q=Princess%20Leia', 'https://www.lego.com/en-us/search?q=Princess%20Leia', 'https://brickset.com/sets/75423-1' FROM characters c
WHERE c.name = 'Princess Leia' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017468');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Chewbacca, Brown', 'fig-000997', 2000, 'https://cdn.rebrickable.com/media/sets/fig-000997.jpg', 'https://www.bricklink.com/v2/search.page?q=Chewbacca', 'https://www.lego.com/en-us/search?q=Chewbacca', 'https://brickset.com/sets/3342-1' FROM characters c
WHERE c.name = 'Chewbacca' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-000997');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Chewbacca, Dark Brown, Long Lines on Legs on Inside', 'fig-001714', 2014, 'https://cdn.rebrickable.com/media/sets/fig-001714.jpg', 'https://www.bricklink.com/v2/search.page?q=Chewbacca', 'https://www.lego.com/en-us/search?q=Chewbacca', 'https://brickset.com/sets/75042-1' FROM characters c
WHERE c.name = 'Chewbacca' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-001714');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Chewbacca, Crossed Bandoliers and Goggles', 'fig-004321', 2018, 'https://cdn.rebrickable.com/media/sets/fig-004321.jpg', 'https://www.bricklink.com/v2/search.page?q=Chewbacca', 'https://www.lego.com/en-us/search?q=Chewbacca', 'https://brickset.com/sets/75217-1' FROM characters c
WHERE c.name = 'Chewbacca' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004321');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Chewbacca, Dark Brown, Long Lines on Legs on Outside', 'fig-012375', 2020, 'https://cdn.rebrickable.com/media/sets/fig-012375.jpg', 'https://www.bricklink.com/v2/search.page?q=Chewbacca', 'https://www.lego.com/en-us/search?q=Chewbacca', 'https://brickset.com/sets/9788325332433-1' FROM characters c
WHERE c.name = 'Chewbacca' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-012375');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Chewbacca, Dark Brown (SMART Play)', 'fig-017500', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017500.jpg', 'https://www.bricklink.com/v2/search.page?q=Chewbacca', 'https://www.lego.com/en-us/search?q=Chewbacca', 'https://brickset.com/sets/75426-1' FROM characters c
WHERE c.name = 'Chewbacca' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017500');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Boba Fett, Helmet and Jetpack, Light Gray Armor, Plain Legs', 'fig-000238', 2000, 'https://cdn.rebrickable.com/media/sets/fig-000238.jpg', 'https://www.bricklink.com/v2/search.page?q=Boba%20Fett', 'https://www.lego.com/en-us/search?q=Boba%20Fett', 'https://brickset.com/sets/3341-1' FROM characters c
WHERE c.name = 'Boba Fett' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-000238');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Boba Fett, White Armor, Plain Black Head', 'fig-000316', 2010, 'https://cdn.rebrickable.com/media/sets/fig-000316.jpg', 'https://www.bricklink.com/v2/search.page?q=Boba%20Fett', 'https://www.lego.com/en-us/search?q=Boba%20Fett', 'https://brickset.com/sets/2853835-1' FROM characters c
WHERE c.name = 'Boba Fett' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-000316');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Boba Fett, White Armor, Printed Head', 'fig-001550', 2015, 'https://cdn.rebrickable.com/media/sets/fig-001550.jpg', 'https://www.bricklink.com/v2/search.page?q=Boba%20Fett', 'https://www.lego.com/en-us/search?q=Boba%20Fett', 'https://brickset.com/sets/5004853-1' FROM characters c
WHERE c.name = 'Boba Fett' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-001550');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Boba Fett, Pearl Dark Gray Outfit, Rangefinder', 'fig-011633', 2021, 'https://cdn.rebrickable.com/media/sets/fig-011633.jpg', 'https://www.bricklink.com/v2/search.page?q=Boba%20Fett', 'https://www.lego.com/en-us/search?q=Boba%20Fett', 'https://brickset.com/sets/75312-1' FROM characters c
WHERE c.name = 'Boba Fett' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-011633');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Boba Fett, Helmet, Jetpack, Cape', 'fig-018183', 2026, 'https://cdn.rebrickable.com/media/sets/fig-018183.jpg', 'https://www.bricklink.com/v2/search.page?q=Boba%20Fett', 'https://www.lego.com/en-us/search?q=Boba%20Fett', 'https://brickset.com/sets/75457-1' FROM characters c
WHERE c.name = 'Boba Fett' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-018183');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Captain Rex, Visor', 'fig-003739', 2008, 'https://cdn.rebrickable.com/media/sets/fig-003739.jpg', 'https://www.bricklink.com/v2/search.page?q=Captain%20Rex', 'https://www.lego.com/en-us/search?q=Captain%20Rex', 'https://brickset.com/sets/7675-1' FROM characters c
WHERE c.name = 'Captain Rex' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003739');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Captain Rex, Helmet Rangefinder', 'fig-003708', 2011, 'https://cdn.rebrickable.com/media/sets/fig-003708.jpg', 'https://www.bricklink.com/v2/search.page?q=Captain%20Rex', 'https://www.lego.com/en-us/search?q=Captain%20Rex', 'https://brickset.com/sets/7869-1' FROM characters c
WHERE c.name = 'Captain Rex' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003708');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Captain Rex, Cloth Pauldron and Kama', 'fig-003987', 2013, 'https://cdn.rebrickable.com/media/sets/fig-003987.jpg', 'https://www.bricklink.com/v2/search.page?q=Captain%20Rex', 'https://www.lego.com/en-us/search?q=Captain%20Rex', 'https://brickset.com/sets/75012-1' FROM characters c
WHERE c.name = 'Captain Rex' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003987');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Captain Rex, Old', 'fig-004206', 2016, 'https://cdn.rebrickable.com/media/sets/fig-004206.jpg', 'https://www.bricklink.com/v2/search.page?q=Captain%20Rex', 'https://www.lego.com/en-us/search?q=Captain%20Rex', 'https://brickset.com/sets/75157-1' FROM characters c
WHERE c.name = 'Captain Rex' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004206');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Captain Rex', 'fig-014392', 2023, 'https://cdn.rebrickable.com/media/sets/fig-014392.jpg', 'https://www.bricklink.com/v2/search.page?q=Captain%20Rex', 'https://www.lego.com/en-us/search?q=Captain%20Rex', 'https://brickset.com/sets/75367-1' FROM characters c
WHERE c.name = 'Captain Rex' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-014392');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Clone Commander Cody, Pauldron and Kama', 'fig-003737', 2008, 'https://cdn.rebrickable.com/media/sets/fig-003737.jpg', 'https://www.bricklink.com/v2/search.page?q=Commander%20Cody', 'https://www.lego.com/en-us/search?q=Commander%20Cody', 'https://brickset.com/sets/7676-1' FROM characters c
WHERE c.name = 'Commander Cody' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003737');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Clone Commander Cody', 'fig-003777', 2011, 'https://cdn.rebrickable.com/media/sets/fig-003777.jpg', 'https://www.bricklink.com/v2/search.page?q=Commander%20Cody', 'https://www.lego.com/en-us/search?q=Commander%20Cody', 'https://brickset.com/sets/7959-1' FROM characters c
WHERE c.name = 'Commander Cody' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003777');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Clone Commander Cody, Orange Visor', 'fig-012941', 2022, 'https://cdn.rebrickable.com/media/sets/fig-012941.jpg', 'https://www.bricklink.com/v2/search.page?q=Commander%20Cody', 'https://www.lego.com/en-us/search?q=Commander%20Cody', 'https://brickset.com/sets/75337-1' FROM characters c
WHERE c.name = 'Commander Cody' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-012941');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'General Grievous, Plain, Cape', 'fig-003650', 2005, 'https://cdn.rebrickable.com/media/sets/fig-003650.jpg', 'https://www.bricklink.com/v2/search.page?q=General%20Grievous', 'https://www.lego.com/en-us/search?q=General%20Grievous', 'https://brickset.com/sets/7255-1' FROM characters c
WHERE c.name = 'General Grievous' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003650');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'General Grievous, Plain', 'fig-003669', 2007, 'https://cdn.rebrickable.com/media/sets/fig-003669.jpg', 'https://www.bricklink.com/v2/search.page?q=General%20Grievous', 'https://www.lego.com/en-us/search?q=General%20Grievous', 'https://brickset.com/sets/7656-1' FROM characters c
WHERE c.name = 'General Grievous' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003669');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'General Grievous, Printed, Tan', 'fig-003855', 2010, 'https://cdn.rebrickable.com/media/sets/fig-003855.jpg', 'https://www.bricklink.com/v2/search.page?q=General%20Grievous', 'https://www.lego.com/en-us/search?q=General%20Grievous', 'https://brickset.com/sets/8095-1' FROM characters c
WHERE c.name = 'General Grievous' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003855');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'General Grievous, Printed, White', 'fig-004027', 2014, 'https://cdn.rebrickable.com/media/sets/fig-004027.jpg', 'https://www.bricklink.com/v2/search.page?q=General%20Grievous', 'https://www.lego.com/en-us/search?q=General%20Grievous', 'https://brickset.com/sets/75040-1' FROM characters c
WHERE c.name = 'General Grievous' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004027');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Count Dooku, Yellow Skin', 'fig-003621', 2002, 'https://cdn.rebrickable.com/media/sets/fig-003621.jpg', 'https://www.bricklink.com/v2/search.page?q=Count%20Dooku', 'https://www.lego.com/en-us/search?q=Count%20Dooku', 'https://brickset.com/sets/7103-1' FROM characters c
WHERE c.name = 'Count Dooku' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003621');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Count Dooku, Light Bluish Gray Hair', 'fig-002047', 2009, 'https://cdn.rebrickable.com/media/sets/fig-002047.jpg', 'https://www.bricklink.com/v2/search.page?q=Count%20Dooku', 'https://www.lego.com/en-us/search?q=Count%20Dooku', 'https://brickset.com/sets/7752-1' FROM characters c
WHERE c.name = 'Count Dooku' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-002047');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Count Dooku, White Hair', 'fig-004023', 2013, 'https://cdn.rebrickable.com/media/sets/fig-004023.jpg', 'https://www.bricklink.com/v2/search.page?q=Count%20Dooku', 'https://www.lego.com/en-us/search?q=Count%20Dooku', 'https://brickset.com/sets/75017-1' FROM characters c
WHERE c.name = 'Count Dooku' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004023');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Emperor Palpatine, Yellow Skin', 'fig-003518', 2000, 'https://cdn.rebrickable.com/media/sets/fig-003518.jpg', 'https://www.bricklink.com/v2/search.page?q=Emperor%20Palpatine', 'https://www.lego.com/en-us/search?q=Emperor%20Palpatine', 'https://brickset.com/sets/3340-1' FROM characters c
WHERE c.name = 'Emperor Palpatine' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003518');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Chancellor Palpatine, Red Outfit (Clone Wars)', 'fig-003811', 2009, 'https://cdn.rebrickable.com/media/sets/fig-003811.jpg', 'https://www.bricklink.com/v2/search.page?q=Emperor%20Palpatine', 'https://www.lego.com/en-us/search?q=Emperor%20Palpatine', 'https://brickset.com/sets/8039-1' FROM characters c
WHERE c.name = 'Emperor Palpatine' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003811');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Emperor Palpatine, Tan Skin (50231 Cape)', 'fig-002684', 2015, 'https://cdn.rebrickable.com/media/sets/fig-002684.jpg', 'https://www.bricklink.com/v2/search.page?q=Emperor%20Palpatine', 'https://www.lego.com/en-us/search?q=Emperor%20Palpatine', 'https://brickset.com/sets/75093-1' FROM characters c
WHERE c.name = 'Emperor Palpatine' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-002684');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Emperor Palpatine, Tan Head, Cape', 'fig-013742', 2023, 'https://cdn.rebrickable.com/media/sets/fig-013742.jpg', 'https://www.bricklink.com/v2/search.page?q=Emperor%20Palpatine', 'https://www.lego.com/en-us/search?q=Emperor%20Palpatine', 'https://brickset.com/sets/75352-1' FROM characters c
WHERE c.name = 'Emperor Palpatine' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-013742');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Emperor Palpatine (SMART Play)', 'fig-017461', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017461.jpg', 'https://www.bricklink.com/v2/search.page?q=Emperor%20Palpatine', 'https://www.lego.com/en-us/search?q=Emperor%20Palpatine', 'https://brickset.com/sets/75427-1' FROM characters c
WHERE c.name = 'Emperor Palpatine' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017461');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'The Mandalorian / Din Djarin', 'fig-004464', 2019, 'https://cdn.rebrickable.com/media/sets/fig-004464.jpg', 'https://www.bricklink.com/v2/search.page?q=Din%20Djarin', 'https://www.lego.com/en-us/search?q=Din%20Djarin', 'https://brickset.com/sets/75254-1' FROM characters c
WHERE c.name = 'Din Djarin' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004464');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'The Mandalorian / Din Djarin, Dark Brown Outfit with Red Scarf', 'fig-011727', 2021, 'https://cdn.rebrickable.com/media/sets/fig-011727.jpg', 'https://www.bricklink.com/v2/search.page?q=Din%20Djarin', 'https://www.lego.com/en-us/search?q=Din%20Djarin', 'https://brickset.com/sets/75307-1' FROM characters c
WHERE c.name = 'Din Djarin' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-011727');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'The Mandalorian / Din Djarin, Dark Brown Outfit, 87610pr0417 Helmet', 'fig-013735', 2023, 'https://cdn.rebrickable.com/media/sets/fig-013735.jpg', 'https://www.bricklink.com/v2/search.page?q=Din%20Djarin', 'https://www.lego.com/en-us/search?q=Din%20Djarin', 'https://brickset.com/sets/75348-1' FROM characters c
WHERE c.name = 'Din Djarin' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-013735');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'The Mandalorian / Din Djarin, Dark Brown Outfit with Jet Pack', 'fig-017568', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017568.jpg', 'https://www.bricklink.com/v2/search.page?q=Din%20Djarin', 'https://www.lego.com/en-us/search?q=Din%20Djarin', 'https://brickset.com/sets/75444-1' FROM characters c
WHERE c.name = 'Din Djarin' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017568');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Din Djarin, Christmas Sweater', 'fig-018128', 2026, 'https://cdn.rebrickable.com/media/sets/fig-018128.jpg', 'https://www.bricklink.com/v2/search.page?q=Din%20Djarin', 'https://www.lego.com/en-us/search?q=Din%20Djarin', 'https://brickset.com/sets/75456-1' FROM characters c
WHERE c.name = 'Din Djarin' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-018128');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Grogu / The Child (Baby Yoda), 25128 Body', 'fig-010525', 2020, 'https://cdn.rebrickable.com/media/sets/fig-010525.jpg', 'https://www.bricklink.com/v2/search.page?q=Grogu', 'https://www.lego.com/en-us/search?q=Grogu', 'https://brickset.com/sets/75292-1' FROM characters c
WHERE c.name = 'Grogu' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-010525');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Grogu / The Child (Baby Yoda) in Christmas Outfit', 'fig-011726', 2021, 'https://cdn.rebrickable.com/media/sets/fig-011726.jpg', 'https://www.bricklink.com/v2/search.page?q=Grogu', 'https://www.lego.com/en-us/search?q=Grogu', 'https://brickset.com/sets/75307-1' FROM characters c
WHERE c.name = 'Grogu' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-011726');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Grogu, 7789 Body, Mandalorian Apprentice', 'fig-017552', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017552.jpg', 'https://www.bricklink.com/v2/search.page?q=Grogu', 'https://www.lego.com/en-us/search?q=Grogu', 'https://brickset.com/sets/75445-1' FROM characters c
WHERE c.name = 'Grogu' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017552');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Grogu, 7789 Body', 'fig-017554', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017554.jpg', 'https://www.bricklink.com/v2/search.page?q=Grogu', 'https://www.lego.com/en-us/search?q=Grogu', 'https://brickset.com/sets/75442-1' FROM characters c
WHERE c.name = 'Grogu' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017554');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Grogu, 7789 Body, Christmas Sweater', 'fig-018125', 2026, 'https://cdn.rebrickable.com/media/sets/fig-018125.jpg', 'https://www.bricklink.com/v2/search.page?q=Grogu', 'https://www.lego.com/en-us/search?q=Grogu', 'https://brickset.com/sets/75456-1' FROM characters c
WHERE c.name = 'Grogu' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-018125');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Astromech Droid, R2-D2, White Dome, 30361a Body', 'fig-003508', 1999, 'https://cdn.rebrickable.com/media/sets/fig-003508.jpg', 'https://www.bricklink.com/v2/search.page?q=R2-D2', 'https://www.lego.com/en-us/search?q=R2-D2', 'https://brickset.com/sets/7140-1' FROM characters c
WHERE c.name = 'R2-D2' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003508');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Astromech Droid, R2-D2, Pearl Light Gray Dome', 'fig-003822', 2009, 'https://cdn.rebrickable.com/media/sets/fig-003822.jpg', 'https://www.bricklink.com/v2/search.page?q=R2-D2', 'https://www.lego.com/en-us/search?q=R2-D2', 'https://brickset.com/sets/8037-1' FROM characters c
WHERE c.name = 'R2-D2' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003822');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Astromech Droid, R2-D2, Flat Silver Dome, Dark Blue Print with Lavender Dots', 'fig-010443', 2015, 'https://cdn.rebrickable.com/media/sets/fig-010443.jpg', 'https://www.bricklink.com/v2/search.page?q=R2-D2', 'https://www.lego.com/en-us/search?q=R2-D2', 'https://brickset.com/sets/75092-1' FROM characters c
WHERE c.name = 'R2-D2' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-010443');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Astromech Droid, R2-D2, Flat Silver Dome, Mud Stains, Dual Sided Printed Body', 'fig-012565', 2022, 'https://cdn.rebrickable.com/media/sets/fig-012565.jpg', 'https://www.bricklink.com/v2/search.page?q=R2-D2', 'https://www.lego.com/en-us/search?q=R2-D2', 'https://brickset.com/sets/75330-1' FROM characters c
WHERE c.name = 'R2-D2' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-012565');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'Astromech Droid, R2-D2, Flat Silver Dome, Mud Stains', 'fig-017489', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017489.jpg', 'https://www.bricklink.com/v2/search.page?q=R2-D2', 'https://www.lego.com/en-us/search?q=R2-D2', 'https://brickset.com/sets/75422-1' FROM characters c
WHERE c.name = 'R2-D2' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017489');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'C-3PO, Pearl Light Gold', 'fig-003509', 2000, 'https://cdn.rebrickable.com/media/sets/fig-003509.jpg', 'https://www.bricklink.com/v2/search.page?q=C-3PO', 'https://www.lego.com/en-us/search?q=C-3PO', 'https://brickset.com/sets/7190-1' FROM characters c
WHERE c.name = 'C-3PO' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-003509');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'C-3PO, Pearl Gold, Colorful Wires, Plain Legs', 'fig-001408', 2012, 'https://cdn.rebrickable.com/media/sets/fig-001408.jpg', 'https://www.bricklink.com/v2/search.page?q=C-3PO', 'https://www.lego.com/en-us/search?q=C-3PO', 'https://brickset.com/sets/9490-1' FROM characters c
WHERE c.name = 'C-3PO' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-001408');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'C-3PO, Santa Jacket and White Beard', 'fig-004737', 2015, 'https://cdn.rebrickable.com/media/sets/fig-004737.jpg', 'https://www.bricklink.com/v2/search.page?q=C-3PO', 'https://www.lego.com/en-us/search?q=C-3PO', 'https://brickset.com/sets/75097-1' FROM characters c
WHERE c.name = 'C-3PO' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-004737');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'C-3PO, Dual Molded Leg', 'fig-012591', 2022, 'https://cdn.rebrickable.com/media/sets/fig-012591.jpg', 'https://www.bricklink.com/v2/search.page?q=C-3PO', 'https://www.lego.com/en-us/search?q=C-3PO', 'https://brickset.com/sets/75341-1' FROM characters c
WHERE c.name = 'C-3PO' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-012591');

INSERT INTO minifigures (character_id, name, figure_number, release_year, image_url, bricklink_url, lego_url, brickset_url)
SELECT c.id, 'C-3PO (SMART Play)', 'fig-017498', 2026, 'https://cdn.rebrickable.com/media/sets/fig-017498.jpg', 'https://www.bricklink.com/v2/search.page?q=C-3PO', 'https://www.lego.com/en-us/search?q=C-3PO', 'https://brickset.com/sets/75426-1' FROM characters c
WHERE c.name = 'C-3PO' AND NOT EXISTS (SELECT 1 FROM minifigures f WHERE f.figure_number = 'fig-017498');

COMMIT;
SELECT COUNT(*) AS total_minifigures FROM minifigures;
SELECT c.name, COUNT(*) AS variants FROM minifigures f JOIN characters c ON c.id = f.character_id GROUP BY c.id, c.name ORDER BY c.name;