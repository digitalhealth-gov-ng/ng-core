# MNCH Referral Initiation — NG IPS Document Bundle - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: MNCH Referral Initiation — NG IPS Document Bundle



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "bundle-example-mnch-referral-initiation",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-bundle"]
  },
  "identifier" : {
    "system" : "https://example.org/identifier/mnch-demo-document",
    "value" : "DEMO-MNCH-REF-DOC-001"
  },
  "type" : "document",
  "timestamp" : "2026-12-16T09:15:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Composition",
      "id" : "mnch-referral-initiation-composition",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-composition"]
      },
      "text" : {
        "status" : "additional",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Composition_mnch-referral-initiation-composition\"> </a><p><b>MNCH referral initiation (synthetic example).</b> Amara Okafor is receiving antenatal care at Example Primary Health Centre. The referring clinician Mary Eze initiated a referral to Example General Hospital for specialist obstetric assessment. The receiving facility has not acknowledged the referral.</p></div>"
      },
      "identifier" : {
        "system" : "https://example.org/identifier/mnch-demo-composition",
        "value" : "DEMO-MNCH-REF-SUMMARY-001"
      },
      "status" : "final",
      "type" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "60591-5",
          "display" : "Patient summary Document"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "date" : "2026-12-16T09:15:00+01:00",
      "author" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      }],
      "title" : "MNCH Patient Summary — Referral Initiation",
      "confidentiality" : "N",
      "section" : [{
        "title" : "Active clinical problems",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "11450-4"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Documented active hypertension in a patient receiving antenatal care.</p></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:61000000-0000-4000-8000-000000000005"
        }]
      },
      {
        "title" : "Allergies and intolerances",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "48765-2"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Allergy information was not available in the referral extract.</p></div>"
        },
        "emptyReason" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
            "code" : "unavailable"
          }]
        }
      },
      {
        "title" : "Medication summary",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "10160-0"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Medication information was not available in the referral extract.</p></div>"
        },
        "emptyReason" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
            "code" : "unavailable"
          }]
        }
      },
      {
        "title" : "Pregnancy status",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "10162-6"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Current pregnancy status: pregnant. Gestational age and previous pregnancy outcomes are not included in this extract.</p></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:61000000-0000-4000-8000-000000000006"
        }]
      },
      {
        "title" : "Vital signs",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8716-3"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Blood pressure recorded at 08:55 on 16 December 2026: 152/98 mmHg (synthetic).</p></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:61000000-0000-4000-8000-000000000007"
        }]
      },
      {
        "title" : "Referral plan of care",
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "18776-5"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Referral order DEMO-MNCH-REF-001 is active for specialist obstetric assessment at Example General Hospital. Coordinate handover and confirm receipt.</p></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:61000000-0000-4000-8000-000000000009"
        }]
      },
      {
        "title" : "Patient tasks and follow-up activities",
        "code" : {
          "coding" : [{
            "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-ips-composition-section-cs",
            "code" : "patient-tasks",
            "display" : "Patient Tasks and Follow-up Activities"
          }]
        },
        "text" : {
          "status" : "generated",
          "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Referral coordination task DEMO-MNCH-TASK-001 has been requested. Acknowledgment by the receiving facility remains pending. No completed referral outcome is recorded.</p></div>"
        },
        "entry" : [{
          "reference" : "urn:uuid:61000000-0000-4000-8000-000000000010"
        }]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "mnch-referral-patient",
      "meta" : {
        "lastUpdated" : "2026-12-16T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_mnch-referral-patient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient mnch-referral-patient</b></p><a name=\"mnch-referral-patient\"> </a><a name=\"hcmnch-referral-patient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\">Last updated: 2026-12-16 09:00:00+0100</p><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-patient.html\">NG Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr></table></div>"
      },
      "identifier" : [{
        "type" : {
          "coding" : [{
            "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs",
            "code" : "MRN"
          }]
        },
        "system" : "https://example.org/identifier/mnch-demo-mrn",
        "value" : "DEMO-MNCH-0001"
      }],
      "active" : true,
      "name" : [{
        "family" : "Okafor",
        "given" : ["Amara"]
      }],
      "gender" : "female",
      "birthDate" : "1998-04-12"
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "mnch-referral-practitioner",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_mnch-referral-practitioner\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner mnch-referral-practitioner</b></p><a name=\"mnch-referral-practitioner\"> </a><a name=\"hcmnch-referral-practitioner\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-practitioner.html\">NG Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifier/mnch-demo-clinician",
        "value" : "DEMO-CLINICIAN-001"
      }],
      "active" : true,
      "name" : [{
        "family" : "Eze",
        "given" : ["Mary"]
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "mnch-referral-receiving-facility",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_mnch-referral-receiving-facility\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization mnch-referral-receiving-facility</b></p><a name=\"mnch-referral-receiving-facility\"> </a><a name=\"hcmnch-referral-receiving-facility\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-organization.html\">NG Organization</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Example General Hospital (synthetic) (Healthcare Provider) (https://example.org/identifier/mnch-demo-facility#DEMO-GH-001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The kind(s) of organization that this is\">Type:</td><td colspan=\"3\"><span title=\"Codes:{http://terminology.hl7.org/CodeSystem/organization-type prov}\">Healthcare Provider</span></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifier/mnch-demo-facility",
        "value" : "DEMO-GH-001"
      }],
      "active" : true,
      "type" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/organization-type",
          "code" : "prov"
        }]
      }],
      "name" : "Example General Hospital (synthetic)"
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "mnch-referral-condition",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-condition"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_mnch-referral-condition\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition mnch-referral-condition</b></p><a name=\"mnch-referral-condition\"> </a><a name=\"hcmnch-referral-condition\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-condition.html\">NG Condition</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-ver-status confirmed}\">Confirmed</span></p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-category problem-list-item}\">Problem List Item</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 38341003}\">Hypertension in a patient receiving antenatal care</span></p><p><b>subject</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000002\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</a></p><p><b>recordedDate</b>: 2026-12-16 09:00:00+0100</p><p><b>recorder</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000003\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</a></p></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "verificationStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "confirmed"
        }]
      },
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
          "code" : "problem-list-item"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "38341003"
        }],
        "text" : "Hypertension in a patient receiving antenatal care"
      },
      "subject" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "recordedDate" : "2026-12-16T09:00:00+01:00",
      "recorder" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000006",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "mnch-referral-pregnancy-status",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-pregnancy-status"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_mnch-referral-pregnancy-status\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation mnch-referral-pregnancy-status</b></p><a name=\"mnch-referral-pregnancy-status\"> </a><a name=\"hcmnch-referral-pregnancy-status\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-observation-pregnancy-status.html\">NG Pregnancy Status Observation</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category social-history}\">Social History</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 82810-3}\">Pregnancy status</span></p><p><b>subject</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000002\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</a></p><p><b>effective</b>: 2026-12-16 08:55:00+0100</p><p><b>performer</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000003\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</a></p><p><b>value</b>: <span title=\"Codes:{https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pregnancy-status-cs pregnant}\">Pregnant</span></p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "social-history",
          "display" : "Social History"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "82810-3",
          "display" : "Pregnancy status"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "effectiveDateTime" : "2026-12-16T08:55:00+01:00",
      "performer" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      }],
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pregnancy-status-cs",
          "code" : "pregnant",
          "display" : "Pregnant"
        }]
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000007",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "mnch-referral-blood-pressure",
      "meta" : {
        "profile" : ["http://hl7.org/fhir/StructureDefinition/bp"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_mnch-referral-blood-pressure\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation mnch-referral-blood-pressure</b></p><a name=\"mnch-referral-blood-pressure\"> </a><a name=\"hcmnch-referral-blood-pressure\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"http://hl7.org/fhir/R4/bp.html\">Observation Blood Pressure Profile</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category vital-signs}\">Vital Signs</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 85354-9}\">Blood pressure panel with all children optional</span></p><p><b>subject</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000002\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</a></p><p><b>effective</b>: 2026-12-16 08:55:00+0100</p><p><b>performer</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000003\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</a></p><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8480-6}\">Systolic blood pressure</span></p><p><b>value</b>: 152 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote><blockquote><p><b>component</b></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 8462-4}\">Diastolic blood pressure</span></p><p><b>value</b>: 98 mmHg<span style=\"background: LightGoldenRodYellow\"> (Details: UCUM  codemm[Hg] = 'mm[Hg]')</span></p></blockquote></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "vital-signs",
          "display" : "Vital Signs"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "85354-9"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "effectiveDateTime" : "2026-12-16T08:55:00+01:00",
      "performer" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      }],
      "component" : [{
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8480-6"
          }]
        },
        "valueQuantity" : {
          "value" : 152,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      },
      {
        "code" : {
          "coding" : [{
            "system" : "http://loinc.org",
            "code" : "8462-4"
          }]
        },
        "valueQuantity" : {
          "value" : 98,
          "unit" : "mmHg",
          "system" : "http://unitsofmeasure.org",
          "code" : "mm[Hg]"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000009",
    "resource" : {
      "resourceType" : "CarePlan",
      "id" : "mnch-referral-care-plan",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-care-plan"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"CarePlan_mnch-referral-care-plan\"> </a><p class=\"res-header-id\"><b>Generated Narrative: CarePlan mnch-referral-care-plan</b></p><a name=\"mnch-referral-care-plan\"> </a><a name=\"hcmnch-referral-care-plan\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-care-plan.html\">NG CarePlan</a></p></div><p><b>status</b>: Active</p><p><b>intent</b>: Plan</p><p><b>title</b>: MNCH referral coordination plan</p><p><b>description</b>: Document the referral, arrange handover and obtain confirmation of receipt from the receiving facility.</p><p><b>subject</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000002\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</a></p><p><b>created</b>: 2026-12-16 09:12:00+0100</p><p><b>author</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000003\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</a></p><p><b>addresses</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000005\">Condition Hypertension in a patient receiving antenatal care</a></p><h3>Activities</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Reference</b></td></tr><tr><td style=\"display: none\">*</td><td><a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000008\">ServiceRequest Specialist obstetric assessment</a></td></tr></table></div>"
      },
      "status" : "active",
      "intent" : "plan",
      "title" : "MNCH referral coordination plan",
      "description" : "Document the referral, arrange handover and obtain confirmation of receipt from the receiving facility.",
      "subject" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "created" : "2026-12-16T09:12:00+01:00",
      "author" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      },
      "addresses" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000005"
      }],
      "activity" : [{
        "reference" : {
          "reference" : "urn:uuid:61000000-0000-4000-8000-000000000008"
        }
      }]
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000010",
    "resource" : {
      "resourceType" : "Task",
      "id" : "mnch-referral-task",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-task"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_mnch-referral-task\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task mnch-referral-task</b></p><a name=\"mnch-referral-task\"> </a><a name=\"hcmnch-referral-task\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-task.html\">NG Task</a></p></div><p><b>identifier</b>: <code>https://example.org/identifier/mnch-demo-task</code>/DEMO-MNCH-TASK-001</p><p><b>status</b>: Requested</p><p><b>businessStatus</b>: <span title=\"Codes:\">Referral initiated; receiving facility acknowledgment pending</span></p><p><b>intent</b>: order</p><p><b>priority</b>: Urgent</p><p><b>code</b>: <span title=\"Codes:\">Coordinate maternal referral and handover</span></p><p><b>description</b>: Receive the referral request, coordinate handover and record the subsequent referral outcome.</p><p><b>focus</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000008\">ServiceRequest Specialist obstetric assessment</a></p><p><b>for</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000002\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</a></p><p><b>authoredOn</b>: 2026-12-16 09:12:00+0100</p><p><b>lastModified</b>: 2026-12-16 09:12:00+0100</p><p><b>requester</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000003\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</a></p><p><b>owner</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000004\">Example General Hospital (synthetic) (Healthcare Provider) (https://example.org/identifier/mnch-demo-facility#DEMO-GH-001)</a></p></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifier/mnch-demo-task",
        "value" : "DEMO-MNCH-TASK-001"
      }],
      "status" : "requested",
      "businessStatus" : {
        "text" : "Referral initiated; receiving facility acknowledgment pending"
      },
      "intent" : "order",
      "priority" : "urgent",
      "code" : {
        "text" : "Coordinate maternal referral and handover"
      },
      "description" : "Receive the referral request, coordinate handover and record the subsequent referral outcome.",
      "focus" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000008"
      },
      "for" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "authoredOn" : "2026-12-16T09:12:00+01:00",
      "lastModified" : "2026-12-16T09:12:00+01:00",
      "requester" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      },
      "owner" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000004"
      }
    }
  },
  {
    "fullUrl" : "urn:uuid:61000000-0000-4000-8000-000000000008",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "mnch-referral-service-request",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-service-request"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_mnch-referral-service-request\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest mnch-referral-service-request</b></p><a name=\"mnch-referral-service-request\"> </a><a name=\"hcmnch-referral-service-request\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-service-request.html\">NG ServiceRequest</a></p></div><p><b>identifier</b>: <code>https://example.org/identifier/mnch-demo-referral</code>/DEMO-MNCH-REF-001</p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><p><b>priority</b>: Urgent</p><p><b>code</b>: <span title=\"Codes:\">Specialist obstetric assessment</span></p><p><b>subject</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000002\">Amara Okafor  Female, DoB: 1998-04-12 ( mrn: DEMO-MNCH-0001)</a></p><p><b>authoredOn</b>: 2026-12-16 09:10:00+0100</p><p><b>requester</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000003\">Mary Eze (https://example.org/identifier/mnch-demo-clinician#DEMO-CLINICIAN-001)</a></p><p><b>performer</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000004\">Example General Hospital (synthetic) (Healthcare Provider) (https://example.org/identifier/mnch-demo-facility#DEMO-GH-001)</a></p><p><b>reasonReference</b>: <a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000005\">Condition Hypertension in a patient receiving antenatal care</a></p><p><b>supportingInfo</b>: </p><ul><li><a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000006\">Observation Pregnancy status</a></li><li><a href=\"Bundle-bundle-example-mnch-referral-initiation.html#urn-uuid-61000000-0000-4000-8000-000000000007\">Observation Blood pressure panel with all children optional</a></li></ul><p><b>note</b>: </p><blockquote><div><p>Referral initiated by Mary Eze at Example Primary Health Centre (synthetic), for assessment at Example General Hospital. Receipt and assessment have not yet been confirmed.</p>\n</div></blockquote></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifier/mnch-demo-referral",
        "value" : "DEMO-MNCH-REF-001"
      }],
      "status" : "active",
      "intent" : "order",
      "priority" : "urgent",
      "code" : {
        "text" : "Specialist obstetric assessment"
      },
      "subject" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000002"
      },
      "authoredOn" : "2026-12-16T09:10:00+01:00",
      "requester" : {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000003"
      },
      "performer" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000004"
      }],
      "reasonReference" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000005"
      }],
      "supportingInfo" : [{
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000006"
      },
      {
        "reference" : "urn:uuid:61000000-0000-4000-8000-000000000007"
      }],
      "note" : [{
        "text" : "Referral initiated by Mary Eze at Example Primary Health Centre (synthetic), for assessment at Example General Hospital. Receipt and assessment have not yet been confirmed."
      }]
    }
  }]
}

```
