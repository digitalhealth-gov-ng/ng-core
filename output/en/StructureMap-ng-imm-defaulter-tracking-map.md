# NG IMMZ.F Defaulter Tracking Extraction - Nigeria Core - FHIR Implementation Guide v0.1.0

## StructureMap: NG IMMZ.F Defaulter Tracking Extraction (Experimental) 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "ng-imm-defaulter-tracking-map",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureMap/ng-imm-defaulter-tracking-map",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.43.3"
  }],
  "version" : "0.1.0",
  "name" : "NgImmDefaulterTrackingMap",
  "title" : "NG IMMZ.F Defaulter Tracking Extraction",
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
  "description" : "Transforms a completed IMMZ.F form and verified follow-up context into a new NgEncounter and reuses registered patient, practitioner, location and organization.",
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
    "mode" : "source",
    "alias" : "NgPatient"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner",
    "mode" : "source",
    "alias" : "NgPractitioner"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location",
    "mode" : "source",
    "alias" : "NgLocation"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization",
    "mode" : "source",
    "alias" : "NgOrganization"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter",
    "mode" : "produced",
    "alias" : "NgEncounter"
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
      "name" : "ValidateAndExtract",
      "source" : [{
        "context" : "src",
        "check" : "(type = 'collection') and (entry.count() = 6) and (entry.fullUrl.count() = 6) and (entry.fullUrl.isDistinct()) and (entry.fullUrl.all(toString().startsWith('urn:uuid:') or toString().startsWith('https://') or toString().startsWith('http://'))) and (entry.request.empty()) and (entry.response.empty()) and (entry.search.empty()) and (entry.resource.ofType(QuestionnaireResponse).count() = 1) and (entry.resource.ofType(Parameters).count() = 1) and (entry.resource.ofType(Patient).count() = 1) and (entry.resource.ofType(Practitioner).count() = 1) and (entry.resource.ofType(Location).count() = 1) and (entry.resource.ofType(Organization).count() = 1) and (entry.resource.ofType(QuestionnaireResponse).status = 'completed') and (entry.resource.ofType(QuestionnaireResponse).questionnaire = 'https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-defaulter-tracker-questionnaire|0.1.0') and (entry.resource.ofType(QuestionnaireResponse).subject.reference = entry.where(resource is Patient).fullUrl) and (entry.resource.ofType(QuestionnaireResponse).encounter.empty()) and (entry.resource.ofType(QuestionnaireResponse).authored.exists()) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').count() = 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').item.where(linkId = 'client-name').answer.value.ofType(string).count() = 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').item.where(linkId = 'client-sex').answer.value.ofType(Coding).count() = 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').item.where(linkId = 'client-sex').answer.value.ofType(Coding).system = 'http://hl7.org/fhir/administrative-gender') and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').item.where(linkId = 'client-sex').answer.value.ofType(Coding).code = entry.resource.ofType(Patient).gender) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').item.where(linkId = 'client-age-months').answer.value.ofType(integer).count() = 1) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'client-information').item.where(linkId = 'client-age-months').answer.value.ofType(integer) >= 0) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'missed-appointment').exists()) and (entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'missed-appointment').all(item.where(linkId = 'missed-immunizations').answer.value.ofType(Coding).exists() and item.where(linkId = 'missed-due-date').answer.value.ofType(date).count() = 1)) and (entry.resource.ofType(Parameters).parameter.where(name = 'followup-confirmed').count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'followup-confirmed').value.ofType(boolean).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-full-url').count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-full-url').value.ofType(uri).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-identifier').count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-identifier').value.ofType(Identifier).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-class').count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-class').value.ofType(Coding).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').value.ofType(Period).count() = 1) and (entry.resource.ofType(Parameters).parameter.where(name = 'followup-confirmed').value.ofType(boolean) = true) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-full-url').value.ofType(uri).toString().startsWith('urn:uuid:')) and ((entry.resource.ofType(Parameters).parameter.where(name = 'encounter-full-url').value.ofType(uri) in entry.fullUrl).not()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-identifier').value.ofType(Identifier).system.exists()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-identifier').value.ofType(Identifier).value.exists()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-class').value.ofType(Coding).system.exists()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-class').value.ofType(Coding).code.exists()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').value.ofType(Period).start.exists()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').value.ofType(Period).end.exists()) and (entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').value.ofType(Period).start <= entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').value.ofType(Period).end)"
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
        "name" : "CopyVerifiedRegistryEntries",
        "source" : [{
          "context" : "src",
          "element" : "entry",
          "variable" : "registryEntry",
          "condition" : "resource is Patient or resource is Practitioner or resource is Location or resource is Organization"
        }],
        "target" : [{
          "context" : "tgt",
          "contextType" : "variable",
          "element" : "entry",
          "transform" : "copy",
          "parameter" : [{
            "valueId" : "registryEntry"
          }]
        }]
      },
      {
        "name" : "CreateEncounterEntry",
        "source" : [{
          "context" : "src"
        }],
        "target" : [{
          "context" : "tgt",
          "contextType" : "variable",
          "element" : "entry",
          "variable" : "ee"
        }],
        "rule" : [{
          "name" : "CreateEncounter",
          "source" : [{
            "context" : "src"
          }],
          "target" : [{
            "context" : "ee",
            "contextType" : "variable",
            "element" : "fullUrl",
            "transform" : "evaluate",
            "parameter" : [{
              "valueId" : "src"
            },
            {
              "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'encounter-full-url').value.ofType(uri)"
            }]
          },
          {
            "context" : "ee",
            "contextType" : "variable",
            "element" : "resource",
            "variable" : "enc",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Encounter"
            }]
          }],
          "rule" : [{
            "name" : "DeclareNationalProfile",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "meta",
              "variable" : "emeta",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Meta"
              }]
            }],
            "rule" : [{
              "name" : "SetEncounterProfile",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "emeta",
                "contextType" : "variable",
                "element" : "profile",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter"
                }]
              }]
            }]
          },
          {
            "name" : "SetEncounterFacts",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "status",
              "transform" : "copy",
              "parameter" : [{
                "valueString" : "finished"
              }]
            },
            {
              "context" : "enc",
              "contextType" : "variable",
              "element" : "identifier",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'encounter-identifier').value.ofType(Identifier)"
              }]
            },
            {
              "context" : "enc",
              "contextType" : "variable",
              "element" : "class",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'encounter-class').value.ofType(Coding)"
              }]
            },
            {
              "context" : "enc",
              "contextType" : "variable",
              "element" : "period",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'encounter-period').value.ofType(Period)"
              }]
            }]
          },
          {
            "name" : "MapPatientSubject",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "subject",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(QuestionnaireResponse).subject"
              }]
            }]
          },
          {
            "name" : "CreateParticipant",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "participant",
              "variable" : "participant"
            }],
            "rule" : [{
              "name" : "CreateWorkerReference",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "participant",
                "contextType" : "variable",
                "element" : "individual",
                "variable" : "workerRef",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "Reference"
                }]
              }],
              "rule" : [{
                "name" : "LinkWorker",
                "source" : [{
                  "context" : "src"
                }],
                "target" : [{
                  "context" : "workerRef",
                  "contextType" : "variable",
                  "element" : "reference",
                  "transform" : "evaluate",
                  "parameter" : [{
                    "valueId" : "src"
                  },
                  {
                    "valueString" : "entry.where(resource is Practitioner).fullUrl.toString()"
                  }]
                }]
              }]
            }]
          },
          {
            "name" : "CreateEncounterLocation",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "location",
              "variable" : "encLoc"
            }],
            "rule" : [{
              "name" : "CreateLocationReference",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "encLoc",
                "contextType" : "variable",
                "element" : "location",
                "variable" : "locRef",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "Reference"
                }]
              }],
              "rule" : [{
                "name" : "LinkLocation",
                "source" : [{
                  "context" : "src"
                }],
                "target" : [{
                  "context" : "locRef",
                  "contextType" : "variable",
                  "element" : "reference",
                  "transform" : "evaluate",
                  "parameter" : [{
                    "valueId" : "src"
                  },
                  {
                    "valueString" : "entry.where(resource is Location).fullUrl.toString()"
                  }]
                }]
              }]
            }]
          },
          {
            "name" : "CreateServiceProvider",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "serviceProvider",
              "variable" : "orgRef",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "LinkOrganization",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "orgRef",
                "contextType" : "variable",
                "element" : "reference",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.where(resource is Organization).fullUrl.toString()"
                }]
              }]
            }]
          },
          {
            "name" : "SetFollowupReason",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "enc",
              "contextType" : "variable",
              "element" : "reasonCode",
              "transform" : "cc",
              "parameter" : [{
                "valueString" : "Immunization defaulter follow-up"
              }]
            }]
          }]
        }]
      }]
    }]
  }]
}

```
