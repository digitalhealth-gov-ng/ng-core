# Example NHMIS Measure Logic - Nigeria Core - FHIR Implementation Guide v0.1.0

## Library: Example NHMIS Measure Logic (Experimental) 

* Metadata: Title
  * ?: Example NHMIS Measure Logic
* Metadata: Version
  * ?: 0.1.0
* Metadata: Identifier
  * ?: urn:oid:2.16.840.1.113884.3.9944.1.28.5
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
  * ?: Illustrative CQL logic defining the populations for an outpatient service utilisation proportion measure.
* Metadata: Type
  * ?: [http://terminology.hl7.org/CodeSystem/library-type](http://terminology.hl7.org/7.5.0/CodeSystem-library-type.html)#logic-library
* Metadata: Data Requirement
  * ?: **Type**: Patient**Profile(s)**:[Patient](http://hl7.org/fhir/R4/patient.html)
* Metadata: Data Requirement
  * ?: **Type**: Encounter**Profile(s)**:[Encounter](http://hl7.org/fhir/R4/encounter.html)**Must Support Elements**: status, status.value, class, class.code, class.code.value, period, period.start, period.start.value
* Metadata:  Parameters
* Metadata: 
  * ?: 
| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| **Name** | **Use** | **Card.** | **Type** | **Documentation** |
| Measurement Period | In | 0..1 | Period |  |
| Patient | Out | 0..1 | Patient |  |
| Initial Population | Out | 0..1 | boolean |  |
| Denominator | Out | 0..1 | boolean |  |
| Numerator | Out | 0..1 | boolean |  |

* Metadata: Library Content
* Metadata: CQL Content
  * ?:  ````library ExampleMeasureLogic version '1.0.0' using FHIR version '4.0.1' parameter "Measurement Period" Interval<DateTime> context Patient define "Initial Population": true define "Denominator": "Initial Population" define "Numerator": exists ( [Encounter] E where E.status.value = 'finished' and E.class.code.value = 'AMB' and E.period.start.value in "Measurement Period" )````
* Metadata: ELM XML Content
  * ?: ````Encoded data ````
* Metadata: Generated using version 0.5.8 of the sample-content-ig Liquid templates



## Resource Content

```json
{
  "resourceType" : "Library",
  "id" : "ExampleMeasureLogic",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/Library/ExampleMeasureLogic",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.28.5"
  }],
  "version" : "0.1.0",
  "name" : "ExampleMeasureLogic",
  "title" : "Example NHMIS Measure Logic",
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
  "description" : "Illustrative CQL logic defining the populations for\nan outpatient service utilisation proportion measure.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "parameter" : [{
    "name" : "Measurement Period",
    "use" : "in",
    "min" : 0,
    "max" : "1",
    "type" : "Period"
  },
  {
    "name" : "Patient",
    "use" : "out",
    "min" : 0,
    "max" : "1",
    "type" : "Patient"
  },
  {
    "name" : "Initial Population",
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
    "name" : "Numerator",
    "use" : "out",
    "min" : 0,
    "max" : "1",
    "type" : "boolean"
  }],
  "dataRequirement" : [{
    "type" : "Patient",
    "profile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
  },
  {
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
  }],
  "content" : [{
    "contentType" : "text/cql",
    "data" : "bGlicmFyeSBFeGFtcGxlTWVhc3VyZUxvZ2ljIHZlcnNpb24gJzEuMC4wJwoKdXNpbmcgRkhJUiB2ZXJzaW9uICc0LjAuMScKcGFyYW1ldGVyICJNZWFzdXJlbWVudCBQZXJpb2QiIEludGVydmFsPERhdGVUaW1lPgoKY29udGV4dCBQYXRpZW50CgpkZWZpbmUgIkluaXRpYWwgUG9wdWxhdGlvbiI6CiAgdHJ1ZQoKZGVmaW5lICJEZW5vbWluYXRvciI6CiAgIkluaXRpYWwgUG9wdWxhdGlvbiIKCmRlZmluZSAiTnVtZXJhdG9yIjoKICBleGlzdHMgKAogICAgW0VuY291bnRlcl0gRQogICAgICB3aGVyZSBFLnN0YXR1cy52YWx1ZSA9ICdmaW5pc2hlZCcKICAgICAgICBhbmQgRS5jbGFzcy5jb2RlLnZhbHVlID0gJ0FNQicKICAgICAgICBhbmQgRS5wZXJpb2Quc3RhcnQudmFsdWUgaW4gIk1lYXN1cmVtZW50IFBlcmlvZCIKICAp"
  },
  {
    "contentType" : "application/elm+xml",
    "data" : "PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiPz48bGlicmFyeSB4bWxucz0idXJuOmhsNy1vcmc6ZWxtOnIxIiB4bWxuczphPSJ1cm46aGw3LW9yZzpjcWwtYW5ub3RhdGlvbnM6cjEiIHhtbG5zOmZoaXI9Imh0dHA6Ly9obDcub3JnL2ZoaXIiIHhtbG5zOnQ9InVybjpobDctb3JnOmVsbS10eXBlczpyMSIgeG1sbnM6eHNpPSJodHRwOi8vd3d3LnczLm9yZy8yMDAxL1hNTFNjaGVtYS1pbnN0YW5jZSIgbG9jYWxJZD0iMCI+PGFubm90YXRpb24gc2lnbmF0dXJlTGV2ZWw9Ik92ZXJsb2FkcyIgdHJhbnNsYXRvck9wdGlvbnM9IkVuYWJsZUFubm90YXRpb25zLEVuYWJsZUxvY2F0b3JzLERpc2FibGVMaXN0RGVtb3Rpb24sRGlzYWJsZUxpc3RQcm9tb3Rpb24iIHRyYW5zbGF0b3JWZXJzaW9uPSI0LjkuMCIgeHNpOnR5cGU9ImE6Q3FsVG9FbG1JbmZvIi8+PGFubm90YXRpb24geHNpOnR5cGU9ImE6QW5ub3RhdGlvbiI+PGE6cyByPSIyMjYiPjxhOnM+bGlicmFyeSBFeGFtcGxlTWVhc3VyZUxvZ2ljIHZlcnNpb24gJzEuMC4wJzwvYTpzPjwvYTpzPjwvYW5ub3RhdGlvbj48aWRlbnRpZmllciBpZD0iRXhhbXBsZU1lYXN1cmVMb2dpYyIgc3lzdGVtPSJodHRwczovL2ZoaXItaWcuZGlnaXRhbGhlYWx0aC5nb3YubmciIHZlcnNpb249IjEuMC4wIi8+PHNjaGVtYUlkZW50aWZpZXIgaWQ9InVybjpobDctb3JnOmVsbSIgdmVyc2lvbj0icjEiLz48dXNpbmdzPjxkZWYgbG9jYWxJZD0iMSIgbG9jYWxJZGVudGlmaWVyPSJTeXN0ZW0iIHVyaT0idXJuOmhsNy1vcmc6ZWxtLXR5cGVzOnIxIiB2ZXJzaW9uPSIxLjAuMCIvPjxkZWYgbG9jYWxJZD0iMjA2IiBsb2NhbElkZW50aWZpZXI9IkZISVIiIGxvY2F0b3I9IjM6MS0zOjI2IiB1cmk9Imh0dHA6Ly9obDcub3JnL2ZoaXIiIHZlcnNpb249IjQuMC4xIj48YW5ub3RhdGlvbiB4c2k6dHlwZT0iYTpBbm5vdGF0aW9uIj48YTpzIHI9IjIwNiI+PGE6cz51c2luZyA8L2E6cz48YTpzPjxhOnM+RkhJUjwvYTpzPjwvYTpzPjxhOnM+IHZlcnNpb24gJzQuMC4xJzwvYTpzPjwvYTpzPjwvYW5ub3RhdGlvbj48L2RlZj48L3VzaW5ncz48cGFyYW1ldGVycz48ZGVmIGFjY2Vzc0xldmVsPSJQdWJsaWMiIGxvY2FsSWQ9IjIwOCIgbG9jYXRvcj0iNDoxLTQ6NDkiIG5hbWU9Ik1lYXN1cmVtZW50IFBlcmlvZCI+PGFubm90YXRpb24geHNpOnR5cGU9ImE6QW5ub3RhdGlvbiI+PGE6cyByPSIyMDgiPjxhOnM+cGFyYW1ldGVyICJNZWFzdXJlbWVudCBQZXJpb2QiIDwvYTpzPjxhOnMgcj0iMjA5Ij48YTpzPkludGVydmFsJmx0OzwvYTpzPjxhOnMgcj0iMjEwIj48YTpzPkRhdGVUaW1lPC9hOnM+PC9hOnM+PGE6cz4mZ3Q7PC9hOnM+PC9hOnM+PC9hOnM+PC9hbm5vdGF0aW9uPjxwYXJhbWV0ZXJUeXBlU3BlY2lmaWVyIGxvY2FsSWQ9IjIwOSIgbG9jYXRvcj0iNDozMi00OjQ5IiB4c2k6dHlwZT0iSW50ZXJ2YWxUeXBlU3BlY2lmaWVyIj48cG9pbnRUeXBlIGxvY2FsSWQ9IjIxMCIgbG9jYXRvcj0iNDo0MS00OjQ4IiBuYW1lPSJ0OkRhdGVUaW1lIiB4c2k6dHlwZT0iTmFtZWRUeXBlU3BlY2lmaWVyIi8+PC9wYXJhbWV0ZXJUeXBlU3BlY2lmaWVyPjwvZGVmPjwvcGFyYW1ldGVycz48Y29udGV4dHM+PGRlZiBsb2NhbElkPSIyMTUiIGxvY2F0b3I9IjY6MS02OjE1IiBuYW1lPSJQYXRpZW50Ii8+PC9jb250ZXh0cz48c3RhdGVtZW50cz48ZGVmIGNvbnRleHQ9IlBhdGllbnQiIGxvY2FsSWQ9IjIxMyIgbG9jYXRvcj0iNjoxLTY6MTUiIG5hbWU9IlBhdGllbnQiPjxleHByZXNzaW9uIGxvY2FsSWQ9IjIxNCIgeHNpOnR5cGU9IlNpbmdsZXRvbkZyb20iPjxvcGVyYW5kIGRhdGFUeXBlPSJmaGlyOlBhdGllbnQiIGxvY2FsSWQ9IjIxMiIgbG9jYXRvcj0iNjoxLTY6MTUiIHRlbXBsYXRlSWQ9Imh0dHA6Ly9obDcub3JnL2ZoaXIvU3RydWN0dXJlRGVmaW5pdGlvbi9QYXRpZW50IiB4c2k6dHlwZT0iUmV0cmlldmUiLz48L2V4cHJlc3Npb24+PC9kZWY+PGRlZiBhY2Nlc3NMZXZlbD0iUHVibGljIiBjb250ZXh0PSJQYXRpZW50IiBsb2NhbElkPSIyMTgiIGxvY2F0b3I9Ijg6MS05OjYiIG5hbWU9IkluaXRpYWwgUG9wdWxhdGlvbiI+PGFubm90YXRpb24geHNpOnR5cGU9ImE6QW5ub3RhdGlvbiI+PGE6cyByPSIyMTgiPjxhOnMgcj0iMjE5Ij5kZWZpbmUgIkluaXRpYWwgUG9wdWxhdGlvbiI6CiAgdHJ1ZTwvYTpzPjwvYTpzPjwvYW5ub3RhdGlvbj48ZXhwcmVzc2lvbiBsb2NhbElkPSIyMTkiIGxvY2F0b3I9Ijk6My05OjYiIHZhbHVlPSJ0cnVlIiB2YWx1ZVR5cGU9InQ6Qm9vbGVhbiIgeHNpOnR5cGU9IkxpdGVyYWwiLz48L2RlZj48ZGVmIGFjY2Vzc0xldmVsPSJQdWJsaWMiIGNvbnRleHQ9IlBhdGllbnQiIGxvY2FsSWQ9IjIyMiIgbG9jYXRvcj0iMTE6MS0xMjoyMiIgbmFtZT0iRGVub21pbmF0b3IiPjxhbm5vdGF0aW9uIHhzaTp0eXBlPSJhOkFubm90YXRpb24iPjxhOnMgcj0iMjIyIj48YTpzPmRlZmluZSAiRGVub21pbmF0b3IiOgogIDwvYTpzPjxhOnMgcj0iMjIzIj48YTpzPiJJbml0aWFsIFBvcHVsYXRpb24iPC9hOnM+PC9hOnM+PC9hOnM+PC9hbm5vdGF0aW9uPjxleHByZXNzaW9uIGxvY2FsSWQ9IjIyMyIgbG9jYXRvcj0iMTI6My0xMjoyMiIgbmFtZT0iSW5pdGlhbCBQb3B1bGF0aW9uIiB4c2k6dHlwZT0iRXhwcmVzc2lvblJlZiIvPjwvZGVmPjxkZWYgYWNjZXNzTGV2ZWw9IlB1YmxpYyIgY29udGV4dD0iUGF0aWVudCIgbG9jYWxJZD0iMjI2IiBsb2NhdG9yPSIxNDoxLTIwOjMiIG5hbWU9Ik51bWVyYXRvciI+PGFubm90YXRpb24geHNpOnR5cGU9ImE6QW5ub3RhdGlvbiI+PGE6cyByPSIyMjYiPjxhOnM+ZGVmaW5lICJOdW1lcmF0b3IiOgogIDwvYTpzPjxhOnMgcj0iMjI3Ij48YTpzPmV4aXN0cyA8L2E6cz48YTpzIHI9IjI1NiI+PGE6cz4oCiAgICA8L2E6cz48YTpzIHI9IjI1NiI+PGE6cz48YTpzIHI9IjIyOCI+PGE6cyByPSIyMjkiPjxhOnMgcj0iMjI5Ij48YTpzPltFbmNvdW50ZXJdPC9hOnM+PC9hOnM+PC9hOnM+PGE6cz4gRTwvYTpzPjwvYTpzPjwvYTpzPjxhOnM+CiAgICAgIDwvYTpzPjxhOnMgcj0iMjMxIj48YTpzPndoZXJlIDwvYTpzPjxhOnMgcj0iMjMxIj48YTpzIHI9IjIzMiI+PGE6cyByPSIyMzMiPjxhOnMgcj0iMjM2Ij48YTpzIHI9IjIzNSI+PGE6cyByPSIyMzQiPjxhOnM+RTwvYTpzPjwvYTpzPjxhOnM+LjwvYTpzPjxhOnMgcj0iMjM1Ij48YTpzPnN0YXR1czwvYTpzPjwvYTpzPjwvYTpzPjxhOnM+LjwvYTpzPjxhOnMgcj0iMjM2Ij48YTpzPnZhbHVlPC9hOnM+PC9hOnM+PC9hOnM+PGE6cz4gPSA8L2E6cz48YTpzIHI9IjIzNyI+PGE6cz4nZmluaXNoZWQnPC9hOnM+PC9hOnM+PC9hOnM+PGE6cz4KICAgICAgICBhbmQgPC9hOnM+PGE6cyByPSIyNDEiPjxhOnMgcj0iMjQ1Ij48YTpzIHI9IjI0NCI+PGE6cyByPSIyNDMiPjxhOnMgcj0iMjQyIj48YTpzPkU8L2E6cz48L2E6cz48YTpzPi48L2E6cz48YTpzIHI9IjI0MyI+PGE6cz5jbGFzczwvYTpzPjwvYTpzPjwvYTpzPjxhOnM+LjwvYTpzPjxhOnMgcj0iMjQ0Ij48YTpzPmNvZGU8L2E6cz48L2E6cz48L2E6cz48YTpzPi48L2E6cz48YTpzIHI9IjI0NSI+PGE6cz52YWx1ZTwvYTpzPjwvYTpzPjwvYTpzPjxhOnM+ID0gPC9hOnM+PGE6cyByPSIyNDYiPjxhOnM+J0FNQic8L2E6cz48L2E6cz48L2E6cz48L2E6cz48YTpzPgogICAgICAgIGFuZCA8L2E6cz48YTpzIHI9IjI1NSI+PGE6cyByPSIyNTMiPjxhOnMgcj0iMjUyIj48YTpzIHI9IjI1MSI+PGE6cyByPSIyNTAiPjxhOnM+RTwvYTpzPjwvYTpzPjxhOnM+LjwvYTpzPjxhOnMgcj0iMjUxIj48YTpzPnBlcmlvZDwvYTpzPjwvYTpzPjwvYTpzPjxhOnM+LjwvYTpzPjxhOnMgcj0iMjUyIj48YTpzPnN0YXJ0PC9hOnM+PC9hOnM+PC9hOnM+PGE6cz4uPC9hOnM+PGE6cyByPSIyNTMiPjxhOnM+dmFsdWU8L2E6cz48L2E6cz48L2E6cz48YTpzPiBpbiA8L2E6cz48YTpzIHI9IjI1NCI+PGE6cz4iTWVhc3VyZW1lbnQgUGVyaW9kIjwvYTpzPjwvYTpzPjwvYTpzPjwvYTpzPjwvYTpzPjwvYTpzPjxhOnM+CiAgKTwvYTpzPjwvYTpzPjwvYTpzPjwvYTpzPjwvYW5ub3RhdGlvbj48ZXhwcmVzc2lvbiBsb2NhbElkPSIyMjciIGxvY2F0b3I9IjE1OjMtMjA6MyIgeHNpOnR5cGU9IkV4aXN0cyI+PG9wZXJhbmQgbG9jYWxJZD0iMjU2IiBsb2NhdG9yPSIxNToxMC0yMDozIiB4c2k6dHlwZT0iUXVlcnkiPjxzb3VyY2UgYWxpYXM9IkUiIGxvY2FsSWQ9IjIyOCIgbG9jYXRvcj0iMTY6NS0xNjoxNyI+PGV4cHJlc3Npb24gZGF0YVR5cGU9ImZoaXI6RW5jb3VudGVyIiBsb2NhbElkPSIyMjkiIGxvY2F0b3I9IjE2OjUtMTY6MTUiIHRlbXBsYXRlSWQ9Imh0dHA6Ly9obDcub3JnL2ZoaXIvU3RydWN0dXJlRGVmaW5pdGlvbi9FbmNvdW50ZXIiIHhzaTp0eXBlPSJSZXRyaWV2ZSIvPjwvc291cmNlPjx3aGVyZSBsb2NhbElkPSIyMzEiIGxvY2F0b3I9IjE3OjctMTk6NTYiIHhzaTp0eXBlPSJBbmQiPjxvcGVyYW5kIGxvY2FsSWQ9IjIzMiIgbG9jYXRvcj0iMTc6MTMtMTg6MzgiIHhzaTp0eXBlPSJBbmQiPjxvcGVyYW5kIGxvY2FsSWQ9IjIzMyIgbG9jYXRvcj0iMTc6MTMtMTc6MzkiIHhzaTp0eXBlPSJFcXVhbCI+PHNpZ25hdHVyZSBsb2NhbElkPSIyMzkiIG5hbWU9InQ6U3RyaW5nIiB4c2k6dHlwZT0iTmFtZWRUeXBlU3BlY2lmaWVyIi8+PHNpZ25hdHVyZSBsb2NhbElkPSIyNDAiIG5hbWU9InQ6U3RyaW5nIiB4c2k6dHlwZT0iTmFtZWRUeXBlU3BlY2lmaWVyIi8+PG9wZXJhbmQgbG9jYWxJZD0iMjM2IiBsb2NhdG9yPSIxNzoxMy0xNzoyNiIgcGF0aD0idmFsdWUiIHhzaTp0eXBlPSJQcm9wZXJ0eSI+PHNvdXJjZSBsb2NhbElkPSIyMzUiIGxvY2F0b3I9IjE3OjEzLTE3OjIwIiBwYXRoPSJzdGF0dXMiIHNjb3BlPSJFIiB4c2k6dHlwZT0iUHJvcGVydHkiLz48L29wZXJhbmQ+PG9wZXJhbmQgbG9jYWxJZD0iMjM3IiBsb2NhdG9yPSIxNzozMC0xNzozOSIgdmFsdWU9ImZpbmlzaGVkIiB2YWx1ZVR5cGU9InQ6U3RyaW5nIiB4c2k6dHlwZT0iTGl0ZXJhbCIvPjwvb3BlcmFuZD48b3BlcmFuZCBsb2NhbElkPSIyNDEiIGxvY2F0b3I9IjE4OjEzLTE4OjM4IiB4c2k6dHlwZT0iRXF1YWwiPjxzaWduYXR1cmUgbG9jYWxJZD0iMjQ4IiBuYW1lPSJ0OlN0cmluZyIgeHNpOnR5cGU9Ik5hbWVkVHlwZVNwZWNpZmllciIvPjxzaWduYXR1cmUgbG9jYWxJZD0iMjQ5IiBuYW1lPSJ0OlN0cmluZyIgeHNpOnR5cGU9Ik5hbWVkVHlwZVNwZWNpZmllciIvPjxvcGVyYW5kIGxvY2FsSWQ9IjI0NSIgbG9jYXRvcj0iMTg6MTMtMTg6MzAiIHBhdGg9InZhbHVlIiB4c2k6dHlwZT0iUHJvcGVydHkiPjxzb3VyY2UgbG9jYWxJZD0iMjQ0IiBsb2NhdG9yPSIxODoxMy0xODoyNCIgcGF0aD0iY29kZSIgeHNpOnR5cGU9IlByb3BlcnR5Ij48c291cmNlIGxvY2FsSWQ9IjI0MyIgbG9jYXRvcj0iMTg6MTMtMTg6MTkiIHBhdGg9ImNsYXNzIiBzY29wZT0iRSIgeHNpOnR5cGU9IlByb3BlcnR5Ii8+PC9zb3VyY2U+PC9vcGVyYW5kPjxvcGVyYW5kIGxvY2FsSWQ9IjI0NiIgbG9jYXRvcj0iMTg6MzQtMTg6MzgiIHZhbHVlPSJBTUIiIHZhbHVlVHlwZT0idDpTdHJpbmciIHhzaTp0eXBlPSJMaXRlcmFsIi8+PC9vcGVyYW5kPjwvb3BlcmFuZD48b3BlcmFuZCBsb2NhbElkPSIyNTUiIGxvY2F0b3I9IjE5OjEzLTE5OjU2IiB4c2k6dHlwZT0iSW4iPjxvcGVyYW5kIGxvY2FsSWQ9IjI1MyIgbG9jYXRvcj0iMTk6MTMtMTk6MzIiIHBhdGg9InZhbHVlIiB4c2k6dHlwZT0iUHJvcGVydHkiPjxzb3VyY2UgbG9jYWxJZD0iMjUyIiBsb2NhdG9yPSIxOToxMy0xOToyNiIgcGF0aD0ic3RhcnQiIHhzaTp0eXBlPSJQcm9wZXJ0eSI+PHNvdXJjZSBsb2NhbElkPSIyNTEiIGxvY2F0b3I9IjE5OjEzLTE5OjIwIiBwYXRoPSJwZXJpb2QiIHNjb3BlPSJFIiB4c2k6dHlwZT0iUHJvcGVydHkiLz48L3NvdXJjZT48L29wZXJhbmQ+PG9wZXJhbmQgbG9jYWxJZD0iMjU0IiBsb2NhdG9yPSIxOTozNy0xOTo1NiIgbmFtZT0iTWVhc3VyZW1lbnQgUGVyaW9kIiB4c2k6dHlwZT0iUGFyYW1ldGVyUmVmIi8+PC9vcGVyYW5kPjwvd2hlcmU+PC9vcGVyYW5kPjwvZXhwcmVzc2lvbj48L2RlZj48L3N0YXRlbWVudHM+PC9saWJyYXJ5Pg=="
  }]
}

```
