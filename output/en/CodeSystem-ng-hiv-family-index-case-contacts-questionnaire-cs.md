# HIV Family Index Case Contacts Questionnaire - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: HIV Family Index Case Contacts Questionnaire 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-hiv-family-index-case-contacts-questionnaire-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-hiv-family-index-case-contacts-questionnaire-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.40"
  }],
  "version" : "0.1.0",
  "name" : "NgHivFamilyIndexCaseContactsQuestionnairesCS",
  "title" : "HIV Family Index Case Contacts Questionnaire",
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
  "description" : "Proprietary Codes used in the Family Index Case Contacts Questionnaire.",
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
    "code" : "Other-Reason-Not-Tested-for-HIV",
    "display" : "Other reason for not being tested for HIV"
  }]
}

```
