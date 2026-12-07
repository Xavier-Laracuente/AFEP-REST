
nrep=64

jobmin=27
jobmax=27

devices=0,1,2,3

steps_per_job=$(grep n_runs rex.conf | awk '{print $3}')

if [ $jobmin -eq 0 ]
then
  rm job*.conf job*.log
  rm -r output
  mkdir output
  for i in $(seq 0 $(($nrep - 1)))
  do
    mkdir output/$i
  done
fi

for i in $(seq $jobmin $jobmax)
do
  echo $i

  # Check if job has been run
  if [ -r job${i}.conf ] || [ -r job${i}.log ]
  then
    echo "Error: job already exists."
    exit
  fi

  # Build configuration
  echo 'source ran2.tcl' > job${i}.conf
  echo 'source rex.conf' >> job${i}.conf
  if [ $i -gt 0 ]
  then
    previous_step=$(($i * $steps_per_job))
    previous_jobid=$(($i - 1))
    step=$(($previous_step + $steps_per_job))
    echo 'source [format $output_root.job'${previous_jobid}'.restart'${previous_step}'.tcl ""]' >> job${i}.conf
    echo 'set n_runs '${step} >> job${i}.conf
  fi
  echo 'if { ! [catch numPes] } { source rest2_npt.namd }' >> job${i}.conf

  # --- # Run job # --- #

  /home/xlaracue/NAMD/NAMD_3.0.1_Linux-x86_64-netlrts-smp-CUDA/charmrun /home/xlaracue/NAMD/NAMD_3.0.1_Linux-x86_64-netlrts-smp-CUDA/namd3 +idlepoll ++local +p${nrep} +ppn 1 +replicas $nrep +devicesperreplica 1 +devices $devices job${i}.conf +stdout output/%d/job${i}.%d.log 2>&1 | tee job${i}.log

done

