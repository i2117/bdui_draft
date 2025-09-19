import 'package:client/bdui_screen/bloc/bdui_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared/shared.dart' as shared;

/// Логика преобразования protobuff в виджеты Флаттер
Widget fromProto(BuildContext context, shared.Widget proto) {
  if (proto.hasLeaf()) {
    final leaf = proto.leaf;

    if (leaf.hasText()) {
      final text = leaf.text;
      return Text(text.data, style: TextStyle(fontSize: text.fontSize, color: _parseColor(text.color)));
    }

    if (leaf.hasImage()) {
      final image = leaf.image;
      return Image.network(
        image.url,
        width: image.width > 0 ? image.width : null,
        height: image.height > 0 ? image.height : null,
        fit: _parseBoxFit(image.fit),
      );
    }

    if (leaf.hasButton()) {
      final button = leaf.button;
      return ElevatedButton(
        onPressed:
            () => _handleButtonAction(
              Action(actionId: button.onPressed.actionId, payload: button.onPressed.payload),
              context,
            ),
        // style: ElevatedButton.styleFrom(
        //   backgroundColor: _parseColor(button.backgroundColor),
        // ),
        child: fromProto(context, button.child),
      );
    }

    if (leaf.hasIcon()) {
      final icon = leaf.icon;
      return Icon(
        Icons.star, // Заглушка, можно парсить codePoint
        size: icon.size,
        color: _parseColor(icon.color),
      );
    }
  }

  if (proto.hasSingleChild()) {
    final singleChild = proto.singleChild;
    final childWidget = fromProto(context, singleChild.child);

    if (singleChild.hasContainer()) {
      final container = singleChild.container;
      return Container(
        width: container.width > 0 ? container.width : null,
        height: container.height > 0 ? container.height : null,
        decoration: BoxDecoration(border: container.hasBorder() ? _parseBorder(container.border) : null, color: _parseColor(container.color)),
        child: childWidget,
      );
    }

    if (singleChild.hasCenter()) {
      return Center(child: childWidget);
    }

    if (singleChild.hasPadding()) {
      final padding = singleChild.padding;
      return Padding(padding: _parseEdgeInsets(padding.insets), child: childWidget);
    }
  }

  if (proto.hasMultiChild()) {
    final multiChild = proto.multiChild;
    final children = multiChild.children.map((e) => fromProto(context, e)).toList();

    if (multiChild.hasColumn()) {
      final column = multiChild.column;
      return Column(
        children: children,
        mainAxisAlignment: _parseMainAxisAlignment(column.mainAxisAlignment),
        crossAxisAlignment: _parseCrossAxisAlignment(column.crossAxisAlignment),
      );
    }

    if (multiChild.hasRow()) {
      final row = multiChild.row;
      return Row(
        children: children,
        mainAxisAlignment: _parseMainAxisAlignment(row.mainAxisAlignment),
        crossAxisAlignment: _parseCrossAxisAlignment(row.crossAxisAlignment),
      );
    }

    if (multiChild.hasStack()) {
      return Stack(children: children);
    }
  }

  return Text('Unknown widget!', style: TextStyle(color: Colors.red));
}

// === Вспомогательные методы для парсинга ===

Color? _parseColor(String colorString) {
  if (colorString.isEmpty) return null;
  try {
    // Поддержка hex цветов типа #FF0000 или #F00
    if (colorString.startsWith('#')) {
      return Color(int.parse(colorString.substring(1), radix: 16) + 0xFF000000);
    }
    // Поддержка named colors
    switch (colorString.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'grey':
        return Colors.grey;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      default:
        return null;
    }
  } catch (e) {
    return null;
  }
}

BoxFit _parseBoxFit(shared.BoxFit fit) {
  switch (fit) {
    case shared.BoxFit.BOX_FIT_CONTAIN:
      return BoxFit.contain;
    case shared.BoxFit.BOX_FIT_COVER:
      return BoxFit.cover;
    case shared.BoxFit.BOX_FIT_FILL:
      return BoxFit.fill;
    case shared.BoxFit.BOX_FIT_FIT_WIDTH:
      return BoxFit.fitWidth;
    case shared.BoxFit.BOX_FIT_FIT_HEIGHT:
      return BoxFit.fitHeight;
    case shared.BoxFit.BOX_FIT_NONE:
      return BoxFit.none;
    case shared.BoxFit.BOX_FIT_SCALE_DOWN:
      return BoxFit.scaleDown;
    default:
      return BoxFit.contain;
  }
}

EdgeInsets _parseEdgeInsets(shared.EdgeInsets? insets) {
  if (insets == null) return EdgeInsets.zero;
  return EdgeInsets.fromLTRB(insets.left, insets.top, insets.right, insets.bottom);
}

Border _parseBorder(shared.Border border) {
  return Border.all(
    color: _parseColor(border.color) ?? Colors.black,
    width: border.width,
    style: border.style == shared.BorderStyle.BORDER_STYLE_SOLID ? BorderStyle.solid : BorderStyle.none,
  );
}

MainAxisAlignment _parseMainAxisAlignment(shared.MainAxisAlignment alignment) {
  switch (alignment) {
    case shared.MainAxisAlignment.MAIN_AXIS_ALIGNMENT_START:
      return MainAxisAlignment.start;
    case shared.MainAxisAlignment.MAIN_AXIS_ALIGNMENT_END:
      return MainAxisAlignment.end;
    case shared.MainAxisAlignment.MAIN_AXIS_ALIGNMENT_CENTER:
      return MainAxisAlignment.center;
    case shared.MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_BETWEEN:
      return MainAxisAlignment.spaceBetween;
    case shared.MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_AROUND:
      return MainAxisAlignment.spaceAround;
    case shared.MainAxisAlignment.MAIN_AXIS_ALIGNMENT_SPACE_EVENLY:
      return MainAxisAlignment.spaceEvenly;
    default:
      return MainAxisAlignment.start;
  }
}

CrossAxisAlignment _parseCrossAxisAlignment(shared.CrossAxisAlignment alignment) {
  switch (alignment) {
    case shared.CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START:
      return CrossAxisAlignment.start;
    case shared.CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_END:
      return CrossAxisAlignment.end;
    case shared.CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_CENTER:
      return CrossAxisAlignment.center;
    case shared.CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_STRETCH:
      return CrossAxisAlignment.stretch;
    case shared.CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_BASELINE:
      return CrossAxisAlignment.baseline;
    default:
      return CrossAxisAlignment.start;
  }
}

void _handleButtonAction(Action action, BuildContext context) {
  context.read<BduiCubit>().handleAction(action);

  // Обработка действий кнопок
  print('Button pressed with action: ${action.actionId}, ${action.payload}');
  return;
  // Здесь можно добавить навигацию, вызов методов и т.д.
  // switch (action) {
  //   case '/profile':
  //   // Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
  //     break;
  //   case '/settings':
  //   // Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
  //     break;
  //   default:
  //     print('Unknown action: $action');
  // }
}

class Action {
  final String actionId;
  final String? payload;

  const Action({required this.actionId, required this.payload});
}
