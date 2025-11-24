
node=10.74.65.203
ssh -i /root/.ssh/server_key  $node supervisorctl stop yadcc-cache 
scp -i /root/.ssh/server_key  /data/code/github/yadcc/build64_release/yadcc/cache/yadcc-cache $node:/yadcc/cache/yadcc-cache
ssh -i /root/.ssh/server_key  $node supervisorctl start yadcc-cache 
