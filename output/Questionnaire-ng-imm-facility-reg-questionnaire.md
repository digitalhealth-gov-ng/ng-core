# NG Immunization Facility Registration Questionnaire - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **NG Immunization Facility Registration Questionnaire**

## Questionnaire: NG Immunization Facility Registration Questionnaire 

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-facility-reg-questionnaire | *Version*:0.0.0 |
| Active as of 2026-10-16 | *Computable Name*:NgImmFacilityRegQuestionnaire |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1.35.11 | |

 
Facility registration and update form from NPHCDA immunization core data elements IMMZ.A. 



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "ng-imm-facility-reg-questionnaire",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"]
  },
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-facility-reg-questionnaire",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.35.11"
  }],
  "version" : "0.0.0",
  "name" : "NgImmFacilityRegQuestionnaire",
  "title" : "NG Immunization Facility Registration Questionnaire",
  "status" : "active",
  "experimental" : false,
  "subjectType" : ["Organization"],
  "date" : "2026-10-16",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Facility registration and update form from NPHCDA immunization core data elements IMMZ.A.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "item" : [{
    "linkId" : "facility-identification",
    "text" : "Facility identifiers and organizational information",
    "type" : "group",
    "required" : true,
    "item" : [{
      "linkId" : "facility-id",
      "prefix" : "IMMZ.A.DE1",
      "text" : "Facility unique identifier value",
      "type" : "string",
      "required" : true
    },
    {
      "linkId" : "facility-identifier-system",
      "prefix" : "IMMZ.A.DE2",
      "text" : "Facility identifier issuing authority / system URI",
      "type" : "url",
      "required" : true
    },
    {
      "linkId" : "facility-name",
      "prefix" : "IMMZ.A.DE3",
      "text" : "Name of organization or vaccination facility",
      "type" : "string",
      "required" : true
    },
    {
      "linkId" : "facility-alternative-names",
      "prefix" : "IMMZ.A.DE4",
      "text" : "Alternative organization name(s)",
      "type" : "string",
      "repeats" : true
    },
    {
      "linkId" : "facility-record-created-date",
      "prefix" : "IMMZ.A.DE5",
      "text" : "Date the facility registration record was created",
      "type" : "date"
    },
    {
      "linkId" : "facility-type",
      "prefix" : "IMMZ.A.DE6",
      "text" : "Type / level of health facility",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-facility-type-vs"
    },
    {
      "linkId" : "facility-active",
      "prefix" : "IMMZ.A.DE7",
      "text" : "Is the organization active?",
      "type" : "boolean"
    },
    {
      "linkId" : "parent-organization-identifier",
      "prefix" : "IMMZ.A.DE15",
      "text" : "Identifier of parent/grouping organization",
      "type" : "string"
    }]
  },
  {
    "linkId" : "facility-telecoms",
    "text" : "Organization contact information",
    "type" : "group",
    "item" : [{
      "linkId" : "facility-telecom",
      "text" : "Telephone, email or other facility contact detail",
      "type" : "group",
      "repeats" : true,
      "item" : [{
        "linkId" : "telecom-system",
        "prefix" : "IMMZ.A.DE8",
        "text" : "Facility contact information type",
        "type" : "choice",
        "required" : true,
        "answerOption" : [{
          "valueCoding" : {
            "system" : "http://hl7.org/fhir/contact-point-system",
            "code" : "phone",
            "display" : "Phone"
          }
        },
        {
          "valueCoding" : {
            "system" : "http://hl7.org/fhir/contact-point-system",
            "code" : "email",
            "display" : "Email"
          }
        },
        {
          "valueCoding" : {
            "system" : "http://hl7.org/fhir/contact-point-system",
            "code" : "fax",
            "display" : "Fax"
          }
        },
        {
          "valueCoding" : {
            "system" : "http://hl7.org/fhir/contact-point-system",
            "code" : "url",
            "display" : "URL"
          }
        }]
      },
      {
        "linkId" : "telecom-value",
        "prefix" : "IMMZ.A.DE9",
        "text" : "Facility contact telephone number, email or URL",
        "type" : "string",
        "required" : true
      }]
    }]
  },
  {
    "linkId" : "facility-address",
    "text" : "Facility physical address and geographical coordinates",
    "type" : "group",
    "item" : [{
      "linkId" : "facility-house-number",
      "prefix" : "IMMZ.A.DE10",
      "text" : "Facility house or building number",
      "type" : "string"
    },
    {
      "linkId" : "facility-street-or-settlement",
      "text" : "Facility street / village / settlement",
      "type" : "string"
    },
    {
      "linkId" : "facility-city",
      "prefix" : "IMMZ.A.DE11",
      "text" : "Facility town or city",
      "type" : "string"
    },
    {
      "linkId" : "facility-ward",
      "prefix" : "IMMZ.A.DE12",
      "text" : "Facility administrative ward",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-wards-vs"
    },
    {
      "linkId" : "facility-lga",
      "prefix" : "IMMZ.A.DE13",
      "text" : "Facility local government area",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-lgas-vs"
    },
    {
      "linkId" : "facility-state",
      "prefix" : "IMMZ.A.DE14",
      "text" : "Facility state / FCT",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-states-vs"
    },
    {
      "linkId" : "facility-longitude",
      "prefix" : "IMMZ.A.DE25",
      "text" : "Longitude of health facility (decimal degrees)",
      "type" : "decimal"
    },
    {
      "linkId" : "facility-latitude",
      "prefix" : "IMMZ.A.DE26",
      "text" : "Latitude of health facility (decimal degrees)",
      "type" : "decimal"
    }]
  },
  {
    "linkId" : "primary-contact",
    "text" : "Organization primary contact person",
    "type" : "group",
    "item" : [{
      "linkId" : "contact-given-name",
      "prefix" : "IMMZ.A.DE16",
      "text" : "Primary contact person first / given name",
      "type" : "string"
    },
    {
      "linkId" : "contact-family-name",
      "prefix" : "IMMZ.A.DE17",
      "text" : "Primary contact person surname / family name",
      "type" : "string"
    },
    {
      "linkId" : "contact-mobile",
      "prefix" : "IMMZ.A.DE18",
      "text" : "Primary contact person GSM/mobile telephone number",
      "type" : "string"
    },
    {
      "linkId" : "contact-address-house",
      "prefix" : "IMMZ.A.DE19",
      "text" : "Primary contact person house / address line",
      "type" : "string"
    },
    {
      "linkId" : "contact-address-street",
      "prefix" : "IMMZ.A.DE20",
      "text" : "Primary contact person village / settlement / street",
      "type" : "string"
    },
    {
      "linkId" : "contact-city",
      "prefix" : "IMMZ.A.DE21",
      "text" : "Primary contact person town / city",
      "type" : "string"
    },
    {
      "linkId" : "contact-ward",
      "prefix" : "IMMZ.A.DE22",
      "text" : "Primary contact person administrative ward",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-wards-vs"
    },
    {
      "linkId" : "contact-lga",
      "prefix" : "IMMZ.A.DE23",
      "text" : "Primary contact person local government area",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-lgas-vs"
    },
    {
      "linkId" : "contact-state",
      "prefix" : "IMMZ.A.DE24",
      "text" : "Primary contact person state / FCT",
      "type" : "choice",
      "answerValueSet" : "https://fhir-ig.digitalhealth.gov.ng/ValueSet/ng-states-vs"
    }]
  }]
}

```
