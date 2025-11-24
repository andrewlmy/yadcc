for node in $(cat servants.txt users.txt)
do
    echo $node
    ssh -i /root/.ssh/server_key $node "dnf install -y gcc-toolset-9-gcc-c++ gcc-toolset-9-binutils"
done
