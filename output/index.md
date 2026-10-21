# Home - Nigeria Core - FHIR Implementation Guide v0.0.0

* [**Table of Contents**](toc.md)
* **Home**

## Home

| | |
| :--- | :--- |
| *Official URL*:https://fhir-ig.digitalhealth.gov.ng/ImplementationGuide/ng.gov.digitalhealth.fhir-ig | *Version*:0.0.0 |
| Draft as of 2026-07-10 | *Computable Name*:NigeriaCore |
| *Other Identifiers:*OID:2.16.840.1.113884.3.9944.1 | |

This implementation guide is under active development (version 0.0.0) and is not yet a final, normative release.

The Nigeria Core FHIR Implementation Guide provides the national foundation for standards-based health information exchange in Nigeria. It defines a reusable minimum set of FHIR profiles, extensions, terminology bindings, identifiers, RESTful interactions, and implementation expectations for government institutions, health programmes, regulators, healthcare providers, registries, vendors, and other digital health platforms.

Nigeria Core serves as the common interoperability **floor** for Nigeria's digital health ecosystem. It supports consistent exchange across electronic medical records, community health systems, laboratories, pharmacies, insurance and claims platforms, logistics systems, analytics platforms, registries, shared health records, and health information exchanges.

The guide is developed under the digital health leadership of the Federal Ministry of Health and Social Welfare, the National Digital Health Architecture, and the Nigeria Digital in Health Initiative (NDHI). It recognises Nigeria's decentralised health system, in which national institutions, states, programmes, regulators, facilities, and private platforms may operate different systems while using a common standards framework.

Nigeria Core is based on [FHIR Version R4](http://hl7.org/fhir/R4/). Programme-specific and domain-specific implementation guides may add further constraints and workflows but should build on Nigeria Core wherever applicable.

### What Nigeria Core Enables

* Harmonised health data structures, identifiers, terminology, and APIs
* Reusable profiles and terminology across programmes and jurisdictions
* Interoperability among national, state, provider, regulator, and vendor systems
* Standards-based procurement, implementation, and vendor alignment
* Conformance testing, sandbox validation, and implementation support
* Integration with registries, shared services, and health information exchanges
* Alignment with relevant Nigerian and international standards

The guide provides a foundation for eCHIS, MNCH, HIV, tuberculosis, malaria, immunization, family planning, nutrition, laboratory and imaging services, health logistics, ePharmacy, ePrescription, insurance and claims, medical devices, registries, and shared health records.

### Implementing Nigeria Core

**Profile Support:** A system uses Nigeria Core Profiles to represent administrative, clinical, registry, regulatory, or programme information consistently.

**Profile and Interaction Support:** A system supports both Nigeria Core Profile content and the defined RESTful interactions for exchanging that content.

See **Conformance Requirements** for the rules used to claim conformance.

### National Interoperability Context

Nigeria's digital health ecosystem includes systems operated by government institutions, states, health programmes, regulators, development partners, private providers, innovators, and vendors. Many were developed around separate programme requirements, creating differences in data models, identifiers, terminology, reporting formats, and integration methods.

Nigeria Core responds by providing a common FHIR-based foundation informed by Nigeria's digital health policies, the National Digital Health Architecture, national health data standards activities, the Nigeria FHIR Community, DHIN Connectathons, Standards Organisation of Nigeria processes, and implementation experience across priority health programmes.

It also supports the Nigeria [Shared Health Record](ng-ps.md), aligned where appropriate with the International Patient Summary, and interoperability with:

* Client, patient, facility, workforce, provider, and regulator registries
* Terminology, consent, privacy, and access-control services
* Programme repositories and public health reporting platforms
* Health information exchange services
* Conformance testing and sandbox environments

### How to Read This Guide

| | |
| :--- | :--- |
| **Conformance** | Conformance rules,[General requirements](general.md),[Must Support](general.md),[Clinical notes](clinical-notes.md),[Basic Provenance](provenance.md),[security](security.md)and[relationship with other IGs](other-igs.md). |
| [EMR Functional and Non-Functional Requirements](functional-non-functional.md) | The functional and non-functional requirement inventories broad electronic health record and health information system capability set. |
| **FHIR Artifacts** | Formal profiles, extensions, logical models, and other FHIR artefacts. First arranged by health programs |
| [Search Parameters and Operations](index.md) | Nigeria Core operations and search parameters. |
| [Terminology](artifacts.md#terminology-value-sets) | CodeSystems, ValueSets, ConceptMaps, and terminology bindings. |
| [Capability Statements](index.md) | Expected server and client capabilities. |
| [Change Log](change-log.md)and[Roadmap](roadmap.md) | Release changes and future direction. |

### Nigeria Core Actors

The following actors define the principal roles participating in Nigeria Core FHIR exchanges. The actor definitions and associated capabilities are subject to stakeholder validation.

| | |
| :--- | :--- |
| [Nigeria Core Requestor](ActorDefinition-NgCoreRequestor.md) | Client application or service that initiates a Nigeria Core FHIR request. |
| [Nigeria Core Responder](ActorDefinition-NgCoreResponder.md) | Server, repository, or service that processes and responds to Nigeria Core FHIR requests. |
| [Nigeria Core Registry Service](ActorDefinition-NgCoreRegistryService.md) | Provides authoritative registry information about nationally governed entities. |
| [Nigeria Core Terminology Service](ActorDefinition-NgCoreTerminologyService.md) | Provides terminology validation, expansion, translation, lookup, and mapping services. |
| [Nigeria Core Conformance and Sandbox Service](ActorDefinition-NgCoreConformanceSandboxService.md) | Provides implementation testing, validation, test data, and conformance-support services. |

### Foundational Resources

These Nigeria Core profiles provide the patient, workforce, organisation, location, relationship, and encounter context required by HIV programme artefacts.

| | | |
| :--- | :--- | :--- |
| [NG Patient](StructureDefinition-ng-patient.md) | Represents an individual receiving health services and provides the core demographic, identification, contact, and administrative information required to link clinical and programme records across systems. | Systems exchanging patient-level data**SHALL**use this profile and populate all mandatory and Must Support elements relevant to the workflow. |
| [NG Practitioner](StructureDefinition-ng-practitioner.md) | Represents an individual health worker involved in delivering, documenting, reviewing, or supporting healthcare services, including clinicians, counsellors, pharmacists, laboratory personnel, and other authorised personnel. | Systems recording an individual health worker**SHALL**use this profile and preserve the practitioner's identifiers and professional details where available. |
| [NG PractitionerRole](StructureDefinition-ng-practitioner-role.md) | Describes the operational role of a practitioner within an organisation, including professional function, specialty, service, and location of practice. | Systems that exchange the practitioner's operational role**SHALL**use this profile and reference the associated Practitioner and Organization. |
| [NG RelatedPerson](StructureDefinition-ng-related-person.md) | Represents a person who has a defined relationship with a patient and may participate in care, support, consent, communication, or follow-up activities, such as a caregiver, guardian, treatment supporter, or next of kin. | Systems exchanging related-person information**SHALL**use this profile and**SHALL**limit disclosure to the authorised care or programme purpose. |
| [NG Organization](StructureDefinition-ng-organization.md) | Represents an organisational entity participating in healthcare delivery, administration, referral, diagnostics, pharmacy services, financing, public health programmes, or health information exchange. | Systems**SHALL**use this profile for participating organisations and**SHALL**use nationally governed identifiers where available. |
| [NG Location](StructureDefinition-ng-location.md) | Represents a physical, virtual, or service-delivery place associated with healthcare activities, including facilities, wards, clinics, laboratories, pharmacies, outreach sites, and specimen collection points. | Systems exchanging location information**SHALL**use this profile and reference the responsible Organization where applicable. |
| [NG Encounter](StructureDefinition-ng-encounter.md) | Represents a healthcare interaction between a patient and one or more service providers and provides the clinical and administrative context for observations, diagnoses, procedures, medications, laboratory activities, and other care events. | Clinical resources associated with a visit**SHOULD**reference a conformant encounter, and systems**SHALL**preserve encounter status, class, period, patient, and service location. |

### Administrative Terminology

These shared administrative terminology artefacts support consistent representation of locations, facilities, organisations, medicines, identifiers, relationships, provenance, and other common concepts. See the [Terminology](artifacts.md#terminology-value-sets) page for the complete catalogue.

#### Administrative ValueSets

| | |
| :--- | :--- |
| [NG HealthFacility Type VS](ValueSet-ng-facility-type-vs.md) | [NG LGAs VS](ValueSet-ng-lgas-vs.md) |
| [NG Local ATC — All Medications](ValueSet-ng-atc-all-medications-vs.md) | [NG Location Owner](ValueSet-ng-organization-owner-vs.md) |
| [NG Pharmacy Organization Types](ValueSet-ng-pharmacy-org-type-vs.md) | [NG Provenance Activity Codes](ValueSet-ng-provenance-activity-vs.md) |
| [NG Provider Organization Types](ValueSet-ng-provider-org-type-vs.md) | [NG Relationships VS](ValueSet-ng-relationships-vs.md) |
| [NG Sibling Health Status VS](ValueSet-ng-sibling-health-status-vs.md) | [NG States VS](ValueSet-ng-states-vs.md) |
| [NG Wards VS](ValueSet-ng-wards-vs.md) | [NG Yes/No Codes VS](ValueSet-ng-yes-no-vs.md) |
| [NG Target Population Category VS](ValueSet-ng-target-population-category-vs.md) |   |

#### Administrative CodeSystems

| | |
| :--- | :--- |
| [NG Administrative Wards CS](CodeSystem-ng-wards-cs.md) | [NG Age Component Codes](CodeSystem-age-component-codes-cs.md) |
| [NG Bundle Identifier Codes](CodeSystem-ng-bundle-identifier-cs.md) | [NG CarePlan Activity Codes](CodeSystem-ng-careplan-activity-cs.md) |
| [NG CarePlan Category Codes](CodeSystem-ng-careplan-category-cs.md) | [NG Claim Product/Service Codes](CodeSystem-ng-claim-product-or-service-cs.md) |
| [NG Facility Identifier CS](CodeSystem-ng-facility-identifier-cs.md) | [NG Facility Type CS](CodeSystem-ng-facility-type-cs.md) |
| [NG LGAs in Nigeria CS](CodeSystem-ng-lgas-cs.md) | [NG Languages in Nigeria CS](CodeSystem-nigeria-languages.md) |
| [NG Location Owner CS](CodeSystem-ng-organization-owner-cs.md) | [NG Local ATC Medication Codes](CodeSystem-ng-atc-medication-cs.md) |
| [NG Patient Identifier Type CS](CodeSystem-ng-patient-identifier-type-cs.md) | [NG Practitioner Identifier CS — MDCN](CodeSystem-ng-mdcn-cs.md) |
| [NG Practitioner Identifier CS — PCN](CodeSystem-ng-pcn-cs.md) | [NG Provenance Activity Codes](CodeSystem-ng-provenance-activity-cs.md) |
| [NG Relationships CS](CodeSystem-ng-relationship-cs.md) | [NG States in Nigeria CS](CodeSystem-ng-states-cs.md) |
| [Yes/No Codes](CodeSystem-ng-yes-no-cs.md) |   |

### Programme and Domain Implementation Guides

Nigeria Core provides reusable national profiles and terminology for programme-specific and domain-specific guides. These guides may introduce additional constraints, workflows, questionnaires, logical models, terminology, and transactions while retaining alignment with Nigeria Core.

### Standards, Governance, and Conformance

Nigeria Core supports harmonisation of Nigerian health data standards, reuse of appropriate international standards, mapping of Nigerian terminology and identifiers, vendor testing, standards-based procurement, and alignment among federal, state, programme, regulator, provider, and vendor systems.

The guide will evolve through stakeholder review, technical working groups, Connectathons, implementation feedback, formal standards processes—including the Standards Organisation of Nigeria—and real-world testing.

### Governance Principles and Dependencies

Nigeria Core SHALL use FHIR R4 4.0.1 together with the latest reviewed and explicitly declared R4-compatible HL7 Terminology package at the time of an IG release. Canonical references resolvable through package dependencies SHALL be version-pinned during publication. Terminology package upgrades SHALL be deliberate IG dependency upgrades rather than automatic runtime changes.


















## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "ng.gov.digitalhealth.fhir-ig",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/ImplementationGuide/ng.gov.digitalhealth.fhir-ig",
  "version" : "0.0.0",
  "name" : "NigeriaCore",
  "title" : "Nigeria Core - FHIR Implementation Guide",
  "status" : "draft",
  "date" : "2026-07-10",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "The Nigeria Core Implementation Guide defines the minimum set of FHIR RESTful interactions for each of the Nigeria Core Profiles to access patient data. The Profiles are updated monthly to support the latest requirements from The Nigeria Digital in Health Initiative under Sector Wide Approach (SWaP) for Health Information in Nigeria.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "packageId" : "ng.gov.digitalhealth.fhir-ig",
  "license" : "CC0-1.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.3.0"
  },
  {
    "id" : "hl7_terminology_r4",
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.3.0"
  },
  {
    "id" : "hl7_fhir_uv_ips",
    "uri" : "http://hl7.org/fhir/uv/ips/ImplementationGuide/hl7.fhir.uv.ips",
    "packageId" : "hl7.fhir.uv.ips",
    "version" : "2.0.1"
  },
  {
    "id" : "smart_who_int_hiv",
    "uri" : "http://smart.who.int/hiv/ImplementationGuide/smart.who.int.hiv",
    "packageId" : "smart.who.int.hiv",
    "version" : "1.0.0"
  },
  {
    "id" : "hl7_fhir_uv_xver_r5_r4",
    "uri" : "http://hl7.org/fhir/uv/xver/ImplementationGuide/hl7.fhir.uv.xver-r5.r4",
    "packageId" : "hl7.fhir.uv.xver-r5.r4",
    "version" : "0.1.0"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.0"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2026+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "auto-oid-root"
      },
      {
        "url" : "value",
        "valueString" : "2.16.840.1.113884.3.9944.1"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "pin-canonicals"
      },
      {
        "url" : "value",
        "valueString" : "pin-multiples"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "https://fhir-ig.digitalhealth.gov.ng/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationAlcoholUseExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationAlcoholUseExample"
      },
      "name" : "Alcohol Use Observation Example",
      "description" : "An example indicating an average consumption of one alcoholic drink per day.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-alcohol-use"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-arv-regimen-switch-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-arv-regimen-switch-type-cs"
      },
      "name" : "ARV Regimen Switch Type",
      "description" : "Codes used for representing the type for the ARV regimen switched.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-body-site-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-body-site-vs"
      },
      "name" : "Body Site - IPS",
      "description" : "IPS body site value set. This value set includes a set of codes from SNOMED CT that may be used to represent body sites (e.g., for laboratory specimen collection). This value set includes codes from SNOMED CT®: all descendants of 442083009 \\|Anatomical or acquired body structure (body structure)\\|\n\nSNOMED CT® ECL definition:\\\n< 442083009 \\|Anatomical or acquired body structure (body structure)\\|",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Appointment"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Appointment-NgAppointment-001.html"
      }],
      "reference" : {
        "reference" : "Appointment/NgAppointment-001"
      },
      "name" : "Booked Appointment – Immunization Slot",
      "description" : "Simple booked appointment between a patient and a clinician at a facility.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-appointment"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-ips-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-ips-bundle"
      },
      "name" : "Bundle NG (IPS)",
      "description" : "This profile represents the constraints applied to the Bundle resource by the International Patient Summary (IPS) FHIR Implementation Guide.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-aefi-report-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-aefi-report-bundle"
      },
      "name" : "Bundle NG AEFI Report",
      "description" : "Minimal transaction bundle to report an AEFI with Patient, Immunization, AdverseEvent, and supporting data.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-imm-smart-scheduler-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-imm-smart-scheduler-bundle"
      },
      "name" : "Bundle NG Immunization SMART Scheduler",
      "description" : "A minimal transaction bundle to schedule an immunization visit with optional recommendations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-ips-composition.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-ips-composition"
      },
      "name" : "Bundle NG IPS Composition",
      "description" : "International Patient Summary (IPS) Composition adapted for Nigeria Core.\nConforms to IPS v2 Composition and narrows key references to local NG profiles where available.\nIncludes common IPS sections: Problems, Allergies, Medications, Immunizations, Procedures, Results, Devices, and Plan of Care.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-mnch-referral-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-mnch-referral-bundle"
      },
      "name" : "Bundle NG Referral MNCH",
      "description" : "Transaction bundle for MNCH referrals between facilities and/or payers.\nMUST contain a Patient and a ServiceRequest (the referral order).\nOptional entries (Communication, Task, etc.) may support initiation, response, and tracking.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:complex-type"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-CodeableConcept-ips.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/CodeableConcept-ips"
      },
      "name" : "Codeable Concept (IPS)",
      "description" : "This profile represents the constraint applied to the CodeableConcept data type by the International Patient Summary (IPS) FHIR Implementation Guide to use the Coding-uv-ips data type profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:complex-type"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-Coding-ips.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/Coding-ips"
      },
      "name" : "Coding with translations",
      "description" : "This profile extends the capabilities of the coding data type to support multi-language designations (display).\nIt relies on the Translation extension.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-NgPharmacyOrganization-001.html"
      }],
      "reference" : {
        "reference" : "Organization/NgPharmacyOrganization-001"
      },
      "name" : "Community Pharmacy Organization Example",
      "description" : "An example registered community pharmacy providing dispensing\nservices in Akure, Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-pharmacy-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservation-001.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservation-001"
      },
      "name" : "Composite Client Registration Observation Example",
      "description" : "An example registration observation recording age in years and current pregnancy status.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Consent"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Consent-NgConsent-001.html"
      }],
      "reference" : {
        "reference" : "Consent/NgConsent-001"
      },
      "name" : "Consent for Care and Billing (Patient-Privacy)",
      "description" : "Patient permits use/disclosure for treatment and payment for one year; captured and held by the provider organization.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-consent"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-Consent-001.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-Consent-001"
      },
      "name" : "Consent Patient (Minimal)",
      "description" : "Nigeria 2025 Connectathon Consent Patient Profile",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Coverage"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Coverage-Coverage-Chika-TruthHMO.html"
      }],
      "reference" : {
        "reference" : "Coverage/Coverage-Chika-TruthHMO"
      },
      "name" : "Coverage - Chika",
      "description" : "Chika's Truth HMO Policy",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-coverage"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-diagnostic-report.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-diagnostic-report"
      },
      "name" : "DiagnosticReport (IPS)",
      "description" : "This profile constrains the DiagnosticReport resource to represent diagnostic test and procedure reports in a patient summary.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-diagnostics-report-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-diagnostics-report-status-vs"
      },
      "name" : "Diagnostics Report Status Codes - IPS",
      "description" : "IPS Diagnostic Report status codes allowable for diagnostics reports.  This value set includes all status codes except \\\"entered-in-error\\\" from http://hl7.org/fhir/diagnostic-report-status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CoverageEligibilityRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CoverageEligibilityRequest-NgCoverageEligibilityRequest-ChikaEmergency.html"
      }],
      "reference" : {
        "reference" : "CoverageEligibilityRequest/NgCoverageEligibilityRequest-ChikaEmergency"
      },
      "name" : "Eligibility Request - Chika Emergency Ankle Injury",
      "description" : "Sister Blessing scans Chika's HMO card at 11:47 PM to verify his coverage \nbefore emergency treatment for ankle injury. The system checks active policy \nand outpatient benefits in 3 seconds.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-coverage-eligibility-request"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-eligibility-request-id-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-eligibility-request-id-cs"
      },
      "name" : "Eligibility Request ID CodeSystem",
      "description" : "Local codes to identify the type used for an Eligibility Request identifier.\nIntended for use in CoverageEligibilityRequest.identifier.type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CoverageEligibilityResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CoverageEligibilityResponse-NgCoverageEligibilityResponse-ChikaEmergency.html"
      }],
      "reference" : {
        "reference" : "CoverageEligibilityResponse/NgCoverageEligibilityResponse-ChikaEmergency"
      },
      "name" : "Eligibility Response - Chika Coverage Confirmed",
      "description" : "Truth HMO's instant response (3 seconds) to Sister Blessing's eligibility check.\nScreen lights up green: -Active policy. Outpatient benefits in force. Copay: ₦2,500-\nPatient cleared for emergency treatment.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-coverage-eligibility-response"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CoverageEligibilityResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CoverageEligibilityResponse-NgCoverageEligibilityResponse-ChikaXrayApproved.html"
      }],
      "reference" : {
        "reference" : "CoverageEligibilityResponse/NgCoverageEligibilityResponse-ChikaXrayApproved"
      },
      "name" : "Eligibility Response - X-ray Pre-Auth Approved",
      "description" : "Truth HMO's approval response to Dr. Adeyemi's pre-authorization request.\n-Pre-authorization APPROVED. Approved amount: ₦15,000. Patient copay: ₦1,500. \nAuthorization code: PA-2025-8847. Valid until: 10-Nov-2025.-\nApproval arrives while Chika is being wheeled to radiology.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-coverage-eligibility-response"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-encounter-type-for-entry-from-outside-facility-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-encounter-type-for-entry-from-outside-facility-cs"
      },
      "name" : "Encounter Type Code For Entry From Outside Facility",
      "description" : "Code used for indicating that an encounter was captured to represent an entry point from outside the facility.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-enhanced-adherence-counselling-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-enhanced-adherence-counselling-status-cs"
      },
      "name" : "Enhanced Adherence Counselling",
      "description" : "Code used for indicating a proprietary enhanced adherence counselling",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-NgOrganization-001.html"
      }],
      "reference" : {
        "reference" : "Organization/NgOrganization-001"
      },
      "name" : "Example Asokoro District Hospital",
      "description" : "Public secondary hospital in FCT (AMAC).",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-NgLocation-001.html"
      }],
      "reference" : {
        "reference" : "Location/NgLocation-001"
      },
      "name" : "Example Asokoro OPD",
      "description" : "Outpatient department at Asokoro District Hospital.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-NgLocation-004.html"
      }],
      "reference" : {
        "reference" : "Location/NgLocation-004"
      },
      "name" : "Example Gurdi Outreach Site",
      "description" : "Periodic immunization outreach post in Abaji Area Council, FCT.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-NgLocation-003.html"
      }],
      "reference" : {
        "reference" : "Location/NgLocation-003"
      },
      "name" : "Example Gwagwalada Immunization Room",
      "description" : "RI room at Gwagwalada Model PHC.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-NgOrganization-003.html"
      }],
      "reference" : {
        "reference" : "Organization/NgOrganization-003"
      },
      "name" : "Example Gwagwalada Model PHC",
      "description" : "Public PHC facility in FCT Gwagwalada Area Council.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-NgOrganization-002.html"
      }],
      "reference" : {
        "reference" : "Organization/NgOrganization-002"
      },
      "name" : "Example Kano Central Hospital Pharmacy",
      "description" : "Pharmacy department serving outpatient dispensing; Kano Municipal.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-NgLocation-002.html"
      }],
      "reference" : {
        "reference" : "Location/NgLocation-002"
      },
      "name" : "Example Kano Central Pharmacy Counter",
      "description" : "Dispensing counter at Kano Central Hospital Pharmacy.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-location"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CarePlan"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CarePlan-NgCarePlan-001.html"
      }],
      "reference" : {
        "reference" : "CarePlan/NgCarePlan-001"
      },
      "name" : "Example NG CarePlan",
      "description" : "Minimal example of a CarePlan using NgCarePlan.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-care-plan"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Claim"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Claim-NgClaim-001.html"
      }],
      "reference" : {
        "reference" : "Claim/NgClaim-001"
      },
      "name" : "Example NG Claim (ePharmacy)",
      "description" : "Pharmacy claim submitted by Kano Central Hospital Pharmacy for NgPatient-002.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-claim"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ClaimResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ClaimResponse-NgClaimResponse-001.html"
      }],
      "reference" : {
        "reference" : "ClaimResponse/NgClaimResponse-001"
      },
      "name" : "Example Ng ClaimResponse (Approved)",
      "description" : "Full approval of pharmacy claim for NgPatient-002.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-claim-response"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ClaimResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ClaimResponse-NgClaimResponse-002.html"
      }],
      "reference" : {
        "reference" : "ClaimResponse/NgClaimResponse-002"
      },
      "name" : "Example NG ClaimResponse (Partial with Copay)",
      "description" : "Partial approval; copay applied per plan rules.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-claim-response"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-NgCondition-001.html"
      }],
      "reference" : {
        "reference" : "Condition/NgCondition-001"
      },
      "name" : "Example NG Condition",
      "description" : "Essential hypertension on problem list.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-condition"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Coverage"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Coverage-NgCoverage-002.html"
      }],
      "reference" : {
        "reference" : "Coverage/NgCoverage-002"
      },
      "name" : "Example Ng Coverage (NHIA Dependent Coverage)",
      "description" : "Active NHIA dependent coverage for NgPatient-003; subscriber is NgPatient-002.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-coverage"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Coverage"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Coverage-NgCoverage-001.html"
      }],
      "reference" : {
        "reference" : "Coverage/NgCoverage-001"
      },
      "name" : "Example Ng Coverage (NHIA Self Coverage)",
      "description" : "Active NHIA coverage for NgPatient-002.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-coverage"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Device"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Device-NgDevice-001.html"
      }],
      "reference" : {
        "reference" : "Device/NgDevice-001"
      },
      "name" : "Example NG Device",
      "description" : "An example Device.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-device"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "DeviceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "DeviceRequest-NgDeviceRequest-001.html"
      }],
      "reference" : {
        "reference" : "DeviceRequest/NgDeviceRequest-001"
      },
      "name" : "Example NG DeviceRequest",
      "description" : "A minimal DeviceRequest for a pulse oximeter for home monitoring.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-device-request"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-NgEncounter-002.html"
      }],
      "reference" : {
        "reference" : "Encounter/NgEncounter-002"
      },
      "name" : "Example Ng Encounter (ePharmacy Dispense)",
      "description" : "Outpatient pharmacy encounter at Kano Central Hospital Pharmacy.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-NgEncounter-003.html"
      }],
      "reference" : {
        "reference" : "Encounter/NgEncounter-003"
      },
      "name" : "Example Ng Encounter (Immunization Visit)",
      "description" : "RI session at Gwagwalada Model PHC.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-NgEncounter-001.html"
      }],
      "reference" : {
        "reference" : "Encounter/NgEncounter-001"
      },
      "name" : "Example Ng Encounter (MNCH ANC)",
      "description" : "Antenatal care visit at Asokoro District Hospital.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-encounter"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ExplanationOfBenefit"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ExplanationOfBenefit-NgExplanationOfBenefit-001.html"
      }],
      "reference" : {
        "reference" : "ExplanationOfBenefit/NgExplanationOfBenefit-001"
      },
      "name" : "Example Ng EOB (Approved)",
      "description" : "EOB for fully approved pharmacy claim.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-explanation-of-benefit"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ExplanationOfBenefit"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ExplanationOfBenefit-NgExplanationOfBenefit-002.html"
      }],
      "reference" : {
        "reference" : "ExplanationOfBenefit/NgExplanationOfBenefit-002"
      },
      "name" : "Example Ng EOB (Partial with Copay)",
      "description" : "EOB documenting partial approval and member copay.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-explanation-of-benefit"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Goal"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Goal-NgGoal-001.html"
      }],
      "reference" : {
        "reference" : "Goal/NgGoal-001"
      },
      "name" : "Example NG Goal",
      "description" : "Patient goal to control systolic BP within 6 weeks.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-goal"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "HealthcareService"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "HealthcareService-NgHealthcareService-001.html"
      }],
      "reference" : {
        "reference" : "HealthcareService/NgHealthcareService-001"
      },
      "name" : "Example NG HealthcareService",
      "description" : "Minimal healthcare service (ANC clinic).",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-healthcare-service"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Immunization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Immunization-NgImmunization-001.html"
      }],
      "reference" : {
        "reference" : "Immunization/NgImmunization-001"
      },
      "name" : "Example Ng Immunization (Pentavalent 1)",
      "description" : "Pentavalent 1 administered to NgPatient-003 at Gwagwalada PHC.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Immunization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Immunization-NgImmunization-002.html"
      }],
      "reference" : {
        "reference" : "Immunization/NgImmunization-002"
      },
      "name" : "Example Ng Immunization (Rotavirus 1)",
      "description" : "Rotavirus 1 administered orally to NgPatient-003.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Immunization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Immunization-NgImmunization-003.html"
      }],
      "reference" : {
        "reference" : "Immunization/NgImmunization-003"
      },
      "name" : "Example Ng Immunization (Tetanus Diphtheria)",
      "description" : "Td dose administered to NgPatient-001 at Asokoro District Hospital.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Medication"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Medication-NgMedication-001.html"
      }],
      "reference" : {
        "reference" : "Medication/NgMedication-001"
      },
      "name" : "Example Ng Medication (Amoxicillin 500 mg Capsule)",
      "description" : "Amoxicillin hard gelatin capsule, 500 mg.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Medication"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Medication-NgMedication-003.html"
      }],
      "reference" : {
        "reference" : "Medication/NgMedication-003"
      },
      "name" : "Example Ng Medication (Insulin 100 IU/mL Injection)",
      "description" : "Short-acting insulin solution for injection.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Medication"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Medication-NgMedication-002.html"
      }],
      "reference" : {
        "reference" : "Medication/NgMedication-002"
      },
      "name" : "Example Ng Medication (Paracetamol Oral Suspension 250 mg/5 mL)",
      "description" : "Paracetamol (Acetaminophen) oral suspension, pediatric.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationDispense"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationDispense-NgMedicationDispense-001.html"
      }],
      "reference" : {
        "reference" : "MedicationDispense/NgMedicationDispense-001"
      },
      "name" : "Example Ng MedicationDispense (Amoxicillin 500 mg CAPS x30)",
      "description" : "Completed outpatient dispensing.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication-dispense"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationDispense"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationDispense-NgMedicationDispense-003.html"
      }],
      "reference" : {
        "reference" : "MedicationDispense/NgMedicationDispense-003"
      },
      "name" : "Example Ng MedicationDispense (Insulin 100 IU/mL, 10 mL)",
      "description" : "Completed insulin dispensing.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication-dispense"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationDispense"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationDispense-NgMedicationDispense-002.html"
      }],
      "reference" : {
        "reference" : "MedicationDispense/NgMedicationDispense-002"
      },
      "name" : "Example Ng MedicationDispense (Paracetamol 250 mg/5 mL, 100 mL)",
      "description" : "Completed pediatric dispensing.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication-dispense"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-naming-system-example.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-naming-system-example"
      },
      "name" : "Example NG NamingSystem with URI, OID, UUID and legacy identifier",
      "description" : "Illustrative NamingSystem showing all FHIR R4 uniqueId.type codes.\nThe values are examples only and are not assigned Nigerian identifiers.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-002.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-002"
      },
      "name" : "Example Ng Patient (ePharmacy & Claims)",
      "description" : "Adult male on chronic meds; insured with NHIA; Kano Municipal LGA.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-003.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-003"
      },
      "name" : "Example Ng Patient (Immunization)",
      "description" : "Male child presenting for routine vaccination; FCT AMAC.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-001.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-001"
      },
      "name" : "Example Ng Patient (MNCH Referral)",
      "description" : "Adult female referred for ANC; Lagos State, Ikeja LGA.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-NgPractitioner-002.html"
      }],
      "reference" : {
        "reference" : "Practitioner/NgPractitioner-002"
      },
      "name" : "Example Ng Practitioner (ePharmacy & Claims)",
      "description" : "Pharmacist dispensing and submitting claims.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-NgPractitioner-003.html"
      }],
      "reference" : {
        "reference" : "Practitioner/NgPractitioner-003"
      },
      "name" : "Example Ng Practitioner (Medical Devices)",
      "description" : "CHEW operating connected vitals devices.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-NgPractitioner-001.html"
      }],
      "reference" : {
        "reference" : "Practitioner/NgPractitioner-001"
      },
      "name" : "Example Ng Practitioner (MNCH)",
      "description" : "Obstetrician supporting ANC referrals.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-NgPractitionerRole-002.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/NgPractitionerRole-002"
      },
      "name" : "Example Ng PractitionerRole (ePharmacy & Claims)",
      "description" : "Pharmacist dispensing medications and processing claims.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner-role"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-NgPractitionerRole-003.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/NgPractitionerRole-003"
      },
      "name" : "Example Ng PractitionerRole (Medical Devices)",
      "description" : "CHEW operating connected vitals devices.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner-role"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "PractitionerRole"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "PractitionerRole-NgPractitionerRole-001.html"
      }],
      "reference" : {
        "reference" : "PractitionerRole/NgPractitionerRole-001"
      },
      "name" : "Example Ng PractitionerRole (MNCH Referral)",
      "description" : "Obstetrician role for ANC referrals.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner-role"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Procedure"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Procedure-NgProcedure-001.html"
      }],
      "reference" : {
        "reference" : "Procedure/NgProcedure-001"
      },
      "name" : "Example NG Procedure",
      "description" : "Cesarean section for obstructed labor.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-procedure"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RelatedPerson"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RelatedPerson-NgRelatedPerson-001.html"
      }],
      "reference" : {
        "reference" : "RelatedPerson/NgRelatedPerson-001"
      },
      "name" : "Example Ng RelatedPerson (Brother)",
      "description" : "Older brother of NgPatient-003.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-related-person"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RelatedPerson"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RelatedPerson-NgRelatedPerson-003.html"
      }],
      "reference" : {
        "reference" : "RelatedPerson/NgRelatedPerson-003"
      },
      "name" : "Example Ng RelatedPerson (Brother)",
      "description" : "Brother of NgPatient-001.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-related-person"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RelatedPerson"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RelatedPerson-NgRelatedPerson-002.html"
      }],
      "reference" : {
        "reference" : "RelatedPerson/NgRelatedPerson-002"
      },
      "name" : "Example Ng RelatedPerson (Sister)",
      "description" : "Younger sister of NgPatient-003.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-related-person"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "OperationDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "OperationDefinition-generate-certificate.html"
      }],
      "reference" : {
        "reference" : "OperationDefinition/generate-certificate"
      },
      "name" : "Generate Nigeria Core Certificate",
      "description" : "Generates a certificate or certificate document for the Patient on which\nthe operation is invoked.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "OperationDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "OperationDefinition-generate-ng-patient-summary.html"
      }],
      "reference" : {
        "reference" : "OperationDefinition/generate-ng-patient-summary"
      },
      "name" : "Generate Nigeria Core Patient Summary",
      "description" : "Generates a Nigeria Core patient summary for the Patient on which the\noperation is invoked.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-final-outcome-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-final-outcome-cs"
      },
      "name" : "HIV - Final Outcome CodeSystem",
      "description" : "Final Outcome",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-reason-not-started-art-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-reason-not-started-art-cs"
      },
      "name" : "HIV - Reason Not Started ART CodeSystem",
      "description" : "Reason Not Started ART",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-absent-unknown-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-absent-unknown-cs"
      },
      "name" : "HIV Absent or Unknown CodeSystem",
      "description" : "Codes used for indicating when a value is absent or unknown.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-arv-treatment-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-arv-treatment-cs"
      },
      "name" : "HIV ARV Drugs CodeSystem",
      "description" : "A list of codes describing the ARV Drugs.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-dsd-assessment-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-dsd-assessment-cs"
      },
      "name" : "HIV Differentiated Service Delivery",
      "description" : "Code used for indicating a DSD assessment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-dsd-reason-for-category-change-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-dsd-reason-for-category-change-cs"
      },
      "name" : "HIV DSD - Reason For Category Change CodeSystem",
      "description" : "Code used for indicating the reason for the category change for the DSD assessment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-family-index-case-contacts-questionnaire-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-family-index-case-contacts-questionnaire-cs"
      },
      "name" : "HIV Family Index Case Contacts Questionnaire",
      "description" : "Proprietary Codes used in the Family Index Case Contacts Questionnaire.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-partner-and-fbict-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-partner-and-fbict-cs"
      },
      "name" : "HIV Partner and FBICT",
      "description" : "Codes used for indicating the patient's status for partner and Family-based Index Case Testing (FBICT).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-period-of-hiv-exposure-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-period-of-hiv-exposure-cs"
      },
      "name" : "HIV Period of HIV Exposure",
      "description" : "Codes used for indicating the period when last the individual was exposed to HIV.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-encounter-service-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-encounter-service-type-cs"
      },
      "name" : "HIV Proprietary Service Type",
      "description" : "Codes used for indicating a proprietary encounter service type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-service-provider-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-service-provider-cs"
      },
      "name" : "HIV Service Providers CodeSystem",
      "description" : "Code used for representing the classification of organizations providing health services.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-care-plan-category-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-care-plan-category-cs"
      },
      "name" : "HIV-Care Plan Categories CodeSystem",
      "description" : "A list of codes describing Care Plan categories.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-final-outcome-value-set.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-final-outcome-value-set"
      },
      "name" : "HIV-Final Outcome ValueSet",
      "description" : "Final Outcome",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "AllergyIntolerance"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "AllergyIntolerance-NgAllergyIntoleranceImmunizationOndoExample.html"
      }],
      "reference" : {
        "reference" : "AllergyIntolerance/NgAllergyIntoleranceImmunizationOndoExample"
      },
      "name" : "Immunization Allergy Example - Ondo",
      "description" : "An example allergy record for an immunization client in Ondo State\nwith a confirmed allergy to neomycin.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-allergy-intolerance"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ImmunizationRecommendation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ImmunizationRecommendation-NgImmunizationRecommendation-001.html"
      }],
      "reference" : {
        "reference" : "ImmunizationRecommendation/NgImmunizationRecommendation-001"
      },
      "name" : "Immunization Recommendation – Measles (due)",
      "description" : "Recommends Measles dose for a child; due now.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-immunization-recommendation"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationResultsLaboratoryPathologyExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationResultsLaboratoryPathologyExample"
      },
      "name" : "Laboratory Result Observation Example",
      "description" : "An example final haemoglobin result reported in grams per decilitre.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-results-laboratory-pathology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Communication"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Communication-NgCommunication-MNCH-001.html"
      }],
      "reference" : {
        "reference" : "Communication/NgCommunication-MNCH-001"
      },
      "name" : "MNCH Referral Update Message",
      "description" : "Referring midwife notifies receiving facility about patient en route.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-communication"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-administrative-ward.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-administrative-ward"
      },
      "name" : "NG Administrative Wards",
      "description" : "Captures the administrative ward within a geographic address",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-wards-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-wards-cs"
      },
      "name" : "NG Administrative Wards CS",
      "description" : "This CodeSystem defines ward codes and names mapped to their respective Local Government Areas (LGAs) in Nigeria.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-clinical-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-clinical-status-cs"
      },
      "name" : "NG Adverse Event CS",
      "description" : "A classification system that represents the current clinical status of an individual who experienced an Adverse Event Following Immunization (AEFI), based on medical observation, investigation, or follow-up assessment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-age-component-codes-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/age-component-codes-cs"
      },
      "name" : "NG Age Component Codes",
      "description" : "Local CodeSystem for age components: units, comparison operators, and common MNCH/EPI age bands for use in measures, decision logic, and stratification.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-alcohol-use.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-alcohol-use"
      },
      "name" : "NG Alcohol Use Observation",
      "description" : "A Nigeria Core Observation representing the average number of alcoholic drinks consumed per day.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-flag.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-flag"
      },
      "name" : "NG Alert Flag",
      "description" : "Flag profile for prominent clinical, public-health,\nsafety, or administrative alerts that require display, review,\nacknowledgement, or action.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-allergy-intolerance.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-allergy-intolerance"
      },
      "name" : "NG Allergy Intolerance",
      "description" : "Nigeria Core profile for recording a patient's allergy or intolerance and the associated risk of an adverse reaction.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-appointment.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-appointment"
      },
      "name" : "NG Appointment",
      "description" : "Appointment profile for Nigeria Core (e.g., immunization, ePharmacy counseling, referrals).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgCoreServerRequirements.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgCoreServerRequirements"
      },
      "name" : "NG Authoritative Server Requirements",
      "description" : "Authoritative computable FHIR R4 server requirements for Nigeria Core. This\nCapabilityStatement defines the national baseline for resource support, Nigeria\nCore profiles, RESTful interactions, search capability, operations, reference\nhandling, successful outcomes, security expectations, and OperationOutcome\nfailure behaviour.\n\nFacility-, program-, registry-, terminology-, regulator-, Shared Health Record-,\nand sandbox-specific CapabilityStatements may narrow or extend this national\nbaseline for their declared scope.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-bc-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-bc-naming-system"
      },
      "name" : "NG Birth Certificate NamingSystem",
      "description" : "Candidate NamingSystem definition for the National Birth Certificate namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-bundle-identifier-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-bundle-identifier-vs"
      },
      "name" : "NG Bundle Identifier Codes",
      "description" : "ValueSet including all local bundle identifier codes for use cases.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-bundle-identifier-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-bundle-identifier-cs"
      },
      "name" : "NG Bundle Identifier Codes",
      "description" : "Local CodeSystem defining standard bundle identifiers.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-care-plan.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-care-plan"
      },
      "name" : "NG CarePlan",
      "description" : "A simple CarePlan profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-careplan-activity-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-careplan-activity-cs"
      },
      "name" : "NG CarePlan Activity Codes",
      "description" : "Activities for CarePlan.activity.detail.code.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-careplan-activity-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-careplan-activity-vs"
      },
      "name" : "NG CarePlan Activity VS",
      "description" : "ValueSet for CarePlan.activity.detail.code (demo).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-careplan-category-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-careplan-category-cs"
      },
      "name" : "NG CarePlan Category Codes",
      "description" : "Categories for CarePlan.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-careplan-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-careplan-category-vs"
      },
      "name" : "NG CarePlan Category VS",
      "description" : "ValueSet for CarePlan.category (demo).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-claim.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-claim"
      },
      "name" : "NG Claim",
      "description" : "A profile representing submitted claims from providers to payers.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-coverage.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-coverage"
      },
      "name" : "NG Claim Coverage",
      "description" : "A profile capturing a patient's insurance coverage details.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-coverage-eligibility-request.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-coverage-eligibility-request"
      },
      "name" : "NG Claim Coverage Eligibility Request",
      "description" : "A profile verifying a patient's active insurance coverage and covered services..",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-coverage-eligibility-response.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-coverage-eligibility-response"
      },
      "name" : "NG Claim Coverage Eligibility Response",
      "description" : "Profile defining the response from an HMO to an eligibilty request",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-claim-product-or-service-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-claim-product-or-service-cs"
      },
      "name" : "NG Claim Product/Service Codes",
      "description" : "Nigeria-specific productOrService codes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-claim-response.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-claim-response"
      },
      "name" : "NG ClaimResponse",
      "description" : "A profile representing responses from insurers regarding submitted claims.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-status-cs"
      },
      "name" : "NG Client HIV status CS",
      "description" : "This CodeSystem IMMZ.C.DE31 defines list of options for HIV status of a Client",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-client-identifier-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-client-identifier-vs"
      },
      "name" : "NG Client Identifier VS",
      "description" : "This ValueSet defines list of options for uniquely Identifting a Client",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-pregnancy-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-pregnancy-status-cs"
      },
      "name" : "NG Client Pregnancy Status CS",
      "description" : "This CodeSystem defines list of options for Pregnancy status of a Client",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-imm-clinical-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-imm-clinical-status-vs"
      },
      "name" : "NG Clinical Status VS",
      "description" : "The outcome of the reaction",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-communication.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-communication"
      },
      "name" : "NG Communication",
      "description" : "Communication artifact for clinical messaging.\nOptimized to minimize QA noise while keeping key elements Must Support.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation"
      },
      "name" : "NG Composite Observation",
      "description" : "A composite Nigeria Core Observation used during client registration to record selected age, pregnancy, HIV-status, and birth-weight observations as components.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-condition.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-condition"
      },
      "name" : "NG Condition",
      "description" : "Condition profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActorDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActorDefinition-NgCoreConformanceSandboxService.html"
      }],
      "reference" : {
        "reference" : "ActorDefinition/NgCoreConformanceSandboxService"
      },
      "name" : "NG Conformance and Sandbox Service",
      "description" : "A service supporting Nigeria Core implementation testing, validation, and conformance assessment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-consent.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-consent"
      },
      "name" : "NG Consent",
      "description" : "Minimal consent profile for Nigerian implementations (e.g., NDPR / NIS ISO/TR 17975 use). Keeps constraints light to reduce QA noise.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-current-smoking-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-current-smoking-status-vs"
      },
      "name" : "NG Current Smoking Status",
      "description" : "ValueSet for smoking status.  This value set includes a set of specific SNOMED CT codes (no subtypes included) that may be used to represent smoking status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-device.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-device"
      },
      "name" : "NG Device",
      "description" : "Device profile for Nigeria Core (medical devices communications).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-device-metric-category-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-device-metric-category-cs"
      },
      "name" : "NG DeviceMetric Category Codes",
      "description" : "Local mirror of DeviceMetric.category. Consider using 'http://terminology.hl7.org/CodeSystem/metric-category' in production.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-device-request.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-device-request"
      },
      "name" : "NG DeviceRequest",
      "description" : "Minimal DeviceRequest profile for the Nigeria Core.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-device-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-device-type-cs"
      },
      "name" : "NG DeviceType Codes",
      "description" : "Local mirror of Device Type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-documents.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-documents"
      },
      "name" : "NG Document Reference",
      "description" : "Profile for indexing and exchanging\nclinical, administrative, and public-health documents \nassociated with a patient.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-drtb-patient-discharge-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-drtb-patient-discharge-questionnaire"
      },
      "name" : "NG DR-TB Patient Discharge Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/DR-TB 06 DR-TB In-Patient Discharge Form.\nIt captures treatment-centre information, patient demographics and contact\ninformation, admission and discharge information, DR-TB registration and\ntreatment initiation, comorbidities, treatment received during admission,\nadverse reactions, the regimen to be continued following discharge,\nmedication supply at discharge, receiving facility and programme contacts,\nand responsible treatment-centre clinical personnel.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgDRTBPatientDischargeQuestionnaireResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgDRTBPatientDischargeQuestionnaireResponseExample"
      },
      "name" : "NG DR-TB Patient Discharge QuestionnaireResponse Example",
      "description" : "Fictional DR-TB inpatient discharge response including adverse-reaction history and continuation regimen.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgDRTBTreatmentRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgDRTBTreatmentRegister"
      },
      "name" : "NG DR-TB Treatment Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme DR-TB Treatment Register. One model instance represents a DR-TB\ntreatment register and contains repeatable patient entries covering\nregistration, treatment initiation, diagnosis and baseline investigations,\nlongitudinal bacteriological follow-up, TB/HIV activities and treatment\noutcomes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-device-identifier-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-device-identifier-cs"
      },
      "name" : "NG Electromechanical Medical Device Identifier CS",
      "description" : "Simplified CodeSystem of 50 placeholder identifiers for electromechanical medical devices (vital signs, analyzers, imaging/DICOM, bedside, handheld, IoT).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-device-identifier-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-device-identifier-vs"
      },
      "name" : "NG Electromechanical Medical Device Identifier VS",
      "description" : "ValueSet selecting the 50 hypothetical electromechanical medical device identifiers (leaf concepts only) from NgDeviceIdentifierCS. Excludes category/group nodes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-encounter.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-encounter"
      },
      "name" : "NG Encounter",
      "description" : "A profile for encounters in the Nigerian used to health visits and related healthcare interactions.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-explanation-of-benefit.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-explanation-of-benefit"
      },
      "name" : "NG ExplanationOfBenefit",
      "description" : "A profile detailing adjudicated claim results.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-facility-identifier-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-facility-identifier-cs"
      },
      "name" : "NG Facility Identifier CS",
      "description" : "This CodeSystem IMMZ.A.DE1 defines placeholder codes to manage Facility identifiers in Nigeria.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-facility-identifier-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-facility-identifier-vs"
      },
      "name" : "NG Facility Identifier VS",
      "description" : "Placeholder for list of identifiers that will be used for testing only",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-facility-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-facility-type-cs"
      },
      "name" : "NG Facility Type CS",
      "description" : "A standardized classification system used to describe the type or level of health facility within a healthcare delivery system, based on the scope of services provided, staffing, infrastructure, and administrative role.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-gender-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-gender-vs"
      },
      "name" : "NG Gender or Sex VS",
      "description" : "A subset of the administrative gender codes including only 'male' and 'female'",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgGeneralHospitalSandboxCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgGeneralHospitalSandboxCapability"
      },
      "name" : "NG General Hospital Conformance and Sandbox Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Conformance and Sandbox Service role in General Hospital facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgGeneralHospitalRegistryCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgGeneralHospitalRegistryCapability"
      },
      "name" : "NG General Hospital Registry Service Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Registry Service role in General Hospital facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgGeneralHospitalRequestorCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgGeneralHospitalRequestorCapability"
      },
      "name" : "NG General Hospital Requestor Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Requestor role in General Hospital facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgGeneralHospitalResponderCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgGeneralHospitalResponderCapability"
      },
      "name" : "NG General Hospital Responder Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Responder role in General Hospital facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgGeneralHospitalTerminologyCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgGeneralHospitalTerminologyCapability"
      },
      "name" : "NG General Hospital Terminology Service Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Terminology Service role in General Hospital facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-goal.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-goal"
      },
      "name" : "NG Goal",
      "description" : "Goal profile for the Nigeria Core.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-sibling-health-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-sibling-health-status-cs"
      },
      "name" : "NG Health Status CS",
      "description" : "This CodeSystem IMMZ.C.DE30 defines the health of the client's sibling",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-healthcare-service.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-healthcare-service"
      },
      "name" : "NG HealthcareService",
      "description" : "HealthcareService profile for the Nigeria Core (service directory/referrals).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-facility-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-facility-type-vs"
      },
      "name" : "NG HealthFacility Type VS",
      "description" : "Classification of Nigerian health facilities",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-arv-treatment-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-arv-treatment-vs"
      },
      "name" : "NG HIV - ARV Drugs",
      "description" : "A list of codes describing the ARV Drugs.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-adult-art-medication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-adult-art-medication-vs"
      },
      "name" : "NG HIV Adult ART Medications",
      "description" : "Adult ART medicine products and strengths listed on the Nigeria Combined Pharmacy Order Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-age-group-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-age-group-vs"
      },
      "name" : "NG HIV ART Monthly Age Groups",
      "description" : "Age groups used for ART1-ART4.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-ahd-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-ahd-category-vs"
      },
      "name" : "NG HIV ART Monthly AHD Categories",
      "description" : "AHD program categories used as subsets of ART19 and ART20.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-cervical-age-group-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-cervical-age-group-vs"
      },
      "name" : "NG HIV ART Monthly Cervical Screening Age Groups",
      "description" : "Age groups used for cervical screening and treatment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-cervical-screening-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-cervical-screening-result-vs"
      },
      "name" : "NG HIV ART Monthly Cervical Screening Results",
      "description" : "Cervical screening result categories used under ART23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-cervical-screening-timing-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-cervical-screening-timing-vs"
      },
      "name" : "NG HIV ART Monthly Cervical Screening Timing",
      "description" : "Timing categories used under ART23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-cervical-treatment-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-cervical-treatment-type-vs"
      },
      "name" : "NG HIV ART Monthly Cervical Treatment Types",
      "description" : "Treatment categories used under ART24.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-crag-age-group-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-crag-age-group-vs"
      },
      "name" : "NG HIV ART Monthly CrAg Age Groups",
      "description" : "Age groups printed for the serum CrAg section.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-cm-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-cm-result-vs"
      },
      "name" : "NG HIV ART Monthly Cryptococcal Meningitis Results",
      "description" : "Lumbar-puncture screening result categories used under ART21.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-interruption-outcome-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-interruption-outcome-vs"
      },
      "name" : "NG HIV ART Monthly Interruption Outcomes",
      "description" : "Tracking outcomes used to disaggregate ART5.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-mmd-duration-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-mmd-duration-vs"
      },
      "name" : "NG HIV ART Monthly MMD Duration",
      "description" : "Multi-month dispensing duration bands.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-crag-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-crag-result-vs"
      },
      "name" : "NG HIV ART Monthly Serum CrAg Results",
      "description" : "Serum CrAg result categories used under ART20.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-monthly-summary-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-monthly-summary-cs"
      },
      "name" : "NG HIV ART Monthly Summary Codes",
      "description" : "Indicator, stratifier-dimension and local disaggregation codes for the Nigeria ART Monthly Summary Form revised November 2025.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-indicator-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-indicator-vs"
      },
      "name" : "NG HIV ART Monthly Summary Indicators",
      "description" : "The 24 ART monthly summary indicators.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-monthly-tb-ahd-age-group-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-monthly-tb-ahd-age-group-vs"
      },
      "name" : "NG HIV ART Monthly TB and AHD Age Groups",
      "description" : "Age groups used in the HIV/TB and general AHD sections.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-cervical-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-cervical-status-vs"
      },
      "name" : "NG HIV ART Register Cervical Cancer Screening Status",
      "description" : "Cervical-cancer screening workflow statuses permitted in column A27 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-cervical-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-cervical-status-cs"
      },
      "name" : "NG HIV ART Register Cervical Cancer Screening Status Codes",
      "description" : "Combined cervical-cancer screening workflow statuses printed in column A27 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-cryptococcal-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-cryptococcal-status-vs"
      },
      "name" : "NG HIV ART Register Cryptococcal Status",
      "description" : "Cryptococcal statuses permitted in column A25 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-cryptococcal-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-cryptococcal-status-cs"
      },
      "name" : "NG HIV ART Register Cryptococcal Status Codes",
      "description" : "Cryptococcal screening and treatment-state codes printed in column A25 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-dsd-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-dsd-status-vs"
      },
      "name" : "NG HIV ART Register DSD Status",
      "description" : "Differentiated-service-delivery statuses permitted in column A33 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-dsd-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-dsd-status-cs"
      },
      "name" : "NG HIV ART Register DSD Status Codes",
      "description" : "Facility- and community-based differentiated-service-delivery model codes printed in column A33 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-hepatitis-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-hepatitis-status-cs"
      },
      "name" : "NG HIV ART Register Hepatitis Screening Codes",
      "description" : "Hepatitis screening and treatment codes printed in column A28 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-hepatitis-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-hepatitis-status-vs"
      },
      "name" : "NG HIV ART Register Hepatitis Screening Status",
      "description" : "Hepatitis screening and treatment statuses permitted in column A28 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-regimen-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-regimen-cs"
      },
      "name" : "NG HIV ART Register Regimen Codes",
      "description" : "Adult and paediatric first-, second- and third-line ART regimen codes printed on the November 2025 National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-regimen-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-regimen-vs"
      },
      "name" : "NG HIV ART Register Regimens",
      "description" : "ART regimen codes permitted in columns A30 and A32 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-outcome-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-outcome-vs"
      },
      "name" : "NG HIV ART Register Six-Month Outcomes",
      "description" : "Subset of the existing HIV ART follow-up statuses used in column A35 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-tb-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-tb-status-vs"
      },
      "name" : "NG HIV ART Register TB Status",
      "description" : "TB statuses permitted in column A20 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-tb-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-tb-status-cs"
      },
      "name" : "NG HIV ART Register TB Status Codes",
      "description" : "Combined TB screening, diagnostic and treatment status codes printed on column A20 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-register-tpt-outcome-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-register-tpt-outcome-vs"
      },
      "name" : "NG HIV ART Register TPT Outcome",
      "description" : "TB preventive-therapy outcomes permitted in column A22 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-register-tpt-outcome-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-register-tpt-outcome-cs"
      },
      "name" : "NG HIV ART Register TPT Outcome Codes",
      "description" : "TB preventive-therapy outcome codes printed in column A22 of the National ART Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-stop-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-stop-reason-vs"
      },
      "name" : "NG HIV ART Stop Reason",
      "description" : "Reasons for stopping or interrupting ART used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-care-art-codes-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-care-art-codes-cs"
      },
      "name" : "NG HIV Care and ART Codes",
      "description" : "Local codes transcribed from the Nigeria HIV Care/ART Card for coded answers\nused by the HIV care and ART Questionnaire.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-hiv-care-art-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-hiv-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-hiv-care-art-questionnaire"
      },
      "name" : "NG HIV Care and ART Questionnaire",
      "description" : "Computable Questionnaire representing the initial HIV care and ART card,\nincluding initial visit, ART commencement, regimen changes, interruptions,\nadherence preparation, initial clinical evaluation, and care and support services.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivCareArtQuestionnaireResponseInitialArt.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivCareArtQuestionnaireResponseInitialArt"
      },
      "name" : "NG HIV Care and ART QuestionnaireResponse - Initial ART",
      "description" : "Completed synthetic response covering enrolment, ART commencement, adherence preparation, clinical evaluation and care/support services.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivCareArtQuestionnaireResponseInterruptionRestart.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivCareArtQuestionnaireResponseInterruptionRestart"
      },
      "name" : "NG HIV Care and ART QuestionnaireResponse - Interruption and Restart",
      "description" : "Completed synthetic response demonstrating repeated ART interruption, adherence-preparation and care/support service groups.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivCareArtQuestionnaireResponseRegimenChange.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivCareArtQuestionnaireResponseRegimenChange"
      },
      "name" : "NG HIV Care and ART QuestionnaireResponse - Regimen Change",
      "description" : "Completed synthetic response covering regimen substitution, drug-resistance testing and switch to second-line ART.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-hiv-transfer-form-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-hiv-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-hiv-transfer-form-questionnaire"
      },
      "name" : "NG HIV Care and Treatment Transfer Form Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria HIV Care and Treatment\nTransfer Form used when a client is transferred, rather than referred,\nfrom one HIV treatment site to another treatment site.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-transfer-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-transfer-reason-vs"
      },
      "name" : "NG HIV Care and Treatment Transfer Reasons",
      "description" : "Reasons for transfer printed on the Nigeria HIV Care and Treatment Transfer Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-transfer-reason-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-transfer-reason-cs"
      },
      "name" : "NG HIV Care and Treatment Transfer Reasons",
      "description" : "Reasons for transferring a client between HIV treatment sites, transcribed from the November 2025 HIV Care and Treatment Transfer Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-care-entry-point-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-care-entry-point-vs"
      },
      "name" : "NG HIV Care Entry Point",
      "description" : "Care-entry-point codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-cause-of-death-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-cause-of-death-vs"
      },
      "name" : "NG HIV Cause of Death",
      "description" : "Cause-of-death categories used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-cd4-reference-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-cd4-reference-vs"
      },
      "name" : "NG HIV CD4 Reference",
      "description" : "CD4 threshold categories used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-hiv-pharmacy-order-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-hiv-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-hiv-pharmacy-order-questionnaire"
      },
      "name" : "NG HIV Combined Pharmacy Order Form Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria Combined Pharmacy Order\nForm for adult and paediatric ART, OI prophylaxis or treatment, TB preventive\ntherapy, PrEP and other prescribed medicines. It also captures dispensing,\ncounselling, medicine pickup and pharmacist medication-error feedback.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-drug-resistance-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-drug-resistance-result-vs"
      },
      "name" : "NG HIV Drug Resistance Result",
      "description" : "Drug-resistance result codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-eac-adherence-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-eac-adherence-vs"
      },
      "name" : "NG HIV EAC Adherence",
      "description" : "Adherence ratings recorded during an Enhanced Adherence Counselling session.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-eac-barriers-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-eac-barriers-vs"
      },
      "name" : "NG HIV EAC Adherence Barriers",
      "description" : "Barriers to ART adherence recorded during Enhanced Adherence Counselling.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-eac-given-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-eac-given-vs"
      },
      "name" : "NG HIV EAC Given",
      "description" : "Codes used for representing the EAC given.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-eac-given-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-eac-given-cs"
      },
      "name" : "NG HIV EAC Given",
      "description" : "Codes used for representing the Enhanced Adherence Councilling (EAC) given.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-eac-intervention-services-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-eac-intervention-services-vs"
      },
      "name" : "NG HIV EAC Intervention Services",
      "description" : "Services delivered to address barriers identified during Enhanced Adherence Counselling.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-eac-intervention-tools-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-eac-intervention-tools-vs"
      },
      "name" : "NG HIV EAC Intervention Tools",
      "description" : "Tools used to support ART adherence during Enhanced Adherence Counselling.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-eac-register-virologic-failure-cause-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-eac-register-virologic-failure-cause-vs"
      },
      "name" : "NG HIV EAC Register Suspected Causes of Virologic Failure",
      "description" : "Suspected virologic-failure causes permitted in column A19 of the EAC Monitoring Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-eac-register-virologic-failure-cause-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-eac-register-virologic-failure-cause-cs"
      },
      "name" : "NG HIV EAC Register Suspected Causes of Virologic Failure",
      "description" : "Codes printed in the Enhanced Adherence Counselling Monitoring Register for\nrecording the suspected cause or causes of virologic failure after EAC.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-educational-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-educational-status-vs"
      },
      "name" : "NG HIV Educational Status",
      "description" : "Educational-status codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-eac-form-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-eac-form-cs"
      },
      "name" : "NG HIV Enhanced Adherence Counselling Form Codes",
      "description" : "Local coded answers transcribed from the Nigeria Enhanced Adherence\nCounselling Form for adherence assessment, adherence barriers, service\ninterventions and intervention tools.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-hiv-eac-form-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-hiv-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-hiv-eac-form-questionnaire"
      },
      "name" : "NG HIV Enhanced Adherence Counselling Form Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria Enhanced Adherence\nCounselling Form. It captures client information, repeatable EAC sessions,\nidentified adherence barriers, services and tools provided, referrals,\nfollow-up arrangements and the post-EAC repeat viral-load outcome.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgHivEacRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgHivEacRegister"
      },
      "name" : "NG HIV Enhanced Adherence Counselling Monitoring Register",
      "description" : "Logical model for the patient-level Nigeria Enhanced Adherence Counselling\nMonitoring Register. One model instance represents one facility monthly cohort\npage and contains repeatable client entries corresponding to printed columns\nA1 through A24.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivEacFormQuestionnaireResponse.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivEacFormQuestionnaireResponse"
      },
      "name" : "NG HIV Enhanced Adherence Counselling Questionnaire Response Example",
      "description" : "Fictional completed EAC response showing three counselling sessions, improving adherence and a suppressed post-EAC viral-load result.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-art-follow-up-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-art-follow-up-status-cs"
      },
      "name" : "NG HIV Follow Up Status CodeSystem",
      "description" : "A list of codes describing the follow up statuses",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-art-follow-up-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-art-follow-up-status-vs"
      },
      "name" : "NG HIV Follow Up Status ValueSet",
      "description" : "FollowUp Status",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-regimen-line-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-regimen-line-vs"
      },
      "name" : "NG HIV Integrated Laboratory ART Regimen Line",
      "description" : "ART regimen-line options printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-arv-prophylaxis-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-arv-prophylaxis-vs"
      },
      "name" : "NG HIV Integrated Laboratory ARV Prophylaxis",
      "description" : "ARV prophylaxis options printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-cytology-method-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-cytology-method-vs"
      },
      "name" : "NG HIV Integrated Laboratory Cytology Method",
      "description" : "Cervical cytology or screening methods printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-eid-age-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-eid-age-category-vs"
      },
      "name" : "NG HIV Integrated Laboratory EID Age Category",
      "description" : "Infant age categories printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-eid-indication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-eid-indication-vs"
      },
      "name" : "NG HIV Integrated Laboratory EID Indication",
      "description" : "Early-infant-diagnosis indications printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-eid-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-eid-result-vs"
      },
      "name" : "NG HIV Integrated Laboratory EID Result",
      "description" : "Early-infant-diagnosis result options printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-int-lab-form-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-int-lab-form-cs"
      },
      "name" : "NG HIV Integrated Laboratory Form Codes",
      "description" : "Local coded answer concepts transcribed or inferred from the Nigeria HIV\nIntegrated Laboratory Order and Result Form revised November 2025.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgHivIntLabMonitoringRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgHivIntLabMonitoringRegister"
      },
      "name" : "NG HIV Integrated Laboratory Monitoring Register",
      "description" : "Logical model for the Nigeria HIV Integrated Laboratory Monitoring Register.\nOne instance represents one facility monthly register page and contains\nrepeatable patient-level laboratory entries corresponding to printed columns\nA1 through A72.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-int-lab-register-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-int-lab-register-cs"
      },
      "name" : "NG HIV Integrated Laboratory Monitoring Register Codes",
      "description" : "Local codes required to represent the Integrated Laboratory Monitoring\nRegister revised November 2025. The source workbook does not provide a complete\nEID-entry-point legend or a POC error-code catalogue; those values are therefore\nrepresented using existing terminology or free text in the logical model.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-hiv-int-lab-form-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-hiv-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-hiv-int-lab-form-questionnaire"
      },
      "name" : "NG HIV Integrated Laboratory Order and Result Form Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria HIV Integrated Laboratory\nOrder and Result Form. It captures client and facility identifiers, viral-load\nand early-infant-diagnosis requests, other laboratory investigations, specimen\nprocessing details, test results and laboratory workflow sign-off.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-other-test-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-other-test-vs"
      },
      "name" : "NG HIV Integrated Laboratory Other Test",
      "description" : "Other fixed laboratory investigations printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-positive-negative-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-positive-negative-result-vs"
      },
      "name" : "NG HIV Integrated Laboratory Positive or Negative Result",
      "description" : "Positive and negative qualitative laboratory results used by the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-reactive-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-reactive-result-vs"
      },
      "name" : "NG HIV Integrated Laboratory Reactive or Non-Reactive Result",
      "description" : "Reactive and non-reactive serology result options printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-register-dsd-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-register-dsd-status-vs"
      },
      "name" : "NG HIV Integrated Laboratory Register DSD Status",
      "description" : "DSD status codes printed in the Integrated Laboratory Monitoring Register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-register-mode-of-testing-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-register-mode-of-testing-vs"
      },
      "name" : "NG HIV Integrated Laboratory Register Mode of Testing",
      "description" : "Testing platforms printed or described for column A22.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-register-monitoring-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-register-monitoring-type-vs"
      },
      "name" : "NG HIV Integrated Laboratory Register Monitoring Type",
      "description" : "Routine or targeted viral-load monitoring represented by A43 and A44.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-register-test-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-register-test-vs"
      },
      "name" : "NG HIV Integrated Laboratory Register Test Type",
      "description" : "Test types represented by printed columns A16–A21.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-register-viral-load-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-register-viral-load-category-vs"
      },
      "name" : "NG HIV Integrated Laboratory Register Viral-Load Category",
      "description" : "HIV viral-load result categories represented by columns A34–A36.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-register-viral-load-disaggregation-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-register-viral-load-disaggregation-vs"
      },
      "name" : "NG HIV Integrated Laboratory Register Viral-Load Disaggregation",
      "description" : "Sex and age-band disaggregation categories represented by columns A52–A67.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-requested-test-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-requested-test-type-vs"
      },
      "name" : "NG HIV Integrated Laboratory Requested Test Type",
      "description" : "Top-level test categories selectable on the HIV Integrated Laboratory Order and Result Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivIntLabFormQuestionnaireResponseEidExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivIntLabFormQuestionnaireResponseEidExample"
      },
      "name" : "NG HIV Integrated Laboratory Response – EID Example",
      "description" : "Fictional early-infant-diagnosis response for a two-month-old HIV-exposed infant.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivIntLabFormQuestionnaireResponseExtendedPanel.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivIntLabFormQuestionnaireResponseExtendedPanel"
      },
      "name" : "NG HIV Integrated Laboratory Response – Extended Panel Example",
      "description" : "Fictional pregnant adult viral-load response with an extended infectious-disease, cervical-screening and metabolic investigation panel.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivIntLabFormQuestionnaireResponseViralLoadExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivIntLabFormQuestionnaireResponseViralLoadExample"
      },
      "name" : "NG HIV Integrated Laboratory Response – Routine Viral Load Example",
      "description" : "Fictional adult routine viral-load response with CD4, hepatitis, syphilis, glucose and urinalysis results.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-specimen-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-specimen-type-vs"
      },
      "name" : "NG HIV Integrated Laboratory Specimen Type",
      "description" : "Specimen types printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-int-lab-viral-load-indication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-int-lab-viral-load-indication-vs"
      },
      "name" : "NG HIV Integrated Laboratory Viral-Load Indication",
      "description" : "Viral-load indications printed on the integrated laboratory form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-kp-typology-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-kp-typology-vs"
      },
      "name" : "NG HIV Key Population Typology",
      "description" : "Key-population typology codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-local-concepts.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-local-concepts"
      },
      "name" : "NG HIV Local Concepts",
      "description" : "Local HIV, TB/HIV, demographic and program concepts referenced by the supplied HIV ConceptMaps. Codes remain in their original local CodeSystems.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgHivLocalToSNOMEDCT.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgHivLocalToSNOMEDCT"
      },
      "name" : "NG HIV Local Concepts to SNOMED CT",
      "description" : "Unidirectional mapping from local HIV-related concepts to valid SNOMED CT identifiers in the supplied source.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgHivLocalToLOINC.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgHivLocalToLOINC"
      },
      "name" : "NG HIV Local Concepts → LOINC",
      "description" : "Unidirectional mapping from local HIV-related concepts to LOINC, inferred from the supplied bidirectional ConceptMap groups.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-loinc-concepts.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-loinc-concepts"
      },
      "name" : "NG HIV LOINC Concepts",
      "description" : "Distinct LOINC concepts referenced by the supplied HIV ConceptMaps. Displays are omitted because authoritative LOINC names were not supplied.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgHivLOINCToSNOMEDCT.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgHivLOINCToSNOMEDCT"
      },
      "name" : "NG HIV LOINC to SNOMED CT",
      "description" : "Unidirectional LOINC-to-SNOMED CT mappings present in the supplied HIV ConceptMap.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-marital-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-marital-status-vs"
      },
      "name" : "NG HIV Marital Status",
      "description" : "Marital-status codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgHivArtRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgHivArtRegister"
      },
      "name" : "NG HIV National ART Register",
      "description" : "Logical model for the patient-level Nigeria National ART Register. One model\ninstance represents a facility cohort page for a reporting month and contains\nrepeatable client entries corresponding to register rows A1 through A35.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-oi-prophylaxis-treatment-medication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-oi-prophylaxis-treatment-medication-vs"
      },
      "name" : "NG HIV OI Prophylaxis and Treatment Medications",
      "description" : "Medicines for opportunistic-infection prophylaxis or treatment listed on the Nigeria Combined Pharmacy Order Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-paediatric-art-medication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-paediatric-art-medication-vs"
      },
      "name" : "NG HIV Paediatric ART Medications",
      "description" : "Paediatric ART medicine products and strengths listed on the Nigeria Combined Pharmacy Order Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgHivPharmacyDailyWorksheet.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgHivPharmacyDailyWorksheet"
      },
      "name" : "NG HIV Pharmacy Daily Worksheet",
      "description" : "Logical model for the revised Nigeria HIV Pharmacy Daily Worksheet. One\ninstance represents one pharmacist worksheet for one dispensing date and\ncontains repeatable patient-level dispensing entries corresponding to\nprinted fields W1 through W73.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-pharmacy-worksheet-medicine-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-pharmacy-worksheet-medicine-cs"
      },
      "name" : "NG HIV Pharmacy Daily Worksheet Medicine Columns",
      "description" : "Local codes for the fixed medicine columns W24–W71 on the revised November\n2025 Pharmacy Daily Worksheet. The code is the printed worksheet column\nidentifier, allowing exact reconstruction of the paper worksheet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-pharmacy-worksheet-medicine-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-pharmacy-worksheet-medicine-vs"
      },
      "name" : "NG HIV Pharmacy Daily Worksheet Medicines",
      "description" : "All fixed medicine products represented by columns W24–W71.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-pharmacy-order-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-pharmacy-order-cs"
      },
      "name" : "NG HIV Pharmacy Order Form Codes",
      "description" : "Local coded medicine products transcribed from the Nigeria Combined Pharmacy\nOrder Form revised November 2025. The codes distinguish products by program\ncategory, ingredient combination and preprinted strength.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgHivPharmacyOrderFormQuestionnaireResponse.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgHivPharmacyOrderFormQuestionnaireResponse"
      },
      "name" : "NG HIV Pharmacy Order Form Questionnaire Response Example",
      "description" : "Fictional completed adult ART pharmacy order with OI prophylaxis, 3HP, workflow sign-off and a prescribing-quantity error corrected before dispensing.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-pharmacy-worksheet-dsd-model-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-pharmacy-worksheet-dsd-model-vs"
      },
      "name" : "NG HIV Pharmacy Worksheet DSD Model",
      "description" : "DSD models permitted in W9–W10.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-pharmacy-worksheet-dsd-model-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-pharmacy-worksheet-dsd-model-cs"
      },
      "name" : "NG HIV Pharmacy Worksheet DSD Models",
      "description" : "DSD models represented by W9 and W10.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-pharmacy-worksheet-arv-prophylaxis-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-pharmacy-worksheet-arv-prophylaxis-vs"
      },
      "name" : "NG HIV Pharmacy Worksheet HEI ARV Prophylaxis Regimen",
      "description" : "ARV prophylaxis regimens permitted in W17.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-pharmacy-worksheet-arv-prophylaxis-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-pharmacy-worksheet-arv-prophylaxis-cs"
      },
      "name" : "NG HIV Pharmacy Worksheet HEI ARV Prophylaxis Regimens",
      "description" : "ARV prophylaxis codes printed in W17 for HIV-exposed infants.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-pharmacy-worksheet-medicine-category-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-pharmacy-worksheet-medicine-category-cs"
      },
      "name" : "NG HIV Pharmacy Worksheet Medicine Categories",
      "description" : "Medicine-section categories printed on the revised Pharmacy Daily Worksheet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-pharmacy-worksheet-medicine-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-pharmacy-worksheet-medicine-category-vs"
      },
      "name" : "NG HIV Pharmacy Worksheet Medicine Category",
      "description" : "Medicine categories permitted for a Pharmacy Daily Worksheet dispensing entry.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-pharmacy-worksheet-summary-scope-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-pharmacy-worksheet-summary-scope-vs"
      },
      "name" : "NG HIV Pharmacy Worksheet Summary Scope",
      "description" : "Summary scopes permitted for worksheet column totals.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-pharmacy-worksheet-summary-scope-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-pharmacy-worksheet-summary-scope-cs"
      },
      "name" : "NG HIV Pharmacy Worksheet Summary Scopes",
      "description" : "The three summary rows printed at the bottom of the worksheet.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-positive-tracking-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-positive-tracking-cs"
      },
      "name" : "NG HIV Positive Tracking",
      "description" : "Codes used for representing HIV positive tracking.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-vs"
      },
      "name" : "NG HIV Positive Tracking Care Plan Activivity Codes",
      "description" : "Codes used for representing activity in the Care Plan.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-precancerous-lesion-treatment-received-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-precancerous-lesion-treatment-received-cs"
      },
      "name" : "NG HIV Precancerous Lesion Treatment Received",
      "description" : "A list of codes describing the precancerous lesion treatment received",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-prep-medication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-prep-medication-vs"
      },
      "name" : "NG HIV PrEP Medications",
      "description" : "PrEP medicine products and strengths listed on the Nigeria Combined Pharmacy Order Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-prior-art-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-prior-art-vs"
      },
      "name" : "NG HIV Prior ART",
      "description" : "Prior-ART codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-hiv-questionnaire.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-hiv-questionnaire"
      },
      "name" : "NG HIV Questionnaire",
      "description" : "A Nigeria Core profile of the FHIR Questionnaire resource used to represent\nstructured HIV program forms, assessments, counselling forms, and clinical\ndata collection instruments.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-regimen-change-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-regimen-change-reason-vs"
      },
      "name" : "NG HIV Regimen Substitution or Switch Reason",
      "description" : "Reasons for ART regimen substitution or switch used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-routine-indication-viral-load-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-routine-indication-viral-load-cs"
      },
      "name" : "NG HIV Routine Indication Viral Load",
      "description" : "Codes used for representing routine indication for viral load.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-snomed-ct-concepts.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-snomed-ct-concepts"
      },
      "name" : "NG HIV SNOMED CT Concepts",
      "description" : "Distinct valid SNOMED CT identifiers referenced by the supplied HIV ConceptMaps. Displays are omitted because authoritative SNOMED CT terms were not supplied.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-status-vs"
      },
      "name" : "NG HIV Status Codes",
      "description" : "A list of codes describing the patient's HIV status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-targeted-indication-viral-load-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-targeted-indication-viral-load-cs"
      },
      "name" : "NG HIV Targeted Indication Viral Load",
      "description" : "Codes used for representing targeted indication for viral load.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tb-preventive-therapy-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tb-preventive-therapy-vs"
      },
      "name" : "NG HIV TB Preventive Therapy",
      "description" : "TB preventive-therapy regimen codes used on the Nigeria HIV Care/ART Card.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tb-preventive-therapy-medication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tb-preventive-therapy-medication-vs"
      },
      "name" : "NG HIV TB Preventive Therapy Medications",
      "description" : "TB preventive therapy medicines or regimens listed on the Nigeria Combined Pharmacy Order Form.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-test-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-test-result-vs"
      },
      "name" : "NG HIV Test Results",
      "description" : "Codes used for representing a patient HIV test results.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-test-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-test-type-vs"
      },
      "name" : "NG HIV Test Types",
      "description" : "Nigeria HIV Test Types",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgHivTrackingRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgHivTrackingRegister"
      },
      "name" : "NG HIV Tracking Register",
      "description" : "Logical model for the Nigeria HIV Tracking Register. One instance represents\none facility monthly tracking page and contains repeatable client entries for\ncurrent ART clients who missed a scheduled clinic appointment. The printed\nregister instructs facilities to enter eligible clients within 24 hours of\ndefault.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-attempt-stage-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-attempt-stage-vs"
      },
      "name" : "NG HIV Tracking Register Attempt Stage",
      "description" : "Tracking-attempt stages permitted in T19–T23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-attempt-stage-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-attempt-stage-cs"
      },
      "name" : "NG HIV Tracking Register Attempt Stages",
      "description" : "The four numbered tracking attempts and the final attempt at the end of the tracking period represented by columns T19–T23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-dsd-model-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-dsd-model-vs"
      },
      "name" : "NG HIV Tracking Register DSD Model",
      "description" : "DSD models permitted in T15.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-dsd-model-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-dsd-model-cs"
      },
      "name" : "NG HIV Tracking Register DSD Model Codes",
      "description" : "High-level DSD model codes printed in T15.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-dsd-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-dsd-status-vs"
      },
      "name" : "NG HIV Tracking Register DSD Status",
      "description" : "DSD statuses permitted in T15.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-dsd-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-dsd-status-cs"
      },
      "name" : "NG HIV Tracking Register DSD Status Codes",
      "description" : "High-level differentiated-service-delivery status codes printed in T15. The source register spells devolved as 'Devloved'; this artefact uses the intended spelling while preserving code D.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-person-contacted-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-person-contacted-vs"
      },
      "name" : "NG HIV Tracking Register Person Contacted",
      "description" : "Person-contacted values permitted in T19–T23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-person-contacted-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-person-contacted-cs"
      },
      "name" : "NG HIV Tracking Register Person Contacted Codes",
      "description" : "Person-contacted codes printed for T19–T23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-default-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-default-reason-vs"
      },
      "name" : "NG HIV Tracking Register Reason for Defaulting",
      "description" : "Reasons for defaulting permitted in the tracking-attempt blocks.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-discontinuation-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-discontinuation-reason-vs"
      },
      "name" : "NG HIV Tracking Register Reason for Discontinuation",
      "description" : "Reasons for discontinuing facility care permitted in T26.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-reason-vs"
      },
      "name" : "NG HIV Tracking Register Reason for Tracking",
      "description" : "Reasons for tracking permitted in T16.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-default-reason-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-default-reason-cs"
      },
      "name" : "NG HIV Tracking Register Reasons for Defaulting",
      "description" : "Reasons recorded when successful contact establishes why the client missed the appointment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-discontinuation-reason-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-discontinuation-reason-cs"
      },
      "name" : "NG HIV Tracking Register Reasons for Discontinuation",
      "description" : "Reasons for discontinuing care at the facility printed for T26.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-reason-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-reason-cs"
      },
      "name" : "NG HIV Tracking Register Reasons for Tracking",
      "description" : "Reason-for-tracking codes printed for T16.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-tracking-mode-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-tracking-mode-vs"
      },
      "name" : "NG HIV Tracking Register Tracking Mode",
      "description" : "Tracking modes permitted in T19–T23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-tracking-mode-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-tracking-mode-cs"
      },
      "name" : "NG HIV Tracking Register Tracking Modes",
      "description" : "Tracking modes printed for T19–T23.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-vl-indication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-vl-indication-vs"
      },
      "name" : "NG HIV Viral Load Indication",
      "description" : "Codes used for representing the indication type for the viral load.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-viral-load-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-viral-load-status-vs"
      },
      "name" : "NG HIV Viral Load Status",
      "description" : "Codes used for representing patient's viral load status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-who-stage-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-who-stage-vs"
      },
      "name" : "NG HIV WHO Stage",
      "description" : "WHO Stage",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-arv-adherence-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-arv-adherence-cs"
      },
      "name" : "NG HIV-ARV Adherence CodeSystem",
      "description" : "ARV Adherence",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-arv-adherence-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-arv-adherence-vs"
      },
      "name" : "NG HIV-ARV Adherence ValueSet",
      "description" : "ARV Adherence",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-cervical-cancer-treatment-received-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-cervical-cancer-treatment-received-vs"
      },
      "name" : "NG HIV-Cervical Cancer Treatment Received",
      "description" : "Cervical Cancer Treatment Received",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-suspicious-cancerous-treatment-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-suspicious-cancerous-treatment-cs"
      },
      "name" : "NG HIV-Suspicious Cancerous Treatment",
      "description" : "A list of codes describing the suspicious Cancerous treatment",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-immunization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-immunization"
      },
      "name" : "NG Immunization",
      "description" : "Nigerian Profile for Immunization resource.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-imm-client-update-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-imm-client-update-questionnaire"
      },
      "name" : "NG Immunization Client History Update Questionnaire",
      "description" : "NPHCDA IMMZ.C1 / IMMZ.C6 client history update covering primary-series status, HIV status, vaccine dose history, Vitamin A, LLIN, and reporting details.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-ng-imm-client-update-questionnaire-response.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/ng-imm-client-update-questionnaire-response"
      },
      "name" : "NG Immunization Client History Update QuestionnaireResponse Example",
      "description" : "Fictional historical client vaccination record update, with national HIV/status terminology, entered dose dates and reporting officer details.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-imm-client-reg-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-imm-client-reg-questionnaire"
      },
      "name" : "NG Immunization Client Registration Questionnaire",
      "description" : "Computable client-registration and client-update Questionnaire based on NPHCDA\nIMMZ.C data elements, supporting multiple identifiers, demographics, birth data,\nresidential address, repeatable caregivers and siblings, HIV status and pregnancy status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgImmClientRegQuestionnaireResponse.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgImmClientRegQuestionnaireResponse"
      },
      "name" : "NG Immunization Client Registration QuestionnaireResponse Example",
      "description" : "Fictional completed IMMZ.C client registration demonstrating two identifiers, family contacts, siblings, administrative geography and Nigeria Core terminology.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-contraindicated.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-contraindicated"
      },
      "name" : "NG Immunization Contraindicated",
      "description" : "Indicates whether the immunization was contraindicated",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-defaulter-tracker-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-defaulter-tracker-questionnaire"
      },
      "name" : "NG Immunization Defaulter Tracking Questionnaire",
      "description" : "NPHCDA IMMZ.F defaulter tracking form for client demographics, caregiver contact, and missed vaccination appointments.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-ng-defaulter-tracker-questionnaire-response.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/ng-defaulter-tracker-questionnaire-response"
      },
      "name" : "NG Immunization Defaulter Tracking QuestionnaireResponse Example",
      "description" : "Fictional IMMZ.F defaulter tracking response for a child who missed a scheduled immunization appointment, with multiple missed doses, caregiver contact and documented reason.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-imm-facility-reg-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-imm-facility-reg-questionnaire"
      },
      "name" : "NG Immunization Facility Registration Questionnaire",
      "description" : "Computable immunization facility registration Questionnaire based on the NPHCDA\nIMMZ.A core data elements (IMMZ.A.DE1-DE26), including an additional unnumbered\nstreet/settlement component. It captures facility identification, organisational\nattributes, contacts, administrative geography and coordinates.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgImmFacilityRegQuestionnaireResponse.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgImmFacilityRegQuestionnaireResponse"
      },
      "name" : "NG Immunization Facility Registration QuestionnaireResponse Example",
      "description" : "Fictional completed facility registration response using Nigeria Core terminology and the IMMZ.A questionnaire.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-imm-manage-aefi-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-imm-manage-aefi-questionnaire"
      },
      "name" : "NG Immunization Manage AEFI Questionnaire",
      "description" : "Computable Nigeria Core IMMZ.J adverse-events-following-immunization (AEFI)\nquestionnaire, including reaction onset, findings, severity, outcome, dose\nseries, source-defined target-disease options, next-dose date, and immunization\ncertificate metadata. Based on J-ManageAEFI.xlsx.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-ng-imm-manage-aefi-questionnaire-response.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/ng-imm-manage-aefi-questionnaire-response"
      },
      "name" : "NG Immunization Manage AEFI QuestionnaireResponse Example",
      "description" : "Fictional mild post-vaccination reaction with recovery, associated pentavalent dose-series context, disease targets, follow-up date and demonstrative certificate metadata.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-imm-questionnaire.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-imm-questionnaire"
      },
      "name" : "NG Immunization Questionnaire",
      "description" : "A Nigeria Core profile of the FHIR Questionnaire resource used to represent\nstructured immunization programme forms, including vaccination facility\nregistration, client registration, vaccine administration, defaulter tracking,\nAEFI investigation, and routine reporting instruments.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-immunization-session-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-immunization-session-type-cs"
      },
      "name" : "NG Immunization Session types CS",
      "description" : "Type of session for immunization Could be in a fixed facility, outreach or mobile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-imm-vaccine-admin-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-imm-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-imm-vaccine-admin-questionnaire"
      },
      "name" : "NG Immunization Vaccine Administration Questionnaire",
      "description" : "Computable IMMZ.D vaccine-administration questionnaire capturing facility and\nsession context, vaccine selection, contraindication screening, administration\ntimestamp, service location, batch number, expiry, site, route, dose quantity,\nand administering health worker identifier, based on the national core data\ncollection workbook.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-ng-imm-vaccine-admin-questionnaire-response.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/ng-imm-vaccine-admin-questionnaire-response"
      },
      "name" : "NG Immunization Vaccine Administration QuestionnaireResponse Example",
      "description" : "Fictional IMMZ.D form recording a Pentavalent 1 dose at a fixed public PHC session, with batch, administration site, route, dose and administering worker.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-immunization-recommendation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-immunization-recommendation"
      },
      "name" : "NG ImmunizationRecommendation",
      "description" : "Simple profile to convey due/overdue vaccine recommendations for a Nigerian client.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-imm-route-admin-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-imm-route-admin-cs"
      },
      "name" : "NG IMMZ.D.DE12 Route of delivery of the vaccine into the body",
      "description" : "Locally defined route of administration.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-vaccine-icd-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-vaccine-icd-cs"
      },
      "name" : "NG IMMZ.D.DE4 ICD11 Vaccine Library",
      "description" : "ICD11 code Immunization.vaccineCode. Dose/order is not encoded in codes; use protocolApplied.doseNumber[x].",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-vaccine-local-to-snomed-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-vaccine-local-to-snomed-cs"
      },
      "name" : "NG IMMZ.D.DE4 Vaccine Library (SNOMED CT)",
      "description" : "SNOMED-CT code Immunization.vaccineCode. Dose/order is not encoded in codes; use protocolApplied.doseNumber[x].",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-vaccine-local-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-vaccine-local-cs"
      },
      "name" : "NG IMMZ.D.DE4 Vaccine Local Codes (Dose-labelled)",
      "description" : "Locally defined vaccine codes used for data capture and UI labels. Doses are local; external systems map at antigen/product level.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-insurer-organization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-insurer-organization"
      },
      "name" : "NG Insurer Organization",
      "description" : "Organization profile for insurance payers/HMOs",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-insurer-org-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-insurer-org-type-vs"
      },
      "name" : "NG Insurer Organization Types",
      "description" : "Organization types for insurance payers/HMOs",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-invoice.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-invoice"
      },
      "name" : "NG Invoice",
      "description" : "Invoice profile for pharmacy dispensing and payment in Nigeria Core.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-results-laboratory-pathology.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-results-laboratory-pathology"
      },
      "name" : "NG Laboratory or Pathology Result Observation",
      "description" : "A Nigeria Core Observation representing an individual laboratory or pathology result, or a panel that groups related child observations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-nigeria-languages.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/nigeria-languages"
      },
      "name" : "NG Languages in Nigeria CS",
      "description" : "This CodeSystem defines codes for major languages spoken across Nigeria.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgTBCentralRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgTBCentralRegister"
      },
      "name" : "NG LGA/Health Facility Tuberculosis Central Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme NTBLCP/TB 08 Local Government Area/Health Facility Tuberculosis\nCentral Register. One model instance represents a TB central register and\ncontains repeatable patient entries covering registration, treatment\ninitiation, disease classification, referral, bacteriological monitoring,\ntreatment outcome and TB/HIV activities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-lgas-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-lgas-cs"
      },
      "name" : "NG LGAs in Nigeria CS",
      "description" : "This CodeSystem defines LGA codes and names mapped to their respective States in Nigeria.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-lgas-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-lgas-vs"
      },
      "name" : "NG LGAs VS",
      "description" : "The administrative Local Government Areas where a person or a facility is.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-provenance.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-provenance"
      },
      "name" : "NG Lightweight Provenance",
      "description" : "Minimal provenance profile for Nigeria Core. Captures who created/updated a resource, when, and (optionally) which activity was performed.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-atc-medication-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-atc-medication-cs"
      },
      "name" : "NG Local ATC Medication Codes",
      "description" : "Local ATC. Codes are placeholders aligned to common maternal, newborn, and child health needs, plus EPI vaccines.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-atc-all-medications-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-atc-all-medications-vs"
      },
      "name" : "NG Local ATC — All Medications",
      "description" : "All local ATC-style medication codes used across MNCH referral, claims, prescription, and immunization.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgVaccineLocal-to-ICD11.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgVaccineLocal-to-ICD11"
      },
      "name" : "NG Local Vaccine Codes → ICD11",
      "description" : "Maps local dose-labelled DE codes to ICD-11 vaccine concepts (antigen/product level).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgVaccineLocal-to-SNOMED.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgVaccineLocal-to-SNOMED"
      },
      "name" : "NG Local Vaccine Codes → SNOMED CT",
      "description" : "Maps local dose-labelled DE codes to SNOMED CT vaccine concepts (antigen/product level).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-location.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-location"
      },
      "name" : "NG Location",
      "description" : "A profile for immunization service locations, including health facilities, outreach sites, and mobile vaccination units.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-organization-owner-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-organization-owner-vs"
      },
      "name" : "NG Location Owner",
      "description" : "The owner of an Health Facility location",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-organization-owner-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-organization-owner-cs"
      },
      "name" : "NG Location Owner CS",
      "description" : "This CodeSystem defines Immunization Location Owner.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-measure.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-measure"
      },
      "name" : "NG Measure",
      "description" : "Minimal program-neutral Measure profile for defining Nigerian health\nindicators, quality measures and aggregate service-delivery measures using\nFHIR R4B 4.3.0.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-measure-report.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-measure-report"
      },
      "name" : "NG Measure Report",
      "description" : "Minimal program-neutral MeasureReport profile for exchanging Nigerian\nindividual and aggregate program-reporting results using FHIR R4B 4.3.0.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-mdcn-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-mdcn-naming-system"
      },
      "name" : "NG Medical and Dental Council of Nigeria NamingSystem",
      "description" : "Candidate NamingSystem definition for the MDCN namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-medication.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-medication"
      },
      "name" : "NG Medication",
      "description" : "A Medication profile with some core elements for demonstration purposes.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-medication-statement.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-medication-statement"
      },
      "name" : "NG Medication Statement",
      "description" : "Profile for recording a medication that a patient is taking, has taken, or is expected to take, based\non information reported by the patient, caregiver, practitioner, or another clinical record.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-medication-dispense.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-medication-dispense"
      },
      "name" : "NG MedicationDispense",
      "description" : "MedicationDispense profile for ePharmacy.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-medication-request.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-medication-request"
      },
      "name" : "NG MedicationRequest",
      "description" : "A MedicationRequest profile with some of core elements.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-mobile-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-mobile-naming-system"
      },
      "name" : "NG Mobile Number NamingSystem",
      "description" : "Candidate NamingSystem definition for the Medical Records Number namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-pregnancy-mode-of-delivery-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-pregnancy-mode-of-delivery-vs"
      },
      "name" : "NG Mode Of Delivery",
      "description" : "Nigeria Codes used for representing mode of delivery.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-mtn-mno-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-mtn-mno-naming-system"
      },
      "name" : "NG MTN MNO NamingSystem",
      "description" : "Candidate NamingSystem definition for the MTN namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-naming-system.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-naming-system"
      },
      "name" : "NG NamingSystem",
      "description" : "Nigeria Core profile for publishing and governing namespaces used in\nFHIR Identifier.system.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-ins-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-ins-naming-system"
      },
      "name" : "NG National Health Insurance Number NamingSystem",
      "description" : "Candidate NamingSystem definition for the National Health Insurance Authority (NHIA) namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-nin-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-nin-naming-system"
      },
      "name" : "NG National Identity Number NamingSystem",
      "description" : "Candidate NamingSystem definition for the Nigerian National Identity Number (NIN) namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-next-dose-date.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-next-dose-date"
      },
      "name" : "NG Next Dose Date",
      "description" : "The recommended due date for the next vaccine dose in the schedule.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-hfr-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-hfr-naming-system"
      },
      "name" : "NG Nigeria Health Facility Registry NamingSystem",
      "description" : "Candidate NamingSystem definition for the HFR namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-psedo-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-psedo-naming-system"
      },
      "name" : "NG Nigeria Pseudonym NamingSystem",
      "description" : "Candidate NamingSystem definition for the pseudo namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-nmcn-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-nmcn-naming-system"
      },
      "name" : "NG Nursing and Midewifery Council of Nigeria NamingSystem",
      "description" : "Candidate NamingSystem definition for the NMCN namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-organization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-organization"
      },
      "name" : "NG Organization",
      "description" : "An organization profile representing healthcare facilities responsible for health services or other types of organizations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-organization-owner.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-organization-owner"
      },
      "name" : "NG Owner of Facility",
      "description" : "An extension to define the owner of the health institution",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-patient"
      },
      "name" : "NG Patient",
      "description" : "Nigeria Core Patient Profile",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-patient-education-level-value-set.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-patient-education-level-value-set"
      },
      "name" : "NG Patient Education Level",
      "description" : "Codes used for indicating the patient's highest qualification.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-patient-education-level-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-patient-education-level-cs"
      },
      "name" : "NG Patient Education Level Codes",
      "description" : "Codes used for indicating the patient's highest qualification.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-Hiv-001.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-Hiv-001"
      },
      "name" : "NG Patient Example - HIV Care (Adult)",
      "description" : "Fictional adult attending HIV care; the HIV diagnosis should be represented separately with a clinical resource such as Condition.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-Hiv-002.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-Hiv-002"
      },
      "name" : "NG Patient Example - HIV Care (Pseudonymized)",
      "description" : "Fictional pseudonymized HIV programme client for authorised, privacy-aware exchange; clinical HIV information belongs in separate resources.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-Imm-002.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-Imm-002"
      },
      "name" : "NG Patient Example - Immunization (Adolescent)",
      "description" : "Fictional adolescent registered for an HPV immunization visit.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-Imm-001.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-Imm-001"
      },
      "name" : "NG Patient Example - Immunization (Infant)",
      "description" : "Fictional infant enrolled for routine childhood immunization; caregiver contact supplied.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-patient-identifier-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-patient-identifier-type-cs"
      },
      "name" : "NG Patient Identifier Type CS",
      "description" : "This CodeSystem defines list of options for uniquely Identifting a Client",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-pcn-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-pcn-naming-system"
      },
      "name" : "NG Pharmacy Council of Nigeria NamingSystem",
      "description" : "Candidate NamingSystem definition for the PCN namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-pharmacy-organization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-pharmacy-organization"
      },
      "name" : "NG Pharmacy Organization",
      "description" : "Organization profile for pharmacies and dispensing facilities",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-pharmacy-org-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-pharmacy-org-type-vs"
      },
      "name" : "NG Pharmacy Organization Types",
      "description" : "Organization types for Pharmacies",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgPHCSandboxCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgPHCSandboxCapability"
      },
      "name" : "NG PHC Conformance and Sandbox Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Conformance and Sandbox Service role in primary health care facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgPHCRegistryCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgPHCRegistryCapability"
      },
      "name" : "NG PHC Registry Service Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Registry Service role in primary health care facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgPHCRequestorCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgPHCRequestorCapability"
      },
      "name" : "NG PHC Requestor Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Requestor role in primary health care facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgPHCResponderCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgPHCResponderCapability"
      },
      "name" : "NG PHC Responder Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Responder role in primary health care facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgPHCTerminologyCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgPHCTerminologyCapability"
      },
      "name" : "NG PHC Terminology Service Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Terminology Service role in primary health care facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-practitioner.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-practitioner"
      },
      "name" : "NG Practitioner",
      "description" : "Profile for a Nigerian Practitioner",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-mdcn-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-mdcn-cs"
      },
      "name" : "NG Practitioner Identifier CS",
      "description" : "This CodeSystem IMMZ.C.DE14 defines placeholder codes to manage physician identifiers in Nigeria.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-pcn-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-pcn-cs"
      },
      "name" : "NG Practitioner Identifier CS",
      "description" : "This CodeSystem defines placeholder codes to manage Pharmcists' identifiers in Nigeria validated at  https://pcn.gov.ng/practice-number.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-practitioner-role.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-practitioner-role"
      },
      "name" : "NG PractitionerRole",
      "description" : "Defines the role(s) of a Nigerian healthcare practitioner context.\nLinks a Practitioner to an Organization, specifies their role.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-pregnancy-edd.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-pregnancy-edd"
      },
      "name" : "NG Pregnancy EDD Observation",
      "description" : "A Nigeria Core Observation representing the estimated date of delivery.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-pregnancy-outcome.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-pregnancy-outcome"
      },
      "name" : "NG Pregnancy Outcome Observation",
      "description" : "A Nigeria Core Observation representing the outcome of a pregnancy, such as live birth, stillbirth, miscarriage, abortion, ectopic pregnancy, or molar pregnancy.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-pregnancy-status.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-pregnancy-status"
      },
      "name" : "NG Pregnancy Status Observation",
      "description" : "A Nigeria Core Observation representing whether a patient is currently pregnant, not pregnant, or has an unknown pregnancy status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-pregnancy-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-pregnancy-status-vs"
      },
      "name" : "NG Pregnancy Status VS",
      "description" : "The outcome of the Pregnancy. Pregnancy status codes value set.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-procedure.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-procedure"
      },
      "name" : "NG Procedure",
      "description" : "Procedure profile for the Nigeria Core.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-provenance-activity-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-provenance-activity-vs"
      },
      "name" : "NG Provenance Activity Codes",
      "description" : "ValueSet including local provenance activity codes (anonymize, de-identify, mask, label, pseudonymize, create, delete, append, nullify, legally authenticated).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-provenance-activity-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-provenance-activity-cs"
      },
      "name" : "NG Provenance Activity Codes",
      "description" : "Local CodeSystem defining provenance activity codes for data lifecycle operations such as anonymization, de-identification, labeling, creation, and deletion.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-provider-organization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-provider-organization"
      },
      "name" : "NG Provider Organization",
      "description" : "Organization profile for healthcare providers (hospitals, clinics)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-provider-org-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-provider-org-type-vs"
      },
      "name" : "NG Provider Organization Types",
      "description" : "Organization types for healthcare providers",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-questionnaire.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-questionnaire"
      },
      "name" : "NG Questionnaire",
      "description" : "The base Questionnaire profile for computable program forms in the\nNigeria Core FHIR Implementation Guide. program-specific Questionnaire profiles, including Immunization, HIV,\nTB, Malaria, MNCH, Nutrition and eCHIS Questionnaires, SHALL derive from\nthis profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-results-radiology.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-results-radiology"
      },
      "name" : "NG Radiology Result Observation",
      "description" : "A Nigeria Core Observation representing an atomic radiology result, an overall imaging conclusion, or a grouper for related radiology observations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActorDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActorDefinition-NgCoreRegistryService.html"
      }],
      "reference" : {
        "reference" : "ActorDefinition/NgCoreRegistryService"
      },
      "name" : "NG Registry Service",
      "description" : "A service that maintains or provides authoritative registry information.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-related-person.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-related-person"
      },
      "name" : "NG RelatedPerson",
      "description" : "Sibling or parent of the sick person.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-relationship-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-relationship-cs"
      },
      "name" : "NG Relationships CS",
      "description" : "This CodeSystem defines list of persons related to a patient, but who is not a direct target of care",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-relationships-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-relationships-vs"
      },
      "name" : "NG Relationships VS",
      "description" : "list of persons related to a patient, but who is not a direct target of care.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActorDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActorDefinition-NgCoreRequestor.html"
      }],
      "reference" : {
        "reference" : "ActorDefinition/NgCoreRequestor"
      },
      "name" : "NG Requestor",
      "description" : "A client application or service that initiates a Nigeria Core FHIR exchange.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-residential-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-residential-type-vs"
      },
      "name" : "NG Residential Type",
      "description" : "Codes used for representing patient residential type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActorDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActorDefinition-NgCoreResponder.html"
      }],
      "reference" : {
        "reference" : "ActorDefinition/NgCoreResponder"
      },
      "name" : "NG Responder",
      "description" : "A server, repository, or service that responds to Nigeria Core FHIR requests.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-service-request.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-service-request"
      },
      "name" : "NG ServiceRequest",
      "description" : "ServiceRequest profile for the Nigeria Core (referrals and orders).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-immunization-session-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-immunization-session-type-vs"
      },
      "name" : "NG Session Type VS",
      "description" : "Type of session for immunization. Could be in a fixed facility, outreach or mobile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-sibling-health-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-sibling-health-status-vs"
      },
      "name" : "NG Sibling Health Status VS",
      "description" : "This CodeSystem defines the health of the client's sibling",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-specimen.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-specimen"
      },
      "name" : "NG Specimen",
      "description" : "This profile constrains the Specimen resource to represent the characteristics of a biological specimens in the context of laboratory results integrated to a patient summary.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-wakanda-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-wakanda-naming-system"
      },
      "name" : "NG State Medical Records Number NamingSystem",
      "description" : "Candidate NamingSystem definition for the Hospital Record Number namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-states-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-states-cs"
      },
      "name" : "NG States in Nigeria CS",
      "description" : "This CodeSystem defines ward codes and names mapped to their respective States in Nigeria.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-states-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-states-vs"
      },
      "name" : "NG States VS",
      "description" : "The state where a person or a facility is.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-target-population-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-target-population-category-vs"
      },
      "name" : "NG Target Population Category VS",
      "description" : "Codes used for representing the patient's target population category",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-task.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-task"
      },
      "name" : "NG Task",
      "description" : "Task profile for the Nigeria Core (referrals, claims, pharmacy, devices).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-community-facility-referral-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-community-facility-referral-questionnaire"
      },
      "name" : "NG TB Community and Facility Referral Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 12 Tuberculosis Referral Form for\nCommunity and Facility. It captures client identification and contact\ninformation, the referring site and referral agent, reason for referral,\nreceiving facility information, arrival at the receiving facility, and\nreferral outcomes including confirmation of TB diagnosis and initiation\nof treatment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBComsFacilityRefQxResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBComsFacilityRefQxResponseExample"
      },
      "name" : "NG TB Community and Facility Referral QuestionnaireResponse Example",
      "description" : "Fictional closed-loop community-to-facility TB referral with diagnostic and treatment outcome.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgTBCommunityFacilityReferralRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgTBCommunityFacilityReferralRegister"
      },
      "name" : "NG TB Community and Facility Referral Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme Tuberculosis Referral Register for Community and Facility.\nOne model instance represents one site-level monthly referral register\nand contains repeatable client entries covering demographics, referral\ndate and reason, receiving facility, confirmation of TB, treatment\ninitiation and remarks.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgTBFacilityContactManagementRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgTBFacilityContactManagementRegister"
      },
      "name" : "NG TB Facility Contact Management Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme NTBLCP/TB 09 Facility Tuberculosis Contact Management Register.\nOne model instance represents a facility contact-management register and\ncontains repeatable index TB cases, each with one or more contacts followed\nthrough contact screening, TB investigation, diagnosis and treatment,\neligibility for TB preventive therapy, TPT initiation, monthly drug\ncollection and final preventive-therapy outcome.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-index-patient-contact-investigation-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-index-patient-contact-investigation-questionnaire"
      },
      "name" : "NG TB Index Patient Contact Investigation Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 10 TB Index Patient Contact Investigation\nForm. It captures contact-investigator information, index TB case information,\nconsent for contact tracing, household contacts, TB symptom screening and the\noutcomes and actions arising from contact investigation.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBIndexPatientContactInvestigationQuestionnaireResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBIndexPatientContactInvestigationQuestionnaireResponseExample"
      },
      "name" : "NG TB Index Patient Contact Investigation QuestionnaireResponse Example",
      "description" : "Fictional contact-investigation response with three household contacts and different screening outcomes.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgTBLaboratoryRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgTBLaboratoryRegister"
      },
      "name" : "NG TB Laboratory Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme NTBLCP/TB 04 TB Laboratory Register for Xpert MTB/RIF assay,\nAFB microscopy and other TB diagnostic tests. One model instance represents\na laboratory register and contains repeatable laboratory entries corresponding\nto individual patient/specimen rows in the source register.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-patient-referral-transfer-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-patient-referral-transfer-questionnaire"
      },
      "name" : "NG TB Patient Referral/Transfer Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/DR-TB 02 TB Patient Referral/Transfer Form.\nIt captures patient identification, referral or transfer classification,\nreferring and receiving facilities, TB patient classification, reason for\nreferral, available laboratory results, HIV status, current TB and HIV\nmedications, relevant clinical information, appointment arrangements and\nacknowledgement of enrolment by the receiving TB centre.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBPatientReferralTransferQuestionnaireResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBPatientReferralTransferQuestionnaireResponseExample"
      },
      "name" : "NG TB Patient Referral/Transfer QuestionnaireResponse Example",
      "description" : "Fictional completed DR-TB referral/transfer response including receiving-centre acknowledgement.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-patient-treatment-card-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-patient-treatment-card-questionnaire"
      },
      "name" : "NG TB Patient Treatment Card Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 05 Tuberculosis Patient Treatment Card.\nIt captures patient identification, disease classification, previous TB\ntreatment history, household contacts, referral source, diagnostic results,\nHIV status and services, treatment monitoring, prescribed TB regimen,\nlongitudinal treatment-adherence records, treatment-supporter information\nand final treatment outcome.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBTreatmQxResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBTreatmQxResponseExample"
      },
      "name" : "NG TB Patient Treatment Card QuestionnaireResponse Example",
      "description" : "Fictional longitudinal TB treatment-card response with diagnostic results, treatment monitoring, adherence records and outcome.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgTBPresumptiveRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgTBPresumptiveRegister"
      },
      "name" : "NG TB Presumptive Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme NTBLCP/TB 01 Presumptive TB Register for drug-susceptible and\ndrug-resistant tuberculosis. One model instance represents one facility\nregister reporting period and contains repeatable client entries covering\nregistration, presumptive-TB classification, referral source, specimen\nprocessing, diagnostic investigations, HIV activities, investigation outcome\nand linkage to TB treatment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-preventive-therapy-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-preventive-therapy-questionnaire"
      },
      "name" : "NG TB Preventive Therapy Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 11 TB Preventive Therapy Card. It\ncaptures client or contact identification, reason for TB preventive therapy,\nindex TB patient information where applicable, client weight, prescribed\npreventive-therapy regimen and dosage, longitudinal drug collection records,\nand final TPT outcome.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBPreventiveTherapyQuestionnaireResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBPreventiveTherapyQuestionnaireResponseExample"
      },
      "name" : "NG TB Preventive Therapy QuestionnaireResponse Example",
      "description" : "Fictional TPT-card response for a household contact receiving isoniazid preventive therapy with repeated drug collections.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-tb-questionnaire.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-tb-questionnaire"
      },
      "name" : "NG TB Questionnaire",
      "description" : "A Nigeria Core profile of the FHIR Questionnaire resource used to represent\nstructured TB program forms, assessments, counselling forms, and clinical\ndata collection instruments.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBSpecimenExamQxResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBSpecimenExamQxResponseExample"
      },
      "name" : "NG TB Specimen Examination Request Follow-up QuestionnaireResponse Example",
      "description" : "Fictional NTBLCP/TB 02A follow-up specimen request demonstrating the conditional follow-up month.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-specimen-examination-request-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-specimen-examination-request-questionnaire"
      },
      "name" : "NG TB Specimen Examination Request Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 02A Specimen Examination Request Form.\nIt captures patient identification and demographics, presumptive TB\nclassification, disease site, HIV status, reason for examination,\nlaboratory tests requested, specimen information, requesting health worker\ndetails and requesting facility information.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBSpecimenExamRxQuestionnaireResponse.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBSpecimenExamRxQuestionnaireResponse"
      },
      "name" : "NG TB Specimen Examination Request Questionnaire Response Example",
      "description" : "Fictional completed NTBLCP/TB 02A specimen examination request for a patient\nwith presumptive pulmonary drug-sensitive TB. Xpert/MTB/RIF and smear for\nAFB are requested on two sputum specimens.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBSpecimenExRxQxResponseEg.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBSpecimenExRxQxResponseEg"
      },
      "name" : "NG TB Specimen Examination Request QuestionnaireResponse Example",
      "description" : "Fictional completed NTBLCP/TB 02A specimen examination request for a patient undergoing TB diagnosis.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-specimen-examination-result-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-specimen-examination-result-questionnaire"
      },
      "name" : "NG TB Specimen Examination Result Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 02B Specimen Examination Result Form,\nVersion 2, 2019. It captures patient and specimen identification, requesting\nfacility information, laboratory identification, Xpert MTB/RIF results,\nother diagnostic-test results, AFB smear microscopy, culture results,\nLPA and drug-susceptibility testing, HIV test result, laboratory remarks,\nand result verification and release information.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:logical"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-NgTBSpecimenShipmentRegister.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/NgTBSpecimenShipmentRegister"
      },
      "name" : "NG TB Specimen Shipment Register",
      "description" : "Logical model for the Nigeria National Tuberculosis and Leprosy Control\nProgramme NTBLCP/TB 03 Specimen Shipment Form, Version 2, 2019. One model\ninstance represents one specimen shipment from a facility or treatment unit\nto a laboratory and contains repeatable specimen entries together with\nshipping, receipt, transport-condition and acknowledgement information.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-ng-tb-treatment-interruption-tracking-questionnaire.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-tb-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/ng-tb-treatment-interruption-tracking-questionnaire"
      },
      "name" : "NG TB Treatment Interruption Tracking Questionnaire",
      "description" : "Computable Questionnaire representing the Nigeria National Tuberculosis and\nLeprosy Control Programme NTBLCP/TB 14 Treatment Interruption Tracking Form.\nIt captures the patient's programme and contact information and records\nsequential attempts to trace a patient following treatment interruption,\nincluding the tracking method, date of tracking, date of last drug intake,\nwhether the patient was contacted, reason for absence, proposed solution,\ntracking outcome and the person conducting the tracing.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgTBTreatmentInterruptionTrackingQuestionnaireResponseExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgTBTreatmentInterruptionTrackingQuestionnaireResponseExample"
      },
      "name" : "NG TB Treatment Interruption Tracking QuestionnaireResponse Example",
      "description" : "Fictional TB treatment-interruption tracing response showing three successive tracking attempts.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ActorDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ActorDefinition-NgCoreTerminologyService.html"
      }],
      "reference" : {
        "reference" : "ActorDefinition/NgCoreTerminologyService"
      },
      "name" : "NG Terminology Service",
      "description" : "A service that provides governed terminology and terminology operations.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgTertiarySandboxCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgTertiarySandboxCapability"
      },
      "name" : "NG Tertiary Referral Conformance and Sandbox Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Conformance and Sandbox Service role in tertiary referral facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgTertiaryRegistryCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgTertiaryRegistryCapability"
      },
      "name" : "NG Tertiary Referral Registry Service Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Registry Service role in tertiary referral facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgTertiaryRequestorCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgTertiaryRequestorCapability"
      },
      "name" : "NG Tertiary Referral Requestor Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Requestor role in tertiary referral facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgTertiaryResponderCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgTertiaryResponderCapability"
      },
      "name" : "NG Tertiary Referral Responder Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Responder role in tertiary referral facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-NgTertiaryTerminologyCapability.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/NgTertiaryTerminologyCapability"
      },
      "name" : "NG Tertiary Referral Terminology Service Capability",
      "description" : "Minimum computable FHIR requirements for the Nigeria Core Terminology Service role in tertiary referral facilities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-observation-tobacco-use.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-observation-tobacco-use"
      },
      "name" : "NG Tobacco Smoking Status Observation",
      "description" : "A Nigeria Core Observation representing the patient's tobacco-smoking status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-vaccine-contraindication-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-vaccine-contraindication-vs"
      },
      "name" : "NG Vaccine Contraindication VS",
      "description" : "A set of standardized codes used to represent clinical conditions, diagnoses, or circumstances that serve as contraindications to the administration of one or more vaccines.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:extension"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-ng-vaccine-contraindications.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/ng-vaccine-contraindications"
      },
      "name" : "NG Vaccine Contraindications",
      "description" : "Indicates specific situations in which it is not recommended to administer certain vaccines (e.g severe AEFI, History of Anaphylactic reactions, Symptomatic HIV infection)",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-immunization-contraindication-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-immunization-contraindication-cs"
      },
      "name" : "NG Vaccine contraindications CS",
      "description" : "A set of standardized codes used to represent clinical conditions, diagnoses, or circumstances that serve as contraindications to the administration of one or more vaccines.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-vaccine-icd-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-vaccine-icd-vs"
      },
      "name" : "NG Vaccine ICD ValueSet",
      "description" : "All ICD11 vaccine codes (DE1–DE29).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-vaccine-local-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-vaccine-local-vs"
      },
      "name" : "NG Vaccine Local ValueSet",
      "description" : "All local vaccine codes (DE1–DE29).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-vaccine-snomed-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-vaccine-snomed-vs"
      },
      "name" : "NG Vaccine SNOMED ValueSet",
      "description" : "All SNOMED vaccine codes (DE1–DE29).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ng-consort-naming-system.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-naming-system"
      }],
      "reference" : {
        "reference" : "NamingSystem/ng-consort-naming-system"
      },
      "name" : "NG Vendor Medical Records Number NamingSystem",
      "description" : "Candidate NamingSystem definition for the Medical Records Number namespace.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-wards-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-wards-vs"
      },
      "name" : "NG Wards VS",
      "description" : "The administrative Ward (within an LGA) where a person or a facility is.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-yes-no-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-yes-no-vs"
      },
      "name" : "NG Yes/No Codes VS",
      "description" : "Yes/No Codes Represented as Boolean.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-immunization-route-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-immunization-route-vs"
      },
      "name" : "NG-Imm Vaccine Route VS",
      "description" : "Vaccine Route",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-nigeria-vaccine-site.html"
      }],
      "reference" : {
        "reference" : "ValueSet/nigeria-vaccine-site"
      },
      "name" : "NG-Imm Vaccine Site VS",
      "description" : "Vaccine Site",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-NgImmDefaulterFollowUpTaskExample.html"
      }],
      "reference" : {
        "reference" : "Task/NgImmDefaulterFollowUpTaskExample"
      },
      "name" : "NgImmDefaulterFollowUpTaskExample",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-task"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "QuestionnaireResponse"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "QuestionnaireResponse-NgImmDefaulterTrackingResponseTxExample.html"
      }],
      "reference" : {
        "reference" : "QuestionnaireResponse/NgImmDefaulterTrackingResponseTxExample"
      },
      "name" : "NgImmDefaulterTrackingResponseTxExample",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-NgImmDefaulterTrackingTransactionBundleExample.html"
      }],
      "reference" : {
        "reference" : "Bundle/NgImmDefaulterTrackingTransactionBundleExample"
      },
      "name" : "NgImmDefaulterTrackingTransactionBundleExample",
      "description" : "Atomic submission of defaulter tracking response and CHW follow-up Task.",
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Measure"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Measure-NgMeasure-NHMIS-001.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-measure"
      }],
      "reference" : {
        "reference" : "Measure/NgMeasure-NHMIS-001"
      },
      "name" : "NHMIS Monthly Outpatient Attendance Measure",
      "description" : "A simple NHMIS aggregate measure defining the total number of outpatient\nattendances recorded by a reporting health facility during a monthly\nreporting period.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MeasureReport"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MeasureReport-NgMeasureReport-NHMIS-001.html"
      }],
      "reference" : {
        "reference" : "MeasureReport/NgMeasureReport-NHMIS-001"
      },
      "name" : "NHMIS Monthly Outpatient Attendance Measure Report",
      "description" : "A summary MeasureReport containing the total outpatient attendance\nreported by a health facility in Ondo State for July 2026.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-measure-report"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-aefi-manifestation.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-aefi-manifestation"
      },
      "name" : "Nigeria AEFI Manifestations",
      "description" : "Clinical signs, symptoms, and manifestations associated with adverse events following immunization.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-aefi-treatment-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-aefi-treatment-type-vs"
      },
      "name" : "Nigeria AEFI Treatments",
      "description" : "Treatments and interventions used in managing adverse events following immunization.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-aefi-treatment-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-aefi-treatment-vs"
      },
      "name" : "Nigeria AEFI Treatments",
      "description" : "Treatments and interventions used in managing adverse events following immunization.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-alert-category-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-alert-category-cs"
      },
      "name" : "Nigeria Alert Category Code System",
      "description" : "Categories used to classify alerts represented using the Nigeria Alert Flag profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-alert-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-alert-category-vs"
      },
      "name" : "Nigeria Alert Category Value Set",
      "description" : "Categories for alerts represented using the Nigeria Alert Flag profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-alert-code-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-alert-code-cs"
      },
      "name" : "Nigeria Alert Code System",
      "description" : "Common alert types used by Nigerian health information systems and represented using the Nigeria Alert Flag profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-alert-code-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-alert-code-vs"
      },
      "name" : "Nigeria Alert Code Value Set",
      "description" : "Common coded alert messages for the Nigeria Alert Flag profile.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ServiceRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ServiceRequest-NgServiceRequest-001.html"
      }],
      "reference" : {
        "reference" : "ServiceRequest/NgServiceRequest-001"
      },
      "name" : "Nigeria ANC Referral Service Request Example",
      "description" : "An urgent referral request for a pregnant patient attending antenatal\ncare in Ondo State to receive specialist assessment for high blood pressure.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-service-request"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Questionnaire"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Questionnaire-NgAncQuestionnaire-001.html"
      },
      {
        "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-ImplementationGuide.definition.resource.profile",
        "valueCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-questionnaire"
      }],
      "reference" : {
        "reference" : "Questionnaire/NgAncQuestionnaire-001"
      },
      "name" : "Nigeria Antenatal Care Questionnaire",
      "description" : "A simple antenatal care questionnaire for recording registration,\npregnancy history, current pregnancy information, vital signs, and\nbasic clinical assessment during an ANC visit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-observation-code.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-observation-code"
      },
      "name" : "Nigeria Core Observation Codes",
      "description" : "Local codes used to identify Nigeria Core observations that do not\nhave an appropriate code in an established terminology.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-defaulter-follow-up-method.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-defaulter-follow-up-method"
      },
      "name" : "Nigeria Defaulter Follow-up Methods",
      "description" : "Methods used to contact or trace immunization defaulters.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-stock-administration-up-method.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-stock-administration-up-method"
      },
      "name" : "Nigeria Defaulter Follow-up Methods",
      "description" : "Methods used to contact or trace immunization defaulters.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-immunization-indicator-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-immunization-indicator-vs"
      },
      "name" : "Nigeria Defaulter Follow-up Methods",
      "description" : "Methods used to contact or trace immunization defaulters.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-report-stratifier-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-report-stratifier-vs"
      },
      "name" : "Nigeria Defaulter Follow-up Methods",
      "description" : "Methods used to contact or trace immunization defaulters.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-immunization-report-category-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-immunization-report-category-vs"
      },
      "name" : "Nigeria Defaulter Follow-up Methods",
      "description" : "Methods used to contact or trace immunization defaulters.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-defaulter-follow-up-outcome.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-defaulter-follow-up-outcome"
      },
      "name" : "Nigeria Defaulter Follow-up Outcomes",
      "description" : "Outcomes of immunization defaulter follow-up activities.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-defaulter-tracking-status.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-defaulter-tracking-status"
      },
      "name" : "Nigeria Defaulter Tracking Status",
      "description" : "Statuses used to manage clients identified as immunization defaulters.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "DiagnosticReport"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "DiagnosticReport-NgDiagnosticReportExample.html"
      }],
      "reference" : {
        "reference" : "DiagnosticReport/NgDiagnosticReportExample"
      },
      "name" : "Nigeria Diagnostic Report Example",
      "description" : "An example final laboratory report for a full blood count test.\nThe referenced resources represent resources held on the Nigeria\nCore testing sandbox.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-diagnostic-report"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-NgInsurerOrganization-001.html"
      }],
      "reference" : {
        "reference" : "Organization/NgInsurerOrganization-001"
      },
      "name" : "Nigeria Health Insurance Organization Example",
      "description" : "An example health maintenance organization providing health insurance\ncoverage in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-insurer-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-NgProviderOrganization-001.html"
      }],
      "reference" : {
        "reference" : "Organization/NgProviderOrganization-001"
      },
      "name" : "Nigeria Healthcare Provider Organization Example",
      "description" : "An example healthcare provider organization representing a hospital\nlocated in Akure, Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-provider-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgHivDiagnosisToICD11.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgHivDiagnosisToICD11"
      },
      "name" : "Nigeria HIV Diagnoses to ICD-11 MMS",
      "description" : "Directional mapping from explicit Nigeria HIV opportunistic-infection diagnosis concepts to ICD-11 MMS 2026-01.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-diagnosis-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-diagnosis-cs"
      },
      "name" : "Nigeria HIV Diagnosis Codes",
      "description" : "Local HIV programme diagnosis concepts used where a specific opportunistic-infection diagnosis is required.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-diagnosis-concepts-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-diagnosis-concepts-vs"
      },
      "name" : "Nigeria HIV Diagnosis Concepts",
      "description" : "Explicit Nigeria HIV local diagnoses used for ICD-11 classification mapping.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-diagnosis-icd11-concepts-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-diagnosis-icd11-concepts-vs"
      },
      "name" : "Nigeria HIV ICD-11 Diagnosis Concepts",
      "description" : "ICD-11 MMS target concepts used by the Nigeria HIV diagnosis ConceptMap.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ConceptMap"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ConceptMap-NgHivLocalToWHOHiv.html"
      }],
      "reference" : {
        "reference" : "ConceptMap/NgHivLocalToWHOHiv"
      },
      "name" : "Nigeria HIV Local Concepts to WHO SMART HIV",
      "description" : "Directional mapping from selected Nigeria HIV local programme concepts to WHO SMART HIV 1.0.0 concepts.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Flag"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Flag-NgFlag-001.html"
      }],
      "reference" : {
        "reference" : "Flag/NgFlag-001"
      },
      "name" : "Nigeria Immunization Alert Flag Example",
      "description" : "An active immunization alert indicating that a child in Ondo State\nis overdue for the third dose of the pentavalent vaccine.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-flag"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "DocumentReference"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "DocumentReference-NgDocuments-001.html"
      }],
      "reference" : {
        "reference" : "DocumentReference/NgDocuments-001"
      },
      "name" : "Nigeria Immunization Document Example",
      "description" : "An example DocumentReference indexing a patient's immunization\nrecord created during an encounter in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-documents"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Provenance"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Provenance-NgProvenance-001.html"
      }],
      "reference" : {
        "reference" : "Provenance/NgProvenance-001"
      },
      "name" : "Nigeria Lightweight Provenance Example",
      "description" : "A lightweight provenance record showing that a practitioner created\na medication request on behalf of a healthcare provider organization.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-provenance"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-who-hiv-concepts-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-who-hiv-concepts-cs"
      },
      "name" : "Nigeria Local WHO HIV Concepts",
      "description" : "Local Nigeria CodeSystem containing the subset of WHO SMART HIV concept codes used by the Nigeria HIV terminology mappings. Code values are preserved exactly from the supplied WHO HIV concept list. Full concepts can be found here: https://smart.who.int/hiv/CodeSystem-HIVConcepts.htmlhttps://smart.who.int/hiv/CodeSystem-HIVConcepts.html",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-NgMedicationRequest-001.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/NgMedicationRequest-001"
      },
      "name" : "Nigeria Medication Request Example",
      "description" : "An active outpatient medication request for paracetamol prescribed\nto a patient during a clinical encounter in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication-request"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationStatement-NgMedicationStatement-001.html"
      }],
      "reference" : {
        "reference" : "MedicationStatement/NgMedicationStatement-001"
      },
      "name" : "Nigeria Medication Statement Example",
      "description" : "An active medication statement documenting that a patient reports\ntaking paracetamol during an outpatient encounter in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-medication-statement"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-missed-vaccination-reason.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-missed-vaccination-reason"
      },
      "name" : "Nigeria Missed Vaccination Reasons",
      "description" : "Reasons why a client did not receive a scheduled vaccine dose.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Library"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Library-NgHivArtReportLogic.html"
      }],
      "reference" : {
        "reference" : "Library/NgHivArtReportLogic"
      },
      "name" : "Nigeria NHMIS Monthly CQL Demonstration Library",
      "description" : "Demonstration patient-based outpatient attendance and female attendee criteria for an NHMIS Measure.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Library"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Library-NgImmReportLogic.html"
      }],
      "reference" : {
        "reference" : "Library/NgImmReportLogic"
      },
      "name" : "Nigeria NHMIS Monthly CQL Demonstration Library",
      "description" : "Demonstration patient-based outpatient attendance and female attendee criteria for an NHMIS Measure.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Library"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Library-NgNHMISMonthlyLogic.html"
      }],
      "reference" : {
        "reference" : "Library/NgNHMISMonthlyLogic"
      },
      "name" : "Nigeria NHMIS Monthly CQL Demonstration Library",
      "description" : "Demonstration patient-based outpatient attendance and female attendee criteria for an NHMIS Measure.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Library"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Library-NgTbReportLogic.html"
      }],
      "reference" : {
        "reference" : "Library/NgTbReportLogic"
      },
      "name" : "Nigeria NHMIS Monthly CQL Demonstration Library",
      "description" : "Demonstration patient-based outpatient attendance and female attendee criteria for an NHMIS Measure.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Invoice"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Invoice-NgInvoice-001.html"
      }],
      "reference" : {
        "reference" : "Invoice/NgInvoice-001"
      },
      "name" : "Nigeria Pharmacy Dispensing Invoice Example",
      "description" : "An issued pharmacy invoice for medicines dispensed to a patient\nduring an encounter in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-invoice"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Task"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Task-NgTask-001.html"
      }],
      "reference" : {
        "reference" : "Task/NgTask-001"
      },
      "name" : "Nigeria Referral Task Example",
      "description" : "A simple task assigning an antenatal referral request to a receiving\nhealthcare organization in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-task"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-who-hiv-concepts-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-who-hiv-concepts-vs"
      },
      "name" : "Nigeria Relevant WHO HIV Concepts",
      "description" : "Distinct locally represented WHO SMART HIV concepts used in Nigeria HIV terminology mappings. Membership is drawn from the Nigeria Local WHO HIV Concepts CodeSystem.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-vaccine-preventable-disease.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-vaccine-preventable-disease"
      },
      "name" : "Nigeria Vaccine Preventable Diseases",
      "description" : "Diseases targeted by vaccines included in the Nigeria immunization program.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Specimen"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Specimen-NgSpecimen-001.html"
      }],
      "reference" : {
        "reference" : "Specimen/NgSpecimen-001"
      },
      "name" : "Nigeria Venous Blood Specimen Example",
      "description" : "A venous blood specimen collected from a patient during a laboratory\nencounter in Ondo State.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-specimen"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-nutritional-screening-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-nutritional-screening-result-vs"
      },
      "name" : "Nutritional Screening Result",
      "description" : "Nutritional Screening Result",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-nutritional-screening-result-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-nutritional-screening-result-cs"
      },
      "name" : "Nutritional Screening Result Codes",
      "description" : "Codes used for representing the patient's nutritional screening result.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-nutritional-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-nutritional-status-vs"
      },
      "name" : "Nutritional Status",
      "description" : "Nutritional Status",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-nutritional-suppliments-provided-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-nutritional-suppliments-provided-vs"
      },
      "name" : "Nutritional Suppliments Provided",
      "description" : "Nutritional Suppliments Provided",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-nutritional-suppliments-provided-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-nutritional-suppliments-provided-cs"
      },
      "name" : "Nutritional Suppliments Provided Codes",
      "description" : "Code used for representing the patient's nutritional suppliments provided.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-Patient-Chika-Okafor.html"
      }],
      "reference" : {
        "reference" : "Patient/Patient-Chika-Okafor"
      },
      "name" : "Patient - Chika Okafor",
      "description" : "Patient with Emergency situation (Welding Supervisor)",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-patient-functional-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-patient-functional-status-vs"
      },
      "name" : "Patient Functional Status",
      "description" : "Patient Functional Status",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-period-of-hiv-exposure-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-period-of-hiv-exposure-vs"
      },
      "name" : "Period of HIV Exposure",
      "description" : "Codes used for indicating the period when last the individual was exposed to HIV.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-pregnancy-place-of-delivery-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-pregnancy-place-of-delivery-vs"
      },
      "name" : "Place Of Delivery",
      "description" : "Codes used for representing place of delivery.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-pregnancy-expected-delivery-date-method-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-pregnancy-expected-delivery-date-method-vs"
      },
      "name" : "Pregnancy EDD Method",
      "description" : "Expected Delivery Date Method",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationPregnancyEddExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationPregnancyEddExample"
      },
      "name" : "Pregnancy Expected Delivery Date Example",
      "description" : "An example estimated delivery date recorded during an antenatal visit.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-pregnancy-edd"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-pregnancies-coutcome-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-pregnancies-coutcome-vs"
      },
      "name" : "Pregnancy Outcome - IPS",
      "description" : "IPS Pregnancies Outcome",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationPregnancyOutcomeExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationPregnancyOutcomeExample"
      },
      "name" : "Pregnancy Outcome Observation Example",
      "description" : "An example recording a live-birth pregnancy outcome.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-pregnancy-outcome"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationPregnancyStatusExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationPregnancyStatusExample"
      },
      "name" : "Pregnancy Status Observation Example",
      "description" : "An example positive pregnancy-status observation linked to an estimated delivery-date observation.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-pregnancy-status"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-presenting-symptoms-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-presenting-symptoms-vs"
      },
      "name" : "Presenting Symptoms",
      "description" : "Codes used for representing the symptoms currently being experienced by the patient.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-NgPatient-001-Pseudo.html"
      }],
      "reference" : {
        "reference" : "Patient/NgPatient-001-Pseudo"
      },
      "name" : "Pseudonymized Ng Patient (MNCH Referral)",
      "description" : "NIS ISO/TR 25237-compliant pseudonymized equivalent of NgPatient-001. Direct identifiers removed; stable pseudonym retained for controlled re-linkage.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-patient"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-NgPractitioner-001-Pseudo.html"
      }],
      "reference" : {
        "reference" : "Practitioner/NgPractitioner-001-Pseudo"
      },
      "name" : "Pseudonymized Ng Practitioner (MNCH)",
      "description" : "ISO 25237-compliant pseudonymization of NgPractitioner-001; direct identifiers suppressed, linkage via controlled pseudonym.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "RelatedPerson"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "RelatedPerson-NgRelatedPerson-003-Pseudo.html"
      }],
      "reference" : {
        "reference" : "RelatedPerson/NgRelatedPerson-003-Pseudo"
      },
      "name" : "Pseudonymized Ng RelatedPerson (Brother)",
      "description" : "ISO 25237-compliant pseudonymization of NgRelatedPerson-003; direct identifiers suppressed, linkage via pseudonymized patient.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-related-person"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationResultsRadiologyExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationResultsRadiologyExample"
      },
      "name" : "Radiology Result Observation Example",
      "description" : "An example overall conclusion from a two-view chest radiograph.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-results-radiology"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-reasons-for-poor-arv-adherence-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-reasons-for-poor-arv-adherence-vs"
      },
      "name" : "Reasons For Poor ARV Adherence",
      "description" : "Codes used for representing the reasons for poor ARV adherence.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-hiv-referral-reason-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-hiv-referral-reason-vs"
      },
      "name" : "Referral Reason",
      "description" : "Codes used for representing the reason for referral.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-results-laboratory-pathology-observation-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-results-laboratory-pathology-observation-vs"
      },
      "name" : "Results Laboratory/Pathology Observation - IPS",
      "description" : "Value Set Definition: LOINC {STATUS in {ACTIVE}, CLASSTYPE in {Laboratory class (1)}, CLASS exclude {LP62148-9 (NR STATS), LP175679-2 (H&P.HX.LAB), LP7785-1 (CHALSKIN), LP94892-4 (LABORDERS)}}",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-results-radiology-component-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-results-radiology-component-vs"
      },
      "name" : "Results Radiology Component - IPS",
      "description" : "Value set including SNOMED CT, LOINC and DICOM concepts for textual reports, measurements, and other radiology components",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-results-radiology-observations-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-results-radiology-observations-vs"
      },
      "name" : "Results Radiology Observation - IPS",
      "description" : "Value Set Definition: \nLOINC {STATUS in {ACTIVE}, CLASS in LP29684-5 (\\\"RAD\\\")}",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-results-specimen-collection-method-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-results-specimen-collection-method-vs"
      },
      "name" : "Results Specimen Collection Method - IPS",
      "description" : "IPS Specimen collection method codes value set.  This value set includes codes from SNOMED CT®: all descendants or self of 129316008 \\|Aspiration - action (qualifier value)\\|; all descendants or self of 129314006 \\|Biopsy - action (qualifier value)\\|; all descendants or self of 129300006 \\|Puncture - action (qualifier value)\\|; all descendants or self of 129304002 \\|Excision - action (qualifier value)\\|; all descendants or self of 129323009 \\|Scraping - action (qualifier value)\\|; all descendants or self of 73416001 \\|Urine specimen collection, clean catch (procedure)\\|; all descendants or self of 225113003 \\|Timed urine collection (procedure)\\|; all descendants or self of 70777001 \\|Urine specimen collection, catheterized (procedure)\\|; all descendants or self of 386089008 \\|Collection of coughed sputum (procedure)\\|; all descendants or self of 278450005 \\|Finger-prick sampling (procedure)\\|",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-results-specimen-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-results-specimen-type-vs"
      },
      "name" : "Results Specimen Type",
      "description" : "Specimen Type codes value set.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-results-status-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-results-status-vs"
      },
      "name" : "Results Status Codes - IPS",
      "description" : "IPS Observation status codes allowable for results.  This value set includes all observation status codes except \\\"entered-in-error\\\" from http://hl7.org/fhir/observation-status.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-Organization-PortHarcourt-Hospital.html"
      }],
      "reference" : {
        "reference" : "Organization/Organization-PortHarcourt-Hospital"
      },
      "name" : "Service Hospital",
      "description" : "Port Harcourt Emergency Hospital.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-provider-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "OperationDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "OperationDefinition-submit-ng-report.html"
      }],
      "reference" : {
        "reference" : "OperationDefinition/submit-ng-report"
      },
      "name" : "Submit Nigeria Core Measure Report",
      "description" : "Submits a Nigeria Core MeasureReport for validation and processing by the\nreceiving reporting service.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-target-population-category-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-target-population-category-cs"
      },
      "name" : "Target Population Category Codes",
      "description" : "Codes used for representing the patient's target population category",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-active-tb-diagnosis-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-active-tb-diagnosis-vs"
      },
      "name" : "TB Active TB Diagnosis Codes",
      "description" : "A list of codes describing whether the patient is infected with active TB.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-tpt-alternate-prophylaxis-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-tpt-alternate-prophylaxis-type-vs"
      },
      "name" : "TB Alternate TPT Prophylaxis Type Codes ValueSet",
      "description" : "A list of codes describing the alternate TPT prophylaxis types to INH.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-diagnostic-test-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-diagnostic-test-result-vs"
      },
      "name" : "TB Diagnostic Test Result Codes ValueSet",
      "description" : "A list of codes describing a TB diagnostic test result.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-tb-tpt-eligibility-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-tb-tpt-eligibility-status-cs"
      },
      "name" : "TB Eligility Status for TPT Codes",
      "description" : "Observation codes used for indicating whether the patient is eligible for TPT.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-month-ordinals-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-month-ordinals-vs"
      },
      "name" : "TB Month Ordinal Codes",
      "description" : "A list of codes indicating the month ordinals.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-tpt-reason-not-eligibile-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-tpt-reason-not-eligibile-vs"
      },
      "name" : "TB Reason Not Eligible for TPT Codes",
      "description" : "A list of codes used for indicating the reason why the patient is not eligible for TPT.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-tb-screening-diagnostic-test-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-tb-screening-diagnostic-test-type-cs"
      },
      "name" : "TB Screening Diagnostic Test Type Codes CodeSystem",
      "description" : "A list of codes describing the types of diagnostic tests that can be peformed on the specimen taken during TB screening.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-screening-diagnostic-test-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-screening-diagnostic-test-type-vs"
      },
      "name" : "TB Screening Diagnostic Test Type Codes ValueSet",
      "description" : "A list of codes describing the types of diagnostic tests that can be peformed on the specimen taken during TB screening.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-screening-result-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-screening-result-vs"
      },
      "name" : "TB Screening Result Codes ValueSet",
      "description" : "A list of codes describing the result of the TB Screening.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-screening-specimen-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-screening-specimen-type-vs"
      },
      "name" : "TB Screening Specimen Type Codes ValueSet",
      "description" : "A list of codes describing the specimen types that can be taken during TB Screening for the laboratory examination.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-screening-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-screening-type-vs"
      },
      "name" : "TB Screening Type Codes ValueSet",
      "description" : "A list of codes describing the Type of TB Screening.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-tb-tpt-alternate-follow-up-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-tb-tpt-alternate-follow-up-cs"
      },
      "name" : "TB TPT Alternate Follow-Up CodeSystem",
      "description" : "A code indicating that the follow-up is for an alternate TPT prophylaxis.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-tpt-prophylaxis-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-tpt-prophylaxis-vs"
      },
      "name" : "TB TPT Prophylaxis Codes For Medication Requests ValueSet",
      "description" : "A list of codes describing the different codes used during a request for TPT medication.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-tpt-prophylaxis-type-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-tpt-prophylaxis-type-vs"
      },
      "name" : "TB TPT Prophylaxis Type Codes",
      "description" : "A list of codes describing the TPT prophylaxis type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-tb-tpt-prophylaxis-type-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-tb-tpt-prophylaxis-type-cs"
      },
      "name" : "TB TPT Prophylaxis Type Codes",
      "description" : "A list of codes describing the TPT prophylaxis type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-treatment-outcome-vs.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-treatment-outcome-vs"
      },
      "name" : "TB Treatment Outcome Codes",
      "description" : "A list of codes indicating the status of the treatment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "ValueSet"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "ValueSet-ng-tb-treatment-status-value-set.html"
      }],
      "reference" : {
        "reference" : "ValueSet/ng-tb-treatment-status-value-set"
      },
      "name" : "TB Treatment Status Codes CodeSystem",
      "description" : "A list of codes describing the status of TB treatment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-tb-treatment-status-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-tb-treatment-status-cs"
      },
      "name" : "TB Treatment Status Codes CodeSystem",
      "description" : "A list of codes describing the status of TB treatment.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-NgObservationTobaccoUseExample.html"
      }],
      "reference" : {
        "reference" : "Observation/NgObservationTobaccoUseExample"
      },
      "name" : "Tobacco Smoking Status Observation Example",
      "description" : "An example indicating that the patient has never smoked tobacco.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-observation-tobacco-use"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-NgPractitioner-006-Doctor.html"
      }],
      "reference" : {
        "reference" : "Practitioner/NgPractitioner-006-Doctor"
      },
      "name" : "Triage Nurse",
      "description" : "Triage Nurse used in Claims check",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Practitioner"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Practitioner-NgPractitioner-005-nurse.html"
      }],
      "reference" : {
        "reference" : "Practitioner/NgPractitioner-005-nurse"
      },
      "name" : "Triage Nurse",
      "description" : "Triage Nurse used in Claims check",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-practitioner"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Organization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Organization-Organization-Truth-HMO.html"
      }],
      "reference" : {
        "reference" : "Organization/Organization-Truth-HMO"
      },
      "name" : "Truth HMO",
      "description" : "Truth Health Management Organization.",
      "exampleCanonical" : "https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-insurer-organization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "OperationDefinition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "OperationDefinition-verify-certificate.html"
      }],
      "reference" : {
        "reference" : "OperationDefinition/verify-certificate"
      },
      "name" : "Verify Nigeria Core Certificate",
      "description" : "Verifies the authenticity and integrity of a certificate represented by\nthe DocumentReference on which the operation is invoked.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-hiv-who-stage-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-hiv-who-stage-cs"
      },
      "name" : "WHO Stage Codes",
      "description" : "Code used for representing the patient's WHO stage.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-ng-yes-no-cs.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/ng-yes-no-cs"
      },
      "name" : "Yes/No Codes",
      "description" : "Yes/No Codes Represented as Boolean.",
      "exampleBoolean" : false
    }],
    "page" : {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
        "valueUrl" : "toc.html"
      }],
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "generation" : "html",
      "page" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "index.html"
        }],
        "nameUrl" : "index.html",
        "title" : "Home",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "general.html"
        }],
        "nameUrl" : "general.html",
        "title" : "General Requirements",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "security.html"
        }],
        "nameUrl" : "security.html",
        "title" : "Security",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "clinical-notes.html"
        }],
        "nameUrl" : "clinical-notes.html",
        "title" : "Clinical Notes",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "provenance.html"
        }],
        "nameUrl" : "provenance.html",
        "title" : "Basic Provenance",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "nhmis.html"
        }],
        "nameUrl" : "nhmis.html",
        "title" : "Relationship with NHMIS-DHIS2",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "registries.html"
        }],
        "nameUrl" : "registries.html",
        "title" : "Registries & Shared Services",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "other-igs.html"
        }],
        "nameUrl" : "other-igs.html",
        "title" : "Relationship with other IGs",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "hiv.html"
        }],
        "nameUrl" : "hiv.html",
        "title" : "HIV",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "hiv-artefacts.html"
        }],
        "nameUrl" : "hiv-artefacts.html",
        "title" : "HIV Programme Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "tb.html"
        }],
        "nameUrl" : "tb.html",
        "title" : "TB",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "tb-artefacts.html"
        }],
        "nameUrl" : "tb-artefacts.html",
        "title" : "TB FHIR Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "malaria.html"
        }],
        "nameUrl" : "malaria.html",
        "title" : "Malaria",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "malaria-artefacts.html"
        }],
        "nameUrl" : "malaria-artefacts.html",
        "title" : "Malaria FHIR Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "echis.html"
        }],
        "nameUrl" : "echis.html",
        "title" : "Community Health",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "echis-artefacts.html"
        }],
        "nameUrl" : "echis-artefacts.html",
        "title" : "eCHIS FHIR Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "mnch.html"
        }],
        "nameUrl" : "mnch.html",
        "title" : "MNCH",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "mnch-artefacts.html"
        }],
        "nameUrl" : "mnch-artefacts.html",
        "title" : "MNCH FHIR Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "immunization.html"
        }],
        "nameUrl" : "immunization.html",
        "title" : "Immunization DAK",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "immunization-artefacts.html"
        }],
        "nameUrl" : "immunization-artefacts.html",
        "title" : "Immunization FHIR Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "referral-artefacts.html"
        }],
        "nameUrl" : "referral-artefacts.html",
        "title" : "Referral",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "laboratory-imaging-artefacts.html"
        }],
        "nameUrl" : "laboratory-imaging-artefacts.html",
        "title" : "Laboratory-Imaging",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "reports-artefacts.html"
        }],
        "nameUrl" : "reports-artefacts.html",
        "title" : "Reporting & Aalytics",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "ng-ps.html"
        }],
        "nameUrl" : "ng-ps.html",
        "title" : "NG Patient Summary",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "terminology-artefacts.html"
        }],
        "nameUrl" : "terminology-artefacts.html",
        "title" : "Terminology Artefacts",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "downloads.html"
        }],
        "nameUrl" : "downloads.html",
        "title" : "Downloads",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "change-log.html"
        }],
        "nameUrl" : "change-log.html",
        "title" : "Change Logs & Versioning",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "roadmap.html"
        }],
        "nameUrl" : "roadmap.html",
        "title" : "Roadmap",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "api-exchange.html"
        }],
        "nameUrl" : "api-exchange.html",
        "title" : "API & Swagger",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "verifiable-digital-health-certificate.html"
        }],
        "nameUrl" : "verifiable-digital-health-certificate.html",
        "title" : "Verifiable Digital Health Certificate",
        "generation" : "markdown"
      },
      {
        "extension" : [{
          "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-page-name",
          "valueUrl" : "functional-non-functional.html"
        }],
        "nameUrl" : "functional-non-functional.html",
        "title" : "EMR Functional and Non-Functional Requirements",
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "template/config"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
