# NG Current Smoking Status - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Current Smoking Status 

 **References** 

* [NG Tobacco Smoking Status Observation](StructureDefinition-ng-observation-tobacco-use.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-current-smoking-status-vs",
  "meta" : {
    "profile" : ["http://hl7.org/fhir/StructureDefinition/shareablevalueset|4.0.2"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-current-smoking-status-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.12"
  }],
  "version" : "0.1.0",
  "name" : "NgCurrentSmokingStatusVS",
  "title" : "NG Current Smoking Status",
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
  "description" : "ValueSet for smoking status.  This value set includes a set of specific SNOMED CT codes (no subtypes included) that may be used to represent smoking status.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "immutable" : false,
  "copyright" : "This value set includes content from SNOMED CT, which is copyright © 2002+ International Health Terminology Standards Development Organisation (IHTSDO), and distributed by agreement between IHTSDO and HL7. Implementer use of SNOMED CT is not covered by this agreement",
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "449868002",
        "display" : "Smokes tobacco daily (finding)"
      },
      {
        "code" : "428041000124106",
        "display" : "Occasional tobacco smoker (finding)"
      },
      {
        "code" : "8517006",
        "display" : "Ex-smoker (finding)"
      },
      {
        "code" : "266919005",
        "display" : "Never smoked tobacco (finding)"
      },
      {
        "code" : "77176002",
        "display" : "Smoker (finding)"
      },
      {
        "code" : "266927001",
        "display" : "Tobacco smoking consumption unknown (finding)"
      },
      {
        "code" : "230063004",
        "display" : "Heavy cigarette smoker (finding)"
      },
      {
        "code" : "230060001",
        "display" : "Light cigarette smoker (finding)"
      }]
    }]
  }
}

```
