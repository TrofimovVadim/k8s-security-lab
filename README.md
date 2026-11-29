# Kubernetes Security Hardening Lab

Практическая лаборатория по выявлению и устранению уязвимостей конфигурации в Kubernetes.

## Что реализовано в проекте
1. **Аудит и харденинг подов (`bad-pod.yaml` and `good-pod.yaml`):**
   - Устранён запуск контейнера от имени суперпользователя (`runAsNonRoot: true`, `runAsUser: 1000`).
   - Отключён привилегированный режим (`privileged: false`) и повышение привилегий (`allowPrivilegeEscalation: false`).
   - Корневая файловая система переведена в режим только для чтения (`readOnlyRootFilesystem: true`).
   - Сброшены системные привилегии ядра (`capabilities.drop: ["ALL"]`) и включён профиль `seccompProfile: RuntimeDefault`.
2. **Статический анализ манифестов (IaC Scanning):**
   - Проведена проверка конфигураций с помощью сканера **Trivy** (`trivy config`), количество ошибок безопасности сокращено вдвое (все критические уязвимости устранены).
3. **Защита на уровне кластера (Pod Security Admission):**
   - Настроено изолированное пространство имён с политикой принудительной блокировки небезопасных подов (`pod-security.kubernetes.io/enforce=restricted`).
