# NHMIS Monthly Outpatient Attendance Proportion Report - Nigeria Core - FHIR Implementation Guide v0.1.0

## Example MeasureReport: NHMIS Monthly Outpatient Attendance Proportion Report

Profile: [NG Measure Report](StructureDefinition-ng-measure-report.md)

**status**: Complete

**type**: Summary

**measure**: [NHMIS Monthly Outpatient Attendance Measure](Measure-NgMeasure-NHMIS-001.md)

**date**: 2026-08-03 09:00:00+0100

**reporter**: [Nkiru Okeke (https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-pcn-cs#PCN-45231)](Practitioner-NgPractitioner-002.md)

**period**: 2026-07-01 00:00:00+0100 --> 2026-07-31 23:59:59+0100

> **group**
> **population**
> **id**initial-population
**code**: Initial Population**count**: 100

> **population**
> **id**denominator
**code**: Denominator**count**: 100

> **population**
> **id**numerator
**code**: Numerator**count**: 85
**measureScore**: 0.85



## Resource Content

```json
{
  "resourceType" : "MeasureReport",
  "id" : "NgMeasureReport-NHMIS-001",
  "meta" : {
    "profile" : ["https://fhir-ig.digitalhealth.gov.ng/StructureDefinition/ng-measure-report"]
  },
  "status" : "complete",
  "type" : "summary",
  "measure" : "https://fhir-ig.digitalhealth.gov.ng/Measure/NgMeasure-NHMIS-001",
  "date" : "2026-08-03T09:00:00+01:00",
  "reporter" : {
    "reference" : "Practitioner/NgPractitioner-002"
  },
  "period" : {
    "start" : "2026-07-01T00:00:00+01:00",
    "end" : "2026-07-31T23:59:59+01:00"
  },
  "group" : [{
    "population" : [{
      "id" : "initial-population",
      "code" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/measure-population",
          "code" : "initial-population"
        }]
      },
      "count" : 100
    },
    {
      "id" : "denominator",
      "code" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/measure-population",
          "code" : "denominator"
        }]
      },
      "count" : 100
    },
    {
      "id" : "numerator",
      "code" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/measure-population",
          "code" : "numerator"
        }]
      },
      "count" : 85
    }],
    "measureScore" : {
      "value" : 0.85
    }
  }]
}

```
