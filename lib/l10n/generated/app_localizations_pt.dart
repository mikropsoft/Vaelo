// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Salvar';

  @override
  String get commonDone => 'Pronto';

  @override
  String get commonDelete => 'Excluir';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonClear => 'Limpar';

  @override
  String get commonUndo => 'Desfazer';

  @override
  String get commonRedo => 'Refazer';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get tasksDuplicate => 'Duplicar';

  @override
  String get commonNone => 'Nenhum';

  @override
  String get commonAll => 'Tudo';

  @override
  String get commonMore => 'Mais opções';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonFilter => 'Filtrar';

  @override
  String get commonLoading => 'Carregando';

  @override
  String get commonSeeAll => 'Ver tudo';

  @override
  String get commonOff => 'Desligado';

  @override
  String get commonOn => 'Ligado';

  @override
  String get commonDecrease => 'Diminuir';

  @override
  String get commonIncrease => 'Aumentar';

  @override
  String get commonRequired => 'Este campo é obrigatório';

  @override
  String get commonDiscardTitle => 'Descartar as alterações?';

  @override
  String get commonDiscardMessage => 'O que você mudou aqui não será salvo.';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonNoResults => 'Nada encontrado';

  @override
  String get commonNoResultsMessage => 'Tente outra palavra ou menos filtros.';

  @override
  String get errorTitle => 'Isso não funcionou';

  @override
  String get errorMessage => 'Seus dados estão seguros neste aparelho. Tente de novo.';

  @override
  String get errorRetry => 'Tentar de novo';

  @override
  String get vaultTitle => 'O Vaelo não consegue abrir seus dados';

  @override
  String get vaultMessage =>
      'Não foi possível ler a chave que protege seus dados. Nada foi excluído. Reiniciar o celular costuma ajudar.';

  @override
  String get vaultMessageKeyGone =>
      'A chave que protege seus dados não existe mais, então ninguém consegue abrir esses dados. Só um backup pode trazê-los de volta.';

  @override
  String get vaultMessageFull =>
      'Não há mais espaço neste celular. Nada foi excluído. Libere um pouco de espaço e tente de novo.';

  @override
  String get vaultMessageUpgrade =>
      'Não foi possível preparar seus dados para esta versão do Vaelo. Eles continuam lá, como estavam. Reinicie o celular e tente de novo.';

  @override
  String get vaultMessageOther =>
      'Algo deu errado ao abrir seus dados. Nada foi excluído. Reiniciar o celular costuma ajudar.';

  @override
  String get vaultRetry => 'Tentar de novo';

  @override
  String get saveFailed => 'Não foi possível salvar. Tente de novo.';

  @override
  String get saveRetrying => 'Ainda não foi salvo. O Vaelo continua tentando.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textos que não tinham sido salvos agora são notas.',
      one: 'Um texto que não tinha sido salvo agora é uma nota.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Os dados que não podem ser abertos são excluídos e substituídos pelo backup de $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Os dados que não podem ser abertos ficam guardados à parte por $days dias e são substituídos pelo backup de $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Os dados que não podem ser abertos são excluídos de vez e o Vaelo começa vazio.';

  @override
  String vaultResetAside(int days) {
    return 'Os dados que não podem ser abertos ficam guardados à parte por $days dias e o Vaelo começa vazio. Em Ajustes → Dados e backup você pode tentar abri-los de novo.';
  }

  @override
  String get dayToday => 'Hoje';

  @override
  String get dayTomorrow => 'Amanhã';

  @override
  String get dayYesterday => 'Ontem';

  @override
  String get dayNextWeek => 'Próxima semana';

  @override
  String get timeAllDay => 'O dia todo';

  @override
  String durationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0';
  }

  @override
  String durationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(seconds, locale: localeName, other: '$seconds s');
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours h');
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(hours, locale: localeName, other: '$hours h');
    String _temp1 = intl.Intl.pluralLogic(minutes, locale: localeName, other: '$minutes min');
    return '$_temp0 $_temp1';
  }

  @override
  String get pickerDate => 'Escolha uma data';

  @override
  String get pickerTime => 'Escolha um horário';

  @override
  String get pickerHour => 'Hora';

  @override
  String get pickerMinute => 'Minuto';

  @override
  String pickerUseTime(String time) {
    return 'Usar $time';
  }

  @override
  String get pickerPreviousMonth => 'Mês anterior';

  @override
  String get pickerNextMonth => 'Próximo mês';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Ícone $_temp0';
  }

  @override
  String get hueDawn => 'Laranja aurora';

  @override
  String get hueTide => 'Verde maré';

  @override
  String get hueGold => 'Dourado';

  @override
  String get hueSky => 'Azul céu';

  @override
  String get hueLeaf => 'Verde folha';

  @override
  String get hueRose => 'Rosa';

  @override
  String get hueIris => 'Violeta íris';

  @override
  String get hueClay => 'Argila';

  @override
  String get navToday => 'Hoje';

  @override
  String get navTasks => 'Tarefas';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get navSpaces => 'Espaços';

  @override
  String get navCreate => 'Criar algo novo';

  @override
  String get moduleCalendar => 'Calendário';

  @override
  String get moduleGoals => 'Metas';

  @override
  String get moduleNotes => 'Notas';

  @override
  String get moduleFinance => 'Dinheiro';

  @override
  String get moduleFocus => 'Foco';

  @override
  String get moduleJournal => 'Diário';

  @override
  String get moduleReview => 'Resumo da semana';

  @override
  String get moduleAchievements => 'Conquistas';

  @override
  String get moduleTimeline => 'Linha da vida';

  @override
  String get moduleStatistics => 'Estatísticas';

  @override
  String get moduleSettings => 'Ajustes';

  @override
  String get categoryPersonal => 'Pessoal';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryHome => 'Casa';

  @override
  String get categoryErrands => 'Afazeres';

  @override
  String get categoryStudy => 'Estudo';

  @override
  String get categoryHealth => 'Saúde';

  @override
  String get categoryMind => 'Mente';

  @override
  String get categoryMovement => 'Movimento';

  @override
  String get categoryGrowth => 'Crescimento';

  @override
  String get categoryCareer => 'Carreira';

  @override
  String get categoryWellbeing => 'Bem-estar';

  @override
  String get categoryLearning => 'Aprendizado';

  @override
  String get categoryFinances => 'Finanças';

  @override
  String get categoryRelationships => 'Relacionamentos';

  @override
  String get categoryIdeas => 'Ideias';

  @override
  String get categoryReference => 'Referência';

  @override
  String get categoryGroceries => 'Mercado';

  @override
  String get categoryHousing => 'Moradia';

  @override
  String get categoryTransport => 'Transporte';

  @override
  String get categoryDining => 'Comer fora';

  @override
  String get categoryLeisure => 'Lazer';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categorySubscriptions => 'Assinaturas';

  @override
  String get categorySalary => 'Salário';

  @override
  String get categoryFreelance => 'Freelance';

  @override
  String get categoryGifts => 'Presentes';

  @override
  String get categoryOtherIncome => 'Outras receitas';

  @override
  String get categoryNone => 'Sem categoria';

  @override
  String get categoryField => 'Categoria';

  @override
  String get categoryNew => 'Nova categoria';

  @override
  String get categoryEdit => 'Editar categoria';

  @override
  String get categoryName => 'Nome';

  @override
  String get categoryNameHint => 'Por exemplo Jardim';

  @override
  String get categoryColor => 'Cor';

  @override
  String get categoryIcon => 'Ícone';

  @override
  String get categoryDeleteTitle => 'Excluir esta categoria?';

  @override
  String get categoryDeleteMessage =>
      'Os itens continuam e só perdem a categoria. O orçamento dela, se houver, é removido.';

  @override
  String get categoriesTitle => 'Categorias';

  @override
  String get categoriesTasks => 'Tarefas';

  @override
  String get categoriesHabits => 'Hábitos';

  @override
  String get categoriesGoals => 'Metas';

  @override
  String get categoriesNotes => 'Notas';

  @override
  String get reminderField => 'Lembrete';

  @override
  String get reminderAdd => 'Adicionar um horário';

  @override
  String get reminderNone => 'Sem lembrete';

  @override
  String get reminderAtTime => 'Na hora';

  @override
  String reminderMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos antes',
      one: '$minutes minuto antes',
    );
    return '$_temp0';
  }

  @override
  String reminderHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas antes',
      one: '$hours hora antes',
    );
    return '$_temp0';
  }

  @override
  String reminderDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias antes',
      one: '$days dia antes',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => 'Permitir notificações?';

  @override
  String get reminderPermissionMessage =>
      'O Vaelo precisa da sua permissão para lembrar você. Os lembretes são criados só neste aparelho.';

  @override
  String get reminderPermissionAllow => 'Permitir';

  @override
  String get reminderBlocked =>
      'As notificações do Vaelo estão bloqueadas nas configurações do Android.';

  @override
  String get reminderOpenSettings => 'Abrir configurações';

  @override
  String get tagsField => 'Etiquetas';

  @override
  String get tagsHint => 'Adicione uma etiqueta';

  @override
  String tagsRemove(String name) {
    return 'Remover a etiqueta $name';
  }

  @override
  String get tagsEmptyTitle => 'Ainda não há etiquetas';

  @override
  String get tagsEmptyMessage =>
      'As etiquetas que você dá a tarefas e notas ficam reunidas aqui.';

  @override
  String get tagsPageDetail => 'Renomeie, junte ou remova';

  @override
  String get tagsEdit => 'Editar etiqueta';

  @override
  String tagsMerge(String name) {
    return 'Juntar com #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Tudo o que tem #$tag recebe #$name no lugar.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return 'Remover #$name de tudo?';
  }

  @override
  String get tagsRemoveMessage => 'As tarefas e as notas continuam.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas',
      one: '$count tarefa',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Isto não está mais aqui';

  @override
  String get commonMissingMessage => 'Pode ter sido excluído. Volte para ver todo o resto.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Prazo: $when';
  }

  @override
  String get notifyHabitBody => 'Um passo pequeno também conta. Quando você quiser.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sua sequência de $days dias espera por hoje.',
      one: 'Sua sequência de $days dia espera por hoje.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name renova em breve';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Orçamento atingido';

  @override
  String get notifyBudgetCloseTitle => 'Orçamento quase esgotado';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent de $budget gastos neste mês.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sessão de foco concluída';

  @override
  String get notifyFocusDoneBody => 'Muito bem. Hora de uma pausa.';

  @override
  String get notifyBreakDoneTitle => 'A pausa acabou';

  @override
  String get notifyBreakDoneBody => 'Vamos para a próxima rodada?';

  @override
  String get notifyFocusRunning => 'Em foco';

  @override
  String get notifyBreakRunning => 'Em pausa';

  @override
  String get notifyFocusLiveBody => 'Toque para voltar ao Vaelo.';

  @override
  String get channelTasks => 'Lembretes de tarefas';

  @override
  String get channelHabits => 'Lembretes de hábitos';

  @override
  String get channelEvents => 'Lembretes de eventos';

  @override
  String get channelSubscriptions => 'Renovações de assinaturas';

  @override
  String get channelFocus => 'Foco e pausas';

  @override
  String get channelFocusLive => 'Timer em andamento';

  @override
  String get channelBudgets => 'Avisos de orçamento';

  @override
  String get channelJournal => 'Lembrete do diário';

  @override
  String get channelReview => 'Lembrete do resumo da semana';

  @override
  String get channelBackup => 'Lembrete de backup';

  @override
  String get channelGoals => 'Lembretes de metas';

  @override
  String get channelSummary => 'Resumo do dia';

  @override
  String get notifyActionDone => 'Feito';

  @override
  String notifyActionSnooze(String time) {
    return 'Em $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name chega em breve';
  }

  @override
  String get notifyJournalTitle => 'Como foi seu dia?';

  @override
  String get notifyJournalBody => 'Algumas palavras no diário já bastam.';

  @override
  String get notifyReviewTitle => 'Hora de olhar para trás';

  @override
  String get notifyReviewBody => 'Sua semana está pronta para o resumo.';

  @override
  String get notifyBackupTitle => 'Hora de fazer um backup';

  @override
  String get notifyBackupNever => 'Você ainda não tem um backup.';

  @override
  String notifyBackupLast(String date) {
    return 'Seu último backup é de $date.';
  }

  @override
  String get notifySummaryTitle => 'O seu dia';

  @override
  String get notifyHidden => 'Abra o Vaelo para ver.';

  @override
  String get tasksTitle => 'Tarefas';

  @override
  String get tasksViewToday => 'Hoje';

  @override
  String get tasksViewUpcoming => 'Próximas';

  @override
  String get tasksViewOverdue => 'Atrasadas';

  @override
  String get tasksViewAll => 'Abertas';

  @override
  String get tasksViewDone => 'Feitas';

  @override
  String get tasksSearchHint => 'Busque tarefas, etiquetas e etapas';

  @override
  String get tasksQuickAdd => 'Adicione uma tarefa para hoje';

  @override
  String get tasksQuickAddAny => 'Adicione uma tarefa';

  @override
  String tasksQuickHelp(String time) {
    return 'Escreva um dia como “amanhã”, um ritmo como “toda segunda-feira”, um horário como $time, #palavra para uma etiqueta ou !, !! e !!! para a prioridade';
  }

  @override
  String get tasksQuickDays =>
      'cada, todo, toda, última, último, próxima, próximo, à, a, de, da, do | passada, passado, santa, que | hoje | amanhã | depois de amanhã | segunda-feira, na segunda-feira, esta segunda-feira | terça-feira, na terça-feira, esta terça-feira | quarta-feira, na quarta-feira, esta quarta-feira | quinta-feira, na quinta-feira, esta quinta-feira | sexta-feira, na sexta-feira, esta sexta-feira | sábado, no sábado, este sábado | domingo, no domingo, este domingo';

  @override
  String get tasksQuickRepeats =>
      'todo dia, todos os dias, diariamente | toda semana, todas as semanas | todo mês, todos os meses | todo ano, todos os anos | todo dia útil, de segunda a sexta | toda segunda-feira, toda segunda, todas as segundas | toda terça-feira, toda terça, todas as terças | toda quarta-feira, toda quarta, todas as quartas | toda quinta-feira, toda quinta, todas as quintas | toda sexta-feira, toda sexta, todas as sextas | todo sábado, todos os sábados | todo domingo, todos os domingos | a cada # dias | a cada # semanas | a cada # meses';

  @override
  String tasksQuickAdded(String day) {
    return 'Tarefa adicionada: $day';
  }

  @override
  String get tasksNew => 'Nova tarefa';

  @override
  String get tasksEdit => 'Editar tarefa';

  @override
  String get tasksFieldTitle => 'Título';

  @override
  String get tasksFieldTitleHint => 'O que precisa ser feito?';

  @override
  String get tasksFieldDescription => 'Descrição';

  @override
  String get tasksFieldDescriptionHint => 'Detalhes, links, contexto';

  @override
  String get tasksFieldPriority => 'Prioridade';

  @override
  String get tasksFieldDue => 'Prazo';

  @override
  String get tasksFieldTime => 'Horário';

  @override
  String get tasksFieldRepeat => 'Repetir';

  @override
  String get tasksFieldGoal => 'Meta';

  @override
  String get tasksFieldSteps => 'Etapas';

  @override
  String get tasksNoGoal => 'Sem meta vinculada';

  @override
  String get tasksNoDate => 'Sem data';

  @override
  String get tasksNoTime => 'Qualquer hora';

  @override
  String get tasksStepHint => 'Adicione uma etapa';

  @override
  String get tasksStepRemove => 'Remover etapa';

  @override
  String get tasksPriorityNone => 'Nenhuma';

  @override
  String get tasksPriorityLow => 'Baixa';

  @override
  String get tasksPriorityMedium => 'Média';

  @override
  String get tasksPriorityHigh => 'Alta';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioridade: $level';
  }

  @override
  String get tasksRepeatNever => 'Não se repete';

  @override
  String get tasksRepeatDaily => 'Todo dia';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count dias',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Toda semana';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count semanas',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Todo mês';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count meses',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Todo ano';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count anos',
    );
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'sat': 'primeiro',
      'sun': 'primeiro',
      'other': 'primeira',
    });
    String _temp1 = intl.Intl.selectLogic(day, {
      'sat': 'segundo',
      'sun': 'segundo',
      'other': 'segunda',
    });
    String _temp2 = intl.Intl.selectLogic(day, {
      'sat': 'terceiro',
      'sun': 'terceiro',
      'other': 'terceira',
    });
    String _temp3 = intl.Intl.selectLogic(day, {
      'sat': 'quarto',
      'sun': 'quarto',
      'other': 'quarta',
    });
    String _temp4 = intl.Intl.selectLogic(day, {
      'sat': 'último',
      'sun': 'último',
      'other': 'última',
    });
    String _temp5 = intl.Intl.selectLogic(nth, {
      'first': '$_temp0 $name',
      'second': '$_temp1 $name',
      'third': '$_temp2 $name',
      'fourth': '$_temp3 $name',
      'other': '$_temp4 $name',
    });
    return '$_temp5';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Dia $day';
  }

  @override
  String get tasksRepeatFromDone => 'após a conclusão';

  @override
  String get tasksRepeatUnitDay => 'Dia';

  @override
  String get tasksRepeatUnitWeek => 'Semana';

  @override
  String get tasksRepeatUnitMonth => 'Mês';

  @override
  String get tasksRepeatUnitYear => 'Ano';

  @override
  String get tasksRepeatEvery => 'A cada';

  @override
  String get tasksRepeatWeekdays => 'Nestes dias';

  @override
  String get tasksRepeatWhichDay => 'Qual dia';

  @override
  String get tasksRepeatAfterDone => 'Contar a partir da conclusão';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'A próxima data depende do dia em que você termina, não do dia previsto.';

  @override
  String get tasksRepeatEndDate => 'Até uma data';

  @override
  String get tasksRepeatEndTimes => 'Um número de vezes';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: 'Uma vez',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'Não repetir';

  @override
  String get tasksComplete => 'Marcar como feita';

  @override
  String get tasksReopen => 'Reabrir';

  @override
  String get tasksCompletedToast => 'Feito. Bom trabalho.';

  @override
  String tasksCompletedNext(String day) {
    return 'Feito. A próxima: $day';
  }

  @override
  String get tasksPostponedToast => 'Movida para amanhã';

  @override
  String get tasksDeleteTitle => 'Excluir esta tarefa?';

  @override
  String tasksSkippedToast(String day) {
    return 'Pulada. A próxima: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'Nada mais para hoje';

  @override
  String get tasksEmptyTodayMessage => 'Aproveite o espaço ou planeje algo pequeno.';

  @override
  String get tasksEmptyUpcomingTitle => 'O caminho está livre';

  @override
  String get tasksEmptyUpcomingMessage => 'Tarefas com data futura esperam aqui.';

  @override
  String get tasksEmptyOverdueTitle => 'Tudo em dia';

  @override
  String get tasksEmptyOverdueMessage => 'Nenhuma tarefa passou do prazo.';

  @override
  String get tasksEmptyUndatedTitle => 'Toda tarefa tem uma data';

  @override
  String get tasksEmptyUndatedMessage =>
      'Ideias e tarefas para um dia qualquer esperam aqui, sem data.';

  @override
  String get tasksEmptyAllTitle => 'Comece com uma tarefa';

  @override
  String get tasksEmptyAllMessage =>
      'Anote o que está na sua cabeça. Os detalhes podem vir depois.';

  @override
  String get tasksEmptyDoneTitle => 'Nada concluído ainda';

  @override
  String get tasksEmptyDoneMessage => 'As tarefas concluídas ficam reunidas aqui.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done de $total etapas';
  }

  @override
  String get tasksDetail => 'Tarefa';

  @override
  String tasksCompletedOn(String day) {
    return 'Concluída: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Criada: $day';
  }

  @override
  String get tasksStartFocus => 'Focar nisto';

  @override
  String get tasksFilterTitle => 'Ordenar e filtrar';

  @override
  String get tasksFilterReset => 'Limpar filtros';

  @override
  String filterRemove(String name) {
    return 'Remover filtro: $name';
  }

  @override
  String get tasksSavedFilters => 'Filtros salvos';

  @override
  String get tasksFilterName => 'Salvar este filtro como…';

  @override
  String get tasksChange => 'Alterar';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas alteradas',
      one: '$count tarefa alterada',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Tempo estimado';

  @override
  String get tasksNoPlanned => 'Sem estimativa';

  @override
  String get tasksSwipePostpone => 'Adiar';

  @override
  String get tasksSwipeMove => 'Escolher outro dia';

  @override
  String get tasksSort => 'Ordenar por';

  @override
  String get tasksSortOwn => 'Minha própria ordem';

  @override
  String get tasksSortDue => 'Prazo';

  @override
  String get tasksSortPriority => 'Prioridade';

  @override
  String get tasksSortTitle => 'Título';

  @override
  String get tasksSortNewest => 'Mais recentes primeiro';

  @override
  String get tasksSelect => 'Selecionar tarefas';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selecionadas',
      one: '$count selecionada',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Selecionar tudo';

  @override
  String get tasksMove => 'Mover';

  @override
  String tasksMovedTo(String day) {
    return 'Nova data: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas concluídas',
      one: '$count tarefa concluída',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Excluir $count tarefas?',
      one: 'Excluir $count tarefa?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Atrasada';

  @override
  String get habitsTitle => 'Hábitos';

  @override
  String get habitsNew => 'Novo hábito';

  @override
  String get habitsEdit => 'Editar hábito';

  @override
  String get habitsDetail => 'Hábito';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done de $total feitos';
  }

  @override
  String get habitsAllDone => 'Todos os hábitos feitos. Lindo.';

  @override
  String get habitsKeepGoing => 'Um pequeno passo de cada vez.';

  @override
  String get habitsNoneDue => 'Nada programado para este dia.';

  @override
  String get habitsEmptyTitle => 'Cultive seu primeiro hábito';

  @override
  String get habitsEmptyMessage =>
      'Escolha algo tão pequeno que dê para fazer até no seu pior dia.';

  @override
  String get habitsFieldName => 'Nome';

  @override
  String get habitsFieldNameHint => 'Por exemplo Ler 10 páginas';

  @override
  String get habitsFieldDescription => 'Por que importa';

  @override
  String get habitsFieldDescriptionHint => 'Um motivo para voltar';

  @override
  String get habitsFieldSchedule => 'Com que frequência';

  @override
  String get habitsFieldTarget => 'Vezes por dia';

  @override
  String get habitsFieldUnit => 'Unidade';

  @override
  String get habitsFieldUnitHint => 'copos, minutos, páginas…';

  @override
  String get habitsReachTarget => 'Completar até a meta';

  @override
  String get habitsFocusMinutes => 'O foco conta em minutos';

  @override
  String get habitsFocusMinutesDetail =>
      'Uma sessão de foco soma seus minutos. Caso contrário, conta uma vez.';

  @override
  String get habitsFieldStart => 'Data de início';

  @override
  String get habitsFieldReminder => 'Lembrete diário';

  @override
  String get habitsFieldColor => 'Cor';

  @override
  String get habitsFieldIcon => 'Ícone';

  @override
  String get habitsScheduleDaily => 'Diário';

  @override
  String get habitsScheduleWeekdays => 'Dias';

  @override
  String get habitsSchedulePerWeek => 'Semanal';

  @override
  String get habitsScheduleInterval => 'Outro';

  @override
  String get habitsScheduleTimesPerWeek => 'Vezes por semana';

  @override
  String get habitsScheduleEveryDays => 'Intervalo em dias';

  @override
  String get habitsLabelDaily => 'Todo dia';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes por semana',
      one: 'Uma vez por semana',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count dias',
    );
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Fins de semana';

  @override
  String get habitsLabelWorkdays => 'Dias úteis';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
      zero: 'Ainda sem sequência',
    );
    return '$_temp0';
  }

  @override
  String habitsStreakWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '$count semana',
      zero: 'Ainda sem sequência',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Sequência atual';

  @override
  String get habitsStatBest => 'Melhor sequência';

  @override
  String get habitsStatMonth => 'Últimos 30 dias';

  @override
  String get habitsStatWeek => 'Esta semana';

  @override
  String get habitsStatTotal => 'Total';

  @override
  String get habitsHistoryHint => 'Toque em um dia passado para mudá-lo.';

  @override
  String get habitsWeeklyChart => 'Sucesso por semana';

  @override
  String get habitsWeeklyChartLabel => 'Taxa de sucesso de cada uma das últimas semanas';

  @override
  String habitsMark(String name) {
    return 'Marcar $name como feito';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done de $total hoje. Adicionar um';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done de $total hoje. Mudar a quantidade';
  }

  @override
  String habitsUnmark(String name) {
    return 'Limpar $name neste dia';
  }

  @override
  String get habitsArchive => 'Arquivar';

  @override
  String get habitsRestore => 'Restaurar';

  @override
  String get habitsArchived => 'Hábitos arquivados';

  @override
  String get habitsArchivedToast => 'Hábito arquivado';

  @override
  String get habitsRestoredToast => 'Hábito restaurado';

  @override
  String get habitsArchivedEmpty => 'Nenhum hábito arquivado';

  @override
  String get habitsArchivedEmptyMessage =>
      'Os hábitos que você arquiva descansam aqui com o histórico deles.';

  @override
  String get habitsDeleteTitle => 'Excluir este hábito?';

  @override
  String get habitsDeleteMessage =>
      'Todo o histórico também é excluído. Arquive-o se quiser guardar o registro.';

  @override
  String get habitsDone => 'Feito';

  @override
  String get habitsNotDone => 'Não feito';

  @override
  String habitsWeekOf(String day) {
    return 'Semana de $day';
  }

  @override
  String get habitsReorder => 'Mudar a ordem';

  @override
  String habitsPausedUntil(String day) {
    return 'Em pausa até $day';
  }

  @override
  String get habitsPauseTitle => 'Quanto tempo você quer pausar?';

  @override
  String get habitsPauseOpen => 'Até eu retomar';

  @override
  String get habitsPauseDetail => 'Sua sequência fica como está';

  @override
  String get goalsTitle => 'Metas';

  @override
  String get goalsNew => 'Nova meta';

  @override
  String get goalsEdit => 'Editar meta';

  @override
  String get goalsDetail => 'Meta';

  @override
  String get goalsActive => 'Ativas';

  @override
  String get goalsCompleted => 'Concluídas';

  @override
  String get goalsShortTerm => 'Curto prazo';

  @override
  String get goalsLongTerm => 'Longo prazo';

  @override
  String get goalsEmptyTitle => 'Dê nome ao seu próximo topo';

  @override
  String get goalsEmptyMessage => 'Defina uma meta, divida em marcos e veja como ela avança.';

  @override
  String get goalsEmptyCompletedTitle => 'Seu arquivo está esperando';

  @override
  String get goalsEmptyCompletedMessage => 'As metas concluídas ficam guardadas aqui.';

  @override
  String get goalsFieldTitle => 'Título';

  @override
  String get goalsFieldTitleHint => 'Por exemplo Correr uma meia maratona';

  @override
  String get goalsFieldDescription => 'Descrição';

  @override
  String get goalsFieldDescriptionHint => 'O que será diferente quando você chegar lá?';

  @override
  String get goalsFieldHorizon => 'Horizonte';

  @override
  String get goalsFieldStart => 'Início';

  @override
  String get goalsFieldEnd => 'Data-alvo';

  @override
  String get goalsFieldNoEnd => 'Sem data final';

  @override
  String get goalsFieldTracking => 'Medir o progresso por';

  @override
  String get goalsFieldTarget => 'Valor-alvo';

  @override
  String get goalsFieldUnit => 'Unidade';

  @override
  String get goalsFieldUnitHint => 'km, páginas, …';

  @override
  String get goalsFieldMilestones => 'Marcos';

  @override
  String get goalsTrackMilestones => 'Marcos';

  @override
  String get goalsTrackTasks => 'Tarefas';

  @override
  String get goalsTrackValue => 'Um número';

  @override
  String get goalsMilestoneHint => 'Adicione um marco';

  @override
  String get goalsMilestoneRemove => 'Remover marco';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done de $total marcos';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done de $total tarefas';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value de $target';
  }

  @override
  String get goalsTargetInvalid => 'Digite um número maior que zero';

  @override
  String get goalsEndBeforeStart => 'A data-alvo é anterior ao início';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltam $days dias',
      one: 'Falta $days dia',
      zero: 'Termina hoje',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias de atraso',
      one: '$days dia de atraso',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Atualizar valor';

  @override
  String get goalsCurrentValue => 'Valor atual';

  @override
  String get goalsComplete => 'Concluir meta';

  @override
  String get goalsReopen => 'Reabrir meta';

  @override
  String goalsCompletedOn(String day) {
    return 'Concluída: $day';
  }

  @override
  String get goalsReadyTitle => 'Você conseguiu';

  @override
  String get goalsReadyMessage => 'Está tudo feito. Conclua a meta para guardá-la no arquivo.';

  @override
  String get goalsLinkedTasks => 'Tarefas vinculadas';

  @override
  String get goalsAddTask => 'Adicionar tarefa';

  @override
  String get goalsNoTasks => 'Nenhuma tarefa ainda. Adicione o próximo passo.';

  @override
  String get goalsNoMilestones => 'Nenhum marco ainda. Edite a meta para adicionar alguns.';

  @override
  String get goalsChart => 'Progresso ao longo do tempo';

  @override
  String get goalsDeleteTitle => 'Excluir esta meta?';

  @override
  String get goalsDeleteMessage => 'Os marcos dela são excluídos. As tarefas vinculadas ficam.';

  @override
  String get goalsCelebrate => 'Meta alcançada. Isso exigiu caráter.';

  @override
  String get goalsLinkedHabits => 'Hábitos vinculados';

  @override
  String get goalsNoHabits => 'Vincule hábitos ao editá-los e cada dia concluído conta aqui.';

  @override
  String get goalsTargetSame => 'O início e a meta não podem ser iguais';

  @override
  String get goalsFieldTimes => 'Dias concluídos a alcançar';

  @override
  String get goalsHabitsHint =>
      'Cada dia em que você conclui um hábito vinculado conta como um.';

  @override
  String get goalsFieldStartValue => 'Valor inicial';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done de $total dias';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, baixar para $target';
  }

  @override
  String get notesTitle => 'Notas';

  @override
  String get notesNew => 'Nova nota';

  @override
  String get notesNewChecklist => 'Nova lista';

  @override
  String get notesActive => 'Notas';

  @override
  String get notesFavorites => 'Favoritas';

  @override
  String get notesArchived => 'Arquivo';

  @override
  String get notesSearchHint => 'Busque notas e etiquetas';

  @override
  String get notesPinned => 'Fixadas';

  @override
  String get notesOthers => 'Todo o resto';

  @override
  String get notesSortEdited => 'Última edição';

  @override
  String get notesEmptyTitle => 'Uma página tranquila';

  @override
  String get notesEmptyMessage =>
      'Ideias, listas e coisas que vale a pena guardar. O Vaelo salva enquanto você escreve.';

  @override
  String get notesEmptyFavorites => 'Nenhuma favorita ainda';

  @override
  String get notesEmptyFavoritesMessage =>
      'Toque na estrela de uma nota para mantê-la por perto.';

  @override
  String get notesEmptyArchive => 'O arquivo está vazio';

  @override
  String get notesEmptyArchiveMessage =>
      'As notas que você guardar continuam fáceis de achar aqui.';

  @override
  String get notesTitleHint => 'Título';

  @override
  String get notesBodyHint => 'Comece a escrever…';

  @override
  String get notesItemHint => 'Adicione um item';

  @override
  String get notesItemRemove => 'Remover item';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remover $count itens concluídos',
      one: 'Remover $count item concluído',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens removidos',
      one: '$count item removido',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Mover itens concluídos para baixo';

  @override
  String get notesToChecklist => 'Transformar em lista';

  @override
  String get notesToText => 'Transformar em texto';

  @override
  String get notesNowChecklist => 'A nota agora é uma lista';

  @override
  String get notesNowText => 'A lista agora é um texto';

  @override
  String get notesMakeTask => 'Fazer disso uma tarefa';

  @override
  String get notesMakeTasks => 'Fazer tarefas dos itens';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarefas adicionadas',
      one: '$count tarefa adicionada',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'Não há nenhum item aberto';

  @override
  String get notesUntitled => 'Sem título';

  @override
  String notesEditedAt(String when) {
    return 'Editada: $when';
  }

  @override
  String get notesSaving => 'Salvando…';

  @override
  String get notesPin => 'Fixar';

  @override
  String get notesUnpin => 'Desafixar';

  @override
  String get notesFavorite => 'Adicionar às favoritas';

  @override
  String get notesUnfavorite => 'Remover das favoritas';

  @override
  String get notesArchive => 'Arquivar';

  @override
  String get notesUnarchive => 'Tirar do arquivo';

  @override
  String get notesArchivedToast => 'Nota arquivada';

  @override
  String get notesRestoredToast => 'Nota restaurada';

  @override
  String get notesDetails => 'Detalhes';

  @override
  String get notesColor => 'Cor';

  @override
  String get notesNoColor => 'Sem cor';

  @override
  String get notesDeleteTitle => 'Excluir esta nota?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String get notesFormatBold => 'Negrito';

  @override
  String get notesFormatItalic => 'Itálico';

  @override
  String get notesFormatUnderline => 'Sublinhado';

  @override
  String get notesFormatStrike => 'Tachado';

  @override
  String get notesFormatHighlight => 'Destaque';

  @override
  String get notesFormatHeading => 'Título';

  @override
  String get notesFormatBullets => 'Lista com marcadores';

  @override
  String get notesSaveAs => 'Salvar como arquivo';

  @override
  String get notesPhotosAdd => 'Adicionar fotos';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Foto $number de $count';
  }

  @override
  String get notesPhotoRemoved => 'Foto excluída';

  @override
  String photosFull(String count) {
    return 'Aqui cabem no máximo $count fotos';
  }

  @override
  String get notesPhotosFailed => 'Não foi possível adicionar as fotos';

  @override
  String get notesFormatQuote => 'Citação';

  @override
  String get financeTitle => 'Dinheiro';

  @override
  String get financeAdd => 'Novo registro';

  @override
  String get financeEdit => 'Editar registro';

  @override
  String get financeNet => 'Resta neste mês';

  @override
  String get financeNetPast => 'Sobra';

  @override
  String get financeIncome => 'Receita';

  @override
  String get financeExpense => 'Despesa';

  @override
  String get financeExpenses => 'Despesas';

  @override
  String get financeIncomes => 'Receitas';

  @override
  String get financeOverallBudget => 'Mês inteiro';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent de $budget gastos';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Restam $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Inclui $amount que sobraram do mês passado';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Inclui $amount que sobraram de meses anteriores';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount acima do orçamento';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name passou $amount do orçamento mensal.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name está quase no fim. Restam $amount.';
  }

  @override
  String get financeBudgets => 'Orçamentos';

  @override
  String get financeBudgetsEdit => 'Editar';

  @override
  String get financeBudgetsEmpty =>
      'Defina um limite mensal e o Vaelo avisa quando estiver apertado.';

  @override
  String get financeBudgetsSet => 'Definir orçamentos';

  @override
  String get financeBudgetsIntro =>
      'Os limites valem para todos os meses. Deixe um campo vazio para não ter limite.';

  @override
  String get financeMonthStart => 'O mês começa no';

  @override
  String get financeMonthStartDetail =>
      'Por exemplo, no dia do pagamento. Todos os valores de um mês seguem esse dia.';

  @override
  String get financeCarryOver => 'Levar o que sobrou';

  @override
  String get financeCarryOverDetail =>
      'O que sobrou de um orçamento no mês passado é somado a este mês.';

  @override
  String get financeCarryLast => 'Só do mês passado';

  @override
  String get financeCarryAll => 'Acumula a cada mês';

  @override
  String financeBudgetField(String name) {
    return 'Limite mensal para $name';
  }

  @override
  String get financeBudgetRemove => 'Remover limite';

  @override
  String get financeNoLimit => 'Sem limite';

  @override
  String get financeCategories => 'Para onde foi';

  @override
  String get financeOther => 'Outros';

  @override
  String get financeTrend => 'Gastos por mês';

  @override
  String get financeRecent => 'Registros recentes';

  @override
  String get financeHistory => 'Histórico';

  @override
  String get financeHistorySearch => 'Busque nas descrições';

  @override
  String get financeEmptyTitle => 'Um começo limpo';

  @override
  String get financeEmptyMessage => 'Adicione o que entra e o que sai. O mês se soma sozinho.';

  @override
  String get financeFieldAmount => 'Valor';

  @override
  String get financeAmountInvalid => 'Digite um valor maior que zero';

  @override
  String get financeFieldDescription => 'Descrição';

  @override
  String get financeFieldDescriptionHint => 'Para que foi?';

  @override
  String get financeFieldDay => 'Data';

  @override
  String get financeFieldStarred => 'Importante';

  @override
  String get financeFieldStarredDetail => 'Também aparece na sua linha da vida';

  @override
  String get financeFromSubscription => 'Registrado a partir de uma assinatura';

  @override
  String get financeDeleteTitle => 'Excluir este registro?';

  @override
  String get financeDeleteMessage => 'Ele some de todos os totais.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Renovações que ainda vêm neste mês: $amount';
  }

  @override
  String get entryPartAdd => 'Separar uma parte';

  @override
  String get entryPartAddDetail => 'Por exemplo o sabonete no meio das compras';

  @override
  String get entryPartsTooMuch => 'As partes passam do valor';

  @override
  String get entryReceipt => 'Recibo';

  @override
  String get rulesTitle => 'Regras de categorias';

  @override
  String get rulesIntro =>
      'Os pagamentos do seu banco com estas palavras recebem a categoria sozinhos.';

  @override
  String get rulesNew => 'Nova regra';

  @override
  String get rulesWords => 'Palavras no pagamento';

  @override
  String get rulesWordsHint => 'Por exemplo o nome de uma loja';

  @override
  String get rangeAny => 'Qualquer data';

  @override
  String get rangeOwn => 'Escolher os dias';

  @override
  String get rangeFirst => 'Primeiro dia';

  @override
  String get rangeLast => 'Último dia';

  @override
  String get accountsTitle => 'Contas';

  @override
  String get accountsField => 'Conta';

  @override
  String get accountsNone => 'Sem conta';

  @override
  String get accountsNew => 'Nova conta';

  @override
  String get accountsEdit => 'Editar conta';

  @override
  String get accountsTotal => 'Todas as contas juntas';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Onde está o seu dinheiro';

  @override
  String get accountsEmptyMessage =>
      'Adicione suas contas bancárias, cartões e dinheiro vivo para ver quanto há em cada um.';

  @override
  String get accountsNameHint => 'Por exemplo, Conta corrente';

  @override
  String get accountsOpening => 'O que havia no início';

  @override
  String get accountsOpeningDetail => 'Antes do primeiro registro que você adiciona no Vaelo.';

  @override
  String get accountsHas => 'Dinheiro';

  @override
  String get accountsOwes => 'Dívida';

  @override
  String get accountsGone => 'Conta excluída';

  @override
  String get accountsNoMoves => 'O que sai desta conta ou entra nela aparece aqui.';

  @override
  String get accountsDeleteTitle => 'Excluir esta conta?';

  @override
  String get accountsDeleteMessage =>
      'Os registros ficam, mas não pertencem mais a nenhuma conta.';

  @override
  String get transfersTitle => 'Transferências';

  @override
  String get transferNew => 'Transferir dinheiro';

  @override
  String get transferEdit => 'Editar transferência';

  @override
  String get transferFrom => 'De';

  @override
  String get transferTo => 'Para';

  @override
  String transferWay(String from, String to) {
    return 'De $from para $to';
  }

  @override
  String transferFromName(String name) {
    return 'De $name';
  }

  @override
  String transferToName(String name) {
    return 'Para $name';
  }

  @override
  String get transferSame => 'Escolha duas contas diferentes';

  @override
  String get transferNote => 'Uma transferência não conta como receita nem como despesa.';

  @override
  String get transferDeleteTitle => 'Excluir esta transferência?';

  @override
  String get statementTitle => 'Extrato bancário';

  @override
  String get statementImport => 'Importar extrato bancário';

  @override
  String get statementImportDetail =>
      'Adiciona os pagamentos de um arquivo do seu banco: CSV, OFX, QIF, CAMT ou MT940';

  @override
  String get statementEmpty =>
      'Nenhum pagamento encontrado. Escolha um arquivo CSV, OFX, QIF, CAMT ou MT940 do seu banco.';

  @override
  String get statementNothing => 'Nenhum pagamento com estas colunas';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamentos novos',
      one: '$count pagamento novo',
      zero: 'Nenhum pagamento novo',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamentos já estão no Vaelo e ficam de fora.',
      one: '$count pagamento já está no Vaelo e fica de fora.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamentos adicionados',
      one: '$count pagamento adicionado',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Colunas do arquivo';

  @override
  String statementColumn(String number) {
    return 'Coluna $number';
  }

  @override
  String get statementOrder => 'Ordem na data';

  @override
  String get statementDayFirst => 'Dia, depois mês';

  @override
  String get statementMonthFirst => 'Mês, depois dia';

  @override
  String get statementIncome => 'Coluna separada para receitas';

  @override
  String get statementPlus => 'Valores sem sinal de menos';

  @override
  String get subsTitle => 'Assinaturas';

  @override
  String get subsNew => 'Nova assinatura';

  @override
  String get subsEdit => 'Editar assinatura';

  @override
  String get subsPerMonth => 'Por mês';

  @override
  String get subsPerYear => 'Por ano';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count assinaturas ativas',
      one: '$count assinatura ativa',
      zero: 'Nenhuma assinatura ativa',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Próxima: $name, $day';
  }

  @override
  String get subsUpcoming => 'Em breve';

  @override
  String get subsPaused => 'Em pausa';

  @override
  String get subsOver => 'Encerrada';

  @override
  String subsInstalment(String number, String total) {
    return '$number de $total';
  }

  @override
  String get subsEmptyTitle => 'Nada renova ainda';

  @override
  String get subsEmptyMessage =>
      'Adicione o que você paga com regularidade. Cada renovação vira uma despesa no dia do vencimento.';

  @override
  String get subsFieldName => 'Nome';

  @override
  String get subsFieldNameHint => 'Por exemplo Streaming de música';

  @override
  String get subsFieldCycle => 'Ciclo de cobrança';

  @override
  String get subsWeekly => 'Semanal';

  @override
  String get subsMonthly => 'Mensal';

  @override
  String get subsQuarterly => 'Trimestral';

  @override
  String get subsYearly => 'Anual';

  @override
  String get subsPerWeekShort => '/ semana';

  @override
  String get subsPerMonthShort => '/ mês';

  @override
  String get subsPerQuarterShort => '/ trimestre';

  @override
  String get subsPerYearShort => '/ ano';

  @override
  String get subsFieldStart => 'Primeiro pagamento';

  @override
  String get subsFieldStartDetail => 'Renovações antes de hoje não são registradas';

  @override
  String get subsFieldNote => 'Nota';

  @override
  String get subsFieldNoteHint => 'Plano, conta ou como cancelar';

  @override
  String get subsReminderDay => 'No mesmo dia';

  @override
  String get subsPause => 'Pausar';

  @override
  String get subsResume => 'Retomar';

  @override
  String get subsPausedToast => 'Em pausa. Sem renovações até você retomar.';

  @override
  String get subsResumedToast => 'Retomada';

  @override
  String get subsDeleteTitle => 'Excluir esta assinatura?';

  @override
  String get subsDeleteMessage => 'Os pagamentos já registrados ficam no histórico.';

  @override
  String subsRenews(String day) {
    return 'Renova: $day';
  }

  @override
  String get subsBookedOnce =>
      'As renovações entram sozinhas nas suas despesas, uma única vez.';

  @override
  String get subsIncome => 'Receita fixa';

  @override
  String get subsIncomeNew => 'Nova receita fixa';

  @override
  String get subsIncomeEdit => 'Editar receita fixa';

  @override
  String subsIncomeNext(String day) {
    return 'Próximo pagamento: $day';
  }

  @override
  String get subsIncomeDeleteTitle => 'Excluir esta receita fixa?';

  @override
  String get calendarTitle => 'Calendário';

  @override
  String get calendarMonth => 'Mês';

  @override
  String get calendarWeek => 'Semana';

  @override
  String get calendarDay => 'Dia';

  @override
  String get calendarPreviousDay => 'Dia anterior';

  @override
  String get calendarNextDay => 'Próximo dia';

  @override
  String get calendarNewEvent => 'Novo evento';

  @override
  String get calendarEditEvent => 'Editar evento';

  @override
  String get calendarToday => 'Ir para hoje';

  @override
  String get calendarEvents => 'Eventos';

  @override
  String get calendarFilterTasks => 'Tarefas';

  @override
  String get calendarFilterHabits => 'Hábitos';

  @override
  String get calendarFilterGoals => 'Metas';

  @override
  String get calendarFilterMoney => 'Renovações';

  @override
  String get calendarNothing => 'Nada planejado';

  @override
  String get calendarNothingMessage => 'Um dia livre. Aproveite ou preencha.';

  @override
  String get calendarUpcoming => 'Próximos eventos';

  @override
  String get calendarNoUpcoming => 'Nenhum evento nos próximos 60 dias.';

  @override
  String get calendarFieldTitle => 'Título';

  @override
  String get calendarFieldTitleHint => 'O que vai acontecer?';

  @override
  String get calendarFieldAllDay => 'O dia todo';

  @override
  String get calendarFieldStarts => 'Começa';

  @override
  String get calendarFieldEnds => 'Termina';

  @override
  String get calendarFieldLocation => 'Local';

  @override
  String get calendarFieldLocationHint => 'Onde?';

  @override
  String get calendarFieldNotes => 'Notas';

  @override
  String get calendarFieldNotesHint => 'O que vale lembrar';

  @override
  String get calendarEndInvalid => 'O fim é anterior ao início';

  @override
  String get calendarDeleteTitle => 'Excluir este evento?';

  @override
  String get calendarDeleteMessage => 'O evento e o lembrete dele são removidos.';

  @override
  String get calendarGoalDue => 'Data-alvo da meta';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Marco de $goal';
  }

  @override
  String get calendarHabitDone => 'Feito';

  @override
  String get calendarRenewal => 'Renovação de assinatura';

  @override
  String get calendarPreviousWeek => 'Semana anterior';

  @override
  String get calendarNextWeek => 'Próxima semana';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
      zero: 'nada planejado',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'até $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Só $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return '$day e depois';
  }

  @override
  String get calendarDeleteAll => 'Todas as datas';

  @override
  String get calendarFieldUntil => 'Repetir até';

  @override
  String get calendarSaveTitle => 'O que deve mudar?';

  @override
  String get focusTitle => 'Foco';

  @override
  String get focusToday => 'Foco de hoje';

  @override
  String focusGoalOf(String goal) {
    return 'meta: $goal';
  }

  @override
  String get focusStart => 'Começar';

  @override
  String get focusPhaseFocus => 'Foco';

  @override
  String get focusPhaseShortBreak => 'Pausa curta';

  @override
  String get focusPhaseLongBreak => 'Pausa longa';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Rodada $round de $rounds';
  }

  @override
  String get focusPause => 'Pausar';

  @override
  String get focusResume => 'Retomar';

  @override
  String get focusFinish => 'Encerrar agora';

  @override
  String get focusSkipBreak => 'Pular a pausa';

  @override
  String get focusFinishTitle => 'Encerrar esta sessão?';

  @override
  String focusFinishMessage(String minutes) {
    return 'O tempo de foco até agora é mantido: $minutes.';
  }

  @override
  String get focusFinishShortMessage => 'Passou menos de um minuto, então nada é registrado.';

  @override
  String get focusPausedState => 'Em pausa';

  @override
  String get focusReturn => 'Abrir sessão';

  @override
  String focusEndsAt(String time) {
    return 'Termina às $time';
  }

  @override
  String focusSince(String time) {
    return 'Desde $time';
  }

  @override
  String get focusPlanTitle => 'Ritmo';

  @override
  String get focusPlanEdit => 'Ajustar o ritmo';

  @override
  String get focusFieldLength => 'Foco';

  @override
  String get focusFieldShortBreak => 'Pausa curta';

  @override
  String get focusFieldLongBreak => 'Pausa longa';

  @override
  String get focusFieldRounds => 'Rodadas antes da pausa longa';

  @override
  String get focusFieldGoal => 'Meta diária';

  @override
  String get focusOpenEnded => 'Cronômetro';

  @override
  String get focusOpenEndedDetail => 'Conta para cima até você terminar';

  @override
  String get focusPresets => 'Seus ritmos';

  @override
  String get focusPresetName => 'Salvar este ritmo como…';

  @override
  String get focusAutoStart => 'Continuar sozinho';

  @override
  String get focusAutoStartDetail =>
      'Pausas e rodadas se seguem sem nenhum toque enquanto o Vaelo está aberto';

  @override
  String get focusKeepAwake => 'Manter a tela ligada';

  @override
  String get focusKeepAwakeDetail => 'Enquanto o timer está à vista';

  @override
  String get focusTask => 'Trabalhando em';

  @override
  String get focusTaskNone => 'Nada específico';

  @override
  String get focusTaskPick => 'Em que você vai trabalhar?';

  @override
  String get focusDoneTitle => 'Muito bem';

  @override
  String focusDoneMessage(String time) {
    return '$time de atenção total.';
  }

  @override
  String get focusBreakDoneTitle => 'Mais leve?';

  @override
  String get focusBreakDoneMessage => 'Sua pausa acabou. Quando você quiser.';

  @override
  String get focusStartShortBreak => 'Iniciar pausa curta';

  @override
  String get focusStartLongBreak => 'Iniciar pausa longa';

  @override
  String get focusStartNext => 'Iniciar próxima rodada';

  @override
  String get focusLeave => 'Por agora é só';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Esta semana';

  @override
  String get focusGoalLine => 'Meta';

  @override
  String get focusHistory => 'Histórico de sessões';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      one: '$count sessão',
      zero: 'Nenhuma sessão',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Adicionar uma sessão';

  @override
  String get focusSessionEdit => 'Editar sessão';

  @override
  String get focusSessionLength => 'Tempo de foco';

  @override
  String get focusSessionAhead => 'Esta sessão terminaria no futuro';

  @override
  String get focusAverage => 'Média por dia ativo';

  @override
  String get focusBestDay => 'Melhor dia';

  @override
  String get focusSessionFull => 'Concluída';

  @override
  String get focusSessionPart => 'Encerrada antes';

  @override
  String get focusDeleteTitle => 'Excluir esta sessão?';

  @override
  String get focusDeleteMessage => 'O tempo e os XP dela são removidos.';

  @override
  String get focusEmptyTitle => 'Espaço para pensar';

  @override
  String get focusEmptyMessage => 'Escolha uma coisa, inicie o timer e deixe o resto esperar.';

  @override
  String get focusExactTitle => 'Deixe o timer tocar na hora';

  @override
  String get focusExactMessage =>
      'O Android pode atrasar o sinal final se o Vaelo não puder definir alarmes exatos.';

  @override
  String get focusExactAllow => 'Permitir';

  @override
  String get focusMinimize => 'Minimizar';

  @override
  String get journalTitle => 'Diário';

  @override
  String get journalToday => 'Como foi o dia de hoje?';

  @override
  String get journalWrite => 'Escrever a página de hoje';

  @override
  String get journalContinue => 'Continuar a página de hoje';

  @override
  String get journalSearch => 'Busque nas suas páginas';

  @override
  String get journalMoodQuestion => 'Como você se sente?';

  @override
  String get journalMoodRough => 'Péssimo';

  @override
  String get journalMoodLow => 'Para baixo';

  @override
  String get journalMoodSteady => 'Estável';

  @override
  String get journalMoodGood => 'Bem';

  @override
  String get journalMoodRadiant => 'Radiante';

  @override
  String get journalHighlight => 'O melhor momento do dia';

  @override
  String get journalHighlightHint => 'Algo pequeno também conta';

  @override
  String get journalRating => 'Como foi o dia no geral?';

  @override
  String journalRatingValue(String rating) {
    return '$rating de 10';
  }

  @override
  String get journalQuestions => 'Três perguntas';

  @override
  String get journalOwnQuestions => 'Suas próprias perguntas';

  @override
  String get journalOwnIntro => 'O diário faz estas perguntas todos os dias.';

  @override
  String get journalQuestionNew => 'Nova pergunta';

  @override
  String get journalQuestionEdit => 'Editar pergunta';

  @override
  String get journalQuestionHint => 'Por exemplo: o que me fez rir?';

  @override
  String get journalQuestionDrop => 'Parar de perguntar';

  @override
  String get journalQuestionsAside => 'Não são mais feitas';

  @override
  String get journalQuestionAgain => 'Perguntar de novo';

  @override
  String get journalVaeloQuestions => 'Perguntas do Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Três por dia, sempre diferentes';

  @override
  String get journalAnswerHint => 'Sua resposta';

  @override
  String get journalReflection => 'Mais alguma coisa na cabeça?';

  @override
  String get journalReflectionHint => 'Escreva à vontade. Isto fica no seu aparelho.';

  @override
  String get journalPromptGrateful => 'Pelo que você sente gratidão hoje?';

  @override
  String get journalPromptLearned => 'O que você aprendeu hoje?';

  @override
  String get journalPromptProud => 'Do que você se orgulha hoje?';

  @override
  String get journalPromptChallenge => 'O que foi difícil e como você lidou com isso?';

  @override
  String get journalPromptEnergy => 'O que te deu energia e o que tirou?';

  @override
  String get journalPromptKindness => 'Quem foi gentil com você, ou quem você ajudou?';

  @override
  String get journalPromptDifferently => 'O que você faria diferente?';

  @override
  String get journalPromptLookingForward => 'O que você espera com alegria?';

  @override
  String get journalPromptLetGo => 'O que você pode deixar para trás esta noite?';

  @override
  String get journalEmptyTitle => 'Sua história começa aqui';

  @override
  String get journalEmptyMessage =>
      'Poucas linhas sinceras por dia. Criptografadas e só neste aparelho.';

  @override
  String get journalEntries => 'Páginas';

  @override
  String get journalMonthEmpty => 'Nenhuma página neste mês.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias seguidos',
      one: '$days dia seguido',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => 'Excluir esta página?';

  @override
  String get journalNoWords => 'Só o humor';

  @override
  String get journalPrivate => 'Privado. Nunca sai deste aparelho.';

  @override
  String get journalFuture => 'Este dia ainda não chegou.';

  @override
  String get reviewTitle => 'Resumo da semana';

  @override
  String get reviewScore => 'Pontuação da semana';

  @override
  String reviewScoreUp(String points) {
    return '$points pontos a mais que na semana anterior';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points pontos a menos que na semana anterior';
  }

  @override
  String get reviewScoreSame => 'Igual à semana anterior';

  @override
  String get reviewScoreNone =>
      'Ainda há poucos dados. A pontuação aparece quando você planeja, registra ou foca.';

  @override
  String get reviewCompleted => 'Concluídas';

  @override
  String get reviewPostponed => 'Adiadas';

  @override
  String get reviewHabitRate => 'Hábitos mantidos';

  @override
  String get reviewFocusTime => 'Tempo de foco';

  @override
  String get reviewCompletedTasks => 'O que você concluiu';

  @override
  String get reviewPostponedTasks => 'O que ficou para depois';

  @override
  String get reviewNoCompleted => 'Nenhuma tarefa concluída nesta semana.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'e mais $count');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Hábitos';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done de $expected';
  }

  @override
  String get reviewGoals => 'Metas em movimento';

  @override
  String reviewGoalChange(String before, String after) {
    return 'De $before para $after';
  }

  @override
  String get reviewNoGoals => 'Nenhuma meta avançou nesta semana.';

  @override
  String get reviewMoney => 'Dinheiro';

  @override
  String get reviewMoneyNet => 'Sobra';

  @override
  String get reviewMood => 'Humor médio';

  @override
  String get reviewNotes => 'Suas notas';

  @override
  String get reviewWins => 'O que deu certo?';

  @override
  String get reviewWinsHint => 'Vitórias, grandes e pequenas';

  @override
  String get reviewLessons => 'O que você leva com você?';

  @override
  String get reviewLessonsHint => 'Algo para manter, mudar ou parar';

  @override
  String get reviewIntentions => 'Intenções desta semana';

  @override
  String get reviewNextIntentions => 'Definir para a próxima semana';

  @override
  String get reviewIntentionHint => 'Uma coisa que importa';

  @override
  String get reviewIntentionRemove => 'Remover intenção';

  @override
  String get reviewIntention => 'Intenção';

  @override
  String get reviewNoIntentions => 'Nada definido para esta semana.';

  @override
  String get achTitle => 'Conquistas';

  @override
  String achLevel(String level) {
    return 'Nível $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP para o nível $level';
  }

  @override
  String get achBadges => 'Medalhas';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked de $total';
  }

  @override
  String get achGroupTasks => 'Coisas feitas';

  @override
  String get achGroupHabits => 'Hábitos';

  @override
  String get achGroupFocus => 'Foco';

  @override
  String get achGroupGoals => 'Metas';

  @override
  String get achGroupReflection => 'Reflexão';

  @override
  String get achGroupConsistency => 'Constância';

  @override
  String achProgress(String value, String target) {
    return '$value de $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Conquistada: $day';
  }

  @override
  String get achLocked => 'Ainda não conquistada';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Mundos de cor';

  @override
  String get achRewardsMessage => 'Novos níveis liberam novas cores para o app inteiro.';

  @override
  String achRewardLocked(String level) {
    return 'Libera no nível $level';
  }

  @override
  String get achRewardApplied => 'Em uso';

  @override
  String get achHistory => 'Histórico de XP';

  @override
  String get achHistoryEmpty => 'Os XP aparecem aqui assim que você conclui algo.';

  @override
  String get achXpWeek => 'XP nos últimos 7 dias';

  @override
  String get achSourceTask => 'Tarefa concluída';

  @override
  String get achSourceHabit => 'Hábito mantido';

  @override
  String get achSourceFocus => 'Sessão de foco';

  @override
  String get achSourceGoal => 'Meta alcançada';

  @override
  String get achSourceMilestone => 'Marco alcançado';

  @override
  String get achSourceJournal => 'Página de diário';

  @override
  String get achSourceReview => 'Resumo da semana';

  @override
  String get achSourceAchievement => 'Medalha conquistada';

  @override
  String get achUnlockedTitle => 'Medalha conquistada';

  @override
  String achLevelUpTitle(String level) {
    return 'Nível $level';
  }

  @override
  String get achLevelUpMessage => 'Seu trabalho constante está aparecendo.';

  @override
  String achLevelUpReward(String name) {
    return '$name já está disponível em Mundos de cor.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medalhas conquistadas',
      one: '$count medalha conquistada',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'Você não parou. Encontre todas em Conquistas.';

  @override
  String get achContinue => 'Continuar';

  @override
  String get achView => 'Ver todas';

  @override
  String get auraDawn => 'Aurora';

  @override
  String get auraTide => 'Maré';

  @override
  String get auraPolar => 'Polar';

  @override
  String get auraRosewood => 'Jacarandá';

  @override
  String get auraMeadow => 'Campina';

  @override
  String get auraTwilight => 'Crepúsculo';

  @override
  String get auraSolar => 'Solar';

  @override
  String get badgeFirstStep => 'Primeiro passo';

  @override
  String get badgeFirstStepInfo => 'Conclua sua primeira tarefa';

  @override
  String get badgeSteadyHands => 'Mãos firmes';

  @override
  String get badgeSteadyHandsInfo => 'Conclua 25 tarefas';

  @override
  String get badgeCentury => 'Centena';

  @override
  String get badgeCenturyInfo => 'Conclua 100 tarefas';

  @override
  String get badgeUnstoppable => 'Sem freio';

  @override
  String get badgeUnstoppableInfo => 'Conclua 500 tarefas';

  @override
  String get badgeEyeOnTheBall => 'De olho no alvo';

  @override
  String get badgeEyeOnTheBallInfo => 'Conclua 20 tarefas de prioridade alta';

  @override
  String get badgeThreeInARow => 'Três seguidos';

  @override
  String get badgeThreeInARowInfo => 'Conclua uma tarefa em 3 dias seguidos';

  @override
  String get badgeWeekOfWins => 'Semana de vitórias';

  @override
  String get badgeWeekOfWinsInfo => 'Conclua uma tarefa em 7 dias seguidos';

  @override
  String get badgeMonthOfWins => 'Mês de vitórias';

  @override
  String get badgeMonthOfWinsInfo => 'Conclua uma tarefa em 30 dias seguidos';

  @override
  String get badgeSeedPlanted => 'Semente plantada';

  @override
  String get badgeSeedPlantedInfo => 'Marque um hábito pela primeira vez';

  @override
  String get badgeWeekStreak => 'Ritmo';

  @override
  String get badgeWeekStreakInfo => 'Alcance uma sequência de 7 em um hábito';

  @override
  String get badgeTakingRoot => 'Criando raízes';

  @override
  String get badgeTakingRootInfo => 'Alcance uma sequência de 21 em um hábito';

  @override
  String get badgeSecondNature => 'Segunda natureza';

  @override
  String get badgeSecondNatureInfo => 'Alcance uma sequência de 66 em um hábito';

  @override
  String get badgeHundredCheckIns => 'Cem vezes';

  @override
  String get badgeHundredCheckInsInfo => 'Marque hábitos 100 vezes';

  @override
  String get badgeDeepBreath => 'Respire fundo';

  @override
  String get badgeDeepBreathInfo => 'Conclua sua primeira sessão de foco';

  @override
  String get badgeInTheZone => 'No embalo';

  @override
  String get badgeInTheZoneInfo => 'Foque por 2 horas em um dia';

  @override
  String get badgeTenHours => 'Dez horas de calma';

  @override
  String get badgeTenHoursInfo => 'Foque por 10 horas no total';

  @override
  String get badgeFiftyHours => 'Mestre do silêncio';

  @override
  String get badgeFiftyHoursInfo => 'Foque por 50 horas no total';

  @override
  String get badgeFirstMilestone => 'No mapa';

  @override
  String get badgeFirstMilestoneInfo => 'Alcance seu primeiro marco';

  @override
  String get badgeSummit => 'Topo';

  @override
  String get badgeSummitInfo => 'Conclua uma meta';

  @override
  String get badgeMountainRange => 'Cordilheira';

  @override
  String get badgeMountainRangeInfo => 'Conclua 5 metas';

  @override
  String get badgeDearDiary => 'Querido diário';

  @override
  String get badgeDearDiaryInfo => 'Escreva sua primeira página de diário';

  @override
  String get badgeHonestWeek => 'Semana sincera';

  @override
  String get badgeHonestWeekInfo => 'Escreva no diário em 7 dias seguidos';

  @override
  String get badgePenInHand => 'Caneta na mão';

  @override
  String get badgePenInHandInfo => 'Escreva 25 notas';

  @override
  String get badgeLookingBack => 'Olhar para trás';

  @override
  String get badgeLookingBackInfo => 'Escreva seu primeiro resumo da semana';

  @override
  String get badgeFourSundays => 'Quatro domingos';

  @override
  String get badgeFourSundaysInfo => 'Escreva 4 resumos da semana';

  @override
  String get badgeLevelFive => 'Em ascensão';

  @override
  String get badgeLevelFiveInfo => 'Alcance o nível 5';

  @override
  String get badgeLevelTen => 'Sol a pino';

  @override
  String get badgeLevelTenInfo => 'Alcance o nível 10';

  @override
  String get badgeSaveTheDate => 'Data marcada';

  @override
  String get badgeSaveTheDateInfo => 'Adicione seu primeiro evento ao calendário';

  @override
  String get badgeWellPlanned => 'Bem planejado';

  @override
  String get badgeWellPlannedInfo => 'Adicione 25 eventos ao calendário';

  @override
  String get badgeEveryCoin => 'Cada centavo conta';

  @override
  String get badgeEveryCoinInfo => 'Registre sua primeira receita ou despesa';

  @override
  String get badgeClearView => 'Contas claras';

  @override
  String get badgeClearViewInfo => 'Registre receitas ou despesas em 30 dias diferentes';

  @override
  String get badgeInThePlus => 'No azul';

  @override
  String get badgeInThePlusInfo => 'Termine um mês com mais receitas do que despesas';

  @override
  String get timelineTitle => 'Linha da vida';

  @override
  String get timelineTasks => 'Tarefas';

  @override
  String get timelineHabits => 'Hábitos';

  @override
  String get timelineGoals => 'Metas';

  @override
  String get timelineFocus => 'Foco';

  @override
  String get timelineJournal => 'Diário';

  @override
  String get timelineNotes => 'Notas';

  @override
  String get timelineMoney => 'Dinheiro';

  @override
  String get timelineBadges => 'Medalhas';

  @override
  String get timelineTaskDone => 'Tarefa concluída';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sequência de $days dias alcançada',
      one: 'Sequência de $days dia alcançada',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Marco alcançado';

  @override
  String get timelineGoal => 'Meta concluída';

  @override
  String timelineFocused(String time) {
    return 'Foco por $time';
  }

  @override
  String get timelineJournalWritten => 'Página de diário escrita';

  @override
  String get timelineNoteWritten => 'Nota escrita';

  @override
  String get timelineEvent => 'Evento';

  @override
  String get timelineReview => 'Revisão de uma semana';

  @override
  String timelineMoneyIn(String amount) {
    return 'Recebido: $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Gasto: $amount';
  }

  @override
  String get timelineBadge => 'Medalha conquistada';

  @override
  String get timelineEmptyTitle => 'Sua linha começa hoje';

  @override
  String get timelineEmptyMessage =>
      'Tarefas concluídas, sequências, notas e marcos se reúnem aqui.';

  @override
  String get timelineAllTime => 'Todo o período';

  @override
  String get statsTitle => 'Estatísticas';

  @override
  String get statsDay => 'Dia';

  @override
  String get statsWeek => 'Semana';

  @override
  String get statsMonth => 'Mês';

  @override
  String get statsYear => 'Ano';

  @override
  String statsYearTitle(String year) {
    return 'Seu $year';
  }

  @override
  String get statsYearBest => 'Mês mais forte';

  @override
  String get statsYearHabit => 'Hábito mais mantido';

  @override
  String get statsScore => 'Produtividade';

  @override
  String get statsScoreInfo => 'Como funciona a pontuação';

  @override
  String get statsScoreExplain =>
      'A pontuação pondera tarefas concluídas (40), hábitos mantidos (30), foco em relação à sua meta (20) e dias de diário (10). O que você não usa fica de fora, então nunca puxa a nota para baixo.';

  @override
  String get statsNoData => 'Nada registrado neste período';

  @override
  String get statsNoDataMessage =>
      'Planeje uma tarefa, marque um hábito ou foque por um tempo.';

  @override
  String get statsGrowth => 'Crescimento ao longo do tempo';

  @override
  String get statsTasks => 'Tarefas';

  @override
  String get statsTaskRate => 'Taxa de conclusão';

  @override
  String get statsTasksDone => 'Concluídas por dia';

  @override
  String get statsTasksDoneMonth => 'Concluídas por mês';

  @override
  String statsDoneOf(String done, String total) {
    return '$done de $total feitas';
  }

  @override
  String get statsHabits => 'Hábitos';

  @override
  String get statsHabitRate => 'Taxa de sucesso';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done de $expected mantidos';
  }

  @override
  String get statsFocus => 'Foco';

  @override
  String get statsFocusPerDay => 'Foco por dia';

  @override
  String get statsFocusPerMonth => 'Foco por mês';

  @override
  String get statsGoals => 'Progresso das metas';

  @override
  String get statsMoney => 'Dinheiro';

  @override
  String get statsMoneyPerDay => 'Gasto por dia';

  @override
  String get statsMood => 'Humor';

  @override
  String get statsPrevious => 'Período anterior';

  @override
  String get statsNext => 'Próximo período';

  @override
  String statsPoints(String points) {
    return '$points pts';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points em relação ao período anterior';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points em relação ao período anterior';
  }

  @override
  String get statsVersusSame => 'Sem mudança em relação ao período anterior';

  @override
  String get dashMorning => 'Bom dia';

  @override
  String get dashAfternoon => 'Boa tarde';

  @override
  String get dashEvening => 'Boa noite';

  @override
  String get dashNight => 'Boa noite';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'do dia concluído';

  @override
  String get dashNothingPlanned => 'Nada planejado ainda';

  @override
  String get dashClear => 'Tudo feito por hoje';

  @override
  String get dashArcLabel => 'Progresso de hoje';

  @override
  String get dashAgenda => 'A seguir';

  @override
  String get dashAgendaEmpty => 'Seu dia está aberto. Adicione o que mais importa.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prioridades',
      one: '$count prioridade',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Em breve';

  @override
  String get dashOverdue => 'Atrasadas';

  @override
  String get dashOverdueMove => 'Mover tudo para hoje';

  @override
  String get dashOverdueMoved => 'Movido para hoje';

  @override
  String get dashHabits => 'Hábitos';

  @override
  String dashHabitsCount(String done, String total) {
    return '$done de $total';
  }

  @override
  String dashHabitsMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hábitos perdidos ontem',
      one: '$count hábito perdido ontem',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Comece com um hábito pequeno.';

  @override
  String get dashGoals => 'Metas';

  @override
  String get dashGoalsEmpty => 'O que você gostaria de alcançar?';

  @override
  String get dashFocus => 'Foco de hoje';

  @override
  String get dashFocusStart => 'Começar';

  @override
  String get dashMoney => 'Dinheiro neste mês';

  @override
  String dashMoneySpent(String month) {
    return 'gastos em $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Registre a primeira despesa de $month.';
  }

  @override
  String get dashMood => 'Como você está?';

  @override
  String get dashReviewReady => 'O resumo da sua semana está pronto';

  @override
  String get dashReviewReadyMessage => 'Veja como foi a semana e prepare a próxima.';

  @override
  String get dashIntentions => 'Intenções da semana';

  @override
  String get dashIntentionsEmpty => 'Escolha o que importa nesta semana.';

  @override
  String get dashSpark => 'Um pensamento para hoje';

  @override
  String get dashMemories => 'Neste dia';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Há $count meses',
      one: 'Há 1 mês',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Há $count anos',
      one: 'Há 1 ano',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Personalizar Hoje';

  @override
  String get dashCustomizeMessage => 'Arraste para reordenar. Desligue o que não precisa.';

  @override
  String get dashQuickTask => 'Tarefa';

  @override
  String get dashQuickHabit => 'Hábito';

  @override
  String get dashQuickGoal => 'Meta';

  @override
  String get dashQuickNote => 'Nota';

  @override
  String get dashQuickExpense => 'Despesa';

  @override
  String get dashQuickIncome => 'Receita';

  @override
  String get dashQuickEvent => 'Evento';

  @override
  String get dashQuickFocus => 'Foco';

  @override
  String get dashQuickJournal => 'Diário';

  @override
  String get dashCreateTitle => 'O que você tem em mente?';

  @override
  String get shareTitle => 'O que isto deve virar?';

  @override
  String get shareUnknown => 'O Vaelo não consegue abrir este arquivo.';

  @override
  String get spark1 => 'Uma coisa pronta vale mais que cinco começadas.';

  @override
  String get spark2 => 'Pequenos passos, dados todo dia, viram distância.';

  @override
  String get spark3 => 'Comece antes de se sentir pronto.';

  @override
  String get spark4 => 'Descansar faz parte do trabalho, não é uma fuga dele.';

  @override
  String get spark5 => 'Faça o difícil enquanto o dia é jovem.';

  @override
  String get spark6 => 'O que você repete é o que você se torna.';

  @override
  String get spark7 => 'Deixe no dia um espaço para a sorte.';

  @override
  String get spark8 =>
      'O progresso gosta de companhia. Junte um hábito a algo que você já faz.';

  @override
  String get spark9 => 'Um plano claro é um tipo de calma.';

  @override
  String get spark10 => 'Você não precisa fazer tudo. Só a próxima coisa.';

  @override
  String get spark11 => 'Atenção é o presente mais raro. Dê a uma coisa só.';

  @override
  String get spark12 => 'Ontem é uma lição, não uma sentença.';

  @override
  String get spark13 => 'Faça com que começar seja fácil e pular seja difícil.';

  @override
  String get spark14 => 'Diga não uma vez e você diz sim a algo melhor.';

  @override
  String get spark15 => 'Devagar é suave, e o suave chega lá.';

  @override
  String get spark16 => 'Celebre os dias comuns. Eles carregam o resto.';

  @override
  String get spark17 => 'Se leva dois minutos, que sejam dois minutos agora.';

  @override
  String get spark18 => 'O sol nasce em silêncio. O bom trabalho também.';

  @override
  String get spark19 => 'Termine o dia e deixe-o ir.';

  @override
  String get spark20 => 'A curiosidade leva você mais longe que a pressão.';

  @override
  String get spark21 => 'Anote, e sua mente pode soltar.';

  @override
  String get hubTitle => 'Espaços';

  @override
  String get hubPlan => 'Planejar';

  @override
  String get hubReflect => 'Refletir';

  @override
  String get hubGrow => 'Crescer';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos hoje',
      one: '$count evento hoje',
      zero: 'Nenhum evento hoje',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metas ativas',
      one: '$count meta ativa',
      zero: 'Nenhuma meta ativa',
    );
    return '$_temp0';
  }

  @override
  String hubNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '$count nota',
      zero: 'Nenhuma nota ainda',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount gastos neste mês';
  }

  @override
  String hubFocus(String time) {
    return '$time hoje';
  }

  @override
  String get hubFocusRunning => 'Sessão em andamento';

  @override
  String get hubJournalToday => 'Escrito hoje';

  @override
  String get hubJournalOpen => 'Nada escrito hoje';

  @override
  String hubReview(String day) {
    return 'Semana de $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Nível $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Desde $date';
  }

  @override
  String get hubStatistics => 'Relatórios e crescimento';

  @override
  String get hubSettings => 'Visual, lembretes, backup';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsName => 'Seu nome';

  @override
  String get settingsNameHint => 'Como o Vaelo cumprimenta você';

  @override
  String get settingsNameNone => 'Não definido';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsPureBlack => 'Preto puro';

  @override
  String get settingsPureBlackDetail => 'Economiza bateria em telas OLED';

  @override
  String get settingsReducedEffects => 'Reduzir efeitos';

  @override
  String get settingsReducedEffectsDetail =>
      'Menos desfoque e movimento, mais fluido em celulares antigos';

  @override
  String get settingsCelebrations => 'Comemorações';

  @override
  String get settingsCelebrationsDetail => 'Mostra uma mensagem a cada novo nível e medalha';

  @override
  String get settingsRegion => 'Idioma e região';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageName => 'Português (Brasil)';

  @override
  String get settingsLanguageSystem => 'Igual ao aparelho';

  @override
  String get settingsCurrency => 'Moeda';

  @override
  String get settingsCurrencyDetail => 'Muda o símbolo, os valores continuam iguais';

  @override
  String get settingsOrganize => 'Organizar';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsNotificationsOn => 'Ligadas';

  @override
  String get settingsNotificationsOff => 'Desligadas';

  @override
  String get settingsData => 'Dados e backup';

  @override
  String get settingsAbout => 'Sobre o Vaelo';

  @override
  String get settingsMore => 'Mais';

  @override
  String get settingsFirstWeekday => 'A semana começa em';

  @override
  String get settingsDayHours => 'Meu dia';

  @override
  String get settingsDayHoursDetail => 'O arco em Hoje vai do primeiro ao segundo horário.';

  @override
  String get settingsSwipeRight => 'Deslizar tarefas para a direita';

  @override
  String get settingsSwipeLeft => 'Deslizar tarefas para a esquerda';

  @override
  String get settingsDayStart => 'Meu dia começa às';

  @override
  String get settingsDayEnd => 'Meu dia termina às';

  @override
  String get settingsLock => 'Bloqueio do app';

  @override
  String get settingsLockDetail => 'Abre com sua digital, seu rosto ou o PIN do celular';

  @override
  String get settingsLockMissing => 'Primeiro configure um bloqueio de tela no celular.';

  @override
  String get settingsLockAfter => 'Bloquear após';

  @override
  String get settingsHideButtons => 'Lembretes sem botões';

  @override
  String get settingsHideButtonsDetail =>
      'Quem não abre o app não pode concluir nem adiar nada.';

  @override
  String get settingsLockAtOnce => 'Imediatamente';

  @override
  String get settingsHide => 'Ocultar nos apps recentes';

  @override
  String get settingsHideDetail =>
      'Mostra um cartão vazio ali. No Android 12 e anteriores, isso também bloqueia capturas de tela.';

  @override
  String get settingsHideTitles => 'Ocultar títulos em lembretes e widgets';

  @override
  String get settingsHideTitlesDetail => 'Eles dizem só que há algo a fazer, não o quê.';

  @override
  String get settingsPromise => 'Como seus dados são protegidos';

  @override
  String get notifTitle => 'Notificações';

  @override
  String get notifBlockedTitle => 'As notificações estão desligadas';

  @override
  String get notifBlockedMessage => 'No momento, o Android não deixa o Vaelo avisar você.';

  @override
  String get notifAllow => 'Permitir';

  @override
  String get notifTopics => 'Lembre-me de';

  @override
  String get notifTopicTasks => 'Tarefas';

  @override
  String get notifTopicHabits => 'Hábitos';

  @override
  String get notifTopicEvents => 'Eventos';

  @override
  String get notifTopicSubscriptions => 'Renovações de assinaturas';

  @override
  String get notifTopicFocus => 'Sessões de foco e pausas';

  @override
  String get notifTopicBudgets => 'Orçamentos quase esgotados';

  @override
  String get notifTopicGoals => 'Metas e marcos';

  @override
  String get notifSummary => 'Resumo do dia';

  @override
  String get notifSummaryDetail => 'O que está planejado, todo dia neste horário';

  @override
  String get notifSnooze => 'Tempo de adiamento';

  @override
  String get notifSnoozeDetail => 'Quando você adia um lembrete';

  @override
  String get notifAllDay => 'Horário para itens de dia inteiro';

  @override
  String get notifAllDayDetail => 'Tarefas e eventos sem horário, e renovações';

  @override
  String get notifExact => 'Horário exato';

  @override
  String get notifExactOn => 'Os lembretes tocam no minuto certo';

  @override
  String get notifExactOff => 'O Android pode atrasar os lembretes em alguns minutos';

  @override
  String get notifLocal =>
      'Cada lembrete é criado neste aparelho. Nada é enviado pela internet.';

  @override
  String get notifJournalDetail => 'Todos os dias, a menos que você já tenha escrito';

  @override
  String get notifReviewDetail => 'No último dia da semana';

  @override
  String get notifBackupDetail => '30 dias depois do último';

  @override
  String get dataTitle => 'Dados e backup';

  @override
  String get dataBackup => 'Backup';

  @override
  String get dataBackupCreate => 'Criar backup';

  @override
  String get dataBackupPlain => 'Sem senha, qualquer pessoa que tenha o arquivo pode ler.';

  @override
  String get dataBackupSaved => 'Backup salvo';

  @override
  String get dataRestore => 'Restaurar backup';

  @override
  String get dataRestoreDetail => 'Substitui o que está neste aparelho';

  @override
  String get dataRestoreParts => 'O que você quer de volta?';

  @override
  String get dataRestoreTitle => 'Restaurar este backup?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Backup de $date ($rows). Tudo o que está no Vaelo agora é substituído.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'O que o backup de $date tem destas partes substitui o que está lá agora: $parts. Todo o resto fica como está.';
  }

  @override
  String dataRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '$count registro',
    );
    return '$_temp0';
  }

  @override
  String get dataRestoreConfirm => 'Restaurar';

  @override
  String get dataRestored => 'Backup restaurado';

  @override
  String get dataExport => 'Exportar';

  @override
  String get dataExportDetail => 'Arquivos CSV para planilhas';

  @override
  String get dataExportTasks => 'Tarefas';

  @override
  String get dataExportHabits => 'Registros de hábitos';

  @override
  String get dataExportMoney => 'Registros de dinheiro';

  @override
  String get dataExportFocus => 'Sessões de foco';

  @override
  String get dataExportSaved => 'Arquivo salvo';

  @override
  String get dataExportPages => 'Arquivos PDF ou de texto';

  @override
  String get dataExportNotesPhotos =>
      'Sem fotos. Uma única nota pode ser salva junto com suas fotos.';

  @override
  String get exportFormat => 'Salvar como';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Fica bom no papel e em qualquer tela';

  @override
  String get exportText => 'Arquivo de texto';

  @override
  String get exportTextDetail => 'Só as palavras, abre em qualquer lugar';

  @override
  String get exportNothing => 'Ainda não há nada para salvar.';

  @override
  String get calendarFileExport => 'Exportar calendário';

  @override
  String get calendarFileExportDetail =>
      'Eventos e tarefas abertas para outros apps de calendário (.ics)';

  @override
  String get calendarFileImport => 'Importar calendário';

  @override
  String get calendarFileImportDetail => 'Adiciona os eventos e as tarefas de um arquivo .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionar $count itens?',
      one: 'Adicionar $count item?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'O que já está no Vaelo fica como está.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens já existem e ficam de fora.',
      one: '$count item já existe e fica de fora.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count itens se repetem de um jeito que o Vaelo não conhece. Só as primeiras datas são adicionadas.',
      one:
          '$count item se repete de um jeito que o Vaelo não conhece. Só a primeira data é adicionada.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens adicionados',
      one: '$count item adicionado',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'Não há nada de novo neste arquivo.';

  @override
  String get calendarFileError => 'Este arquivo não é um calendário.';

  @override
  String get dataReset => 'Começar do zero';

  @override
  String get dataResetAction => 'Excluir todos os dados';

  @override
  String get dataResetDetail => 'Apaga todas as tarefas, notas, registros e ajustes';

  @override
  String get dataResetTitle => 'Excluir tudo?';

  @override
  String get dataResetMessage =>
      'Todos os dados do Vaelo são removidos deste aparelho de vez. Crie um backup antes, se puder precisar deles.';

  @override
  String get dataResetAgainTitle => 'Tem certeza?';

  @override
  String get dataResetAgainMessage => 'Este é o último passo. Não dá para desfazer.';

  @override
  String get dataResetConfirm => 'Excluir tudo';

  @override
  String get dataErrorNotJson => 'Este arquivo não é um backup do Vaelo.';

  @override
  String get dataErrorNewer =>
      'Este backup vem de uma versão mais nova do Vaelo. Atualize o app primeiro.';

  @override
  String get dataErrorCorrupted =>
      'Este backup está danificado. Seus dados atuais não foram alterados.';

  @override
  String get dataErrorSave => 'Não foi possível salvar o arquivo.';

  @override
  String get dataErrorRead => 'Não foi possível ler o arquivo.';

  @override
  String get dataErrorPassword => 'Essa senha não abre este backup.';

  @override
  String get dataErrorTooLarge => 'Este arquivo é grande demais para o Vaelo.';

  @override
  String get passwordField => 'Senha';

  @override
  String get passwordRepeat => 'Repita a senha';

  @override
  String get passwordShow => 'Mostrar senha';

  @override
  String get passwordHide => 'Ocultar senha';

  @override
  String passwordShort(int count) {
    return 'Use pelo menos $count caracteres';
  }

  @override
  String get passwordDiffers => 'As duas senhas são diferentes';

  @override
  String get dataBackupWithPassword => 'Salvar com senha';

  @override
  String get dataBackupWithout => 'Salvar sem senha';

  @override
  String get dataBackupPasswordNote =>
      'O backup só abre com esta senha. Ninguém consegue recuperá-la, então guarde-a em um lugar seguro.';

  @override
  String get dataBackupNone => 'Nenhum backup ainda';

  @override
  String dataBackupLast(String date) {
    return 'Último backup: $date';
  }

  @override
  String get autoBackup => 'Backup automático';

  @override
  String get autoBackupOff => 'Salva uma cópia por dia em uma pasta que você escolher';

  @override
  String autoBackupOn(String folder) {
    return 'Todos os dias em “$folder”. Cópias dos últimos dias, semanas e meses são mantidas.';
  }

  @override
  String get autoBackupFailed => 'Não foi possível salvar a última cópia';

  @override
  String get autoBackupNow => 'Salvar uma cópia agora';

  @override
  String get autoBackupChange => 'Mudar a pasta ou a senha';

  @override
  String get autoBackupStop => 'Desativar';

  @override
  String get autoBackupStarted => 'O backup automático está ativado';

  @override
  String get autoBackupFolderError =>
      'O Vaelo não consegue salvar nada nesta pasta. Escolha outra.';

  @override
  String get autoBackupToast =>
      'Não foi possível salvar o backup automático. Verifique a pasta.';

  @override
  String get autoBackupLost => 'O backup automático parou. Configure-o de novo.';

  @override
  String get dataPasswordTitle => 'Este backup tem uma senha';

  @override
  String get dataPasswordOpen => 'Abrir';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Você pode desfazer isso por $days dias.';
  }

  @override
  String get dataUndoRestore => 'Desfazer a última restauração';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Restaurado: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'O que estava no Vaelo antes da restauração volta e substitui o que há agora.';

  @override
  String get vaultAside => 'Dados que não puderam ser abertos';

  @override
  String vaultAsideDetail(String day) {
    return 'Guardados à parte: $day. Toque para tentar de novo.';
  }

  @override
  String get vaultAsideTitle => 'Trazer estes dados de volta?';

  @override
  String get vaultAsideMessage => 'Eles substituem tudo o que está agora no Vaelo.';

  @override
  String get vaultAsideFailed => 'Estes dados ainda não podem ser abertos.';

  @override
  String get dataSamples => 'Excluir os exemplos';

  @override
  String get dataSamplesDetail => 'O que você adicionou ou editou continua';

  @override
  String get dataSamplesTitle => 'Excluir os exemplos?';

  @override
  String get dataSamplesMessage =>
      'Todos os exemplos que você não editou são excluídos de vez, com os XP e as medalhas que renderam. O que é seu continua.';

  @override
  String get dataSamplesDone => 'Exemplos excluídos';

  @override
  String get searchHint => 'Buscar em tudo';

  @override
  String get searchIdleTitle => 'O que você procura?';

  @override
  String get searchIdleMessage =>
      'Tarefas, hábitos, metas, notas, eventos, dinheiro e diário em um só lugar.';

  @override
  String get searchNothingMessage => 'Tente uma palavra diferente ou mais curta.';

  @override
  String get searchRecent => 'Buscas recentes';

  @override
  String get searchForget => 'Limpar';

  @override
  String get widgetAllDone => 'Tudo feito por hoje';

  @override
  String get widgetFree => 'Nada planejado';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coisas a fazer',
      one: '1 coisa a fazer',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Abra o Vaelo para ver seu dia';

  @override
  String get lockTitle => 'O Vaelo está bloqueado';

  @override
  String get lockOpen => 'Desbloquear';

  @override
  String get lockReason => 'Desbloquear o Vaelo';

  @override
  String get lockGone =>
      'O bloqueio do app está desativado porque este celular não tem mais bloqueio de tela.';

  @override
  String get trashToast => 'Excluído';

  @override
  String get trashRestored => 'Restaurado';

  @override
  String get trashTitle => 'Excluídos recentemente';

  @override
  String trashNote(int days) {
    return 'Você pode recuperar por $days dias em Dados e backup.';
  }

  @override
  String get trashDayTaken => 'Já existe uma entrada para este dia. Exclua essa primeiro.';

  @override
  String get trashEventGone =>
      'O evento a que esta data pertence não existe mais. Restaure-o primeiro.';

  @override
  String get trashEmptyAction => 'Esvaziar';

  @override
  String get trashEmptyTitle => 'Nada aqui';

  @override
  String trashEmptyMessage(int days) {
    return 'O que você exclui fica aqui por $days dias antes de sumir de vez.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Excluído: $day';
  }

  @override
  String get csvDate => 'Data';

  @override
  String get csvTitle => 'Título';

  @override
  String get csvDone => 'Feito';

  @override
  String get csvDue => 'Prazo';

  @override
  String get csvPriority => 'Prioridade';

  @override
  String get csvCategory => 'Categoria';

  @override
  String get csvTags => 'Etiquetas';

  @override
  String get csvHabit => 'Hábito';

  @override
  String get csvCount => 'Quantidade';

  @override
  String get csvTarget => 'Alvo';

  @override
  String get csvProgress => 'Progresso em porcentagem';

  @override
  String get csvRating => 'Avaliação';

  @override
  String get csvText => 'Texto';

  @override
  String get csvType => 'Tipo';

  @override
  String get csvAmount => 'Valor';

  @override
  String get csvCurrency => 'Moeda';

  @override
  String get csvDescription => 'Descrição';

  @override
  String get csvStart => 'Início';

  @override
  String get csvEnd => 'Fim';

  @override
  String get csvMinutes => 'Minutos';

  @override
  String get csvTask => 'Tarefa';

  @override
  String get csvYes => 'sim';

  @override
  String get csvNo => 'não';

  @override
  String get aboutTitle => 'Sobre';

  @override
  String get aboutTagline => 'Seu dia, na luz certa.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versão $version ($build)';
  }

  @override
  String get aboutDescription =>
      'O Vaelo reúne tarefas, hábitos, metas, notas, dinheiro e foco em um só lugar calmo. Funciona sem conta e sem internet.';

  @override
  String get aboutPrivacy => 'Privacidade';

  @override
  String get aboutLicenses => 'Licenças de código aberto';

  @override
  String get errorsTitle => 'Lista de erros';

  @override
  String get errorsNote =>
      'Esta lista fica no seu celular. Ela só diz em que parte do app algo deu errado e não contém nada do que você escreveu. Se você relatar um problema, pode salvá-la e enviá-la junto.';

  @override
  String get errorsEmptyTitle => 'Nenhum erro';

  @override
  String get errorsEmptyMessage => 'Se algo der errado, fica anotado aqui.';

  @override
  String get errorsClear => 'Limpar lista';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenças',
      one: '$count licença',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratuito e de código aberto sob a licença MIT';

  @override
  String get creditsTitle => 'Créditos';

  @override
  String get creditsRole => 'Desenvolvimento';

  @override
  String creditsText(String name) {
    return 'O Vaelo foi criado e desenvolvido por $name.';
  }

  @override
  String get creditsOpen => 'Abrir perfil no GitHub';

  @override
  String get creditsFailed => 'Nenhum app conseguiu abrir o link.';

  @override
  String get privacyTitle => 'Privacidade';

  @override
  String get privacyIntro => 'O Vaelo é feito para que sua vida continue sendo sua.';

  @override
  String get privacyLocalTitle => 'Tudo fica aqui';

  @override
  String get privacyLocal =>
      'Seus dados ficam guardados só neste aparelho. Não há conta, servidor nem nuvem.';

  @override
  String get privacyEncryptedTitle => 'Armazenamento criptografado';

  @override
  String get privacyEncrypted =>
      'O banco de dados é criptografado com uma chave aleatória protegida pelo Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Sem permissão de internet';

  @override
  String get privacyOffline =>
      'O Vaelo não consegue ficar online. Sem análises, sem anúncios, sem rastreamento.';

  @override
  String get privacyRemindersTitle => 'Lembretes locais';

  @override
  String get privacyReminders =>
      'As notificações são criadas no seu aparelho e escondem o conteúdo na tela de bloqueio se o Android estiver configurado assim. Para os lembretes e o widget, os títulos exibidos também ficam fora do banco de dados criptografado, em uma pasta que outros apps não conseguem ler.';

  @override
  String get privacyBackupTitle => 'Você decide sobre as cópias';

  @override
  String get privacyBackup =>
      'Os dados só saem do Vaelo quando você cria um backup, escolhe uma pasta para backups automáticos ou salva algo como arquivo. O backup automático do Android na nuvem está desligado para este app.';

  @override
  String get welcomeTitle => 'Boas-vindas ao Vaelo';

  @override
  String get welcomeMessage =>
      'Tarefas, hábitos, metas, notas, dinheiro e foco. Um lugar calmo, inteiro no seu celular.';

  @override
  String get welcomeStart => 'Começar';

  @override
  String get welcomePointOffline => 'Funciona sem internet e sem conta';

  @override
  String get welcomePointPrivate => 'Criptografado e só neste aparelho';

  @override
  String get welcomePointTogether => 'Tudo conectado em uma só visão';

  @override
  String get setupTitle => 'Deixe do seu jeito';

  @override
  String get setupName => 'Como o Vaelo deve chamar você?';

  @override
  String get setupNameHint => 'Seu nome (opcional)';

  @override
  String get setupTheme => 'Que luz você prefere?';

  @override
  String get setupCurrency => 'Sua moeda';

  @override
  String get setupContinue => 'Continuar';

  @override
  String get readyTitle => 'Quando você quiser';

  @override
  String get readyMessage =>
      'Comece com uma página em branco ou dê antes uma olhada com dados de exemplo.';

  @override
  String get readyFresh => 'Começar do zero';

  @override
  String get readySample => 'Explorar com exemplos';

  @override
  String get readySampleNote =>
      'Você pode excluir os exemplos quando quiser em Ajustes, Dados e backup.';

  @override
  String get readyRestore => 'Tenho um backup';

  @override
  String get readyLoading => 'Preparando seu dia…';

  @override
  String get sampleHabitWalk => 'Caminhada da manhã';

  @override
  String get sampleHabitRead => 'Ler 20 páginas';

  @override
  String get sampleHabitWater => 'Beber água';

  @override
  String get sampleHabitStrength => 'Treino de força';

  @override
  String get sampleHabitMeditate => 'Meditar';

  @override
  String get sampleHabitPlan => 'Planejar amanhã';

  @override
  String get sampleGoalRun => 'Correr 10 quilômetros';

  @override
  String get sampleGoalRunInfo =>
      'Aumentar aos poucos: duas corridas leves e uma longa por semana.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Lançar meu portfólio';

  @override
  String get sampleGoalPortfolioInfo => 'Um site pequeno com cinco projetos de que me orgulho.';

  @override
  String get sampleGoalPortfolioStep1 => 'Escolher cinco projetos';

  @override
  String get sampleGoalPortfolioStep2 => 'Escrever os estudos de caso';

  @override
  String get sampleGoalPortfolioStep3 => 'Desenhar a página inicial';

  @override
  String get sampleGoalPortfolioStep4 => 'Montar e testar no celular';

  @override
  String get sampleGoalPortfolioStep5 => 'Publicar e compartilhar';

  @override
  String get sampleGoalTrip => 'Juntar para o Japão';

  @override
  String get sampleGoalTripInfo => 'Duas semanas na primavera: Tóquio, Quioto e o litoral.';

  @override
  String get sampleGoalPhoto => 'Terminar o curso de fotografia';

  @override
  String get sampleGoalPhotoStep1 => 'Luz e composição';

  @override
  String get sampleGoalPhotoStep2 => 'Fotografia de rua';

  @override
  String get sampleGoalPhotoStep3 => 'Projeto final';

  @override
  String get sampleTaskSlides => 'Terminar a apresentação trimestral';

  @override
  String get sampleTaskSlidesInfo => 'No máximo dez slides. Começar pela história do cliente.';

  @override
  String get sampleTaskSlidesStep1 => 'Atualizar os números';

  @override
  String get sampleTaskSlidesStep2 => 'Simplificar os gráficos';

  @override
  String get sampleTaskSlidesStep3 => 'Ensaiar uma vez em voz alta';

  @override
  String get sampleTaskInbox => 'Responder três e-mails importantes';

  @override
  String get sampleTaskStandup => 'Reunião rápida da equipe';

  @override
  String get sampleTaskCase => 'Escrever o segundo estudo de caso';

  @override
  String get sampleTaskGroceries => 'Fazer o mercado da semana';

  @override
  String get sampleTaskPlants => 'Regar as plantas';

  @override
  String get sampleTaskCall => 'Ligar para a vovó';

  @override
  String get sampleTaskDentist => 'Agendar a revisão do carro';

  @override
  String get sampleTaskBill => 'Enviar a fatura';

  @override
  String get sampleTaskHero => 'Esboçar a página do portfólio';

  @override
  String get sampleTaskShoes => 'Comprar tênis de corrida';

  @override
  String get sampleTaskHotel => 'Comparar hotéis em Quioto';

  @override
  String get sampleTaskReport => 'Revisar o relatório da equipe';

  @override
  String get sampleTaskPassport => 'Renovar o passaporte';

  @override
  String get samplePast1 => 'Preparar a pauta da reunião';

  @override
  String get samplePast2 => 'Organizar a área de trabalho';

  @override
  String get samplePast3 => 'Pagar a conta de luz';

  @override
  String get samplePast4 => 'Fazer o roteiro do artigo';

  @override
  String get samplePast5 => 'Consertar a luz da cozinha';

  @override
  String get samplePast6 => 'Fazer backup das fotos';

  @override
  String get samplePast7 => 'Enviar feedback ao time de design';

  @override
  String get samplePast8 => 'Buscar a encomenda';

  @override
  String get samplePast9 => 'Planejar o passeio do fim de semana';

  @override
  String get samplePast10 => 'Atualizar o cronograma do projeto';

  @override
  String get samplePast11 => 'Arrumar a mesa de trabalho';

  @override
  String get samplePast12 => 'Aprender dez palavras novas';

  @override
  String get samplePast13 => 'Preparar o almoço de amanhã';

  @override
  String get samplePast14 => 'Escrever as notas da versão';

  @override
  String get samplePast15 => 'Devolver os livros da biblioteca';

  @override
  String get samplePast16 => 'Alongar por dez minutos';

  @override
  String get sampleTagDeep => 'trabalho profundo';

  @override
  String get sampleTagQuick => 'rápido';

  @override
  String get sampleTagTravel => 'viagem';

  @override
  String get sampleTagKitchen => 'cozinha';

  @override
  String get sampleNoteKyotoTitle => 'Quioto em quatro dias';

  @override
  String get sampleNoteKyoto =>
      'Sair cedo\n• Fushimi Inari antes das oito\n• Chá em Uji no segundo dia\n• Deixar uma tarde sem planos\nAs ruas calmas atrás dos templos são a melhor parte.';

  @override
  String get sampleNoteIdeasTitle => 'Ideias para o portfólio';

  @override
  String get sampleNoteIdeas =>
      'Mostrar o processo, não só o resultado.\nUma página por projeto, uma frase que explique por que importou.';

  @override
  String get sampleNoteMarketTitle => 'Feira do fim de semana';

  @override
  String get sampleNoteMarket1 => 'Tomates';

  @override
  String get sampleNoteMarket2 => 'Manjericão fresco';

  @override
  String get sampleNoteMarket3 => 'Pão de fermentação natural';

  @override
  String get sampleNoteMarket4 => 'Azeitonas';

  @override
  String get sampleNotePastaTitle => 'Massa ao limão';

  @override
  String get sampleNotePasta =>
      'Primeiro as raspas, por último o suco. Guardar uma xícara da água do cozimento e finalizar tudo na frigideira.';

  @override
  String get sampleNoteBooksTitle => 'Livros para ler';

  @override
  String get sampleNoteBooks1 => 'Um romance à beira-mar';

  @override
  String get sampleNoteBooks2 => 'Algo sobre arquitetura';

  @override
  String get sampleNoteBooks3 => 'Ensaios para o trem';

  @override
  String get sampleNoteMeetingTitle => 'Oficina da equipe';

  @override
  String get sampleNoteMeeting =>
      'Decisões\n• Lançar primeiro as novas boas-vindas\n• Testar com cinco pessoas até o fim do mês';

  @override
  String get sampleNoteQuoteTitle => 'Vale lembrar';

  @override
  String get sampleNoteQuote => 'A clareza vem de fazer, não de pensar em fazer.';

  @override
  String get sampleMoneySalary => 'Salário';

  @override
  String get sampleMoneyFreelance => 'Design de logo';

  @override
  String get sampleMoneyRent => 'Aluguel';

  @override
  String get sampleMoneyMarket => 'Feira orgânica';

  @override
  String get sampleMoneySupermarket => 'Supermercado';

  @override
  String get sampleMoneyTrain => 'Passagem de trem';

  @override
  String get sampleMoneyFuel => 'Combustível';

  @override
  String get sampleMoneyCoffee => 'Café com um amigo';

  @override
  String get sampleMoneyDinner => 'Jantar fora';

  @override
  String get sampleMoneyLunch => 'Almoço na esquina';

  @override
  String get sampleMoneyCinema => 'Cinema';

  @override
  String get sampleMoneyBooks => 'Livraria';

  @override
  String get sampleMoneyPharmacy => 'Farmácia';

  @override
  String get sampleMoneyShoes => 'Jaqueta de inverno';

  @override
  String get sampleSubMusic => 'Streaming de música';

  @override
  String get sampleSubCloud => 'Armazenamento em nuvem';

  @override
  String get sampleSubGym => 'Academia de escalada';

  @override
  String get sampleSubMagazine => 'Revista de design';

  @override
  String get sampleAccountBank => 'Conta corrente';

  @override
  String get sampleAccountCash => 'Dinheiro vivo';

  @override
  String get sampleAccountSavings => 'Poupança';

  @override
  String get sampleEventDinner => 'Jantar com a Maya';

  @override
  String get sampleEventDinnerPlace => 'Jardinzinho';

  @override
  String get sampleEventWorkshop => 'Oficina da equipe';

  @override
  String get sampleEventWorkshopPlace => 'Sala 4';

  @override
  String get sampleEventDentist => 'Dentista';

  @override
  String get sampleEventTrip => 'Fim de semana na serra';

  @override
  String get sampleEventConcert => 'Show ao ar livre';

  @override
  String get sampleDay1 => 'Café ao sol antes de todo mundo acordar.';

  @override
  String get sampleDay2 => 'A apresentação foi melhor do que eu esperava.';

  @override
  String get sampleDay3 => 'Uma longa ligação com um velho amigo.';

  @override
  String get sampleDay4 => 'Achei o erro que nos incomodava havia uma semana.';

  @override
  String get sampleDay5 => 'Cozinhei algo novo, e deu certo.';

  @override
  String get sampleDay6 => 'Corri mais longe do que nunca.';

  @override
  String get sampleDay7 => 'Uma noite sem nenhuma tela.';

  @override
  String get sampleDay8 => 'Alguém me agradeceu por uma coisa pequena que eu tinha esquecido.';

  @override
  String get sampleDay9 => 'A primeira página de um livro muito bom.';

  @override
  String get sampleDay10 => 'Chuva na janela e nenhum lugar para ir.';

  @override
  String get sampleReflection1 =>
      'Dia calmo. Percebi que trabalho melhor com o celular em outro cômodo.';

  @override
  String get sampleReflection2 =>
      'Reuniões demais, mas a caminhada para casa pôs tudo no lugar.';

  @override
  String get sampleReflection3 => 'Quero manter as manhãs sem pressa. Elas decidem o resto.';

  @override
  String get sampleAnswer1 => 'Que hoje houve tempo suficiente.';

  @override
  String get sampleAnswer2 => 'Começar é a maior parte do trabalho.';

  @override
  String get sampleWin1 => 'Mantive a sequência de caminhadas e terminei a apresentação.';

  @override
  String get sampleWin2 => 'Três noites de foco de verdade no portfólio.';

  @override
  String get sampleLesson1 => 'Planejar menos coisas às segundas.';

  @override
  String get sampleLesson2 => 'Foco de manhã, reuniões à tarde.';

  @override
  String get sampleIntention1 => 'Terminar o segundo estudo de caso';

  @override
  String get sampleIntention2 => 'Duas corridas e uma caminhada longa';

  @override
  String get sampleIntention3 => 'Uma noite offline';
}
