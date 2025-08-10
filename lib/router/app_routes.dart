

import 'package:go_router/go_router.dart';
import 'package:sisolaki/models/action_status.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/pages/app_page.dart';
import 'package:sisolaki/pages/beranda/eom_page.dart';
import 'package:sisolaki/pages/beranda/eom_vote_page.dart';
import 'package:sisolaki/pages/home_page.dart';
import 'package:sisolaki/pages/login_page.dart';

var appRoute = GoRouter(
    initialLocation: "/",
    routes: [
      GoRoute(
          path: "/login",
          name: "login_page",
          builder: (ctx,state) {
            return LoginPage();
          }
      ),
      GoRoute(
          path: "/",
          name: "app_page",
          builder: (ctx,state) {
            return AppPage();
          }
      ),
      GoRoute(
          path: "/home",
          name: "home",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            return HomePage(authUser,pegawai);
          }
      ),
      GoRoute(
          path: "/eom_penilaian",
          name: "eom_penilaian",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            EomPenilaian penilaian = extraData["penilaian"] as EomPenilaian;
            return EomPage(authUser,pegawai,penilaian);
          }
      ),
      GoRoute(
          path: "/eom_vote",
          name: "eom_vote",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            EomPenilaian penilaian = extraData["penilaian"] as EomPenilaian;
            EomVoteDetails vote = extraData["vote"] as EomVoteDetails;
            return EomVotePage(authUser,pegawai,penilaian,vote);
          }
      )
    ]
);