
{{
    config(
        materialized = 'table',
        database = 'HRMS_DEV',
        schema = 'RAW',
        tags = ['stg']
    )
}}


select 
ATTENDANCEID
,EMPLOYEEID
,ATTENDANCEDATE
,CHECKINTIME
,CHECKOUTTIME
,TOTALHOURS
,STATUS
,LATEMINUTES
,OVERTIMEHOURS
,WORKMODE
,current_timestamp() as load_datetime 
from  HRMS_DEV.RAW.RAW_ATTENDANCE
