USE cliques_db;

-- 1. Users (5 users: mix of adults, minors/null birthday, and warning_status)
INSERT INTO users (username, user_email, creation_date, user_birthday, password_hash, warning_status) VALUES
('maya_chen', 'maya.chen@example.com', '2026-01-10 09:15:00', '1996-04-18', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', FALSE),
('liam_k', 'liam.k@example.com', '2026-01-12 14:22:10', '1999-11-02', '$2y$10$7R7Q1v8mN2pL4xZ9wK3eO.uS6hJ1dF5gA8cB2nM4qP7tV0yW3xE6u', FALSE),
('zoe_rivera', 'zoe.rivera@example.com', '2026-02-01 18:05:30', '2010-07-25', '$2y$10$3K8mN1pQ5rT9vW2xY6zA4.bC7dE0fG3hI6jK9lM2nO5pQ8rS1tU4v', TRUE),
('noah_patel', 'noah.patel@example.com', '2026-02-14 11:40:00', NULL, '$2y$10$5P0qR4sT8uV2wX6yZ0aB3.cD7eF1gH5iJ9kL3mN7oP1qR5sT9uV3w', FALSE),
('chloe_dubois', 'chloe.dubois@example.com', '2026-03-03 16:50:20', '1994-09-12', '$2y$10$8A2bC6dE0fG4hI8jK2lM6.nO0pQ4rS8tU2vW6xY0zA4bC8dE2fG6h', FALSE);

-- 2. Groups (IDs 1..3: standard groups and an adult-gated group)
INSERT INTO groups (name, creation_date, adult_gate) VALUES
('Montreal Board Gamers', '2026-01-10 10:00:00', FALSE),
('Indie Game Devs', '2026-01-15 12:30:00', FALSE),
('Late Night Cinema Club', '2026-02-05 21:00:00', TRUE);

-- 3. Channels (IDs 1..6: unique (name, group_id), including an adult-gated channel)
INSERT INTO channels (name, group_id, adult_gate) VALUES
('general', 1, FALSE),
('game-nights', 1, FALSE),
('general', 2, FALSE),
('shaders-and-code', 2, FALSE),
('general', 3, TRUE),
('noir-and-horror', 3, TRUE);

-- 4. Group memberships (includes a left member with leave_date and moderators)
INSERT INTO group_memberships (user_id, group_id, mod_status, join_date, leave_date) VALUES
(1, 1, TRUE, '2026-01-10 10:05:00', NULL),
(2, 1, FALSE, '2026-01-12 15:00:00', NULL),
(3, 1, FALSE, '2026-02-01 18:10:00', NULL),
(4, 1, FALSE, '2026-02-14 12:00:00', '2026-03-01 08:30:00'),
(1, 2, FALSE, '2026-01-16 09:00:00', NULL),
(2, 2, TRUE, '2026-01-15 12:35:00', NULL),
(5, 2, FALSE, '2026-03-03 17:00:00', NULL),
(1, 3, TRUE, '2026-02-05 21:05:00', NULL),
(5, 3, FALSE, '2026-03-04 20:15:00', NULL);

-- 5. Channel memberships
INSERT INTO channel_memberships (user_id, channel_id, mod_status, join_date, leave_date) VALUES
(1, 1, TRUE, '2026-01-10 10:05:00', NULL),
(2, 1, FALSE, '2026-01-12 15:05:00', NULL),
(3, 1, FALSE, '2026-02-01 18:15:00', NULL),
(1, 2, TRUE, '2026-01-10 10:10:00', NULL),
(2, 2, FALSE, '2026-01-13 11:20:00', NULL),
(2, 3, TRUE, '2026-01-15 12:40:00', NULL),
(5, 3, FALSE, '2026-03-03 17:05:00', NULL),
(2, 4, FALSE, '2026-01-18 19:00:00', NULL),
(1, 5, TRUE, '2026-02-05 21:10:00', NULL),
(5, 5, FALSE, '2026-03-04 20:20:00', NULL),
(1, 6, FALSE, '2026-02-06 22:00:00', NULL);

-- 6. Messages (covers normal, edited with original_body, censored_body, and NULL sender_id)
INSERT INTO messages (body, sent_time, sender_id, channel_id, edited, original_body, censored_body, moderation_status) VALUES
('Anyone down for Brass: Birmingham this Thursday?', '2026-03-05 18:30:00', 1, 2, FALSE, NULL, NULL, 'approved'),
('Count me in! I can bring snacks.', '2026-03-05 18:35:12', 2, 2, TRUE, 'Count me in! Ill bring snacks.', NULL, 'approved'),
('Testing a new tilemap collision pass today.', '2026-03-06 10:15:00', 2, 4, FALSE, NULL, NULL, 'bypassed'),
('This message had some harsh words filtered out.', '2026-03-06 14:20:45', 3, 1, FALSE, 'This message had some [redacted] words filtered out.', 'This message had some *** words filtered out.', 'censored'),
('Archived announcement from a former member.', '2026-02-20 09:00:00', NULL, 1, FALSE, NULL, NULL, 'bypassed'),
('Double feature tonight at 10 PM.', '2026-03-07 20:00:00', 5, 5, FALSE, NULL, NULL, 'approved');

-- 7. User tokens (64-char SHA-256 hex strings; active, expired, and revoked)
INSERT INTO user_tokens (user_id, token_hash, creation_date, expiration_date, revoked_date) VALUES
(1, 'a3f0c8e2b1d496758092f1e3c4b5a6d7e8f90123456789abcdef0123456789ab', '2026-12-01 08:00:00', '2027-01-01 08:00:00', NULL),
(2, 'b4e1d9f3c2a587649103e2f4d5c6b7a8f9e0123456789abcdef0123456789cd', '2026-12-02 12:00:00', '2027-01-02 12:00:00', NULL),
(3, 'c5f2e0a4d3b698750214f3e5c6d7a8b9e0f123456789abcdef0123456789ef', '2026-10-01 10:00:00', '2026-11-01 10:00:00', NULL),
(5, 'd6a3f1b5e4c709861325a4f6d7e8b9c0f1a23456789abcdef012345678912', '2026-11-15 15:30:00', '2026-12-15 15:30:00', '2026-11-20 09:10:00');