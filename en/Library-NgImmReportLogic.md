# Nigeria Immunization Monthly Report Demonstration Library - Nigeria Core - FHIR Implementation Guide v0.1.0

## Library: Nigeria Immunization Monthly Report Demonstration Library (Experimental) 

* Metadata: Title
  * ?: Nigeria Immunization Monthly Report Demonstration Library
* Metadata: Version
  * ?: 0.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113884.3.9944.1.28.2
* Metadata: Status
  * ?: Draft
* Metadata: Experimental
  * ?: true
* Metadata: Jurisdiction
  * ?: Nigeria
* Metadata: Steward (Publisher)
  * ?: NDHI
* Metadata: Steward Contact
  * ?: NDHI
* Metadata: Description
  * ?: Demonstration patient-based outpatient attendance and female attendee criteria for an Immunization Measure.
* Metadata: Type
  * ?: [http://terminology.hl7.org/CodeSystem/library-type](http://terminology.hl7.org/7.5.0/CodeSystem-library-type.html)#logic-library
* Metadata:  Parameters
* Metadata: Parameter
  * ?: None
* Metadata: Library Content
* Metadata: CQL Content
  * ?:  ````library NgNHMISMonthlyLogic version '1.0.0' using FHIR version '4.0.1' include FHIRHelpers version '4.0.1' called FHIRHelpers parameter "Measurement Period" Interval<DateTime> context Patient // Illustrative logic only: completed outpatient encounters associated with a patient. define "Completed Outpatient Encounters": [Encounter] E where E.status.value = 'finished' and E.class.code.value = 'AMB' and E.period.start.value during "Measurement Period" // Counts patients who have at least one qualifying encounter, NOT encounter visits. define "Initial Population": exists ("Completed Outpatient Encounters") define "Denominator": "Initial Population" // Demonstration of a sex-disaggregated proportion among outpatient attendees. define "Numerator": "Denominator" and Patient.gender.value = 'female' // Separate standalone definition suitable for a patient demographic example. define "Active Female Patient": Patient.active.value = true and Patient.gender.value = 'female' ````
* Metadata: Generated using version 0.5.8 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "Library",
  "id" : "NgImmReportLogic",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Library/NgImmReportLogic",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.28.2"
  }],
  "version" : "0.1.0",
  "name" : "NgImmReportLogic",
  "title" : "Nigeria Immunization Monthly Report Demonstration Library",
  "status" : "draft",
  "experimental" : true,
  "type" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/library-type",
      "code" : "logic-library"
    }]
  },
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Demonstration patient-based outpatient attendance and female attendee criteria for an Immunization Measure.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "content" : [{
    "contentType" : "text/cql",
    "data" : "bGlicmFyeSBOZ05ITUlTTW9udGhseUxvZ2ljIHZlcnNpb24gJzEuMC4wJwoKdXNpbmcgRkhJUiB2ZXJzaW9uICc0LjAuMScKaW5jbHVkZSBGSElSSGVscGVycyB2ZXJzaW9uICc0LjAuMScgY2FsbGVkIEZISVJIZWxwZXJzCgpwYXJhbWV0ZXIgIk1lYXN1cmVtZW50IFBlcmlvZCIgSW50ZXJ2YWw8RGF0ZVRpbWU+Cgpjb250ZXh0IFBhdGllbnQKCi8vIElsbHVzdHJhdGl2ZSBsb2dpYyBvbmx5OiBjb21wbGV0ZWQgb3V0cGF0aWVudCBlbmNvdW50ZXJzIGFzc29jaWF0ZWQgd2l0aCBhIHBhdGllbnQuCmRlZmluZSAiQ29tcGxldGVkIE91dHBhdGllbnQgRW5jb3VudGVycyI6CiAgW0VuY291bnRlcl0gRQogICAgd2hlcmUgRS5zdGF0dXMudmFsdWUgPSAnZmluaXNoZWQnCiAgICAgIGFuZCBFLmNsYXNzLmNvZGUudmFsdWUgPSAnQU1CJwogICAgICBhbmQgRS5wZXJpb2Quc3RhcnQudmFsdWUgZHVyaW5nICJNZWFzdXJlbWVudCBQZXJpb2QiCgovLyBDb3VudHMgcGF0aWVudHMgd2hvIGhhdmUgYXQgbGVhc3Qgb25lIHF1YWxpZnlpbmcgZW5jb3VudGVyLCBOT1QgZW5jb3VudGVyIHZpc2l0cy4KZGVmaW5lICJJbml0aWFsIFBvcHVsYXRpb24iOgogIGV4aXN0cyAoIkNvbXBsZXRlZCBPdXRwYXRpZW50IEVuY291bnRlcnMiKQoKZGVmaW5lICJEZW5vbWluYXRvciI6CiAgIkluaXRpYWwgUG9wdWxhdGlvbiIKCi8vIERlbW9uc3RyYXRpb24gb2YgYSBzZXgtZGlzYWdncmVnYXRlZCBwcm9wb3J0aW9uIGFtb25nIG91dHBhdGllbnQgYXR0ZW5kZWVzLgpkZWZpbmUgIk51bWVyYXRvciI6CiAgIkRlbm9taW5hdG9yIiBhbmQgUGF0aWVudC5nZW5kZXIudmFsdWUgPSAnZmVtYWxlJwoKLy8gU2VwYXJhdGUgc3RhbmRhbG9uZSBkZWZpbml0aW9uIHN1aXRhYmxlIGZvciBhIHBhdGllbnQgZGVtb2dyYXBoaWMgZXhhbXBsZS4KZGVmaW5lICJBY3RpdmUgRmVtYWxlIFBhdGllbnQiOgogIFBhdGllbnQuYWN0aXZlLnZhbHVlID0gdHJ1ZSBhbmQgUGF0aWVudC5nZW5kZXIudmFsdWUgPSAnZmVtYWxlJwo="
  }]
}

```
