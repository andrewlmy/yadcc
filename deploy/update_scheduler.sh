
supervisorctl stop yadcc-scheduler 
cp  /data/code/github/yadcc/build64_release/yadcc/scheduler/yadcc-scheduler /yadcc/scheduler/yadcc-scheduler
supervisorctl start yadcc-scheduler 
