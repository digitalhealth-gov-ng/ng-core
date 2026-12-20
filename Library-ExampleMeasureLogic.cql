library ExampleMeasureLogic version '1.0.0'

using FHIR version '4.0.1'
parameter "Measurement Period" Interval<DateTime>

context Patient

define "Initial Population":
  true

define "Denominator":
  "Initial Population"

define "Numerator":
  exists (
    [Encounter] E
      where E.status.value = 'finished'
        and E.class.code.value = 'AMB'
        and E.period.start.value in "Measurement Period"
  )