SELECT
    SESSION_ID,
    EVENT_TS
FROM {{source('raw' , 'session_timestamp')}}  
WHERE SESSION_ID IS NOT NULL  

