# Bundle - Example Immunization - Defaulter Follow-up Transaction - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization - Defaulter Follow-up Transaction



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgDefaulterFollowupTransactionBundle01",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-bundle"]
  },
  "type" : "transaction",
  "timestamp" : "2027-04-08T10:30:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:30000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgDefFollowupChild01",
      "meta" : {
        "lastUpdated" : "2026-11-13T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgDefFollowupChild01\"> </a>Ada Okafor, born 1 December 2026. Caregiver: Ngozi Okafor. Birth certificate: NPC-DEMO-IMM-001.</div>"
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
        "reference" : "urn:uuid:30000000-0000-4000-8000-000000000003"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Patient",
      "ifNoneExist" : "identifier=https%3A%2F%2Ffhir-ig.digitalhealth.gov.ng%2Fidentifier%2Fbirth-cert%7CNPC-DEMO-IMM-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:30000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "NgDefFollowupWorker01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_NgDefFollowupWorker01\"> </a>Mary Eze, designated immunization follow-up worker.</div>"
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
    "fullUrl" : "urn:uuid:30000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "NgDefFollowupFacility01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_NgDefFollowupFacility01\"> </a>Example Primary Health Centre.</div>"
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
    "fullUrl" : "urn:uuid:30000000-0000-4000-8000-000000000004",
    "resource" : {
      "resourceType" : "QuestionnaireResponse",
      "id" : "NgDefFollowupResponse01",
      "text" : {
        "status" : "additional",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"QuestionnaireResponse_NgDefFollowupResponse01\"> </a>Defaulter tracking assessment for Ada Okafor, aged four completed months, conducted on 8 April 2027. Caregiver: Ngozi Okafor. Pentavalent 3 was due on 9 March 2027 but was missed because of transportation difficulties.</div>"
      },
      "identifier" : {
        "system" : "https://example.org/identifiers/defaulter-response",
        "value" : "DEMO-IMM-001-DEF-W14-FU01"
      },
      "questionnaire" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-defaulter-tracker-questionnaire",
      "status" : "completed",
      "subject" : {
        "reference" : "urn:uuid:30000000-0000-4000-8000-000000000001"
      },
      "authored" : "2027-04-08T10:30:00+01:00",
      "author" : {
        "reference" : "urn:uuid:30000000-0000-4000-8000-000000000002"
      },
      "item" : [{
        "linkId" : "client-information",
        "item" : [{
          "linkId" : "client-name",
          "answer" : [{
            "valueString" : "Ada Okafor"
          }]
        },
        {
          "linkId" : "client-sex",
          "answer" : [{
            "valueCoding" : {
              "system" : "http://hl7.org/fhir/administrative-gender",
              "code" : "female",
              "display" : "Female"
            }
          }]
        },
        {
          "linkId" : "client-age-months",
          "answer" : [{
            "valueInteger" : 4
          }]
        }]
      },
      {
        "linkId" : "caregiver-contact",
        "item" : [{
          "linkId" : "caregiver-name",
          "answer" : [{
            "valueString" : "Ngozi Okafor"
          }]
        }]
      },
      {
        "linkId" : "missed-appointment",
        "item" : [{
          "linkId" : "missed-immunizations",
          "answer" : [{
            "valueCoding" : {
              "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
              "code" : "IMMZ.Z.DE14",
              "display" : "Pentavalent 3"
            }
          },
          {
            "valueCoding" : {
              "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
              "code" : "IMMZ.Z.DE13",
              "display" : "Oral Polio Vaccine (OPV 3)"
            }
          },
          {
            "valueCoding" : {
              "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
              "code" : "IMMZ.Z.DE15",
              "display" : "Pneumococcal Conjugate Vaccine (PCV 3)"
            }
          }]
        },
        {
          "linkId" : "missed-due-date",
          "answer" : [{
            "valueDate" : "2027-03-09"
          }]
        },
        {
          "linkId" : "missed-reason",
          "answer" : [{
            "valueString" : "Transportation difficulties."
          }]
        }]
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "QuestionnaireResponse",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fdefaulter-response%7CDEMO-IMM-001-DEF-W14-FU01"
    }
  },
  {
    "fullUrl" : "urn:uuid:30000000-0000-4000-8000-000000000005",
    "resource" : {
      "resourceType" : "Task",
      "id" : "defaulter-w14-001",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-task"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_defaulter-w14-001\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task defaulter-w14-001</b></p><a name=\"defaulter-w14-001\"> </a><a name=\"hcdefaulter-w14-001\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-task.html\">NG Task</a></p></div><p><b>identifier</b>: <code>https://example.org/identifiers/task</code>/DEMO-IMM-001-DEF-W14</p><p><b>status</b>: Completed</p><p><b>businessStatus</b>: <span title=\"Codes:\">Caregiver reached; vaccination pending</span></p><p><b>intent</b>: order</p><p><b>priority</b>: Routine</p><p><b>code</b>: <span title=\"Codes:\">Immunization defaulter follow-up</span></p><p><b>description</b>: Contact the caregiver, verify vaccination history, facilitate return for assessment and catch-up vaccination if indicated, and record the follow-up outcome.</p><p><b>for</b>: <a href=\"Bundle-NgDefaulterFollowupTransactionBundle01.html#urn-uuid-30000000-0000-4000-8000-000000000001\">Ada Okafor  Female, DoB: 2026-12-01 ( birthcert: NgNationalInsuranceNumber#NPC-DEMO-IMM-001)</a></p><p><b>executionPeriod</b>: 2027-04-08 10:00:00+0100 --&gt; 2027-04-08 10:30:00+0100</p><p><b>authoredOn</b>: 2027-04-07 09:00:00+0100</p><p><b>lastModified</b>: 2027-04-08 10:30:00+0100</p><p><b>requester</b>: <a href=\"Bundle-NgDefaulterFollowupTransactionBundle01.html#urn-uuid-30000000-0000-4000-8000-000000000003\">Example Primary Health Centre (https://example.org/identifiers/facility#DEMO-PHC-001)</a></p><p><b>owner</b>: <a href=\"Bundle-NgDefaulterFollowupTransactionBundle01.html#urn-uuid-30000000-0000-4000-8000-000000000002\">Mary Eze (https://example.org/identifiers/practitioner#DEMO-VACCINATOR-001)</a></p><p><b>reasonCode</b>: <span title=\"Codes:\">No 14-week vaccination visit recorded by 7 April 2027. Verify status before classifying doses as missed.</span></p><blockquote><p><b>input</b></p><p><b>type</b>: <span title=\"Codes:\">Scheduled vaccination date</span></p><p><b>value</b>: 2027-03-09</p></blockquote><blockquote><p><b>input</b></p><p><b>type</b>: <span title=\"Codes:\">Follow-up target date</span></p><p><b>value</b>: 2027-04-10</p></blockquote><blockquote><p><b>output</b></p><p><b>type</b>: <span title=\"Codes:\">Follow-up attempts</span></p><p><b>value</b>: 1</p></blockquote><blockquote><p><b>output</b></p><p><b>type</b>: <span title=\"Codes:\">Follow-up method</span></p><p><b>value</b>: Home visit</p></blockquote><blockquote><p><b>output</b></p><p><b>type</b>: <span title=\"Codes:\">Tracing outcome</span></p><p><b>value</b>: Caregiver contacted and counselled. Vaccination remains pending.</p></blockquote><blockquote><p><b>output</b></p><p><b>type</b>: <span title=\"Codes:\">Agreed return date</span></p><p><b>value</b>: 2027-04-10</p></blockquote><blockquote><p><b>output</b></p><p><b>type</b>: <span title=\"Codes:\">Next follow-up date if child has not returned</span></p><p><b>value</b>: 2027-04-12</p></blockquote></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/task",
        "value" : "DEMO-IMM-001-DEF-W14"
      }],
      "status" : "completed",
      "businessStatus" : {
        "text" : "Caregiver reached; vaccination pending"
      },
      "intent" : "order",
      "priority" : "routine",
      "code" : {
        "text" : "Immunization defaulter follow-up"
      },
      "description" : "Contact the caregiver, verify vaccination history, facilitate return for assessment and catch-up vaccination if indicated, and record the follow-up outcome.",
      "for" : {
        "reference" : "urn:uuid:30000000-0000-4000-8000-000000000001"
      },
      "executionPeriod" : {
        "start" : "2027-04-08T10:00:00+01:00",
        "end" : "2027-04-08T10:30:00+01:00"
      },
      "authoredOn" : "2027-04-07T09:00:00+01:00",
      "lastModified" : "2027-04-08T10:30:00+01:00",
      "requester" : {
        "reference" : "urn:uuid:30000000-0000-4000-8000-000000000003"
      },
      "owner" : {
        "reference" : "urn:uuid:30000000-0000-4000-8000-000000000002"
      },
      "reasonCode" : {
        "text" : "No 14-week vaccination visit recorded by 7 April 2027. Verify status before classifying doses as missed."
      },
      "input" : [{
        "type" : {
          "text" : "Scheduled vaccination date"
        },
        "valueDate" : "2027-03-09"
      },
      {
        "type" : {
          "text" : "Follow-up target date"
        },
        "valueDate" : "2027-04-10"
      }],
      "output" : [{
        "type" : {
          "text" : "Follow-up attempts"
        },
        "valueInteger" : 1
      },
      {
        "type" : {
          "text" : "Follow-up method"
        },
        "valueString" : "Home visit"
      },
      {
        "type" : {
          "text" : "Tracing outcome"
        },
        "valueString" : "Caregiver contacted and counselled. Vaccination remains pending."
      },
      {
        "type" : {
          "text" : "Agreed return date"
        },
        "valueDate" : "2027-04-10"
      },
      {
        "type" : {
          "text" : "Next follow-up date if child has not returned"
        },
        "valueDate" : "2027-04-12"
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Task/defaulter-w14-001",
      "ifMatch" : "W/\"1\""
    }
  }]
}

```
