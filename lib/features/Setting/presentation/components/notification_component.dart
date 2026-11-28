import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/core/utils/common/app_color.dart';
import 'package:shop_app/features/Setting/presentation/controller/setting_cubit.dart';

class NotificationComponent extends StatelessWidget {
  const NotificationComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingCubit, SettingState>(
      builder: (context, state)
      {
        var cubit = SettingCubit.get(context);
        if (state is GetNotificationsLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }
        if (cubit.notifications.isEmpty) {
          return Center(
            child: Text(
              state is GetNotificationsErrorState ? state.error : 'No notifications yet',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          );
        }
        return ListView.separated(
          physics: BouncingScrollPhysics(),
          itemCount: cubit.notifications.length,
          itemBuilder: (context, index) =>Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                [
                  Container(
                    width: MediaQuery.of(context).size.width*.9,
                    height: 50,
                    child: Text(
                      cubit.notifications[index].title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:Theme.of(context).textTheme.displayLarge,
                    ),
                  ),
                  SizedBox(height: 10,),
                  Container(
                    width: MediaQuery.of(context).size.width*.9,
                    height: 70,
                    child: Text(
                      cubit.notifications[index].message,
                      maxLines: 5,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
          separatorBuilder: (BuildContext context, int index) => Divider(thickness: 2,color: AppColors.primaryColor,), );
      },
    );
  }
}