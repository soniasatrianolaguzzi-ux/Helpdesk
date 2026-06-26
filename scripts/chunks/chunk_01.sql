WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a0a55187-7d9f-4891-b066-d92ebcfd0fcb','authenticated','authenticated','mramirez@tucasamas.com','$2a$12$7WNnG7bJrkIjjCnjN4ViRukyXgUUEr2h3eiBO8kHwrxJjCKMGZmXK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Maikol Ramirez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mramirez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3f0e6fea-4b83-4fe6-ac81-ad5b25766845','authenticated','authenticated','pzuniga@tucasamas.com','$2a$12$/kq7p4vNtu9OvM6SKzEpI.ODpiBortuzhsKNcDn5R75ciMx8noxMa',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Pedro Zuniga","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='pzuniga@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9a32eab2-8dce-4cff-b5c9-0b1521c23088','authenticated','authenticated','gdoria@tucasamas.com','$2a$12$pEIgXdefUBArLfxAr6RYeOFxA/w53pPRK6QALD4zZQmo9N7a0Nd2i',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Gerardo Doria","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='gdoria@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','f908303a-278c-42ea-8212-4eb67cd9724d','authenticated','authenticated','jespinosa@tucasamas.com','$2a$12$Pgv8ZauPOUUb34zpuIlKEu99B/EgtLFVo9t3bC1JSsO1sayJm4mSC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jareth Espinosa","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jespinosa@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d49acad7-6194-4e1c-a463-4792957ef895','authenticated','authenticated','macruz@tucasamas.com','$2a$12$F.7IVx1A8.0n4BYSL5nxru25M8rj2nCbFsLPxszqCJM6z8pMcMq2O',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Marco Cruz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='macruz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','99fccbf2-39aa-405d-88f7-ed2cf4f4e451','authenticated','authenticated','almacen@tucasamas.com','$2a$12$y862FsTciz5rC.PChx.r8e84drEeKaAxWS1nR3pmZc.p4.r0aEgL2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Almacen Central","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='almacen@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','4a33b16c-d503-425f-a796-1dd6c95fa01a','authenticated','authenticated','fjimenez@tucasamas.com','$2a$12$Xva9u4U2dI.0V9ZcLvZ9BeF5a9H/rUzyBMhNxNsI0Qq2VVNQi4qyO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Francisco Jimenez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='fjimenez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='4a33b16c-d503-425f-a796-1dd6c95fa01a';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ac8e0ee3-9288-42ce-becb-3c46da49f3df','authenticated','authenticated','ngarcia@tucasamas.com','$2a$12$XJHfzbiQ6TrKcFLX.QbbiOJC4J4JSypfrrYZ4iaN1vICr7ayHKeSS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Nancy Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ngarcia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='ac8e0ee3-9288-42ce-becb-3c46da49f3df';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8f20ff55-2b91-450a-9130-fa96eb423f55','authenticated','authenticated','shernandez@tucasamas.com','$2a$12$zg3vPlpXnfy2R3h6INbA8uR4/7XrgBK4smLe8gSfH6Ys3LgjPbiBi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Selene Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='shernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','80f8e570-b3fd-49ab-b441-1549b190b766','authenticated','authenticated','nmartinez@tucasamas.com','$2a$12$46WcZeLJahgrqfbvMqn96u4qJZiV3kWM7Yubm2s7cnrgcEMVi.PDy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Norma Elena Martinez Torres","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='nmartinez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','eeb00ba8-539e-404f-ba5b-79896aaeb7e7','authenticated','authenticated','tgonzalez@tucasamas.com','$2a$12$OVUMFTMy6aYEZSUswZY2me8SBsWJoRaUxZF8QhTRBuh7ekxbQGIuu',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Teresa Gonzalez Gonzalez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='tgonzalez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8ac94d76-ac54-403d-ac33-1815f700a2ac','authenticated','authenticated','bmartinez@tucasamas.com','$2a$12$tRpQecaxO..USdFh.ih3GeblF7hNwZmuoNnxIozNI4lZSmzrXeD46',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Bertha Alicia Martinez Araiz","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='bmartinez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dfa25330-d25a-47c6-9c75-010b7aebaa4c','authenticated','authenticated','cgonzalez@tucasamas.com','$2a$12$/68iLvgoeZZHVM1cO07A6uKSHFMwsHEx0f16ghvJc4pbVY8.vciDO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Cinthya Maribel Gonzalez Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='cgonzalez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','28bd9dbd-548e-4020-a021-8aa2c130b9ba','authenticated','authenticated','hduron@tucasamas.com','$2a$12$Vp/Eg1uF6szv3nqQOiA8H.36Ukp5ZxhkcgzDqX3mMVkLHaUkA2ewq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hugo Gabriel Duron Peñaflor","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hduron@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3fc2ccf6-4b2a-45e8-8669-9862198f4c3f','authenticated','authenticated','mlramirez@tucasamas.com','$2a$12$WfFybvOxCOxpQDekE/KzqOjStul/WMsSLCoQTlyU.tXxQlQU9ILL2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Magda Lucero Maribel Ramirez Gonzalez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mlramirez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ebec91dd-11f8-4921-9d1d-4fcbde42ce52','authenticated','authenticated','agallegos@tucasamas.com','$2a$12$SgegpxP6OVwzoTGb4JKeJORDFRwLUoLp8f2FqFGygH5DlduLAXGpe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Alejandro Gallegos","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='agallegos@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9be12fbd-539f-4587-ba14-5ebe651f2c85','authenticated','authenticated','chernandez@tucasamas.com','$2a$12$fw8Pv.GrmXDZbeiIHTkQU.2ka.0xItnVg7sSljmii5RH3CoJgVAPq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Carlos Hernandez Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='chernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','45a245ab-e49e-4d2f-b916-f97a4ac859d7','authenticated','authenticated','aflores@tucasamas.com','$2a$12$vAvkcdmiR3edFa85D7RtIuOCNr1LuAZQvMbjY6MGFa9l9pt2J0JwS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Armando Flores","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aflores@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','7533e85e-e30f-4437-8347-256de5d4c6fc','authenticated','authenticated','ihernandez@tucasamas.com','$2a$12$8e5mL8kK68dYNlrxBnKvteQ3Z1D3ncomrRoSVGhmzZq7a5BQh.Poe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"IRENE JOSEFINA HERNANDEZ OVIEDO","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ihernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','3b8f0466-34f5-4240-9982-a02472b93286','authenticated','authenticated','rcontreras@tucasamas.com','$2a$12$GP2jxjs/Lax2Je20iVR/uegB8ers89C8/NCucfuHFhJ5T/uRFddc.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"ROMEO CONTRERAS","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rcontreras@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='3b8f0466-34f5-4240-9982-a02472b93286';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','880381ff-71e7-407b-874a-03742e07a994','authenticated','authenticated','projas@tucasamas.com','$2a$12$AWISf6zV74B2GidtQZ0o.eNmUSUQetNhjkQAekB9vPVwK9bdFehy6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"PABLO ROJAS","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='projas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','0f1576a2-47ad-4cac-852c-a13a4b3e7347','authenticated','authenticated','jtrevino@tucasamas.com','$2a$12$zzckT/u.1Tu26xzuEmUKH.0nm1762T56T836hTCiY.swc0bcjx70i',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"JANETH TREVIÑO","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jtrevino@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','787f6ab9-ac82-4d22-b9d7-0deeebae4749','authenticated','authenticated','fmorales@tucasamas.com','$2a$12$ljsEG0isC.YFrVAA2p7tjuL3.rLijyMhoAUzBxS7YL2cuE2rnWYsG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"FABIOLA DE LEON MORALES","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='fmorales@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','b6e5fd6d-38f6-4a02-af3e-b57e63fd1af2','authenticated','authenticated','frojas@tucasamas.com','$2a$12$ffqn2Are5pI2WjGYyqLo3unE0hwmycAuFrjvc29c0V8YJrzdRv6pe',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"FERNANDO GONZALES","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='frojas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='b6e5fd6d-38f6-4a02-af3e-b57e63fd1af2';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d74077e4-6360-4a5e-8fde-e870c11abbd3','authenticated','authenticated','mvelazquez@tucasamas.com','$2a$12$SlmBnjFTelMjerb2SXO52OX8uJ3Rh2eKv4sHUsMjrtz9uhrUzwEKa',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Moises Velazquez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mvelazquez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','03e7794d-7896-4f70-b43b-a220cab1fa49','authenticated','authenticated','khernandez@tucasamas.com','$2a$12$QX/MFcijsmzLdemdfy8eLek08VW.liaKtrmRsFE6itMrT8H6VXdM6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Kevin Hernandez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='khernandez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','bc2982e4-1611-4f6b-8716-8a2137e746f8','authenticated','authenticated','mmendez@tucasamas.com','$2a$12$rwjwKlp0MRLGjHnDAURm1O/mVrTqc/qecBQsaupkNaaWQxHA4ix.u',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"MARISOL MENDEZ","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mmendez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','c003a9cc-ccb1-42ed-b494-ef1a1b8f390a','authenticated','authenticated','hrodriguez@tucasamas.com','$2a$12$esS6V/5U3S215CAtMgWYZOvc0E/34zguzYz7tKDv3eNWLj.AauKrm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Habid Alexis Rodriguez Cansino","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hrodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','80bbd3aa-e5d5-4bd6-baa6-a9612c9f6fc6','authenticated','authenticated','freyna@tucasamas.com','$2a$12$sc4whFX6qdD1kolI/BLFwO0zd9vDRci4PjWufzCxa5KPoVOUo6uJO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Francisco Jair ReynaEsparza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='freyna@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1ed15362-3563-4193-97d9-45884a281d16','authenticated','authenticated','hsanchez@tucasamas.com','$2a$12$xfTYLjVHSMEaqhGuGTcp5eYJk9BZck2CcI/w5EEMi57yBmxZvbVye',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hugo Israel Sanchez Barron","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hsanchez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='1ed15362-3563-4193-97d9-45884a281d16';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','f615018e-56a6-4a56-aafd-8cb0135062bc','authenticated','authenticated','gjcaferino@tucasamas.com','$2a$12$3zJ1vkZbjeKAuHzem11N0u1.kZOiRcOoK957xAbuBI8rTer9Gddy.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Gerardo De Jesus Caferino Carranza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='gjcaferino@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','6f547149-5490-4a6b-bee9-7905a53da7d0','authenticated','authenticated','enefate@tucasamas.com','$2a$12$x4lk34lrlha36B1QQyJst.QvgXq.kI9TuccJgzpF.Xw6dwZbXeVc2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Elizeth Nafate Espinoza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='enefate@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9f6b1834-8636-45e8-aad5-13c5aac9c0a9','authenticated','authenticated','kavila@tucasamas.com','$2a$12$RoEvIXtK8G8bmt.QjVmFyuCIipF.tcpGphGxDPnjgp3cH2EReBmLm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Karla Carolina Avila Urbina","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='kavila@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='9f6b1834-8636-45e8-aad5-13c5aac9c0a9';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','dd0ed474-bc44-4abf-954b-4a051165b626','authenticated','authenticated','jgonzalez@tucasamas.com','$2a$12$cWYaewoET/ucDs7eUrsYhOLC/H1b/ZQMLx39OwNm0EobWU/DxXV56',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Manuel Gonzalez Servin","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jgonzalez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='dd0ed474-bc44-4abf-954b-4a051165b626';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','917f1121-6fd0-4e65-8532-50310aded085','authenticated','authenticated','jjimenez@tucasamas.com','$2a$12$/fFl0yGBZnTdYJtABZQ3Y.wFgirqC1lFVt9epELxWpMa7LbFQY3aG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jose Francisco Jimenez Lucio","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jjimenez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','56a03c96-8566-49a3-8a30-f38256604fc5','authenticated','authenticated','vrodriguez@tucasamas.com','$2a$12$KRcBFCxOJRtAmM6BDuLn9OXtpFgD66oC.nQptvcs7dtYxN9e06bAO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Valeria Paola Rodriguez Ascacio","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='vrodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','597c9276-7b10-4184-9cfa-a77447cbf229','authenticated','authenticated','cpuente@tucasamas.com','$2a$12$RTX16WIpJeG8Xtk/i3sYfumasjGsr2CmM3ohZMCaWXwPBbSNR3Iqy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Carlos Puente","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='cpuente@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','1b1fa0b3-2f4d-444d-a5b8-bd45d6b41961','authenticated','authenticated','trobledo@tucasamas.com','$2a$12$Omp2Kf2aDxtcMiHZCp7IwueOVtk7wLnIxpSHCrKj0N3XPn.7kjWJ2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Teresa Robledo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='trobledo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','54ebccf5-98b0-4b26-872b-252b0d8dbe0a','authenticated','authenticated','glopez@tucasamas.com','$2a$12$d8i5/hE4ZQXUA5KYpdx6IOrZeheofjnpX4QKeaFSnp013s.297f4C',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Genaro Lopez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='glopez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ca6c29af-7da3-4ec6-acdd-401596252912','authenticated','authenticated','dsoria@tucasamas.com','$2a$12$LR4qDS.NDL/CcfnePABoZetwRb4eZSetsfsCLHta.MawVEbrs.9PW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Daniel Soria","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dsoria@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;