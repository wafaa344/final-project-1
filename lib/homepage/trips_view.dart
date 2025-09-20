import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constant.dart';
import '../trip_card/trip_card_view.dart';
import 'trip_controller.dart';

class TripsPage extends StatelessWidget {
  const TripsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TripController controller = Get.find();
    final Map<String, dynamic> arguments = Get.arguments ?? {};
    final String? tripId = arguments['id'];

    if (tripId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.toNamed('/activity', arguments: {'id': tripId});
      });
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.blue),
        title: const Text(
          'choose your trip ',
          style: TextStyle(fontFamily: 'Schuyler', color: Colors.blue),
        ),
        backgroundColor: Colors.white,
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchTrips,
        child: Container(
          decoration: gradientBackground,
          height: MediaQuery.of(context).size.height,
          child: Obx(() {
            if (controller.isLoading.isTrue) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView.builder(
              itemCount: controller.tripsList.length,
              itemBuilder: (BuildContext context, int index) {
                return TripCardView(
                  trips: controller.tripsList[index],
                  onPressed: () {
                    Get.toNamed('/activity',
                        arguments: {'id': controller.tripsList[index].id});
                  },
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
