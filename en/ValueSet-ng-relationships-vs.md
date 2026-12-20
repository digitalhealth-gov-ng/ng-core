# NG Relationships VS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Relationships VS 

 **References** 

* [NG Patient](StructureDefinition-ng-patient.md)
* [NG Immunization Defaulter Tracking Questionnaire](Questionnaire-ng-defaulter-tracker-questionnaire.md)
* [NG HIV Care and Treatment Transfer Form Questionnaire](Questionnaire-ng-hiv-transfer-form-questionnaire.md)
* [NG Immunization Client Registration Questionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-relationships-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-relationships-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.139"
  }],
  "version" : "0.1.0",
  "name" : "NgRelationshipsVS",
  "title" : "NG Relationships VS",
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
  "description" : "list of persons related to a patient, but who is not a direct target of care.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-relationship-cs"
    }]
  }
}

```
