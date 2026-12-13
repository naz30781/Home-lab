## установка пакетов:

sudo apt update
sudo apt install -y qemu-system-x86 qemu-utils \
    libvirt-daemon-system libvirt-clients \
    virtinst libosinfo-bin \
    ovmf swtpm cpu-checker \
    libguestfs-tools

## Создание виртуалки 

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

## Настройка SSH

создаем пользователя admin. В /etc/ssh настраиваем вход по ключам(отключаем вход по паролю) (только после созданяи ключей)

с помошью ssh-keygen создаем ключ на хостовой ос. Пробрасываем его на сервер с помошью ssh-copy-id.   


## Создание backend и frontend

Просим Cloud Code написать код для backend(Fast API) и frontend(Node JS). Пишем Dockerfile и docker-compose файлы для них. Создаем репозиторий на github и пушим проекты отдельно.


## Создание Dockerfile для backend и frontend

## Создание docker-compose.yml для БД и для запуска frontend и backend на одном сервере
app-srv:
services:
  api:
    build: ./backend
    env_file: ./backend/.env
    environment: 
      DATABASE_URL: postgresql+psycopg://notes:notes@192.168.122.197:5432/notes
    ports: 
      - "8000:8000"

  web:
    build:
      context: ./frontend
      args: 
          VITE_API_URL: http://192.168.122.248:8000
    ports: 
      - "80:80"


db-srv:
services:
  db:
    image: postgres:16
    restart: unless-stopped
    environment:
      POSTGRES_USER: notes
      POSTGRES_PASSWORD: notes
      POSTGRES_DB: notes
    ports:
      - "0.0.0.0:5432:5432"
    volumes:
      - pgdata:/var/lib/postgresql/data

volumes:
  pgdata:



## Настройка ssh для db-srv

Прокидываем ssh ключ с помощью ssh-copy-id. Отключаем вход по поролю и вход из-под рута. 
