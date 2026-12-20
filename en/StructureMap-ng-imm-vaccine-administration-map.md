# NG IMMZ.D Vaccine Administration Extraction - Nigeria Core - FHIR Implementation Guide v0.1.0

## StructureMap: NG IMMZ.D Vaccine Administration Extraction (Experimental) 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "ng-imm-vaccine-administration-map",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureMap/ng-imm-vaccine-administration-map",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.43.5"
  }],
  "version" : "0.1.0",
  "name" : "NgImmVaccineAdministrationMap",
  "title" : "NG IMMZ.D Vaccine Administration Extraction",
  "status" : "draft",
  "experimental" : true,
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Extracts confirmed administrations from a context-enriched Bundle into an NgImmunization and copies verified registry and encounter entries into a collection Bundle.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "structure" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/Bundle",
    "mode" : "source",
    "alias" : "SourceBundle"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/Bundle",
    "mode" : "target",
    "alias" : "OutputBundle"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/QuestionnaireResponse",
    "mode" : "source",
    "alias" : "QR"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/Parameters",
    "mode" : "source",
    "alias" : "Context"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient",
    "mode" : "produced",
    "alias" : "NgPatient"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location",
    "mode" : "produced",
    "alias" : "NgLocation"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner",
    "mode" : "produced",
    "alias" : "NgPractitioner"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter",
    "mode" : "produced",
    "alias" : "NgEncounter"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization",
    "mode" : "produced",
    "alias" : "NgOrganization"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization",
    "mode" : "produced",
    "alias" : "NgImmunization"
  }],
  "group" : [{
    "name" : "Extract",
    "typeMode" : "none",
    "input" : [{
      "name" : "src",
      "type" : "SourceBundle",
      "mode" : "source"
    },
    {
      "name" : "tgt",
      "type" : "OutputBundle",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "validateContext",
      "source" : [{
        "context" : "src",
        "check" : "type = 'collection' and entry.resource.ofType(QuestionnaireResponse).count() = 1 and entry.resource.ofType(Parameters).count() = 1 and entry.resource.ofType(Patient).count() = 1 and entry.where(resource is Patient).fullUrl.count() = 1 and entry.resource.ofType(Location).count() = 1 and entry.where(resource is Location).fullUrl.count() = 1 and entry.resource.ofType(Practitioner).count() = 1 and entry.where(resource is Practitioner).fullUrl.count() = 1 and entry.resource.ofType(Encounter).count() = 1 and entry.where(resource is Encounter).fullUrl.count() = 1 and entry.resource.ofType(Organization).count() = 1 and entry.where(resource is Organization).fullUrl.count() = 1 and entry.resource.ofType(Parameters).parameter.where(name = 'administration-confirmed').value.ofType(boolean) = true and entry.resource.ofType(Parameters).parameter.where(name = 'vaccine-product-verified').value.ofType(boolean) = true and entry.resource.ofType(Parameters).parameter.where(name = 'immunization-full-url').value.ofType(uri).count() = 1 and entry.resource.ofType(Parameters).parameter.where(name = 'administration-identifier').value.ofType(Identifier).count() = 1 and entry.resource.ofType(Parameters).parameter.where(name = 'administration-identifier').value.ofType(Identifier).system.exists() and entry.resource.ofType(Parameters).parameter.where(name = 'administration-identifier').value.ofType(Identifier).value.exists() and entry.resource.ofType(QuestionnaireResponse).status = 'completed' and (entry.resource.ofType(QuestionnaireResponse).questionnaire = 'https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-vaccine-admin-questionnaire' or entry.resource.ofType(QuestionnaireResponse).questionnaire = 'https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-vaccine-admin-questionnaire|0.1.0') and entry.resource.ofType(QuestionnaireResponse).subject.reference = entry.where(resource is Patient).fullUrl and entry.resource.ofType(QuestionnaireResponse).encounter.reference = entry.where(resource is Encounter).fullUrl and entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'vaccine-safety').item.where(linkId = 'contraindicated').answer.value.ofType(boolean) = false and entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'vaccine-safety').item.where(linkId = 'vaccine-type').answer.value.ofType(Coding).count() = 1 and entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccination-datetime').answer.value.ofType(dateTime).count() = 1 and entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administered-dose-quantity').answer.value.ofType(Quantity).count() = 1 and entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administered-dose-quantity').answer.value.ofType(Quantity).value > 0 and entry.resource.ofType(Encounter).subject.reference = entry.where(resource is Patient).fullUrl and entry.resource.ofType(Encounter).location.location.reference = entry.where(resource is Location).fullUrl and entry.resource.ofType(Encounter).serviceProvider.reference = entry.where(resource is Organization).fullUrl and entry.where(resource is Practitioner).fullUrl.subsetOf(entry.resource.ofType(Encounter).participant.individual.reference) and entry.fullUrl.isDistinct() and (entry.resource.ofType(Parameters).parameter.where(name = 'immunization-full-url').value.ofType(uri) in entry.fullUrl).not() and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administering-health-worker-id').answer.value.ofType(string).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'worker-identifier-system').value.ofType(uri).count() = 1) and ((entry.resource.ofType(Parameters).parameter.where(name = 'worker-identifier-system').value.ofType(uri).toString() & '|' & entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administering-health-worker-id').answer.value.ofType(string)) in entry.resource.ofType(Practitioner).identifier.select(system.toString() & '|' & value)) and (entry.request.empty() and entry.response.empty() and entry.search.empty()) and (entry.resource.ofType(Parameters).parameter.where(name = 'administration-confirmed').value.ofType(boolean).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'vaccine-product-verified').value.ofType(boolean).count() = 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'vaccine-safety').item.where(linkId = 'contraindicated').answer.value.ofType(boolean).count() = 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccine-batch-number').answer.value.count() <= 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccine-expiration-date').answer.value.count() <= 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administration-site').answer.value.count() <= 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administration-route').answer.value.count() <= 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'primary-source').count() <= 1) and ((entry.resource.ofType(Parameters).parameter.where(name = 'primary-source').empty() or entry.resource.ofType(Parameters).parameter.where(name = 'primary-source').value.ofType(boolean).count() = 1)) and (entry.resource.ofType(Parameters).parameter.where(name = 'catch-up').count() <= 1) and ((entry.resource.ofType(Parameters).parameter.where(name = 'catch-up').empty() or entry.resource.ofType(Parameters).parameter.where(name = 'catch-up').value.ofType(boolean).count() = 1)) and (entry.resource.ofType(Parameters).parameter.where(name = 'immunization-full-url').value.ofType(uri).toString().startsWith('urn:uuid:'))"
      }],
      "target" : [{
        "context" : "tgt",
        "contextType" : "variable",
        "element" : "type",
        "transform" : "copy",
        "parameter" : [{
          "valueString" : "collection"
        }]
      }],
      "rule" : [{
        "name" : "copyRegistryEntries",
        "source" : [{
          "context" : "src",
          "element" : "entry",
          "variable" : "entry",
          "condition" : "resource is Patient or resource is Location or resource is Practitioner or resource is Encounter or resource is Organization"
        }],
        "target" : [{
          "context" : "tgt",
          "contextType" : "variable",
          "element" : "entry",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "entry"
          }]
        }]
      },
      {
        "name" : "createImmunizationEntry",
        "source" : [{
          "context" : "src"
        }],
        "target" : [{
          "context" : "tgt",
          "contextType" : "variable",
          "element" : "entry",
          "variable" : "ie"
        }],
        "rule" : [{
          "name" : "createImmunization",
          "source" : [{
            "context" : "src"
          }],
          "target" : [{
            "context" : "ie",
            "contextType" : "variable",
            "element" : "fullUrl",
            "transform" : "evaluate",
            "parameter" : [{
              "valueId" : "src"
            },
            {
              "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'immunization-full-url').value.ofType(uri)"
            }]
          },
          {
            "context" : "ie",
            "contextType" : "variable",
            "element" : "resource",
            "variable" : "imm",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Immunization"
            }]
          }],
          "rule" : [{
            "name" : "ImmProfile",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "meta",
              "variable" : "metaImmProfile",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Meta"
              }]
            }],
            "rule" : [{
              "name" : "ImmProfileUri",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "metaImmProfile",
                "contextType" : "variable",
                "element" : "profile",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"
                }]
              }]
            }]
          },
          {
            "name" : "eventFields",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "status",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "completed"
              }]
            },
            {
              "context" : "imm",
              "contextType" : "variable",
              "element" : "identifier",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'administration-identifier').value.ofType(Identifier)"
              }]
            },
            {
              "context" : "imm",
              "contextType" : "variable",
              "element" : "occurrence",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccination-datetime').answer.value.ofType(dateTime)"
              }]
            },
            {
              "context" : "imm",
              "contextType" : "variable",
              "element" : "doseQuantity",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administered-dose-quantity').answer.value.ofType(Quantity)"
              }]
            }]
          },
          {
            "name" : "refPatient",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "patient",
              "variable" : "refPatient",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "refPatientValue",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "refPatient",
                "contextType" : "variable",
                "element" : "reference",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.where(resource is Patient).fullUrl"
                }]
              }]
            }]
          },
          {
            "name" : "refLocation",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "location",
              "variable" : "refLocation",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "refLocationValue",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "refLocation",
                "contextType" : "variable",
                "element" : "reference",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.where(resource is Location).fullUrl"
                }]
              }]
            }]
          },
          {
            "name" : "refEncounter",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "encounter",
              "variable" : "refEncounter",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "refEncounterValue",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "refEncounter",
                "contextType" : "variable",
                "element" : "reference",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.where(resource is Encounter).fullUrl"
                }]
              }]
            }]
          },
          {
            "name" : "performer",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "performer",
              "variable" : "perf"
            }],
            "rule" : [{
              "name" : "performerActor",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "perf",
                "contextType" : "variable",
                "element" : "actor",
                "variable" : "actor",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "Reference"
                }]
              }],
              "rule" : [{
                "name" : "performerReference",
                "source" : [{
                  "context" : "src"
                }],
                "target" : [{
                  "context" : "actor",
                  "contextType" : "variable",
                  "element" : "reference",
                  "transform" : "evaluate",
                  "parameter" : [{
                    "valueId" : "src"
                  },
                  {
                    "valueString" : "entry.where(resource is Practitioner).fullUrl"
                  }]
                }]
              }]
            }]
          },
          {
            "name" : "vaccineCode",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "vaccineCode",
              "variable" : "vc",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "CodeableConcept"
              }]
            }],
            "rule" : [{
              "name" : "vaccineCoding",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "vc",
                "contextType" : "variable",
                "element" : "coding",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'vaccine-safety').item.where(linkId = 'vaccine-type').answer.value.ofType(Coding)"
                }]
              }]
            }]
          },
          {
            "name" : "vaccine-batch-number",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccine-batch-number').answer.value.ofType(string).exists()"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "lotNumber",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccine-batch-number').answer.value.ofType(string)"
              }]
            }]
          },
          {
            "name" : "vaccine-expiration-date",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccine-expiration-date').answer.value.ofType(date).exists()"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "expirationDate",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'vaccine-expiration-date').answer.value.ofType(date)"
              }]
            }]
          },
          {
            "name" : "administration-site",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administration-site').answer.value.ofType(string).exists()"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "site",
              "variable" : "siteCC",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "CodeableConcept"
              }]
            }],
            "rule" : [{
              "name" : "administration-siteValue",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "siteCC",
                "contextType" : "variable",
                "element" : "text",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administration-site').answer.value.ofType(string)"
                }]
              }]
            }]
          },
          {
            "name" : "administration-route",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administration-route').answer.value.ofType(Coding).exists()"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "route",
              "variable" : "routeCC",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "CodeableConcept"
              }]
            }],
            "rule" : [{
              "name" : "administration-routeValue",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "routeCC",
                "contextType" : "variable",
                "element" : "coding",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'administration-details').item.where(linkId = 'administration-route').answer.value.ofType(Coding)"
                }]
              }]
            }]
          },
          {
            "name" : "mapPrimarySource",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(Parameters).parameter.where(name = 'primary-source').value.ofType(boolean).exists()"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "primarySource",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'primary-source').value.ofType(boolean)"
              }]
            }]
          },
          {
            "name" : "mapCatchup",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(Parameters).parameter.where(name = 'catch-up').value.ofType(boolean).exists()"
            }],
            "target" : [{
              "context" : "imm",
              "contextType" : "variable",
              "element" : "extension",
              "variable" : "catchupExt",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Extension"
              }]
            }],
            "rule" : [{
              "name" : "setCatchupUrlAndValue",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "catchupExt",
                "contextType" : "variable",
                "element" : "url",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-catchup-vaccination"
                }]
              },
              {
                "context" : "catchupExt",
                "contextType" : "variable",
                "element" : "value",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'catch-up').value.ofType(boolean)"
                }]
              }]
            }]
          }]
        }]
      }]
    }]
  }]
}

```
