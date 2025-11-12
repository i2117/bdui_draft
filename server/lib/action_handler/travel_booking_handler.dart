import 'package:shared/shared.dart';

const _selectedDestinationVar =
    VarString(id: 'travel.selected_destination', initialValue: '');
const _selectedDateVar =
    VarString(id: 'travel.selected_date', initialValue: '');
const _stageVar = VarString(id: 'travel.stage', initialValue: 'Старт');

const _emptyValue = ValueString(id: 'travel.value.empty', initialValue: '');

const List<ValueString> _destinationValues = [
  ValueString(
    id: 'travel.destination.paris',
    initialValue: 'Париж',
  ),
  ValueString(
    id: 'travel.destination.tokyo',
    initialValue: 'Токио',
  ),
  ValueString(
    id: 'travel.destination.rome',
    initialValue: 'Рим',
  ),
];

const List<ValueString> _dateValues = [
  ValueString(
    id: 'travel.date.weekend',
    initialValue: 'Ближайшие выходные',
  ),
  ValueString(
    id: 'travel.date.next_week',
    initialValue: 'Следующая неделя',
  ),
  ValueString(
    id: 'travel.date.flexible',
    initialValue: 'Гибкие даты',
  ),
];

const _stageInitialValue =
    ValueString(id: 'travel.stage.initial', initialValue: 'Старт');
const _stageDestinationPickedValue = ValueString(
  id: 'travel.stage.destination_picked',
  initialValue: 'Направление выбрано',
);
const _stageAwaitingDateValue = ValueString(
  id: 'travel.stage.awaiting_date',
  initialValue: 'Выберите дату поездки',
);
const _stageReadyToConfirmValue = ValueString(
  id: 'travel.stage.ready_to_confirm',
  initialValue: 'Готово к бронированию',
);
const _stageSubmittingValue = ValueString(
  id: 'travel.stage.submitting',
  initialValue: 'Отправляем бронирование',
);

const Map<String, String> _destinationLabels = {
  'travel.destination.paris': 'Париж',
  'travel.destination.tokyo': 'Токио',
  'travel.destination.rome': 'Рим',
};

const Map<String, String> _dateLabels = {
  'travel.date.weekend': 'Ближайшие выходные',
  'travel.date.next_week': 'Следующая неделя',
  'travel.date.flexible': 'Гибкие даты',
};

Future<SWidget> travelBookingHandler(RemoteAction action) async {
  await Future.delayed(const Duration(milliseconds: 400));

  switch (action.actionId) {
    case 'initial':
      return _buildTravelPlanner();
    case 'confirm_trip':
      return _buildConfirmationScreen(action.payload);
    case 'reset_booking':
      return _buildTravelPlanner();
    default:
      return _buildTravelPlanner();
  }
}

SWidget _buildTravelPlanner() {
  return _StatefulScope(
    values: [
      _selectedDestinationVar,
      _selectedDateVar,
      _stageVar,
      _emptyValue,
      _stageInitialValue,
      _stageDestinationPickedValue,
      _stageAwaitingDateValue,
      _stageReadyToConfirmValue,
      _stageSubmittingValue,
      ..._destinationValues,
      ..._dateValues,
    ],
    child: SColumn(
      children: [
        SText('✈️ Планирование путешествия', fontSize: 24),
        SContainer(
          child: SText(
            'Этот сценарий демонстрирует локальное состояние: '
            'кнопки меняют Vars, а затем RemoteAction использует выбранные значения.',
            fontSize: 14,
            color: '#555555',
          ),
          padding: SEdgeInsets.all(12),
          color: '#F3F6FB',
        ),
        _buildStageHint(),
        _buildDestinationSection(),
        _buildDateSection(),
        _buildPlannerActions(),
      ],
      crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
    ),
  );
}

SWidget _buildStageHint() {
  return SContainer(
    child: SText(
      'Текущий шаг хранится в Var travel.stage — он мгновенно меняется локально.',
      fontSize: 16,
    ),
    padding: SEdgeInsets.symmetric(vertical: 8, horizontal: 12),
    margin: SEdgeInsets.only(top: 12),
    color: '#FFFFFF',
    border: SBorder(color: '#E0E6ED'),
  );
}

SWidget _buildDestinationSection() {
  return SContainer(
    child: SColumn(
      children: [
        SText('Шаг 1. Выберите направление {${_selectedDestinationVar.id}}', fontSize: 18),
        ..._destinationValues.map(_buildDestinationCard),
      ],
      crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
    ),
    padding: SEdgeInsets.all(12),
    margin: SEdgeInsets.only(top: 16),
    border: SBorder(color: '#E0E6ED'),
  );
}

SWidget _buildDestinationCard(ValueString destination) {
  final description = _destinationDescription(destination.id);

  return SContainer(
    child: SColumn(
      children: [
        SText(destination.initialValue, fontSize: 16),
        SText(description, fontSize: 13, color: '#666666'),
        SButton(
          child: SText('Выбрать направление', color: '#110000'),
          actions: [
            SActionSetVar(_selectedDestinationVar, destination),
            SActionSetVar(_stageVar, _stageAwaitingDateValue),
          ],
          backgroundColor: '#D1E8FF',
        ),
      ],
      crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
    ),
    padding: SEdgeInsets.all(12),
    margin: SEdgeInsets.only(top: 12),
    color: '#FFFFFF',
    border: SBorder(color: '#DDE7F3'),
  );
}

SWidget _buildDateSection() {
  return SContainer(
    child: SColumn(
      children: [
        SText('Шаг 2. Выберите даты {${_selectedDateVar.id}}', fontSize: 18),
        ..._dateValues.map(_buildDateCard),
      ],
      crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
    ),
    padding: SEdgeInsets.all(12),
    margin: SEdgeInsets.only(top: 16),
    border: SBorder(color: '#E0E6ED'),
  );
}

SWidget _buildDateCard(ValueString date) {
  final note = _dateNote(date.id);

  return SContainer(
    child: SColumn(
      children: [
        SText(date.initialValue, fontSize: 16),
        SText(note, fontSize: 13, color: '#666666'),
        SButton(
          child: SText('Установить даты', color: '#110000'),
          actions: [
            SActionSetVar(_selectedDateVar, date),
            SActionSetVar(_stageVar, _stageReadyToConfirmValue),
          ],
          backgroundColor: '#DDF5E3',
        ),
      ],
      crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
    ),
    padding: SEdgeInsets.all(12),
    margin: SEdgeInsets.only(top: 12),
    color: '#FFFFFF',
    border: SBorder(color: '#D7F0DA'),
  );
}

SWidget _buildPlannerActions() {
  return SRow(
    children: [
      SButton(
        child: SText('Сбросить выбор', color: '#110000'),
        actions: [
          SActionSetVar(_selectedDestinationVar, _emptyValue),
          SActionSetVar(_selectedDateVar, _emptyValue),
          SActionSetVar(_stageVar, _stageInitialValue),
        ],
        backgroundColor: '#FFE8E8',
      ),
      SButton(
        child: SText('Забронировать', color: '#110000'),
        actions: [
          SActionSetVar(_stageVar, _stageSubmittingValue),
          SActionRemote(
            'confirm_trip',
            payload:
                'destination_var=${_selectedDestinationVar.id};date_var=${_selectedDateVar.id}',
          ),
        ],
        backgroundColor: '#4CAF50',
      ),
    ],
    mainAxisAlignment: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN,
  );
}

SWidget _buildConfirmationScreen(String payload) {
  final data = _parsePayload(payload);
  final destinationRaw = data['destination'] ?? data['destination_var'] ?? '';
  final dateRaw = data['date'] ?? data['date_var'] ?? '';

  final destination = _destinationLabels[destinationRaw] ?? destinationRaw;
  final dates = _dateLabels[dateRaw] ?? dateRaw;

  return SColumn(
    children: [
      SText('🎉 Поездка почти готова!', fontSize: 24),
      SContainer(
        child: SColumn(
          children: [
            SText('Направление: $destination', fontSize: 18),
            SText('Даты: $dates', fontSize: 18),
            SText(
              'После локальных SetVar кнопка «Забронировать» отправила RemoteAction '
              'со ссылкой на выбранные Vars.',
              fontSize: 14,
              color: '#555555',
            ),
          ],
          crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
        ),
        padding: SEdgeInsets.all(16),
        margin: SEdgeInsets.symmetric(vertical: 16),
        color: '#F5FFF3',
        border: SBorder(color: '#C8E6C9'),
      ),
      SButton(
        child: SText('Изменить детали', color: '#110000'),
        actions: [SActionRemote('initial')],
        backgroundColor: '#FFC107',
      ),
      SButton(
        child: SText('Создать новый маршрут', color: '#110000'),
        actions: [SActionRemote('reset_booking')],
        backgroundColor: '#2196F3',
      ),
    ],
    crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
  );
}

Map<String, String> _parsePayload(String payload) {
  if (payload.isEmpty) return const {};

  final entries = payload.split(';');
  final result = <String, String>{};

  for (final entry in entries) {
    final separatorIndex = entry.indexOf('=');
    if (separatorIndex <= 0) continue;
    final key = entry.substring(0, separatorIndex);
    final value = entry.substring(separatorIndex + 1);
    if (key.isEmpty || value.isEmpty) continue;
    result[key] = value;
  }

  return result;
}

String _destinationDescription(String id) {
  switch (id) {
    case 'travel.destination.paris':
      return 'Романтика, музеи и прогулки по набережной Сены';
    case 'travel.destination.tokyo':
      return 'Высокие технологии, культура и кухня';
    case 'travel.destination.rome':
      return 'История, искусство и лучшие джелато';
    default:
      return '';
  }
}

class _StatefulScope extends SWidget {
  final List<Value<dynamic>> values;
  final SWidget child;

  _StatefulScope({required this.values, required this.child});

  @override
  Widget toProto() {
    final widget = child.toProto();
    widget.values.addAll(values.map((value) => value.toProto()));
    return widget;
  }
}

String _dateNote(String id) {
  switch (id) {
    case 'travel.date.weekend':
      return 'Вылет в пятницу вечером, возвращение в воскресенье';
    case 'travel.date.next_week':
      return 'Гибкий выбор в течение следующей недели';
    case 'travel.date.flexible':
      return 'Мы подбираем даты автоматически под бюджет';
    default:
      return '';
  }
}
