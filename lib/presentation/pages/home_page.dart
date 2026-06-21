import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get_storage/get_storage.dart';
import 'package:integrate_restapi_jun26/assets/style/color_pallete.dart';
import 'package:integrate_restapi_jun26/assets/style/font_style.dart';
import 'package:integrate_restapi_jun26/assets/utils/component.dart';
import 'package:integrate_restapi_jun26/presentation/controllers/home_controller.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (context) => HomeController(),
      child: Scaffold(
        floatingActionButton: Consumer<HomeController>(
          builder: (context, state, _) {
            return FloatingActionButton(
              onPressed: () => state.actionMoveForm(context),
              backgroundColor: primaryColor,
              child: Icon(Icons.add),
            );
          }
        ),
        body: Consumer<HomeController>(
          builder: (context, state, _) {
            return FutureBuilder(
              future: state.fetchAllUser(context),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: SizedBox(
                      width: 200.0,
                      height: 100.0,
                      child: Shimmer.fromColors(
                        baseColor: Colors.red,
                        highlightColor: Colors.yellow,
                        child: Text(
                          'Shimmer',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 40.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }
                if (snapshot.connectionState == ConnectionState.done) {
                  if (snapshot.hasData) {
                    if (snapshot.data!.isNotEmpty) {
                      var listData = snapshot.data!;
                      return ListView.builder(
                        itemCount: listData.length,
                        itemBuilder: (context, index) {
                          var item = listData[index];
                          return Container(
                            margin: EdgeInsets.symmetric(
                              vertical: 10 * context.scaleWidth,
                              horizontal: 5 * context.scaleWidth,
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: 15 * context.scaleWidth,
                              horizontal: 5 * context.scaleWidth,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: primaryColor),
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.email!),
                                Text(item.name!),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {},
                                      child: Icon(
                                        Icons.edit,
                                        color: Colors.green,
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () =>
                                          state.actionDelete(item.id!),
                                      child: Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    } else {
                      return Center(
                        child: Text(
                          'No Data',
                          style: fontLarge.copyWith(color: Colors.red),
                        ),
                      );
                    }
                  } else {
                    return Center(
                      child: Text(
                        'No Data',
                        style: fontLarge.copyWith(color: Colors.red),
                      ),
                    );
                  }
                } else {
                  return SizedBox();
                }
              },
            );
          },
        ),
      ),
    );
  }
}
