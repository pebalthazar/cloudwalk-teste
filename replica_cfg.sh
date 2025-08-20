PG_MASTER_IP=$(az container show --resource-group <your-resource-group> --name cloudwalkdemo1 --query ipAddress.ip --output tsv)

psql -h $PG_MASTER_IP -U postgres -d postgres -c "CREATE ROLE replicator WITH REPLICATION PASSWORD 'replicatorpass' LOGIN;"

