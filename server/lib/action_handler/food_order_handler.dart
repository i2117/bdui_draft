import 'package:shared/shared.dart';

/// Хэндлер для процесса заказа еды
Future<SWidget> foodOrderHandler(RemoteAction action) async {
  // Имитация задержки сервера
  await Future.delayed(Duration(seconds: 1));

  print('Received action: ${action.actionId}');

  // Обработка различных действий
  switch (action.actionId) {
    case 'initial':
      return _buildInitialScreen();
    case 'select_restaurant':
      return _buildRestaurantSelection();
    case 'select_food':
      return _buildFoodSelection(action.payload);
    case 'add_to_cart':
      return _buildCartScreen(action.payload);
    case 'confirm_order':
      return _buildOrderConfirmation();
    case 'order_status':
      return _buildOrderStatus();
    case 'cancel_order':
      return _buildInitialScreen();
    default:
      return _buildInitialScreen();
  }
}

/// Начальный экран
SWidget _buildInitialScreen() {
  return SColumn(
    children: [
      SText('🍕 Добро пожаловать в FoodApp!', fontSize: 24),
      SContainer(
        child: SText('Выберите действие:', fontSize: 18),
        padding: SEdgeInsets.all(16),
        color: '#F5F5F5',
      ),
      SButton(
        child: SText('Выбрать ресторан', color: '#110000'),
        actions: [SActionRemote('select_restaurant')],
        backgroundColor: '#4CAF50',
      ),
      SButton(
        child: SText('Статус заказа', color: '#110000'),
        actions: [SActionRemote('order_status')],
        backgroundColor: '#2196F3',
      ),
      SImage(
        'https://via.placeholder.com/300x150?text=Food+Delivery',
        height: 150,
      ),
    ],
    mainAxisAlignment: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_CENTER,
  );
}

/// Выбор ресторана
SWidget _buildRestaurantSelection() {
  return SColumn(
    children: [
      SText('🏪 Выберите ресторан', fontSize: 22),
      SContainer(
        child: SColumn(
          children: [
            _buildRestaurantCard('1', 'Пицца Мания', '🍕 Итальянская кухня'),
            _buildRestaurantCard('2', 'Суши Бар', '🍣 Японская кухня'),
            _buildRestaurantCard('3', 'Бургер Кинг', '🍔 Американская кухня'),
          ],
        ),
        padding: SEdgeInsets.all(8),
      ),
      SButton(
        child: SText('← Назад', color: '#110000'),
        actions: [SActionRemote('initial')],
        backgroundColor: '#9E9E9E',
      ),
    ],
  );
}

/// Карточка ресторана
SWidget _buildRestaurantCard(String id, String name, String description) {
  return SContainer(
    child: SColumn(
      children: [
        SText(name, fontSize: 18),
        SText(description, fontSize: 14, color: '#666666'),
        SButton(
          child: SText('Выбрать', color: '#110000'),
          actions: [SActionRemote('select_food', payload: id)],
          backgroundColor: '#FF5722',
        ),
      ],
    ),
    padding: SEdgeInsets.all(12),
    margin: SEdgeInsets.symmetric(vertical: 4),
    color: '#FFFFFF',
    border: SBorder(color: '#E0E0E0'),
  );
}

/// Выбор еды
SWidget _buildFoodSelection(String restaurantId) {
  final restaurantName = _getRestaurantName(restaurantId);

  return SColumn(
    children: [
      SText('🍽️ $restaurantName - Меню', fontSize: 22),
      SContainer(
        child: SColumn(
          children: _getMenuItems(restaurantId),
        ),
        padding: SEdgeInsets.all(8),
      ),
      SRow(
        children: [
          SButton(
            child: SText('← Назад', color: '#110000'),
            actions: [SActionRemote('select_restaurant')],
            backgroundColor: '#9E9E9E',
          ),
          SButton(
            child: SText('Корзина', color: '#110000'),
            actions: [SActionRemote('add_to_cart')],
            backgroundColor: '#FF9800',
          ),
        ],
        mainAxisAlignment: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN,
      ),
    ],
  );
}

/// Элементы меню
List<SWidget> _getMenuItems(String restaurantId) {
  final items = {
    '1': [
      {'id': '101', 'name': 'Пепперони', 'price': '450₽'},
      {'id': '102', 'name': 'Маргарита', 'price': '380₽'},
      {'id': '103', 'name': '4 Сыра', 'price': '520₽'},
    ],
    '2': [
      {'id': '201', 'name': 'Филадельфия', 'price': '320₽'},
      {'id': '202', 'name': 'Калифорния', 'price': '280₽'},
      {'id': '203', 'name': 'Темпура', 'price': '350₽'},
    ],
    '3': [
      {'id': '301', 'name': 'Чизбургер', 'price': '190₽'},
      {'id': '302', 'name': 'Воппер', 'price': '250₽'},
      {'id': '303', 'name': 'Картофель фри', 'price': '120₽'},
    ],
  };

  return items[restaurantId]?.map((item) => _buildFoodItem(item)).toList() ??
      [];
}

/// Карточка блюда
SWidget _buildFoodItem(Map<String, String> item) {
  return SContainer(
    child: SRow(
      children: [
        SColumn(
          children: [
            SText(item['name'] ?? '', fontSize: 16),
            SText(item['price'] ?? '', fontSize: 14, color: '#E91E63'),
          ],
          crossAxisAlignment: CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
        ),
        SButton(
          child: SText('+ Добавить', color: '#110000'),
          actions: [
            SActionRemote('add_to_cart', payload: item['id'] as String)
          ],
          backgroundColor: '#4CAF50',
        ),
      ],
      mainAxisAlignment: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN,
    ),
    padding: SEdgeInsets.all(12),
    margin: SEdgeInsets.symmetric(vertical: 4),
    color: '#FAFAFA',
    border: SBorder(color: '#EEEEEE'),
  );
}

/// Экран корзины
SWidget _buildCartScreen(String foodId) {
  return SColumn(
    children: [
      SText('🛒 Ваша корзина', fontSize: 22),
      SContainer(
        child: SColumn(
          children: [
            SText('Пепперони - 450₽', fontSize: 16),
            SText('Кола - 120₽', fontSize: 16),
            SContainer(
              child: SText('Итого: 570₽', fontSize: 18, color: '#FF5722'),
              padding: SEdgeInsets.all(8),
              color: '#FFF3E0',
            ),
          ],
        ),
        padding: SEdgeInsets.all(16),
      ),
      SRow(
        children: [
          SButton(
            child: SText('← Меню', color: '#110000'),
            actions: [SActionRemote('select_food', payload: '')],
            backgroundColor: '#9E9E9E',
          ),
          SButton(
            child: SText('✅ Заказать', color: '#110000'),
            actions: [SActionRemote('confirm_order')],
            backgroundColor: '#4CAF50',
          ),
        ],
        mainAxisAlignment: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN,
      ),
    ],
  );
}

/// Подтверждение заказа
SWidget _buildOrderConfirmation() {
  return SColumn(
    children: [
      SIcon('✅', size: 64, color: '#4CAF50'),
      SText('Заказ оформлен!', fontSize: 24),
      SText('Ожидайте доставку в течение 45 минут',
          fontSize: 16, color: '#666666'),
      SContainer(
        child: SText('Номер заказа: #${DateTime.now().millisecondsSinceEpoch}',
            fontSize: 14),
        padding: SEdgeInsets.all(12),
        color: '#E8F5E8',
      ),
      SButton(
        child: SText('Отслеживать заказ', color: '#110000'),
        actions: [SActionRemote('order_status')],
        backgroundColor: '#2196F3',
      ),
    ],
    mainAxisAlignment: MainAxisAlignment.MAIN_AXIS_ALIGNMENT_CENTER,
  );
}

/// Статус заказа
SWidget _buildOrderStatus() {
  return SColumn(
    children: [
      SText('📦 Статус заказа', fontSize: 22),
      SContainer(
        child: SColumn(
          children: [
            SRow(
              children: [
                SIcon('✅', color: '#4CAF50'),
                SText('Заказ принят', fontSize: 16),
              ],
            ),
            SRow(
              children: [
                SIcon('👨‍🍳', color: '#4CAF50'),
                SText('Готовится', fontSize: 16),
              ],
            ),
            SRow(
              children: [
                SIcon('🚗', color: '#FF9800'),
                SText('В пути', fontSize: 16),
              ],
            ),
            SRow(
              children: [
                SIcon('⏱️', color: '#9E9E9E'),
                SText('Доставка: 15-20 мин', fontSize: 16),
              ],
            ),
          ],
        ),
        padding: SEdgeInsets.all(16),
      ),
      SButton(
        child: SText('Сделать новый заказ', color: '#110000'),
        actions: [SActionRemote('initial')],
        backgroundColor: '#FF5722',
      ),
    ],
  );
}

/// Вспомогательные методы
String _getRestaurantName(String id) {
  switch (id) {
    case '1':
      return 'Пицца Мания';
    case '2':
      return 'Суши Бар';
    case '3':
      return 'Бургер Кинг';
    default:
      return 'Ресторан';
  }
}


