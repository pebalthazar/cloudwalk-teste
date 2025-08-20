
PG_MASTER_IP=$(az container show --resource-group <your-resource-group> --name cloudwalkdemo1 --query ipAddress.ip --output tsv)


psql -h $PG_MASTER_IP -U postgres -d testDB <<EOF
INSERT INTO orders (item, quantity,order_date) VALUES
  ('Apple', 10,current_date),
  ('Banana', 20,current_date),
  ('Orange', 15,current_date),
  ('Grapes', 12,current_date),
  ('Mango', 8,current_date),
  ('Pineapple', 5,current_date),
  ('Strawberry', 18,current_date),
  ('Blueberry', 7,current_date),
  ('Watermelon', 3,current_date),
  ('Peach', 14,current_date),
  ('Cherry', 9,current_date),
  ('Pear', 11,current_date),
  ('Plum', 6,current_date);

psql -h $PG_MASTER_IP -U postgres -d postgres -c "CREATE ROLE replicator WITH REPLICATION PASSWORD 'replicatorpass' LOGIN;"

