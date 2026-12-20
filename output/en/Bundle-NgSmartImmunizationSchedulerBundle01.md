# Bundle - Example Immunization - Smart Scheduler Transaction - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Bundle: Bundle - Example Immunization - Smart Scheduler Transaction



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "NgSmartImmunizationSchedulerBundle01",
  "type" : "transaction",
  "timestamp" : "2027-04-17T09:00:00+01:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:80000000-0000-4000-8000-000000000001",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "NgSmartImmChild01",
      "meta" : {
        "lastUpdated" : "2026-12-01T09:00:00+01:00",
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_NgSmartImmChild01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient NgSmartImmChild01</b></p><a name=\"NgSmartImmChild01\"> </a><a name=\"hcNgSmartImmChild01\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\">Last updated: 2026-12-01 09:00:00+0100</p><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-patient.html\">NG Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Ada Okafor  Female, DoB: 2026-12-01 ( birthcert: NgNationalInsuranceNumber#NPC-DEMO-IMM-001)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr></table></div>"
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
      "birthDate" : "2026-12-01"
    },
    "request" : {
      "method" : "POST",
      "url" : "Patient",
      "ifNoneExist" : "identifier=https%3A%2F%2Ffhir-ig.digitalhealth.gov.ng%2Fidentifier%2Fbirth-cert%7CNPC-DEMO-IMM-001"
    }
  },
  {
    "fullUrl" : "urn:uuid:80000000-0000-4000-8000-000000000002",
    "resource" : {
      "resourceType" : "ImmunizationRecommendation",
      "id" : "NgSmartImmRecommendation01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization-recommendation"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ImmunizationRecommendation_NgSmartImmRecommendation01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ImmunizationRecommendation NgSmartImmRecommendation01</b></p><a name=\"NgSmartImmRecommendation01\"> </a><a name=\"hcNgSmartImmRecommendation01\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-immunization-recommendation.html\">NG ImmunizationRecommendation</a></p></div><p><b>identifier</b>: <code>https://example.org/identifiers/immunization-recommendation</code>/DEMO-IMM-001-IPV2-20270417</p><p><b>patient</b>: <a href=\"Bundle-NgSmartImmunizationSchedulerBundle01.html#urn-uuid-80000000-0000-4000-8000-000000000001\">Ada Okafor  Female, DoB: 2026-12-01 ( birthcert: NgNationalInsuranceNumber#NPC-DEMO-IMM-001)</a></p><p><b>date</b>: 2027-04-17 09:00:00+0100</p><blockquote><p><b>recommendation</b></p><p><b>vaccineCode</b>: <span title=\"Codes:{https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs IMMZ.Z.DE17}\">Inactivated Polio Vaccine (IPV 2)</span></p><p><b>forecastStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/immunization-recommendation-status overdue}\">Overdue</span></p><h3>DateCriterions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Code</b></td><td><b>Value</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://loinc.org 30980-7}\">Date vaccine due</span></td><td>2027-03-09</td></tr></table><p><b>doseNumber</b>: 2</p></blockquote></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/immunization-recommendation",
        "value" : "DEMO-IMM-001-IPV2-20270417"
      }],
      "patient" : {
        "reference" : "urn:uuid:80000000-0000-4000-8000-000000000001"
      },
      "date" : "2027-04-17T09:00:00+01:00",
      "recommendation" : [{
        "vaccineCode" : [{
          "coding" : [{
            "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-vaccine-local-cs",
            "code" : "IMMZ.Z.DE17"
          }]
        }],
        "forecastStatus" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/immunization-recommendation-status",
            "code" : "overdue"
          }]
        },
        "dateCriterion" : [{
          "code" : {
            "coding" : [{
              "system" : "http://loinc.org",
              "code" : "30980-7"
            }]
          },
          "value" : "2027-03-09"
        }],
        "doseNumberPositiveInt" : 2
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "ImmunizationRecommendation",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fimmunization-recommendation%7CDEMO-IMM-001-IPV2-20270417"
    }
  },
  {
    "fullUrl" : "urn:uuid:80000000-0000-4000-8000-000000000003",
    "resource" : {
      "resourceType" : "Appointment",
      "id" : "NgSmartImmAppointment01",
      "meta" : {
        "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-appointment"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Appointment_NgSmartImmAppointment01\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Appointment NgSmartImmAppointment01</b></p><a name=\"NgSmartImmAppointment01\"> </a><a name=\"hcNgSmartImmAppointment01\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ng-appointment.html\">NG Appointment</a></p></div><p><b>identifier</b>: <code>https://example.org/identifiers/appointment</code>/DEMO-IMM-001-IPV2-APT01</p><p><b>status</b>: Proposed</p><p><b>description</b>: Catch-up vaccination appointment for IPV 2</p><p><b>supportingInformation</b>: <a href=\"Bundle-NgSmartImmunizationSchedulerBundle01.html#urn-uuid-80000000-0000-4000-8000-000000000002\">ImmunizationRecommendation: identifier = https://example.org/identifiers/immunization-recommendation#DEMO-IMM-001-IPV2-20270417; date = 2027-04-17 09:00:00+0100</a></p><p><b>created</b>: 2027-04-17 09:00:00+0100</p><h3>Participants</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Actor</b></td><td><b>Status</b></td></tr><tr><td style=\"display: none\">*</td><td><a href=\"Bundle-NgSmartImmunizationSchedulerBundle01.html#urn-uuid-80000000-0000-4000-8000-000000000001\">Ada Okafor  Female, DoB: 2026-12-01 ( birthcert: NgNationalInsuranceNumber#NPC-DEMO-IMM-001)</a></td><td>Needs Action</td></tr></table><p><b>requestedPeriod</b>: 2027-04-19 09:00:00+0100 --&gt; 2027-04-19 09:30:00+0100</p></div>"
      },
      "identifier" : [{
        "system" : "https://example.org/identifiers/appointment",
        "value" : "DEMO-IMM-001-IPV2-APT01"
      }],
      "status" : "proposed",
      "description" : "Catch-up vaccination appointment for IPV 2",
      "supportingInformation" : [{
        "reference" : "urn:uuid:80000000-0000-4000-8000-000000000002"
      }],
      "created" : "2027-04-17T09:00:00+01:00",
      "participant" : [{
        "actor" : {
          "reference" : "urn:uuid:80000000-0000-4000-8000-000000000001"
        },
        "status" : "needs-action"
      }],
      "requestedPeriod" : [{
        "start" : "2027-04-19T09:00:00+01:00",
        "end" : "2027-04-19T09:30:00+01:00"
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Appointment",
      "ifNoneExist" : "identifier=https%3A%2F%2Fexample.org%2Fidentifiers%2Fappointment%7CDEMO-IMM-001-IPV2-APT01"
    }
  }]
}

```
