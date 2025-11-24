for node in $(cat users.txt)
do
    echo $node
 
    ssh -i /root/.ssh/server_key $node supervisorctl stop yadcc-daemon
    scp -i /root/.ssh/server_key /data/code/github/yadcc/build64_release/yadcc/daemon/yadcc-daemon $node:/yadcc/daemon/yadcc-daemon
    scp -i /root/.ssh/server_key yadcc-daemon.ini $node:/etc/supervisord.d/

    ssh -i /root/.ssh/server_key $node supervisorctl update 
    ssh -i /root/.ssh/server_key $node supervisorctl start yadcc-daemon

done   