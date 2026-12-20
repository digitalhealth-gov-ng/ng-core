# NG HIV EAC Intervention Services - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG HIV EAC Intervention Services 

 **References** 

* [NG HIV Enhanced Adherence Counselling Form Questionnaire](Questionnaire-ng-hiv-eac-form-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-eac-intervention-services-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-eac-intervention-services-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.57"
  }],
  "version" : "0.1.0",
  "name" : "NgHivEacInterventionServicesVS",
  "title" : "NG HIV EAC Intervention Services",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-28",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Services delivered to address barriers identified during Enhanced Adherence Counselling.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-eac-form-cs",
      "concept" : [{
        "code" : "service-education"
      },
      {
        "code" : "service-individual-counselling"
      },
      {
        "code" : "service-group-counselling"
      },
      {
        "code" : "service-peer-support"
      },
      {
        "code" : "service-treatment-buddy"
      },
      {
        "code" : "service-extended-drug-pick-up"
      },
      {
        "code" : "service-community-art-group"
      },
      {
        "code" : "service-directly-observed-therapy"
      },
      {
        "code" : "service-other"
      }]
    }]
  }
}

```
