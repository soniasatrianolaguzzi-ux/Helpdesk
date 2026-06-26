WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','696e1548-f2a9-4cd8-9324-34adfdbd079a','authenticated','authenticated','llimon@tucasamas.com','$2a$12$qUyWQlROqbneqMSDHJWrXuqVnEG78Ih/631Bl7/nCtwTBb33QkSPK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Lesly Marlene Limon Ramirez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='llimon@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','82b9f503-1ad9-4590-bf57-c8df31a3cdb5','authenticated','authenticated','egutierrez@tucasamas.com','$2a$12$gVtq.bJtXuymqdDQlq5/OeuAivv2xXGAq1c/5jzprcSObxsH6AKu2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Edson Luis Gutierrez de la Cruz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='egutierrez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','053b8b4e-f6f8-4ba3-b2be-bf209e79fa83','authenticated','authenticated','calvarez@tucasamas.com','$2a$12$NDB5FcKKBnQXffuz4VQcCOarv1iThyGb3dAz281HFRJQqgq.dlINa',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Carlos Alberto Alvarez de Hoyos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='calvarez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9744468a-a86e-4777-9959-1f0061b3153f','authenticated','authenticated','fleon@tucasamas.com','$2a$12$LyiqgHO/6J29NC0EcfRMG.rbgUvpwWL/6udW2q9TG81Hj4pV2iXsW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Fabiola de León Morales","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='fleon@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='9744468a-a86e-4777-9959-1f0061b3153f';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d5e44ca3-ad4b-4c2b-aaeb-419cd3b3a830','authenticated','authenticated','sibarra@tucasamas.com','$2a$12$MDtSTQz.L10j3p520m20XObs9aqJyZRkYeSuZhXEss.8qGhlNzckO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Stephanie Denis Ibarra Flores","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='sibarra@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','fcb5f21a-c71d-413f-9da7-b4c33d2e70bd','authenticated','authenticated','crodriguez@tucasamas.com','$2a$12$OavdCt3dOGL/drtAryq1A.Qgr50wtF9ftn5dWIYjFUPrIuK6q3GKm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Carlos Brian Rodriguez Galindo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='crodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e605d7d0-7a7d-4c64-9043-5d07fa4b2271','authenticated','authenticated','krojo@tucasamas.com','$2a$12$UJlcodAe0Q/fudzM73FCoedgky2kOQVpTOEcldkX8fqJ9XWHybIFW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Karen Damaris Rojo Herrera","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='krojo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','4cf3d7cc-190d-482c-a0ce-72eb5a9fc1bc','authenticated','authenticated','mlopez@tucasamas.com','$2a$12$hwjYzENDGfL4mQieVGZSNOuo07ulNVvJpqslxPpqQZhn94TFWoKru',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Misael Lopez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mlopez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','63e2f772-91cb-4b09-affd-a4314b4bab72','authenticated','authenticated','rrocha@tucasamas.com','$2a$12$jCdKbNil3JolnhVMVlt9beB8fhAxsMkUxfjTpFaK1SnjQ5GcehZVK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rogelio Rocha","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rrocha@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1e19abe7-df70-492a-82ac-58032ceada28','authenticated','authenticated','mpalacios@tucasamas.com','$2a$12$EEAmzWD0Z2Ur/7pZv/VaRO4lqNlS3vTD7CxblnQ1wnUepmuS5r9NS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Maria Teresa Rodriguez Palacios","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mpalacios@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','b4c45cc5-7913-4f14-a759-75645e93c5ab','authenticated','authenticated','jmelendrez@tucasamas.com','$2a$12$sGNRVqTxV2TBZ.DY3nJMROXzUR6xDSPMtSo0luChVgaHGPftLfRje',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jorge Luis Melendrez Pacheco","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jmelendrez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d81d612a-be53-4424-b090-28aee35c7b87','authenticated','authenticated','rbarragan@tucasamas.com','$2a$12$lTvat2..gURt.JGB7CGtCOyqjNgfniejV.M632WhJdDr1hwv6fT0i',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ruber Barragan","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rbarragan@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','17f3e76b-f83f-42eb-afee-4f7c2f93370e','authenticated','authenticated','kmartinez@tucasamas.com','$2a$12$GtrpqsPEc4WyfTg5yimS/.S0zk4E96qai9GivtF4BCWMWpAzETfDO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Karla Melissa Martinez Marroquin","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='kmartinez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2d543a04-6f0a-4b45-8209-c4daa5d29de6','authenticated','authenticated','nramirez@tucasamas.com','$2a$12$8xnhc6PaBRHAh2c6ShZJN.BYJFghjsabqve/HYKzahllovbdaiide',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Nidia Paola Ramirez Diaz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='nramirez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','87ba771e-d0c9-40c8-a7ab-d743de57b4fc','authenticated','authenticated','rvazquez@tucasamas.com','$2a$12$6KfQXrFRjhI47G6pXGznGeQMCOfwKiiss1j1V5SVokUsNPfMwnoI6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rosa Elvia Vazquez Carrillo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rvazquez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','184a9b00-18ef-4617-bce1-232dc935e78c','authenticated','authenticated','facuna@tucasamas.com','$2a$12$zwmtKVcZs2ALXWN9sFv5Oub31N0YwA1enKiAYTjFDv5Jnje4OuaVW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Fernando Acuña Guzman","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='facuna@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','329ce926-884e-4c46-8135-47f91f369da9','authenticated','authenticated','rcarreon@tucasamas.com','$2a$12$dXPOUC8sPGSUui1D1KW6me9DG3jzt4wqLPgL.Nesp7rX/MJHSTTSa',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rosa Nelly Carreon Cortez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rcarreon@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','92c7b142-7eeb-4954-a900-cd181114b515','authenticated','authenticated','atorres@tucasamas.com','$2a$12$33QKa4NYqgMZWJFg1B33o.7KY.PwygVKsws0Wv5pEQxPEMYFaA2li',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Antonio Torres Ruiz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='atorres@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5083937c-f2d1-4b02-bec8-f5432471820b','authenticated','authenticated','jcaballero@tucasamas.com','$2a$12$UzW.0BFHSnWV0CnK/4aJDeEtcu6lfIu9IpB7VViGUusyhbdoCW7Pi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jorge Armando Caballero Santos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jcaballero@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','64f0060b-b75e-4018-832f-7edef0406126','authenticated','authenticated','amonita@tucasamas.com','$2a$12$QHdJs17C4vgBcGrkRV/al.kTNCKJby0VFUNB8jJHTw55d9wpqVqwi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Andres alejandro monita castillo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='amonita@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a121c79c-3032-4357-ae12-c9572c16129e','authenticated','authenticated','gacosta@tucasamas.com','$2a$12$TehCnaMGIoi4SPWtcgP9k.BXx609nFtXZLYOvvNxtuUhF/EY1KWUO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Guillermina Acosta Ruiz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='gacosta@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','aed3dd61-56b4-45b9-aaf2-6e6e75933ceb','authenticated','authenticated','iramirez@tucasamas.com','$2a$12$BmwMBNc/0d6geeWDJq.BOueZTt4rGIeppRMyOTaf6SCBdR1DrWfpy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ilse Tamara Ramirez Muñoz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='iramirez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','7a612750-d683-4d0f-b25c-9c0c1ac6447e','authenticated','authenticated','jramos@tucasamas.com','$2a$12$Sx/rYRHytMG0fnRfxIr7q.aNEYb6K314dzro4wv5riE3cP/3LXv72',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jonathan Ramos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jramos@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','91b1cd91-bf8f-45c8-88fb-43a39f3d55f6','authenticated','authenticated','psoto@tucasamas.com','$2a$12$W80buRjvXO9EKvH.GdkWg.cKmQZG2Wmy9dOenld3B7ZW3cETU5fd.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Pamela Estefania Gamez Soto","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='psoto@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','02b79c99-1a0d-4072-9e97-c547b672d714','authenticated','authenticated','ogarcia@tucasamas.com','$2a$12$YQfqfhsGRWaoLIYzsmTxAu5PFKBaQ.1nPshxFJP0iNfO8gfyEWhlS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Omar Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ogarcia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','247a811c-309b-4428-897e-2991b0610181','authenticated','authenticated','yperez@tucasamas.com','$2a$12$GHYtsX4PbygOHKdpRUUF6u/DXjjpf.DCeHyBPh5zMYWZjqvLuYCFC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Yasser Miguel Perez Palacio","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='yperez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3f28a3ba-10fe-4c6b-8e2f-6cddc36f6750','authenticated','authenticated','aaranda@tucasamas.com','$2a$12$YLIkzuIzPoracohbNEojKuoof9FlGLIhewnhyGzweMQUT0.ZUzIbu',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Adan Aranda Flores","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aaranda@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1bfa1b7f-8fcb-40bc-b5ab-6b1800b0475e','authenticated','authenticated','drodriguez@tucasamas.com','$2a$12$MOrZHFRGu7W/qf.9UizWlen4G97G/Q2mSB8x8prGzJXEfIkuupoq2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Daniel Rodriguez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='drodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3766d475-7d52-4aa7-a86b-29d7d0a28cd6','authenticated','authenticated','jgespinoza@tucasamas.com','$2a$12$sAa7bxYWsPKrDfW6Z095JeMijXQt464.wE9XGvZjw/zThe0Le/.VC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Julio Guadalupe Espinoza Caballero","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jgespinoza@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','c226a18d-bb97-484e-bfb0-83763680872b','authenticated','authenticated','jugutierrez@tucasamas.com','$2a$12$xofzz0vexf7dl/9Ypch8GeE2Xreim.mmDY2IWX14yBIS4R0lO9GpK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Gutierrez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jugutierrez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8734041d-e4d7-4808-a9e6-08ba4536b0de','authenticated','authenticated','neramirez@tucasamas.com','$2a$12$iz2nzOxZR8W9BhwLEZDi1OW8xvww0GQM98yNGhFWjZKS6W2GeAf3O',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Neider Ramirez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='neramirez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8a0dc3c3-399c-43d8-8a92-ef10519f6d4b','authenticated','authenticated','czazueta@tucasamas.com','$2a$12$Di7EWRali5NS3lxpgm9UlOwHEWTPdtmDyAYjEda2PgELvNInKSXWe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Chris Elizabeth Zazueta Rodríguez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='czazueta@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dbd67660-2a3d-418c-9141-4fe91098be47','authenticated','authenticated','apena@tucasamas.com','$2a$12$QnGVB8zFL8iOgvLP.6cFSOpr0c738Oe.BuPmgDP6LSXBs9ehbnANi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Aldo Peña Mata","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='apena@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','789a91ea-6487-4bf8-ab49-ee83c0635e80','authenticated','authenticated','jeguia@tucasamas.com','$2a$12$Ixm8laKRQbCS7H.qMQdbX.Tplw51PJAXBhbx2zw7SOvDKf96qfaJG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"José Eguia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jeguia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dcc20412-22de-49a6-83cd-014fae4c5ab1','authenticated','authenticated','janaya@tucasamas.com','$2a$12$aS5K/ObXqa1ASZ/kNp7/1.U4eLrEpakdMf4WVbqk86Qx0WBGNNnZW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Alberto Anaya Gonzalez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='janaya@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','4e122f5f-a9c5-40f7-b777-1b372bd7f05d','authenticated','authenticated','azazueta@tucasamas.com','$2a$12$XAdHS0T0jKcaLkZCyKvE0uZgiaOoANQq7DUAGhML4KW744.K3k2Mq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alejandro Zazueta Armenta","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='azazueta@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2e223b07-418d-49a1-9f0f-3eb822adaa93','authenticated','authenticated','jbazaldua@tucasamas.com','$2a$12$OaiJoYGGwpGXjGlBjnpW6..w.SdwKx2fwwMhhpZypXXEC2lgEMNsC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Bazaldua","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jbazaldua@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ede01fc2-c623-443a-a266-25fd28bfdfb2','authenticated','authenticated','aguevara@tucasamas.com','$2a$12$Ujfie5y5db6w2YsnbS7vJ.9tlURFoLD7ukdb6XHxAuj3LC9gtfAJG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Arturo Guevara","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aguevara@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5428c000-c6ca-42d4-a510-e9cff8154f50','authenticated','authenticated','jgallegos@tucasamas.com','$2a$12$xy3imrcUB512bJSjhq1FaelZh0Z4xAhs0TqCMIPeOR2bE0LYFxl0i',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Emmanuel Gallegos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jgallegos@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d5349475-168a-4dd1-a3ec-41ebeb6c0b67','authenticated','authenticated','dvargas@tucasamas.com','$2a$12$YR4e/5Pl.UXgEYKU.iuo3eYBGdVXxUxGUPgxN53wsg2NYW9Bw0UfG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Daniela Vargas Cordero","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dvargas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;