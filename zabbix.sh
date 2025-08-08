#!/bin/bash

# Lista dos servidores
SERVIDORES=(
"cwvh4" "cwvh5" "cwvh6" "cwvh7" "cwvh9" "cwvh10" "cwvh11" "cwvh12"
"cwvh13" "cwvh14" "cwvh15" "cwvh16" "cwvh17" "cwvh18" "cwvh40" "cwvh41"
"cwvh42" "cwvh44" "cwvh45" "cwvh51" "cwvh52" "cwvh53" "cwvh54" "cwvh55"
)

# Caminho do arquivo remoto
CAMINHO_ARQUIVO="/etc/zabbix/zabbix_agent2.d/linux.conf"

# Linha(s) que você quer adicionar
NOVAS_LINHAS=$(cat << 'EOF'
UserParameter=system.cpu.clock,lscpu | grep "CPU MHz" | cut -d: -f2
UserParameter=system.modelo,dmidecode -s system-product-name
UserParameter=system.sn,dmidecode -s system-serial-number
UserParameter=system.ipmi,ipmitool mc getsysinfo delloem_url
EOF
)

# Loop para iterar pelos servidores
for HOST in "${SERVIDORES[@]}"; do
  echo "Configurando o servidor: $HOST"

  ssh "$HOST" "
    cp $CAMINHO_ARQUIVO ${CAMINHO_ARQUIVO}.bak &&
    echo \"$NOVAS_LINHAS\" > $CAMINHO_ARQUIVO &&
    systemctl restart zabbix-agent2 &&
    systemctl is-active --quiet zabbix-agent2
  "

  if [ $? -eq 0 ]; then
    echo "$HOST: zabbix-agent2 está ativo e rodando."
  else
    echo "$HOST: falha ao reiniciar ou serviço inativo."
  fi
done
