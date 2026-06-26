WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d62d2359-f7d6-4c4f-b0bd-995abbf5db05','authenticated','authenticated','svalle@tucasamas.com','$2a$12$nVLI3RZlTG.RjuO5Z0zlguOmpenzQ8YkOn6SkRF3bgG1swDYmTBm2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Sabrina Valle Ramos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='svalle@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','6ab20463-3740-4a04-8479-bb143a562719','authenticated','authenticated','jrobledo@tucasamas.com','$2a$12$LCMwk.LEMVxzuNh7VqLLoe50WYSVjnbRUfnHoOi/EF56fhGJkUBqS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Alberto Robledo Moreno","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jrobledo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a3f74921-9a77-4fca-b835-18f8b3b6893c','authenticated','authenticated','mguzman@tucasamas.com','$2a$12$H9R0k49KqtopyxRmWLxQGehllAEnO6PGhT6ScE6nyDixDp8RBn5Wy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Manuel Isaias Guzman Chavez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mguzman@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','db5dae43-5c8c-45d2-8cc0-18cba21349da','authenticated','authenticated','rcarrillo@tucasamas.com','$2a$12$XbXg3kP/AacYvkpAjQo4uuxvpFFLNH6j2NKk41OHlr.eeQuDzHlvm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Raul Carrillo Arguello","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rcarrillo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9a2738c8-9af1-43da-868c-0d0f00f0f617','authenticated','authenticated','jgarciam@tucasamas.com','$2a$12$0366BVZry5auaG.Cxy2reuB3cUHhFpPq965UA6I1gvTcZgfHL6eZ6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Luis Garcia Martinez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jgarciam@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d686d2e7-2f8e-4016-a589-06e45dbd3c5c','authenticated','authenticated','aalmaraz@tucasamas.com','$2a$12$r3op7s6R/G64bKQmj2.6RelweoqLuF1zk8VmJOcAYG6U5hyplph5y',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Axel Raul Almaraz Soltero","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aalmaraz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','4bb155c8-af21-4099-a31b-d183b09ddd0d','authenticated','authenticated','mfrancisco@tucasamas.com','$2a$12$Pv4gtqkm7vpwtKTeQ/V0ZOkF8xOvkLBQXPEl56l0oCsC07au85YX2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Micaela Francisco Campos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mfrancisco@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ffe45cdb-eaaf-4703-a9f1-19388920bd69','authenticated','authenticated','cperez@tucasamas.com','$2a$12$lf.Wlch2tFWgydWNcnFIL.9QVrsJ2C1BJpKkRKdveM5ZBDgTWro4m',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Celestino Perez Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='cperez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5b615205-2ea8-42bf-a0ae-60a7a4d24f88','authenticated','authenticated','bmonsivais@tucasamas.com','$2a$12$PRDG/4BmQICTHo36gxGLaeblchPjQnPQ.7k1EmoebacT2SGTvgHXG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Barbara Rebeca Monsivais Martinez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='bmonsivais@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8764cb99-58a7-4563-8549-6854aba90109','authenticated','authenticated','ssatriano@tucasamas.com','$2a$12$sA4YWvUciHaub4V1m3hMBuveWvanxsge05cpiGy.wNE7B6OrSqFci',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Sonia Teresa Satriano Laguzzi","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ssatriano@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8a2c4da4-08d8-4233-916b-7c9597f44356','authenticated','authenticated','icortez@tucasamas.com','$2a$12$YOKa7SGD8vnSjblMRUhCBOMsDKtDg/wS/5G0/9ISd0MYqDklWhRwy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ian Patricio Cortez Aguilar","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='icortez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','51df93b6-d11b-400c-86b9-9984c66d06e3','authenticated','authenticated','fsibaja@tucasamas.com','$2a$12$IN9gteI1lVTVKl1A4rN/vuOQjlm5lwL5z7if/GmsothDTJgf/ve/O',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Fabian Jimenez Sibaja","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='fsibaja@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','17cd44f1-5cd5-4366-b778-4fc425fb4bda','authenticated','authenticated','agomez@tucasamas.com','$2a$12$jPinb/LQY6wH77dQys8/o.zpqL8qrDrp0zGNDOZ0pc.CegyWdnIsy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alondra Gomez Alvarez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='agomez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','acff4cb5-139c-4b43-ac10-83cc6ab1642f','authenticated','authenticated','bmoreno@tucasamas.com','$2a$12$M54NzhuqXmFvqq/Nw7/d0u2Xaju2Zq9s9y2Si1dVOzpI4KUlaACYe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Brenda Nallely Moreno Flores","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='bmoreno@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e0bf1b6a-c1a6-476e-9738-0793440f4f91','authenticated','authenticated','jcsanchez@tucasamas.com','$2a$12$lA907mf.JVMQhak1Gg2u9eV6XHvtFrxbWrqaPcSa2.3Rrh9n9yI7C',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Julio Cesar Sanchez Romero","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jcsanchez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='e0bf1b6a-c1a6-476e-9738-0793440f4f91';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dc243aa7-ba7a-47a6-887a-4033a703f2c2','authenticated','authenticated','acapistran@tucasamas.com','$2a$12$7IQMg8l1RU9TMAwsApF9eOMFHwrdKmJjOUG4dI6iE3ozhGmalvcL6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alejandra Capistran Garza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='acapistran@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='dc243aa7-ba7a-47a6-887a-4033a703f2c2';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','17bfc3cd-8421-4452-89fa-8f3a3fa460e3','authenticated','authenticated','ycharles@tucasamas.com','$2a$12$poB8MRsHY.TVed0t05AF3OchNLnGulO2.EwOn4SBO8xUL.WsyN.1e',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Yadira Elizabeth Charles Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ycharles@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','6d87676f-d291-422f-b162-6ed3df3e742d','authenticated','authenticated','jrodriguezn@tucasamas.com','$2a$12$rXCN.JdCOthnEEHsMyEoWeM429BdINTx0Tw3DoZWr8daMD6CtWbU.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Belem Rodriguez Nino","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jrodriguezn@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d574a158-ef02-4f4b-8fd4-2ddd41f3b923','authenticated','authenticated','jaguirre@tucasamas.com','$2a$12$PkqHlpJENmNJD7DYhHgp1utup2NOO2xWOKMnWxIF3jtE2CDn.zSqq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Luis Aguirre Arroyo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jaguirre@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','4319018f-1346-43d7-9f27-00fc7779c01a','authenticated','authenticated','rherrera@tucasamas.com','$2a$12$RKDBxdQKNlRifnSy.yOyR.wjr0XrXNRoBF0iG9sW8Yx17CCqoK126',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rosa Nelly Herrera Trevino","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rherrera@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ad99a483-b431-42db-a876-0384b38b5c04','authenticated','authenticated','belizondo@tucasamas.com','$2a$12$juCL/Mb6yrHSjp7bLVyrruhHqFcg8a8YPHW4fFPW0qqw4HHonZbY6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Beatriz Elizondo Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='belizondo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','6c0e711c-e9ca-4236-9630-192861d7f82e','authenticated','authenticated','jreyes@tucasamas.com','$2a$12$RUa8nTPHAMhqPZIFKyRjhOi.lkrDfrQdzyCGTIwUBFLy49vrujC5W',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jorge Fernando Reyes Taraco","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jreyes@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2f0b1751-398e-4ad1-8b85-220246f933c0','authenticated','authenticated','nsanchez@tucasamas.com','$2a$12$vpHdnoGITbczoFOEEA5AOOToOeNcCiokKabY5mN9WPuu7HcQ1qnji',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Nancy Soledad Sanchez Vazquez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='nsanchez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='2f0b1751-398e-4ad1-8b85-220246f933c0';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ed4c0c14-6108-4d1f-8831-61af5e39cbf6','authenticated','authenticated','llopez@tucasamas.com','$2a$12$p.QW/WMuFSe.fGBXszM9Xey/1pyLWZSKxKr1HT2irqvJDNjq6onzW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Laura Sofia Lopez Almanza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='llopez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','0627807c-6f7e-4641-b1c9-d2ad46fde978','authenticated','authenticated','cgloria@tucasamas.com','$2a$12$0pytV4XNUhgtdDGP.t./.eXwq3TIieOxsbjLabNBnxZRrVpKqzy0K',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Cynthia Gloria Y Gloria","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='cgloria@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','05b366fa-f9a0-43e9-8edf-50cdddd4397a','authenticated','authenticated','rmendez@tucasamas.com','$2a$12$DLTupzfOsZtSnkHlg4OC6eX/2XycYAnBucs.qPswpdqUvbwka7/LC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ruth Abisag Mendez Gomez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rmendez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','c9e49adc-aa75-472a-886a-1a35e9231a4e','authenticated','authenticated','nmatus@tucasamas.com','$2a$12$6ngzhIrkGs7zOLxCv6in1umtNrCWyKNEWrU8avOqZYajGezqNx3Uy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Nora Isabel Matus Ruvalcaba","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='nmatus@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','0f7acef0-e42f-4a67-b0ff-0cd7d955bd38','authenticated','authenticated','ajimenez@tucasamas.com','$2a$12$dRxj3eYMRfFTrSVW/hF9xOp.SwOyXYDC0433lpfK0FdSk8mipsG0K',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Aris Itzel Jimenez Salinas","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ajimenez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','f2e62a0e-80a8-45a1-ab38-c006d3d74b16','authenticated','authenticated','nmartinezt@tucasamas.com','$2a$12$KjlVipiWkEOGC.PQJV..7efZtI/8I.5Er28zqA9rMC2F9/QdA0fau',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Nuria Martinez Torres","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='nmartinezt@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','0a2671be-787e-4111-b4ad-826c5175ecf6','authenticated','authenticated','dcardenas@tucasamas.com','$2a$12$ZIaUkK.sJfgn7zNCRjwdbuME9HDNl1Z2VxeXtI.QhZgsyb5GM09U.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Dalia Guadalupe Cardenas Canedo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dcardenas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1ccd4ff5-d550-4993-9d67-8bbb6ef3d357','authenticated','authenticated','ivalencia@tucasamas.com','$2a$12$OE.N4uoeK/yizyWyab3mzuTVj43YraCuKznCCXsOx9d3K974jUbO6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Veronica Isel Valencia Acosta","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ivalencia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','df7982ac-054c-4f77-b691-16ba16bb85fd','authenticated','authenticated','gplanchart@tucasamas.com','$2a$12$WKOX8GsXBIVk9SlXoxlkLu6QdQ6y.jN.1tqQGJJ/no/EBJy.7ZYrO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Gustavo Eduardo Planchart Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='gplanchart@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','18958476-d795-4b74-bc47-2418112ed07e','authenticated','authenticated','csepulveda@tucasamas.com','$2a$12$IKj0rb/96ocDb/EJPwdHi.Kh5UQ3o0BqGrcA7J3WcDYc1jhNh3MNO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Clara Carvajal Sepulveda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='csepulveda@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e4b89785-96bc-4dee-a21c-a039f9dcbfb6','authenticated','authenticated','gfelix@tucasamas.com','$2a$12$ZNiyIvCPqHrMcxvODZIun.zNUh1uNPOrQpYKPNALD5Xap2Fv5kGLq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Gabriel Felix Valdez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='gfelix@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','b33405c9-f326-4e61-8966-cd09744b9d94','authenticated','authenticated','jlopez@tucasamas.com','$2a$12$9/4qV.ZRLZEm1FMyfpAAoeukiMA.umQUyHxJQ34biB8QkS0b8B1WK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jaime Lopez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jlopez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','854928ad-b404-4138-b362-47745b8fab83','authenticated','authenticated','dgarcia@tucasmas.com','$2a$12$9zcnehX./8kUyfvLr.miZO8rgI3Qj.xPMg3c6fE58Ym1/N0DgXeku',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Daniel Francisco Garcia Silva","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dgarcia@tucasmas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','866cc5fc-7b7e-4170-8d31-f46e7f668038','authenticated','authenticated','cgallegos@tucasamas.com','$2a$12$3v5SjPgwIDObSDZUdWICZuBO1rgcZmNalQDLSlaQhRG.5f.fSIXP.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"CYNTHIA GALLEGOS MORA","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='cgallegos@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1041c7db-54f0-4386-adc0-7f1dcbaeb188','authenticated','authenticated','lerodriguez@tucasamas.com','$2a$12$0iCACNMZFkmCbRQsxAnF6u5nrM07Zjx4h/gY6Jh.hSoXZPevqY4By',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Luis Ernesto Rodriguez Gutierrez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lerodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','97271858-4274-4eee-b780-abd5ecee51ca','authenticated','authenticated','mvasquez@tucasamas.com','$2a$12$rwopscp504bUH2mZy24WcuGAEV327BdSjgqmietVl.eTua/dlZatO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Mario Vasquez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mvasquez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','003c65bf-2b67-4840-a26d-3c4966f372f3','authenticated','authenticated','rgonzalez@tucasamas.com','$2a$12$HTdCUwRiPacxzXB54mDcieBdBQ.edQkeD8RHqgueS7Wkf5wGiWmsq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Julio Rodolfo Gonzalez Ayala","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rgonzalez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;