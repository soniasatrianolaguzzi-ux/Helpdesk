WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d1ac681b-5dee-4ad2-8d54-21c4c9e97611','authenticated','authenticated','hmata@tucasamas.com','$2a$12$sb8YlJ9QwX2Woiq4eLn1/uYVLe97mLdtCFmGP/glAr662E/5SM99i',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hector Mata","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hmata@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='d1ac681b-5dee-4ad2-8d54-21c4c9e97611';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ee6d29ff-80a2-4839-8a33-313c7b904844','authenticated','authenticated','mgarcia@tucasamas.com','$2a$12$BcYK4n2DarhNfyNBAGVHieXmd92uKyvJ6b9FAF5cVAR61Btx3Hwvy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Mauricio Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mgarcia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='ee6d29ff-80a2-4839-8a33-313c7b904844';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','99e15929-1ad7-4d90-9069-91bcff023121','authenticated','authenticated','ocepeda@tucasamas.com','$2a$12$enfho8hJ.dlPNuGaSyW5yOxxFhYzfSkXrvfB4MnH4EMtXmXVzx9i6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Orlando Cepeda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ocepeda@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='99e15929-1ad7-4d90-9069-91bcff023121';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9705fe19-537b-4a4d-997d-7f548eeb3a82','authenticated','authenticated','achacon@tucasamas.com','$2a$12$GMcG.GoDlbUf2mw2NrsL6eHSGHuAeP9kofRqYhGG0k2rhzyd/ouli',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alonso Chacon","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='achacon@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','4aa89d89-ad27-4ad4-84bd-f4bea778ff59','authenticated','authenticated','garantiasjuarez@tucasamas.com','$2a$12$jBV5mWuO3Ca4vVFzw4bVqu5jl67hm7X3I2gI.1LktB8Hp.b1IVA6W',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Garantias Juarez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='garantiasjuarez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','87380994-ff3d-40c2-a885-384fb3bdc00d','authenticated','authenticated','fvazquez@tucasamas.com','$2a$12$nUdOAnSLrYFpvjW9ScSvoe3baAIB5iy1exBpsuVXfFFnpwVpDQGVu',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Francisco Vazquez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='fvazquez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a25e9fbc-189a-40f4-8fda-69be081a388f','authenticated','authenticated','arobledo@tucasamas.com','$2a$12$dGn85PPGJWvn1AOrFVQjk.GDBvW1bUGLbdKf/ARwWlpAhWISEVk2a',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Angeles Robledo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='arobledo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','20776ef1-30ac-478a-b0d1-43ea0ec9eacd','authenticated','authenticated','garantiasescobedo@tucasamas.com','$2a$12$F9vZQgtiSX6O0fOa36OBu.tHyewnT9YsyFrupoVIBOb3Bhw45YeEG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Garantias Escobedo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='garantiasescobedo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','5c1a66b7-69cf-4723-b8a7-c4696bfd3a68','authenticated','authenticated','chofer1@tucasamas.com','$2a$12$VZAti8JlkL3hr1qU1EIKbudNhFhtxEM49MBzhcejC5YHA7H4KKiLe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Chofer 1","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='chofer1@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','799d1ecb-dbc6-4480-be0a-9355cb8d5e13','authenticated','authenticated','jhernandez@tucasamas.com','$2a$12$lG/iWTpCA/HMJzirwOYfE.2zAwgc2SY/EOgV.JR9NtwQM95nMwEqG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jhernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','7f5d647d-3b9b-426f-949e-0462a2bab39a','authenticated','authenticated','amartinez@tucasamas.com','$2a$12$aBuM7eZeFoyaaCPt1O/GCeWOJd9aLgWS6.2qcILfLMnUpEkT17LKO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alejandro Daniel Leyva Martinez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='amartinez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','56851044-b8d5-44fc-b389-e59f9a710090','authenticated','authenticated','adelbosque@tucasamas.com','$2a$12$//Y3dP9HvI344BWmC/YKzuP.Jw0fcyOlH0.1YtAx.N5KJUwYd0tqC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Adrián Del Bosque Villarreal","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='adelbosque@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','243e7510-895d-4559-8c0a-12fc237ec428','authenticated','authenticated','gceferino@tucasamas.com','$2a$12$hOg2mg59yMiNsxw6dIpNAeJLAH6hIk2gSscLiXzxl9SNpRJClHt0m',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Gerardo De Jesus Ceferino Carranza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='gceferino@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='243e7510-895d-4559-8c0a-12fc237ec428';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e6e15ae1-c817-463f-bd9d-abac846e1c9f','authenticated','authenticated','jchacon@tucasamas.com','$2a$12$OcGzQz8WKGLGitlm9h7WpOiUiiZXPIXCE6nhx.I0ySRLHZvYAFmYa',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Alonso Chacon De La Rosa","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jchacon@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='e6e15ae1-c817-463f-bd9d-abac846e1c9f';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2718da3e-82f9-4164-9d0d-2c8b6a396129','authenticated','authenticated','rhernandez@tucasamas.com','$2a$12$CaI28OUh9yCtFuiiEx8hfeuv3E1D.UquXFWIY/XsAvKpxVhM0.ajq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rosa Selene Hernandez Ramos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rhernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='2718da3e-82f9-4164-9d0d-2c8b6a396129';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','85d690d4-f41c-4dac-be62-6caeb3a98c48','authenticated','authenticated','jvazquez@tucasamas.com','$2a$12$R70VgrSK4pKmkRLf5IyqKO7X8nY1umi1Cu..UDZx/BfSkCWHxGxl2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Francisco Vazquez Puente","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jvazquez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='85d690d4-f41c-4dac-be62-6caeb3a98c48';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','640a9129-ee86-4b2d-b447-04450a8ff6ee','authenticated','authenticated','clopez@tucasamas.com','$2a$12$gHgslVwXcaKvw1vPLfn58uiPETIZdMJbsIXz5S5E9AHeBR6NQM2GG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Cesar Orlando Lopez Cepeda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='clopez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='640a9129-ee86-4b2d-b447-04450a8ff6ee';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ca0d4fc6-8895-4bf7-9fd7-b55b3765eca5','authenticated','authenticated','mrobledo@tucasamas.com','$2a$12$gBrUqP1IPqgVdvwX.DMRSe8ie2HhGngo3kAynETozBLfKnBWn3UZS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Maria De Los Angeles Robledo Morales","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mrobledo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='ca0d4fc6-8895-4bf7-9fd7-b55b3765eca5';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','b2a9ecfc-9f41-461c-9383-b46928d0c4eb','authenticated','authenticated','lrodriguez@tucasamas.com','$2a$12$XW5GBz26X5VBLslsM5uYgOpu0cRcPJJOX/CrC/maNnhJyApEl5BgG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"LORENA RODRIGUEZ DAVID","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lrodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','94093766-d249-4de9-ade3-955c59dce60e','authenticated','authenticated','dgdelbosque@tucasamas.com','$2a$12$RPhYxCjUzjPJOYGOTowr7eRmf.rNOVCJAKOuhHzUgdcHQSE9RrRT2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"DANIEL GUILLERMO DEL BOSQUE VILLAREAL","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dgdelbosque@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d7345e5b-3229-4b47-b6d3-3bbba3fa4f64','authenticated','authenticated','mtolosa@tucasamas.com','$2a$12$ItJJ0wDpCJ05o8U15.dewOTN3fUiScMidqM0bx5.N77A2TzAE0THC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"MIGUEL TOLOSA","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mtolosa@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','7ce4a8f3-28ee-4095-a312-789f46ec8844','authenticated','authenticated','acavazos@tucasamas.com','$2a$12$Yr3HUhJIijrzz9CruG0ScuJXuIHlpoaEIOpp3eQm7aZ.ez1hVQ69K',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"MARIA ANTONIETA CAVAZOS RODRIGUEZ","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='acavazos@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='7ce4a8f3-28ee-4095-a312-789f46ec8844';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1ebd4194-4740-4127-956a-485dc0fee995','authenticated','authenticated','choferescobedo@tucasamas.com','$2a$12$qA.RkFI1eD56tTyXduohKOaB7X6tHIOZDBlVEs/OjclMFCMuTvnUi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Chofer Escobedo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='choferescobedo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','98e5eab2-08dd-4ffa-9d1b-070aaafbc23d','authenticated','authenticated','egonzalez@tucasamas.com','$2a$12$8Pq5s6XUTLyVsouqWzL7EuVQFOHg7TkeNHPkQaN4kEIceM7I1bFba',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"EMMA EVELYN GONZALEZ PENILLA","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='egonzalez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','856a1959-29dc-4ea9-822b-713dd283bd94','authenticated','authenticated','holivares@tucasamas.com','$2a$12$j5uZUL600HD3JMSsY7lsUuldyOSFcUxef2WLh3OchIy4uoE0YApUe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hugo Enrique Olivares carretero","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='holivares@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','62f48092-e4e7-4286-aeb9-711746d01644','authenticated','authenticated','ksoto@tucasamas.com','$2a$12$txdpI/S1QQ9k2i7YSM/aJ.hxyH1auXb0wpKnrq61Z./szkH/VzBe2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Karen Soto Ordoñez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ksoto@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','fe7eb8be-8034-407a-a01c-18011181f97d','authenticated','authenticated','mcarrillo@tucasamas.com','$2a$12$NlKvltvygRnaNFi/X7vJz.EGInAgeqU5S.JSwdvvtCfKNmuMj9g4a',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Mauricio Sebastian Carrillo Mosqueda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mcarrillo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='fe7eb8be-8034-407a-a01c-18011181f97d';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2e929c65-6a98-4743-8812-c8aad3a3411c','authenticated','authenticated','aarellano@tucasamas.com','$2a$12$p8F.NLb46URLvZA9NX6gDe7E5SsGILfPLH23LNanifigRkuqmMNBe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alexis Arellano","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aarellano@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','71c3a2c4-b917-4f9f-ab08-9a58e68b2b70','authenticated','authenticated','rcuevas@tucasamas.com','$2a$12$ykxsbTJNX8FFyU/lfAS.UO33OKQ2o8pz5EwEBbeO4n2HfOnjedOti',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ramiro Cuevas de la Cerda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rcuevas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='71c3a2c4-b917-4f9f-ab08-9a58e68b2b70';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dcb44a8e-cec3-49b3-9c62-059224da110c','authenticated','authenticated','kramirez@tucasamas.com','$2a$12$3LiSsGlIVNDRFZgPV.X4pOwn73F0ia.BtJ2fU95b8QL7T6rv9mDv2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Karen Arely Ramirez Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='kramirez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9e889af1-4ddd-4e8f-811a-10952fbf06c9','authenticated','authenticated','azertuche@tucasamas.com','$2a$12$rhHLCMvgvYpA82ZxnWRmT.CfNKTODzADOrX84PL/96Fa1xeh9CMam',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Angeles Zertuche","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='azertuche@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','de03d409-b826-40da-8887-7dc44b93eed6','authenticated','authenticated','jelizondo@tucasamas.com','$2a$12$s5W0oh5a0MBJvEh9d2NneewQlXG3wzJVzJuNrTIHWM/EhijGqWFZK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jesus Elizondo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jelizondo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3cb11f7c-b6b0-4477-aba7-9f305f5431d9','authenticated','authenticated','elopez@tucasamas.com','$2a$12$m2iByuxq52p5Kgux.ccN3Onof7R/L02GgKKKEyJhQjfV0WBHNO6d.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"CESAR EDUARDO LOPEZ","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='elopez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3ad2a206-f061-4c6a-a7bf-2f21e51020f6','authenticated','authenticated','lsida@tucasamas.com','$2a$12$EEAmzWD0Z2Ur/7pZv/VaRO4lqNlS3vTD7CxblnQ1wnUepmuS5r9NS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Lina Fernanda Sida González","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lsida@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a95da032-b428-413d-8c23-f5270ad17873','authenticated','authenticated','hgonzalez@tucasamas.com','$2a$12$Xe5MNEPcBsb.chq3mnfesOJQeCLJsS5zSiVgqTOyaJh3wSPTQ5xLK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"HECTOR GONZALEZ CARRILLO","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hgonzalez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','23941950-4990-495c-97a3-7edf2635b2d9','authenticated','authenticated','ddelbosque@tucasamas.com','$2a$12$CzqWvo305avPaH2FKGSHVug/Y.8pA/3ETn8u5uGsZPCpedpvrjq/m',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Daniel Eduardo Del Bosque Corella","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ddelbosque@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','c70ee128-4ff8-4d36-a8f9-87a404f8de12','authenticated','authenticated','yescamilla@tucasamas.com','$2a$12$v2EADLdrC.UT.e2f6KN9PuJkcIMConQzOq5ua0MxlQKjhkNhCkBtW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Yessica Marlen Escamilla Franco","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='yescamilla@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','eaef856e-189a-43cd-abd2-7eed595e8519','authenticated','authenticated','nsalinas@tucasamas.com','$2a$12$CRlxXMLN7ZkauBGEsDeM4uVciHPS4k9ZV2xtn9AuCvAFR4nPGQV82',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Nereo Francisco Salinas Alvizo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='nsalinas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','19a7b5b5-7e48-4dae-80c4-199f1c82b2d8','authenticated','authenticated','sluna@tucasamas.com','$2a$12$qZ./qdSaLPw8B24nl2g1Ve8DEEQQq6MtiTCqKmhjeWkPitu5oiZqy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Saúl Alejandro Luna Ibarra","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='sluna@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','defeb082-772c-44c7-accf-91586e6cd2cb','authenticated','authenticated','dmartinez@tucasamas.com','$2a$12$c3FIDgOH.oN8NquRd093YuIdLB.5i3Nlhid.UjU5XMtY1iJRbjHv6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"David Martínez Torres","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dmartinez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;