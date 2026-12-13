# Architecture Decisions

## Decision 001: Virtualization platform

### Choice
KVM/QEMU + libvirt.

### Alternatives
- VirtualBox
- Proxmox VE

### Reason

Необходимость изучить Linux
virtualization stack и управление
виртуальными машинами через CLI.

### Consequences

Получение практического опыта
работы с KVM, QEMU и libvirt.

## Decision 002: app: frontend | backend

### Choice
Делим frontend и backend, запускаем на одной VM через docker compose.

### Reason

Гибкая архитектура
Легкая реализация
Необходимость изучить работу с Docker
