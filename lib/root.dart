
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/global/theme/theme_cubit.dart';
import 'package:movies_app/movies/presentation/views/movies_view.dart';
import 'package:movies_app/tvs/presentation/views/views/tvs_view.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {

 late PageController controller;
 late  List<Widget> screens;
  int currentScreen = 0;
 @override
  void initState() {
    controller =PageController(initialPage: currentScreen);
    screens = [
      MoviesView(),
      TvsView()
    ];
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        // appBar: AppBar(
        //  toolbarHeight: 30,
        // actions: [
          
        // ],
     // ),
        body: Stack(
          children:[ 

            PageView(
            controller:controller ,
            children : screens,
            physics: NeverScrollableScrollPhysics(),
          ),
                      Positioned(
              bottom: 740,
             
              child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                return IconButton(
                  icon: Icon(
                    themeMode == ThemeMode.dark
                        ? Icons.light_mode
                        : Icons.dark_mode,
                  ),
                  onPressed: () {
                    context.read<ThemeCubit>().toggleTheme();
                  },
                );
              },
                        ),
            ),
          ]
        ),
      
        bottomNavigationBar: ClipRRect(
  borderRadius: BorderRadius.only(
    topLeft: Radius.circular(20),
    topRight: Radius.circular(20),
  ),
  child: BackdropFilter(
    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 60), 
    child: Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1), 
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: BottomNavigationBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(0, 16, 22, 48),
        type: BottomNavigationBarType.fixed,
       // selectedItemColor: Colors.white,
        //unselectedItemColor: Colors.grey,
        currentIndex: currentScreen,
        onTap: (index) {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'MOVIES'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.tv), label: 'TV SHOWS'),
        ],
      ),
    ),
  ),
),
      ),
    );
  }
}