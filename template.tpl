___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "HotRing Lead Capture",
  "categories": [
    "LEAD_GENERATION",
    "CONVERSIONS"
  ],
  "brand": {
    "id": "github.com_girnarai",
    "displayName": "Uservox"
  },
  "description": "Adds the HotRing lead-capture script to the page, so new website leads are called within seconds.",
  "containerContexts": [
    "WEB"
  ]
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
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^pk_[A-Za-z0-9_-]{16,64}$"
        ],
        "errorMessage": "Paste the full HotRing site key. It starts with pk_ and can contain letters, digits, - and _."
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
    "help": "CSS selector of the form to watch, when it is not already marked data-hotring.",
    "simpleValueType": true
  },
  {
    "type": "CHECKBOX",
    "name": "debug",
    "displayName": "Log to the browser console",
    "simpleValueType": true
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require('injectScript');
const log = require('logToConsole');
const encode = require('encodeUriComponent');

let url = 'https://hotring.uservox.ai/s.js?site=' + encode(data.siteKey);
if (data.apiBase) {
  url += '&api=' + encode(data.apiBase);
}
if (data.formSelector) {
  url += '&selector=' + encode(data.formSelector);
}

if (data.debug) {
  log('HotRing: loading', url);
}

injectScript(url, data.gtmOnSuccess, data.gtmOnFailure, 'hotring_sdk');


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://hotring.uservox.ai/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Loads the snippet with the site key
  code: |-
    const mockData = {
      siteKey: 'pk_AAECAwQFBgcICQoLDA0ODw'
    };
    mock('injectScript', (url, onSuccess, onFailure, cacheToken) => {
      assertThat(url).isEqualTo('https://hotring.uservox.ai/s.js?site=pk_AAECAwQFBgcICQoLDA0ODw');
      assertThat(cacheToken).isEqualTo('hotring_sdk');
      onSuccess();
    });
    runCode(mockData);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Passes the optional settings through
  code: |-
    const mockData = {
      siteKey: 'pk_AAECAwQFBgcICQoLDA0ODw',
      apiBase: 'https://apihotring.example.test',
      formSelector: '.my-form'
    };
    mock('injectScript', (url, onSuccess) => {
      assertThat(url).isEqualTo('https://hotring.uservox.ai/s.js?site=pk_AAECAwQFBgcICQoLDA0ODw&api=https%3A%2F%2Fapihotring.example.test&selector=.my-form');
      onSuccess();
    });
    runCode(mockData);
    assertApi('gtmOnSuccess').wasCalled();
- name: Reports failure when the script cannot load
  code: |-
    const mockData = {
      siteKey: 'pk_AAECAwQFBgcICQoLDA0ODw'
    };
    mock('injectScript', (url, onSuccess, onFailure) => {
      onFailure();
    });
    runCode(mockData);
    assertApi('gtmOnFailure').wasCalled();


___NOTES___

Created by Uservox. HotRing calls new website leads within seconds. https://uservox.ai/hotring
