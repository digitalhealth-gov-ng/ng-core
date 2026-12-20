# HIV-Care Plan Categories CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: HIV-Care Plan Categories CodeSystem 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-care-plan-category-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-care-plan-category-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.30"
  }],
  "version" : "0.1.0",
  "name" : "NgHivCarePlanCategoryCS",
  "title" : "HIV-Care Plan Categories CodeSystem",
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
  "description" : "A list of codes describing Care Plan categories.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "cervical-cancer-care-plan",
    "display" : "Cervical Cancer Care Plan"
  },
  {
    "code" : "art-follow-up-care-plan",
    "display" : "ART Follow-up Care Plan"
  },
  {
    "code" : "cotrimoxazole-care-plan",
    "display" : "Cotrimoxazole Preventive Therapy Care Plan"
  },
  {
    "code" : "tb-treatment-care-plan",
    "display" : "TB Treatment Care Plan"
  },
  {
    "code" : "tb-preventive-therapy-care-plan",
    "display" : "TB Preventive Therapy Care Plan"
  }]
}

```
