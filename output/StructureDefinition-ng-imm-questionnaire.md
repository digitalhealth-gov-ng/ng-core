# NG Immunization Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Questionnaire**

## Resource Profile: NG Immunization Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-21 | *Computable Name*:NgImmQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.42.39 | |

 
A Nigeria Core profile of the FHIR Questionnaire resource used to represent structured immunization programme forms, including vaccination facility registration, client registration, vaccine administration, defaulter tracking, AEFI investigation, and routine reporting instruments. 

**Usages:**

* Examples for this Profile: [NgImmDefaulterTrackerQuestionnaire](Questionnaire-ng-defaulter-tracker-questionnaire.md), [NgImmClientRegQuestionnaire](Questionnaire-ng-imm-client-reg-questionnaire.md), [NgImmClientUpdateQuestionnaire](Questionnaire-ng-imm-client-update-questionnaire.md), [NgImmFacilityRegQuestionnaire](Questionnaire-ng-imm-facility-reg-questionnaire.md)... Show 2 more, [NgImmManageAefiQuestionnaire](Questionnaire-ng-imm-manage-aefi-questionnaire.md) and [NgImmVaccineAdminQuestionnaire](Questionnaire-ng-imm-vaccine-admin-questionnaire.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ng.gov.digitalhealth.fhir-ig|current/StructureDefinition/StructureDefinition-ng-imm-questionnaire.json)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-ng-imm-questionnaire.csv), [Excel](StructureDefinition-ng-imm-questionnaire.xlsx), [Schematron](StructureDefinition-ng-imm-questionnaire.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ng-imm-questionnaire",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.42.39"
  }],
  "version" : "0.0.0",
  "name" : "NgImmQuestionnaire",
  "title" : "NG Immunization Questionnaire",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-10-21T08:15:27+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "A Nigeria Core profile of the FHIR Questionnaire resource used to represent\nstructured immunization programme forms, including vaccination facility\nregistration, client registration, vaccine administration, defaulter tracking,\nAEFI investigation, and routine reporting instruments.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "objimpl",
    "uri" : "http://hl7.org/fhir/object-implementation",
    "name" : "Object Implementation Information"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Questionnaire",
  "baseDefinition" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-questionnaire",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Questionnaire",
      "path" : "Questionnaire"
    }]
  }
}

```
