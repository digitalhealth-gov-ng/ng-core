# Referral Reason - Nigeria Core - FHIR Implementation Guide v0.1.0

## ValueSet: Referral Reason 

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
  "id" : "ng-hiv-referral-reason-vs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-hiv-referral-reason-vs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.48.96"
  }],
  "version" : "0.1.0",
  "name" : "NgHivReferralReasonVS",
  "title" : "Referral Reason",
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
  "description" : "Codes used for representing the reason for referral.",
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
        "code" : "63936-9",
        "display" : "Start date of treatment or therapy"
      },
      {
        "code" : "45231-8",
        "display" : "HIV treatment prior to enrollment"
      },
      {
        "code" : "LA6517-2",
        "display" : "Currently being treated and transferred in with treatment records from within system."
      },
      {
        "code" : "LA6519-8",
        "display" : "Prior ARV treatment, but not transfer in with records, or client not abel to provide information."
      }]
    },
    {
      "system" : "http://snomed.info/sct",
      "concept" : [{
        "code" : "410524007",
        "display" : "Was not started"
      }]
    }]
  }
}

```
