import '../../../core/l10n/l10n.dart';
import '../domain/journal.dart';

String promptLabel(AppLocalizations l10n, JournalPrompt prompt) => switch (prompt) {
  JournalPrompt.grateful => l10n.journalPromptGrateful,
  JournalPrompt.learned => l10n.journalPromptLearned,
  JournalPrompt.proud => l10n.journalPromptProud,
  JournalPrompt.challenge => l10n.journalPromptChallenge,
  JournalPrompt.energy => l10n.journalPromptEnergy,
  JournalPrompt.kindness => l10n.journalPromptKindness,
  JournalPrompt.differently => l10n.journalPromptDifferently,
  JournalPrompt.lookingForward => l10n.journalPromptLookingForward,
  JournalPrompt.letGo => l10n.journalPromptLetGo,
};
