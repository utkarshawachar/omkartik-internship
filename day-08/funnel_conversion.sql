WITH funnel_steps AS (
    SELECT
        u.user_id,
        u.acquisition_channel,
        MAX(CASE WHEN e.event_name = 'signup' THEN 1 ELSE 0 END) AS step_1_signup,
        MAX(CASE WHEN e.event_name = 'onboarding_start' THEN 1 ELSE 0 END) AS step_2_onboarding_start,
        MAX(CASE WHEN e.event_name = 'onboarding_complete' THEN 1 ELSE 0 END) AS step_3_onboarding_complete,
        MAX(CASE WHEN e.event_name = 'first_action' THEN 1 ELSE 0 END) AS step_4_first_action,
        MAX(CASE WHEN e.event_name = 'checkout_start' THEN 1 ELSE 0 END) AS step_5_checkout_start,
        MAX(CASE WHEN e.event_name = 'purchase' THEN 1 ELSE 0 END) AS step_6_purchase
    FROM users u
    LEFT JOIN events e
        ON u.user_id = e.user_id
    GROUP BY u.user_id, u.acquisition_channel
),
stage_counts AS (
    SELECT 1 AS step_order, '1. Signup' AS stage_name, SUM(step_1_signup) AS users_at_stage FROM funnel_steps
    UNION ALL
    SELECT 2, '2. Onboarding Start', SUM(step_2_onboarding_start) FROM funnel_steps
    UNION ALL
    SELECT 3, '3. Onboarding Complete', SUM(step_3_onboarding_complete) FROM funnel_steps
    UNION ALL
    SELECT 4, '4. First Action', SUM(step_4_first_action) FROM funnel_steps
    UNION ALL
    SELECT 5, '5. Checkout Start', SUM(step_5_checkout_start) FROM funnel_steps
    UNION ALL
    SELECT 6, '6. Purchase', SUM(step_6_purchase) FROM funnel_steps
),
funnel_metrics AS (
    SELECT
        step_order,
        stage_name,
        users_at_stage,
        LAG(users_at_stage) OVER (ORDER BY step_order) AS prev_stage_users,
        FIRST_VALUE(users_at_stage) OVER (ORDER BY step_order) AS top_of_funnel_users
    FROM stage_counts
)
SELECT
    stage_name,
    users_at_stage,
    COALESCE(prev_stage_users - users_at_stage, 0) AS users_dropped_from_prev,
    CASE
        WHEN prev_stage_users IS NULL THEN 100.0
        WHEN prev_stage_users = 0 THEN 0.0
        ELSE ROUND(100.0 * users_at_stage / prev_stage_users, 1)
    END AS step_conversion_pct,
    ROUND(100.0 * users_at_stage / top_of_funnel_users, 1) AS overall_from_signup_pct,
    CASE
        WHEN prev_stage_users IS NULL OR prev_stage_users = 0 THEN 0.0
        ELSE ROUND(100.0 * (prev_stage_users - users_at_stage) / prev_stage_users, 1)
    END AS step_drop_off_pct
FROM funnel_metrics
ORDER BY step_order;

-- Single biggest funnel leak query
WITH funnel_steps AS (
    SELECT
        u.user_id,
        MAX(CASE WHEN e.event_name = 'signup' THEN 1 ELSE 0 END) AS s1,
        MAX(CASE WHEN e.event_name = 'onboarding_start' THEN 1 ELSE 0 END) AS s2,
        MAX(CASE WHEN e.event_name = 'onboarding_complete' THEN 1 ELSE 0 END) AS s3,
        MAX(CASE WHEN e.event_name = 'first_action' THEN 1 ELSE 0 END) AS s4,
        MAX(CASE WHEN e.event_name = 'checkout_start' THEN 1 ELSE 0 END) AS s5,
        MAX(CASE WHEN e.event_name = 'purchase' THEN 1 ELSE 0 END) AS s6
    FROM users u
    LEFT JOIN events e ON u.user_id = e.user_id
    GROUP BY u.user_id
),
stages AS (
    SELECT 1 AS ord, 'Signup -> Onboarding Start' AS transition, SUM(s1) AS from_u, SUM(s2) AS to_u FROM funnel_steps
    UNION ALL
    SELECT 2, 'Onboarding Start -> Onboarding Complete', SUM(s2), SUM(s3) FROM funnel_steps
    UNION ALL
    SELECT 3, 'Onboarding Complete -> First Action', SUM(s3), SUM(s4) FROM funnel_steps
    UNION ALL
    SELECT 4, 'First Action -> Checkout Start', SUM(s4), SUM(s5) FROM funnel_steps
    UNION ALL
    SELECT 5, 'Checkout Start -> Purchase', SUM(s5), SUM(s6) FROM funnel_steps
)
SELECT
    transition AS biggest_funnel_leak,
    from_u AS users_entered,
    to_u AS users_converted,
    (from_u - to_u) AS lost_users,
    ROUND(100.0 * (from_u - to_u) / NULLIF(from_u, 0), 1) AS leak_rate_pct
FROM stages
ORDER BY lost_users DESC, leak_rate_pct DESC
LIMIT 1;