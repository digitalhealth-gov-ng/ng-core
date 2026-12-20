# NG HIV Care and Treatment Transfer Reasons CodeSystem - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG HIV Care and Treatment Transfer Reasons CodeSystem 

This Code system is referenced in the definition of the following value sets:

* [NG HIV Care and Treatment Transfer Reasons ValueSet](ValueSet-ng-hiv-transfer-reason-vs.md)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-transfer-reason-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-transfer-reason-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.69"
  }],
  "version" : "0.1.0",
  "name" : "NgHivTransferReasonCS",
  "title" : "NG HIV Care and Treatment Transfer Reasons CodeSystem",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-07-28",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Reasons for transferring a client between HIV treatment sites, transcribed from the November 2025 HIV Care and Treatment Transfer Form.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 5,
  "concept" : [{
    "code" : "relocating",
    "display" : "Relocating",
    "definition" : "The client is relocating from the area served by the transferring facility."
  },
  {
    "code" : "closer-new-facility",
    "display" : "Closeness to new facility",
    "definition" : "The receiving facility is more conveniently located for the client."
  },
  {
    "code" : "self-transfer",
    "display" : "Self transfer",
    "definition" : "The client independently requested or initiated transfer to another treatment site."
  },
  {
    "code" : "stigma",
    "display" : "Stigma",
    "definition" : "The client is transferring because of experienced or anticipated HIV-related stigma."
  },
  {
    "code" : "pmtct",
    "display" : "PMTCT",
    "definition" : "The client is transferring for prevention of mother-to-child transmission services."
  }]
}

```
