##  Установка и запуск Prometheus и Grafana ##
###  Prometheus ###
1. Установка Prometheus  
Перед использованием prometheus server создадим для него нового пользователя, так как не рекомендуется запускать от root, из соображений безопасности.  
    **sudo useradd --no-create-home prometheus** - этой командой создадим пользователя без домашней директории.

    После этого установка Prometheus  
Для установки будем использовать последнюю актуальную версию с репозитория:
Скачаем архив:   
**wget https://github.com/prometheus/prometheus/releases/download/v3.5.0/prometheus-3.5.0.linux-amd64.tar.gz**  
Разархивируем его:  
**tar xvf prometheus-3.5.0.linux-amd64.tar.g**  
В архиве интересуют: исполняемый файл (prometheus), и утилита проверки конфигов (promtool).  
    ![Prometheus](./img/prometheus_1.png)   
После этого переместим файлы по пути /usr/local/bin  
    ![Prometheus](./img/prometheus_copy_files.png)   
Создаем деректорию **/etc/prometheus** и файл конфигурации **prometheus.yml**  
и проверим готовый конфиг.  
    ![Prometheus](./img/prometheus_config.png)   
**scrape_interval** — как часто собирать метрики  
**evaluation_interval** — как часто проверять правила alert'ов  
**targets: ["localhost:9090"]** — мониторим сам Prometheus  
 
2. Настройка systemd-сервиса  
systemd-сервис позволяет работать prometheus в фоне, а так же стартовать вмесете с системой и перезапускаться при сбоях.  
Для настройки необходимо создать файл сервиса:  
**/etc/systemd/system/prometheus.service**  
    ![Prometheus](./img/prometheus_systemd.png)  
После редактирования файла, перезагружаем конфигурация systemd, запускаем службу prometheus и включаем ее автозапуск.  

###  Grafana ###  
После того как установлен prometheus, получаем хранение метрик. И можем использовать grafana для отображение данных в виде графиков, схем и диограмм.

1. Установка Grafana
Перед добавлением репозитория необходимо импортировать GPG-ключ для проверки подлинности пакетов. Выполнив команду:  
**curl -s https://packages.grafana.com/gpg.key | sudo gpg --batch --no-default-keyring --keyring gnupg-ring:/etc/apt/trusted.gpg.d/grafana_key.gpg --import**  
Так мы загрузим ключи с сразу добавим в отдельный файл. Этому файлу изменим права доступа:  
**sudo chmod 644 /etc/apt/trusted.gpg.d/grafana_key.gpg**  
чтение и запись доступно только владельцу, а остальным лишь чтение файла.  
После добавленного ключа, можно добавить официальный репозиторий grafana:  
**echo "deb https://packages.grafana.com/oss/deb stable main" | sudo tee -a /etc/apt/sources.list.d/grafana.list**  
Этой командой добавляется строка с адресом репозитория в стандартный путь для новых (добавленных) репозиториев.  
После добавления репозитория можно стандартной командой установить необходимый пакет, обновив перед этим список доступных пакетов из всех репозиториев:  
**sudo apt-get update**  
**sudo apt-get install -y grafana**  
    ![Grafana](./img/grafana_install.png)  
Запуск grafana-server, так же аналогично можно настроить systemd-сервис.  
    ![Grafana](./img/grafana_status.png)  

###  Node Exporter ###  
После того как установлен prometheus, получаем хранение метрик, а grafana отвечает за их визуализацию, отображение. И теперь необходимо получить все интересующие нас метрики (CPU, RAM, Диски и т.д). Для этого установим **Node Exporter**.  
1. Установка node exporter
Аналогично установке prometheus выполним действия по созданию пользователя, скачиванию архива из репозитория, и его распаковке.  
    ![Exporter](./img/node-exporter_install.png)  
Аналогично настроим запуск как службы:  
    ![Exporter](./img/node-exporter_systemd.png)  

2. Для того чтобы prometheus получал данные от node-exporter, отредактируем конфиг: **prometheus.yml**  
    ![Prometheus-config](./img/node-exporter_prometheus-config.png)  



###  Веб-интерфейс ###  
В интерфейсе prometheus отображаются метрики, собираемые Prometheus, и node-exporter:  
    ![web](./img/web_prometheus.png)  

Открыв  интерфейс Grafana можно создавать свой dashboard с необходимыми метриками:  
    ![web](./img/web_grafana.png)  
перед этим в разделе **Data source** необходимо добавить prometheus по его адресу и порту:  
    ![web](./img/web_grafana-datas.png)  


### Дашборд Grafana  ###  
Графики отображают: ЦПУ, доступную оперативной памяти, свободное место и кол-во операций ввода/вывода на жестком диске.  
При запуске **stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s** наблюдаются изменния на графиках:  
    ![stress](./img/grafana_stress.png)  

Аналогичные изменения наблюдаются при работе скрипта из части 2. Используемая память увеличивается пока работает скрипт, и уменьшается при удалении файлов:  
    ![stress](./img/grafana_script.png)  

##  Импорт готового дашборда ##

### Node Exporter Quickstart and Dashboard ###
Для того чтобы установить уже готовый дашборд в интерфейсе grafana выполним следующие действия:  
Открыв раздел **Dashboards** в правой части открыв выпадающее меню **new** выбрать пункт **import**  

![Dashboards](./img/grafana_import-dashboard.png)   

Далее нам нужен ID готового дашборда, либо его URL. 
Для этого можно воспользоваться сайтом **https://grafana.com/grafana/dashboards**  
На этом ресурсе представленно множество готовых решений, под различные задачи. В нашем случае ищем: **Node Exporter Quickstart and Dashboard**

![Dashboards](./img/grafana_import-dashboard_2.png)   

После успешного импорта, открываем новый dashboard:  
![Dashboards](./img/grafana_Node_Exporter-Quickstart.png)   

### Node Exporter Quickstart and Dashboard ###
Запустил скрипт  из второй части, следом запустил удаление этих файлов, на графиках видны изменения. Увеличение используемой памяти, а так же ее освобождение.  
![Dashboards](./img/grafana_script_2.png)   

А так же запуск утилиты stress. **stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s**  
 ![Dashboards](./img/grafana_stess.png)   

При работе **iperf3** заметно увеличивается нагрузка сетевого интерфейса:  
 ![Dashboards](./img/grafana_iperf3.png)   
