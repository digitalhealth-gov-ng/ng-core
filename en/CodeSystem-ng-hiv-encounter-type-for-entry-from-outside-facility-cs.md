# Encounter Type Code For Entry From Outside Facility - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: Encounter Type Code For Entry From Outside Facility 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-encounter-type-for-entry-from-outside-facility-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-encounter-type-for-entry-from-outside-facility-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.38"
  }],
  "version" : "0.1.0",
  "name" : "NgHivEncounterTypeForEntryFromOutsideFacilityCS",
  "title" : "Encounter Type Code For Entry From Outside Facility",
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
  "description" : "Code used for indicating that an encounter was captured to represent an entry point from outside the facility.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "ReferToCurrentFacilityEncounter",
    "display" : "Refer To Current Facility Encounter"
  }]
}

```
