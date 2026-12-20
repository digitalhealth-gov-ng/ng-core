# Presenting Symptoms - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Presenting Symptoms 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

### Logical Definition (CLD)

 

### Expansion

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "ng-hiv-presenting-symptoms-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-presenting-symptoms-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.93"
  }],
  "version" : "0.1.0",
  "name" : "NgHivPresentingSymptomsVS",
  "title" : "Presenting Symptoms",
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
  "description" : "Codes used for representing the symptoms currently being experienced by the patient.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "68154008",
        "display" : "Chronic cough"
      },
      {
        "code" : "267036007",
        "display" : "Dyspnea"
      },
      {
        "code" : "66857006",
        "display" : "Hemoptysis"
      },
      {
        "code" : "52702003",
        "display" : "Chronic fatigue syndrome"
      },
      {
        "code" : "95891005",
        "display" : "Influenza-like illness"
      },
      {
        "code" : "42984000",
        "display" : "Night sweats"
      },
      {
        "code" : "386661006",
        "display" : "Fever"
      },
      {
        "code" : "40739000",
        "display" : "Dysphagia"
      },
      {
        "code" : "30233002",
        "display" : "Swallowing painful"
      },
      {
        "code" : "422587007",
        "display" : "Nausea"
      },
      {
        "code" : "422400008",
        "display" : "Vomiting"
      },
      {
        "code" : "21522001",
        "display" : "Abdominal pain"
      },
      {
        "code" : "101000119102",
        "display" : "Numbness and tingling sensation of skin"
      },
      {
        "code" : "121021000119105",
        "display" : "New daily persistent headache"
      },
      {
        "code" : "712831003",
        "display" : "Frequent headache"
      },
      {
        "code" : "2776000",
        "display" : "Delirium"
      },
      {
        "code" : "236071009",
        "display" : "Chronic diarrhea"
      },
      {
        "code" : "8098009",
        "display" : "Sexually transmitted infectious disease"
      }]
    },
    {
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA46-8",
        "display" : "Other"
      }]
    }]
  }
}

```
