# Composition for attested updated immunization bundle - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example Composition: Composition for attested updated immunization bundle

Updated immunization summary for Ada Okafor, authored by Mary Eze on 10 April 2027 at Example Primary Health Centre. Seven recorded administrations; completeness of the overall vaccination schedule is not established.



## Resource Content

```json
{
  "resourceType" : "Composition",
  "id" : "NgImmUpdatedComposition01",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-ips-composition"]
  },
  "identifier" : {
    "system" : "https://example.org/identifiers/composition",
    "value" : "DEMO-IMM-001-SUMMARY-20270410"
  },
  "status" : "final",
  "type" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "60591-5"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000002"
  },
  "date" : "2027-04-10T10:00:00+01:00",
  "author" : [{
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000003"
  }],
  "title" : "Updated Child Immunization Summary",
  "custodian" : {
    "reference" : "urn:uuid:50000000-0000-4000-8000-000000000004"
  },
  "section" : [{
    "title" : "Problems",
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "11450-4"
      }]
    },
    "text" : {
      "status" : "generated",
      "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Problem information unavailable.</div>"
    },
    "emptyReason" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
        "code" : "unavailable"
      }]
    }
  },
  {
    "title" : "Allergies and Intolerances",
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "48765-2"
      }]
    },
    "text" : {
      "status" : "generated",
      "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Allergy information unavailable.</div>"
    },
    "emptyReason" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
        "code" : "unavailable"
      }]
    }
  },
  {
    "title" : "Medications",
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "10160-0"
      }]
    },
    "text" : {
      "status" : "generated",
      "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Medication information unavailable.</div>"
    },
    "emptyReason" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/list-empty-reason",
        "code" : "unavailable"
      }]
    }
  },
  {
    "title" : "Immunization History",
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "11369-6"
      }]
    },
    "text" : {
      "status" : "generated",
      "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>1 December 2026: BCG birth dose.</p><p>9 February 2027: Pentavalent 2, OPV 2 and PCV 2.</p><p>10 April 2027: catch-up Pentavalent 3, OPV 3 and PCV 3, following the missed 9 March appointment and home visit on 8 April.</p><p>Seven documented administrations. Other doses are not established by this summary.</p></div>"
    },
    "entry" : [{
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000005"
    },
    {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000006"
    },
    {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000007"
    },
    {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000008"
    },
    {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000009"
    },
    {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000010"
    },
    {
      "reference" : "urn:uuid:50000000-0000-4000-8000-000000000011"
    }]
  },
  {
    "title" : "Plan of Care",
    "code" : {
      "coding" : [{
        "system" : "http://loinc.org",
        "code" : "18776-5"
      }]
    },
    "text" : {
      "status" : "generated",
      "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\">Follow-up activity completed on 8 April 2027; child attended on 10 April and received the three recorded catch-up doses. Reconcile the remaining vaccination history and schedule before determining overall immunization status.</div>"
    }
  }]
}

```
