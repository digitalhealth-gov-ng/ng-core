# Patient local code task for IPS composition - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Patient local code task for IPS composition 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-ips-composition-section-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-ips-composition-section-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.100"
  }],
  "version" : "0.1.0",
  "name" : "NgIPSCompositionSectionCS",
  "title" : "Patient local code task for IPS composition",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Locally created IPS composition code used in place of a loinc code.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "patient-tasks",
    "display" : "Patient Tasks and Follow-up Activities"
  }]
}

```
