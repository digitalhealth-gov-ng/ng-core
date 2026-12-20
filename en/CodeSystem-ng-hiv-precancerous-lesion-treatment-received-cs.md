# NG HIV Precancerous Lesion Treatment Received - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Precancerous Lesion Treatment Received 

This Code system is referenced in the definition of the following value sets:

* [NG HIV-Cervical Cancer Treatment Received](ValueSet-ng-hiv-cervical-cancer-treatment-received-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-precancerous-lesion-treatment-received-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-precancerous-lesion-treatment-received-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.53"
  }],
  "version" : "0.1.0",
  "name" : "NgHivPrecancerousLesionTreatmentReceivedCS",
  "title" : "NG HIV Precancerous Lesion Treatment Received",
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
  "description" : "A list of codes describing the precancerous lesion treatment received",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 6,
  "concept" : [{
    "code" : "no-treatment",
    "display" : "No Treatment"
  },
  {
    "code" : "cryotherapy",
    "display" : "Cryotherapy"
  },
  {
    "code" : "thermo-coagulation",
    "display" : "Thermo-Coagulation"
  },
  {
    "code" : "leep",
    "display" : "LEEP"
  },
  {
    "code" : "referred-for-leep",
    "display" : "Referred for LEEP"
  },
  {
    "code" : "referred-for-suspicious-cancer-evaluation",
    "display" : "Referred for Suspicious cancer evaluation"
  }]
}

```
