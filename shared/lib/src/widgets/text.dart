import 'package:shared/src/protos/ui.pb.dart';
import 'package:shared/src/widgets/widget.dart';

class SText extends SWidget {
  final String data;
  final double? fontSize;
  final String? color;

  SText(this.data, {this.fontSize, this.color});

  @override
  Widget toProto() {
    return Widget(leaf: LeafWidget(text: Text(data: data, fontSize: fontSize ?? 14, color: color ?? '#000000')));
  }
}

class SImage extends SWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit? fit;

  SImage(this.url, {this.width, this.height, this.fit});

  @override
  Widget toProto() {
    return Widget(
      leaf: LeafWidget(
        image: Image(
          url: url,
          width: width ?? 0,
          height: height ?? 0,
          fit: fit ?? BoxFit.BOX_FIT_CONTAIN,
        ),
      ),
    );
  }
}

class SButton extends SWidget {
  final SWidget child;
  /// type + payload
  final SAction onPressed;
  final String? backgroundColor;

  SButton({required this.child, required this.onPressed, this.backgroundColor});

  @override
  Widget toProto() {
    return Widget(
      leaf: LeafWidget(
        button: Button(
          child: child.toProto(),
          onPressed: onPressed.toProto(),
        ),
      ),
    );
  }
}

class SIcon extends SWidget {
  final String codePoint;
  final double? size;
  final String? color;

  SIcon(this.codePoint, {this.size, this.color});

  @override
  Widget toProto() {
    return Widget(
      leaf: LeafWidget(
        icon: Icon(
          codePoint: codePoint,
          size: size ?? 24,
          color: color ?? '#000000',
        ),
      ),
    );
  }
}

class SContainer extends SWidget {
  final SWidget? child;
  final double? width;
  final double? height;
  final String? color;
  final SEdgeInsets? padding;
  final SEdgeInsets? margin;
  final SBorder? border;

  SContainer({this.child, this.width, this.height, this.color, this.padding, this.margin, this.border});

  @override
  Widget toProto() {
    return Widget(
      singleChild: SingleChildWidget(
        container: Container(
          width: width ?? 0,
          height: height ?? 0,
          color: color ?? '',
          border: border?.toProto(),
        ),
        child: child?.toProto() ?? Widget(),
      ),
    );
  }
}

class SCenter extends SWidget {
  final SWidget child;

  SCenter({required this.child});

  @override
  Widget toProto() {
    return Widget(
      singleChild: SingleChildWidget(
        center: Center(),
        child: child.toProto(),
      ),
    );
  }
}

class SPadding extends SWidget {
  final SWidget child;
  final EdgeInsets padding;

  SPadding({required this.child, required this.padding});

  @override
  Widget toProto() {
    return Widget(
      singleChild: SingleChildWidget(
        padding: Padding(
          insets: padding,
        ),
        child: child.toProto(),
      ),
    );
  }
}

class SColumn extends SWidget {
  final List<SWidget> children;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;

  SColumn({required this.children, this.mainAxisAlignment, this.crossAxisAlignment});

  @override
  Widget toProto() {
    return Widget(
      multiChild: MultiChildWidget(
        column: Column(
          mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.MAIN_AXIS_ALIGNMENT_START,
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
        ),
        children: children.map((child) => child.toProto()).toList(),
      ),
    );
  }
}

class SRow extends SWidget {
  final List<SWidget> children;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;

  SRow({required this.children, this.mainAxisAlignment, this.crossAxisAlignment});

  @override
  Widget toProto() {
    return Widget(
      multiChild: MultiChildWidget(
        row: Row(
          mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.MAIN_AXIS_ALIGNMENT_START,
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.CROSS_AXIS_ALIGNMENT_START,
        ),
        children: children.map((child) => child.toProto()).toList(),
      ),
    );
  }
}

class SStack extends SWidget {
  final List<SWidget> children;
  final StackAlignment? alignment;

  SStack({required this.children, this.alignment});

  @override
  Widget toProto() {
    return Widget(
      multiChild: MultiChildWidget(
        stack: Stack(
          alignment: alignment ?? StackAlignment.STACK_ALIGNMENT_TOP_LEFT,
        ),
        children: children.map((child) => child.toProto()).toList(),
      ),
    );
  }
}

class SEdgeInsets {
  final double left;
  final double top;
  final double right;
  final double bottom;

  SEdgeInsets.all(double value)
      : left = value,
        top = value,
        right = value,
        bottom = value;

  SEdgeInsets.symmetric({double vertical = 0, double horizontal = 0})
      : left = horizontal,
        top = vertical,
        right = horizontal,
        bottom = vertical;

  SEdgeInsets.only({this.left = 0, this.top = 0, this.right = 0, this.bottom = 0});

  EdgeInsets toProto() {
    return EdgeInsets(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
    );
  }
}

class SBorder {
  final String color;
  final double width;
  final BorderStyle style;

  SBorder({this.color = '#000000', this.width = 1.0, this.style = BorderStyle.BORDER_STYLE_SOLID});

  Border toProto() {
    return Border(
      color: color,
      width: width,
      style: style,
    );
  }
}

class SAction {
  final String actionId;
  final String payload;

  SAction(this.actionId, {this.payload = ''});

  Action toProto() {
    return Action(
      actionId: actionId,
      payload: payload,
    );
  }

  // // Дополнительные конструкторы для удобства
  // SAction.initial() : this('initial');
  //
  // SAction.selectRestaurant() : this('select_restaurant');
  //
  // SAction.selectFood(String restaurantId) : this('select_food', payload: restaurantId);
  //
  // SAction.addToCart(String foodId) : this('add_to_cart', payload: foodId);
  //
  // SAction.confirmOrder() : this('confirm_order');
  //
  // SAction.orderStatus() : this('order_status');
  //
  // SAction.cancelOrder() : this('cancel_order');
  //
  // // Метод для создания из protobuf
  // static SAction fromProto(Action proto) {
  //   return SAction(proto.actionId, payload: proto.payload);
  // }
  //
  // @override
  // String toString() {
  //   return 'SAction(actionId: $actionId, payload: $payload)';
  // }
  //
  // // Методы для проверки типа действия
  // bool get isInitial => actionId == 'initial';
  // bool get isSelectRestaurant => actionId == 'select_restaurant';
  // bool get isSelectFood => actionId == 'select_food';
  // bool get isAddToCart => actionId == 'add_to_cart';
  // bool get isConfirmOrder => actionId == 'confirm_order';
  // bool get isOrderStatus => actionId == 'order_status';
  // bool get isCancelOrder => actionId == 'cancel_order';
}

