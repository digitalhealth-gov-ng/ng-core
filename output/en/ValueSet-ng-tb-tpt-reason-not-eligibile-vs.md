# TB Reason Not Eligible for TPT Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: TB Reason Not Eligible for TPT Codes 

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
  "id" : "ng-tb-tpt-reason-not-eligibile-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-tb-tpt-reason-not-eligibile-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.162"
  }],
  "version" : "0.1.0",
  "name" : "NgTbTPTReasonNotEligibileVS",
  "title" : "TB Reason Not Eligible for TPT Codes",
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
  "description" : "A list of codes used for indicating the reason why the patient is not eligible for TPT.",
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
        "code" : "182834008",
        "display" : "Drug course completed"
      },
      {
        "code" : "473151000",
        "display" : "History of tuberculosis drug therapy"
      },
      {
        "code" : "373147003",
        "display" : "Administration of medication not done due to contraindication"
      }]
    }]
  }
}

```
