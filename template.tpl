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
  "displayName": "DialogHub Chat Widget",
  "categories": [
    "CHAT"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "DialogHub"
  },
  "description": "Add the DialogHub AI chat \u0026 lead-capture widget to your site. Enter your DialogHub Tenant ID — get one free at https://dialoghub.cloud/signup?plan\u003dfree\u0026source\u003dgtm . Free tenants render a lead-capture bubble; paid tenants get the AI chat. The widget host (dialoghub.cloud) decides AI vs lead-capture, so no per-plan configuration is needed here.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "tenantId",
    "displayName": "DialogHub Tenant ID",
    "simpleValueType": true,
    "help": "Your DialogHub Tenant ID (looks like \"fb_...\"). Don\u0027t have one? Get a free widget at https://dialoghub.cloud/signup?plan\u003dfree\u0026source\u003dgtm and copy the Tenant ID from the install screen.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^[A-Za-z0-9_-]+$"
        ],
        "errorMessage": "Tenant ID may contain only letters, digits, underscore and hyphen (URI-safe). Copy it exactly from the DialogHub install screen."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// DialogHub Chat Widget — ADR-009.
// Sets window.DialogHubConfig.tenantId then injects the static widget.js.
// widget.js (Mode 3) reads tenantId from the global and derives its own origin
// + endpoints from the script src. No data-* attributes are used.

const injectScript = require('injectScript');
const setInWindow = require('setInWindow');
const queryPermission = require('queryPermission');
const isConsentGranted = require('isConsentGranted');
const addConsentListener = require('addConsentListener');
const logToConsole = require('logToConsole');

const SCRIPT_URL = 'https://dialoghub.cloud/widget.js';
const CACHE_TOKEN = 'dialoghub-widget';
const CONSENT_TYPE = 'functionality_storage';

const tenantId = data.tenantId;

const fail = function (reason) {
  logToConsole('DialogHub: ' + reason);
  data.gtmOnFailure();
};

const run = function () {
  // Make the tenant available to widget.js before it loads.
  if (queryPermission('access_globals', 'write', 'DialogHubConfig')) {
    setInWindow('DialogHubConfig', { tenantId: tenantId }, true);
  } else {
    return fail('missing access_globals write permission for DialogHubConfig');
  }

  // Inject the widget. BOTH callbacks are passed so GTM tag sequencing works
  // (gtmOnSuccess called on load — the #1 gallery-review requirement).
  if (queryPermission('inject_script', SCRIPT_URL)) {
    injectScript(SCRIPT_URL, data.gtmOnSuccess, data.gtmOnFailure, CACHE_TOKEN);
  } else {
    return fail('missing inject_script permission for ' + SCRIPT_URL);
  }
};

// Functional widget: load when functionality_storage consent is granted.
// If not yet granted, wait for the consent update rather than firing blind.
if (isConsentGranted(CONSENT_TYPE)) {
  run();
} else {
  addConsentListener(CONSENT_TYPE, function (consentType, granted) {
    if (granted) {
      run();
    }
  });
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://dialoghub.cloud/widget.js"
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
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "DialogHubConfig"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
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
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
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
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: injects widget and calls gtmOnSuccess when consent granted
  code: |-
    const mockData = { tenantId: 'fb_test123' };

    let injectedUrl, successCb;
    mock('isConsentGranted', function () { return true; });
    mock('setInWindow', function () { return true; });
    mock('injectScript', function (url, onSuccess) {
      injectedUrl = url;
      successCb = onSuccess;
      onSuccess(); // simulate a successful load
    });

    runCode(mockData);

    assertThat(injectedUrl).isEqualTo('https://dialoghub.cloud/widget.js');
    assertApi('gtmOnSuccess').wasCalled();
- name: waits for consent then injects when functionality_storage granted later
  code: |-
    const mockData = { tenantId: 'fb_test123' };

    let listener;
    mock('isConsentGranted', function () { return false; });
    mock('addConsentListener', function (type, cb) { listener = cb; });
    mock('setInWindow', function () { return true; });
    let injected = false;
    mock('injectScript', function (url, onSuccess) { injected = true; onSuccess(); });

    runCode(mockData);
    assertThat(injected).isEqualTo(false); // not injected before consent

    listener('functionality_storage', true); // consent granted
    assertThat(injected).isEqualTo(true);
    assertApi('gtmOnSuccess').wasCalled();


___NOTES___

Created on 16.06.2026, 13:51:00


