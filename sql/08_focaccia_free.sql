-- פוקאצ׳ות חמות מהטאבון בקטגוריית פיצות — ללא עלות נוספת (לא יוצר כפילות אם כבר קיימת)
INSERT INTO qz_dishes (name, name_it, description, category, addon_per_person, allergens, is_active, is_vegan, is_gluten_free, is_kids_friendly, kids_priced)
SELECT 'פוקאצ׳ות חמות מהטאבון', 'Focaccia', 'שמן זית, רוזמרין ומלח גס · ללא עלות נוספת', 'פיצות', 0, ARRAY['גלוטן'], true, true, false, true, true
WHERE NOT EXISTS (SELECT 1 FROM qz_dishes WHERE name = 'פוקאצ׳ות חמות מהטאבון');
