# NG ImmunizationRecommendation - Nigeria Core - FHIR Implementation Guide v0.1.0

## Resource Profile: NG ImmunizationRecommendation 

**Usages:**

* Use this Profile: [Bundle NG-SHR - Shared Health Records - (IPS)](StructureDefinition-ng-ips-bundle.md)
* Refer to this Profile: [Bundle NG IPS Composition](StructureDefinition-ng-ips-composition.md)
* Examples for this Profile: [ImmunizationRecommendation/NgImmunizationRecommendation-001](ImmunizationRecommendation-NgImmunizationRecommendation-001.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/ng.gov.digitalhealth.fhir-ig|current/StructureDefinition/StructureDefinition-ng-immunization-recommendation.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ng-immunization-recommendation.csv), [Excel](../StructureDefinition-ng-immunization-recommendation.xlsx), [Schematron](../StructureDefinition-ng-immunization-recommendation.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ng-immunization-recommendation",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization-recommendation",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.42.41"
  }],
  "version" : "0.1.0",
  "name" : "NgImmunizationRecommendation",
  "title" : "NG ImmunizationRecommendation",
  "status" : "active",
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Simple profile to convey due/overdue vaccine recommendations for a Nigerian client.",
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
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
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
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "ImmunizationRecommendation",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/ImmunizationRecommendation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "ImmunizationRecommendation",
      "path" : "ImmunizationRecommendation"
    },
    {
      "id" : "ImmunizationRecommendation.patient",
      "path" : "ImmunizationRecommendation.patient",
      "short" : "Reference to the client (NgPatient)",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "ImmunizationRecommendation.date",
      "path" : "ImmunizationRecommendation.date",
      "mustSupport" : true
    },
    {
      "id" : "ImmunizationRecommendation.recommendation",
      "path" : "ImmunizationRecommendation.recommendation",
      "mustSupport" : true
    },
    {
      "id" : "ImmunizationRecommendation.recommendation.vaccineCode",
      "path" : "ImmunizationRecommendation.recommendation.vaccineCode",
      "mustSupport" : true
    },
    {
      "id" : "ImmunizationRecommendation.recommendation.forecastStatus",
      "path" : "ImmunizationRecommendation.recommendation.forecastStatus",
      "short" : "due | overdue | complete | contraindicated | not-due",
      "mustSupport" : true
    },
    {
      "id" : "ImmunizationRecommendation.recommendation.forecastStatus.coding",
      "path" : "ImmunizationRecommendation.recommendation.forecastStatus.coding",
      "max" : "1"
    }]
  }
}

```
