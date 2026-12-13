import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firestore_services.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/widgets/app_text_form_field.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:evently_app_c21/modules/layout/widgets/event_card_item.dart';
import 'package:flutter/material.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        spacing: 16,
        children: [
          AppTextFormField(
            hintText: "Search for event",
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Assets.icons.searchIcn.svg(),
            ),
          ),
          StreamBuilder<QuerySnapshot<EventDataModel>>(
            stream: FirestoreServices.getStreamFavoriteDataFromFirestore(),

            builder: (context, snapshot) {
              /// 1- error
              /// 2- wait
              /// 3- success

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              }

              List<EventDataModel> events = snapshot.data!.docs.map((data) {
                return data.data();
              }).toList();

              if (events.isEmpty) {
                return Center(child: Text("No Events Yet"));
              }
              return Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return EventCardItem(eventDataModel: events[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 16);
                  },
                  itemCount: events.length,
                ),
              );
            },
          ),
          // Expanded(
          //   child: ListView.separated(
          //     itemBuilder: (context, index) {
          //       return EventCardItem();
          //     },
          //     separatorBuilder: (context, index) {
          //       return SizedBox(height: 16);
          //     },
          //     itemCount: 4,
          //   ),
          // ),
        ],
      ).setHorizontalPadding(context, 16, enableMediaQuery: false),
    );
  }
}
