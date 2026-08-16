# Task4 — значения переменных. Секретов здесь нет: токен передаётся через env YC_TOKEN.
# Перед apply подставить реальные cloud_id и folder_id своего облака.

cloud_id  = "b1gsno3ea5u2pbmmmkj1" # cloud-fidel-1
folder_id = "b1gc48ln0ooh1kdb5b7s" # default
zone      = "ru-central1-a"

project     = "future20"
subnet_cidr = "10.20.0.0/24"
admin_cidr  = "195.33.238.190/32" # текущий внешний IPv4 администратора

# VM портала самообслуживания
portal_cores     = 2
portal_memory    = 4
portal_disk_size = 30

# VM платформы данных
data_cores          = 4
data_memory         = 8
data_boot_disk_size = 50
data_disk_size      = 100
