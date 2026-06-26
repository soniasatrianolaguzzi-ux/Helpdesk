WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dd78e73f-a8d2-4f5f-ae54-ccd6e859d707','authenticated','authenticated','anavarro@tucasamas.com','$2a$12$g8I6BhSwjTKyhUR2PbB.u.b/n/uDJkXpPrmd5THAGbnLxTlsDLC6C',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"AYLIN EUNICE NAVARRO RUIZ","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='anavarro@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e8c42f5f-437a-4456-9da4-75fc0b866599','authenticated','authenticated','lflores@tucasamas.com','$2a$12$PhzzCCd0P21rf/C/uRwIFOEEHhTc3UL1GPPy4w4bkaBUyC0jRRsT2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Lili Flores Amaro","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lflores@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','601d7758-98df-4119-81af-601d3926dbf8','authenticated','authenticated','jdhernandez@tucasamas.com','$2a$12$IANleUTmObMNFm5hevhNt.cGqWp92AdKYLWiA4SNnqWZZ5QwffkzS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Damian Hernandez Navarro","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jdhernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','0f2d62ba-51c6-44e3-921c-04c1784d6754','authenticated','authenticated','lperezr@tucasamas.com','$2a$12$W5oQmfzs.Kyp/9OeOx.MdOZKOf.g/LGE8yy5zUs7N6Vwn8RTU4Hh6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Luis Felipe Perez Rangel","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lperezr@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','385cd175-f61c-41c4-bdd7-a93ac4e2a4d0','authenticated','authenticated','aquiroga@tucasamas.com','$2a$12$gW6QFobOxHzJcjvs0Ld3VOvfMr2lQxPSYBVZdCv14ghc5kYF0h.Kq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ana Fernanda Quiroga Lechuga","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aquiroga@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','6666e945-d06a-40ca-a80f-3727d5e13e54','authenticated','authenticated','lperez@tucasamas.com','$2a$12$z04iXAHQqQml2MYegNf5x.u2N17UUS7hc4UVYIEdh/o9aqD9sJjTC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"LuisFelipe Perez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lperez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','756892ea-9159-403e-8701-75cd27baea60','authenticated','authenticated','aramon@tucasamas.com','$2a$12$RoCe4QoYF04Pxor6REK0NOsMfAN8DLzKMgx52Vmw6so62/dwsoGPy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alberto Misael Ramon Ayala","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aramon@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d0ceec10-ad69-40ce-8b10-6bcc662332cb','authenticated','authenticated','msalas@tucasamas.com','$2a$12$DLgGQ4nt5YGtg8q.EETnSOBhvxV.cQuOIUCqf4rcolT4.TGKW6TOi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Marco Salas","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='msalas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','685decd3-47c0-4558-95df-362ad75dbeff','authenticated','authenticated','jsalazar@tucasamas.com','$2a$12$jUh2HjcP31bc0rdjzDlINu/.nAOodKU899k2Xu9S7FjrKte8AWaY.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Jose Salazar Moreno","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jsalazar@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5d66076c-7fbf-45f2-a133-af72d4f6b4af','authenticated','authenticated','kpoblano@tucasamas.com','$2a$12$w4aoRk0cXb8I4HdAUo.dfeqMmBpciTl.ldmEHEkY7kccUwjnoxw2K',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"KARLA ALEXA POBLANO MARQUEZ","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='kpoblano@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','c6f045e6-807e-441a-8d62-ee0afafea95a','authenticated','authenticated','imartinez@tucasamas.com','$2a$12$DqUxoqp7U6O5gD6uyR6HRu3OaHuSJNl2qA0XTNfCXoqfXqk4OicuC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Isis Alana Martinez Perez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='imartinez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','aab7f120-b1ee-4a5d-bc56-08334a56dd7f','authenticated','authenticated','mpedraza@tucasamas.com','$2a$12$Hr5GwoD7qfDULb5U/1pOM.sONcw.WvfBHGs.CUEO.cO3FzoJpD5Ha',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"María Antonia Pedraza Vazquez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mpedraza@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5b249e24-beec-4489-b3f0-cb629d519cbc','authenticated','authenticated','mmora@tucasamas.com','$2a$12$m4cDpjlYtiEd51R8mj9tuO7V1oVVG/eHRMHCgbYuwEzhakYycMcFW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Marcos Sevin de la Mora Salazar","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mmora@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a7c59db3-e351-4bd8-8288-c768267c10a2','authenticated','authenticated','acovarrubias@tucasamas.com','$2a$12$QV2f7StrVE1IB7QErFkVLeyZducNp4lCy8nv63jlb8fi8Zc/6Few6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Antonio Covarrubias Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='acovarrubias@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5657c372-95f1-41b1-9b70-d7ab755ca774','authenticated','authenticated','hruiz@tucasamas.com','$2a$12$NTfkg4.jdjhAFfPCPvPEp.9VCKHFvx9SwLxzdL64L2DhpWCK3FWBK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hugo Enrique Ruiz Martinez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hruiz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ee1e7893-4b0b-4f32-b546-569437865a56','authenticated','authenticated','abrambilla@tucasamas.com','$2a$12$skSHX2yHrLDorjDYeC4QruNev/eugrEDUe56ORExwgvQZY.W4Dhp6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Adrian Alexis Brambilla Reyna","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='abrambilla@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2ae76500-07be-4f9f-b70f-8b575014193f','authenticated','authenticated','svelez@tucasamas.com','$2a$12$atgBdgupZLKyMe7GGc2U0eva.MYVeRtSqjf5Zyp6nzNcdHXsnPUhO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Salvador Velez Bernal","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='svelez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','67a84de9-7a77-48c5-a599-d4fda4a6cb6e','authenticated','authenticated','mruiz@tucasamas.com','$2a$12$ObcU98aoAOVhjwtckYcmb.PGMTYiadbmPzLZazKaT6cSipSlUh8Gm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Mauro Alberto Ruiz Gonzalez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mruiz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','aa0bd774-2e4d-4d84-802c-2f01e938c725','authenticated','authenticated','jvillaereal@tucasamas.com','$2a$12$n1v5z0bDStfsE7Q8GjyS0u7MkcH3WpHBHZNKa26lXUTRYdKqoX4XW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Francisco Villarreal","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jvillaereal@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='aa0bd774-2e4d-4d84-802c-2f01e938c725';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','fd7ed651-88e5-43b6-b360-11539f6864b4','authenticated','authenticated','jmedina@tucasamas.com','$2a$12$UxkSTr4Z9vkIup6ZpnKgOeK8H7Zvt1/Jpg94AD3bwPXxlTp2Mg5te',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Luis Medina Cerda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jmedina@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='fd7ed651-88e5-43b6-b360-11539f6864b4';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','50b53a80-6277-4fa4-aef8-9627ead5235e','authenticated','authenticated','virodriguez@tucasamas.com','$2a$12$/bJT.wub4h3wheZTOyi1LeygpdOxaDi75QnShvLd7913tPBZzwYu6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Victor Rodriguez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='virodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='50b53a80-6277-4fa4-aef8-9627ead5235e';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','533d60a9-8ea4-4ad9-a4d7-39f362f7d671','authenticated','authenticated','rrangel@tucasamas.com','$2a$12$b9TkW161/hbNE8xx.RvH2ez.C0k.4hqOOG4L4qEW9PaTOSNKPLOZi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rolando Hanniel Rangel Cortes","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rrangel@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d27545fe-ef98-455a-94af-6cc58e3fc68b','authenticated','authenticated','jfvillareal@tucasamas.com','$2a$12$nrkL0T2m6J9FdnMtU4b47ecShywReVjBIuaSiA8rMy29iiCHB.vQ.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Francisco Villarreal","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jfvillareal@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9c4a57c2-8d4e-4ae1-a098-496343807bb9','authenticated','authenticated','malonso@tucasamas.com','$2a$12$amSEOzYe1GMIQ9WIA5DHi.TnSUxVUpZYTDQzYTktpg7EVzvyh//Vm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Melissa Sarai Alonso Moreno","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='malonso@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;