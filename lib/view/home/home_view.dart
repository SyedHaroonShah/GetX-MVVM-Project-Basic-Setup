import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:getxmvvm/view_models/controllers/logout/logout_view_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final LogoutViewModel logoutViewModel = Get.put(LogoutViewModel());
  final user = Supabase.instance.client.auth.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome ${user?.userMetadata?["full_name"]?? "N/A"}"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              logoutViewModel.logOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("User ID : ${user?.id}",textAlign: TextAlign.center,),
          Text("Email Address ID : ${user?.email}",textAlign: TextAlign.center,),
          Text("Full Name : ${user?.userMetadata?["full_name"]?? "N/A"}"),
        ],
      )),
    );
  }
}
