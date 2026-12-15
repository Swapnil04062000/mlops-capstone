az extension add -n containerapp --upgrade
az group create -n rg-mlopsdev-app -l eastus
az containerapp env create -n cae-mlopsdev -g rg-mlopsdev-app -l eastus
az identity create -g rg-mlopsdev-app -n id-aca-pull
$IDID = az identity show -g rg-mlopsdev-app -n id-aca-pull --query id -o tsv
$IDPR = az identity show -g rg-mlopsdev-app -n id-aca-pull --query principalId -o tsv
az role assignment create --assignee-object-id $IDPR --assignee-principal-type ServicePrincipal --role AcrPull --scope $ACRID

az containerapp create -n ca-churn-dev -g rg-mlopsdev-app --environment cae-mlopsdev --image $LS/churn-api:0.1 --user-assigned $IDID --registry-server $LS --registry-identity $IDID --target-port 8000 --ingress external --min-replicas 0 --max-replicas 2
az containerapp create -n ca-churn-prod -g rg-mlopsdev-app --environment cae-mlopsdev --image $LS/churn-api:0.1 --user-assigned $IDID --registry-server $LS --registry-identity $IDID --target-port 8000 --ingress external --min-replicas 0 --max-replicas 2

$FQDN = az containerapp show -n ca-churn-dev -g rg-mlopsdev-app --query properties.configuration.ingress.fqdn -o tsv
Invoke-RestMethod "https://$FQDN/health"
Invoke-RestMethod -Method Post -Uri "https://$FQDN/predict" -ContentType 'application/json' -Body '{"tenure":12,"monthly_charges":80}'