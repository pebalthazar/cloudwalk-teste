PG_MASTER_IP=$(az container show --resource-group <your-resource-group> --name cloudwalkdemo1 --query ipAddress.ip --output tsv)
PG_REPLICA_IP=$(az container show --resource-group <your-resource-group> --name cloudwalkdemo2 --query ipAddress.ip --output tsv)

psql -h $PG_MASTER_IP -U postgres -d postgres -c "CREATE DATABASE testDB;"
psql -h $PG_MASTER_IP -U postgres -d testDB -c "CREATE TABLE orders (id SERIAL PRIMARY KEY, item TEXT, quantity INT, order_date date);"

psql -h $PG_REPLICA_IP -U postgres -d postgres -c "CREATE DATABASE testDB;"
psql -h $PG_REPLICA_IP -U postgres -d testDB -c "CREATE TABLE orders (id SERIAL PRIMARY KEY, item TEXT, quantity INT,order_date date);"