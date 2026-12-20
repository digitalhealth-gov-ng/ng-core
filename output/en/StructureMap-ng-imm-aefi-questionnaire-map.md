# NG IMMZ.J Manage AEFI Extraction - Nigeria Core - FHIR Implementation Guide v0.1.0

## StructureMap: NG IMMZ.J Manage AEFI Extraction (Experimental) 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "ng-imm-aefi-questionnaire-map",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureMap/ng-imm-aefi-questionnaire-map",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.43.1"
  }],
  "version" : "0.1.0",
  "name" : "NgImmAEFIQuestionnaireMap",
  "title" : "NG IMMZ.J Manage AEFI Extraction",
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
  "description" : "Transforms a completed IMMZ.J response and trusted assessment context into a collection Bundle; generates an allergy record only when clinically justified.",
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
    "alias" : "QuestionnaireResponse"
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
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter",
    "mode" : "source",
    "alias" : "NgEncounter"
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
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-allergy-intolerance|0.1.0",
    "mode" : "produced",
    "alias" : "NgAllergyIntolerance"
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
      "name" : "ValidateContext",
      "source" : [{
        "context" : "src",
        "check" : "type = 'collection' and\nentry.count() = 7 and\nentry.resource.ofType(QuestionnaireResponse).count() = 1 and\nentry.resource.ofType(Parameters).count() = 1 and\nentry.resource.ofType(Patient).count() = 1 and\nentry.resource.ofType(Practitioner).count() = 1 and\nentry.resource.ofType(Encounter).count() = 1 and\nentry.resource.ofType(Location).count() = 1 and\nentry.resource.ofType(Organization).count() = 1 and\nentry.resource.ofType(QuestionnaireResponse).status = 'completed' and\nentry.where(resource is QuestionnaireResponse or resource is Patient or resource is Practitioner or resource is Encounter or resource is Location or resource is Organization).fullUrl.count() = 6 and\nentry.fullUrl.isDistinct() and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-authorized').count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-authorized').value.ofType(boolean).count() = 1"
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
        "name" : "CopyVerifiedContext",
        "source" : [{
          "context" : "src",
          "element" : "entry",
          "variable" : "registryEntry",
          "condition" : "resource is QuestionnaireResponse or resource is Patient or resource is Practitioner or resource is Encounter or resource is Location or resource is Organization"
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
        "name" : "AuthorizeAllergy",
        "source" : [{
          "context" : "src",
          "condition" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-authorized').value.ofType(boolean) = true",
          "check" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-full-url').count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-full-url').value.ofType(uri).count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-identifier').count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-identifier').value.ofType(Identifier).count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-substance').count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-substance').value.ofType(CodeableConcept).count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-clinical-status').count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-clinical-status').value.ofType(CodeableConcept).count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-verification-status').count() = 1 and\nentry.resource.ofType(Parameters).parameter.where(name = 'allergy-verification-status').value.ofType(CodeableConcept).count() = 1 and\n(entry.fullUrl contains entry.resource.ofType(Parameters).parameter.where(name = 'allergy-full-url').value.ofType(uri)).not()"
        }],
        "target" : [{
          "context" : "tgt",
          "contextType" : "variable",
          "element" : "entry",
          "variable" : "ae"
        }],
        "rule" : [{
          "name" : "CreateAllergy",
          "source" : [{
            "context" : "src"
          }],
          "target" : [{
            "context" : "ae",
            "contextType" : "variable",
            "element" : "fullUrl",
            "transform" : "evaluate",
            "parameter" : [{
              "valueId" : "src"
            },
            {
              "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-full-url').value.ofType(uri)"
            }]
          },
          {
            "context" : "ae",
            "contextType" : "variable",
            "element" : "resource",
            "variable" : "allergy",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "AllergyIntolerance"
            }]
          }],
          "rule" : [{
            "name" : "DeclareProfile",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "meta",
              "variable" : "am",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Meta"
              }]
            }],
            "rule" : [{
              "name" : "ProfileCanonical",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "am",
                "contextType" : "variable",
                "element" : "profile",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-allergy-intolerance|0.1.0"
                }]
              }]
            }]
          },
          {
            "name" : "MapClinicalAssessment",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "identifier",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-identifier').value.ofType(Identifier)"
              }]
            },
            {
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "code",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-substance').value.ofType(CodeableConcept)"
              }]
            },
            {
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "clinicalStatus",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-clinical-status').value.ofType(CodeableConcept)"
              }]
            },
            {
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "verificationStatus",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "src"
              },
              {
                "valueString" : "entry.resource.ofType(Parameters).parameter.where(name = 'allergy-verification-status').value.ofType(CodeableConcept)"
              }]
            }]
          },
          {
            "name" : "MapPatient",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "patient",
              "variable" : "patientRef",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "SetPatientReference",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "patientRef",
                "contextType" : "variable",
                "element" : "reference",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.where(resource is Patient).fullUrl.toString()"
                }]
              }]
            }]
          },
          {
            "name" : "MapEncounter",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "encounter",
              "variable" : "encounterRef",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "SetEncounterReference",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "encounterRef",
                "contextType" : "variable",
                "element" : "reference",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.where(resource is Encounter).fullUrl.toString()"
                }]
              }]
            }]
          },
          {
            "name" : "MapAsserter",
            "source" : [{
              "context" : "src"
            }],
            "target" : [{
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "asserter",
              "variable" : "asserterRef",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Reference"
              }]
            }],
            "rule" : [{
              "name" : "SetAsserterReference",
              "source" : [{
                "context" : "src"
              }],
              "target" : [{
                "context" : "asserterRef",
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
          },
          {
            "name" : "CreateReaction",
            "source" : [{
              "context" : "src",
              "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'reaction-manifestation').answer.value.ofType(string).where($this.hasValue() and $this != '').exists()"
            }],
            "target" : [{
              "context" : "allergy",
              "contextType" : "variable",
              "element" : "reaction",
              "variable" : "rx"
            }],
            "rule" : [{
              "name" : "MapReactionDate",
              "source" : [{
                "context" : "src",
                "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'reaction-date').answer.value.ofType(date).exists()"
              }],
              "target" : [{
                "context" : "rx",
                "contextType" : "variable",
                "element" : "onset",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'reaction-date').answer.value.ofType(date).toString().toDateTime()"
                }]
              }]
            },
            {
              "name" : "MapComplaint",
              "source" : [{
                "context" : "src",
                "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'complaint').answer.value.ofType(string).exists()"
              }],
              "target" : [{
                "context" : "rx",
                "contextType" : "variable",
                "element" : "description",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'complaint').answer.value.ofType(string)"
                }]
              }]
            },
            {
              "name" : "MapSeverity",
              "source" : [{
                "context" : "src",
                "condition" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'reaction-severity').answer.value.ofType(Coding).code.where($this = 'mild' or $this = 'moderate' or $this = 'severe').exists()"
              }],
              "target" : [{
                "context" : "rx",
                "contextType" : "variable",
                "element" : "severity",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "src"
                },
                {
                  "valueString" : "entry.resource.ofType(QuestionnaireResponse).item.where(linkId = 'aefi-reaction').item.where(linkId = 'reaction-severity').answer.value.ofType(Coding).code.where($this = 'mild' or $this = 'moderate' or $this = 'severe')"
                }]
              }]
            },
            {
              "name" : "SelectResponse",
              "source" : [{
                "context" : "src",
                "element" : "entry",
                "variable" : "qe",
                "condition" : "resource is QuestionnaireResponse"
              }],
              "rule" : [{
                "name" : "GetResponse",
                "source" : [{
                  "context" : "qe",
                  "type" : "QuestionnaireResponse",
                  "element" : "resource",
                  "variable" : "qr"
                }],
                "rule" : [{
                  "name" : "SelectReactionGroup",
                  "source" : [{
                    "context" : "qr",
                    "element" : "item",
                    "variable" : "rg",
                    "condition" : "linkId = 'aefi-reaction'"
                  }],
                  "rule" : [{
                    "name" : "SelectManifestationItem",
                    "source" : [{
                      "context" : "rg",
                      "element" : "item",
                      "variable" : "mi",
                      "condition" : "linkId = 'reaction-manifestation'"
                    }],
                    "rule" : [{
                      "name" : "MapEachManifestation",
                      "source" : [{
                        "context" : "mi",
                        "element" : "answer",
                        "variable" : "ma",
                        "condition" : "value.ofType(string).where($this.hasValue() and $this != '').exists()"
                      }],
                      "target" : [{
                        "context" : "rx",
                        "contextType" : "variable",
                        "element" : "manifestation",
                        "variable" : "mc",
                        "transform" : "create",
                        "parameter" : [{
                          "valueString" : "CodeableConcept"
                        }]
                      }],
                      "rule" : [{
                        "name" : "SetManifestationText",
                        "source" : [{
                          "context" : "ma",
                          "type" : "string",
                          "element" : "value",
                          "variable" : "manifestationText"
                        }],
                        "target" : [{
                          "context" : "mc",
                          "contextType" : "variable",
                          "element" : "text",
                          "transform" : "copy",
                          "parameter" : [{
                            "valueId" : "manifestationText"
                          }]
                        }]
                      }]
                    }]
                  }]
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
