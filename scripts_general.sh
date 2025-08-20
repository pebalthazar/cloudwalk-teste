
PG_MASTER_IP=$(az container show --resource-group <your-resource-group> --name cloudwalkdemo1 --query ipAddress.ip --output tsv)
PG_REPLICA_IP=$(az container show --resource-group <your-resource-group> --name cloudwalkdemo2 --query ipAddress.ip --output tsv)



PG_MASTER_IP=<cloudwalkdemo1-public-ip>
PG_REPLICA_IP=<cloudwalkdemo2-public-ip>
MASTER_CONTAINER=cloudwalkdemo1
REPLICA_CONTAINER=cloudwalkdemo2

az container exec --resource-group <your-resource-group> --name $MASTER_CONTAINER --exec-command \
  "psql -U postgres -c \"CREATE ROLE replicator WITH REPLICATION PASSWORD 'replicatorpass' LOGIN;\""

az container exec --resource-group <your-resource-group> --name $MASTER_CONTAINER --exec-command \
  "echo \"wal_level = replica\nmax_wal_senders = 3\" >> /var/lib/postgresql/data/postgresql.conf"

az container exec --resource-group <your-resource-group> --name $MASTER_CONTAINER --exec-command \
  "echo \"host replication replicator $PG_REPLICA_IP/32 md5\" >> /var/lib/postgresql/data/pg_hba.conf"

az container exec --resource-group <your-resource-group> --name $MASTER_CONTAINER --exec-command \
  "pg_ctl reload"

az container exec --resource-group <your-resource-group> --name $REPLICA_CONTAINER --exec-command \
  "pg_ctl stop"

az container exec --resource-group <your-resource-group> --name $REPLICA_CONTAINER --exec-command \
  "pg_basebackup -h $PG_MASTER_IP -D /var/lib/postgresql/data --username=replicator --password --wal-method=stream"

az container exec --resource-group <your-resource-group> --name $REPLICA_CONTAINER --exec-command \
  "touch /var/lib/postgresql/data/standby.signal"

az container exec --resource-group <your-resource-group> --name $REPLICA_CONTAINER --exec-command \
  "echo \"primary_conninfo = 'host=$PG_MASTER_IP port=5432 user=replicator password=replicatorpass'\" >> /var/lib/postgresql/data/postgresql.conf"

az container exec --resource-group <your-resource-group> --name $REPLICA_CONTAINER --exec-command \
  "pg_ctl start"