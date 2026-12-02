# ---------------------------------------------------------------------------
# Значения переменных для пилотного контура «Будущее 2.0».
# Ключ сервисного аккаунта лежит вне репозитория, его путь прописан строкой service_account_key_file ниже.
# ---------------------------------------------------------------------------

cloud_id  = "b1gn0tfaui77mji50cf4"
folder_id = "b1gnoou3t4cn182g5j1l"

# JSON-ключ сервисного аккаунта с ролью «Редактор» на каталог
service_account_key_file = "/home/vladislav/yc-key.json"

zone         = "ru-central1-a"
project_name = "sprint11-task4"
subnet_cidr  = ["10.10.1.0/24"]

# Пилотный размер: 2 vCPU / 4 ГБ / HDD 20 ГБ
vm_name       = "sprint11-task4-vm"
vm_cores      = 2
vm_memory     = 4
core_fraction = 100
disk_size     = 20
disk_type     = "network-hdd"

platform_id  = "standard-v3"
image_family = "ubuntu-2204-lts"

ssh_user            = "ubuntu"
ssh_public_key_path = "/home/vladislav/.ssh/id_ed25519.pub"
