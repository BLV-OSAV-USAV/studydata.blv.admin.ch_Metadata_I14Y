# I14Y Harvester for the FSVO data repository

## Features
- **Automated harvesting** (import new dataset and update existing datasets) via scheduled GitHub Actions.
- field mapping from DDI to DCAT
- script to harvest DDI datasets in json format

## Configuration 

**Environment Variables** 
Navigate to your GitHub repository:

- Settings → Secrets → Actions
- Add the following secrets (provided via encrypted email):
    - CLIENT_ID_PROD, CLIENT_SECRET_PROD (Production)
    - CLIENT_ID_ABN, CLIENT_SECRET_ABN (ABN)
             
**File Configuration**
Edit `src/config.py`:

```bash
PUBLISHER_ID = "your-publisher-id"  # Provided by BFS
HARVESTER_API_URL = ""  # API endpoint 
```

## Workflow

- ABN runs on demand. PROD runs on Mondays at 03:00 UTC and can also be triggered manually.
- To trigger manually, go to GitHub → Actions → [Workflow] → Run Workflow.
- When the harvester generates a log file, the workflow uploads it as an artifact available from the Actions tab, including on failed runs.
- After a run on a branch finishes with success or failure, the workflow commits the timestamp, status, and run link to `.github/harvest-status/abn.txt` or `.github/harvest-status/prod.txt` on that branch. Scheduled PROD runs push to the default branch. The branch must accept pushes from GitHub Actions.

## I14Y environment

Each workflow sets `I14Y_ENVIRONMENT` and uses the GitHub secrets for that environment. For local runs, set `I14Y_ENVIRONMENT` to `ABN` or `PROD` and provide the corresponding `ACCESS_TOKEN`. The default for local runs is `PROD`.

## Repository Structure

```
harvester_template/
├── .github/workflows                # GitHub Actions workflows fpr ABN and PROD
│   ├── harvester_abn.yml
│   └── harvester_prod.yml
├── src/ 
│    ├── config.py                   # Global settings 
│    ├── harvester.py                # Active harvester
│    └── field_mapping.py            # DDI to DCAT mapping
├── requirements.txt                 # Python dependencies 
└── README.md                        # This file
```
