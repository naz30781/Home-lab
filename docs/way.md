#установка пакетов:
sudo apt update
sudo apt install -y qemu-system-x86 qemu-utils \
    libvirt-daemon-system libvirt-clients \
    virtinst libosinfo-bin \
    ovmf swtpm cpu-checker \
    libguestfs-tools

#Создание виртуалки 

Для создания виртуальной машины я пользуюсь командой:
sudo virt-install \
  --name app-srv \
  --memory 2048 \
  --vcpus 2 \
  --cpu host-passthrough \
  --disk path={Путь для дисков}/disks/app-srv.qcow2,size=20,format=qcow2,bus=virtio \
  --cdrom {Путь до iso файла} \
  --os-variant ubuntu24.04 \
  --network network=default,model=virtio \
  --graphics vnc,listen=127.0.0.1 \
  --boot uefi \
  --noautoconsole

для получения данных для поля os-variant пользуюсь командой 
osinfo-query os | grep -i ubuntu

пока не настраиваю сети и детали подробно.
