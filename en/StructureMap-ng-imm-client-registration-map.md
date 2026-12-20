# NG IMMZ.C Client Registration Extraction - Nigeria Core - FHIR Implementation Guide v0.1.0

## StructureMap: NG IMMZ.C Client Registration Extraction (Experimental) 



## Resource Content

```json
{
  "resourceType" : "StructureMap",
  "id" : "ng-imm-client-registration-map",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureMap/ng-imm-client-registration-map",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.43.2"
  }],
  "version" : "0.1.0",
  "name" : "NgImmClientRegistrationMap",
  "title" : "NG IMMZ.C Client Registration Extraction",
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
  "description" : "Extracts demographics and repeatable identifiers and caregivers into a new NgPatient candidate. Reconcile identifiers and validate before create or merge.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "structure" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/QuestionnaireResponse",
    "mode" : "source",
    "alias" : "QR"
  },
  {
    "url" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient",
    "mode" : "target",
    "alias" : "NgPatient"
  }],
  "group" : [{
    "name" : "Extract",
    "typeMode" : "none",
    "input" : [{
      "name" : "src",
      "type" : "QR",
      "mode" : "source"
    },
    {
      "name" : "tgt",
      "type" : "NgPatient",
      "mode" : "target"
    }],
    "rule" : [{
      "name" : "validateRegistration",
      "source" : [{
        "context" : "src",
        "check" : "status = 'completed' and (questionnaire = 'https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-client-reg-questionnaire' or questionnaire = 'https://fhir-ig.digitalhealth.gov.ng/Questionnaire/ng-imm-client-reg-questionnaire|0.1.0') and item.where(linkId = 'client-information').count() = 1 and item.where(linkId = 'client-information').item.where(linkId = 'client-full-name').answer.value.count() = 1 and item.where(linkId = 'client-information').item.where(linkId = 'client-given-name').answer.value.count() = 1 and item.where(linkId = 'client-information').item.where(linkId = 'client-family-name').answer.value.count() = 1 and item.where(linkId = 'client-information').item.where(linkId = 'client-sex').answer.value.count() = 1 and item.where(linkId = 'client-information').item.where(linkId = 'client-sex').answer.value.ofType(Coding).code.where($this = 'male' or $this = 'female').exists() and item.where(linkId = 'client-information').item.where(linkId = 'client-identifier').exists() and item.where(linkId = 'client-information').item.where(linkId = 'client-identifier').all(item.where(linkId = 'client-identifier-system').answer.value.count() = 1 and item.where(linkId = 'client-identifier-value').answer.value.count() = 1) and item.where(linkId = 'client-information').item.where(linkId = 'client-identifier').where(item.where(linkId = 'client-identifier-system').answer.value = 'https://fhir-ig.digitalhealth.gov.ng/identifier/nin').count() <= 1 and item.where(linkId = 'client-information').item.where(linkId = 'client-identifier').where(item.where(linkId = 'client-identifier-system').answer.value = 'https://fhir-ig.digitalhealth.gov.ng/identifier/birth-cert').count() <= 1 and item.where(linkId = 'residential-address').count() <= 1 and item.where(linkId = 'client-caregivers').count() <= 1"
      }],
      "rule" : [{
        "name" : "PatientProfile",
        "source" : [{
          "context" : "src"
        }],
        "target" : [{
          "context" : "tgt",
          "contextType" : "variable",
          "element" : "meta",
          "variable" : "metaPatientProfile",
          "transform" : "create",
          "parameter" : [{
            "valueString" : "Meta"
          }]
        }],
        "rule" : [{
          "name" : "PatientProfileUri",
          "source" : [{
            "context" : "src"
          }],
          "target" : [{
            "context" : "metaPatientProfile",
            "contextType" : "variable",
            "element" : "profile",
            "transform" : "copy",
            "parameter" : [{
              "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
            }]
          }]
        },
        {
          "name" : "candidateTimestamp",
          "source" : [{
            "context" : "src"
          }],
          "target" : [{
            "variable" : "extractionTime",
            "transform" : "evaluate",
            "parameter" : [{
              "valueId" : "src"
            },
            {
              "valueString" : "now().toString()"
            }]
          },
          {
            "context" : "metaPatientProfile",
            "contextType" : "variable",
            "element" : "lastUpdated",
            "transform" : "cast",
            "parameter" : [{
              "valueId" : "extractionTime"
            },
            {
              "valueString" : "instant"
            }]
          }]
        }]
      },
      {
        "name" : "clientInformation",
        "source" : [{
          "context" : "src",
          "element" : "item",
          "variable" : "ci",
          "condition" : "linkId = 'client-information'"
        }],
        "rule" : [{
          "name" : "patientName",
          "source" : [{
            "context" : "ci"
          }],
          "target" : [{
            "context" : "tgt",
            "contextType" : "variable",
            "element" : "name",
            "variable" : "pn",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "HumanName"
            }]
          }],
          "rule" : [{
            "name" : "client-full-name",
            "source" : [{
              "context" : "ci",
              "condition" : "item.where(linkId = 'client-full-name').answer.value.exists()"
            }],
            "target" : [{
              "context" : "pn",
              "contextType" : "variable",
              "element" : "text",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ci"
              },
              {
                "valueString" : "item.where(linkId = 'client-full-name').answer.value"
              }]
            }]
          },
          {
            "name" : "client-given-name",
            "source" : [{
              "context" : "ci",
              "condition" : "item.where(linkId = 'client-given-name').answer.value.exists()"
            }],
            "target" : [{
              "context" : "pn",
              "contextType" : "variable",
              "element" : "given",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ci"
              },
              {
                "valueString" : "item.where(linkId = 'client-given-name').answer.value"
              }]
            }]
          },
          {
            "name" : "client-family-name",
            "source" : [{
              "context" : "ci",
              "condition" : "item.where(linkId = 'client-family-name').answer.value.exists()"
            }],
            "target" : [{
              "context" : "pn",
              "contextType" : "variable",
              "element" : "family",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ci"
              },
              {
                "valueString" : "item.where(linkId = 'client-family-name').answer.value"
              }]
            }]
          }]
        },
        {
          "name" : "client-sex",
          "source" : [{
            "context" : "ci",
            "condition" : "item.where(linkId = 'client-sex').answer.value.ofType(Coding).code.exists()"
          }],
          "target" : [{
            "context" : "tgt",
            "contextType" : "variable",
            "element" : "gender",
            "transform" : "evaluate",
            "parameter" : [{
              "valueId" : "ci"
            },
            {
              "valueString" : "item.where(linkId = 'client-sex').answer.value.ofType(Coding).code"
            }]
          }]
        },
        {
          "name" : "date-of-birth",
          "source" : [{
            "context" : "ci",
            "condition" : "item.where(linkId = 'date-of-birth').answer.value.exists()"
          }],
          "target" : [{
            "context" : "tgt",
            "contextType" : "variable",
            "element" : "birthDate",
            "transform" : "evaluate",
            "parameter" : [{
              "valueId" : "ci"
            },
            {
              "valueString" : "item.where(linkId = 'date-of-birth').answer.value"
            }]
          }]
        },
        {
          "name" : "repeatIdentifier",
          "source" : [{
            "context" : "ci",
            "element" : "item",
            "variable" : "ig",
            "condition" : "linkId = 'client-identifier'"
          }],
          "target" : [{
            "context" : "tgt",
            "contextType" : "variable",
            "element" : "identifier",
            "variable" : "ident",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Identifier"
            }]
          }],
          "rule" : [{
            "name" : "client-identifier-system",
            "source" : [{
              "context" : "ig",
              "condition" : "item.where(linkId = 'client-identifier-system').answer.value.exists()"
            }],
            "target" : [{
              "context" : "ident",
              "contextType" : "variable",
              "element" : "system",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ig"
              },
              {
                "valueString" : "item.where(linkId = 'client-identifier-system').answer.value"
              }]
            }]
          },
          {
            "name" : "client-identifier-value",
            "source" : [{
              "context" : "ig",
              "condition" : "item.where(linkId = 'client-identifier-value').answer.value.exists()"
            }],
            "target" : [{
              "context" : "ident",
              "contextType" : "variable",
              "element" : "value",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ig"
              },
              {
                "valueString" : "item.where(linkId = 'client-identifier-value').answer.value"
              }]
            }]
          },
          {
            "name" : "birthCertificateType",
            "source" : [{
              "context" : "ig",
              "condition" : "item.where(linkId = 'client-identifier-system').answer.value = 'https://fhir-ig.digitalhealth.gov.ng/identifier/birth-cert'"
            }],
            "target" : [{
              "context" : "ident",
              "contextType" : "variable",
              "element" : "type",
              "variable" : "bcType",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "CodeableConcept"
              }]
            }],
            "rule" : [{
              "name" : "birthCertificateCoding",
              "source" : [{
                "context" : "ig"
              }],
              "target" : [{
                "context" : "bcType",
                "contextType" : "variable",
                "element" : "coding",
                "variable" : "bc",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "Coding"
                }]
              }],
              "rule" : [{
                "name" : "birthCertificateCode",
                "source" : [{
                  "context" : "ig"
                }],
                "target" : [{
                  "context" : "bc",
                  "contextType" : "variable",
                  "element" : "system",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs"
                  }]
                },
                {
                  "context" : "bc",
                  "contextType" : "variable",
                  "element" : "code",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "BIRTHCERT"
                  }]
                },
                {
                  "context" : "bc",
                  "contextType" : "variable",
                  "element" : "display",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "Birth Certificate Number"
                  }]
                }]
              }]
            }]
          },
          {
            "name" : "nationalIdentifierType",
            "source" : [{
              "context" : "ig",
              "condition" : "item.where(linkId = 'client-identifier-system').answer.value = 'https://fhir-ig.digitalhealth.gov.ng/identifier/nin'"
            }],
            "target" : [{
              "context" : "ident",
              "contextType" : "variable",
              "element" : "type",
              "variable" : "ninType",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "CodeableConcept"
              }]
            }],
            "rule" : [{
              "name" : "nationalIdentifierCoding",
              "source" : [{
                "context" : "ig"
              }],
              "target" : [{
                "context" : "ninType",
                "contextType" : "variable",
                "element" : "coding",
                "variable" : "nin",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "Coding"
                }]
              }],
              "rule" : [{
                "name" : "nationalIdentifierCode",
                "source" : [{
                  "context" : "ig"
                }],
                "target" : [{
                  "context" : "nin",
                  "contextType" : "variable",
                  "element" : "system",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-patient-identifier-type-cs"
                  }]
                },
                {
                  "context" : "nin",
                  "contextType" : "variable",
                  "element" : "code",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "NIN"
                  }]
                },
                {
                  "context" : "nin",
                  "contextType" : "variable",
                  "element" : "display",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "National Identity Number of Client or Caregiver"
                  }]
                }]
              }]
            }]
          }]
        }]
      },
      {
        "name" : "residentialGroup",
        "source" : [{
          "context" : "src",
          "element" : "item",
          "variable" : "ra",
          "condition" : "linkId = 'residential-address'"
        }],
        "rule" : [{
          "name" : "residentialAddress",
          "source" : [{
            "context" : "ra",
            "condition" : "item.where(linkId = 'residential-house-number').answer.value.exists() or item.where(linkId = 'residential-street-settlement').answer.value.exists() or item.where(linkId = 'residential-city').answer.value.exists() or item.where(linkId = 'residential-lga').answer.value.exists() or item.where(linkId = 'residential-state').answer.value.exists() or item.where(linkId = 'residential-ward').answer.value.exists()"
          }],
          "target" : [{
            "context" : "tgt",
            "contextType" : "variable",
            "element" : "address",
            "variable" : "residentialAddr",
            "transform" : "create",
            "parameter" : [{
              "valueString" : "Address"
            }]
          }],
          "rule" : [{
            "name" : "residentialLine",
            "source" : [{
              "context" : "ra",
              "condition" : "item.where(linkId = 'residential-house-number').answer.value.exists() or item.where(linkId = 'residential-street-settlement').answer.value.exists()"
            }],
            "target" : [{
              "context" : "residentialAddr",
              "contextType" : "variable",
              "element" : "line",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ra"
              },
              {
                "valueString" : "iif(item.where(linkId = 'residential-house-number').answer.value.exists() and item.where(linkId = 'residential-street-settlement').answer.value.exists(), item.where(linkId = 'residential-house-number').answer.value & ' ' & item.where(linkId = 'residential-street-settlement').answer.value, item.where(linkId = 'residential-house-number').answer.value & item.where(linkId = 'residential-street-settlement').answer.value)"
              }]
            }]
          },
          {
            "name" : "residential-city",
            "source" : [{
              "context" : "ra",
              "condition" : "item.where(linkId = 'residential-city').answer.value.exists()"
            }],
            "target" : [{
              "context" : "residentialAddr",
              "contextType" : "variable",
              "element" : "city",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ra"
              },
              {
                "valueString" : "item.where(linkId = 'residential-city').answer.value"
              }]
            }]
          },
          {
            "name" : "residential-lga",
            "source" : [{
              "context" : "ra",
              "condition" : "item.where(linkId = 'residential-lga').answer.value.ofType(Coding).code.exists()"
            }],
            "target" : [{
              "context" : "residentialAddr",
              "contextType" : "variable",
              "element" : "district",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ra"
              },
              {
                "valueString" : "item.where(linkId = 'residential-lga').answer.value.ofType(Coding).code"
              }]
            }]
          },
          {
            "name" : "residential-state",
            "source" : [{
              "context" : "ra",
              "condition" : "item.where(linkId = 'residential-state').answer.value.ofType(Coding).code.exists()"
            }],
            "target" : [{
              "context" : "residentialAddr",
              "contextType" : "variable",
              "element" : "state",
              "transform" : "evaluate",
              "parameter" : [{
                "valueId" : "ra"
              },
              {
                "valueString" : "item.where(linkId = 'residential-state').answer.value.ofType(Coding).code"
              }]
            }]
          },
          {
            "name" : "residentialWard",
            "source" : [{
              "context" : "ra",
              "condition" : "item.where(linkId = 'residential-ward').answer.value.ofType(Coding).exists()"
            }],
            "target" : [{
              "context" : "residentialAddr",
              "contextType" : "variable",
              "element" : "extension",
              "variable" : "residentialWardExt",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Extension"
              }]
            }],
            "rule" : [{
              "name" : "residentialWardUrl",
              "source" : [{
                "context" : "ra"
              }],
              "target" : [{
                "context" : "residentialWardExt",
                "contextType" : "variable",
                "element" : "url",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-administrative-ward"
                }]
              },
              {
                "context" : "residentialWardExt",
                "contextType" : "variable",
                "element" : "value",
                "variable" : "residentialWardCC",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "CodeableConcept"
                }]
              }],
              "rule" : [{
                "name" : "residentialWardCoding",
                "source" : [{
                  "context" : "ra"
                }],
                "target" : [{
                  "context" : "residentialWardCC",
                  "contextType" : "variable",
                  "element" : "coding",
                  "transform" : "evaluate",
                  "parameter" : [{
                    "valueId" : "ra"
                  },
                  {
                    "valueString" : "item.where(linkId = 'residential-ward').answer.value.ofType(Coding)"
                  }]
                }]
              }]
            }]
          }]
        }]
      },
      {
        "name" : "caregiversGroup",
        "source" : [{
          "context" : "src",
          "element" : "item",
          "variable" : "cg",
          "condition" : "linkId = 'client-caregivers'"
        }],
        "rule" : [{
          "name" : "repeatCaregiver",
          "source" : [{
            "context" : "cg",
            "element" : "item",
            "variable" : "cg1",
            "condition" : "linkId = 'caregiver' and (item.answer.value.exists())",
            "check" : "item.where(linkId != 'caregiver-relationship').answer.value.exists()"
          }],
          "target" : [{
            "context" : "tgt",
            "contextType" : "variable",
            "element" : "contact",
            "variable" : "contact"
          }],
          "rule" : [{
            "name" : "caregiverName",
            "source" : [{
              "context" : "cg1",
              "condition" : "item.where(linkId = 'caregiver-full-name').answer.value.exists() or item.where(linkId = 'caregiver-given-name').answer.value.exists() or item.where(linkId = 'caregiver-family-name').answer.value.exists()"
            }],
            "target" : [{
              "context" : "contact",
              "contextType" : "variable",
              "element" : "name",
              "variable" : "cn",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "HumanName"
              }]
            }],
            "rule" : [{
              "name" : "caregiver-full-name",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-full-name').answer.value.exists()"
              }],
              "target" : [{
                "context" : "cn",
                "contextType" : "variable",
                "element" : "text",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-full-name').answer.value"
                }]
              }]
            },
            {
              "name" : "caregiver-given-name",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-given-name').answer.value.exists()"
              }],
              "target" : [{
                "context" : "cn",
                "contextType" : "variable",
                "element" : "given",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-given-name').answer.value"
                }]
              }]
            },
            {
              "name" : "caregiver-family-name",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-family-name').answer.value.exists()"
              }],
              "target" : [{
                "context" : "cn",
                "contextType" : "variable",
                "element" : "family",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-family-name').answer.value"
                }]
              }]
            }]
          },
          {
            "name" : "caregiverPhone",
            "source" : [{
              "context" : "cg1",
              "condition" : "item.where(linkId = 'caregiver-gsm').answer.value.exists()"
            }],
            "target" : [{
              "context" : "contact",
              "contextType" : "variable",
              "element" : "telecom",
              "variable" : "phone",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "ContactPoint"
              }]
            }],
            "rule" : [{
              "name" : "phoneFields",
              "source" : [{
                "context" : "cg1"
              }],
              "target" : [{
                "context" : "phone",
                "contextType" : "variable",
                "element" : "system",
                "transform" : "copy",
                "parameter" : [{
                  "valueString" : "phone"
                }]
              },
              {
                "context" : "phone",
                "contextType" : "variable",
                "element" : "value",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-gsm').answer.value"
                }]
              }]
            }]
          },
          {
            "name" : "caregiverRelationship",
            "source" : [{
              "context" : "cg1",
              "condition" : "item.where(linkId = 'caregiver-relationship').answer.value.exists()"
            }],
            "target" : [{
              "context" : "contact",
              "contextType" : "variable",
              "element" : "relationship",
              "variable" : "rel",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "CodeableConcept"
              }]
            }],
            "rule" : [{
              "name" : "relationshipCoding",
              "source" : [{
                "context" : "cg1"
              }],
              "target" : [{
                "context" : "rel",
                "contextType" : "variable",
                "element" : "coding",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-relationship').answer.value.ofType(Coding)"
                }]
              }]
            }]
          },
          {
            "name" : "caregiverAddress",
            "source" : [{
              "context" : "cg1",
              "condition" : "item.where(linkId = 'caregiver-address-line').answer.value.exists() or item.where(linkId = 'caregiver-street-settlement').answer.value.exists() or item.where(linkId = 'caregiver-city').answer.value.exists() or item.where(linkId = 'caregiver-lga').answer.value.exists() or item.where(linkId = 'caregiver-state').answer.value.exists() or item.where(linkId = 'caregiver-ward').answer.value.exists()"
            }],
            "target" : [{
              "context" : "contact",
              "contextType" : "variable",
              "element" : "address",
              "variable" : "caregiverAddr",
              "transform" : "create",
              "parameter" : [{
                "valueString" : "Address"
              }]
            }],
            "rule" : [{
              "name" : "caregiverLine",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-address-line').answer.value.exists() or item.where(linkId = 'caregiver-street-settlement').answer.value.exists()"
              }],
              "target" : [{
                "context" : "caregiverAddr",
                "contextType" : "variable",
                "element" : "line",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "iif(item.where(linkId = 'caregiver-address-line').answer.value.exists() and item.where(linkId = 'caregiver-street-settlement').answer.value.exists(), item.where(linkId = 'caregiver-address-line').answer.value & ' ' & item.where(linkId = 'caregiver-street-settlement').answer.value, item.where(linkId = 'caregiver-address-line').answer.value & item.where(linkId = 'caregiver-street-settlement').answer.value)"
                }]
              }]
            },
            {
              "name" : "caregiver-city",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-city').answer.value.exists()"
              }],
              "target" : [{
                "context" : "caregiverAddr",
                "contextType" : "variable",
                "element" : "city",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-city').answer.value"
                }]
              }]
            },
            {
              "name" : "caregiver-lga",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-lga').answer.value.ofType(Coding).code.exists()"
              }],
              "target" : [{
                "context" : "caregiverAddr",
                "contextType" : "variable",
                "element" : "district",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-lga').answer.value.ofType(Coding).code"
                }]
              }]
            },
            {
              "name" : "caregiver-state",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-state').answer.value.ofType(Coding).code.exists()"
              }],
              "target" : [{
                "context" : "caregiverAddr",
                "contextType" : "variable",
                "element" : "state",
                "transform" : "evaluate",
                "parameter" : [{
                  "valueId" : "cg1"
                },
                {
                  "valueString" : "item.where(linkId = 'caregiver-state').answer.value.ofType(Coding).code"
                }]
              }]
            },
            {
              "name" : "caregiverWard",
              "source" : [{
                "context" : "cg1",
                "condition" : "item.where(linkId = 'caregiver-ward').answer.value.ofType(Coding).exists()"
              }],
              "target" : [{
                "context" : "caregiverAddr",
                "contextType" : "variable",
                "element" : "extension",
                "variable" : "caregiverWardExt",
                "transform" : "create",
                "parameter" : [{
                  "valueString" : "Extension"
                }]
              }],
              "rule" : [{
                "name" : "caregiverWardUrl",
                "source" : [{
                  "context" : "cg1"
                }],
                "target" : [{
                  "context" : "caregiverWardExt",
                  "contextType" : "variable",
                  "element" : "url",
                  "transform" : "copy",
                  "parameter" : [{
                    "valueString" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-administrative-ward"
                  }]
                },
                {
                  "context" : "caregiverWardExt",
                  "contextType" : "variable",
                  "element" : "value",
                  "variable" : "caregiverWardCC",
                  "transform" : "create",
                  "parameter" : [{
                    "valueString" : "CodeableConcept"
                  }]
                }],
                "rule" : [{
                  "name" : "caregiverWardCoding",
                  "source" : [{
                    "context" : "cg1"
                  }],
                  "target" : [{
                    "context" : "caregiverWardCC",
                    "contextType" : "variable",
                    "element" : "coding",
                    "transform" : "evaluate",
                    "parameter" : [{
                      "valueId" : "cg1"
                    },
                    {
                      "valueString" : "item.where(linkId = 'caregiver-ward').answer.value.ofType(Coding)"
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
