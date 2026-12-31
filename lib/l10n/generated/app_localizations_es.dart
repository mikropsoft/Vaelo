// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Vaelo';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonClear => 'Borrar';

  @override
  String get commonUndo => 'Deshacer';

  @override
  String get commonRedo => 'Rehacer';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get tasksDuplicate => 'Duplicar';

  @override
  String get commonNone => 'Ninguno';

  @override
  String get commonAll => 'Todo';

  @override
  String get commonMore => 'Más opciones';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonFilter => 'Filtrar';

  @override
  String get commonLoading => 'Cargando';

  @override
  String get commonSeeAll => 'Ver todo';

  @override
  String get commonOff => 'Desactivado';

  @override
  String get commonOn => 'Activado';

  @override
  String get commonDecrease => 'Reducir';

  @override
  String get commonIncrease => 'Aumentar';

  @override
  String get commonRequired => 'Este campo es obligatorio';

  @override
  String get commonDiscardTitle => '¿Descartar los cambios?';

  @override
  String get commonDiscardMessage => 'Lo que cambiaste aquí no se guardará.';

  @override
  String get commonDiscard => 'Descartar';

  @override
  String get commonNoResults => 'No se encontró nada';

  @override
  String get commonNoResultsMessage => 'Prueba con otra palabra o con menos filtros.';

  @override
  String get errorTitle => 'Eso no funcionó';

  @override
  String get errorMessage => 'Tus datos están a salvo en este dispositivo. Inténtalo de nuevo.';

  @override
  String get errorRetry => 'Reintentar';

  @override
  String get vaultTitle => 'Vaelo no puede abrir tus datos';

  @override
  String get vaultMessage =>
      'No se pudo leer la clave que protege tus datos. No se ha borrado nada. Reiniciar el teléfono suele ayudar.';

  @override
  String get vaultMessageKeyGone =>
      'La clave que protege tus datos ya no existe, así que nadie puede abrir estos datos. Solo una copia de seguridad puede recuperarlos.';

  @override
  String get vaultMessageFull =>
      'No queda espacio en este teléfono. No se ha borrado nada. Libera algo de espacio y vuelve a intentarlo.';

  @override
  String get vaultMessageUpgrade =>
      'Tus datos no se pudieron preparar para esta versión de Vaelo. Siguen ahí, tal como estaban. Reinicia el teléfono y vuelve a intentarlo.';

  @override
  String get vaultMessageOther =>
      'Algo salió mal al abrir tus datos. No se ha borrado nada. Reiniciar el teléfono suele ayudar.';

  @override
  String get vaultRetry => 'Reintentar';

  @override
  String get saveFailed => 'No se ha podido guardar. Inténtalo de nuevo.';

  @override
  String get saveRetrying => 'Aún sin guardar. Vaelo sigue intentándolo.';

  @override
  String saveRecovered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count textos que no se habían guardado ahora son notas.',
      one: 'Un texto que no se había guardado ahora es una nota.',
    );
    return '$_temp0';
  }

  @override
  String vaultRestoreMessage(String date, String rows) {
    return 'Los datos que no se pueden abrir se eliminan y se reemplazan por la copia del $date ($rows).';
  }

  @override
  String vaultRestoreAside(int days, String date, String rows) {
    return 'Los datos que no se pueden abrir se guardan aparte durante $days días y se reemplazan por la copia del $date ($rows).';
  }

  @override
  String get vaultResetMessage =>
      'Los datos que no se pueden abrir se eliminan para siempre y Vaelo empieza vacío.';

  @override
  String vaultResetAside(int days) {
    return 'Los datos que no se pueden abrir se guardan aparte durante $days días y Vaelo empieza vacío. En Ajustes → Datos y copia puedes intentar abrirlos de nuevo.';
  }

  @override
  String get dayToday => 'Hoy';

  @override
  String get dayTomorrow => 'Mañana';

  @override
  String get dayYesterday => 'Ayer';

  @override
  String get dayNextWeek => 'Próxima semana';

  @override
  String get timeAllDay => 'Todo el día';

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
  String get pickerDate => 'Elige una fecha';

  @override
  String get pickerTime => 'Elige una hora';

  @override
  String get pickerHour => 'Hora';

  @override
  String get pickerMinute => 'Minuto';

  @override
  String pickerUseTime(String time) {
    return 'Usar $time';
  }

  @override
  String get pickerPreviousMonth => 'Mes anterior';

  @override
  String get pickerNextMonth => 'Mes siguiente';

  @override
  String pickerIconNumber(int number) {
    String _temp0 = intl.Intl.pluralLogic(number, locale: localeName, other: '$number');
    return 'Icono $_temp0';
  }

  @override
  String get hueDawn => 'Naranja alba';

  @override
  String get hueTide => 'Verde marea';

  @override
  String get hueGold => 'Dorado';

  @override
  String get hueSky => 'Azul cielo';

  @override
  String get hueLeaf => 'Verde hoja';

  @override
  String get hueRose => 'Rosa';

  @override
  String get hueIris => 'Violeta iris';

  @override
  String get hueClay => 'Arcilla';

  @override
  String get navToday => 'Hoy';

  @override
  String get navTasks => 'Tareas';

  @override
  String get navHabits => 'Hábitos';

  @override
  String get navSpaces => 'Espacios';

  @override
  String get navCreate => 'Crear algo nuevo';

  @override
  String get moduleCalendar => 'Calendario';

  @override
  String get moduleGoals => 'Metas';

  @override
  String get moduleNotes => 'Notas';

  @override
  String get moduleFinance => 'Dinero';

  @override
  String get moduleFocus => 'Enfoque';

  @override
  String get moduleJournal => 'Diario';

  @override
  String get moduleReview => 'Resumen semanal';

  @override
  String get moduleAchievements => 'Logros';

  @override
  String get moduleTimeline => 'Línea de vida';

  @override
  String get moduleStatistics => 'Estadísticas';

  @override
  String get moduleSettings => 'Ajustes';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryHome => 'Casa';

  @override
  String get categoryErrands => 'Recados';

  @override
  String get categoryStudy => 'Estudio';

  @override
  String get categoryHealth => 'Salud';

  @override
  String get categoryMind => 'Mente';

  @override
  String get categoryMovement => 'Movimiento';

  @override
  String get categoryGrowth => 'Crecimiento';

  @override
  String get categoryCareer => 'Carrera';

  @override
  String get categoryWellbeing => 'Bienestar';

  @override
  String get categoryLearning => 'Aprendizaje';

  @override
  String get categoryFinances => 'Finanzas';

  @override
  String get categoryRelationships => 'Relaciones';

  @override
  String get categoryIdeas => 'Ideas';

  @override
  String get categoryReference => 'Referencia';

  @override
  String get categoryGroceries => 'Supermercado';

  @override
  String get categoryHousing => 'Vivienda';

  @override
  String get categoryTransport => 'Transporte';

  @override
  String get categoryDining => 'Comer fuera';

  @override
  String get categoryLeisure => 'Ocio';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categorySubscriptions => 'Suscripciones';

  @override
  String get categorySalary => 'Sueldo';

  @override
  String get categoryFreelance => 'Autónomo';

  @override
  String get categoryGifts => 'Regalos';

  @override
  String get categoryOtherIncome => 'Otros ingresos';

  @override
  String get categoryNone => 'Sin categoría';

  @override
  String get categoryField => 'Categoría';

  @override
  String get categoryNew => 'Nueva categoría';

  @override
  String get categoryEdit => 'Editar categoría';

  @override
  String get categoryName => 'Nombre';

  @override
  String get categoryNameHint => 'Por ejemplo Jardín';

  @override
  String get categoryColor => 'Color';

  @override
  String get categoryIcon => 'Icono';

  @override
  String get categoryDeleteTitle => '¿Eliminar esta categoría?';

  @override
  String get categoryDeleteMessage =>
      'Lo que contiene se queda y solo pierde la categoría. Si tiene un presupuesto, se elimina.';

  @override
  String get categoriesTitle => 'Categorías';

  @override
  String get categoriesTasks => 'Tareas';

  @override
  String get categoriesHabits => 'Hábitos';

  @override
  String get categoriesGoals => 'Metas';

  @override
  String get categoriesNotes => 'Notas';

  @override
  String get reminderField => 'Recordatorio';

  @override
  String get reminderAdd => 'Añadir una hora';

  @override
  String get reminderNone => 'Sin recordatorio';

  @override
  String get reminderAtTime => 'A la hora exacta';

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
      other: '$days días antes',
      one: '$days día antes',
    );
    return '$_temp0';
  }

  @override
  String get reminderPermissionTitle => '¿Permitir notificaciones?';

  @override
  String get reminderPermissionMessage =>
      'Vaelo necesita tu permiso para avisarte. Los recordatorios se crean solo en este dispositivo.';

  @override
  String get reminderPermissionAllow => 'Permitir';

  @override
  String get reminderBlocked =>
      'Las notificaciones de Vaelo están bloqueadas en los ajustes de Android.';

  @override
  String get reminderOpenSettings => 'Abrir ajustes';

  @override
  String get tagsField => 'Etiquetas';

  @override
  String get tagsHint => 'Añade una etiqueta';

  @override
  String tagsRemove(String name) {
    return 'Quitar la etiqueta $name';
  }

  @override
  String get tagsEmptyTitle => 'Aún no hay etiquetas';

  @override
  String get tagsEmptyMessage => 'Las etiquetas que pones a tareas y notas se reúnen aquí.';

  @override
  String get tagsPageDetail => 'Renómbralas, únelas o quítalas';

  @override
  String get tagsEdit => 'Editar etiqueta';

  @override
  String tagsMerge(String name) {
    return 'Unir con #$name';
  }

  @override
  String tagsMergeDetail(String tag, String name) {
    return 'Todo lo que tiene #$tag recibe #$name en su lugar.';
  }

  @override
  String tagsRemoveTitle(String name) {
    return '¿Quitar #$name de todas partes?';
  }

  @override
  String get tagsRemoveMessage => 'Las tareas y las notas se quedan.';

  @override
  String tagsTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '$count tarea',
    );
    return '$_temp0';
  }

  @override
  String get commonMissingTitle => 'Esto ya no está aquí';

  @override
  String get commonMissingMessage =>
      'Puede que se haya eliminado. Vuelve atrás para ver todo lo demás.';

  @override
  String dayAtTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifyTaskBody(String when) {
    return 'Vence: $when';
  }

  @override
  String get notifyHabitBody => 'Un paso pequeño también cuenta. Cuando quieras.';

  @override
  String notifyHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tu racha de $days días espera el día de hoy.',
      one: 'Tu racha de $days día espera el día de hoy.',
    );
    return '$_temp0';
  }

  @override
  String notifySubscriptionTitle(String name) {
    return '$name se renueva pronto';
  }

  @override
  String notifySubscriptionBody(String amount, String day) {
    return '$amount, $day';
  }

  @override
  String get notifyBudgetTitle => 'Presupuesto alcanzado';

  @override
  String get notifyBudgetCloseTitle => 'Presupuesto casi agotado';

  @override
  String notifyBudgetBody(String name, String spent, String budget) {
    return '$name: $spent de $budget gastados este mes.';
  }

  @override
  String get notifyFocusDoneTitle => 'Sesión de enfoque completa';

  @override
  String get notifyFocusDoneBody => 'Bien hecho. Toca un descanso.';

  @override
  String get notifyBreakDoneTitle => 'El descanso terminó';

  @override
  String get notifyBreakDoneBody => '¿Vamos con la siguiente ronda?';

  @override
  String get notifyFocusRunning => 'En enfoque';

  @override
  String get notifyBreakRunning => 'En descanso';

  @override
  String get notifyFocusLiveBody => 'Toca para volver a Vaelo.';

  @override
  String get channelTasks => 'Recordatorios de tareas';

  @override
  String get channelHabits => 'Recordatorios de hábitos';

  @override
  String get channelEvents => 'Recordatorios de eventos';

  @override
  String get channelSubscriptions => 'Renovaciones de suscripciones';

  @override
  String get channelFocus => 'Enfoque y descansos';

  @override
  String get channelFocusLive => 'Temporizador en marcha';

  @override
  String get channelBudgets => 'Avisos de presupuesto';

  @override
  String get channelJournal => 'Recordatorio del diario';

  @override
  String get channelReview => 'Recordatorio del resumen semanal';

  @override
  String get channelBackup => 'Recordatorio de copia';

  @override
  String get channelGoals => 'Recordatorios de metas';

  @override
  String get channelSummary => 'Resumen del día';

  @override
  String get notifyActionDone => 'Hecho';

  @override
  String notifyActionSnooze(String time) {
    return 'En $time';
  }

  @override
  String notifyIncomeTitle(String name) {
    return '$name llega pronto';
  }

  @override
  String get notifyJournalTitle => '¿Qué tal tu día?';

  @override
  String get notifyJournalBody => 'Unas pocas palabras en tu diario bastan.';

  @override
  String get notifyReviewTitle => 'Hora de mirar atrás';

  @override
  String get notifyReviewBody => 'Tu semana está lista para su resumen.';

  @override
  String get notifyBackupTitle => 'Hora de hacer una copia';

  @override
  String get notifyBackupNever => 'Todavía no tienes ninguna copia.';

  @override
  String notifyBackupLast(String date) {
    return 'Tu última copia es del $date.';
  }

  @override
  String get notifySummaryTitle => 'Tu día';

  @override
  String get notifyHidden => 'Abre Vaelo para verlo.';

  @override
  String get tasksTitle => 'Tareas';

  @override
  String get tasksViewToday => 'Hoy';

  @override
  String get tasksViewUpcoming => 'Próximas';

  @override
  String get tasksViewOverdue => 'Atrasadas';

  @override
  String get tasksViewAll => 'Abiertas';

  @override
  String get tasksViewDone => 'Hechas';

  @override
  String get tasksSearchHint => 'Busca tareas, etiquetas y pasos';

  @override
  String get tasksQuickAdd => 'Añade una tarea para hoy';

  @override
  String get tasksQuickAddAny => 'Añade una tarea';

  @override
  String tasksQuickHelp(String time) {
    return 'Escribe un día como «mañana», un ritmo como «cada lunes», una hora como $time, #palabra para una etiqueta o !, !! y !!! para la prioridad';
  }

  @override
  String get tasksQuickDays =>
      'la, cada, esta, los, el, próximo, pasado | santo, pasado, próximo, que | hoy | mañana | pasado mañana | lunes, el lunes, este lunes | martes, el martes, este martes | miércoles, el miércoles, este miércoles | jueves, el jueves, este jueves | viernes, el viernes, este viernes | sábado, el sábado, este sábado | domingo, el domingo, este domingo';

  @override
  String get tasksQuickRepeats =>
      'cada día, todos los días | cada semana, todas las semanas | cada mes, todos los meses | cada año, todos los años | cada día laborable, de lunes a viernes | cada lunes, todos los lunes | cada martes, todos los martes | cada miércoles, todos los miércoles | cada jueves, todos los jueves | cada viernes, todos los viernes | cada sábado, todos los sábados | cada domingo, todos los domingos | cada # días | cada # semanas | cada # meses';

  @override
  String tasksQuickAdded(String day) {
    return 'Tarea añadida: $day';
  }

  @override
  String get tasksNew => 'Nueva tarea';

  @override
  String get tasksEdit => 'Editar tarea';

  @override
  String get tasksFieldTitle => 'Título';

  @override
  String get tasksFieldTitleHint => '¿Qué hay que hacer?';

  @override
  String get tasksFieldDescription => 'Descripción';

  @override
  String get tasksFieldDescriptionHint => 'Detalles, enlaces, contexto';

  @override
  String get tasksFieldPriority => 'Prioridad';

  @override
  String get tasksFieldDue => 'Fecha límite';

  @override
  String get tasksFieldTime => 'Hora';

  @override
  String get tasksFieldRepeat => 'Repetir';

  @override
  String get tasksFieldGoal => 'Meta';

  @override
  String get tasksFieldSteps => 'Pasos';

  @override
  String get tasksNoGoal => 'Sin meta vinculada';

  @override
  String get tasksNoDate => 'Sin fecha';

  @override
  String get tasksNoTime => 'A cualquier hora';

  @override
  String get tasksStepHint => 'Añade un paso';

  @override
  String get tasksStepRemove => 'Quitar paso';

  @override
  String get tasksPriorityNone => 'Ninguna';

  @override
  String get tasksPriorityLow => 'Baja';

  @override
  String get tasksPriorityMedium => 'Media';

  @override
  String get tasksPriorityHigh => 'Alta';

  @override
  String tasksPriorityLabel(String level) {
    return 'Prioridad: $level';
  }

  @override
  String get tasksRepeatNever => 'No se repite';

  @override
  String get tasksRepeatDaily => 'Cada día';

  @override
  String tasksRepeatDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Cada $count días');
    return '$_temp0';
  }

  @override
  String get tasksRepeatWeekly => 'Cada semana';

  @override
  String tasksRepeatWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count semanas',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatMonthly => 'Cada mes';

  @override
  String tasksRepeatMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cada $count meses',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatYearly => 'Cada año';

  @override
  String tasksRepeatYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Cada $count años');
    return '$_temp0';
  }

  @override
  String tasksRepeatOnDays(String rule, String days) {
    return '$rule: $days';
  }

  @override
  String tasksRepeatNth(String nth, String day, String name) {
    String _temp0 = intl.Intl.selectLogic(nth, {
      'first': 'primer $name',
      'second': 'segundo $name',
      'third': 'tercer $name',
      'fourth': 'cuarto $name',
      'other': 'último $name',
    });
    return '$_temp0';
  }

  @override
  String tasksRepeatMonthDay(String day) {
    return 'Día $day';
  }

  @override
  String get tasksRepeatFromDone => 'tras completarla';

  @override
  String get tasksRepeatUnitDay => 'Día';

  @override
  String get tasksRepeatUnitWeek => 'Semana';

  @override
  String get tasksRepeatUnitMonth => 'Mes';

  @override
  String get tasksRepeatUnitYear => 'Año';

  @override
  String get tasksRepeatEvery => 'Cada';

  @override
  String get tasksRepeatWeekdays => 'Estos días';

  @override
  String get tasksRepeatWhichDay => 'Qué día';

  @override
  String get tasksRepeatAfterDone => 'Contar desde que se completa';

  @override
  String get tasksRepeatAfterDoneDetail =>
      'La próxima fecha depende del día en que la terminas, no del previsto.';

  @override
  String get tasksRepeatEndDate => 'Hasta una fecha';

  @override
  String get tasksRepeatEndTimes => 'Un número de veces';

  @override
  String tasksRepeatTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: 'Una vez',
    );
    return '$_temp0';
  }

  @override
  String get tasksRepeatStop => 'No repetir';

  @override
  String get tasksComplete => 'Marcar como hecha';

  @override
  String get tasksReopen => 'Reabrir';

  @override
  String get tasksCompletedToast => 'Hecho. Buen trabajo.';

  @override
  String tasksCompletedNext(String day) {
    return 'Hecho. La próxima: $day';
  }

  @override
  String get tasksPostponedToast => 'Pasada a mañana';

  @override
  String get tasksDeleteTitle => '¿Eliminar esta tarea?';

  @override
  String tasksSkippedToast(String day) {
    return 'Saltada. La siguiente: $day';
  }

  @override
  String get tasksEmptyTodayTitle => 'No queda nada para hoy';

  @override
  String get tasksEmptyTodayMessage => 'Disfruta del espacio o planea algo pequeño.';

  @override
  String get tasksEmptyUpcomingTitle => 'El camino está despejado';

  @override
  String get tasksEmptyUpcomingMessage => 'Las tareas con fecha posterior esperarán aquí.';

  @override
  String get tasksEmptyOverdueTitle => 'Todo al día';

  @override
  String get tasksEmptyOverdueMessage => 'Ninguna tarea está atrasada.';

  @override
  String get tasksEmptyUndatedTitle => 'Todas las tareas tienen fecha';

  @override
  String get tasksEmptyUndatedMessage =>
      'Las ideas y las tareas para algún día esperarán aquí, sin fecha.';

  @override
  String get tasksEmptyAllTitle => 'Empieza con una tarea';

  @override
  String get tasksEmptyAllMessage =>
      'Anota lo que tienes en mente. Los detalles pueden venir después.';

  @override
  String get tasksEmptyDoneTitle => 'Aún no hay nada terminado';

  @override
  String get tasksEmptyDoneMessage => 'Las tareas hechas se reúnen aquí.';

  @override
  String tasksStepsProgress(String done, String total) {
    return '$done de $total pasos';
  }

  @override
  String get tasksDetail => 'Tarea';

  @override
  String tasksCompletedOn(String day) {
    return 'Hecha: $day';
  }

  @override
  String tasksCreatedOn(String day) {
    return 'Creada: $day';
  }

  @override
  String get tasksStartFocus => 'Enfocarme en esto';

  @override
  String get tasksFilterTitle => 'Ordenar y filtrar';

  @override
  String get tasksFilterReset => 'Restablecer filtros';

  @override
  String filterRemove(String name) {
    return 'Quitar filtro: $name';
  }

  @override
  String get tasksSavedFilters => 'Filtros guardados';

  @override
  String get tasksFilterName => 'Guardar este filtro como…';

  @override
  String get tasksChange => 'Cambiar';

  @override
  String tasksChangedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas cambiadas',
      one: '$count tarea cambiada',
    );
    return '$_temp0';
  }

  @override
  String get tasksFieldPlanned => 'Tiempo estimado';

  @override
  String get tasksNoPlanned => 'Sin estimación';

  @override
  String get tasksSwipePostpone => 'Aplazar';

  @override
  String get tasksSwipeMove => 'Elegir otro día';

  @override
  String get tasksSort => 'Ordenar por';

  @override
  String get tasksSortOwn => 'Mi propio orden';

  @override
  String get tasksSortDue => 'Fecha límite';

  @override
  String get tasksSortPriority => 'Prioridad';

  @override
  String get tasksSortTitle => 'Título';

  @override
  String get tasksSortNewest => 'Más recientes primero';

  @override
  String get tasksSelect => 'Seleccionar tareas';

  @override
  String tasksSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seleccionadas',
      one: '$count seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get tasksSelectAll => 'Seleccionar todo';

  @override
  String get tasksMove => 'Mover';

  @override
  String tasksMovedTo(String day) {
    return 'Nueva fecha: $day';
  }

  @override
  String tasksDoneMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas hechas',
      one: '$count tarea hecha',
    );
    return '$_temp0';
  }

  @override
  String tasksDeleteMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Eliminar $count tareas?',
      one: '¿Eliminar $count tarea?',
    );
    return '$_temp0';
  }

  @override
  String get tasksOverdue => 'Atrasada';

  @override
  String get habitsTitle => 'Hábitos';

  @override
  String get habitsNew => 'Nuevo hábito';

  @override
  String get habitsEdit => 'Editar hábito';

  @override
  String get habitsDetail => 'Hábito';

  @override
  String habitsProgressToday(String done, String total) {
    return '$done de $total hechos';
  }

  @override
  String get habitsAllDone => 'Todos los hábitos hechos. Precioso.';

  @override
  String get habitsKeepGoing => 'Un pequeño paso cada vez.';

  @override
  String get habitsNoneDue => 'Nada programado para este día.';

  @override
  String get habitsEmptyTitle => 'Cultiva tu primer hábito';

  @override
  String get habitsEmptyMessage =>
      'Elige algo tan pequeño que puedas hacerlo hasta en tu peor día.';

  @override
  String get habitsFieldName => 'Nombre';

  @override
  String get habitsFieldNameHint => 'Por ejemplo Leer 10 páginas';

  @override
  String get habitsFieldDescription => 'Por qué importa';

  @override
  String get habitsFieldDescriptionHint => 'Una razón a la que volver';

  @override
  String get habitsFieldSchedule => 'Frecuencia';

  @override
  String get habitsFieldTarget => 'Veces al día';

  @override
  String get habitsFieldUnit => 'Unidad';

  @override
  String get habitsFieldUnitHint => 'vasos, minutos, páginas…';

  @override
  String get habitsReachTarget => 'Completar hasta la meta';

  @override
  String get habitsFocusMinutes => 'El enfoque cuenta en minutos';

  @override
  String get habitsFocusMinutesDetail =>
      'Una sesión de enfoque suma sus minutos. Si no, cuenta una vez.';

  @override
  String get habitsFieldStart => 'Fecha de inicio';

  @override
  String get habitsFieldReminder => 'Recordatorio diario';

  @override
  String get habitsFieldColor => 'Color';

  @override
  String get habitsFieldIcon => 'Icono';

  @override
  String get habitsScheduleDaily => 'Diario';

  @override
  String get habitsScheduleWeekdays => 'Días';

  @override
  String get habitsSchedulePerWeek => 'Semanal';

  @override
  String get habitsScheduleInterval => 'Otro';

  @override
  String get habitsScheduleTimesPerWeek => 'Veces por semana';

  @override
  String get habitsScheduleEveryDays => 'Días de intervalo';

  @override
  String get habitsLabelDaily => 'Cada día';

  @override
  String habitsLabelPerWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces por semana',
      one: 'Una vez por semana',
    );
    return '$_temp0';
  }

  @override
  String habitsLabelInterval(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Cada $count días');
    return '$_temp0';
  }

  @override
  String get habitsLabelWeekend => 'Fines de semana';

  @override
  String get habitsLabelWorkdays => 'Entre semana';

  @override
  String habitsStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
      zero: 'Aún sin racha',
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
      zero: 'Aún sin racha',
    );
    return '$_temp0';
  }

  @override
  String get habitsStatCurrent => 'Racha actual';

  @override
  String get habitsStatBest => 'Mejor racha';

  @override
  String get habitsStatMonth => 'Últimos 30 días';

  @override
  String get habitsStatWeek => 'Esta semana';

  @override
  String get habitsStatTotal => 'Total';

  @override
  String get habitsHistoryHint => 'Toca un día pasado para cambiarlo.';

  @override
  String get habitsWeeklyChart => 'Éxito por semana';

  @override
  String get habitsWeeklyChartLabel => 'Porcentaje de éxito de cada una de las últimas semanas';

  @override
  String habitsMark(String name) {
    return 'Marcar $name como hecho';
  }

  @override
  String habitsMarkCount(String name, String done, String total) {
    return '$name: $done de $total hoy. Añadir uno';
  }

  @override
  String habitsOpenCount(String name, String done, String total) {
    return '$name: $done de $total hoy. Cambiar la cantidad';
  }

  @override
  String habitsUnmark(String name) {
    return 'Borrar $name de este día';
  }

  @override
  String get habitsArchive => 'Archivar';

  @override
  String get habitsRestore => 'Restaurar';

  @override
  String get habitsArchived => 'Hábitos archivados';

  @override
  String get habitsArchivedToast => 'Hábito archivado';

  @override
  String get habitsRestoredToast => 'Hábito restaurado';

  @override
  String get habitsArchivedEmpty => 'No hay hábitos archivados';

  @override
  String get habitsArchivedEmptyMessage =>
      'Los hábitos que archivas descansan aquí con su historial.';

  @override
  String get habitsDeleteTitle => '¿Eliminar este hábito?';

  @override
  String get habitsDeleteMessage =>
      'También se elimina todo su historial. Archívalo si quieres conservarlo.';

  @override
  String get habitsDone => 'Hecho';

  @override
  String get habitsNotDone => 'Sin hacer';

  @override
  String habitsWeekOf(String day) {
    return 'Semana del $day';
  }

  @override
  String get habitsReorder => 'Cambiar el orden';

  @override
  String habitsPausedUntil(String day) {
    return 'En pausa hasta el $day';
  }

  @override
  String get habitsPauseTitle => '¿Cuánto tiempo quieres pausar?';

  @override
  String get habitsPauseOpen => 'Hasta que lo reanude';

  @override
  String get habitsPauseDetail => 'Tu racha se queda como está';

  @override
  String get goalsTitle => 'Metas';

  @override
  String get goalsNew => 'Nueva meta';

  @override
  String get goalsEdit => 'Editar meta';

  @override
  String get goalsDetail => 'Meta';

  @override
  String get goalsActive => 'Activas';

  @override
  String get goalsCompleted => 'Cumplidas';

  @override
  String get goalsShortTerm => 'Corto plazo';

  @override
  String get goalsLongTerm => 'Largo plazo';

  @override
  String get goalsEmptyTitle => 'Ponle nombre a tu próxima cima';

  @override
  String get goalsEmptyMessage => 'Fija una meta, divídela en etapas y mira cómo avanza.';

  @override
  String get goalsEmptyCompletedTitle => 'Tu archivo te espera';

  @override
  String get goalsEmptyCompletedMessage => 'Las metas cumplidas se guardan aquí.';

  @override
  String get goalsFieldTitle => 'Título';

  @override
  String get goalsFieldTitleHint => 'Por ejemplo Correr media maratón';

  @override
  String get goalsFieldDescription => 'Descripción';

  @override
  String get goalsFieldDescriptionHint => '¿Qué será distinto cuando llegues?';

  @override
  String get goalsFieldHorizon => 'Horizonte';

  @override
  String get goalsFieldStart => 'Inicio';

  @override
  String get goalsFieldEnd => 'Fecha objetivo';

  @override
  String get goalsFieldNoEnd => 'Sin fecha final';

  @override
  String get goalsFieldTracking => 'Medir el progreso por';

  @override
  String get goalsFieldTarget => 'Valor objetivo';

  @override
  String get goalsFieldUnit => 'Unidad';

  @override
  String get goalsFieldUnitHint => 'km, páginas, …';

  @override
  String get goalsFieldMilestones => 'Etapas';

  @override
  String get goalsTrackMilestones => 'Etapas';

  @override
  String get goalsTrackTasks => 'Tareas';

  @override
  String get goalsTrackValue => 'Un número';

  @override
  String get goalsMilestoneHint => 'Añade una etapa';

  @override
  String get goalsMilestoneRemove => 'Quitar etapa';

  @override
  String goalsMilestonesProgress(String done, String total) {
    return '$done de $total etapas';
  }

  @override
  String goalsTasksProgress(String done, String total) {
    return '$done de $total tareas';
  }

  @override
  String goalsValueProgress(String value, String target) {
    return '$value de $target';
  }

  @override
  String get goalsTargetInvalid => 'Escribe un número mayor que cero';

  @override
  String get goalsEndBeforeStart => 'La fecha objetivo es anterior al inicio';

  @override
  String goalsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda $days día',
      zero: 'Vence hoy',
    );
    return '$_temp0';
  }

  @override
  String goalsDaysOver(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días de retraso',
      one: '$days día de retraso',
    );
    return '$_temp0';
  }

  @override
  String get goalsUpdateValue => 'Actualizar valor';

  @override
  String get goalsCurrentValue => 'Valor actual';

  @override
  String get goalsComplete => 'Completar meta';

  @override
  String get goalsReopen => 'Reabrir meta';

  @override
  String goalsCompletedOn(String day) {
    return 'Cumplida: $day';
  }

  @override
  String get goalsReadyTitle => 'Lo lograste';

  @override
  String get goalsReadyMessage =>
      'Todo está hecho. Completa la meta para guardarla en tu archivo.';

  @override
  String get goalsLinkedTasks => 'Tareas vinculadas';

  @override
  String get goalsAddTask => 'Añadir tarea';

  @override
  String get goalsNoTasks => 'Aún no hay tareas. Añade el siguiente paso.';

  @override
  String get goalsNoMilestones => 'Aún no hay etapas. Edita la meta para añadirlas.';

  @override
  String get goalsChart => 'Progreso en el tiempo';

  @override
  String get goalsDeleteTitle => '¿Eliminar esta meta?';

  @override
  String get goalsDeleteMessage => 'Sus etapas se eliminan. Las tareas vinculadas se quedan.';

  @override
  String get goalsCelebrate => 'Meta cumplida. Hacía falta carácter.';

  @override
  String get goalsLinkedHabits => 'Hábitos vinculados';

  @override
  String get goalsNoHabits =>
      'Vincula hábitos al editarlos y cada día completado contará aquí.';

  @override
  String get goalsTargetSame => 'El inicio y la meta no pueden ser iguales';

  @override
  String get goalsFieldTimes => 'Días completados que alcanzar';

  @override
  String get goalsHabitsHint => 'Cada día que completas un hábito vinculado cuenta como uno.';

  @override
  String get goalsFieldStartValue => 'Valor inicial';

  @override
  String goalsHabitsProgress(String done, String total) {
    return '$done de $total días';
  }

  @override
  String goalsValueFalling(String value, String target) {
    return '$value, bajar a $target';
  }

  @override
  String get notesTitle => 'Notas';

  @override
  String get notesNew => 'Nueva nota';

  @override
  String get notesNewChecklist => 'Nueva lista';

  @override
  String get notesActive => 'Notas';

  @override
  String get notesFavorites => 'Favoritas';

  @override
  String get notesArchived => 'Archivo';

  @override
  String get notesSearchHint => 'Busca notas y etiquetas';

  @override
  String get notesPinned => 'Fijadas';

  @override
  String get notesOthers => 'Todo lo demás';

  @override
  String get notesSortEdited => 'Última edición';

  @override
  String get notesEmptyTitle => 'Una página en calma';

  @override
  String get notesEmptyMessage =>
      'Ideas, listas y cosas que vale la pena guardar. Vaelo guarda mientras escribes.';

  @override
  String get notesEmptyFavorites => 'Aún no hay favoritas';

  @override
  String get notesEmptyFavoritesMessage => 'Toca la estrella de una nota para tenerla a mano.';

  @override
  String get notesEmptyArchive => 'El archivo está vacío';

  @override
  String get notesEmptyArchiveMessage => 'Las notas que guardes se podrán buscar aquí.';

  @override
  String get notesTitleHint => 'Título';

  @override
  String get notesBodyHint => 'Empieza a escribir…';

  @override
  String get notesItemHint => 'Añade un elemento';

  @override
  String get notesItemRemove => 'Quitar elemento';

  @override
  String notesDoneClear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quitar $count elementos hechos',
      one: 'Quitar $count elemento hecho',
    );
    return '$_temp0';
  }

  @override
  String notesDoneCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos quitados',
      one: '$count elemento quitado',
    );
    return '$_temp0';
  }

  @override
  String get notesDoneLast => 'Bajar lo que está hecho';

  @override
  String get notesToChecklist => 'Convertir en lista';

  @override
  String get notesToText => 'Convertir en texto';

  @override
  String get notesNowChecklist => 'La nota ahora es una lista';

  @override
  String get notesNowText => 'La lista ahora es un texto';

  @override
  String get notesMakeTask => 'Convertirla en tarea';

  @override
  String get notesMakeTasks => 'Hacer tareas de los elementos';

  @override
  String notesTasksMade(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas añadidas',
      one: '$count tarea añadida',
    );
    return '$_temp0';
  }

  @override
  String get notesNoOpenItems => 'No hay ningún elemento abierto';

  @override
  String get notesUntitled => 'Sin título';

  @override
  String notesEditedAt(String when) {
    return 'Editada: $when';
  }

  @override
  String get notesSaving => 'Guardando…';

  @override
  String get notesPin => 'Fijar';

  @override
  String get notesUnpin => 'Dejar de fijar';

  @override
  String get notesFavorite => 'Añadir a favoritas';

  @override
  String get notesUnfavorite => 'Quitar de favoritas';

  @override
  String get notesArchive => 'Archivar';

  @override
  String get notesUnarchive => 'Sacar del archivo';

  @override
  String get notesArchivedToast => 'Nota archivada';

  @override
  String get notesRestoredToast => 'Nota restaurada';

  @override
  String get notesDetails => 'Detalles';

  @override
  String get notesColor => 'Color';

  @override
  String get notesNoColor => 'Sin color';

  @override
  String get notesDeleteTitle => '¿Eliminar esta nota?';

  @override
  String notesChecklistProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String get notesFormatBold => 'Negrita';

  @override
  String get notesFormatItalic => 'Cursiva';

  @override
  String get notesFormatUnderline => 'Subrayado';

  @override
  String get notesFormatStrike => 'Tachado';

  @override
  String get notesFormatHighlight => 'Resaltado';

  @override
  String get notesFormatHeading => 'Encabezado';

  @override
  String get notesFormatBullets => 'Lista con viñetas';

  @override
  String get notesSaveAs => 'Guardar como archivo';

  @override
  String get notesPhotosAdd => 'Añadir fotos';

  @override
  String notesPhotoOf(String number, String count) {
    return 'Foto $number de $count';
  }

  @override
  String get notesPhotoRemoved => 'Foto eliminada';

  @override
  String photosFull(String count) {
    return 'Aquí no caben más de $count fotos';
  }

  @override
  String get notesPhotosFailed => 'No se han podido añadir las fotos';

  @override
  String get notesFormatQuote => 'Cita';

  @override
  String get financeTitle => 'Dinero';

  @override
  String get financeAdd => 'Nuevo registro';

  @override
  String get financeEdit => 'Editar registro';

  @override
  String get financeNet => 'Queda este mes';

  @override
  String get financeNetPast => 'Sobrante';

  @override
  String get financeIncome => 'Ingreso';

  @override
  String get financeExpense => 'Gasto';

  @override
  String get financeExpenses => 'Gastos';

  @override
  String get financeIncomes => 'Ingresos';

  @override
  String get financeOverallBudget => 'Mes completo';

  @override
  String financeBudgetSpent(String spent, String budget) {
    return '$spent de $budget gastados';
  }

  @override
  String financeBudgetLeft(String amount) {
    return 'Quedan $amount';
  }

  @override
  String financeBudgetCarried(String amount) {
    return 'Incluye $amount que quedaron del mes pasado';
  }

  @override
  String financeBudgetSaved(String amount) {
    return 'Incluye $amount que quedaron de meses anteriores';
  }

  @override
  String financeBudgetOver(String amount) {
    return '$amount por encima';
  }

  @override
  String financeBudgetWarning(String name, String amount) {
    return '$name supera su presupuesto mensual en $amount.';
  }

  @override
  String financeBudgetClose(String name, String amount) {
    return '$name está casi agotado. Quedan $amount.';
  }

  @override
  String get financeBudgets => 'Presupuestos';

  @override
  String get financeBudgetsEdit => 'Editar';

  @override
  String get financeBudgetsEmpty =>
      'Fija un límite mensual y Vaelo te avisará cuando se acerque.';

  @override
  String get financeBudgetsSet => 'Fijar presupuestos';

  @override
  String get financeBudgetsIntro =>
      'Los límites valen para cada mes. Deja un campo vacío si no quieres límite.';

  @override
  String get financeMonthStart => 'El mes empieza el';

  @override
  String get financeMonthStartDetail =>
      'Por ejemplo, el día de cobro. Todas las cifras de dinero de un mes lo siguen.';

  @override
  String get financeCarryOver => 'Pasar lo que sobra';

  @override
  String get financeCarryOverDetail =>
      'Lo que quedó de un presupuesto el mes pasado se suma a este mes.';

  @override
  String get financeCarryLast => 'Solo del mes pasado';

  @override
  String get financeCarryAll => 'Se acumula cada mes';

  @override
  String financeBudgetField(String name) {
    return 'Límite mensual para $name';
  }

  @override
  String get financeBudgetRemove => 'Quitar límite';

  @override
  String get financeNoLimit => 'Sin límite';

  @override
  String get financeCategories => 'Adónde se fue';

  @override
  String get financeOther => 'Otros';

  @override
  String get financeTrend => 'Gastos por mes';

  @override
  String get financeRecent => 'Registros recientes';

  @override
  String get financeHistory => 'Historial';

  @override
  String get financeHistorySearch => 'Busca en las descripciones';

  @override
  String get financeEmptyTitle => 'Un comienzo limpio';

  @override
  String get financeEmptyMessage => 'Añade lo que entra y lo que sale. El mes se suma solo.';

  @override
  String get financeFieldAmount => 'Importe';

  @override
  String get financeAmountInvalid => 'Escribe un importe mayor que cero';

  @override
  String get financeFieldDescription => 'Descripción';

  @override
  String get financeFieldDescriptionHint => '¿Para qué fue?';

  @override
  String get financeFieldDay => 'Fecha';

  @override
  String get financeFieldStarred => 'Importante';

  @override
  String get financeFieldStarredDetail => 'También aparece en tu línea de vida';

  @override
  String get financeFromSubscription => 'Registrado desde una suscripción';

  @override
  String get financeDeleteTitle => '¿Eliminar este registro?';

  @override
  String get financeDeleteMessage => 'Desaparece de todos los totales.';

  @override
  String financeUpcomingRenewals(String amount) {
    return 'Renovaciones pendientes este mes: $amount';
  }

  @override
  String get entryPartAdd => 'Separar una parte';

  @override
  String get entryPartAddDetail => 'Por ejemplo el jabón entre la compra';

  @override
  String get entryPartsTooMuch => 'Las partes suman más que el importe';

  @override
  String get entryReceipt => 'Recibo';

  @override
  String get rulesTitle => 'Reglas de categorías';

  @override
  String get rulesIntro =>
      'Los pagos de tu banco con estas palabras reciben su categoría solos.';

  @override
  String get rulesNew => 'Regla nueva';

  @override
  String get rulesWords => 'Palabras en el pago';

  @override
  String get rulesWordsHint => 'Por ejemplo el nombre de una tienda';

  @override
  String get rangeAny => 'Cualquier fecha';

  @override
  String get rangeOwn => 'Elegir días';

  @override
  String get rangeFirst => 'Primer día';

  @override
  String get rangeLast => 'Último día';

  @override
  String get accountsTitle => 'Cuentas';

  @override
  String get accountsField => 'Cuenta';

  @override
  String get accountsNone => 'Sin cuenta';

  @override
  String get accountsNew => 'Nueva cuenta';

  @override
  String get accountsEdit => 'Editar cuenta';

  @override
  String get accountsTotal => 'Todas las cuentas juntas';

  @override
  String get accountsBalance => 'Saldo';

  @override
  String get accountsEmptyTitle => 'Dónde está tu dinero';

  @override
  String get accountsEmptyMessage =>
      'Añade tus cuentas bancarias, tarjetas y efectivo para ver cuánto hay en cada una.';

  @override
  String get accountsNameHint => 'Por ejemplo, Cuenta corriente';

  @override
  String get accountsOpening => 'Lo que había al principio';

  @override
  String get accountsOpeningDetail => 'Antes del primer registro que añades en Vaelo.';

  @override
  String get accountsHas => 'Dinero';

  @override
  String get accountsOwes => 'Deuda';

  @override
  String get accountsGone => 'Cuenta eliminada';

  @override
  String get accountsNoMoves =>
      'Aquí aparece lo que se paga desde esta cuenta o entra en ella.';

  @override
  String get accountsDeleteTitle => '¿Eliminar esta cuenta?';

  @override
  String get accountsDeleteMessage =>
      'Sus registros se quedan, pero ya no pertenecen a ninguna cuenta.';

  @override
  String get transfersTitle => 'Transferencias';

  @override
  String get transferNew => 'Transferir dinero';

  @override
  String get transferEdit => 'Editar transferencia';

  @override
  String get transferFrom => 'Desde';

  @override
  String get transferTo => 'Hacia';

  @override
  String transferWay(String from, String to) {
    return 'De $from a $to';
  }

  @override
  String transferFromName(String name) {
    return 'Desde $name';
  }

  @override
  String transferToName(String name) {
    return 'Hacia $name';
  }

  @override
  String get transferSame => 'Elige dos cuentas distintas';

  @override
  String get transferNote => 'Una transferencia no cuenta como ingreso ni como gasto.';

  @override
  String get transferDeleteTitle => '¿Eliminar esta transferencia?';

  @override
  String get statementTitle => 'Extracto bancario';

  @override
  String get statementImport => 'Importar extracto bancario';

  @override
  String get statementImportDetail =>
      'Añade los pagos de un archivo de tu banco: CSV, OFX, QIF, CAMT o MT940';

  @override
  String get statementEmpty =>
      'No se han encontrado pagos. Elige un archivo CSV, OFX, QIF, CAMT o MT940 de tu banco.';

  @override
  String get statementNothing => 'No hay pagos con estas columnas';

  @override
  String statementNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos nuevos',
      one: '$count pago nuevo',
      zero: 'Ningún pago nuevo',
    );
    return '$_temp0';
  }

  @override
  String statementKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos ya están en Vaelo y se omiten.',
      one: '$count pago ya está en Vaelo y se omite.',
    );
    return '$_temp0';
  }

  @override
  String statementAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos añadidos',
      one: '$count pago añadido',
    );
    return '$_temp0';
  }

  @override
  String get statementColumns => 'Columnas del archivo';

  @override
  String statementColumn(String number) {
    return 'Columna $number';
  }

  @override
  String get statementOrder => 'Orden en la fecha';

  @override
  String get statementDayFirst => 'Día y luego mes';

  @override
  String get statementMonthFirst => 'Mes y luego día';

  @override
  String get statementIncome => 'Columna aparte para ingresos';

  @override
  String get statementPlus => 'Importes sin signo menos';

  @override
  String get subsTitle => 'Suscripciones';

  @override
  String get subsNew => 'Nueva suscripción';

  @override
  String get subsEdit => 'Editar suscripción';

  @override
  String get subsPerMonth => 'Al mes';

  @override
  String get subsPerYear => 'Al año';

  @override
  String subsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suscripciones activas',
      one: '$count suscripción activa',
      zero: 'Sin suscripciones activas',
    );
    return '$_temp0';
  }

  @override
  String subsNext(String name, String day) {
    return 'Siguiente: $name, $day';
  }

  @override
  String get subsUpcoming => 'Próximamente';

  @override
  String get subsPaused => 'En pausa';

  @override
  String get subsOver => 'Terminado';

  @override
  String subsInstalment(String number, String total) {
    return '$number de $total';
  }

  @override
  String get subsEmptyTitle => 'Aún no se renueva nada';

  @override
  String get subsEmptyMessage =>
      'Añade lo que pagas con regularidad. Cada renovación se registra como un gasto el día que toca.';

  @override
  String get subsFieldName => 'Nombre';

  @override
  String get subsFieldNameHint => 'Por ejemplo Música en streaming';

  @override
  String get subsFieldCycle => 'Ciclo de pago';

  @override
  String get subsWeekly => 'Semanal';

  @override
  String get subsMonthly => 'Mensual';

  @override
  String get subsQuarterly => 'Trimestral';

  @override
  String get subsYearly => 'Anual';

  @override
  String get subsPerWeekShort => '/ semana';

  @override
  String get subsPerMonthShort => '/ mes';

  @override
  String get subsPerQuarterShort => '/ trimestre';

  @override
  String get subsPerYearShort => '/ año';

  @override
  String get subsFieldStart => 'Primer pago';

  @override
  String get subsFieldStartDetail => 'Las renovaciones anteriores a hoy no se registran';

  @override
  String get subsFieldNote => 'Nota';

  @override
  String get subsFieldNoteHint => 'Plan, cuenta o cómo cancelar';

  @override
  String get subsReminderDay => 'El mismo día';

  @override
  String get subsPause => 'Pausar';

  @override
  String get subsResume => 'Reanudar';

  @override
  String get subsPausedToast => 'En pausa. No habrá renovaciones hasta que la reanudes.';

  @override
  String get subsResumedToast => 'Reanudada';

  @override
  String get subsDeleteTitle => '¿Eliminar esta suscripción?';

  @override
  String get subsDeleteMessage => 'Los pagos ya registrados se quedan en tu historial.';

  @override
  String subsRenews(String day) {
    return 'Se renueva: $day';
  }

  @override
  String get subsBookedOnce => 'Las renovaciones se añaden solas a tus gastos, una única vez.';

  @override
  String get subsIncome => 'Ingreso fijo';

  @override
  String get subsIncomeNew => 'Nuevo ingreso fijo';

  @override
  String get subsIncomeEdit => 'Editar ingreso fijo';

  @override
  String subsIncomeNext(String day) {
    return 'Próximo pago: $day';
  }

  @override
  String get subsIncomeDeleteTitle => '¿Eliminar este ingreso fijo?';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get calendarMonth => 'Mes';

  @override
  String get calendarWeek => 'Semana';

  @override
  String get calendarDay => 'Día';

  @override
  String get calendarPreviousDay => 'Día anterior';

  @override
  String get calendarNextDay => 'Día siguiente';

  @override
  String get calendarNewEvent => 'Nuevo evento';

  @override
  String get calendarEditEvent => 'Editar evento';

  @override
  String get calendarToday => 'Ir a hoy';

  @override
  String get calendarEvents => 'Eventos';

  @override
  String get calendarFilterTasks => 'Tareas';

  @override
  String get calendarFilterHabits => 'Hábitos';

  @override
  String get calendarFilterGoals => 'Metas';

  @override
  String get calendarFilterMoney => 'Renovaciones';

  @override
  String get calendarNothing => 'Nada planeado';

  @override
  String get calendarNothingMessage => 'Un día libre. Disfrútalo o llénalo.';

  @override
  String get calendarUpcoming => 'Próximos eventos';

  @override
  String get calendarNoUpcoming => 'No hay eventos en los próximos 60 días.';

  @override
  String get calendarFieldTitle => 'Título';

  @override
  String get calendarFieldTitleHint => '¿Qué va a pasar?';

  @override
  String get calendarFieldAllDay => 'Todo el día';

  @override
  String get calendarFieldStarts => 'Empieza';

  @override
  String get calendarFieldEnds => 'Termina';

  @override
  String get calendarFieldLocation => 'Lugar';

  @override
  String get calendarFieldLocationHint => '¿Dónde?';

  @override
  String get calendarFieldNotes => 'Notas';

  @override
  String get calendarFieldNotesHint => 'Lo que conviene recordar';

  @override
  String get calendarEndInvalid => 'El final es anterior al inicio';

  @override
  String get calendarDeleteTitle => '¿Eliminar este evento?';

  @override
  String get calendarDeleteMessage => 'Se eliminan el evento y su recordatorio.';

  @override
  String get calendarGoalDue => 'Fecha objetivo de la meta';

  @override
  String calendarMilestoneDue(String goal) {
    return 'Etapa de $goal';
  }

  @override
  String get calendarHabitDone => 'Hecho';

  @override
  String get calendarRenewal => 'Renovación de suscripción';

  @override
  String get calendarPreviousWeek => 'Semana anterior';

  @override
  String get calendarNextWeek => 'Semana siguiente';

  @override
  String calendarItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '$count elemento',
      zero: 'nada planeado',
    );
    return '$_temp0';
  }

  @override
  String calendarUntil(String day) {
    return 'hasta el $day';
  }

  @override
  String calendarDeleteOne(String day) {
    return 'Solo el $day';
  }

  @override
  String calendarDeleteFollowing(String day) {
    return 'El $day y después';
  }

  @override
  String get calendarDeleteAll => 'Todas las fechas';

  @override
  String get calendarFieldUntil => 'Repetir hasta';

  @override
  String get calendarSaveTitle => '¿Qué quieres cambiar?';

  @override
  String get focusTitle => 'Enfoque';

  @override
  String get focusToday => 'Enfoque de hoy';

  @override
  String focusGoalOf(String goal) {
    return 'meta: $goal';
  }

  @override
  String get focusStart => 'Empezar';

  @override
  String get focusPhaseFocus => 'Enfoque';

  @override
  String get focusPhaseShortBreak => 'Descanso corto';

  @override
  String get focusPhaseLongBreak => 'Descanso largo';

  @override
  String focusRoundOf(String round, String rounds) {
    return 'Ronda $round de $rounds';
  }

  @override
  String get focusPause => 'Pausar';

  @override
  String get focusResume => 'Reanudar';

  @override
  String get focusFinish => 'Terminar ahora';

  @override
  String get focusSkipBreak => 'Saltar el descanso';

  @override
  String get focusFinishTitle => '¿Terminar esta sesión?';

  @override
  String focusFinishMessage(String minutes) {
    return 'El tiempo que llevas se conserva: $minutes.';
  }

  @override
  String get focusFinishShortMessage =>
      'Ha pasado menos de un minuto, así que no se registra nada.';

  @override
  String get focusPausedState => 'En pausa';

  @override
  String get focusReturn => 'Abrir sesión';

  @override
  String focusEndsAt(String time) {
    return 'Termina a las $time';
  }

  @override
  String focusSince(String time) {
    return 'Desde las $time';
  }

  @override
  String get focusPlanTitle => 'Ritmo';

  @override
  String get focusPlanEdit => 'Ajustar el ritmo';

  @override
  String get focusFieldLength => 'Enfoque';

  @override
  String get focusFieldShortBreak => 'Descanso corto';

  @override
  String get focusFieldLongBreak => 'Descanso largo';

  @override
  String get focusFieldRounds => 'Rondas antes del descanso largo';

  @override
  String get focusFieldGoal => 'Meta diaria';

  @override
  String get focusOpenEnded => 'Cronómetro';

  @override
  String get focusOpenEndedDetail => 'Cuenta hacia delante hasta que termines';

  @override
  String get focusPresets => 'Tus ritmos';

  @override
  String get focusPresetName => 'Guardar este ritmo como…';

  @override
  String get focusAutoStart => 'Seguir solo';

  @override
  String get focusAutoStartDetail =>
      'Los descansos y las rondas se suceden sin tocar nada mientras Vaelo está abierto';

  @override
  String get focusKeepAwake => 'Mantener la pantalla encendida';

  @override
  String get focusKeepAwakeDetail => 'Mientras el temporizador está a la vista';

  @override
  String get focusTask => 'Trabajando en';

  @override
  String get focusTaskNone => 'Nada en concreto';

  @override
  String get focusTaskPick => '¿En qué vas a trabajar?';

  @override
  String get focusDoneTitle => 'Bien hecho';

  @override
  String focusDoneMessage(String time) {
    return '$time de atención plena.';
  }

  @override
  String get focusBreakDoneTitle => '¿Con energía?';

  @override
  String get focusBreakDoneMessage => 'Tu descanso terminó. Cuando quieras.';

  @override
  String get focusStartShortBreak => 'Iniciar descanso corto';

  @override
  String get focusStartLongBreak => 'Iniciar descanso largo';

  @override
  String get focusStartNext => 'Iniciar la siguiente ronda';

  @override
  String get focusLeave => 'Listo por ahora';

  @override
  String focusXp(String xp) {
    return '+$xp XP';
  }

  @override
  String get focusWeek => 'Esta semana';

  @override
  String get focusGoalLine => 'Meta';

  @override
  String get focusHistory => 'Historial de sesiones';

  @override
  String focusSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '$count sesión',
      zero: 'Sin sesiones',
    );
    return '$_temp0';
  }

  @override
  String get focusSessionAdd => 'Añadir una sesión';

  @override
  String get focusSessionEdit => 'Editar sesión';

  @override
  String get focusSessionLength => 'Tiempo de concentración';

  @override
  String get focusSessionAhead => 'Esta sesión terminaría en el futuro';

  @override
  String get focusAverage => 'Media por día activo';

  @override
  String get focusBestDay => 'Mejor día';

  @override
  String get focusSessionFull => 'Completa';

  @override
  String get focusSessionPart => 'Terminada antes';

  @override
  String get focusDeleteTitle => '¿Eliminar esta sesión?';

  @override
  String get focusDeleteMessage => 'Se eliminan su tiempo y sus XP.';

  @override
  String get focusEmptyTitle => 'Espacio para pensar';

  @override
  String get focusEmptyMessage =>
      'Elige una cosa, inicia el temporizador y deja que el resto espere.';

  @override
  String get focusExactTitle => 'Que el temporizador suene a tiempo';

  @override
  String get focusExactMessage =>
      'Android puede retrasar la señal final si Vaelo no tiene permiso para programar alarmas exactas.';

  @override
  String get focusExactAllow => 'Permitir';

  @override
  String get focusMinimize => 'Minimizar';

  @override
  String get journalTitle => 'Diario';

  @override
  String get journalToday => '¿Qué tal fue hoy?';

  @override
  String get journalWrite => 'Escribir la entrada de hoy';

  @override
  String get journalContinue => 'Seguir con la entrada de hoy';

  @override
  String get journalSearch => 'Busca en tus entradas';

  @override
  String get journalMoodQuestion => '¿Cómo te sientes?';

  @override
  String get journalMoodRough => 'Fatal';

  @override
  String get journalMoodLow => 'Bajo';

  @override
  String get journalMoodSteady => 'Estable';

  @override
  String get journalMoodGood => 'Bien';

  @override
  String get journalMoodRadiant => 'Radiante';

  @override
  String get journalHighlight => 'El mejor momento del día';

  @override
  String get journalHighlightHint => 'Algo pequeño también cuenta';

  @override
  String get journalRating => '¿Cómo fue el día en general?';

  @override
  String journalRatingValue(String rating) {
    return '$rating de 10';
  }

  @override
  String get journalQuestions => 'Tres preguntas';

  @override
  String get journalOwnQuestions => 'Tus propias preguntas';

  @override
  String get journalOwnIntro => 'El diario las hace todos los días.';

  @override
  String get journalQuestionNew => 'Pregunta nueva';

  @override
  String get journalQuestionEdit => 'Editar pregunta';

  @override
  String get journalQuestionHint => 'Por ejemplo: ¿qué me ha hecho reír?';

  @override
  String get journalQuestionDrop => 'Dejar de preguntar';

  @override
  String get journalQuestionsAside => 'Ya no se preguntan';

  @override
  String get journalQuestionAgain => 'Volver a preguntar';

  @override
  String get journalVaeloQuestions => 'Preguntas de Vaelo';

  @override
  String get journalVaeloQuestionsDetail => 'Tres cada día, siempre distintas';

  @override
  String get journalAnswerHint => 'Tu respuesta';

  @override
  String get journalReflection => '¿Algo más en mente?';

  @override
  String get journalReflectionHint => 'Escribe con libertad. Esto se queda en tu dispositivo.';

  @override
  String get journalPromptGrateful => '¿Qué agradeces hoy?';

  @override
  String get journalPromptLearned => '¿Qué aprendiste hoy?';

  @override
  String get journalPromptProud => '¿Qué te enorgullece hoy?';

  @override
  String get journalPromptChallenge => '¿Qué fue difícil y cómo lo afrontaste?';

  @override
  String get journalPromptEnergy => '¿Qué te dio energía y qué te la quitó?';

  @override
  String get journalPromptKindness => '¿Quién fue amable contigo o a quién ayudaste?';

  @override
  String get journalPromptDifferently => '¿Qué harías de otra manera?';

  @override
  String get journalPromptLookingForward => '¿Qué esperas con ilusión?';

  @override
  String get journalPromptLetGo => '¿Qué puedes soltar esta noche?';

  @override
  String get journalEmptyTitle => 'Tu historia empieza aquí';

  @override
  String get journalEmptyMessage =>
      'Unas pocas líneas sinceras al día. Cifradas y solo en este dispositivo.';

  @override
  String get journalEntries => 'Entradas';

  @override
  String get journalMonthEmpty => 'No hay entradas este mes.';

  @override
  String journalStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días seguidos',
      one: '$days día seguido',
    );
    return '$_temp0';
  }

  @override
  String get journalDeleteTitle => '¿Eliminar esta entrada?';

  @override
  String get journalNoWords => 'Solo ánimo';

  @override
  String get journalPrivate => 'Privado. Nunca sale de este dispositivo.';

  @override
  String get journalFuture => 'Este día aún no ha llegado.';

  @override
  String get reviewTitle => 'Resumen semanal';

  @override
  String get reviewScore => 'Puntuación semanal';

  @override
  String reviewScoreUp(String points) {
    return '$points puntos más que la semana anterior';
  }

  @override
  String reviewScoreDown(String points) {
    return '$points puntos menos que la semana anterior';
  }

  @override
  String get reviewScoreSame => 'Igual que la semana anterior';

  @override
  String get reviewScoreNone =>
      'Aún faltan datos. La puntuación aparece cuando planificas, registras o te enfocas.';

  @override
  String get reviewCompleted => 'Hechas';

  @override
  String get reviewPostponed => 'Aplazadas';

  @override
  String get reviewHabitRate => 'Hábitos cumplidos';

  @override
  String get reviewFocusTime => 'Tiempo de enfoque';

  @override
  String get reviewCompletedTasks => 'Lo que hiciste';

  @override
  String get reviewPostponedTasks => 'Lo que se aplazó';

  @override
  String get reviewNoCompleted => 'No se terminó ninguna tarea esta semana.';

  @override
  String reviewMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'y $count más');
    return '$_temp0';
  }

  @override
  String get reviewHabits => 'Hábitos';

  @override
  String reviewHabitCount(String done, String expected) {
    return '$done de $expected';
  }

  @override
  String get reviewGoals => 'Metas en marcha';

  @override
  String reviewGoalChange(String before, String after) {
    return 'De $before a $after';
  }

  @override
  String get reviewNoGoals => 'Ninguna meta avanzó esta semana.';

  @override
  String get reviewMoney => 'Dinero';

  @override
  String get reviewMoneyNet => 'Sobrante';

  @override
  String get reviewMood => 'Ánimo medio';

  @override
  String get reviewNotes => 'Tus notas';

  @override
  String get reviewWins => '¿Qué salió bien?';

  @override
  String get reviewWinsHint => 'Logros, grandes y pequeños';

  @override
  String get reviewLessons => '¿Qué te llevas?';

  @override
  String get reviewLessonsHint => 'Algo que mantener, cambiar o dejar';

  @override
  String get reviewIntentions => 'Intenciones de esta semana';

  @override
  String get reviewNextIntentions => 'Definir la próxima semana';

  @override
  String get reviewIntentionHint => 'Una cosa que importa';

  @override
  String get reviewIntentionRemove => 'Quitar intención';

  @override
  String get reviewIntention => 'Intención';

  @override
  String get reviewNoIntentions => 'Nada definido para esta semana.';

  @override
  String get achTitle => 'Logros';

  @override
  String achLevel(String level) {
    return 'Nivel $level';
  }

  @override
  String achXpTotal(String xp) {
    return '$xp XP';
  }

  @override
  String achToNext(String xp, String level) {
    return '$xp XP para el nivel $level';
  }

  @override
  String get achBadges => 'Insignias';

  @override
  String achUnlockedCount(String unlocked, String total) {
    return '$unlocked de $total';
  }

  @override
  String get achGroupTasks => 'Cosas hechas';

  @override
  String get achGroupHabits => 'Hábitos';

  @override
  String get achGroupFocus => 'Enfoque';

  @override
  String get achGroupGoals => 'Metas';

  @override
  String get achGroupReflection => 'Reflexión';

  @override
  String get achGroupConsistency => 'Constancia';

  @override
  String achProgress(String value, String target) {
    return '$value de $target';
  }

  @override
  String achUnlockedOn(String day) {
    return 'Conseguida: $day';
  }

  @override
  String get achLocked => 'Aún sin conseguir';

  @override
  String achReward(String xp) {
    return '+$xp XP';
  }

  @override
  String get achRewards => 'Mundos de color';

  @override
  String get achRewardsMessage => 'Los nuevos niveles desbloquean colores para toda la app.';

  @override
  String achRewardLocked(String level) {
    return 'Se abre en el nivel $level';
  }

  @override
  String get achRewardApplied => 'En uso';

  @override
  String get achHistory => 'Historial de XP';

  @override
  String get achHistoryEmpty => 'Los XP aparecen aquí en cuanto terminas algo.';

  @override
  String get achXpWeek => 'XP de los últimos 7 días';

  @override
  String get achSourceTask => 'Tarea hecha';

  @override
  String get achSourceHabit => 'Hábito cumplido';

  @override
  String get achSourceFocus => 'Sesión de enfoque';

  @override
  String get achSourceGoal => 'Meta cumplida';

  @override
  String get achSourceMilestone => 'Etapa alcanzada';

  @override
  String get achSourceJournal => 'Entrada de diario';

  @override
  String get achSourceReview => 'Resumen semanal';

  @override
  String get achSourceAchievement => 'Insignia conseguida';

  @override
  String get achUnlockedTitle => 'Insignia conseguida';

  @override
  String achLevelUpTitle(String level) {
    return 'Nivel $level';
  }

  @override
  String get achLevelUpMessage => 'Tu trabajo constante se nota.';

  @override
  String achLevelUpReward(String name) {
    return '$name ya está disponible en Mundos de color.';
  }

  @override
  String achManyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count insignias conseguidas',
      one: '$count insignia conseguida',
    );
    return '$_temp0';
  }

  @override
  String get achManyMessage => 'No has parado. Encuéntralas todas en Logros.';

  @override
  String get achContinue => 'Continuar';

  @override
  String get achView => 'Ver todas';

  @override
  String get auraDawn => 'Alba';

  @override
  String get auraTide => 'Marea';

  @override
  String get auraPolar => 'Polar';

  @override
  String get auraRosewood => 'Palisandro';

  @override
  String get auraMeadow => 'Pradera';

  @override
  String get auraTwilight => 'Crepúsculo';

  @override
  String get auraSolar => 'Solar';

  @override
  String get badgeFirstStep => 'Primer paso';

  @override
  String get badgeFirstStepInfo => 'Completa tu primera tarea';

  @override
  String get badgeSteadyHands => 'Manos firmes';

  @override
  String get badgeSteadyHandsInfo => 'Completa 25 tareas';

  @override
  String get badgeCentury => 'Centena';

  @override
  String get badgeCenturyInfo => 'Completa 100 tareas';

  @override
  String get badgeUnstoppable => 'Imparable';

  @override
  String get badgeUnstoppableInfo => 'Completa 500 tareas';

  @override
  String get badgeEyeOnTheBall => 'La vista en la meta';

  @override
  String get badgeEyeOnTheBallInfo => 'Completa 20 tareas de prioridad alta';

  @override
  String get badgeThreeInARow => 'Tres seguidos';

  @override
  String get badgeThreeInARowInfo => 'Completa una tarea 3 días seguidos';

  @override
  String get badgeWeekOfWins => 'Semana de logros';

  @override
  String get badgeWeekOfWinsInfo => 'Completa una tarea 7 días seguidos';

  @override
  String get badgeMonthOfWins => 'Mes de logros';

  @override
  String get badgeMonthOfWinsInfo => 'Completa una tarea 30 días seguidos';

  @override
  String get badgeSeedPlanted => 'Semilla plantada';

  @override
  String get badgeSeedPlantedInfo => 'Marca un hábito por primera vez';

  @override
  String get badgeWeekStreak => 'Ritmo';

  @override
  String get badgeWeekStreakInfo => 'Alcanza una racha de 7 en un hábito';

  @override
  String get badgeTakingRoot => 'Echando raíces';

  @override
  String get badgeTakingRootInfo => 'Alcanza una racha de 21 en un hábito';

  @override
  String get badgeSecondNature => 'Segunda naturaleza';

  @override
  String get badgeSecondNatureInfo => 'Alcanza una racha de 66 en un hábito';

  @override
  String get badgeHundredCheckIns => 'Cien veces';

  @override
  String get badgeHundredCheckInsInfo => 'Marca hábitos 100 veces';

  @override
  String get badgeDeepBreath => 'Respira hondo';

  @override
  String get badgeDeepBreathInfo => 'Termina tu primera sesión de enfoque';

  @override
  String get badgeInTheZone => 'En plena concentración';

  @override
  String get badgeInTheZoneInfo => 'Enfócate 2 horas en un día';

  @override
  String get badgeTenHours => 'Diez horas de calma';

  @override
  String get badgeTenHoursInfo => 'Enfócate 10 horas en total';

  @override
  String get badgeFiftyHours => 'Maestría del silencio';

  @override
  String get badgeFiftyHoursInfo => 'Enfócate 50 horas en total';

  @override
  String get badgeFirstMilestone => 'En el mapa';

  @override
  String get badgeFirstMilestoneInfo => 'Alcanza tu primera etapa';

  @override
  String get badgeSummit => 'Cima';

  @override
  String get badgeSummitInfo => 'Completa una meta';

  @override
  String get badgeMountainRange => 'Cordillera';

  @override
  String get badgeMountainRangeInfo => 'Completa 5 metas';

  @override
  String get badgeDearDiary => 'Querido diario';

  @override
  String get badgeDearDiaryInfo => 'Escribe tu primera entrada de diario';

  @override
  String get badgeHonestWeek => 'Semana sincera';

  @override
  String get badgeHonestWeekInfo => 'Escribe en tu diario 7 días seguidos';

  @override
  String get badgePenInHand => 'Pluma en mano';

  @override
  String get badgePenInHandInfo => 'Escribe 25 notas';

  @override
  String get badgeLookingBack => 'Mirar atrás';

  @override
  String get badgeLookingBackInfo => 'Escribe tu primer resumen semanal';

  @override
  String get badgeFourSundays => 'Cuatro domingos';

  @override
  String get badgeFourSundaysInfo => 'Escribe 4 resúmenes semanales';

  @override
  String get badgeLevelFive => 'En ascenso';

  @override
  String get badgeLevelFiveInfo => 'Alcanza el nivel 5';

  @override
  String get badgeLevelTen => 'Pleno mediodía';

  @override
  String get badgeLevelTenInfo => 'Alcanza el nivel 10';

  @override
  String get badgeSaveTheDate => 'Fecha apuntada';

  @override
  String get badgeSaveTheDateInfo => 'Añade tu primer evento al calendario';

  @override
  String get badgeWellPlanned => 'Bien planeado';

  @override
  String get badgeWellPlannedInfo => 'Añade 25 eventos al calendario';

  @override
  String get badgeEveryCoin => 'Cada moneda cuenta';

  @override
  String get badgeEveryCoinInfo => 'Anota tu primer ingreso o gasto';

  @override
  String get badgeClearView => 'Cuentas claras';

  @override
  String get badgeClearViewInfo => 'Anota ingresos o gastos en 30 días distintos';

  @override
  String get badgeInThePlus => 'En positivo';

  @override
  String get badgeInThePlusInfo => 'Termina un mes con más ingresos que gastos';

  @override
  String get timelineTitle => 'Línea de vida';

  @override
  String get timelineTasks => 'Tareas';

  @override
  String get timelineHabits => 'Hábitos';

  @override
  String get timelineGoals => 'Metas';

  @override
  String get timelineFocus => 'Enfoque';

  @override
  String get timelineJournal => 'Diario';

  @override
  String get timelineNotes => 'Notas';

  @override
  String get timelineMoney => 'Dinero';

  @override
  String get timelineBadges => 'Insignias';

  @override
  String get timelineTaskDone => 'Tarea completada';

  @override
  String timelineHabitStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Racha de $days días',
      one: 'Racha de $days día',
    );
    return '$_temp0';
  }

  @override
  String get timelineMilestone => 'Etapa alcanzada';

  @override
  String get timelineGoal => 'Meta cumplida';

  @override
  String timelineFocused(String time) {
    return 'Enfoque durante $time';
  }

  @override
  String get timelineJournalWritten => 'Entrada de diario escrita';

  @override
  String get timelineNoteWritten => 'Nota escrita';

  @override
  String get timelineEvent => 'Evento';

  @override
  String get timelineReview => 'Repaso de una semana';

  @override
  String timelineMoneyIn(String amount) {
    return 'Recibido: $amount';
  }

  @override
  String timelineMoneyOut(String amount) {
    return 'Gastado: $amount';
  }

  @override
  String get timelineBadge => 'Insignia conseguida';

  @override
  String get timelineEmptyTitle => 'Tu línea empieza hoy';

  @override
  String get timelineEmptyMessage => 'Tareas hechas, rachas, notas y etapas se reúnen aquí.';

  @override
  String get timelineAllTime => 'Todo el tiempo';

  @override
  String get statsTitle => 'Estadísticas';

  @override
  String get statsDay => 'Día';

  @override
  String get statsWeek => 'Semana';

  @override
  String get statsMonth => 'Mes';

  @override
  String get statsYear => 'Año';

  @override
  String statsYearTitle(String year) {
    return 'Tu $year';
  }

  @override
  String get statsYearBest => 'Mes más fuerte';

  @override
  String get statsYearHabit => 'Hábito más constante';

  @override
  String get statsScore => 'Productividad';

  @override
  String get statsScoreInfo => 'Cómo funciona la puntuación';

  @override
  String get statsScoreExplain =>
      'La puntuación pondera las tareas hechas (40), los hábitos cumplidos (30), el enfoque frente a tu meta (20) y los días de diario (10). Lo que no usas queda fuera, así que nunca la baja.';

  @override
  String get statsNoData => 'Nada registrado en este periodo';

  @override
  String get statsNoDataMessage => 'Planea una tarea, marca un hábito o enfócate un rato.';

  @override
  String get statsGrowth => 'Crecimiento en el tiempo';

  @override
  String get statsTasks => 'Tareas';

  @override
  String get statsTaskRate => 'Porcentaje completado';

  @override
  String get statsTasksDone => 'Hechas por día';

  @override
  String get statsTasksDoneMonth => 'Hechas por mes';

  @override
  String statsDoneOf(String done, String total) {
    return '$done de $total hechas';
  }

  @override
  String get statsHabits => 'Hábitos';

  @override
  String get statsHabitRate => 'Porcentaje de éxito';

  @override
  String statsHabitDone(String done, String expected) {
    return '$done de $expected cumplidos';
  }

  @override
  String get statsFocus => 'Enfoque';

  @override
  String get statsFocusPerDay => 'Enfoque por día';

  @override
  String get statsFocusPerMonth => 'Enfoque por mes';

  @override
  String get statsGoals => 'Progreso de las metas';

  @override
  String get statsMoney => 'Dinero';

  @override
  String get statsMoneyPerDay => 'Gasto por día';

  @override
  String get statsMood => 'Ánimo';

  @override
  String get statsPrevious => 'Periodo anterior';

  @override
  String get statsNext => 'Periodo siguiente';

  @override
  String statsPoints(String points) {
    return '$points pts';
  }

  @override
  String statsVersusUp(String points) {
    return '+$points respecto al periodo anterior';
  }

  @override
  String statsVersusDown(String points) {
    return '−$points respecto al periodo anterior';
  }

  @override
  String get statsVersusSame => 'Sin cambios respecto al periodo anterior';

  @override
  String get dashMorning => 'Buenos días';

  @override
  String get dashAfternoon => 'Buenas tardes';

  @override
  String get dashEvening => 'Buenas noches';

  @override
  String get dashNight => 'Buenas noches';

  @override
  String dashGreetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get dashDone => 'del día completado';

  @override
  String get dashNothingPlanned => 'Aún no hay nada planeado';

  @override
  String get dashClear => 'Todo hecho por hoy';

  @override
  String get dashArcLabel => 'Progreso de hoy';

  @override
  String get dashAgenda => 'A continuación';

  @override
  String get dashAgendaEmpty => 'Tu día está abierto. Añade lo que más importa.';

  @override
  String dashPriorities(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prioridades',
      one: '$count prioridad',
    );
    return '$_temp0';
  }

  @override
  String get dashEventsSoon => 'Próximamente';

  @override
  String get dashOverdue => 'Atrasadas';

  @override
  String get dashOverdueMove => 'Pasar todo a hoy';

  @override
  String get dashOverdueMoved => 'Pasado a hoy';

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
      other: 'Ayer faltaron $count hábitos',
      one: 'Ayer faltó $count hábito',
    );
    return '$_temp0';
  }

  @override
  String get dashHabitsEmpty => 'Empieza con un hábito pequeño.';

  @override
  String get dashGoals => 'Metas';

  @override
  String get dashGoalsEmpty => '¿Qué te gustaría lograr?';

  @override
  String get dashFocus => 'Enfoque de hoy';

  @override
  String get dashFocusStart => 'Empezar';

  @override
  String get dashMoney => 'Dinero este mes';

  @override
  String dashMoneySpent(String month) {
    return 'gastados en $month';
  }

  @override
  String dashMoneyEmpty(String month) {
    return 'Anota el primer gasto de $month.';
  }

  @override
  String get dashMood => '¿Cómo estás?';

  @override
  String get dashReviewReady => 'Tu resumen semanal está listo';

  @override
  String get dashReviewReadyMessage => 'Mira cómo fue la semana y prepara la siguiente.';

  @override
  String get dashIntentions => 'Intenciones de la semana';

  @override
  String get dashIntentionsEmpty => 'Elige lo que importa esta semana.';

  @override
  String get dashSpark => 'Una idea para hoy';

  @override
  String get dashMemories => 'Tal día como hoy';

  @override
  String dashMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count meses',
      one: 'Hace 1 mes',
    );
    return '$_temp0';
  }

  @override
  String dashYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count años',
      one: 'Hace 1 año',
    );
    return '$_temp0';
  }

  @override
  String get dashCustomize => 'Personalizar Hoy';

  @override
  String get dashCustomizeMessage => 'Arrastra para ordenar. Desactiva lo que no necesites.';

  @override
  String get dashQuickTask => 'Tarea';

  @override
  String get dashQuickHabit => 'Hábito';

  @override
  String get dashQuickGoal => 'Meta';

  @override
  String get dashQuickNote => 'Nota';

  @override
  String get dashQuickExpense => 'Gasto';

  @override
  String get dashQuickIncome => 'Ingreso';

  @override
  String get dashQuickEvent => 'Evento';

  @override
  String get dashQuickFocus => 'Enfoque';

  @override
  String get dashQuickJournal => 'Diario';

  @override
  String get dashCreateTitle => '¿Qué tienes en mente?';

  @override
  String get shareTitle => '¿Qué quieres crear con esto?';

  @override
  String get shareUnknown => 'Vaelo no puede abrir este archivo.';

  @override
  String get spark1 => 'Una cosa terminada vale más que cinco empezadas.';

  @override
  String get spark2 => 'Los pasos pequeños, dados cada día, se vuelven distancia.';

  @override
  String get spark3 => 'Empieza antes de sentirte listo.';

  @override
  String get spark4 => 'Descansar es parte del trabajo, no una pausa de él.';

  @override
  String get spark5 => 'Haz lo difícil mientras el día es joven.';

  @override
  String get spark6 => 'Lo que repites es en lo que te conviertes.';

  @override
  String get spark7 => 'Deja en el día un poco de sitio para la suerte.';

  @override
  String get spark8 => 'Al progreso le gusta la compañía. Une un hábito a algo que ya haces.';

  @override
  String get spark9 => 'Un plan claro es una forma de calma.';

  @override
  String get spark10 => 'No tienes que hacerlo todo. Solo lo siguiente.';

  @override
  String get spark11 => 'La atención es el regalo más escaso. Dásela a una sola cosa.';

  @override
  String get spark12 => 'Ayer es una lección, no una condena.';

  @override
  String get spark13 => 'Haz que empezar sea fácil y saltárselo difícil.';

  @override
  String get spark14 => 'Di que no una vez y dirás que sí a algo mejor.';

  @override
  String get spark15 => 'Despacio es fluido, y lo fluido llega.';

  @override
  String get spark16 => 'Celebra los días corrientes. Ellos sostienen el resto.';

  @override
  String get spark17 => 'Si lleva dos minutos, que sean dos minutos ahora.';

  @override
  String get spark18 => 'El sol sale en silencio. El buen trabajo también.';

  @override
  String get spark19 => 'Termina el día y déjalo ir.';

  @override
  String get spark20 => 'La curiosidad te llevará más lejos que la presión.';

  @override
  String get spark21 => 'Escríbelo, y tu mente podrá soltarlo.';

  @override
  String get hubTitle => 'Espacios';

  @override
  String get hubPlan => 'Planear';

  @override
  String get hubReflect => 'Reflexionar';

  @override
  String get hubGrow => 'Crecer';

  @override
  String hubEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventos hoy',
      one: '$count evento hoy',
      zero: 'Hoy no hay eventos',
    );
    return '$_temp0';
  }

  @override
  String hubGoals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count metas activas',
      one: '$count meta activa',
      zero: 'Sin metas activas',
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
      zero: 'Aún sin notas',
    );
    return '$_temp0';
  }

  @override
  String hubMoney(String amount) {
    return '$amount gastados este mes';
  }

  @override
  String hubFocus(String time) {
    return '$time hoy';
  }

  @override
  String get hubFocusRunning => 'Sesión en marcha';

  @override
  String get hubJournalToday => 'Escrito hoy';

  @override
  String get hubJournalOpen => 'Hoy aún sin escribir';

  @override
  String hubReview(String day) {
    return 'Semana del $day';
  }

  @override
  String hubAchievements(String level) {
    return 'Nivel $level';
  }

  @override
  String hubTimelineSince(String date) {
    return 'Desde el $date';
  }

  @override
  String get hubStatistics => 'Informes y crecimiento';

  @override
  String get hubSettings => 'Aspecto, avisos, copia';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsName => 'Tu nombre';

  @override
  String get settingsNameHint => 'Así te saluda Vaelo';

  @override
  String get settingsNameNone => 'Sin definir';

  @override
  String get settingsAppearance => 'Aspecto';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsPureBlack => 'Negro puro';

  @override
  String get settingsPureBlackDetail => 'Ahorra batería en pantallas OLED';

  @override
  String get settingsReducedEffects => 'Reducir efectos';

  @override
  String get settingsReducedEffectsDetail =>
      'Menos desenfoque y movimiento, más fluido en teléfonos antiguos';

  @override
  String get settingsCelebrations => 'Celebraciones';

  @override
  String get settingsCelebrationsDetail => 'Muestra un mensaje por cada nuevo nivel e insignia';

  @override
  String get settingsRegion => 'Idioma y región';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageName => 'Español';

  @override
  String get settingsLanguageSystem => 'Igual que el dispositivo';

  @override
  String get settingsCurrency => 'Moneda';

  @override
  String get settingsCurrencyDetail => 'Cambia el símbolo, los importes siguen igual';

  @override
  String get settingsOrganize => 'Organizar';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsNotificationsOn => 'Activadas';

  @override
  String get settingsNotificationsOff => 'Desactivadas';

  @override
  String get settingsData => 'Datos y copia';

  @override
  String get settingsAbout => 'Acerca de Vaelo';

  @override
  String get settingsMore => 'Más';

  @override
  String get settingsFirstWeekday => 'La semana empieza en';

  @override
  String get settingsDayHours => 'Mi día';

  @override
  String get settingsDayHoursDetail => 'El arco de Hoy va de la primera hora a la segunda.';

  @override
  String get settingsSwipeRight => 'Deslizar tareas a la derecha';

  @override
  String get settingsSwipeLeft => 'Deslizar tareas a la izquierda';

  @override
  String get settingsDayStart => 'Mi día empieza a las';

  @override
  String get settingsDayEnd => 'Mi día termina a las';

  @override
  String get settingsLock => 'Bloqueo de la app';

  @override
  String get settingsLockDetail => 'Se abre con tu huella, tu cara o el PIN del teléfono';

  @override
  String get settingsLockMissing => 'Primero configura un bloqueo de pantalla en tu teléfono.';

  @override
  String get settingsLockAfter => 'Bloquear después de';

  @override
  String get settingsHideButtons => 'Recordatorios sin botones';

  @override
  String get settingsHideButtonsDetail =>
      'Quien no abra la app no puede marcar ni aplazar nada.';

  @override
  String get settingsLockAtOnce => 'De inmediato';

  @override
  String get settingsHide => 'Ocultar en apps recientes';

  @override
  String get settingsHideDetail =>
      'Muestra allí una tarjeta vacía. En Android 12 y anteriores también impide las capturas de pantalla.';

  @override
  String get settingsHideTitles => 'Ocultar títulos en recordatorios y widgets';

  @override
  String get settingsHideTitlesDetail => 'Solo dicen que algo está pendiente, no qué es.';

  @override
  String get settingsPromise => 'Cómo se protegen tus datos';

  @override
  String get notifTitle => 'Notificaciones';

  @override
  String get notifBlockedTitle => 'Las notificaciones están desactivadas';

  @override
  String get notifBlockedMessage => 'Ahora mismo Android no deja que Vaelo te avise.';

  @override
  String get notifAllow => 'Permitir';

  @override
  String get notifTopics => 'Avísame de';

  @override
  String get notifTopicTasks => 'Tareas';

  @override
  String get notifTopicHabits => 'Hábitos';

  @override
  String get notifTopicEvents => 'Eventos';

  @override
  String get notifTopicSubscriptions => 'Renovaciones de suscripciones';

  @override
  String get notifTopicFocus => 'Sesiones de enfoque y descansos';

  @override
  String get notifTopicBudgets => 'Presupuestos casi agotados';

  @override
  String get notifTopicGoals => 'Metas y etapas';

  @override
  String get notifSummary => 'Resumen del día';

  @override
  String get notifSummaryDetail => 'Lo que está previsto, cada día a esta hora';

  @override
  String get notifSnooze => 'Tiempo de aplazamiento';

  @override
  String get notifSnoozeDetail => 'Cuando aplazas un recordatorio';

  @override
  String get notifAllDay => 'Hora para lo de todo el día';

  @override
  String get notifAllDayDetail => 'Tareas y eventos sin hora, y renovaciones';

  @override
  String get notifExact => 'Hora exacta';

  @override
  String get notifExactOn => 'Los recordatorios suenan al minuto';

  @override
  String get notifExactOff => 'Android puede retrasar los recordatorios unos minutos';

  @override
  String get notifLocal =>
      'Cada recordatorio se crea en este dispositivo. No se envía nada por internet.';

  @override
  String get notifJournalDetail => 'Cada día, salvo que ya hayas escrito';

  @override
  String get notifReviewDetail => 'El último día de la semana';

  @override
  String get notifBackupDetail => '30 días después de la última';

  @override
  String get dataTitle => 'Datos y copia';

  @override
  String get dataBackup => 'Copia de seguridad';

  @override
  String get dataBackupCreate => 'Crear copia';

  @override
  String get dataBackupPlain => 'Sin contraseña, cualquiera que tenga el archivo puede leerlo.';

  @override
  String get dataBackupSaved => 'Copia guardada';

  @override
  String get dataRestore => 'Restaurar copia';

  @override
  String get dataRestoreDetail => 'Reemplaza lo que hay en este dispositivo';

  @override
  String get dataRestoreParts => '¿Qué quieres recuperar?';

  @override
  String get dataRestoreTitle => '¿Restaurar esta copia?';

  @override
  String dataRestoreMessage(String date, String rows) {
    return 'Copia del $date ($rows). Se reemplaza todo lo que hay ahora en Vaelo.';
  }

  @override
  String dataRestorePartsMessage(String date, String parts) {
    return 'Lo que la copia del $date tiene de estas partes reemplaza lo que hay ahora: $parts. Todo lo demás queda como está.';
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
  String get dataRestored => 'Copia restaurada';

  @override
  String get dataExport => 'Exportar';

  @override
  String get dataExportDetail => 'Archivos CSV para hojas de cálculo';

  @override
  String get dataExportTasks => 'Tareas';

  @override
  String get dataExportHabits => 'Registro de hábitos';

  @override
  String get dataExportMoney => 'Registros de dinero';

  @override
  String get dataExportFocus => 'Sesiones de enfoque';

  @override
  String get dataExportSaved => 'Archivo guardado';

  @override
  String get dataExportPages => 'Archivos PDF o de texto';

  @override
  String get dataExportNotesPhotos =>
      'Sin fotos. Una sola nota se puede guardar junto con sus fotos.';

  @override
  String get exportFormat => 'Guardar como';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportPdfDetail => 'Se ve bien en papel y en cualquier pantalla';

  @override
  String get exportText => 'Archivo de texto';

  @override
  String get exportTextDetail => 'Solo las palabras, se abre en todas partes';

  @override
  String get exportNothing => 'Todavía no hay nada que guardar.';

  @override
  String get calendarFileExport => 'Exportar calendario';

  @override
  String get calendarFileExportDetail =>
      'Eventos y tareas abiertas para otras apps de calendario (.ics)';

  @override
  String get calendarFileImport => 'Importar calendario';

  @override
  String get calendarFileImportDetail => 'Añade los eventos y las tareas de un archivo .ics';

  @override
  String calendarFileTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Añadir $count elementos?',
      one: '¿Añadir $count elemento?',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileMessage => 'Lo que ya está en Vaelo queda como está.';

  @override
  String calendarFileKnown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos ya están y se omiten.',
      one: '$count elemento ya está y se omite.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileSimplified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos se repiten de una forma que Vaelo no conoce. Solo se añaden sus primeras fechas.',
      one:
          '$count elemento se repite de una forma que Vaelo no conoce. Solo se añade su primera fecha.',
    );
    return '$_temp0';
  }

  @override
  String calendarFileAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos añadidos',
      one: '$count elemento añadido',
    );
    return '$_temp0';
  }

  @override
  String get calendarFileNone => 'En este archivo no hay nada nuevo.';

  @override
  String get calendarFileError => 'Este archivo no es un calendario.';

  @override
  String get dataReset => 'Empezar de cero';

  @override
  String get dataResetAction => 'Eliminar todos los datos';

  @override
  String get dataResetDetail => 'Borra todas las tareas, notas, registros y ajustes';

  @override
  String get dataResetTitle => '¿Eliminar todo?';

  @override
  String get dataResetMessage =>
      'Todos los datos de Vaelo se eliminan de este dispositivo para siempre. Crea antes una copia si puedes necesitarlos.';

  @override
  String get dataResetAgainTitle => '¿Seguro?';

  @override
  String get dataResetAgainMessage => 'Es el último paso. No se puede deshacer.';

  @override
  String get dataResetConfirm => 'Eliminar todo';

  @override
  String get dataErrorNotJson => 'Este archivo no es una copia de Vaelo.';

  @override
  String get dataErrorNewer =>
      'Esta copia es de una versión más nueva de Vaelo. Actualiza primero la app.';

  @override
  String get dataErrorCorrupted =>
      'Esta copia está dañada. Tus datos actuales no han cambiado.';

  @override
  String get dataErrorSave => 'No se pudo guardar el archivo.';

  @override
  String get dataErrorRead => 'No se pudo leer el archivo.';

  @override
  String get dataErrorPassword => 'Esa contraseña no abre esta copia.';

  @override
  String get dataErrorTooLarge => 'Este archivo es demasiado grande para Vaelo.';

  @override
  String get passwordField => 'Contraseña';

  @override
  String get passwordRepeat => 'Repite la contraseña';

  @override
  String get passwordShow => 'Mostrar contraseña';

  @override
  String get passwordHide => 'Ocultar contraseña';

  @override
  String passwordShort(int count) {
    return 'Usa al menos $count caracteres';
  }

  @override
  String get passwordDiffers => 'Las dos contraseñas son distintas';

  @override
  String get dataBackupWithPassword => 'Guardar con contraseña';

  @override
  String get dataBackupWithout => 'Guardar sin contraseña';

  @override
  String get dataBackupPasswordNote =>
      'La copia solo se abre con esta contraseña. Nadie puede recuperarla, así que guárdala en un lugar seguro.';

  @override
  String get dataBackupNone => 'Aún no hay copias';

  @override
  String dataBackupLast(String date) {
    return 'Última copia: $date';
  }

  @override
  String get autoBackup => 'Copia automática';

  @override
  String get autoBackupOff => 'Guarda una copia cada día en la carpeta que elijas';

  @override
  String autoBackupOn(String folder) {
    return 'Cada día en «$folder». Se conservan copias de los últimos días, semanas y meses.';
  }

  @override
  String get autoBackupFailed => 'No se pudo guardar la última copia';

  @override
  String get autoBackupNow => 'Guardar una copia ahora';

  @override
  String get autoBackupChange => 'Cambiar la carpeta o la contraseña';

  @override
  String get autoBackupStop => 'Desactivar';

  @override
  String get autoBackupStarted => 'La copia automática está activada';

  @override
  String get autoBackupFolderError =>
      'Vaelo no puede guardar nada en esta carpeta. Elige otra.';

  @override
  String get autoBackupToast => 'No se pudo guardar la copia automática. Revisa la carpeta.';

  @override
  String get autoBackupLost => 'La copia automática se ha detenido. Configúrala de nuevo.';

  @override
  String get dataPasswordTitle => 'Esta copia tiene contraseña';

  @override
  String get dataPasswordOpen => 'Abrir';

  @override
  String dataRestoreUndoNote(int days) {
    return 'Puedes deshacerlo durante $days días.';
  }

  @override
  String get dataUndoRestore => 'Deshacer la última restauración';

  @override
  String dataUndoRestoreDetail(String day) {
    return 'Restaurada: $day';
  }

  @override
  String get dataUndoRestoreMessage =>
      'Lo que había en Vaelo antes de restaurar vuelve y reemplaza lo que hay ahora.';

  @override
  String get vaultAside => 'Datos que no se pudieron abrir';

  @override
  String vaultAsideDetail(String day) {
    return 'Guardados aparte: $day. Toca para volver a intentarlo.';
  }

  @override
  String get vaultAsideTitle => '¿Recuperar estos datos?';

  @override
  String get vaultAsideMessage => 'Reemplazan todo lo que hay ahora en Vaelo.';

  @override
  String get vaultAsideFailed => 'Estos datos siguen sin poder abrirse.';

  @override
  String get dataSamples => 'Eliminar los ejemplos';

  @override
  String get dataSamplesDetail => 'Lo que tú añadiste o editaste se queda';

  @override
  String get dataSamplesTitle => '¿Eliminar los ejemplos?';

  @override
  String get dataSamplesMessage =>
      'Todos los ejemplos que no has editado se eliminan para siempre, junto con los XP y las insignias que dieron. Lo tuyo se queda.';

  @override
  String get dataSamplesDone => 'Ejemplos eliminados';

  @override
  String get searchHint => 'Buscar en todo';

  @override
  String get searchIdleTitle => '¿Qué estás buscando?';

  @override
  String get searchIdleMessage =>
      'Tareas, hábitos, metas, notas, eventos, dinero y diario en un solo lugar.';

  @override
  String get searchNothingMessage => 'Prueba con otra palabra o una más corta.';

  @override
  String get searchRecent => 'Búsquedas recientes';

  @override
  String get searchForget => 'Borrar';

  @override
  String get widgetAllDone => 'Todo hecho por hoy';

  @override
  String get widgetFree => 'Nada previsto';

  @override
  String widgetOpenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas por hacer',
      one: '1 cosa por hacer',
    );
    return '$_temp0';
  }

  @override
  String get widgetStale => 'Abre Vaelo para ver tu día';

  @override
  String get lockTitle => 'Vaelo está bloqueado';

  @override
  String get lockOpen => 'Desbloquear';

  @override
  String get lockReason => 'Desbloquear Vaelo';

  @override
  String get lockGone =>
      'El bloqueo de la app está desactivado porque este teléfono ya no tiene bloqueo de pantalla.';

  @override
  String get trashToast => 'Eliminado';

  @override
  String get trashRestored => 'Restaurado';

  @override
  String get trashTitle => 'Eliminados hace poco';

  @override
  String trashNote(int days) {
    return 'Puedes recuperarlo durante $days días en Datos y copia.';
  }

  @override
  String get trashDayTaken => 'Ya hay una entrada para este día. Elimina esa primero.';

  @override
  String get trashEventGone =>
      'El evento al que pertenece esta fecha ya no existe. Recupera primero ese evento.';

  @override
  String get trashEmptyAction => 'Vaciar';

  @override
  String get trashEmptyTitle => 'No hay nada aquí';

  @override
  String trashEmptyMessage(int days) {
    return 'Lo que eliminas se queda aquí $days días antes de desaparecer para siempre.';
  }

  @override
  String trashDeletedOn(String day) {
    return 'Eliminado: $day';
  }

  @override
  String get csvDate => 'Fecha';

  @override
  String get csvTitle => 'Título';

  @override
  String get csvDone => 'Hecho';

  @override
  String get csvDue => 'Vence';

  @override
  String get csvPriority => 'Prioridad';

  @override
  String get csvCategory => 'Categoría';

  @override
  String get csvTags => 'Etiquetas';

  @override
  String get csvHabit => 'Hábito';

  @override
  String get csvCount => 'Cantidad';

  @override
  String get csvTarget => 'Objetivo';

  @override
  String get csvProgress => 'Progreso en porcentaje';

  @override
  String get csvRating => 'Valoración';

  @override
  String get csvText => 'Texto';

  @override
  String get csvType => 'Tipo';

  @override
  String get csvAmount => 'Importe';

  @override
  String get csvCurrency => 'Moneda';

  @override
  String get csvDescription => 'Descripción';

  @override
  String get csvStart => 'Inicio';

  @override
  String get csvEnd => 'Fin';

  @override
  String get csvMinutes => 'Minutos';

  @override
  String get csvTask => 'Tarea';

  @override
  String get csvYes => 'sí';

  @override
  String get csvNo => 'no';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get aboutTagline => 'Tu día, bajo la luz adecuada.';

  @override
  String aboutVersion(String version, String build) {
    return 'Versión $version ($build)';
  }

  @override
  String get aboutDescription =>
      'Vaelo reúne tareas, hábitos, metas, notas, dinero y enfoque en un solo lugar tranquilo. Funciona sin cuenta y sin internet.';

  @override
  String get aboutPrivacy => 'Privacidad';

  @override
  String get aboutLicenses => 'Licencias de código abierto';

  @override
  String get errorsTitle => 'Lista de errores';

  @override
  String get errorsNote =>
      'Esta lista se queda en tu teléfono. Solo indica el lugar de la app en el que algo falló y no contiene nada de lo que has escrito. Si informas de un problema, puedes guardarla y enviarla también.';

  @override
  String get errorsEmptyTitle => 'Sin errores';

  @override
  String get errorsEmptyMessage => 'Si algo falla, queda anotado aquí.';

  @override
  String get errorsClear => 'Vaciar la lista';

  @override
  String aboutLicensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencias',
      one: '$count licencia',
    );
    return '$_temp0';
  }

  @override
  String get aboutSource => 'Gratis y de código abierto con licencia MIT';

  @override
  String get creditsTitle => 'Créditos';

  @override
  String get creditsRole => 'Desarrollo';

  @override
  String creditsText(String name) {
    return 'Vaelo fue diseñado y desarrollado por $name.';
  }

  @override
  String get creditsOpen => 'Abrir perfil de GitHub';

  @override
  String get creditsFailed => 'Ninguna app pudo abrir el enlace.';

  @override
  String get privacyTitle => 'Privacidad';

  @override
  String get privacyIntro => 'Vaelo está hecho para que tu vida siga siendo tuya.';

  @override
  String get privacyLocalTitle => 'Todo se queda aquí';

  @override
  String get privacyLocal =>
      'Tus datos se guardan solo en este dispositivo. No hay cuenta, ni servidor, ni nube.';

  @override
  String get privacyEncryptedTitle => 'Cifrado al guardar';

  @override
  String get privacyEncrypted =>
      'La base de datos está cifrada con una clave aleatoria que protege Android Keystore.';

  @override
  String get privacyOfflineTitle => 'Sin permiso de internet';

  @override
  String get privacyOffline =>
      'Vaelo no puede conectarse. Sin analíticas, sin anuncios, sin rastreo.';

  @override
  String get privacyRemindersTitle => 'Recordatorios locales';

  @override
  String get privacyReminders =>
      'Las notificaciones se crean en tu dispositivo y ocultan su contenido en la pantalla de bloqueo si así lo configuras en Android. Para los recordatorios y el widget, los títulos que se muestran también se guardan fuera de la base de datos cifrada, en una carpeta que otras apps no pueden leer.';

  @override
  String get privacyBackupTitle => 'Tú decides sobre las copias';

  @override
  String get privacyBackup =>
      'Los datos solo salen de Vaelo cuando creas una copia, eliges una carpeta para las copias automáticas o guardas algo como archivo. La copia automática de Android en la nube está desactivada para esta app.';

  @override
  String get welcomeTitle => 'Te damos la bienvenida a Vaelo';

  @override
  String get welcomeMessage =>
      'Tareas, hábitos, metas, notas, dinero y enfoque. Un lugar tranquilo, entero en tu teléfono.';

  @override
  String get welcomeStart => 'Empezar';

  @override
  String get welcomePointOffline => 'Funciona sin internet ni cuenta';

  @override
  String get welcomePointPrivate => 'Cifrado y solo en este dispositivo';

  @override
  String get welcomePointTogether => 'Todo conectado en una sola vista';

  @override
  String get setupTitle => 'Hazlo tuyo';

  @override
  String get setupName => '¿Cómo quieres que te llame Vaelo?';

  @override
  String get setupNameHint => 'Tu nombre (opcional)';

  @override
  String get setupTheme => '¿Qué luz prefieres?';

  @override
  String get setupCurrency => 'Tu moneda';

  @override
  String get setupContinue => 'Continuar';

  @override
  String get readyTitle => 'Cuando quieras';

  @override
  String get readyMessage =>
      'Empieza con una página en blanco o echa primero un vistazo con datos de ejemplo.';

  @override
  String get readyFresh => 'Empezar en blanco';

  @override
  String get readySample => 'Explorar con ejemplos';

  @override
  String get readySampleNote =>
      'Puedes eliminar los ejemplos cuando quieras en Ajustes, Datos y copia.';

  @override
  String get readyRestore => 'Tengo una copia';

  @override
  String get readyLoading => 'Preparando tu día…';

  @override
  String get sampleHabitWalk => 'Paseo matutino';

  @override
  String get sampleHabitRead => 'Leer 20 páginas';

  @override
  String get sampleHabitWater => 'Beber agua';

  @override
  String get sampleHabitStrength => 'Entrenar fuerza';

  @override
  String get sampleHabitMeditate => 'Meditar';

  @override
  String get sampleHabitPlan => 'Planear mañana';

  @override
  String get sampleGoalRun => 'Correr 10 kilómetros';

  @override
  String get sampleGoalRunInfo =>
      'Avanzar poco a poco: dos carreras suaves y una larga por semana.';

  @override
  String get sampleGoalRunUnit => 'km';

  @override
  String get sampleGoalPortfolio => 'Publicar mi portafolio';

  @override
  String get sampleGoalPortfolioInfo =>
      'Una web pequeña con cinco proyectos que me importan mucho.';

  @override
  String get sampleGoalPortfolioStep1 => 'Elegir cinco proyectos';

  @override
  String get sampleGoalPortfolioStep2 => 'Escribir los casos de estudio';

  @override
  String get sampleGoalPortfolioStep3 => 'Diseñar la página de inicio';

  @override
  String get sampleGoalPortfolioStep4 => 'Montar y probar en el móvil';

  @override
  String get sampleGoalPortfolioStep5 => 'Publicar y compartir';

  @override
  String get sampleGoalTrip => 'Ahorrar para Japón';

  @override
  String get sampleGoalTripInfo => 'Dos semanas en primavera: Tokio, Kioto y la costa.';

  @override
  String get sampleGoalPhoto => 'Terminar el curso de fotografía';

  @override
  String get sampleGoalPhotoStep1 => 'Luz y composición';

  @override
  String get sampleGoalPhotoStep2 => 'Fotografía callejera';

  @override
  String get sampleGoalPhotoStep3 => 'Proyecto final';

  @override
  String get sampleTaskSlides => 'Terminar la presentación trimestral';

  @override
  String get sampleTaskSlidesInfo =>
      'Diez diapositivas como máximo. Empezar con la historia del cliente.';

  @override
  String get sampleTaskSlidesStep1 => 'Actualizar las cifras';

  @override
  String get sampleTaskSlidesStep2 => 'Simplificar los gráficos';

  @override
  String get sampleTaskSlidesStep3 => 'Ensayar una vez en voz alta';

  @override
  String get sampleTaskInbox => 'Responder tres correos importantes';

  @override
  String get sampleTaskStandup => 'Reunión rápida del equipo';

  @override
  String get sampleTaskCase => 'Escribir el segundo caso de estudio';

  @override
  String get sampleTaskGroceries => 'Hacer la compra de la semana';

  @override
  String get sampleTaskPlants => 'Regar las plantas';

  @override
  String get sampleTaskCall => 'Llamar a la abuela';

  @override
  String get sampleTaskDentist => 'Reservar la revisión del coche';

  @override
  String get sampleTaskBill => 'Enviar la factura';

  @override
  String get sampleTaskHero => 'Bocetar la página del portafolio';

  @override
  String get sampleTaskShoes => 'Comprar zapatillas para correr';

  @override
  String get sampleTaskHotel => 'Comparar hoteles en Kioto';

  @override
  String get sampleTaskReport => 'Revisar el informe del equipo';

  @override
  String get sampleTaskPassport => 'Renovar el pasaporte';

  @override
  String get samplePast1 => 'Preparar el orden del día';

  @override
  String get samplePast2 => 'Ordenar el escritorio';

  @override
  String get samplePast3 => 'Pagar la factura de la luz';

  @override
  String get samplePast4 => 'Hacer el esquema del artículo';

  @override
  String get samplePast5 => 'Arreglar la lámpara de la cocina';

  @override
  String get samplePast6 => 'Hacer copia de las fotos';

  @override
  String get samplePast7 => 'Enviar comentarios al equipo de diseño';

  @override
  String get samplePast8 => 'Recoger el paquete';

  @override
  String get samplePast9 => 'Planear la escapada del finde';

  @override
  String get samplePast10 => 'Actualizar el plan del proyecto';

  @override
  String get samplePast11 => 'Ordenar el espacio de trabajo';

  @override
  String get samplePast12 => 'Aprender diez palabras nuevas';

  @override
  String get samplePast13 => 'Preparar la comida de mañana';

  @override
  String get samplePast14 => 'Escribir las notas de la versión';

  @override
  String get samplePast15 => 'Devolver los libros a la biblioteca';

  @override
  String get samplePast16 => 'Estirar diez minutos';

  @override
  String get sampleTagDeep => 'trabajo profundo';

  @override
  String get sampleTagQuick => 'rápido';

  @override
  String get sampleTagTravel => 'viaje';

  @override
  String get sampleTagKitchen => 'cocina';

  @override
  String get sampleNoteKyotoTitle => 'Kioto en cuatro días';

  @override
  String get sampleNoteKyoto =>
      'Empezar temprano\n• Fushimi Inari antes de las ocho\n• Té en Uji el segundo día\n• Dejar una tarde sin plan\nLas calles tranquilas detrás de los templos son lo mejor.';

  @override
  String get sampleNoteIdeasTitle => 'Ideas para el portafolio';

  @override
  String get sampleNoteIdeas =>
      'Mostrar el proceso, no solo el resultado.\nUna página por proyecto, una frase que explique por qué importó.';

  @override
  String get sampleNoteMarketTitle => 'Mercado del fin de semana';

  @override
  String get sampleNoteMarket1 => 'Tomates';

  @override
  String get sampleNoteMarket2 => 'Albahaca fresca';

  @override
  String get sampleNoteMarket3 => 'Pan de masa madre';

  @override
  String get sampleNoteMarket4 => 'Aceitunas';

  @override
  String get sampleNotePastaTitle => 'Pasta al limón';

  @override
  String get sampleNotePasta =>
      'Primero la ralladura, al final el jugo. Guardar una taza del agua de cocción y terminarlo todo en la sartén.';

  @override
  String get sampleNoteBooksTitle => 'Libros por leer';

  @override
  String get sampleNoteBooks1 => 'Una novela junto al mar';

  @override
  String get sampleNoteBooks2 => 'Algo sobre arquitectura';

  @override
  String get sampleNoteBooks3 => 'Ensayos para el tren';

  @override
  String get sampleNoteMeetingTitle => 'Taller del equipo';

  @override
  String get sampleNoteMeeting =>
      'Decisiones\n• Lanzar primero la nueva bienvenida\n• Probar con cinco personas antes de fin de mes';

  @override
  String get sampleNoteQuoteTitle => 'Para recordar';

  @override
  String get sampleNoteQuote => 'La claridad viene de hacer, no de pensar en hacer.';

  @override
  String get sampleMoneySalary => 'Sueldo';

  @override
  String get sampleMoneyFreelance => 'Diseño de logo';

  @override
  String get sampleMoneyRent => 'Alquiler';

  @override
  String get sampleMoneyMarket => 'Mercado local';

  @override
  String get sampleMoneySupermarket => 'Supermercado';

  @override
  String get sampleMoneyTrain => 'Billete de tren';

  @override
  String get sampleMoneyFuel => 'Combustible';

  @override
  String get sampleMoneyCoffee => 'Café con un amigo';

  @override
  String get sampleMoneyDinner => 'Cena fuera';

  @override
  String get sampleMoneyLunch => 'Almuerzo en la esquina';

  @override
  String get sampleMoneyCinema => 'Cine';

  @override
  String get sampleMoneyBooks => 'Librería';

  @override
  String get sampleMoneyPharmacy => 'Farmacia';

  @override
  String get sampleMoneyShoes => 'Chaqueta de invierno';

  @override
  String get sampleSubMusic => 'Música en streaming';

  @override
  String get sampleSubCloud => 'Almacenamiento en la nube';

  @override
  String get sampleSubGym => 'Gimnasio de escalada';

  @override
  String get sampleSubMagazine => 'Revista de diseño';

  @override
  String get sampleAccountBank => 'Cuenta corriente';

  @override
  String get sampleAccountCash => 'Efectivo';

  @override
  String get sampleAccountSavings => 'Ahorros';

  @override
  String get sampleEventDinner => 'Cena con Maya';

  @override
  String get sampleEventDinnerPlace => 'El Jardincito';

  @override
  String get sampleEventWorkshop => 'Taller del equipo';

  @override
  String get sampleEventWorkshopPlace => 'Sala 4';

  @override
  String get sampleEventDentist => 'Dentista';

  @override
  String get sampleEventTrip => 'Fin de semana en la montaña';

  @override
  String get sampleEventConcert => 'Concierto al aire libre';

  @override
  String get sampleDay1 => 'Un café al sol antes de que nadie más despertara.';

  @override
  String get sampleDay2 => 'La presentación salió mejor de lo esperado.';

  @override
  String get sampleDay3 => 'Una larga llamada con un viejo amigo.';

  @override
  String get sampleDay4 => 'Encontré el error que nos molestaba desde hacía una semana.';

  @override
  String get sampleDay5 => 'Cociné algo nuevo y salió bien.';

  @override
  String get sampleDay6 => 'Corrí más lejos que nunca.';

  @override
  String get sampleDay7 => 'Una tarde sin ninguna pantalla.';

  @override
  String get sampleDay8 => 'Alguien me dio las gracias por algo pequeño que había olvidado.';

  @override
  String get sampleDay9 => 'La primera página de un libro muy bueno.';

  @override
  String get sampleDay10 => 'Lluvia en la ventana y ningún sitio adonde ir.';

  @override
  String get sampleReflection1 =>
      'Día tranquilo. Noté que trabajo mejor cuando el teléfono está en otra habitación.';

  @override
  String get sampleReflection2 =>
      'Demasiadas reuniones, pero volver a casa a pie puso las cosas en su sitio.';

  @override
  String get sampleReflection3 => 'Quiero mañanas lentas. Deciden cómo va el resto.';

  @override
  String get sampleAnswer1 => 'Que hoy hubo tiempo suficiente.';

  @override
  String get sampleAnswer2 => 'Empezar es la mayor parte del trabajo.';

  @override
  String get sampleWin1 => 'Mantuve la racha de paseos y terminé la presentación.';

  @override
  String get sampleWin2 => 'Tres tardes de verdadero enfoque en el portafolio.';

  @override
  String get sampleLesson1 => 'Planear menos cosas los lunes.';

  @override
  String get sampleLesson2 => 'Enfoque por la mañana, reuniones por la tarde.';

  @override
  String get sampleIntention1 => 'Terminar el segundo caso de estudio';

  @override
  String get sampleIntention2 => 'Dos carreras y un paseo largo';

  @override
  String get sampleIntention3 => 'Una tarde sin conexión';
}
