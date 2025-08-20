# Create a resource group (if needed)
az group create --name cloudwalkdemo-rg --location eastus

# Create the container instance
az container create \
  --resource-group cloudwalkdemo-rg \
  --name cloudwalkdemo1 \
  --image ubuntu \
  --cpu 1 \
  --memory 1.5 \
  --os-type Linux \
  --command-line "sleep infinity"



# Create the container instance
az container create \
  --resource-group cloudwalkdemo-rg \
  --name cloudwalkdemo2 \
  --image ubuntu \
  --cpu 1 \
  --memory 1.5 \
  --os-type Linux \
  --command-line "sleep infinity"