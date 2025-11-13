import "package:desalokale/Page/Home/home.dart";
import "package:desalokale/Page/Onboarding/onboarding.dart";
import "package:desalokale/Page/Onboarding/onboarding2.dart";
import "package:desalokale/Page/Splash/splash.dart";
import "package:desalokale/Page/Verifikasi/page/Verifikasi.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

List<GetPage> routes = [
  GetPage(name: "/splash", page: ()=> const Splash()),
  GetPage(name: "/onboarding", page: ()=> const Onboarding()),
  GetPage(name: "/onboarding2", page: ()=> const Onboarding2()),
  GetPage(name: "/verifikasi", page: ()=> const Verifikasi()),
  GetPage(name: "/home", page: ()=> const Home()),
];