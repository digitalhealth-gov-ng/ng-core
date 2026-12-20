# Pregnancy Outcome - IPS - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Pregnancy Outcome - IPS 

 **References** 

* [NG Pregnancy Outcome Observation](StructureDefinition-ng-observation-pregnancy-outcome.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-pregnancies-coutcome-vs",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset|4.0.2"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-pregnancies-coutcome-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.132"
  }],
  "version" : "0.1.0",
  "name" : "NgPregnanciesOutcomeVS",
  "title" : "Pregnancy Outcome - IPS",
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
  "description" : "IPS Pregnancies Outcome",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "copyright" : "This material contains content from LOINC (http://loinc.org). LOINC is copyright © 1995-2020, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc",
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "11636-8",
        "display" : "[#] Births.live"
      },
      {
        "code" : "11637-6",
        "display" : "[#] Births.preterm"
      },
      {
        "code" : "11638-4",
        "display" : "[#] Births.still living"
      },
      {
        "code" : "11639-2",
        "display" : "[#] Births.term"
      },
      {
        "code" : "11640-0",
        "display" : "[#] Births total"
      },
      {
        "code" : "11612-9",
        "display" : "[#] Abortions"
      },
      {
        "code" : "11613-7",
        "display" : "[#] Abortions.induced"
      },
      {
        "code" : "11614-5",
        "display" : "[#] Abortions.spontaneous"
      },
      {
        "code" : "33065-4",
        "display" : "[#] Ectopic pregnancy"
      }]
    }]
  }
}

```
