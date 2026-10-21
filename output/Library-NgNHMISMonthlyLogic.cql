library NgNHMISMonthlyLogic version '1.0.0'

using FHIR version '4.0.1'
include FHIRHelpers version '4.0.1' called FHIRHelpers

parameter "Measurement Period" Interval<DateTime>

context Patient

// Illustrative logic only: completed outpatient encounters associated with a patient.
define "Completed Outpatient Encounters":
  [Encounter] E
    where E.status.value = 'finished'
      and E.class.code.value = 'AMB'
      and E.period.start.value during "Measurement Period"

// Counts patients who have at least one qualifying encounter, NOT encounter visits.
define "Initial Population":
  exists ("Completed Outpatient Encounters")

define "Denominator":
  "Initial Population"

// Demonstration of a sex-disaggregated proportion among outpatient attendees.
define "Numerator":
  "Denominator" and Patient.gender.value = 'female'

// Separate standalone definition suitable for a patient demographic example.
define "Active Female Patient":
  Patient.active.value = true and Patient.gender.value = 'female'
