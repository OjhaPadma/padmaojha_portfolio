/// A labelled external link for a project, such as a store listing.
class ProjectLink {
  const ProjectLink({required this.label, required this.url});

  final String label;
  final String url;
}

/// A project, laid out to match the case-study format: a card summary and an
/// optional case study with fixed sections. Sections with no content are not
/// shown. Anything still unconfirmed goes in [toConfirm], which renders as a
/// highlighted note, so no placeholder text reaches the page.
class Project {
  const Project({
    required this.name,
    required this.tagline,
    required this.platformLabel,
    required this.description,
    required this.tech,
    this.status,
    this.problem,
    this.audience,
    this.techStack,
    this.features = const [],
    this.featuresTitle = 'Key features',
    this.role = const [],
    this.challenges = const [],
    this.outcomes = const [],
    this.screenshots = const [],
    this.links = const [],
    this.toConfirm = const [],
  });

  final String name;

  /// One-line summary shown on the card.
  final String tagline;

  /// Short label for the card banner, such as "Flutter · iOS & Android".
  final String platformLabel;

  /// Overview paragraph shown first in the case study.
  final String description;

  /// Technology tags.
  final List<String> tech;

  /// Whether [skill] appears in [tech], ignoring case and surrounding spaces.
  /// The skills explorer uses this, so skills and project tags stay in step.
  bool usesTech(String skill) {
    final wanted = skill.trim().toLowerCase();
    return tech.any((t) => t.trim().toLowerCase() == wanted);
  }

  /// Development status, such as "In planning". Null for shipped work.
  final String? status;

  final String? problem;
  final String? audience;

  /// Prose description of the stack, where a short sentence says more than tags.
  final String? techStack;

  final List<String> features;

  /// Heading for [features], so planned features can be labelled as such.
  final String featuresTitle;

  /// What I personally did on this project.
  final List<String> role;

  final List<String> challenges;

  /// Verified results only.
  final List<String> outcomes;

  /// Asset paths for real screenshots, in display order.
  final List<String> screenshots;

  /// Store listings, case studies or other public pages, shown as buttons
  /// under the overview.
  final List<ProjectLink> links;

  /// Details still to be confirmed, shown as a highlighted note.
  final List<String> toConfirm;

  /// True when there is enough detail to open a full case study.
  bool get hasCaseStudy =>
      problem != null ||
      audience != null ||
      techStack != null ||
      features.isNotEmpty ||
      role.isNotEmpty ||
      challenges.isNotEmpty ||
      outcomes.isNotEmpty ||
      screenshots.isNotEmpty;
}
