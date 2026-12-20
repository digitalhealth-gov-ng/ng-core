# NG DeviceMetric Category Codes - Nigeria Core - FHIR Implementation Guide v0.1.0

## CodeSystem: NG DeviceMetric Category Codes 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "ng-device-metric-category-cs",
  "url" : "https://fhir-ig.digitalhealth.gov.ng/CodeSystem/ng-device-metric-category-cs",
  "identifier" : [{
    "system" : "urn:ietf:rfc:3986",
    "value" : "urn:oid:2.16.840.1.113884.3.9944.1.16.11"
  }],
  "version" : "0.1.0",
  "name" : "NgDeviceMetricCategoryCS",
  "title" : "NG DeviceMetric Category Codes",
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-20T08:09:15+01:00",
  "publisher" : "NDHI",
  "contact" : [{
    "name" : "NDHI",
    "telecom" : [{
      "system" : "url",
      "value" : "https://digitalhealth.gov.ng"
    }]
  }],
  "description" : "Local mirror of DeviceMetric.category. Consider using 'http://terminology.hl7.org/CodeSystem/metric-category' in production.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "NG",
      "display" : "Nigeria"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 4,
  "concept" : [{
    "code" : "measurement",
    "display" : "Measurement",
    "definition" : "Metric represents a measured value from a device."
  },
  {
    "code" : "setting",
    "display" : "Setting",
    "definition" : "Metric represents a device setting that affects behavior."
  },
  {
    "code" : "calculation",
    "display" : "Calculation",
    "definition" : "Metric represents a calculated/derived value."
  },
  {
    "code" : "unspecified",
    "display" : "Unspecified",
    "definition" : "Metric category is not specified."
  }]
}

```
