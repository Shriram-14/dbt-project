WITH u AS (
    SELECT * FROM {{ref("user_session_channel")}}

) , st AS(
    SELECT * FROM {{ref("session_timestamp")}}
)
SELECT u.USER_ID , u.SESSION_ID , u.CHANNEL, st.EVENT_TS
FROM u
JOIN st ON u.SESSION_ID = st.SESSION_ID
