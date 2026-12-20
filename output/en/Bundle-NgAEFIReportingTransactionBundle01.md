# Bundle - Example Immunization AEFI Reporting Transaction - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization AEFI Reporting Transaction



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgAEFIReportingTransactionBundle01",
  "type" : "transaction",
  "timestamp" : "2027-04-11T09:05:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:70000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgAEFITxChild01",
      "meta" : {
        "lastUpdated" : "2026-11-21T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgAEFITxChild01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient NgAEFITxChild01</b></p><a name=\"NgAEFITxChild01\"> </a><a name=\"hcNgAEFITxChild01\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\">Last updated: 2026-11-21 09:00:00+0100</p><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-patient.html\">NG Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Ada Okafor  Female, DoB: 2026-12-01 ( birthcert: NgNationalInsuranceNumber#NPC-DEMO-IMM-001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Patient contact\">Contact:</td><td colspan=\"3\"><ul><li>Ngozi Okafor </li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Patient Links\">Links:</td><td colspan=\"3\"><ul><li>Managing Organization: <a href=\"Bundle-NgAEFIReportingTransactionBundle01.html#urn-uuid-70000000-0000-4000-8000-000000000003\">Example Primary Health Centre (https://example.org/identifiers/facility#DEMO-PHC-001)</a></li></ul></td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs",
            "code" : "BIRTHCERT"
          }]
        },
        "system" : "https://fhir-ig.digitalhealth.gov.ng/identifier/birth-cert",
        "value" : "NPC-DEMO-IMM-001"
      }],
      "active" : true,
      "name" : [{
        "family" : "Okafor",
        "given" : ["Ada"]
      }],
      "gender" : "female",
      "birthDate" : "2026-12-01",
      "contact" : [{
        "name" : {
          "family" : "Okafor",
          "given" : ["Ngozi"]
        }
      }],
      "managingOrganization" : {
        "reference" : "urn:uuid:70000000-0000-4000-8000-000000000003"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Patient",
      "ifNoneExist" : "identifier=https%3A%2F%2Ffhir-ig.digitalhealth.gov.ng%2Fidentifier%2Fbirth-cert%7CNPC-DEMO-IMM-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:70000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "NgAEFITxReporter01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_NgAEFITxReporter01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner NgAEFITxReporter01</b></p><a name=\"NgAEFITxReporter01\"> </a><a name=\"hcNgAEFITxReporter01\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-practitioner.html\">NG Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Mary Eze (https://example.org/identifiers/practitioner#DEMO-VACCINATOR-001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/practitioner",
        "value" : "DEMO-VACCINATOR-001"
      }],
      "active" : true,
      "name" : [{
        "family" : "Eze",
        "given" : ["Mary"]
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Practitioner",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fpractitioner%7CDEMO-VACCINATOR-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:70000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "NgAEFITxFacility01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_NgAEFITxFacility01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization NgAEFITxFacility01</b></p><a name=\"NgAEFITxFacility01\"> </a><a name=\"hcNgAEFITxFacility01\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-organization.html\">NG Organization</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Example Primary Health Centre (https://example.org/identifiers/facility#DEMO-PHC-001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/facility",
        "value" : "DEMO-PHC-001"
      }],
      "active" : true,
      "name" : "Example Primary Health Centre"
    },
    "request" : {
      "method" : "POST",
      "url" : "Organization",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Ffacility%7CDEMO-PHC-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:70000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "Immunization",
      "id" : "NgAEFITxPenta301",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Immunization_NgAEFITxPenta301\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Immunization NgAEFITxPenta301</b></p><a name=\"NgAEFITxPenta301\"> </a><a name=\"hcNgAEFITxPenta301\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-immunization.html\">NG Immunization</a></p></div><p><b>identifier</b>: <code>https://example.org/identifiers/immunization</code>/DEMO-IMM-001-CATCHUP-W14-PENTA3</p><p><b>status</b>: Completed</p><p><b>vaccineCode</b>: <span title=\"Codes:{https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs IMMZ.Z.DE14}\">Pentavalent 3</span></p><p><b>patient</b>: <a href=\"Bundle-NgAEFIReportingTransactionBundle01.html#urn-uuid-70000000-0000-4000-8000-000000000001\">Ada Okafor  Female, DoB: 2026-12-01 ( birthcert: NgNationalInsuranceNumber#NPC-DEMO-IMM-001)</a></p><p><b>occurrence</b>: 2027-04-10 09:10:00+0100</p><p><b>primarySource</b>: true</p><p><b>lotNumber</b>: DEMO-PENTA-003</p><p><b>doseQuantity</b>: 0.5 mL<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemL = 'mL')</span></p><h3>Performers</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Actor</b></td></tr><tr><td style=\"display: none\">*</td><td><a href=\"Bundle-NgAEFIReportingTransactionBundle01.html#urn-uuid-70000000-0000-4000-8000-000000000002\">Mary Eze (https://example.org/identifiers/practitioner#DEMO-VACCINATOR-001)</a></td></tr></table><h3>ProtocolApplieds</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>DoseNumber[x]</b></td><td><b>SeriesDoses[x]</b></td></tr><tr><td style=\"display: none\">*</td><td>3</td><td>3</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/immunization",
        "value" : "DEMO-IMM-001-CATCHUP-W14-PENTA3"
      }],
      "status" : "completed",
      "vaccineCode" : {
        "coding" : [{
          "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
          "code" : "IMMZ.Z.DE14",
          "display" : "Pentavalent 3"
        }]
      },
      "patient" : {
        "reference" : "urn:uuid:70000000-0000-4000-8000-000000000001"
      },
      "occurrenceDateTime" : "2027-04-10T09:10:00+01:00",
      "primarySource" : true,
      "lotNumber" : "DEMO-PENTA-003",
      "doseQuantity" : {
        "value" : 0.5,
        "unit" : "mL",
        "system" : "http://unitsofmeasure.org",
        "code" : "mL"
      },
      "performer" : [{
        "actor" : {
          "reference" : "urn:uuid:70000000-0000-4000-8000-000000000002"
        }
      }],
      "protocolApplied" : [{
        "doseNumberPositiveInt" : 3,
        "seriesDosesPositiveInt" : 3
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Immunization",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fimmunization%7CDEMO-IMM-001-CATCHUP-W14-PENTA3"
    }
  },
  {
    "fullUrl" : "urn:uuid:70000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "AdverseEvent",
      "id" : "NgAEFITxEvent01",
      "text" : {
        "status" : "additional",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"AdverseEvent_NgAEFITxEvent01\"> </a>Mild fever following vaccination; non-serious, recovering. Vaccine causality has not been established.</div>"
      },
      "identifier" : {
        "system" : "https://example.org/identifiers/aefi",
        "value" : "DEMO-AEFI-001"
      },
      "actuality" : "actual",
      "event" : {
        "text" : "Fever following immunization"
      },
      "subject" : {
        "reference" : "urn:uuid:70000000-0000-4000-8000-000000000001"
      },
      "date" : "2027-04-10T18:00:00+01:00",
      "recordedDate" : "2027-04-11T09:00:00+01:00",
      "seriousness" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/adverse-event-seriousness",
          "code" : "non-serious"
        }]
      },
      "severity" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/adverse-event-severity",
          "code" : "mild"
        }]
      },
      "outcome" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/adverse-event-outcome",
          "code" : "recovering"
        }]
      },
      "recorder" : {
        "reference" : "urn:uuid:70000000-0000-4000-8000-000000000002"
      },
      "suspectEntity" : [{
        "instance" : {
          "reference" : "urn:uuid:70000000-0000-4000-8000-000000000004"
        }
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "AdverseEvent"
    }
  },
  {
    "fullUrl" : "urn:uuid:70000000-0000-4000-8000-000000000006",
    "resource" : {
      "resourceType" : "QuestionnaireResponse",
      "id" : "NgAEFITxResponse01",
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"QuestionnaireResponse_NgAEFITxResponse01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: QuestionnaireResponse NgAEFITxResponse01</b></p><a name=\"NgAEFITxResponse01\"> </a><a name=\"hcNgAEFITxResponse01\"> </a><table border=\"1\" cellpadding=\"0\" cellspacing=\"0\" class=\"xhtTableBorder1\"><tr class=\"xhtRowBorder2\"><th scope=\"col\" style=\"\" class=\"hierarchy xhtCellBorder1\"><a href=\"https://hl7.org/fhir/R4/formats.html#table\" title=\"The linkID for the item\">LinkID</a></th><th scope=\"col\" style=\"\" class=\"hierarchy xhtCellBorder1\"><a href=\"https://hl7.org/fhir/R4/formats.html#table\" title=\"Text for the item\">Text</a></th><th scope=\"col\" style=\"\" class=\"hierarchy xhtCellBorder1\"><a href=\"https://hl7.org/fhir/R4/formats.html#table\" title=\"Minimum and Maximum # of times the item can appear in the instance\">Definition</a></th><th scope=\"col\" style=\"\" class=\"hierarchy xhtCellBorder1\"><a href=\"https://hl7.org/fhir/R4/formats.html#table\" title=\"The type of the item\">Answer</a><span style=\"float: right\"><a href=\"https://hl7.org/fhir/R4/formats.html#table\" title=\"Legend for this format\"><img src=\"data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAB3RJTUUH3goXBCwdPqAP0wAAAldJREFUOMuNk0tIlFEYhp9z/vE2jHkhxXA0zJCMitrUQlq4lnSltEqCFhFG2MJFhIvIFpkEWaTQqjaWZRkp0g26URZkTpbaaOJkDqk10szoODP//7XIMUe0elcfnPd9zsfLOYplGrpRwZaqTtw3K7PtGem7Q6FoidbGgqHVy/HRb669R+56zx7eRV1L31JGxYbBtjKK93cxeqfyQHbehkZbUkK20goELEuIzEd+dHS+qz/Y8PTSif0FnGkbiwcAjHaU1+QWOptFiyCLp/LnKptpqIuXHx6rbR26kJcBX3yLgBfnd7CxwJmflpP2wUg0HIAoUUpZBmKzELGWcN8nAr6Gpu7tLU/CkwAaoKTWRSQyt89Q8w6J+oVQkKnBoblH7V0PPvUOvDYXfopE/SJmALsxnVm6LbkotrUtNowMeIrVrBcBpaMmdS0j9df7abpSuy7HWehwJdt1lhVwi/J58U5beXGAF6c3UXLycw1wdFklArBn87xdh0ZsZtArghBdAA3+OEDVubG4UEzP6x1FOWneHh2VDAHBAt80IbdXDcesNoCvs3E5AFyNSU5nbrDPZpcUEQQTFZiEVx+51fxMhhyJEAgvlriadIJZZksRuwBYMOPBbO3hePVVqgEJhFeUuFLhIPkRP6BQLIBrmMenujm/3g4zc398awIe90Zb5A1vREALqneMcYgP/xVQWlG+Ncu5vgwwlaUNx+3799rfe96u9K0JSDXcOzOTJg4B6IgmXfsygc7/Bvg9g9E58/cDVmGIBOP/zT8Bz1zqWqpbXIsd0O9hajXfL6u4BaOS6SeWAAAAAElFTkSuQmCC\" alt=\"doco\" style=\"background-color: inherit\"/></a></span></th></tr><tr class=\"xhtRowBorder1 xhtRowEven\"><td style=\"background-image: url(tbl_bck1.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon_q_root.gif\" alt=\"\" style=\"background-color: white; background-color: inherit\" title=\"QuestionnaireResponseRoot\" class=\"hierarchy\"/> NgAEFITxResponse01</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\">Questionnaire:<a href=\"Questionnaire-ng-imm-manage-aefi-questionnaire.html\">NG Immunization Manage AEFI Questionnaire</a></td></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowOdd\"><td style=\"background-image: url(tbl_bck11.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-group.png\" alt=\"\" style=\"background-color: #F7F7F7; background-color: inherit\" title=\"Group\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / </span>aefi-reaction</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\"/></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowEven\"><td style=\"background-image: url(tbl_bck110.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vline.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-string.png\" alt=\"\" style=\"background-color: white; background-color: inherit\" title=\"Item\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / aefi-reaction / </span>reaction-date</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\">2027-04-10</td></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowOdd\"><td style=\"background-image: url(tbl_bck110.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vline.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-string.png\" alt=\"\" style=\"background-color: #F7F7F7; background-color: inherit\" title=\"Item\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / aefi-reaction / </span>complaint</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\">Caregiver reports fever after vaccination.</td></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowEven\"><td style=\"background-image: url(tbl_bck110.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vline.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-string.png\" alt=\"\" style=\"background-color: white; background-color: inherit\" title=\"Item\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / aefi-reaction / </span>reaction-manifestation</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\">Fever</td></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowOdd\"><td style=\"background-image: url(tbl_bck100.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vline.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin_end.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-string.png\" alt=\"\" style=\"background-color: #F7F7F7; background-color: inherit\" title=\"Item\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / aefi-reaction / </span>reaction-severity</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\"><span><span><a href=\"http://hl7.org/fhir/R4/codesystem-reaction-event-severity.html#reaction-event-severity-mild\">AllergyIntoleranceSeverity: mild</a> (Mild)</span></span></td></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowEven\"><td style=\"background-image: url(tbl_bck01.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin_end.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-group.png\" alt=\"\" style=\"background-color: white; background-color: inherit\" title=\"Group\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / </span>vaccine-dose-context</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\"/></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowOdd\"><td style=\"background-image: url(tbl_bck010.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_blank.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-string.png\" alt=\"\" style=\"background-color: #F7F7F7; background-color: inherit\" title=\"Item\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / vaccine-dose-context / </span>dose-number</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\">3</td></tr>\r\n<tr class=\"xhtRowBorder1 xhtRowEven\"><td style=\"background-image: url(tbl_bck000.png)\" class=\"hierarchy xhtCellBorder1 xhtCellNoWrap\"><img src=\"tbl_spacer.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_blank.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"tbl_vjoin_end.png\" alt=\"\" style=\"background-color: inherit\" class=\"hierarchy\"/><img src=\"icon-q-string.png\" alt=\"\" style=\"background-color: white; background-color: inherit\" title=\"Item\" class=\"hierarchy\"/> <span style=\"position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; border: 0\" class=\"sr-only\">NgAEFITxResponse01 / vaccine-dose-context / </span>total-doses-in-series</td><td style=\"\" class=\"hierarchy xhtCellBorder1\"></td><td style=\"\" class=\"hierarchy xhtCellBorder1\"/><td style=\"\" class=\"hierarchy xhtCellBorder1\">3</td></tr>\r\n<tr><td colspan=\"4\" class=\"hierarchy\"><br/><a href=\"https://hl7.org/fhir/R4/formats.html#table\" title=\"Legend for this format\"><img src=\"data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAABmJLR0QA/wD/AP+gvaeTAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAB3RJTUUH3goXBCwdPqAP0wAAAldJREFUOMuNk0tIlFEYhp9z/vE2jHkhxXA0zJCMitrUQlq4lnSltEqCFhFG2MJFhIvIFpkEWaTQqjaWZRkp0g26URZkTpbaaOJkDqk10szoODP//7XIMUe0elcfnPd9zsfLOYplGrpRwZaqTtw3K7PtGem7Q6FoidbGgqHVy/HRb669R+56zx7eRV1L31JGxYbBtjKK93cxeqfyQHbehkZbUkK20goELEuIzEd+dHS+qz/Y8PTSif0FnGkbiwcAjHaU1+QWOptFiyCLp/LnKptpqIuXHx6rbR26kJcBX3yLgBfnd7CxwJmflpP2wUg0HIAoUUpZBmKzELGWcN8nAr6Gpu7tLU/CkwAaoKTWRSQyt89Q8w6J+oVQkKnBoblH7V0PPvUOvDYXfopE/SJmALsxnVm6LbkotrUtNowMeIrVrBcBpaMmdS0j9df7abpSuy7HWehwJdt1lhVwi/J58U5beXGAF6c3UXLycw1wdFklArBn87xdh0ZsZtArghBdAA3+OEDVubG4UEzP6x1FOWneHh2VDAHBAt80IbdXDcesNoCvs3E5AFyNSU5nbrDPZpcUEQQTFZiEVx+51fxMhhyJEAgvlriadIJZZksRuwBYMOPBbO3hePVVqgEJhFeUuFLhIPkRP6BQLIBrmMenujm/3g4zc398awIe90Zb5A1vREALqneMcYgP/xVQWlG+Ncu5vgwwlaUNx+3799rfe96u9K0JSDXcOzOTJg4B6IgmXfsygc7/Bvg9g9E58/cDVmGIBOP/zT8Bz1zqWqpbXIsd0O9hajXfL6u4BaOS6SeWAAAAAElFTkSuQmCC\" alt=\"doco\" style=\"background-color: inherit\"/> Documentation for this format</a></td></tr></table></div>"
      },
      "identifier" : {
        "system" : "https://example.org/identifiers/aefi-response",
        "value" : "DEMO-AEFI-001-FORM"
      },
      "questionnaire" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-manage-aefi-questionnaire|0.1.0",
      "status" : "completed",
      "subject" : {
        "reference" : "urn:uuid:70000000-0000-4000-8000-000000000001"
      },
      "authored" : "2027-04-11T09:00:00+01:00",
      "author" : {
        "reference" : "urn:uuid:70000000-0000-4000-8000-000000000002"
      },
      "item" : [{
        "linkId" : "aefi-reaction",
        "item" : [{
          "linkId" : "reaction-date",
          "answer" : [{
            "valueDate" : "2027-04-10"
          }]
        },
        {
          "linkId" : "complaint",
          "answer" : [{
            "valueString" : "Caregiver reports fever after vaccination."
          }]
        },
        {
          "linkId" : "reaction-manifestation",
          "answer" : [{
            "valueString" : "Fever"
          }]
        },
        {
          "linkId" : "reaction-severity",
          "answer" : [{
            "valueCoding" : {
              "system" : "http://hl7.org/fhir/reaction-event-severity",
              "code" : "mild",
              "display" : "Mild"
            }
          }]
        }]
      },
      {
        "linkId" : "vaccine-dose-context",
        "item" : [{
          "linkId" : "dose-number",
          "answer" : [{
            "valueInteger" : 3
          }]
        },
        {
          "linkId" : "total-doses-in-series",
          "answer" : [{
            "valueInteger" : 3
          }]
        }]
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "QuestionnaireResponse",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Faefi-response%7CDEMO-AEFI-001-FORM"
    }
  }]
}

```
