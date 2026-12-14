___INFO___
{
  "type": "TAG",
  "id": "cvt_hotring_lead_capture",
  "version": 1,
  "securityGroups": [],
  "displayName": "HotRing Lead Capture",
  "categories": ["LEAD_GENERATION"]
}

___TEMPLATE_PARAMETERS___
[
  {
    "type": "TEXT",
    "name": "siteKey",
    "displayName": "HotRing site key",
    "help": "From the HotRing dashboard, Setup tab. Starts with pk_.",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "REGEX",
        "args": ["^pk_[A-Za-z0-9]{8,64}$"],
        "errorMessage": "A HotRing site key starts with pk_ and contains only letters and digits."
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "apiBase",
    "displayName": "API address (optional)",
    "help": "Leave empty for the default. Only needed for a staging or self-hosted HotRing.",
    "simpleValueType": true
  },
  {
    "type": "TEXT",
    "name": "formSelector",
    "displayName": "Form selector (optional)",
    "help": "CSS selector of the form to watch, when it is not already marked with data-hotring.",
    "simpleValueType": true
  },
  {
    "type": "CHECKBOX",
    "name": "debug",
    "displayName": "Log to the browser console",
    "simpleValueType": true
  }
]

___WEB_PERMISSIONS___
{
  "instance": {
    "access_globals": {
      "keys": [
        {
          "key": "HotRingConfig",
          "read": false,
          "write": true,
          "execute": false
        }
      ]
    },
    "inject_script": {
      "urls": ["https://hotring.uservox.ai/s.js"]
    },
    "logging": {
      "environments": "debug"
    }
  },
  "container": {}
}

___SANDBOXED_JS_FOR_SANDBOX___
const setInWindow = require('setInWindow');
const injectScript = require('injectScript');
const log = require('logToConsole');

const config = { site: data.siteKey };
if (data.apiBase) {
  config.api = data.apiBase;
}
if (data.formSelector) {
  config.formSelector = data.formSelector;
}

if (data.debug) {
  log('HotRing: starting with', config);
}

setInWindow('HotRingConfig', config, false);
injectScript('https://hotring.uservox.ai/s.js', data.gtmOnSuccess, data.gtmOnFailure, 'hotring_sdk');

___NOTES___
Created by Uservox. HotRing calls new website leads within seconds. https://uservox.ai/hotring
