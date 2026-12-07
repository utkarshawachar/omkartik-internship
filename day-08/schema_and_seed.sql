-- Users table: when each user signed up
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    signup_date DATE NOT NULL,
    acquisition_channel VARCHAR(50)
);

-- Events table: funnel & engagement events
CREATE TABLE events (
    event_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    event_name VARCHAR(50) NOT NULL, -- 'signup', 'onboarding_start', 'onboarding_complete', 'first_action', 'checkout_start', 'purchase'
    event_timestamp TIMESTAMP NOT NULL
);

INSERT INTO users (user_id, signup_date, acquisition_channel) VALUES
(1, '2026-06-05', 'Organic Search'),
(2, '2026-06-12', 'Paid Social'),
(3, '2026-06-18', 'Referral'),
(4, '2026-06-25', 'Organic Search'),
(5, '2026-07-02', 'Paid Search'),
(6, '2026-07-09', 'Paid Social'),
(7, '2026-07-15', 'Organic Search'),
(8, '2026-07-22', 'Referral'),
(9, '2026-08-03', 'Paid Social'),
(10, '2026-08-11', 'Organic Search'),
(11, '2026-08-19', 'Paid Search'),
(12, '2026-08-27', 'Referral'),
(13, '2026-09-04', 'Organic Search'),
(14, '2026-09-14', 'Paid Social'),
(15, '2026-09-21', 'Paid Search'),
(16, '2026-10-03', 'Organic Search'),
(17, '2026-10-12', 'Referral'),
(18, '2026-10-25', 'Paid Social'),
(19, '2026-11-05', 'Organic Search'),
(20, '2026-11-18', 'Paid Search'),
(21, '2026-12-01', 'Organic Search'),
(22, '2026-12-03', 'Paid Social');

INSERT INTO events (event_id, user_id, event_name, event_timestamp) VALUES
-- Cohort June 2026 (users 1-4)
(1, 1, 'signup', '2026-06-05 10:00:00'), (2, 1, 'onboarding_start', '2026-06-05 10:05:00'),
(3, 1, 'onboarding_complete', '2026-06-05 10:15:00'), (4, 1, 'first_action', '2026-06-05 11:00:00'),
(5, 1, 'checkout_start', '2026-06-05 11:10:00'), (6, 1, 'purchase', '2026-06-05 11:15:00'),
(7, 1, 'purchase', '2026-07-10 14:00:00'), -- M1 active
(8, 1, 'first_action', '2026-08-15 09:00:00'), -- M2 active
(9, 1, 'purchase', '2026-09-12 16:30:00'), -- M3 active
(10, 1, 'first_action', '2026-10-08 12:00:00'), -- M4 active
(11, 1, 'purchase', '2026-11-20 15:00:00'), -- M5 active
(12, 1, 'first_action', '2026-12-02 10:00:00'), -- M6 active

(13, 2, 'signup', '2026-06-12 09:00:00'), (14, 2, 'onboarding_start', '2026-06-12 09:04:00'),
(15, 2, 'onboarding_complete', '2026-06-12 09:20:00'), (16, 2, 'first_action', '2026-06-12 10:00:00'),
(17, 2, 'checkout_start', '2026-06-12 10:05:00'),
(18, 2, 'first_action', '2026-07-18 11:00:00'), -- M1 active
(19, 2, 'purchase', '2026-08-22 13:00:00'), -- M2 active

(20, 3, 'signup', '2026-06-18 14:00:00'), (21, 3, 'onboarding_start', '2026-06-18 14:10:00'),
(22, 3, 'first_action', '2026-07-05 17:00:00'), -- M1 active

(23, 4, 'signup', '2026-06-25 18:00:00'), (24, 4, 'onboarding_start', '2026-06-25 18:02:00'),

-- Cohort July 2026 (users 5-8)
(25, 5, 'signup', '2026-07-02 08:00:00'), (26, 5, 'onboarding_start', '2026-07-02 08:10:00'),
(27, 5, 'onboarding_complete', '2026-07-02 08:25:00'), (28, 5, 'first_action', '2026-07-02 09:00:00'),
(29, 5, 'checkout_start', '2026-07-02 09:10:00'), (30, 5, 'purchase', '2026-07-02 09:20:00'),
(31, 5, 'first_action', '2026-08-05 10:00:00'), -- M1
(32, 5, 'purchase', '2026-09-09 11:00:00'), -- M2
(33, 5, 'first_action', '2026-10-14 15:00:00'), -- M3
(34, 5, 'purchase', '2026-11-11 12:00:00'), -- M4

(35, 6, 'signup', '2026-07-09 12:00:00'), (36, 6, 'onboarding_start', '2026-07-09 12:05:00'),
(37, 6, 'onboarding_complete', '2026-07-09 12:30:00'),
(38, 6, 'first_action', '2026-08-19 16:00:00'), -- M1

(39, 7, 'signup', '2026-07-15 11:00:00'), (40, 7, 'onboarding_start', '2026-07-15 11:08:00'),
(41, 7, 'onboarding_complete', '2026-07-15 11:25:00'), (42, 7, 'first_action', '2026-07-15 12:00:00'),
(43, 7, 'checkout_start', '2026-07-15 12:15:00'),

(44, 8, 'signup', '2026-07-22 15:00:00'),

-- Cohort August 2026 (users 9-12)
(45, 9, 'signup', '2026-08-03 10:00:00'), (46, 9, 'onboarding_start', '2026-08-03 10:05:00'),
(47, 9, 'onboarding_complete', '2026-08-03 10:20:00'), (48, 9, 'first_action', '2026-08-03 10:50:00'),
(49, 9, 'checkout_start', '2026-08-03 11:00:00'), (50, 9, 'purchase', '2026-08-03 11:10:00'),
(51, 9, 'purchase', '2026-09-10 14:00:00'), -- M1
(52, 9, 'first_action', '2026-10-22 10:00:00'), -- M2
(53, 9, 'purchase', '2026-11-28 17:00:00'), -- M3

(54, 10, 'signup', '2026-08-11 09:30:00'), (55, 10, 'onboarding_start', '2026-08-11 09:40:00'),
(56, 10, 'onboarding_complete', '2026-08-11 10:00:00'),
(57, 10, 'first_action', '2026-09-02 08:00:00'), -- M1

(58, 11, 'signup', '2026-08-19 13:00:00'), (59, 11, 'onboarding_start', '2026-08-19 13:05:00'),
(60, 11, 'onboarding_complete', '2026-08-19 13:20:00'), (61, 11, 'first_action', '2026-08-19 14:00:00'),
(62, 11, 'checkout_start', '2026-08-19 14:10:00'),

(63, 12, 'signup', '2026-08-27 16:00:00'), (64, 12, 'onboarding_start', '2026-08-27 16:03:00'),

-- Cohort September 2026 (users 13-15)
(65, 13, 'signup', '2026-09-04 10:00:00'), (66, 13, 'onboarding_start', '2026-09-04 10:05:00'),
(67, 13, 'onboarding_complete', '2026-09-04 10:20:00'), (68, 13, 'first_action', '2026-09-04 10:45:00'),
(69, 13, 'checkout_start', '2026-09-04 11:00:00'), (70, 13, 'purchase', '2026-09-04 11:12:00'),
(71, 13, 'purchase', '2026-10-05 12:00:00'), -- M1
(72, 13, 'first_action', '2026-11-12 14:00:00'), -- M2

(73, 14, 'signup', '2026-09-14 11:00:00'), (74, 14, 'onboarding_start', '2026-09-14 11:05:00'),
(75, 14, 'onboarding_complete', '2026-09-14 11:25:00'),
(76, 14, 'first_action', '2026-10-18 09:00:00'), -- M1

(77, 15, 'signup', '2026-09-21 15:00:00'), (78, 15, 'onboarding_start', '2026-09-21 15:10:00'),

-- Cohort October 2026 (users 16-18)
(79, 16, 'signup', '2026-10-03 09:00:00'), (80, 16, 'onboarding_start', '2026-10-03 09:05:00'),
(81, 16, 'onboarding_complete', '2026-10-03 09:20:00'), (82, 16, 'first_action', '2026-10-03 09:50:00'),
(83, 16, 'checkout_start', '2026-10-03 10:00:00'), (84, 16, 'purchase', '2026-10-03 10:15:00'),
(85, 16, 'first_action', '2026-11-04 11:00:00'), -- M1

(86, 17, 'signup', '2026-10-12 14:00:00'), (87, 17, 'onboarding_start', '2026-10-12 14:05:00'),
(88, 17, 'onboarding_complete', '2026-10-12 14:25:00'), (89, 17, 'first_action', '2026-10-12 15:00:00'),
(90, 17, 'checkout_start', '2026-10-12 15:10:00'),

(91, 18, 'signup', '2026-10-25 17:00:00'), (92, 18, 'onboarding_start', '2026-10-25 17:05:00'),

-- Cohort November 2026 (users 19-20)
(93, 19, 'signup', '2026-11-05 10:00:00'), (94, 19, 'onboarding_start', '2026-11-05 10:05:00'),
(95, 19, 'onboarding_complete', '2026-11-05 10:25:00'), (96, 19, 'first_action', '2026-11-05 11:00:00'),
(97, 19, 'checkout_start', '2026-11-05 11:10:00'), (98, 19, 'purchase', '2026-11-05 11:20:00'),
(99, 19, 'purchase', '2026-12-04 13:00:00'), -- M1

(100, 20, 'signup', '2026-11-18 12:00:00'), (101, 20, 'onboarding_start', '2026-11-18 12:05:00'),

-- Cohort December 2026 (users 21-22)
(102, 21, 'signup', '2026-12-01 09:00:00'), (103, 21, 'onboarding_start', '2026-12-01 09:05:00'),
(104, 21, 'onboarding_complete', '2026-12-01 09:20:00'), (105, 21, 'first_action', '2026-12-01 10:00:00'),
(106, 22, 'signup', '2026-12-03 16:00:00'), (107, 22, 'onboarding_start', '2026-12-03 16:04:00');