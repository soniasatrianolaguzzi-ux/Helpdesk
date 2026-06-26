-- Importación de usuarios desde red_central.dbo.users
-- Genera UUID por usuario, inserta en auth.users + auth.identities
-- El trigger on_auth_user_created creará el row en public.profiles
-- Idempotente: usa ON CONFLICT (email) DO NOTHING

BEGIN;

-- Maikol Ramirez <mramirez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c268162f-f925-4c19-a899-7fb8b3a71bb9', 'authenticated', 'authenticated', 'mramirez@tucasamas.com',
    '$2a$12$7WNnG7bJrkIjjCnjN4ViRukyXgUUEr2h3eiBO8kHwrxJjCKMGZmXK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Maikol Ramirez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mramirez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Pedro Zuniga <pzuniga@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4b594b72-8f67-4483-a969-85c83bc4d922', 'authenticated', 'authenticated', 'pzuniga@tucasamas.com',
    '$2a$12$/kq7p4vNtu9OvM6SKzEpI.ODpiBortuzhsKNcDn5R75ciMx8noxMa', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Pedro Zuniga","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'pzuniga@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Gerardo Doria <gdoria@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '914433be-319a-4b5e-9544-247756b2d64f', 'authenticated', 'authenticated', 'gdoria@tucasamas.com',
    '$2a$12$pEIgXdefUBArLfxAr6RYeOFxA/w53pPRK6QALD4zZQmo9N7a0Nd2i', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Gerardo Doria","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'gdoria@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jareth Espinosa <jespinosa@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '007c1670-b32c-496f-b1bc-6a56a3f563f7', 'authenticated', 'authenticated', 'jespinosa@tucasamas.com',
    '$2a$12$Pgv8ZauPOUUb34zpuIlKEu99B/EgtLFVo9t3bC1JSsO1sayJm4mSC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jareth Espinosa","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jespinosa@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Marco Cruz <macruz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5224cbbc-e7f0-4b37-9b2b-05b8490ef607', 'authenticated', 'authenticated', 'macruz@tucasamas.com',
    '$2a$12$F.7IVx1A8.0n4BYSL5nxru25M8rj2nCbFsLPxszqCJM6z8pMcMq2O', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Marco Cruz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'macruz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Almacen Central <almacen@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'eca5afde-7bf0-4bdd-b713-5c986203c577', 'authenticated', 'authenticated', 'almacen@tucasamas.com',
    '$2a$12$y862FsTciz5rC.PChx.r8e84drEeKaAxWS1nR3pmZc.p4.r0aEgL2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Almacen Central","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'almacen@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Francisco Jimenez <fjimenez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2fbcb504-b515-4772-a23b-77849952d790', 'authenticated', 'authenticated', 'fjimenez@tucasamas.com',
    '$2a$12$Xva9u4U2dI.0V9ZcLvZ9BeF5a9H/rUzyBMhNxNsI0Qq2VVNQi4qyO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Francisco Jimenez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'fjimenez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '2fbcb504-b515-4772-a23b-77849952d790';

-- Nancy Garcia <ngarcia@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0bf0658c-efe1-4431-bcea-07b18168fd0e', 'authenticated', 'authenticated', 'ngarcia@tucasamas.com',
    '$2a$12$XJHfzbiQ6TrKcFLX.QbbiOJC4J4JSypfrrYZ4iaN1vICr7ayHKeSS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Nancy Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ngarcia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '0bf0658c-efe1-4431-bcea-07b18168fd0e';

-- Selene Hernandez <shernandez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '9c0c8006-e84c-4c2a-a387-4495c133dcdf', 'authenticated', 'authenticated', 'shernandez@tucasamas.com',
    '$2a$12$zg3vPlpXnfy2R3h6INbA8uR4/7XrgBK4smLe8gSfH6Ys3LgjPbiBi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Selene Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'shernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Norma Elena Martinez Torres <nmartinez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '896d8a06-332a-41c0-b7d5-70e839724d5e', 'authenticated', 'authenticated', 'nmartinez@tucasamas.com',
    '$2a$12$46WcZeLJahgrqfbvMqn96u4qJZiV3kWM7Yubm2s7cnrgcEMVi.PDy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Norma Elena Martinez Torres","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'nmartinez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Teresa Gonzalez Gonzalez <tgonzalez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '9065be96-c942-4218-aa09-dc28885d2db8', 'authenticated', 'authenticated', 'tgonzalez@tucasamas.com',
    '$2a$12$OVUMFTMy6aYEZSUswZY2me8SBsWJoRaUxZF8QhTRBuh7ekxbQGIuu', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Teresa Gonzalez Gonzalez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'tgonzalez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Bertha Alicia Martinez Araiz <bmartinez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '15ff7e0e-d469-4280-a41a-8db3a299184f', 'authenticated', 'authenticated', 'bmartinez@tucasamas.com',
    '$2a$12$tRpQecaxO..USdFh.ih3GeblF7hNwZmuoNnxIozNI4lZSmzrXeD46', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Bertha Alicia Martinez Araiz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'bmartinez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Cinthya Maribel Gonzalez Garcia <cgonzalez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1b191fcc-a054-453d-8e8e-c2bf2e637bdd', 'authenticated', 'authenticated', 'cgonzalez@tucasamas.com',
    '$2a$12$/68iLvgoeZZHVM1cO07A6uKSHFMwsHEx0f16ghvJc4pbVY8.vciDO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Cinthya Maribel Gonzalez Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'cgonzalez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hugo Gabriel Duron Peñaflor <hduron@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '03fda5d0-5d14-4e65-aea3-b36575dfab44', 'authenticated', 'authenticated', 'hduron@tucasamas.com',
    '$2a$12$Vp/Eg1uF6szv3nqQOiA8H.36Ukp5ZxhkcgzDqX3mMVkLHaUkA2ewq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hugo Gabriel Duron Peñaflor","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hduron@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Magda Lucero Maribel Ramirez Gonzalez <mlramirez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f7e0d5c7-2c2f-4055-b74f-a4f3175884f0', 'authenticated', 'authenticated', 'mlramirez@tucasamas.com',
    '$2a$12$WfFybvOxCOxpQDekE/KzqOjStul/WMsSLCoQTlyU.tXxQlQU9ILL2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Magda Lucero Maribel Ramirez Gonzalez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mlramirez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Alejandro Gallegos <agallegos@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ae6fd5b0-6123-4ad4-b485-01519fad187b', 'authenticated', 'authenticated', 'agallegos@tucasamas.com',
    '$2a$12$SgegpxP6OVwzoTGb4JKeJORDFRwLUoLp8f2FqFGygH5DlduLAXGpe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alejandro Gallegos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'agallegos@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Carlos Hernandez Hernandez <chernandez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8c8c99cd-d083-4aeb-aacd-e69f00c93eba', 'authenticated', 'authenticated', 'chernandez@tucasamas.com',
    '$2a$12$fw8Pv.GrmXDZbeiIHTkQU.2ka.0xItnVg7sSljmii5RH3CoJgVAPq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Carlos Hernandez Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'chernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Armando Flores <aflores@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'fd91f578-7306-46dc-8b0b-acf5a0642878', 'authenticated', 'authenticated', 'aflores@tucasamas.com',
    '$2a$12$vAvkcdmiR3edFa85D7RtIuOCNr1LuAZQvMbjY6MGFa9l9pt2J0JwS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Armando Flores","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aflores@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- IRENE JOSEFINA HERNANDEZ OVIEDO <ihernandez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'bd67babd-e472-4cc7-ade9-c190107a8153', 'authenticated', 'authenticated', 'ihernandez@tucasamas.com',
    '$2a$12$8e5mL8kK68dYNlrxBnKvteQ3Z1D3ncomrRoSVGhmzZq7a5BQh.Poe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"IRENE JOSEFINA HERNANDEZ OVIEDO","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ihernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- ROMEO CONTRERAS <rcontreras@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '055fd5e2-bed5-4bba-95c4-36632cca1684', 'authenticated', 'authenticated', 'rcontreras@tucasamas.com',
    '$2a$12$GP2jxjs/Lax2Je20iVR/uegB8ers89C8/NCucfuHFhJ5T/uRFddc.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"ROMEO CONTRERAS","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rcontreras@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '055fd5e2-bed5-4bba-95c4-36632cca1684';

-- PABLO ROJAS <projas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a9548198-eaa2-4dc9-a90b-3c0174b06688', 'authenticated', 'authenticated', 'projas@tucasamas.com',
    '$2a$12$AWISf6zV74B2GidtQZ0o.eNmUSUQetNhjkQAekB9vPVwK9bdFehy6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"PABLO ROJAS","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'projas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- JANETH TREVIÑO <jtrevino@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4ba71737-5dc7-4f8b-b6ca-28b7924d5343', 'authenticated', 'authenticated', 'jtrevino@tucasamas.com',
    '$2a$12$zzckT/u.1Tu26xzuEmUKH.0nm1762T56T836hTCiY.swc0bcjx70i', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"JANETH TREVIÑO","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jtrevino@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- FABIOLA DE LEON MORALES <fmorales@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4b16f28e-e14d-4dd3-abff-dc9b972dd75b', 'authenticated', 'authenticated', 'fmorales@tucasamas.com',
    '$2a$12$ljsEG0isC.YFrVAA2p7tjuL3.rLijyMhoAUzBxS7YL2cuE2rnWYsG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"FABIOLA DE LEON MORALES","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'fmorales@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- FERNANDO GONZALES <frojas@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '19ea6a22-1f51-43c9-aa02-ce627ef25ec5', 'authenticated', 'authenticated', 'frojas@tucasamas.com',
    '$2a$12$ffqn2Are5pI2WjGYyqLo3unE0hwmycAuFrjvc29c0V8YJrzdRv6pe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"FERNANDO GONZALES","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'frojas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '19ea6a22-1f51-43c9-aa02-ce627ef25ec5';

-- Moises Velazquez <mvelazquez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '806cbbc5-dfc9-42b0-982f-7914f2af4afe', 'authenticated', 'authenticated', 'mvelazquez@tucasamas.com',
    '$2a$12$SlmBnjFTelMjerb2SXO52OX8uJ3Rh2eKv4sHUsMjrtz9uhrUzwEKa', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Moises Velazquez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mvelazquez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Kevin Hernandez <khernandez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '42f4f462-2f40-4584-8cce-41262c05a9d6', 'authenticated', 'authenticated', 'khernandez@tucasamas.com',
    '$2a$12$QX/MFcijsmzLdemdfy8eLek08VW.liaKtrmRsFE6itMrT8H6VXdM6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Kevin Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'khernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- MARISOL MENDEZ <mmendez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1583a88f-5e50-439e-a7c7-c773455ec2fa', 'authenticated', 'authenticated', 'mmendez@tucasamas.com',
    '$2a$12$rwjwKlp0MRLGjHnDAURm1O/mVrTqc/qecBQsaupkNaaWQxHA4ix.u', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"MARISOL MENDEZ","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mmendez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Habid Alexis Rodriguez Cansino <hrodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '50539b6c-3ac8-41fa-936a-dbd80aaf2ea8', 'authenticated', 'authenticated', 'hrodriguez@tucasamas.com',
    '$2a$12$esS6V/5U3S215CAtMgWYZOvc0E/34zguzYz7tKDv3eNWLj.AauKrm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Habid Alexis Rodriguez Cansino","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hrodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Francisco Jair ReynaEsparza <freyna@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ea6cacdd-dbb3-43d1-9058-fd6557dcba45', 'authenticated', 'authenticated', 'freyna@tucasamas.com',
    '$2a$12$sc4whFX6qdD1kolI/BLFwO0zd9vDRci4PjWufzCxa5KPoVOUo6uJO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Francisco Jair ReynaEsparza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'freyna@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hugo Israel Sanchez Barron <hsanchez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '00ddced9-de41-44ab-84db-392424c79b10', 'authenticated', 'authenticated', 'hsanchez@tucasamas.com',
    '$2a$12$xfTYLjVHSMEaqhGuGTcp5eYJk9BZck2CcI/w5EEMi57yBmxZvbVye', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hugo Israel Sanchez Barron","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hsanchez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '00ddced9-de41-44ab-84db-392424c79b10';

-- Gerardo De Jesus Caferino Carranza <gjcaferino@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'deb0609b-0c14-4e43-958f-adf8da28f825', 'authenticated', 'authenticated', 'gjcaferino@tucasamas.com',
    '$2a$12$3zJ1vkZbjeKAuHzem11N0u1.kZOiRcOoK957xAbuBI8rTer9Gddy.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Gerardo De Jesus Caferino Carranza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'gjcaferino@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Elizeth Nafate Espinoza <enefate@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c322c61b-3fd6-4314-932c-14f219b49465', 'authenticated', 'authenticated', 'enefate@tucasamas.com',
    '$2a$12$x4lk34lrlha36B1QQyJst.QvgXq.kI9TuccJgzpF.Xw6dwZbXeVc2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Elizeth Nafate Espinoza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'enefate@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Karla Carolina Avila Urbina <kavila@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e9086d2a-7bd5-4f3d-9188-6d6ee0cbd2dd', 'authenticated', 'authenticated', 'kavila@tucasamas.com',
    '$2a$12$RoEvIXtK8G8bmt.QjVmFyuCIipF.tcpGphGxDPnjgp3cH2EReBmLm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Karla Carolina Avila Urbina","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'kavila@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'e9086d2a-7bd5-4f3d-9188-6d6ee0cbd2dd';

-- Juan Manuel Gonzalez Servin <jgonzalez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0f27e26b-7909-4a40-89b4-e206b89996ef', 'authenticated', 'authenticated', 'jgonzalez@tucasamas.com',
    '$2a$12$cWYaewoET/ucDs7eUrsYhOLC/H1b/ZQMLx39OwNm0EobWU/DxXV56', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Manuel Gonzalez Servin","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jgonzalez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '0f27e26b-7909-4a40-89b4-e206b89996ef';

-- Jose Francisco Jimenez Lucio <jjimenez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e3790647-5b99-43b6-b0c7-86e91a152498', 'authenticated', 'authenticated', 'jjimenez@tucasamas.com',
    '$2a$12$/fFl0yGBZnTdYJtABZQ3Y.wFgirqC1lFVt9epELxWpMa7LbFQY3aG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Francisco Jimenez Lucio","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jjimenez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Valeria Paola Rodriguez Ascacio <vrodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f46fc200-7af2-4b25-a67d-a0ad7b338351', 'authenticated', 'authenticated', 'vrodriguez@tucasamas.com',
    '$2a$12$KRcBFCxOJRtAmM6BDuLn9OXtpFgD66oC.nQptvcs7dtYxN9e06bAO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Valeria Paola Rodriguez Ascacio","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'vrodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Carlos Puente <cpuente@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '41100342-d54f-49b8-b392-2995bcb05105', 'authenticated', 'authenticated', 'cpuente@tucasamas.com',
    '$2a$12$RTX16WIpJeG8Xtk/i3sYfumasjGsr2CmM3ohZMCaWXwPBbSNR3Iqy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Carlos Puente","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'cpuente@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Teresa Robledo <trobledo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ae44aa35-933d-4f88-9230-3d0f1178e9f2', 'authenticated', 'authenticated', 'trobledo@tucasamas.com',
    '$2a$12$Omp2Kf2aDxtcMiHZCp7IwueOVtk7wLnIxpSHCrKj0N3XPn.7kjWJ2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Teresa Robledo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'trobledo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Genaro Lopez <glopez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '47b4e2f3-eb7a-4c9b-a1bc-73461a7e3ca2', 'authenticated', 'authenticated', 'glopez@tucasamas.com',
    '$2a$12$d8i5/hE4ZQXUA5KYpdx6IOrZeheofjnpX4QKeaFSnp013s.297f4C', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Genaro Lopez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'glopez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Daniel Soria <dsoria@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0e89bf73-5961-4ba6-b354-345880a97ff8', 'authenticated', 'authenticated', 'dsoria@tucasamas.com',
    '$2a$12$LR4qDS.NDL/CcfnePABoZetwRb4eZSetsfsCLHta.MawVEbrs.9PW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Daniel Soria","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dsoria@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hector Mata <hmata@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3355bc67-56e0-4ba6-aca9-3c51dd32e294', 'authenticated', 'authenticated', 'hmata@tucasamas.com',
    '$2a$12$sb8YlJ9QwX2Woiq4eLn1/uYVLe97mLdtCFmGP/glAr662E/5SM99i', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hector Mata","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hmata@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '3355bc67-56e0-4ba6-aca9-3c51dd32e294';

-- Mauricio Garcia <mgarcia@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '51aa2634-56d8-4476-bcd3-eb2a6b095b4d', 'authenticated', 'authenticated', 'mgarcia@tucasamas.com',
    '$2a$12$BcYK4n2DarhNfyNBAGVHieXmd92uKyvJ6b9FAF5cVAR61Btx3Hwvy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Mauricio Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mgarcia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '51aa2634-56d8-4476-bcd3-eb2a6b095b4d';

-- Orlando Cepeda <ocepeda@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4c439668-be76-497c-a2ef-ea886fcdd347', 'authenticated', 'authenticated', 'ocepeda@tucasamas.com',
    '$2a$12$enfho8hJ.dlPNuGaSyW5yOxxFhYzfSkXrvfB4MnH4EMtXmXVzx9i6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Orlando Cepeda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ocepeda@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '4c439668-be76-497c-a2ef-ea886fcdd347';

-- Alonso Chacon <achacon@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '115f61cd-81f3-4254-99dc-ad0471d12d99', 'authenticated', 'authenticated', 'achacon@tucasamas.com',
    '$2a$12$GMcG.GoDlbUf2mw2NrsL6eHSGHuAeP9kofRqYhGG0k2rhzyd/ouli', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alonso Chacon","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'achacon@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Garantias Juarez <garantiasjuarez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8a5dba5d-4384-4558-95b5-edcbb1ca3265', 'authenticated', 'authenticated', 'garantiasjuarez@tucasamas.com',
    '$2a$12$jBV5mWuO3Ca4vVFzw4bVqu5jl67hm7X3I2gI.1LktB8Hp.b1IVA6W', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Garantias Juarez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'garantiasjuarez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Francisco Vazquez <fvazquez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0a064e81-6e34-443a-8bbf-09fcd2412f35', 'authenticated', 'authenticated', 'fvazquez@tucasamas.com',
    '$2a$12$nUdOAnSLrYFpvjW9ScSvoe3baAIB5iy1exBpsuVXfFFnpwVpDQGVu', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Francisco Vazquez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'fvazquez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Angeles Robledo <arobledo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '17060d55-7042-4c2d-b185-e93a7fd58ee4', 'authenticated', 'authenticated', 'arobledo@tucasamas.com',
    '$2a$12$dGn85PPGJWvn1AOrFVQjk.GDBvW1bUGLbdKf/ARwWlpAhWISEVk2a', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Angeles Robledo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'arobledo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Garantias Escobedo <garantiasescobedo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '57e1c47f-f853-443b-a4ff-47194a1d7e14', 'authenticated', 'authenticated', 'garantiasescobedo@tucasamas.com',
    '$2a$12$F9vZQgtiSX6O0fOa36OBu.tHyewnT9YsyFrupoVIBOb3Bhw45YeEG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Garantias Escobedo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'garantiasescobedo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Chofer 1 <chofer1@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8f06e8d8-2c1a-4c4d-9e13-2138774f5f1a', 'authenticated', 'authenticated', 'chofer1@tucasamas.com',
    '$2a$12$VZAti8JlkL3hr1qU1EIKbudNhFhtxEM49MBzhcejC5YHA7H4KKiLe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Chofer 1","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'chofer1@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Juan Hernandez <jhernandez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f3734ea6-e407-4945-becf-4744d68736db', 'authenticated', 'authenticated', 'jhernandez@tucasamas.com',
    '$2a$12$lG/iWTpCA/HMJzirwOYfE.2zAwgc2SY/EOgV.JR9NtwQM95nMwEqG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jhernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Alejandro Daniel Leyva Martinez <amartinez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '88b77b4b-1bed-4afb-8a64-152fdc73cdbf', 'authenticated', 'authenticated', 'amartinez@tucasamas.com',
    '$2a$12$aBuM7eZeFoyaaCPt1O/GCeWOJd9aLgWS6.2qcILfLMnUpEkT17LKO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alejandro Daniel Leyva Martinez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'amartinez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Adrián Del Bosque Villarreal <adelbosque@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'dc159960-63fb-4497-9b39-704172970d97', 'authenticated', 'authenticated', 'adelbosque@tucasamas.com',
    '$2a$12$//Y3dP9HvI344BWmC/YKzuP.Jw0fcyOlH0.1YtAx.N5KJUwYd0tqC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Adrián Del Bosque Villarreal","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'adelbosque@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Gerardo De Jesus Ceferino Carranza <gceferino@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3dbfcd55-4034-4dca-b011-20659d1d2a0a', 'authenticated', 'authenticated', 'gceferino@tucasamas.com',
    '$2a$12$hOg2mg59yMiNsxw6dIpNAeJLAH6hIk2gSscLiXzxl9SNpRJClHt0m', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Gerardo De Jesus Ceferino Carranza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'gceferino@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '3dbfcd55-4034-4dca-b011-20659d1d2a0a';

-- Jose Alonso Chacon De La Rosa <jchacon@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '92e3f79c-a3a7-43a7-a9d0-6b5dd61db75f', 'authenticated', 'authenticated', 'jchacon@tucasamas.com',
    '$2a$12$OcGzQz8WKGLGitlm9h7WpOiUiiZXPIXCE6nhx.I0ySRLHZvYAFmYa', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Alonso Chacon De La Rosa","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jchacon@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '92e3f79c-a3a7-43a7-a9d0-6b5dd61db75f';

-- Rosa Selene Hernandez Ramos <rhernandez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '833333d5-d3cd-477f-b946-18f476e4599b', 'authenticated', 'authenticated', 'rhernandez@tucasamas.com',
    '$2a$12$CaI28OUh9yCtFuiiEx8hfeuv3E1D.UquXFWIY/XsAvKpxVhM0.ajq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rosa Selene Hernandez Ramos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rhernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '833333d5-d3cd-477f-b946-18f476e4599b';

-- Juan Francisco Vazquez Puente <jvazquez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c2ee481d-0196-4070-ac6f-fe867391f580', 'authenticated', 'authenticated', 'jvazquez@tucasamas.com',
    '$2a$12$R70VgrSK4pKmkRLf5IyqKO7X8nY1umi1Cu..UDZx/BfSkCWHxGxl2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Francisco Vazquez Puente","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jvazquez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'c2ee481d-0196-4070-ac6f-fe867391f580';

-- Cesar Orlando Lopez Cepeda <clopez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '29dc1730-ac2b-49c9-b8ac-8f0e2437b617', 'authenticated', 'authenticated', 'clopez@tucasamas.com',
    '$2a$12$gHgslVwXcaKvw1vPLfn58uiPETIZdMJbsIXz5S5E9AHeBR6NQM2GG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Cesar Orlando Lopez Cepeda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'clopez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '29dc1730-ac2b-49c9-b8ac-8f0e2437b617';

-- Maria De Los Angeles Robledo Morales <mrobledo@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f417ebe2-73eb-47ad-8fce-47ea8606278d', 'authenticated', 'authenticated', 'mrobledo@tucasamas.com',
    '$2a$12$gBrUqP1IPqgVdvwX.DMRSe8ie2HhGngo3kAynETozBLfKnBWn3UZS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Maria De Los Angeles Robledo Morales","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mrobledo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'f417ebe2-73eb-47ad-8fce-47ea8606278d';

-- LORENA RODRIGUEZ DAVID <lrodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4475bad7-dfac-44e4-8119-affbe9d3acc5', 'authenticated', 'authenticated', 'lrodriguez@tucasamas.com',
    '$2a$12$XW5GBz26X5VBLslsM5uYgOpu0cRcPJJOX/CrC/maNnhJyApEl5BgG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"LORENA RODRIGUEZ DAVID","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lrodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- DANIEL GUILLERMO DEL BOSQUE VILLAREAL <dgdelbosque@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4e602775-67a6-4d5f-9e45-4d742b2b1888', 'authenticated', 'authenticated', 'dgdelbosque@tucasamas.com',
    '$2a$12$RPhYxCjUzjPJOYGOTowr7eRmf.rNOVCJAKOuhHzUgdcHQSE9RrRT2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"DANIEL GUILLERMO DEL BOSQUE VILLAREAL","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dgdelbosque@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- MIGUEL TOLOSA <mtolosa@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '894a1c24-fbe7-42bd-8fd1-b2805c4dcda0', 'authenticated', 'authenticated', 'mtolosa@tucasamas.com',
    '$2a$12$ItJJ0wDpCJ05o8U15.dewOTN3fUiScMidqM0bx5.N77A2TzAE0THC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"MIGUEL TOLOSA","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mtolosa@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- MARIA ANTONIETA CAVAZOS RODRIGUEZ <acavazos@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '487c6fc7-ade9-4d0a-be0d-2bca884a4ef3', 'authenticated', 'authenticated', 'acavazos@tucasamas.com',
    '$2a$12$Yr3HUhJIijrzz9CruG0ScuJXuIHlpoaEIOpp3eQm7aZ.ez1hVQ69K', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"MARIA ANTONIETA CAVAZOS RODRIGUEZ","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'acavazos@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '487c6fc7-ade9-4d0a-be0d-2bca884a4ef3';

-- Chofer Escobedo <choferescobedo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0ab73bda-9d01-4192-8ddd-5fb6052886da', 'authenticated', 'authenticated', 'choferescobedo@tucasamas.com',
    '$2a$12$qA.RkFI1eD56tTyXduohKOaB7X6tHIOZDBlVEs/OjclMFCMuTvnUi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Chofer Escobedo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'choferescobedo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- EMMA EVELYN GONZALEZ PENILLA <egonzalez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '557decf2-b3f7-483d-b39d-e6e7f3cf3494', 'authenticated', 'authenticated', 'egonzalez@tucasamas.com',
    '$2a$12$8Pq5s6XUTLyVsouqWzL7EuVQFOHg7TkeNHPkQaN4kEIceM7I1bFba', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"EMMA EVELYN GONZALEZ PENILLA","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'egonzalez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hugo Enrique Olivares carretero <holivares@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '736822ac-d570-4f57-abed-72e5aba67a5b', 'authenticated', 'authenticated', 'holivares@tucasamas.com',
    '$2a$12$j5uZUL600HD3JMSsY7lsUuldyOSFcUxef2WLh3OchIy4uoE0YApUe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hugo Enrique Olivares carretero","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'holivares@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Karen Soto Ordoñez <ksoto@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0d4f6f0b-ca1e-4093-a52c-d943947ace65', 'authenticated', 'authenticated', 'ksoto@tucasamas.com',
    '$2a$12$txdpI/S1QQ9k2i7YSM/aJ.hxyH1auXb0wpKnrq61Z./szkH/VzBe2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Karen Soto Ordoñez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ksoto@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Mauricio Sebastian Carrillo Mosqueda <mcarrillo@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a863a1d8-bb08-4cc3-8d1c-6ebd63052428', 'authenticated', 'authenticated', 'mcarrillo@tucasamas.com',
    '$2a$12$NlKvltvygRnaNFi/X7vJz.EGInAgeqU5S.JSwdvvtCfKNmuMj9g4a', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Mauricio Sebastian Carrillo Mosqueda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mcarrillo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'a863a1d8-bb08-4cc3-8d1c-6ebd63052428';

-- Alexis Arellano <aarellano@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'de87996b-e36b-48fb-9d13-9f66ebcb6281', 'authenticated', 'authenticated', 'aarellano@tucasamas.com',
    '$2a$12$p8F.NLb46URLvZA9NX6gDe7E5SsGILfPLH23LNanifigRkuqmMNBe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alexis Arellano","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aarellano@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ramiro Cuevas de la Cerda <rcuevas@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '60982729-70f7-46ef-82df-bc4f7ecf0219', 'authenticated', 'authenticated', 'rcuevas@tucasamas.com',
    '$2a$12$ykxsbTJNX8FFyU/lfAS.UO33OKQ2o8pz5EwEBbeO4n2HfOnjedOti', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ramiro Cuevas de la Cerda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rcuevas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '60982729-70f7-46ef-82df-bc4f7ecf0219';

-- Karen Arely Ramirez Garcia <kramirez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '38ce37b0-7b28-40e3-b137-69aad31411c7', 'authenticated', 'authenticated', 'kramirez@tucasamas.com',
    '$2a$12$3LiSsGlIVNDRFZgPV.X4pOwn73F0ia.BtJ2fU95b8QL7T6rv9mDv2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Karen Arely Ramirez Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'kramirez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Angeles Zertuche <azertuche@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '567476ba-35b8-41bc-bd67-adc27efbf6e8', 'authenticated', 'authenticated', 'azertuche@tucasamas.com',
    '$2a$12$rhHLCMvgvYpA82ZxnWRmT.CfNKTODzADOrX84PL/96Fa1xeh9CMam', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Angeles Zertuche","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'azertuche@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jesus Elizondo <jelizondo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a6958d19-facf-45c0-8aa1-0a52a820d8c7', 'authenticated', 'authenticated', 'jelizondo@tucasamas.com',
    '$2a$12$s5W0oh5a0MBJvEh9d2NneewQlXG3wzJVzJuNrTIHWM/EhijGqWFZK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jesus Elizondo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jelizondo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- CESAR EDUARDO LOPEZ <elopez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e3bd2d66-981c-47e9-86bc-acebeca693a6', 'authenticated', 'authenticated', 'elopez@tucasamas.com',
    '$2a$12$m2iByuxq52p5Kgux.ccN3Onof7R/L02GgKKKEyJhQjfV0WBHNO6d.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"CESAR EDUARDO LOPEZ","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'elopez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Lina Fernanda Sida González <lsida@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'afa5366d-6aa6-4c8d-a622-f05ca95a4b33', 'authenticated', 'authenticated', 'lsida@tucasamas.com',
    '$2a$12$EEAmzWD0Z2Ur/7pZv/VaRO4lqNlS3vTD7CxblnQ1wnUepmuS5r9NS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Lina Fernanda Sida González","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lsida@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- HECTOR GONZALEZ CARRILLO <hgonzalez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '9dc9dadb-2491-4295-a4cc-2352868fd96c', 'authenticated', 'authenticated', 'hgonzalez@tucasamas.com',
    '$2a$12$Xe5MNEPcBsb.chq3mnfesOJQeCLJsS5zSiVgqTOyaJh3wSPTQ5xLK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"HECTOR GONZALEZ CARRILLO","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hgonzalez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Daniel Eduardo Del Bosque Corella <ddelbosque@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f80d292e-ec38-4da7-8a47-e6a16b329748', 'authenticated', 'authenticated', 'ddelbosque@tucasamas.com',
    '$2a$12$CzqWvo305avPaH2FKGSHVug/Y.8pA/3ETn8u5uGsZPCpedpvrjq/m', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Daniel Eduardo Del Bosque Corella","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ddelbosque@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Yessica Marlen Escamilla Franco <yescamilla@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1575f4eb-6e23-42e8-8aa8-2108725c328f', 'authenticated', 'authenticated', 'yescamilla@tucasamas.com',
    '$2a$12$v2EADLdrC.UT.e2f6KN9PuJkcIMConQzOq5ua0MxlQKjhkNhCkBtW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Yessica Marlen Escamilla Franco","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'yescamilla@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Nereo Francisco Salinas Alvizo <nsalinas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'aae65483-57c1-4617-b062-a4ad4e4fd28d', 'authenticated', 'authenticated', 'nsalinas@tucasamas.com',
    '$2a$12$CRlxXMLN7ZkauBGEsDeM4uVciHPS4k9ZV2xtn9AuCvAFR4nPGQV82', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Nereo Francisco Salinas Alvizo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'nsalinas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Saúl Alejandro Luna Ibarra <sluna@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'd20b356e-0b2c-4ce4-88aa-4bf9fc4036da', 'authenticated', 'authenticated', 'sluna@tucasamas.com',
    '$2a$12$qZ./qdSaLPw8B24nl2g1Ve8DEEQQq6MtiTCqKmhjeWkPitu5oiZqy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Saúl Alejandro Luna Ibarra","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'sluna@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- David Martínez Torres <dmartinez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '7d1ebec3-15ff-4b64-8adf-f9a3411b155a', 'authenticated', 'authenticated', 'dmartinez@tucasamas.com',
    '$2a$12$c3FIDgOH.oN8NquRd093YuIdLB.5i3Nlhid.UjU5XMtY1iJRbjHv6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"David Martínez Torres","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dmartinez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Lesly Marlene Limon Ramirez <llimon@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f2625460-1f2c-465f-96ca-9cf75d502dd7', 'authenticated', 'authenticated', 'llimon@tucasamas.com',
    '$2a$12$qUyWQlROqbneqMSDHJWrXuqVnEG78Ih/631Bl7/nCtwTBb33QkSPK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Lesly Marlene Limon Ramirez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'llimon@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Edson Luis Gutierrez de la Cruz <egutierrez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '78a55d05-ba1c-47b3-ba3c-a1b908d883e1', 'authenticated', 'authenticated', 'egutierrez@tucasamas.com',
    '$2a$12$gVtq.bJtXuymqdDQlq5/OeuAivv2xXGAq1c/5jzprcSObxsH6AKu2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Edson Luis Gutierrez de la Cruz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'egutierrez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Carlos Alberto Alvarez de Hoyos <calvarez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'bb26327a-ded8-47ce-9420-61c93e85c897', 'authenticated', 'authenticated', 'calvarez@tucasamas.com',
    '$2a$12$NDB5FcKKBnQXffuz4VQcCOarv1iThyGb3dAz281HFRJQqgq.dlINa', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Carlos Alberto Alvarez de Hoyos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'calvarez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Fabiola de León Morales <fleon@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8898165d-6723-4fe9-b6ca-08fffd1e84e3', 'authenticated', 'authenticated', 'fleon@tucasamas.com',
    '$2a$12$LyiqgHO/6J29NC0EcfRMG.rbgUvpwWL/6udW2q9TG81Hj4pV2iXsW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Fabiola de León Morales","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'fleon@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '8898165d-6723-4fe9-b6ca-08fffd1e84e3';

-- Stephanie Denis Ibarra Flores <sibarra@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '769c462b-58e3-4514-8996-5d5d0a367002', 'authenticated', 'authenticated', 'sibarra@tucasamas.com',
    '$2a$12$MDtSTQz.L10j3p520m20XObs9aqJyZRkYeSuZhXEss.8qGhlNzckO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Stephanie Denis Ibarra Flores","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'sibarra@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Carlos Brian Rodriguez Galindo <crodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '22b86931-5f9d-40e9-8931-71507cacce81', 'authenticated', 'authenticated', 'crodriguez@tucasamas.com',
    '$2a$12$OavdCt3dOGL/drtAryq1A.Qgr50wtF9ftn5dWIYjFUPrIuK6q3GKm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Carlos Brian Rodriguez Galindo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'crodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Karen Damaris Rojo Herrera <krojo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8ee89970-2f28-46a1-a1c4-59c8e6616a98', 'authenticated', 'authenticated', 'krojo@tucasamas.com',
    '$2a$12$UJlcodAe0Q/fudzM73FCoedgky2kOQVpTOEcldkX8fqJ9XWHybIFW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Karen Damaris Rojo Herrera","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'krojo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Misael Lopez <mlopez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8bc12f33-836c-431a-90b1-e535f2bc1844', 'authenticated', 'authenticated', 'mlopez@tucasamas.com',
    '$2a$12$hwjYzENDGfL4mQieVGZSNOuo07ulNVvJpqslxPpqQZhn94TFWoKru', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Misael Lopez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mlopez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Rogelio Rocha <rrocha@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b828fe37-df60-4b8d-8016-3d1bd9318f0e', 'authenticated', 'authenticated', 'rrocha@tucasamas.com',
    '$2a$12$jCdKbNil3JolnhVMVlt9beB8fhAxsMkUxfjTpFaK1SnjQ5GcehZVK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rogelio Rocha","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rrocha@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Maria Teresa Rodriguez Palacios <mpalacios@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '25f32d05-4851-4ea1-88e8-62f8bd5c72e4', 'authenticated', 'authenticated', 'mpalacios@tucasamas.com',
    '$2a$12$EEAmzWD0Z2Ur/7pZv/VaRO4lqNlS3vTD7CxblnQ1wnUepmuS5r9NS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Maria Teresa Rodriguez Palacios","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mpalacios@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jorge Luis Melendrez Pacheco <jmelendrez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0a3fd541-9cff-46aa-86bd-bef33d9c0c48', 'authenticated', 'authenticated', 'jmelendrez@tucasamas.com',
    '$2a$12$sGNRVqTxV2TBZ.DY3nJMROXzUR6xDSPMtSo0luChVgaHGPftLfRje', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jorge Luis Melendrez Pacheco","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jmelendrez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ruber Barragan <rbarragan@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5ca802dc-0071-491c-b793-7adb724b979f', 'authenticated', 'authenticated', 'rbarragan@tucasamas.com',
    '$2a$12$lTvat2..gURt.JGB7CGtCOyqjNgfniejV.M632WhJdDr1hwv6fT0i', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ruber Barragan","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rbarragan@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Karla Melissa Martinez Marroquin <kmartinez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e6fede48-adcc-44c6-b5fb-856786053332', 'authenticated', 'authenticated', 'kmartinez@tucasamas.com',
    '$2a$12$GtrpqsPEc4WyfTg5yimS/.S0zk4E96qai9GivtF4BCWMWpAzETfDO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Karla Melissa Martinez Marroquin","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'kmartinez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Nidia Paola Ramirez Diaz <nramirez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '46f499d7-c035-4abb-baf7-c609301ce737', 'authenticated', 'authenticated', 'nramirez@tucasamas.com',
    '$2a$12$8xnhc6PaBRHAh2c6ShZJN.BYJFghjsabqve/HYKzahllovbdaiide', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Nidia Paola Ramirez Diaz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'nramirez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Rosa Elvia Vazquez Carrillo <rvazquez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3f41b1bf-6f0b-48fc-89c9-bd0921c1eddd', 'authenticated', 'authenticated', 'rvazquez@tucasamas.com',
    '$2a$12$6KfQXrFRjhI47G6pXGznGeQMCOfwKiiss1j1V5SVokUsNPfMwnoI6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rosa Elvia Vazquez Carrillo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rvazquez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Fernando Acuña Guzman <facuna@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '92c74b47-5469-45b3-b654-f7ebdf6ef560', 'authenticated', 'authenticated', 'facuna@tucasamas.com',
    '$2a$12$zwmtKVcZs2ALXWN9sFv5Oub31N0YwA1enKiAYTjFDv5Jnje4OuaVW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Fernando Acuña Guzman","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'facuna@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Rosa Nelly Carreon Cortez <rcarreon@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1792af65-6940-4569-9e66-7d94b3bc3f14', 'authenticated', 'authenticated', 'rcarreon@tucasamas.com',
    '$2a$12$dXPOUC8sPGSUui1D1KW6me9DG3jzt4wqLPgL.Nesp7rX/MJHSTTSa', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rosa Nelly Carreon Cortez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rcarreon@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Antonio Torres Ruiz <atorres@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3d582f79-bcee-4bd8-8045-4028ed1a0374', 'authenticated', 'authenticated', 'atorres@tucasamas.com',
    '$2a$12$33QKa4NYqgMZWJFg1B33o.7KY.PwygVKsws0Wv5pEQxPEMYFaA2li', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Antonio Torres Ruiz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'atorres@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jorge Armando Caballero Santos <jcaballero@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '9cf2640a-c0a5-4369-bf6e-71d5e5ecc028', 'authenticated', 'authenticated', 'jcaballero@tucasamas.com',
    '$2a$12$UzW.0BFHSnWV0CnK/4aJDeEtcu6lfIu9IpB7VViGUusyhbdoCW7Pi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jorge Armando Caballero Santos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jcaballero@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Andres alejandro monita castillo <amonita@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '6cabcaae-462c-458b-b2d6-dec28f524fb8', 'authenticated', 'authenticated', 'amonita@tucasamas.com',
    '$2a$12$QHdJs17C4vgBcGrkRV/al.kTNCKJby0VFUNB8jJHTw55d9wpqVqwi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Andres alejandro monita castillo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'amonita@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Guillermina Acosta Ruiz <gacosta@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b9a8591d-e706-4d78-961b-3070f9e44ebe', 'authenticated', 'authenticated', 'gacosta@tucasamas.com',
    '$2a$12$TehCnaMGIoi4SPWtcgP9k.BXx609nFtXZLYOvvNxtuUhF/EY1KWUO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Guillermina Acosta Ruiz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'gacosta@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ilse Tamara Ramirez Muñoz <iramirez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '116a039a-6b1f-4305-81fe-c99d986cf4f3', 'authenticated', 'authenticated', 'iramirez@tucasamas.com',
    '$2a$12$BmwMBNc/0d6geeWDJq.BOueZTt4rGIeppRMyOTaf6SCBdR1DrWfpy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ilse Tamara Ramirez Muñoz","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'iramirez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jonathan Ramos <jramos@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4f7b3d76-f510-416e-92f7-ea6574ea6c6d', 'authenticated', 'authenticated', 'jramos@tucasamas.com',
    '$2a$12$Sx/rYRHytMG0fnRfxIr7q.aNEYb6K314dzro4wv5riE3cP/3LXv72', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jonathan Ramos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jramos@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Pamela Estefania Gamez Soto <psoto@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ebf27392-cb67-4498-857f-531e21bc85a6', 'authenticated', 'authenticated', 'psoto@tucasamas.com',
    '$2a$12$W80buRjvXO9EKvH.GdkWg.cKmQZG2Wmy9dOenld3B7ZW3cETU5fd.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Pamela Estefania Gamez Soto","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'psoto@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Omar Garcia <ogarcia@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c26562b6-16d1-4553-a069-4d364fb45712', 'authenticated', 'authenticated', 'ogarcia@tucasamas.com',
    '$2a$12$YQfqfhsGRWaoLIYzsmTxAu5PFKBaQ.1nPshxFJP0iNfO8gfyEWhlS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Omar Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ogarcia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Yasser Miguel Perez Palacio <yperez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ff0c4b5f-ba76-4f5d-9ca3-73442f4e17f5', 'authenticated', 'authenticated', 'yperez@tucasamas.com',
    '$2a$12$GHYtsX4PbygOHKdpRUUF6u/DXjjpf.DCeHyBPh5zMYWZjqvLuYCFC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Yasser Miguel Perez Palacio","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'yperez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Adan Aranda Flores <aaranda@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c4b6d93d-9868-4878-b435-703f4a026e94', 'authenticated', 'authenticated', 'aaranda@tucasamas.com',
    '$2a$12$YLIkzuIzPoracohbNEojKuoof9FlGLIhewnhyGzweMQUT0.ZUzIbu', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Adan Aranda Flores","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aaranda@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Daniel Rodriguez <drodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1993c44e-f728-4a51-87e8-c14848232850', 'authenticated', 'authenticated', 'drodriguez@tucasamas.com',
    '$2a$12$MOrZHFRGu7W/qf.9UizWlen4G97G/Q2mSB8x8prGzJXEfIkuupoq2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Daniel Rodriguez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'drodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Julio Guadalupe Espinoza Caballero <jgespinoza@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8fed2aaf-93f4-4b42-a7c7-b3e3be8994f0', 'authenticated', 'authenticated', 'jgespinoza@tucasamas.com',
    '$2a$12$sAa7bxYWsPKrDfW6Z095JeMijXQt464.wE9XGvZjw/zThe0Le/.VC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Julio Guadalupe Espinoza Caballero","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jgespinoza@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Juan Gutierrez <jugutierrez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b8f2557d-7154-4d87-bdfe-bc3c02499f53', 'authenticated', 'authenticated', 'jugutierrez@tucasamas.com',
    '$2a$12$xofzz0vexf7dl/9Ypch8GeE2Xreim.mmDY2IWX14yBIS4R0lO9GpK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Gutierrez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jugutierrez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Neider Ramirez <neramirez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '39d3a77c-3a8e-4d49-b912-36c292e3c4bc', 'authenticated', 'authenticated', 'neramirez@tucasamas.com',
    '$2a$12$iz2nzOxZR8W9BhwLEZDi1OW8xvww0GQM98yNGhFWjZKS6W2GeAf3O', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Neider Ramirez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'neramirez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Chris Elizabeth Zazueta Rodríguez <czazueta@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ad6096ae-eb15-4bb3-bb96-67670423f7b8', 'authenticated', 'authenticated', 'czazueta@tucasamas.com',
    '$2a$12$Di7EWRali5NS3lxpgm9UlOwHEWTPdtmDyAYjEda2PgELvNInKSXWe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Chris Elizabeth Zazueta Rodríguez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'czazueta@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Aldo Peña Mata <apena@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c3df2a3a-c11f-4555-bbc0-21abb96984bc', 'authenticated', 'authenticated', 'apena@tucasamas.com',
    '$2a$12$QnGVB8zFL8iOgvLP.6cFSOpr0c738Oe.BuPmgDP6LSXBs9ehbnANi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Aldo Peña Mata","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'apena@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- José Eguia <jeguia@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '81e7473d-b5b7-44f7-9dbf-8483aedd0a4f', 'authenticated', 'authenticated', 'jeguia@tucasamas.com',
    '$2a$12$Ixm8laKRQbCS7H.qMQdbX.Tplw51PJAXBhbx2zw7SOvDKf96qfaJG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"José Eguia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jeguia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Juan Alberto Anaya Gonzalez <janaya@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c55a6663-a052-43dd-b9a9-2b54d465fcb9', 'authenticated', 'authenticated', 'janaya@tucasamas.com',
    '$2a$12$aS5K/ObXqa1ASZ/kNp7/1.U4eLrEpakdMf4WVbqk86Qx0WBGNNnZW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Alberto Anaya Gonzalez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'janaya@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Alejandro Zazueta Armenta <azazueta@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a78c8932-7154-466c-b818-65a3d33448a1', 'authenticated', 'authenticated', 'azazueta@tucasamas.com',
    '$2a$12$XAdHS0T0jKcaLkZCyKvE0uZgiaOoANQq7DUAGhML4KW744.K3k2Mq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alejandro Zazueta Armenta","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'azazueta@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Bazaldua <jbazaldua@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '527d6576-870d-49e1-ba5f-bb3e4619c85f', 'authenticated', 'authenticated', 'jbazaldua@tucasamas.com',
    '$2a$12$OaiJoYGGwpGXjGlBjnpW6..w.SdwKx2fwwMhhpZypXXEC2lgEMNsC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Bazaldua","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jbazaldua@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Arturo Guevara <aguevara@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3f1468a6-523c-484b-96de-a717a350ed9b', 'authenticated', 'authenticated', 'aguevara@tucasamas.com',
    '$2a$12$Ujfie5y5db6w2YsnbS7vJ.9tlURFoLD7ukdb6XHxAuj3LC9gtfAJG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Arturo Guevara","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aguevara@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Emmanuel Gallegos <jgallegos@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0ecf67a0-6cf8-4290-b3a8-2aa3808c5504', 'authenticated', 'authenticated', 'jgallegos@tucasamas.com',
    '$2a$12$xy3imrcUB512bJSjhq1FaelZh0Z4xAhs0TqCMIPeOR2bE0LYFxl0i', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Emmanuel Gallegos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jgallegos@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Daniela Vargas Cordero <dvargas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '93808dc8-c2ab-4b39-9592-948119a9012a', 'authenticated', 'authenticated', 'dvargas@tucasamas.com',
    '$2a$12$YR4e/5Pl.UXgEYKU.iuo3eYBGdVXxUxGUPgxN53wsg2NYW9Bw0UfG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Daniela Vargas Cordero","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dvargas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Emilio Rodriguez Alvarez <erodriguez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a7a474bf-6bd8-4bdd-94dd-a915dc594a6f', 'authenticated', 'authenticated', 'erodriguez@tucasamas.com',
    '$2a$12$G5Y4WwUIuCN71d8trgas.uwnIlwAJoJ56m76o..EH8elnnp.5U4ga', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Emilio Rodriguez Alvarez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'erodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'a7a474bf-6bd8-4bdd-94dd-a915dc594a6f';

-- Yeneri Zulema Ruiz González <yzulema@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8409ceef-8c93-45dc-b4a3-17920552bac4', 'authenticated', 'authenticated', 'yzulema@tucasamas.com',
    '$2a$12$nFwzUPFqU2l.cJUJtGzHyuV9s0A5Pu.9P4i1pkdnIe.kq6eZVuT.S', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Yeneri Zulema Ruiz González","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'yzulema@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- José Eduardo Mata Charles <jeduardo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '47391e06-75a2-490d-a0b9-3e0476662f7b', 'authenticated', 'authenticated', 'jeduardo@tucasamas.com',
    '$2a$12$iBm7k/ifGxvagvJMj.lFW.sCRxoEZiPHkXfX./B4umrtUon5Of9g2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"José Eduardo Mata Charles","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jeduardo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jorge Leal <jleal@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0decd4fc-af91-4d4b-8869-d22aff6d85a8', 'authenticated', 'authenticated', 'jleal@tucasamas.com',
    '$2a$12$QKtdkmyRNwqlJPl092.wSuiIkSVusi/3pe858YWhl4ieXMWXZlinG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jorge Leal","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jleal@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Joel Camacho <jcamacho@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '366be75d-6a27-41ae-ba62-614b7b772082', 'authenticated', 'authenticated', 'jcamacho@tucasamas.com',
    '$2a$12$3wBIf2t2XDd.3M4hb1ou5.tU6B3wM88cHAZTQaVyeVol1W2CiVROO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Joel Camacho","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jcamacho@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Luis Roman <lroman@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b49f0a68-39dc-45aa-bde8-1828c94a55b0', 'authenticated', 'authenticated', 'lroman@tucasamas.com',
    '$2a$12$EkG6yPg2/1H5EC.VNeS49epyqB/jiFm7j3h5lIU5qr9UVwiwT8y/u', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Luis Roman","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lroman@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- MARIA TERESA RODRIGUEZ PALACIOS <mrodriguez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '230e16e7-6c27-414f-828d-02ae14ed4908', 'authenticated', 'authenticated', 'mrodriguez@tucasamas.com',
    '$2a$12$tZ4gD0XRb.fckQWV/ifg5.OnPiXJYSdqr3eJnKS0YZgUyXaNXLxx2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"MARIA TERESA RODRIGUEZ PALACIOS","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mrodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '230e16e7-6c27-414f-828d-02ae14ed4908';

-- Karina Torres <ktorres@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2ff5e452-a10b-4f61-920a-d0088065c65a', 'authenticated', 'authenticated', 'ktorres@tucasamas.com',
    '$2a$12$8fiWnocmRWSKKuKAkiMZaugIy8ECFu9TO00A8LUAuqx25VuoskerW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Karina Torres","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ktorres@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Humberto Alejandro Muñoz Peña <hmunoz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1853c779-432f-4562-82c1-feb31aa480f9', 'authenticated', 'authenticated', 'hmunoz@tucasamas.com',
    '$2a$12$O6YkBtcKDemTTklBBgt1fu65s4Rlvxu8vzchnfwlKd2XSmWXv6sYq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Humberto Alejandro Muñoz Peña","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hmunoz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Cristobal Bugeda <cbugeda@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'aa02e891-2e0e-436c-8bd1-d71ffb24526c', 'authenticated', 'authenticated', 'cbugeda@tucasamas.com',
    '$2a$12$7cQIem9Kb65WjRTt/kXOa.MT/T1Ncb0LfZcUmEJX0BUEPBFXU8JiC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Cristobal Bugeda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'cbugeda@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- EIMY LIZBETH GARCIA CORPUS <egarcia@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b573ce90-986e-46fc-8c4f-d0504681bcee', 'authenticated', 'authenticated', 'egarcia@tucasamas.com',
    '$2a$12$ujtfvAmQuy24Nljx4b8PHe1VEq2glXPQN3NLmg8qknWBv0wlBVPQO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"EIMY LIZBETH GARCIA CORPUS","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'egarcia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'b573ce90-986e-46fc-8c4f-d0504681bcee';

-- ZAHIR SEBASTIAN VARGAS REYNA <zvargas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f6b9fd63-ddc3-417a-9e2f-8dea1e1d7e3d', 'authenticated', 'authenticated', 'zvargas@tucasamas.com',
    '$2a$12$y70vaQ0SwRxSYpKl70QEzOVmSSwv3aJ2Vw21n6U8BLNZpSYsyebg6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"ZAHIR SEBASTIAN VARGAS REYNA","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'zvargas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ruben Rodriguez Arguijo <rrodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'bd201441-b8d8-4b71-885e-ba3cff0f71e3', 'authenticated', 'authenticated', 'rrodriguez@tucasamas.com',
    '$2a$12$HXjgrK5J2nfVUR2M5H8XjOF2AyKPChvPxdvygg0CwlBVyOx5OqQBa', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ruben Rodriguez Arguijo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rrodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Max Alexander de Luna Flores <mdeluna@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '293d892e-97ec-4b0c-aefa-4f7f35639341', 'authenticated', 'authenticated', 'mdeluna@tucasamas.com',
    '$2a$12$u8fW0prX6Zz5X0P7UYR9NefSv6jhX5Ke380oQ.ossaFqS5xu76pHm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Max Alexander de Luna Flores","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mdeluna@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Emiliano Ortiz Pedraza <eortiz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2299b97b-c1bb-483a-92dc-36abd4bc2211', 'authenticated', 'authenticated', 'eortiz@tucasamas.com',
    '$2a$12$/WEKOkTF6n3XuQugPsKlbOUlEyXEvI0wcIJbvmoUu1uiRJ9wAF/Vm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Emiliano Ortiz Pedraza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'eortiz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Zaida Tamayo <ztamayo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4fd79735-51b9-4ed3-b142-4c4a48052f52', 'authenticated', 'authenticated', 'ztamayo@tucasamas.com',
    '$2a$12$BGIUuva74QhljOkFPCga7OSNVhHKQ3aCg/mSi0iM6kwBvQw5TUGee', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Zaida Tamayo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ztamayo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Pablo Ibarra Felix <pibarra@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4c70910f-0d4e-4f59-a026-479fe2b35730', 'authenticated', 'authenticated', 'pibarra@tucasamas.com',
    '$2a$12$FtoKtF/CwnxqI274eMVwLeq7CQpMidNa4kogsdDasDxi3PPF6d0r2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Pablo Ibarra Felix","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'pibarra@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Famelize Pulido Torres <fpulido@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5298eece-dc14-4359-98d8-1c944127fcd3', 'authenticated', 'authenticated', 'fpulido@tucasamas.com',
    '$2a$12$g22K5W8fJ20ahYNk0ySbLubw/wQAeYdIIv1KyO9w6t7cMuDG45KbS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Famelize Pulido Torres","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'fpulido@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Barbara Garce Almaraz Soltero <balmaraz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5793d9e9-e3cf-4ae5-88af-6c9b0c60a1dc', 'authenticated', 'authenticated', 'balmaraz@tucasamas.com',
    '$2a$12$brpHiO/Dbhc57QwCWQE2fuBNQcumf9.ghBrU8auGTYJ3pzzhsqDgm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Barbara Garce Almaraz Soltero","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'balmaraz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Tomas Antonio Dimaio Hurtado <tdimaio@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b6695c88-86d8-45ec-9e42-b2ec1e63d623', 'authenticated', 'authenticated', 'tdimaio@tucasamas.com',
    '$2a$12$RogV5vAE.kfmvWwfaHmokeEbQ3x051PDDlkSSGR.Wlm9gG4W8cQ1K', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Tomas Antonio Dimaio Hurtado","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'tdimaio@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hector Refugio Puente Moreno <hpuente@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e2d4891c-d8ff-42bb-8f3e-b09984d4ddaf', 'authenticated', 'authenticated', 'hpuente@tucasamas.com',
    '$2a$12$eQ81n5v2CF9vgB249QSPE.vjx7t/J.fQYZt3ocdGOV3rbRuCoslzq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hector Refugio Puente Moreno","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hpuente@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hermelinda Briones Salas <hbriones@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '10cf6a8b-0784-4206-8094-8e8f688f92f2', 'authenticated', 'authenticated', 'hbriones@tucasamas.com',
    '$2a$12$n3YwWdnxoOd2ngKNlNTKJuMGTZwfAFPxx07kbTMLTXdLGybud4iNi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hermelinda Briones Salas","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hbriones@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ixel Ocampo Espinosa <iocampo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '6db791fc-6696-43b2-9c46-c066c85e88e5', 'authenticated', 'authenticated', 'iocampo@tucasamas.com',
    '$2a$12$PVsGTImyqZ7ITNE3kVf0ieomktM6UkVgzB5Ftll86O8BpctXKChOK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ixel Ocampo Espinosa","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'iocampo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Martha Esther Quiroz Sanchez <mquiroz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5a166524-7ce5-4a7d-8463-1c8d0432af27', 'authenticated', 'authenticated', 'mquiroz@tucasamas.com',
    '$2a$12$gtt6jPxcjOK05bzfuatZleXFJq6uPlDHwocEqt6n7iJyjEOkYrZeO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Martha Esther Quiroz Sanchez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mquiroz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Perla Veronica Villarreal Espinosa <pvillarreal@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2721a9a2-a8e6-4906-a634-c0bce41d218f', 'authenticated', 'authenticated', 'pvillarreal@tucasamas.com',
    '$2a$12$pewlDuzcb95JZXRIdtAq3OA3/dQ4SZZ65dQ0G68Uk4eHCt334Sb06', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Perla Veronica Villarreal Espinosa","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'pvillarreal@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Silvia Gaona Leal <sgaona@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '550aedcf-35ed-497a-9a54-d2ca1b767eef', 'authenticated', 'authenticated', 'sgaona@tucasamas.com',
    '$2a$12$pCXnBjuL9ErS2GbolvyQTOmKu4JfMcA7Nb4BRyY2m7AUiv12b8Veq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Silvia Gaona Leal","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'sgaona@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Cesar Lozano Rodriguez <clozano@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8a2eeb95-8a72-40f4-a7de-9c55f4d83d0e', 'authenticated', 'authenticated', 'clozano@tucasamas.com',
    '$2a$12$ptuMIislQxZ/tVRvPJhhQOvHc8e.DfSg5IPz4Xr1gk8J98ZEskrFC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Cesar Lozano Rodriguez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'clozano@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Sandra Janet Urista Posada <surista@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a4c78848-d7dc-4060-8e08-84b7db34b173', 'authenticated', 'authenticated', 'surista@tucasamas.com',
    '$2a$12$B1x.72inLOevGqWwLsCONONc/zYyLqn8KTKD5kUyPYHXtaWTLcBqW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Sandra Janet Urista Posada","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'surista@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Erik Andres Alvarez Garcia <ealvarez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3ff03109-c324-4640-bff0-7df827206026', 'authenticated', 'authenticated', 'ealvarez@tucasamas.com',
    '$2a$12$ZRj89Wc4oPfvrKshwbtBDOXJYXPruBjMAh0MIxvUKjfrTl.Ks2h3y', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Erik Andres Alvarez Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ealvarez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Sara Isabel Medina Ortega <smedina@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c692fe0b-dac7-458d-87a7-e6a9a6340d83', 'authenticated', 'authenticated', 'smedina@tucasamas.com',
    '$2a$12$cAY4xsKis.nEFracelm3g.ZOymy6q3ue5o.FSLjpWt7XGpwjP9DRO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Sara Isabel Medina Ortega","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'smedina@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Angel Alvarez Resendez <aalvarez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e25a5543-ee79-4cfa-954a-acae37d1f20f', 'authenticated', 'authenticated', 'aalvarez@tucasamas.com',
    '$2a$12$cGh8/bliKLH4WqWhKx11wuCSXjVI6lHz1z.L/yU5.Bl/OMMRPWUtm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Angel Alvarez Resendez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aalvarez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Rolando Resendiz Morales <rresendiz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '94143b9d-6a58-4939-a7cb-d26d2f86da2b', 'authenticated', 'authenticated', 'rresendiz@tucasamas.com',
    '$2a$12$T8EY3kNrZafJi7fFLom/QeCKoNnn2VjZQux9obrzZqQAwwKwpO5vq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rolando Resendiz Morales","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rresendiz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Johan Osbaldo Escalona Carreon <jescalona@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'c9e6b852-2933-40df-9662-2a1921149bab', 'authenticated', 'authenticated', 'jescalona@tucasamas.com',
    '$2a$12$tGYTQmQkNgOGVrfEf4JiBeEIUaKtjZlS0a2ikeXTOse5xOKy6LpPy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Johan Osbaldo Escalona Carreon","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jescalona@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Denisse Giselle Alanis Valladares <dalanis@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'a229d929-d7c6-49b5-81b3-56249bfcc5ff', 'authenticated', 'authenticated', 'dalanis@tucasamas.com',
    '$2a$12$al2JWjTY71C9kz5a9qoncuNF.ojJXPzska6v9YhFNg5s2sR4mG9E.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Denisse Giselle Alanis Valladares","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dalanis@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Rodolfo Gerardo Garcia Aguayo <rgarcia@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2b580081-2276-4aa7-afca-6d0e9930f31c', 'authenticated', 'authenticated', 'rgarcia@tucasamas.com',
    '$2a$12$vnHhcU5R4Vem39wM6AW7Qetd.NoEkpP0bQ9HefRayoTjA97ywl2.a', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rodolfo Gerardo Garcia Aguayo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rgarcia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Juan Francisco Leal Gloria <jgloria@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '1fe2b6b8-eab3-4cbe-8ad5-12afc0be6f7e', 'authenticated', 'authenticated', 'jgloria@tucasamas.com',
    '$2a$12$HQkQngKbgaMppbH3RWm13OfizK0oPNiS3po404QMNceHJc5.N00Qm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Francisco Leal Gloria","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jgloria@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- ERIC EDUARDO MARTINEZ GUTIERREZ <emartinezg@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4c002a4a-e1c0-4d38-bf0f-7b9b69271773', 'authenticated', 'authenticated', 'emartinezg@tucasamas.com',
    '$2a$12$nFTFAv7OwGnAY9TPKU5VIu2S7K9FN1n1bqzALSIH/dKM.mIwS/Mqm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"ERIC EDUARDO MARTINEZ GUTIERREZ","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'emartinezg@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- JESUS ALEJANDRO SALAS GUZMAN <jsalas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2110fd4d-22c2-467c-9d29-59ff5409344d', 'authenticated', 'authenticated', 'jsalas@tucasamas.com',
    '$2a$12$d6mJAqHBdemcKg8F3A1CTuRczI8IVsZpzIkJ.mBi9c8PlB5Yusunm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"JESUS ALEJANDRO SALAS GUZMAN","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jsalas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- ANGEL ROMARIO SANCHEZ VILLANUEVA <asanchez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '376a1ab8-ed34-479d-9043-1016079599bc', 'authenticated', 'authenticated', 'asanchez@tucasamas.com',
    '$2a$12$2Vk3ruJuNxQV4jCpv3mRneWbufCwtcvTxO1XZEE8yeBwtvXHW75Ly', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"ANGEL ROMARIO SANCHEZ VILLANUEVA","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'asanchez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- MOISES NEPTHALI AVELINO SOLIS <mavelino@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '40e388df-2015-4f98-a276-f514147bd965', 'authenticated', 'authenticated', 'mavelino@tucasamas.com',
    '$2a$12$IxO7OYNWlCqW3wOgE9u1Cu/LLcocQhs6dIBuJJgb9PEfUCLguOAea', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"MOISES NEPTHALI AVELINO SOLIS","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mavelino@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Sabrina Valle Ramos <svalle@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e88edbb1-9486-41ea-b156-c75330f7ba14', 'authenticated', 'authenticated', 'svalle@tucasamas.com',
    '$2a$12$nVLI3RZlTG.RjuO5Z0zlguOmpenzQ8YkOn6SkRF3bgG1swDYmTBm2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Sabrina Valle Ramos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'svalle@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Alberto Robledo Moreno <jrobledo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8459ddc1-5876-4c0d-b67c-ae488ce82301', 'authenticated', 'authenticated', 'jrobledo@tucasamas.com',
    '$2a$12$LCMwk.LEMVxzuNh7VqLLoe50WYSVjnbRUfnHoOi/EF56fhGJkUBqS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Alberto Robledo Moreno","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jrobledo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Manuel Isaias Guzman Chavez <mguzman@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3c7e0854-f4fd-490f-947e-ae471585088a', 'authenticated', 'authenticated', 'mguzman@tucasamas.com',
    '$2a$12$H9R0k49KqtopyxRmWLxQGehllAEnO6PGhT6ScE6nyDixDp8RBn5Wy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Manuel Isaias Guzman Chavez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mguzman@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Raul Carrillo Arguello <rcarrillo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b9023ad8-ab3f-4e0d-a081-4d21b32255b0', 'authenticated', 'authenticated', 'rcarrillo@tucasamas.com',
    '$2a$12$XbXg3kP/AacYvkpAjQo4uuxvpFFLNH6j2NKk41OHlr.eeQuDzHlvm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Raul Carrillo Arguello","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rcarrillo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Luis Garcia Martinez <jgarciam@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '43a674c5-b0df-4586-a49f-dc0d0614acd6', 'authenticated', 'authenticated', 'jgarciam@tucasamas.com',
    '$2a$12$0366BVZry5auaG.Cxy2reuB3cUHhFpPq965UA6I1gvTcZgfHL6eZ6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Luis Garcia Martinez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jgarciam@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Axel Raul Almaraz Soltero <aalmaraz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '50af0c86-eeb4-4e5f-9474-fe4fb3d77c5a', 'authenticated', 'authenticated', 'aalmaraz@tucasamas.com',
    '$2a$12$r3op7s6R/G64bKQmj2.6RelweoqLuF1zk8VmJOcAYG6U5hyplph5y', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Axel Raul Almaraz Soltero","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aalmaraz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Micaela Francisco Campos <mfrancisco@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5c147c51-8a28-42ab-8478-e04ee1716c6d', 'authenticated', 'authenticated', 'mfrancisco@tucasamas.com',
    '$2a$12$Pv4gtqkm7vpwtKTeQ/V0ZOkF8xOvkLBQXPEl56l0oCsC07au85YX2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Micaela Francisco Campos","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mfrancisco@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Celestino Perez Hernandez <cperez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'd49da860-3ce4-4ea6-a25f-9d4678b95e6e', 'authenticated', 'authenticated', 'cperez@tucasamas.com',
    '$2a$12$lf.Wlch2tFWgydWNcnFIL.9QVrsJ2C1BJpKkRKdveM5ZBDgTWro4m', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Celestino Perez Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'cperez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Barbara Rebeca Monsivais Martinez <bmonsivais@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '53051063-862b-4ce9-afd2-5d5123582472', 'authenticated', 'authenticated', 'bmonsivais@tucasamas.com',
    '$2a$12$PRDG/4BmQICTHo36gxGLaeblchPjQnPQ.7k1EmoebacT2SGTvgHXG', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Barbara Rebeca Monsivais Martinez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'bmonsivais@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Sonia Teresa Satriano Laguzzi <ssatriano@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f28106d0-091b-4da3-be0c-e82eaa90de56', 'authenticated', 'authenticated', 'ssatriano@tucasamas.com',
    '$2a$12$sA4YWvUciHaub4V1m3hMBuveWvanxsge05cpiGy.wNE7B6OrSqFci', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Sonia Teresa Satriano Laguzzi","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ssatriano@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ian Patricio Cortez Aguilar <icortez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '2ace332b-6d56-4896-b0e6-3da25db91d3d', 'authenticated', 'authenticated', 'icortez@tucasamas.com',
    '$2a$12$YOKa7SGD8vnSjblMRUhCBOMsDKtDg/wS/5G0/9ISd0MYqDklWhRwy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ian Patricio Cortez Aguilar","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'icortez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Fabian Jimenez Sibaja <fsibaja@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '21d54201-d034-4f00-a108-dab73c50f3c8', 'authenticated', 'authenticated', 'fsibaja@tucasamas.com',
    '$2a$12$IN9gteI1lVTVKl1A4rN/vuOQjlm5lwL5z7if/GmsothDTJgf/ve/O', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Fabian Jimenez Sibaja","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'fsibaja@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Alondra Gomez Alvarez <agomez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'd349cfcf-84d9-47e4-b0e4-9ac65dfba277', 'authenticated', 'authenticated', 'agomez@tucasamas.com',
    '$2a$12$jPinb/LQY6wH77dQys8/o.zpqL8qrDrp0zGNDOZ0pc.CegyWdnIsy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alondra Gomez Alvarez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'agomez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Brenda Nallely Moreno Flores <bmoreno@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '63f74409-1fa8-4dc1-bb41-2ea4a74c0f26', 'authenticated', 'authenticated', 'bmoreno@tucasamas.com',
    '$2a$12$M54NzhuqXmFvqq/Nw7/d0u2Xaju2Zq9s9y2Si1dVOzpI4KUlaACYe', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Brenda Nallely Moreno Flores","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'bmoreno@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Julio Cesar Sanchez Romero <jcsanchez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '27b8faa9-c92a-48ec-979e-c34b5531c93d', 'authenticated', 'authenticated', 'jcsanchez@tucasamas.com',
    '$2a$12$lA907mf.JVMQhak1Gg2u9eV6XHvtFrxbWrqaPcSa2.3Rrh9n9yI7C', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Julio Cesar Sanchez Romero","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jcsanchez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '27b8faa9-c92a-48ec-979e-c34b5531c93d';

-- Alejandra Capistran Garza <acapistran@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '81d88e7d-4d7c-4fa5-a0ff-bcc2216a3122', 'authenticated', 'authenticated', 'acapistran@tucasamas.com',
    '$2a$12$7IQMg8l1RU9TMAwsApF9eOMFHwrdKmJjOUG4dI6iE3ozhGmalvcL6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alejandra Capistran Garza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'acapistran@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '81d88e7d-4d7c-4fa5-a0ff-bcc2216a3122';

-- Yadira Elizabeth Charles Garcia <ycharles@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '9499f244-11ea-4ac4-b899-fb7538e6ec90', 'authenticated', 'authenticated', 'ycharles@tucasamas.com',
    '$2a$12$poB8MRsHY.TVed0t05AF3OchNLnGulO2.EwOn4SBO8xUL.WsyN.1e', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Yadira Elizabeth Charles Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ycharles@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Belem Rodriguez Nino <jrodriguezn@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '417d3a10-ffe1-4184-a800-b4db8c52260b', 'authenticated', 'authenticated', 'jrodriguezn@tucasamas.com',
    '$2a$12$rXCN.JdCOthnEEHsMyEoWeM429BdINTx0Tw3DoZWr8daMD6CtWbU.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Belem Rodriguez Nino","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jrodriguezn@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Luis Aguirre Arroyo <jaguirre@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '36e280a4-a2a9-4415-beab-92a846000802', 'authenticated', 'authenticated', 'jaguirre@tucasamas.com',
    '$2a$12$PkqHlpJENmNJD7DYhHgp1utup2NOO2xWOKMnWxIF3jtE2CDn.zSqq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Luis Aguirre Arroyo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jaguirre@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Rosa Nelly Herrera Trevino <rherrera@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5219a0bf-aac9-4ea0-a6b8-ff7930b9fd03', 'authenticated', 'authenticated', 'rherrera@tucasamas.com',
    '$2a$12$RKDBxdQKNlRifnSy.yOyR.wjr0XrXNRoBF0iG9sW8Yx17CCqoK126', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rosa Nelly Herrera Trevino","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rherrera@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Beatriz Elizondo Hernandez <belizondo@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '06dd43c3-0741-43d6-a7e7-7357b798fc7f', 'authenticated', 'authenticated', 'belizondo@tucasamas.com',
    '$2a$12$juCL/Mb6yrHSjp7bLVyrruhHqFcg8a8YPHW4fFPW0qqw4HHonZbY6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Beatriz Elizondo Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'belizondo@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jorge Fernando Reyes Taraco <jreyes@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e8e0117b-1a06-421c-a06e-a95a334fbd37', 'authenticated', 'authenticated', 'jreyes@tucasamas.com',
    '$2a$12$RUa8nTPHAMhqPZIFKyRjhOi.lkrDfrQdzyCGTIwUBFLy49vrujC5W', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jorge Fernando Reyes Taraco","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jreyes@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Nancy Soledad Sanchez Vazquez <nsanchez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '384d8e0b-631f-44a8-a548-d7cd21e2d70f', 'authenticated', 'authenticated', 'nsanchez@tucasamas.com',
    '$2a$12$vpHdnoGITbczoFOEEA5AOOToOeNcCiokKabY5mN9WPuu7HcQ1qnji', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Nancy Soledad Sanchez Vazquez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'nsanchez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '384d8e0b-631f-44a8-a548-d7cd21e2d70f';

-- Laura Sofia Lopez Almanza <llopez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '09550c42-5e73-4549-9dab-e72695146090', 'authenticated', 'authenticated', 'llopez@tucasamas.com',
    '$2a$12$p.QW/WMuFSe.fGBXszM9Xey/1pyLWZSKxKr1HT2irqvJDNjq6onzW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Laura Sofia Lopez Almanza","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'llopez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Cynthia Gloria Y Gloria <cgloria@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '23d1a28c-f73c-45d1-84f2-c0729f19ecb3', 'authenticated', 'authenticated', 'cgloria@tucasamas.com',
    '$2a$12$0pytV4XNUhgtdDGP.t./.eXwq3TIieOxsbjLabNBnxZRrVpKqzy0K', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Cynthia Gloria Y Gloria","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'cgloria@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ruth Abisag Mendez Gomez <rmendez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '7ad9c6c9-b647-4fa4-a979-3811ad799237', 'authenticated', 'authenticated', 'rmendez@tucasamas.com',
    '$2a$12$DLTupzfOsZtSnkHlg4OC6eX/2XycYAnBucs.qPswpdqUvbwka7/LC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ruth Abisag Mendez Gomez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rmendez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Nora Isabel Matus Ruvalcaba <nmatus@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e6777aeb-4871-4f4d-9cee-fea6d713f666', 'authenticated', 'authenticated', 'nmatus@tucasamas.com',
    '$2a$12$6ngzhIrkGs7zOLxCv6in1umtNrCWyKNEWrU8avOqZYajGezqNx3Uy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Nora Isabel Matus Ruvalcaba","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'nmatus@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Aris Itzel Jimenez Salinas <ajimenez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'b8a358a7-bcf6-48b8-ae22-f6e8b3b74633', 'authenticated', 'authenticated', 'ajimenez@tucasamas.com',
    '$2a$12$dRxj3eYMRfFTrSVW/hF9xOp.SwOyXYDC0433lpfK0FdSk8mipsG0K', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Aris Itzel Jimenez Salinas","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ajimenez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Nuria Martinez Torres <nmartinezt@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'edd9fd9d-5102-4793-9ef6-3e3da4a81570', 'authenticated', 'authenticated', 'nmartinezt@tucasamas.com',
    '$2a$12$KjlVipiWkEOGC.PQJV..7efZtI/8I.5Er28zqA9rMC2F9/QdA0fau', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Nuria Martinez Torres","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'nmartinezt@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Dalia Guadalupe Cardenas Canedo <dcardenas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'fc1eee5e-06f8-4254-85e5-591705227788', 'authenticated', 'authenticated', 'dcardenas@tucasamas.com',
    '$2a$12$ZIaUkK.sJfgn7zNCRjwdbuME9HDNl1Z2VxeXtI.QhZgsyb5GM09U.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Dalia Guadalupe Cardenas Canedo","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dcardenas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Veronica Isel Valencia Acosta <ivalencia@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '45c25419-5b59-4e88-8131-3cba01f6b776', 'authenticated', 'authenticated', 'ivalencia@tucasamas.com',
    '$2a$12$OE.N4uoeK/yizyWyab3mzuTVj43YraCuKznCCXsOx9d3K974jUbO6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Veronica Isel Valencia Acosta","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'ivalencia@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Gustavo Eduardo Planchart Hernandez <gplanchart@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '38b90dcb-8065-4f62-8c73-3b44b036d574', 'authenticated', 'authenticated', 'gplanchart@tucasamas.com',
    '$2a$12$WKOX8GsXBIVk9SlXoxlkLu6QdQ6y.jN.1tqQGJJ/no/EBJy.7ZYrO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Gustavo Eduardo Planchart Hernandez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'gplanchart@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Clara Carvajal Sepulveda <csepulveda@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'da2fe433-cc75-4b30-a831-c1fbfbc15aba', 'authenticated', 'authenticated', 'csepulveda@tucasamas.com',
    '$2a$12$IKj0rb/96ocDb/EJPwdHi.Kh5UQ3o0BqGrcA7J3WcDYc1jhNh3MNO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Clara Carvajal Sepulveda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'csepulveda@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Gabriel Felix Valdez <gfelix@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'da76f8dd-e367-400c-9912-de18c77d3043', 'authenticated', 'authenticated', 'gfelix@tucasamas.com',
    '$2a$12$ZNiyIvCPqHrMcxvODZIun.zNUh1uNPOrQpYKPNALD5Xap2Fv5kGLq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Gabriel Felix Valdez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'gfelix@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jaime Lopez <jlopez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'cac74856-db71-484e-99e2-26be274070fa', 'authenticated', 'authenticated', 'jlopez@tucasamas.com',
    '$2a$12$9/4qV.ZRLZEm1FMyfpAAoeukiMA.umQUyHxJQ34biB8QkS0b8B1WK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jaime Lopez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jlopez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Daniel Francisco Garcia Silva <dgarcia@tucasmas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '58895d0a-c62e-4295-a01e-b4a5f644b700', 'authenticated', 'authenticated', 'dgarcia@tucasmas.com',
    '$2a$12$9zcnehX./8kUyfvLr.miZO8rgI3Qj.xPMg3c6fE58Ym1/N0DgXeku', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Daniel Francisco Garcia Silva","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'dgarcia@tucasmas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- CYNTHIA GALLEGOS MORA <cgallegos@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e8c0130a-c99b-4fcf-9774-2f10e555e05b', 'authenticated', 'authenticated', 'cgallegos@tucasamas.com',
    '$2a$12$3v5SjPgwIDObSDZUdWICZuBO1rgcZmNalQDLSlaQhRG.5f.fSIXP.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"CYNTHIA GALLEGOS MORA","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'cgallegos@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Luis Ernesto Rodriguez Gutierrez <lerodriguez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8cef06ca-dace-4550-93b6-10c689596656', 'authenticated', 'authenticated', 'lerodriguez@tucasamas.com',
    '$2a$12$0iCACNMZFkmCbRQsxAnF6u5nrM07Zjx4h/gY6Jh.hSoXZPevqY4By', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Luis Ernesto Rodriguez Gutierrez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lerodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Mario Vasquez <mvasquez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8b55de88-b986-4afa-ac4e-8ab9c3a178be', 'authenticated', 'authenticated', 'mvasquez@tucasamas.com',
    '$2a$12$rwopscp504bUH2mZy24WcuGAEV327BdSjgqmietVl.eTua/dlZatO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Mario Vasquez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mvasquez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Julio Rodolfo Gonzalez Ayala <rgonzalez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '5548471d-fd5b-4f23-bffe-7d8200d6a115', 'authenticated', 'authenticated', 'rgonzalez@tucasamas.com',
    '$2a$12$HTdCUwRiPacxzXB54mDcieBdBQ.edQkeD8RHqgueS7Wkf5wGiWmsq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Julio Rodolfo Gonzalez Ayala","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rgonzalez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- AYLIN EUNICE NAVARRO RUIZ <anavarro@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '6351e4c3-557f-4eb4-bffa-f06e66323756', 'authenticated', 'authenticated', 'anavarro@tucasamas.com',
    '$2a$12$g8I6BhSwjTKyhUR2PbB.u.b/n/uDJkXpPrmd5THAGbnLxTlsDLC6C', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"AYLIN EUNICE NAVARRO RUIZ","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'anavarro@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Lili Flores Amaro <lflores@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3b54913c-5e49-44a3-a0a4-839baf28d62f', 'authenticated', 'authenticated', 'lflores@tucasamas.com',
    '$2a$12$PhzzCCd0P21rf/C/uRwIFOEEHhTc3UL1GPPy4w4bkaBUyC0jRRsT2', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Lili Flores Amaro","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lflores@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Juan Damian Hernandez Navarro <jdhernandez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '4029b642-356f-430e-9cab-e649cd9a60db', 'authenticated', 'authenticated', 'jdhernandez@tucasamas.com',
    '$2a$12$IANleUTmObMNFm5hevhNt.cGqWp92AdKYLWiA4SNnqWZZ5QwffkzS', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Damian Hernandez Navarro","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jdhernandez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Luis Felipe Perez Rangel <lperezr@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '84f6975c-5c43-4f66-b39d-e0798308ddba', 'authenticated', 'authenticated', 'lperezr@tucasamas.com',
    '$2a$12$W5oQmfzs.Kyp/9OeOx.MdOZKOf.g/LGE8yy5zUs7N6Vwn8RTU4Hh6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Luis Felipe Perez Rangel","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lperezr@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Ana Fernanda Quiroga Lechuga <aquiroga@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '3e119dc2-1536-4e7e-9d1b-b0559ee88eb4', 'authenticated', 'authenticated', 'aquiroga@tucasamas.com',
    '$2a$12$gW6QFobOxHzJcjvs0Ld3VOvfMr2lQxPSYBVZdCv14ghc5kYF0h.Kq', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Ana Fernanda Quiroga Lechuga","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aquiroga@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- LuisFelipe Perez <lperez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'f1f611e4-6359-4dba-854b-a5ba299a3343', 'authenticated', 'authenticated', 'lperez@tucasamas.com',
    '$2a$12$z04iXAHQqQml2MYegNf5x.u2N17UUS7hc4UVYIEdh/o9aqD9sJjTC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"LuisFelipe Perez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'lperez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Alberto Misael Ramon Ayala <aramon@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '109540a1-5100-4ba7-8381-ce627459424a', 'authenticated', 'authenticated', 'aramon@tucasamas.com',
    '$2a$12$RoCe4QoYF04Pxor6REK0NOsMfAN8DLzKMgx52Vmw6so62/dwsoGPy', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Alberto Misael Ramon Ayala","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'aramon@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Marco Salas <msalas@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'ad4cc42f-0160-4c18-9ef6-7021f9bd8692', 'authenticated', 'authenticated', 'msalas@tucasamas.com',
    '$2a$12$DLgGQ4nt5YGtg8q.EETnSOBhvxV.cQuOIUCqf4rcolT4.TGKW6TOi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Marco Salas","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'msalas@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Juan Jose Salazar Moreno <jsalazar@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '9b3c29a9-9337-435d-90c7-d2796236a645', 'authenticated', 'authenticated', 'jsalazar@tucasamas.com',
    '$2a$12$jUh2HjcP31bc0rdjzDlINu/.nAOodKU899k2Xu9S7FjrKte8AWaY.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Juan Jose Salazar Moreno","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jsalazar@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- KARLA ALEXA POBLANO MARQUEZ <kpoblano@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'd82d327e-df0d-42b1-8888-a74b4a80089b', 'authenticated', 'authenticated', 'kpoblano@tucasamas.com',
    '$2a$12$w4aoRk0cXb8I4HdAUo.dfeqMmBpciTl.ldmEHEkY7kccUwjnoxw2K', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"KARLA ALEXA POBLANO MARQUEZ","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'kpoblano@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Isis Alana Martinez Perez <imartinez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0d068f26-29d5-4427-adb9-fb2e672921ec', 'authenticated', 'authenticated', 'imartinez@tucasamas.com',
    '$2a$12$DqUxoqp7U6O5gD6uyR6HRu3OaHuSJNl2qA0XTNfCXoqfXqk4OicuC', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Isis Alana Martinez Perez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'imartinez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- María Antonia Pedraza Vazquez <mpedraza@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '0afe02b3-f041-44b2-80fb-e9306f395a70', 'authenticated', 'authenticated', 'mpedraza@tucasamas.com',
    '$2a$12$Hr5GwoD7qfDULb5U/1pOM.sONcw.WvfBHGs.CUEO.cO3FzoJpD5Ha', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"María Antonia Pedraza Vazquez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mpedraza@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Marcos Sevin de la Mora Salazar <mmora@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '53385f1c-6000-4555-a981-bc36dd9b0912', 'authenticated', 'authenticated', 'mmora@tucasamas.com',
    '$2a$12$m4cDpjlYtiEd51R8mj9tuO7V1oVVG/eHRMHCgbYuwEzhakYycMcFW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Marcos Sevin de la Mora Salazar","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mmora@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Antonio Covarrubias Garcia <acovarrubias@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '7cb86b35-7fa6-4af5-b43d-9863bc48d1eb', 'authenticated', 'authenticated', 'acovarrubias@tucasamas.com',
    '$2a$12$QV2f7StrVE1IB7QErFkVLeyZducNp4lCy8nv63jlb8fi8Zc/6Few6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Antonio Covarrubias Garcia","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'acovarrubias@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Hugo Enrique Ruiz Martinez <hruiz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '37bbf36d-1eb4-4ead-b3b8-d2a5f847a198', 'authenticated', 'authenticated', 'hruiz@tucasamas.com',
    '$2a$12$NTfkg4.jdjhAFfPCPvPEp.9VCKHFvx9SwLxzdL64L2DhpWCK3FWBK', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Hugo Enrique Ruiz Martinez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'hruiz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Adrian Alexis Brambilla Reyna <abrambilla@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '494ad4f0-d6f3-4bd0-ab56-874ce13058cd', 'authenticated', 'authenticated', 'abrambilla@tucasamas.com',
    '$2a$12$skSHX2yHrLDorjDYeC4QruNev/eugrEDUe56ORExwgvQZY.W4Dhp6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Adrian Alexis Brambilla Reyna","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'abrambilla@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Salvador Velez Bernal <svelez@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '54ac112c-9997-471b-acfc-3f061d6d9503', 'authenticated', 'authenticated', 'svelez@tucasamas.com',
    '$2a$12$atgBdgupZLKyMe7GGc2U0eva.MYVeRtSqjf5Zyp6nzNcdHXsnPUhO', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Salvador Velez Bernal","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'svelez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Mauro Alberto Ruiz Gonzalez <mruiz@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '6f161c9e-6136-44ed-9b38-66eb353cafd0', 'authenticated', 'authenticated', 'mruiz@tucasamas.com',
    '$2a$12$ObcU98aoAOVhjwtckYcmb.PGMTYiadbmPzLZazKaT6cSipSlUh8Gm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Mauro Alberto Ruiz Gonzalez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'mruiz@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Francisco Villarreal <jvillaereal@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e2870f6d-6bd5-457b-9493-399d63294147', 'authenticated', 'authenticated', 'jvillaereal@tucasamas.com',
    '$2a$12$n1v5z0bDStfsE7Q8GjyS0u7MkcH3WpHBHZNKa26lXUTRYdKqoX4XW', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Francisco Villarreal","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jvillaereal@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = 'e2870f6d-6bd5-457b-9493-399d63294147';

-- Jose Luis Medina Cerda <jmedina@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '588dca03-3034-46fc-9a10-223ad67b7ade', 'authenticated', 'authenticated', 'jmedina@tucasamas.com',
    '$2a$12$UxkSTr4Z9vkIup6ZpnKgOeK8H7Zvt1/Jpg94AD3bwPXxlTp2Mg5te', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Luis Medina Cerda","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jmedina@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '588dca03-3034-46fc-9a10-223ad67b7ade';

-- Victor Rodriguez <virodriguez@tucasamas.com> active=false
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '702c6304-7775-47b2-97e7-7456aa94fbd4', 'authenticated', 'authenticated', 'virodriguez@tucasamas.com',
    '$2a$12$/bJT.wub4h3wheZTOyi1LeygpdOxaDi75QnShvLd7913tPBZzwYu6', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Victor Rodriguez","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'virodriguez@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active = FALSE WHERE id = '702c6304-7775-47b2-97e7-7456aa94fbd4';

-- Rolando Hanniel Rangel Cortes <rrangel@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'e5815dfc-28d3-4bab-a12b-d0efd3f932a6', 'authenticated', 'authenticated', 'rrangel@tucasamas.com',
    '$2a$12$b9TkW161/hbNE8xx.RvH2ez.C0k.4hqOOG4L4qEW9PaTOSNKPLOZi', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Rolando Hanniel Rangel Cortes","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'rrangel@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Jose Francisco Villarreal <jfvillareal@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    'cd113eaf-30f1-48be-b1d7-6c21f2b74314', 'authenticated', 'authenticated', 'jfvillareal@tucasamas.com',
    '$2a$12$nrkL0T2m6J9FdnMtU4b47ecShywReVjBIuaSiA8rMy29iiCHB.vQ.', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Jose Francisco Villarreal","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'jfvillareal@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

-- Melissa Sarai Alonso Moreno <malonso@tucasamas.com> active=true
WITH new_user AS (
  INSERT INTO auth.users (
    instance_id, id, aud, role, email,
    encrypted_password, email_confirmed_at,
    raw_app_meta_data, raw_user_meta_data,
    created_at, updated_at, is_sso_user, is_anonymous
  )
  SELECT
    '00000000-0000-0000-0000-000000000000',
    '8979cac9-d401-4935-9c93-b3166a979d96', 'authenticated', 'authenticated', 'malonso@tucasamas.com',
    '$2a$12$amSEOzYe1GMIQ9WIA5DHi.TnSUxVUpZYTDQzYTktpg7EVzvyh//Vm', now(),
    '{"provider":"email","providers":["email"]}'::jsonb, '{"name":"Melissa Sarai Alonso Moreno","role":"user"}'::jsonb,
    now(), now(), FALSE, FALSE
  WHERE NOT EXISTS (
    SELECT 1 FROM auth.users WHERE email = 'malonso@tucasamas.com' AND is_sso_user = FALSE
  )
  RETURNING id, email
)
INSERT INTO auth.identities (
  id, user_id, provider_id, identity_data, provider,
  last_sign_in_at, created_at, updated_at
)
SELECT gen_random_uuid(), id, id::text,
       jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true),
       'email', now(), now(), now()
FROM new_user;

COMMIT;
-- Total: 224 | A insertar: 224 | Saltados (sin email/password): 0