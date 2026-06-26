WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','701bffab-b151-4d89-81e0-19ebc06064b7','authenticated','authenticated','erodriguez@tucasamas.com','$2a$12$G5Y4WwUIuCN71d8trgas.uwnIlwAJoJ56m76o..EH8elnnp.5U4ga',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Emilio Rodriguez Alvarez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='erodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='701bffab-b151-4d89-81e0-19ebc06064b7';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','14d552ef-4ce9-4db1-86d0-01a7995e30cd','authenticated','authenticated','yzulema@tucasamas.com','$2a$12$nFwzUPFqU2l.cJUJtGzHyuV9s0A5Pu.9P4i1pkdnIe.kq6eZVuT.S',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Yeneri Zulema Ruiz González","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='yzulema@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','13612bd8-b10c-40ec-86c4-76ab1bc6a464','authenticated','authenticated','jeduardo@tucasamas.com','$2a$12$iBm7k/ifGxvagvJMj.lFW.sCRxoEZiPHkXfX./B4umrtUon5Of9g2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"José Eduardo Mata Charles","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jeduardo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','a285a940-5934-40c9-806d-562758d49af1','authenticated','authenticated','jleal@tucasamas.com','$2a$12$QKtdkmyRNwqlJPl092.wSuiIkSVusi/3pe858YWhl4ieXMWXZlinG',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Jorge Leal","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jleal@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9c8f547f-794b-46b3-aa68-d12276754939','authenticated','authenticated','jcamacho@tucasamas.com','$2a$12$3wBIf2t2XDd.3M4hb1ou5.tU6B3wM88cHAZTQaVyeVol1W2CiVROO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Joel Camacho","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jcamacho@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','9386bd3c-6efd-40f7-b587-5eb2e7c37db8','authenticated','authenticated','lroman@tucasamas.com','$2a$12$EkG6yPg2/1H5EC.VNeS49epyqB/jiFm7j3h5lIU5qr9UVwiwT8y/u',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Luis Roman","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='lroman@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','fb4ff774-e188-43bc-ad6f-173c342dc0ab','authenticated','authenticated','mrodriguez@tucasamas.com','$2a$12$tZ4gD0XRb.fckQWV/ifg5.OnPiXJYSdqr3eJnKS0YZgUyXaNXLxx2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"MARIA TERESA RODRIGUEZ PALACIOS","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mrodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='fb4ff774-e188-43bc-ad6f-173c342dc0ab';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','47316a9d-005b-45e3-91f8-03f734d3aa2a','authenticated','authenticated','ktorres@tucasamas.com','$2a$12$8fiWnocmRWSKKuKAkiMZaugIy8ECFu9TO00A8LUAuqx25VuoskerW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Karina Torres","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ktorres@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e2effba0-2893-46f6-affe-2c50e24225d8','authenticated','authenticated','hmunoz@tucasamas.com','$2a$12$O6YkBtcKDemTTklBBgt1fu65s4Rlvxu8vzchnfwlKd2XSmWXv6sYq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Humberto Alejandro Muñoz Peña","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hmunoz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','d2fac131-16d7-4c47-9f3d-3fc88cb370f2','authenticated','authenticated','cbugeda@tucasamas.com','$2a$12$7cQIem9Kb65WjRTt/kXOa.MT/T1Ncb0LfZcUmEJX0BUEPBFXU8JiC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Cristobal Bugeda","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='cbugeda@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','318569a5-1640-4d51-abbd-4fa8f593b3f0','authenticated','authenticated','egarcia@tucasamas.com','$2a$12$ujtfvAmQuy24Nljx4b8PHe1VEq2glXPQN3NLmg8qknWBv0wlBVPQO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"EIMY LIZBETH GARCIA CORPUS","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='egarcia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;
UPDATE public.profiles SET is_active=FALSE WHERE id='318569a5-1640-4d51-abbd-4fa8f593b3f0';

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','132e5c2b-cd9c-4d37-b38a-2ca608328125','authenticated','authenticated','zvargas@tucasamas.com','$2a$12$y70vaQ0SwRxSYpKl70QEzOVmSSwv3aJ2Vw21n6U8BLNZpSYsyebg6',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"ZAHIR SEBASTIAN VARGAS REYNA","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='zvargas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','074ac280-b7a1-4e33-bf2f-aaeea80de4a0','authenticated','authenticated','rrodriguez@tucasamas.com','$2a$12$HXjgrK5J2nfVUR2M5H8XjOF2AyKPChvPxdvygg0CwlBVyOx5OqQBa',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ruben Rodriguez Arguijo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rrodriguez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','cb52d1b6-ddc6-434c-a153-8ab6bfd2dec7','authenticated','authenticated','mdeluna@tucasamas.com','$2a$12$u8fW0prX6Zz5X0P7UYR9NefSv6jhX5Ke380oQ.ossaFqS5xu76pHm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Max Alexander de Luna Flores","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mdeluna@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','32f473e7-a8a6-4c3c-bb0f-c340e8c4514d','authenticated','authenticated','eortiz@tucasamas.com','$2a$12$/WEKOkTF6n3XuQugPsKlbOUlEyXEvI0wcIJbvmoUu1uiRJ9wAF/Vm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Emiliano Ortiz Pedraza","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='eortiz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','7ae61cb0-c8c3-4a53-9bf6-ce70bd84230c','authenticated','authenticated','ztamayo@tucasamas.com','$2a$12$BGIUuva74QhljOkFPCga7OSNVhHKQ3aCg/mSi0iM6kwBvQw5TUGee',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Zaida Tamayo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ztamayo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','fcd3d039-19c4-4d87-8a9c-532c4b3c542b','authenticated','authenticated','pibarra@tucasamas.com','$2a$12$FtoKtF/CwnxqI274eMVwLeq7CQpMidNa4kogsdDasDxi3PPF6d0r2',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Pablo Ibarra Felix","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='pibarra@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','131fff24-544c-4027-96f8-5455a4b7e1cc','authenticated','authenticated','fpulido@tucasamas.com','$2a$12$g22K5W8fJ20ahYNk0ySbLubw/wQAeYdIIv1KyO9w6t7cMuDG45KbS',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Famelize Pulido Torres","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='fpulido@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','b71978f7-a9e7-470b-b79a-c20b6d7a0fec','authenticated','authenticated','balmaraz@tucasamas.com','$2a$12$brpHiO/Dbhc57QwCWQE2fuBNQcumf9.ghBrU8auGTYJ3pzzhsqDgm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Barbara Garce Almaraz Soltero","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='balmaraz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e353b170-5052-459f-b809-ef8866b8b6f3','authenticated','authenticated','tdimaio@tucasamas.com','$2a$12$RogV5vAE.kfmvWwfaHmokeEbQ3x051PDDlkSSGR.Wlm9gG4W8cQ1K',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Tomas Antonio Dimaio Hurtado","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='tdimaio@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','44ff7d23-336d-4b00-8405-9d396302e7aa','authenticated','authenticated','hpuente@tucasamas.com','$2a$12$eQ81n5v2CF9vgB249QSPE.vjx7t/J.fQYZt3ocdGOV3rbRuCoslzq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hector Refugio Puente Moreno","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hpuente@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','7c90b7df-a157-43ca-beec-b2d7c52439c2','authenticated','authenticated','hbriones@tucasamas.com','$2a$12$n3YwWdnxoOd2ngKNlNTKJuMGTZwfAFPxx07kbTMLTXdLGybud4iNi',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Hermelinda Briones Salas","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='hbriones@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','bbfafab0-3269-4ffb-818e-d8afebfbf277','authenticated','authenticated','iocampo@tucasamas.com','$2a$12$PVsGTImyqZ7ITNE3kVf0ieomktM6UkVgzB5Ftll86O8BpctXKChOK',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Ixel Ocampo Espinosa","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='iocampo@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','cdb869d8-b5fe-4570-853d-8b84201f0736','authenticated','authenticated','mquiroz@tucasamas.com','$2a$12$gtt6jPxcjOK05bzfuatZleXFJq6uPlDHwocEqt6n7iJyjEOkYrZeO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Martha Esther Quiroz Sanchez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mquiroz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','24fb72f7-3694-49bb-947a-b5dd0f654fd8','authenticated','authenticated','pvillarreal@tucasamas.com','$2a$12$pewlDuzcb95JZXRIdtAq3OA3/dQ4SZZ65dQ0G68Uk4eHCt334Sb06',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Perla Veronica Villarreal Espinosa","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='pvillarreal@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','262e2a5d-025e-41ed-a967-9b40ee8c60ce','authenticated','authenticated','sgaona@tucasamas.com','$2a$12$pCXnBjuL9ErS2GbolvyQTOmKu4JfMcA7Nb4BRyY2m7AUiv12b8Veq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Silvia Gaona Leal","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='sgaona@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','de6fe16d-ef2c-48a2-bb9d-f458c5a5b2f3','authenticated','authenticated','clozano@tucasamas.com','$2a$12$ptuMIislQxZ/tVRvPJhhQOvHc8e.DfSg5IPz4Xr1gk8J98ZEskrFC',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Cesar Lozano Rodriguez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='clozano@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','aac5036b-76e3-4c99-8179-07498e5c5d15','authenticated','authenticated','surista@tucasamas.com','$2a$12$B1x.72inLOevGqWwLsCONONc/zYyLqn8KTKD5kUyPYHXtaWTLcBqW',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Sandra Janet Urista Posada","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='surista@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8a49ad3a-62fb-44d6-b6e4-befd7cd1ae81','authenticated','authenticated','ealvarez@tucasamas.com','$2a$12$ZRj89Wc4oPfvrKshwbtBDOXJYXPruBjMAh0MIxvUKjfrTl.Ks2h3y',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Erik Andres Alvarez Garcia","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='ealvarez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','178c71a0-a655-48b7-a262-b25de63e2806','authenticated','authenticated','smedina@tucasamas.com','$2a$12$cAY4xsKis.nEFracelm3g.ZOymy6q3ue5o.FSLjpWt7XGpwjP9DRO',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Sara Isabel Medina Ortega","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='smedina@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','c4d6bc3f-c6c9-4e5b-af5c-10ec7521ecb6','authenticated','authenticated','aalvarez@tucasamas.com','$2a$12$cGh8/bliKLH4WqWhKx11wuCSXjVI6lHz1z.L/yU5.Bl/OMMRPWUtm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Angel Alvarez Resendez","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='aalvarez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','f816172d-b037-49f9-b9aa-4ec66d1b15df','authenticated','authenticated','rresendiz@tucasamas.com','$2a$12$T8EY3kNrZafJi7fFLom/QeCKoNnn2VjZQux9obrzZqQAwwKwpO5vq',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rolando Resendiz Morales","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rresendiz@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8b2362b3-2b76-497c-8e13-9432127c2160','authenticated','authenticated','jescalona@tucasamas.com','$2a$12$tGYTQmQkNgOGVrfEf4JiBeEIUaKtjZlS0a2ikeXTOse5xOKy6LpPy',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Johan Osbaldo Escalona Carreon","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jescalona@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','ac2058f1-3f3f-4cb9-a758-3f479a2b28f1','authenticated','authenticated','dalanis@tucasamas.com','$2a$12$al2JWjTY71C9kz5a9qoncuNF.ojJXPzska6v9YhFNg5s2sR4mG9E.',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Denisse Giselle Alanis Valladares","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='dalanis@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','b46b7dd1-61f1-4e86-b18a-2aaabda9614e','authenticated','authenticated','rgarcia@tucasamas.com','$2a$12$vnHhcU5R4Vem39wM6AW7Qetd.NoEkpP0bQ9HefRayoTjA97ywl2.a',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Rodolfo Gerardo Garcia Aguayo","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='rgarcia@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','e393c07f-d03a-4a77-95c6-b92cb1b54444','authenticated','authenticated','jgloria@tucasamas.com','$2a$12$HQkQngKbgaMppbH3RWm13OfizK0oPNiS3po404QMNceHJc5.N00Qm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"Juan Francisco Leal Gloria","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jgloria@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','8e120b47-7491-4611-9e27-560f817bfc79','authenticated','authenticated','emartinezg@tucasamas.com','$2a$12$nFTFAv7OwGnAY9TPKU5VIu2S7K9FN1n1bqzALSIH/dKM.mIwS/Mqm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"ERIC EDUARDO MARTINEZ GUTIERREZ","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='emartinezg@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','107ef9d5-320c-4f2f-b000-6d3f74fed933','authenticated','authenticated','jsalas@tucasamas.com','$2a$12$d6mJAqHBdemcKg8F3A1CTuRczI8IVsZpzIkJ.mBi9c8PlB5Yusunm',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"JESUS ALEJANDRO SALAS GUZMAN","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='jsalas@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','2513c76a-d58c-4b50-88fa-d3128968bda3','authenticated','authenticated','asanchez@tucasamas.com','$2a$12$2Vk3ruJuNxQV4jCpv3mRneWbufCwtcvTxO1XZEE8yeBwtvXHW75Ly',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"ANGEL ROMARIO SANCHEZ VILLANUEVA","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='asanchez@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;

WITH new_user AS (
  INSERT INTO auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, is_sso_user, is_anonymous)
  SELECT '00000000-0000-0000-0000-000000000000','616302a5-fc36-415d-876b-27cbda02e61b','authenticated','authenticated','mavelino@tucasamas.com','$2a$12$IxO7OYNWlCqW3wOgE9u1Cu/LLcocQhs6dIBuJJgb9PEfUCLguOAea',now(),'{"provider":"email","providers":["email"]}'::jsonb,'{"name":"MOISES NEPTHALI AVELINO SOLIS","role":"user"}'::jsonb,now(),now(),FALSE,FALSE
  WHERE NOT EXISTS (SELECT 1 FROM auth.users WHERE email='mavelino@tucasamas.com' AND is_sso_user=FALSE)
  RETURNING id, email
)
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT gen_random_uuid(), id, id::text, jsonb_build_object('sub', id::text, 'email', email, 'email_verified', true), 'email', now(), now(), now()
FROM new_user;