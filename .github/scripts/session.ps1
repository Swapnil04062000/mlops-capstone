az extension add -n containerapp --upgrade
az group create -n rg-mlopsdev-app -l eastus
az containerapp env create -n cae-mlopsdev -g rg-mlopsdev-app -l eastus
az identity create -g rg-mlopsdev-app -n id-aca-pull
$IDID = az identity show -g rg-mlopsdev-app -n id-aca-pull --query id -o tsv
$IDPR = az identity show -g rg-mlopsdev-app -n id-aca-pull --query principalId -o tsv
az role assignment create --assignee-object-id $IDPR --assignee-principal-type ServicePrincipal --role AcrPull --scope $ACRID