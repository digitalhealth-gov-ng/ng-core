# NG Mode Of Delivery - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: NG Mode Of Delivery 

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
  "id" : "ng-pregnancy-mode-of-delivery-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-pregnancy-mode-of-delivery-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.134"
  }],
  "version" : "0.1.0",
  "name" : "NgPregnancyModeOfDeliveryVS",
  "title" : "NG Mode Of Delivery",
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
  "description" : "Nigeria Codes used for representing mode of delivery.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "http://loinc.org",
      "concept" : [{
        "code" : "LA18963-1",
        "display" : "Spontaneous vaginal"
      },
      {
        "code" : "LA18965-6",
        "display" : "Caesarean section"
      },
      {
        "code" : "LA46-8",
        "display" : "Other"
      }]
    }]
  }
}

```
