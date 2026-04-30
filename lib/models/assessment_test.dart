enum TestType { verticalJump, situps, shuttleRun, enduranceRun }

class AssessmentTest {
  final String id;
  final String title;
  final String description;
  final TestType type;
  final String icon;
  final String unit;

  AssessmentTest({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.icon,
    required this.unit,
  });
}

final List<AssessmentTest> availableTests = [
  AssessmentTest(
    id: '1',
    title: 'Vertical Jump',
    description: 'Measure lower body power by jumping as high as possible.',
    type: TestType.verticalJump,
    icon: '🚀',
    unit: 'cm',
  ),
  AssessmentTest(
    id: '2',
    title: 'Sit-ups (1 Min)',
    description: 'Test core strength by performing maximum reps in a minute.',
    type: TestType.situps,
    icon: '🧘',
    unit: 'reps',
  ),
  AssessmentTest(
    id: '3',
    title: 'Shuttle Run',
    description: 'Measure agility and speed by running between markers.',
    type: TestType.shuttleRun,
    icon: '🏃',
    unit: 'sec',
  ),
];
