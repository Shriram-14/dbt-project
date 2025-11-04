SELECT
    USER_ID,
    SESSION_ID,
    CHANNEL
FROM {{source('raw','user_session_channel')}}  
WHERE SESSION_ID IS NOT NULL  