# Первичная настройка в PowerShell

Рекомендуемый путь — клонировать уже созданный пустой репозиторий. Это одновременно создаст папку проекта, локальный Git и `origin`:

```powershell
cd D:\
git clone https://github.com/fidel-1/architecture-future_2_0.git
cd .\architecture-future_2_0
```

Скопируйте в корень репозитория `AGENTS.md`, `.gitignore`, `PROJECT.md`, папки `Task1`–`Task4`, а исходные материалы — в `materials/`. Затем проверьте:

```powershell
git status --short
git remote -v
```

Для первой рабочей ветки:

```powershell
git switch -c feature/final-project
git add .
git commit -m "chore: initialize final architecture project"
git push -u origin feature/final-project
```

Не запускайте последнюю группу команд, пока не проверите состав файлов и не убедитесь, что в них нет секретов.
