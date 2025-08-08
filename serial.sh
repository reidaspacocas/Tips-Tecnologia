#!/bin/bash

# Lista de hosts (pode vir de um arquivo ou array)
hosts=("cwvh1" "cwvh2" "cwvh3" "cwvh4" "cwvh5" "cwvh6" "cwvh7" "cwvh9" "cwvh10" "cwvh11" "cwvh12" "cwvh13" "cwvh14" "cwvh15" "cwvh16" "cwvh17" "cwvh18" "cwvh40" "cwvh41" "cwvh42" "cwvh44" "cwvh45" "cwvh51" "cwvh52" "cwvh53" "cwvh54" "cwvh55")

# Comando que você quer executar remotamente
comando="dmidecode -s system-serial-number"  # substitua pelo que desejar

# Loop pelos hosts
for host in "${hosts[@]}"; do
  echo "Conectando em $host"
  ssh root@$host "$comando"
  echo "---"
done
