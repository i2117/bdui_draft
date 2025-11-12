import 'package:client/bdui_screen/bloc/bdui_bloc.dart';
import 'package:client/widgets/widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shared/shared.dart' as shared;

class BduiScreen extends StatelessWidget {
  const BduiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BduiCubit>(
      create: (context) => BduiCubit(BduiState(widget: null, isLoading: true, vars: {})),
      child: BlocBuilder<BduiCubit, BduiState>(
        builder: (context, state) {
          final widget = state.widget;
          return Scaffold(
            appBar: AppBar(title: Text('BDUI SCREEN')),
            body:
                widget == null || state.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : fromProto(context, widget, state.vars),
          );
        },
      ),
    );
  }
}
