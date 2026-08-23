/// A job, internship, or other opportunity surfaced on Connect.
class OpportunityModel {
  const OpportunityModel({
    required this.title,
    required this.organization,
    required this.location,
    required this.type,
    this.deadline,
  });

  final String title;
  final String organization;
  final String location;
  final String type;
  final String? deadline;
}
