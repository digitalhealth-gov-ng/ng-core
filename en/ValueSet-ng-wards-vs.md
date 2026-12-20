# NG Wards VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Wards VS 

 **References** 

* [NG TB Community and Facility Referral Register](StructureDefinition-NgTBCommunityFacilityReferralRegister.md)
* [NG Administrative Wards](StructureDefinition-ng-administrative-ward.md)
* [NG Immunization Defaulter Tracking Questionnaire](Questionnaire-ng-defaulter-tracker-questionnaire.md)
* [NG Immunization Client Registration Questionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md)
* [NG Immunization Facility Registration Questionnaire](Questionnaire-ng-imm-facility-reg-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-wards-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-wards-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.170"
  }],
  "version" : "0.1.0",
  "name" : "NgWardsVS",
  "title" : "NG Wards VS",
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
  "description" : "The administrative Ward (within an LGA) where a person or a facility is.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-wards-cs"
    }]
  }
}

```
