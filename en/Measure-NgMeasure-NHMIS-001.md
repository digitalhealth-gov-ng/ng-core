# NHMIS Monthly Outpatient Attendance Measure - Nigeria Core - FHIR Implementation Guide v0.1.0

## Measure: NHMIS Monthly Outpatient Attendance Measure 

* Metadata: Title
  * ?: NHMIS Monthly Outpatient Attendance Measure
* Metadata: Version
  * ?: 0.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113884.3.9944.1.29.1
* Metadata: Effective Period
  * ?: 2026-01-01 through 2026-12-31
* Metadata: Jurisdiction
  * ?: Nigeria
* Metadata: Steward (Publisher)
  * ?: NDHI
* Metadata: Steward Contact
  * ?: NDHI
* Metadata: Description
  * ?: A simple NHMIS aggregate measure defining the total number of outpatient attendances recorded by a reporting health facility during a monthly reporting period.
* Metadata: Measure Scoring
  * ?: Proportion
* Metadata:  Contents
  * ?: **[Metadata](#metadata)****[Contents](#contents)****[Measure Rates (Groups)](#measure-rates)****[Supplemental Data](#supplemental-data)****[Measure Logic](#measure-logic)****[Population Criteria](#population-criteria)****[Logic Definitions](#definitions)****[Terminology](#terminology)****[Dependencies](#dependencies)****[Data Requirements](#data-requirements)**
* Metadata:  Measure Rates (Groups)
* Metadata: Measure Rate (Group)
* Metadata: Summary
  * ?: The ratio of patients who received outpatient services during the reporting period.
* Metadata: Initial Population
  * ?: **ID**: initial-population**Criteria**:[Initial Population](#grp-initial-population)
* Metadata: Denominator
  * ?: **ID**: denominator**Criteria**:[Denominator](#grp-denominator)
* Metadata: Numerator
  * ?: **ID**: numerator**Criteria**:[Numerator](#grp-numerator)
* Metadata:  Supplemental Data Elements
* Metadata:  Measure Logic
* Metadata: Primary Library
  * ?: [Example NHMIS Measure Logic](Library-ExampleMeasureLogic.md)
* Metadata:  Population Criteria
* Metadata: Measure Rate (Group)
* Metadata: Initial Population
* Metadata:  ````define "Initial Population": true````[**Definition**](#examplemeasurelogic-initial-population)
* Metadata: Denominator
* Metadata:  ````define "Denominator": "Initial Population"````[**Definition**](#examplemeasurelogic-denominator)
* Metadata: Numerator
* Metadata:  ````define "Numerator": exists ( [Encounter] E where E.status.value = 'finished' and E.class.code.value = 'AMB' and E.period.start.value in "Measurement Period" )````[**Definition**](#examplemeasurelogic-numerator)
* Metadata:  Logic Definitions
* Metadata: Logic Definition
  * ?: **Library Name:**ExampleMeasureLogic
* Metadata:  ````define "Numerator": exists ( [Encounter] E where E.status.value = 'finished' and E.class.code.value = 'AMB' and E.period.start.value in "Measurement Period" )````
* Metadata: Logic Definition
  * ?: **Library Name:**ExampleMeasureLogic
* Metadata:  ````define "Initial Population": true````
* Metadata: Logic Definition
  * ?: **Library Name:**ExampleMeasureLogic
* Metadata:  ````define "Denominator": "Initial Population"````
* Metadata:  Terminology
* Metadata: Terminology
  * ?: None
* Metadata:  Dependencies
* Metadata: Dependency
  * ?: **Description**: FHIR model information**Resource**:[http://hl7.org/fhir/uv/cql/Library/FHIR-ModelInfo|4.0.1](http://hl7.org/fhir/uv/cql/STU2/Library-FHIR-ModelInfo.html)**Canonical URL**:http://hl7.org/fhir/uv/cql/Library/FHIR-ModelInfo|4.0.1
* Metadata:  Data Requirements
* Metadata: Data Requirement
  * ?: **Type**: Encounter**Profile(s)**:[Encounter](http://hl7.org/fhir/R4/encounter.html)**Must Support Elements**: status, status.value, class, class.code, class.code.value, period, period.start, period.start.value
* Metadata: Generated using version 0.5.8 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "Measure",
  "id" : "NgMeasure-NHMIS-001",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-measure"]
  },
  "contained" : [{
    "resourceType" : "Library",
    "id" : "effective-data-requirements",
    "extension" : [{
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "ExampleMeasureLogic"
      },
      {
        "url" : "name",
        "valueString" : "Numerator"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Numerator\":\n  exists (\n    [Encounter] E\n      where E.status.value = 'finished'\n        and E.class.code.value = 'AMB'\n        and E.period.start.value in \"Measurement Period\"\n  )"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 0
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "ExampleMeasureLogic"
      },
      {
        "url" : "name",
        "valueString" : "Initial Population"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Initial Population\":\n  true"
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 1
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    },
    {
      "extension" : [{
        "url" : "libraryName",
        "valueString" : "ExampleMeasureLogic"
      },
      {
        "url" : "name",
        "valueString" : "Denominator"
      },
      {
        "url" : "statement",
        "valueString" : "define \"Denominator\":\n  \"Initial Population\""
      },
      {
        "url" : "displaySequence",
        "valueInteger" : 2
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/cqf-logicDefinition"
    }],
    "name" : "EffectiveDataRequirements",
    "status" : "active",
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/library-type",
        "code" : "module-definition"
      }]
    },
    "relatedArtifact" : [{
      "type" : "depends-on",
      "display" : "FHIR model information",
      "resource" : "http://hl7.org/fhir/uv/cql/Library/FHIR-ModelInfo|4.0.1"
    }],
    "parameter" : [{
      "name" : "Measurement Period",
      "use" : "in",
      "min" : 0,
      "max" : "1",
      "type" : "Period"
    },
    {
      "name" : "Numerator",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    },
    {
      "name" : "Denominator",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    },
    {
      "name" : "Initial Population",
      "use" : "out",
      "min" : 0,
      "max" : "1",
      "type" : "boolean"
    }],
    "dataRequirement" : [{
      "type" : "Encounter",
      "profile" : ["http://hl7.org/fhir/StructureDefinition/Encounter"],
      "mustSupport" : ["status",
      "status.value",
      "class",
      "class.code",
      "class.code.value",
      "period",
      "period.start",
      "period.start.value"]
    }]
  }],
  "extension" : [{
    "url" : "http://hl7.org/fhir/uv/crmi/StructureDefinition/crmi-effectiveDataRequirements",
    "valueCanonical" : "#effective-data-requirements"
  }],
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Measure/NgMeasure-NHMIS-001",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.29.1"
  }],
  "version" : "0.1.0",
  "name" : "NHMISMonthlyOutpatientAttendance",
  "title" : "NHMIS Monthly Outpatient Attendance Measure",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-08-03",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "A simple NHMIS aggregate measure defining the total number of outpatient\nattendances recorded by a reporting health facility during a monthly\nreporting period.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "effectivePeriod" : {
    "start" : "2026-01-01",
    "end" : "2026-12-31"
  },
  "library" : ["https://fhir-ig.digitalhealth.gov.ng/Library/ExampleMeasureLogic"],
  "scoring" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/measure-scoring",
      "code" : "proportion",
      "display" : "Proportion"
    }]
  },
  "group" : [{
    "description" : "The ratio of patients who received outpatient services during the\nreporting period.",
    "population" : [{
      "id" : "initial-population",
      "code" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/measure-population",
          "code" : "initial-population"
        }]
      },
      "criteria" : {
        "language" : "text/cql-identifier",
        "expression" : "Initial Population"
      }
    },
    {
      "id" : "denominator",
      "code" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/measure-population",
          "code" : "denominator"
        }]
      },
      "criteria" : {
        "language" : "text/cql-identifier",
        "expression" : "Denominator"
      }
    },
    {
      "id" : "numerator",
      "code" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/measure-population",
          "code" : "numerator"
        }]
      },
      "criteria" : {
        "language" : "text/cql-identifier",
        "expression" : "Numerator"
      }
    }]
  }]
}

```
