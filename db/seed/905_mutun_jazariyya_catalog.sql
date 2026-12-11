-- مولَّد بـ scripts/gen_mutun.py من data/mutun/905_jazariyya_catalog.json — لا يُحرَّر يدويًا
-- فهرس شروح الجزرية في خزانة المعارف (نصوصها تُدخل تباعًا)
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'المقدمة فيما على قارئ القرآن أن يعلمه (المقدمة الجزرية)', 'الجزرية', NULL, NULL, 'matn', NULL, NULL, false, NULL, NULL, NULL WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'الجزرية');
UPDATE sources SET science = NULL WHERE short_title = 'الجزرية' AND science IS NULL;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'الطرازات المعلمة في شرح المقدمة', 'الطرازات المعلمة', 'عبد الدائم الأزهري', 870, 'sharh', NULL, (SELECT id FROM sources WHERE short_title = 'الجزرية'), false, '1300207', NULL, 'في خزانة المعارف 1300207 (320 ص، من صورة). النص لم يُدخل بعد.' WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'الطرازات المعلمة');
UPDATE sources SET science = NULL, parent_source_id = (SELECT id FROM sources WHERE short_title = 'الجزرية') WHERE short_title = 'الطرازات المعلمة' AND science IS NULL;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'الحواشي الأزهرية في حل ألفاظ المقدمة الجزرية', 'الحواشي الأزهرية', 'خالد بن عبد الله الأزهري', 905, 'sharh', NULL, (SELECT id FROM sources WHERE short_title = 'الجزرية'), false, '1300171', NULL, 'في خزانة المعارف 1300171 (134 ص، نص ضوئي). النص لم يُدخل بعد.' WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'الحواشي الأزهرية');
UPDATE sources SET science = NULL, parent_source_id = (SELECT id FROM sources WHERE short_title = 'الجزرية') WHERE short_title = 'الحواشي الأزهرية' AND science IS NULL;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'الدقائق المحكمة في شرح المقدمة', 'الدقائق المحكمة', 'زكريا الأنصاري', 926, 'sharh', NULL, (SELECT id FROM sources WHERE short_title = 'الجزرية'), false, '1300150', NULL, 'في خزانة المعارف 1300150 (125 ص، نص ضوئي). النص لم يُدخل بعد.' WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'الدقائق المحكمة');
UPDATE sources SET science = NULL, parent_source_id = (SELECT id FROM sources WHERE short_title = 'الجزرية') WHERE short_title = 'الدقائق المحكمة' AND science IS NULL;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'شرح المقدمة الجزرية', 'شرح طاش كبري زاده', 'أحمد بن مصطفى طاش كبري زاده', 968, 'sharh', NULL, (SELECT id FROM sources WHERE short_title = 'الجزرية'), false, '1300196', NULL, 'في خزانة المعارف 1300196 (392 ص، نص ضوئي). النص لم يُدخل بعد.' WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'شرح طاش كبري زاده');
UPDATE sources SET science = NULL, parent_source_id = (SELECT id FROM sources WHERE short_title = 'الجزرية') WHERE short_title = 'شرح طاش كبري زاده' AND science IS NULL;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'المنح الفكرية في شرح المقدمة الجزرية', 'المنح الفكرية', 'ملا علي القاري', 1014, 'sharh', NULL, (SELECT id FROM sources WHERE short_title = 'الجزرية'), false, '1300151', NULL, 'في خزانة المعارف 1300151 (336 ص، نص ضوئي). النص لم يُدخل بعد.' WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'المنح الفكرية');
UPDATE sources SET science = NULL, parent_source_id = (SELECT id FROM sources WHERE short_title = 'الجزرية') WHERE short_title = 'المنح الفكرية' AND science IS NULL;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, url, notes) SELECT 'الفوائد المفهمة في شرح الجزرية المقدمة', 'الفوائد المفهمة', 'محمد بن يالوشة', 1314, 'sharh', NULL, (SELECT id FROM sources WHERE short_title = 'الجزرية'), false, '1300173', NULL, 'في خزانة المعارف 1300173 (الشرح ص1-107، وبعده في المجلد «فتح الأقفال» للجمزوري). النص لم يُدخل بعد.' WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = 'الفوائد المفهمة');
UPDATE sources SET science = NULL, parent_source_id = (SELECT id FROM sources WHERE short_title = 'الجزرية') WHERE short_title = 'الفوائد المفهمة' AND science IS NULL;





