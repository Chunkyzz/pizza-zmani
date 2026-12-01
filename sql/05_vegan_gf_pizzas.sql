-- v2.12.0: פיצה טבעונית + פיצה ללא גלוטן בקטגוריית פיצות (לא יוצר כפילות אם כבר קיימות)
INSERT INTO qz_dishes (name, name_it, description, category, addon_per_person, allergens, is_active, is_vegan, is_gluten_free, kids_priced)
SELECT 'פיצה טבעונית', 'Pizza Vegana', 'רוטב עגבניות, ירקות קלויים, שמן זית ובזיליקום', 'פיצות', 0, ARRAY['גלוטן'], true, true, false, true
WHERE NOT EXISTS (SELECT 1 FROM qz_dishes WHERE name = 'פיצה טבעונית');

INSERT INTO qz_dishes (name, name_it, description, category, addon_per_person, allergens, is_active, is_vegan, is_gluten_free, kids_priced)
SELECT 'פיצה ללא גלוטן', 'Pizza Senza Glutine', 'בצק ללא גלוטן, רוטב עגבניות, מוצרלה', 'פיצות', 0, ARRAY['חלב'], true, false, true, true
WHERE NOT EXISTS (SELECT 1 FROM qz_dishes WHERE name = 'פיצה ללא גלוטן');
