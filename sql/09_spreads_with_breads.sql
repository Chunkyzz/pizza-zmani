-- מבחר ממרחים לצד לחמים בקטגוריית פיצות — ללא עלות כברירת מחדל (גובים דרך "✏️ שנה מחיר" בבונה)
INSERT INTO qz_dishes (name, name_it, description, category, addon_per_person, allergens, is_active, is_vegan, is_gluten_free, is_kids_friendly, kids_priced)
SELECT 'מבחר ממרחים לצד לחמים', 'Spalmabili', 'טפנד זיתים, עגבניות מיובשות, חמאה, ממרח פלפלים, זיתים מתובלים', 'פיצות', 0, ARRAY['חלב'], true, false, true, true, true
WHERE NOT EXISTS (SELECT 1 FROM qz_dishes WHERE name = 'מבחר ממרחים לצד לחמים');
