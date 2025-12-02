# Azure Landing Zone Deployment

## 📂 Folder Structure
```
AzureLandingZone/
│
├── management/
│   ├── mg.bicep                  # Management Group creation
│   ├── mg-role-assignments.bicep # Role assignments at MG level
│   ├── policy-baseline.bicep     # Baseline policy assignments
│   ├── policy-nonprod.bicep      # Non-prod policy assignments
│   ├── policy-prod.bicep         # Prod policy assignments (optional)
│
├── policyDefinitions/
│   ├── allowed-regions.bicep
│   ├── deny-anonymous-storage.bicep
│   ├── deny-public-network-access.bicep
│   ├── enforce-diagnostics-settings.bicep
│   ├── enforce-https-tls.bicep
│   ├── require-diagnostic-logs.bicep
│   ├── require-managed-identities.bicep
│   ├── require-private-endpoints.bicep
│   ├── require-vnet-integration.bicep
│   ├── required-tags.bicep
│
├── subscriptions/
│   ├── nonprod/
│       ├── rg-app.bicep
│       ├── rg-infra.bicep
│       ├── rg-monitor.bicep
│       ├── rg-network.bicep
│       ├── sub-role-assignments.bicep
│
├── main.bicep
└── README.md
```

---

## ✅ Deployment Instructions

### 1. **Prerequisites**
- Azure CLI installed
- Logged in with `az login`
- Correct subscription selected:  
  ```bash
  az account set --subscription "<subscription-id>"
  ```

### 2. **Deploy the Landing Zone**
Run the following command from the root folder:

```bash
az deployment sub create   --location australiaeast   --template-file main.bicep   --parameters location=australiaeast
```

### 3. **What This Deployment Does**
- Creates **Management Groups** at tenant scope.
- Deploys **Policy Definitions** at subscription scope.
- Assigns **Baseline Policies** and **Non-Prod Policies**.
- Creates **Resource Groups** for Non-Prod workloads.
- Assigns **Roles** at subscription level.

---

## ✅ Best Practices
- Use **tenant scope** for global policies.
- Parameterize object IDs for role assignments.
- Validate policies using `az policy definition list` and `az policy assignment list`.
