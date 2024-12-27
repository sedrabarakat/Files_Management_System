import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_state.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/locator/locator.dart';
import '../widget/reports_get_options.dart';
import '../widget/reports_list.dart';

class ReportsListScreen extends StatelessWidget {
  const ReportsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => ReportsBloc(getIt()),
        child: BlocConsumer<ReportsBloc, ReportsStates>(
          listener: (context, state) {},
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.symmetric(
                  vertical: DimensionsHelper.heightPercentage(context, 3),
                  horizontal: DimensionsHelper.widthPercentage(context, 5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  reportLabelText(context: context),
                  Text("Select File By its Group then Select Start-End date",style: StyleManager.mediumPoppinsStyle(context: context,
                  color: ColorsManager.gray),),
                  reportsOptions(context: context),
                  if(ReportsBloc.get(context).reportsList.isNotEmpty)
                  Expanded(child: reportsList(context: context)),
                  if(ReportsBloc.get(context).reportsList.isEmpty && state is SuccessGetFileReportsState)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal:  DimensionsHelper.widthPercentage(context, 30),
                        vertical: DimensionsHelper.heightPercentage(context, 25)
            ),
                      child: Text("There\'s No Reports ",style: StyleManager.mediumPoppinsStyle(context: context,color: ColorsManager.gray),),
                    )
                ],
              ),
            );
          },
        ));
  }
}
