#!/bin/sh -l
. ~/.bashrc
. $DIR_UTIL/descr_CPS.sh
set -euvx

i=1
while [[ $i -lt 11 ]]
do
    while `true`
    do
       np=`${DIR_UTIL}/findjobs.sh -m $machine -n stat_test_sps4VScerise -c yes`
       if [[ $np -eq 0 ]]
       then
          break
       fi
       sleep 60
    done
    bsub<perform_stat_test_sps4_sps4VScerise_new3_cassandra.sh
    bsub<perform_stat_test_sps4_sps4VScerise_new3_cassandra_2.sh
    bsub<perform_stat_test_sps4_sps4VScerise_new3.sh
    bsub<perform_stat_test_sps4_sps4VScerise_new3_2.sh
    
    i=$((i + 1))
done
