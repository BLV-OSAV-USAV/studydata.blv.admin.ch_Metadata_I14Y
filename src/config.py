import os

###########################################
#Harvesting configuration API or FILE 
###########################################

HARVEST_API_URL = "https://www.studydata.blv.admin.ch/api/catalog/"

###########################################
# I14Y API configuration
###########################################

I14Y_API_URLS = {
    "ABN": "https://api-a.i14y.admin.ch/api/partner/v1/",
    "PROD": "https://api.i14y.admin.ch/api/partner/v1/",
}
I14Y_ENVIRONMENT = os.environ.get("I14Y_ENVIRONMENT", "PROD")
API_BASE_URL = I14Y_API_URLS[I14Y_ENVIRONMENT]
API_TOKEN = f"Bearer {os.environ['ACCESS_TOKEN']}"

# Organization settings
ORGANIZATION_ID = "CH_BLV"
DEFAULT_PUBLISHER = {
    "identifier": ORGANIZATION_ID
}


