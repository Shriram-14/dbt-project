{% snapshot snapshot_session_summary%}

{{
    config(
        target_schema='snapshot',
        unique_key='SESSION_ID',
        strategy='timestamp',
        updated_at='EVENT_TS',
        invalidate_hard_deletes=True
    )
}}

SELECT * FROM {{ref('session_summary')}}

{%endsnapshot%}