

import 'package:go_router/go_router.dart';
import 'package:sisolaki/models/action_status.dart';
import 'package:sisolaki/models/auth/user.dart';
import 'package:sisolaki/models/eom/eom_penilaian.dart';
import 'package:sisolaki/models/eom/eom_vote.dart';
import 'package:sisolaki/models/eom/penilaian360/eom_penilaian360.dart';
import 'package:sisolaki/models/pegawai/pegawai.dart';
import 'package:sisolaki/models/pegawai/tim.dart';
import 'package:sisolaki/pages/app_page.dart';
import 'package:sisolaki/pages/beranda/admin/admin_page.dart';
import 'package:sisolaki/pages/beranda/admin/eom/add_candidate.dart';
import 'package:sisolaki/pages/beranda/admin/eom/add_penilaian.dart';
import 'package:sisolaki/pages/beranda/admin/pegawai/pegawai_detail_page.dart';
import 'package:sisolaki/pages/beranda/admin/tim/add_tim.dart';
import 'package:sisolaki/pages/beranda/admin/tim/tim_detail_page.dart';
import 'package:sisolaki/pages/beranda/admin/user/add_user.dart';
import 'package:sisolaki/pages/beranda/admin/user/user_detail_page.dart';
import 'package:sisolaki/pages/beranda/eom_page.dart';
import 'package:sisolaki/pages/beranda/eom_vote_page.dart';
import 'package:sisolaki/pages/beranda/penilaian360/eom_penilaian360_page.dart';
import 'package:sisolaki/pages/beranda/penilaian360/questions_answer_page.dart';
import 'package:sisolaki/pages/beranda/profile/change_password_page.dart';
import 'package:sisolaki/pages/cc/penilaian/listpenilaiancc_page.dart';
import 'package:sisolaki/pages/cc/penilaian/questions_answer_page.dart';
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
      ),
      GoRoute(
        path: "/eom_penilaian360",
        name: "eom_penilaian360",
        builder: (ctx,state) {
              Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
              User authUser = extraData["user"] as User;
              Pegawai pegawai = extraData["pegawai"] as Pegawai;
              EomPenilaian penilaian = extraData["penilaian"] as EomPenilaian;
              List<EomPenilaian360Details> penilaian360 = extraData["penilaian360"] as List<EomPenilaian360Details>;
              return EomPenilaian360Page(authUser,pegawai,penilaian,penilaian360);
        }
      ),
      GoRoute(
          path: "/eom_penilaian360/item",
          name: "eom_penilaian360/item",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            EomPenilaian penilaian = extraData["penilaian"] as EomPenilaian;
            EomPenilaian360Details penilaian360 = extraData["penilaian360"] as EomPenilaian360Details;
            return QuestionsAnswerPage(authUser,pegawai,penilaian,penilaian360);
          }
      ),
      GoRoute(
          path: "/penilaiancc",
          name: "penilaiancc",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            Map<String,dynamic> penilaian = extraData["penilaian"] as Map<String,dynamic>;
            return ListPenilaianCcPage(authUser,pegawai,penilaian);
          }
      ),
      GoRoute(
          path: "/penilaiancc/item",
          name: "penilaiancc_item",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            dynamic kuesioner = extraData["kuesioner"] as dynamic;
            return QuestionsAnswerCcPage(authUser,pegawai,kuesioner);
          }
      ),
      GoRoute(
          path: "/admin_page",
          name: "admin_page",
          builder: (ctx,state) {
            Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
            User authUser = extraData["user"] as User;
            Pegawai pegawai = extraData["pegawai"] as Pegawai;
            return AdminPage(authUser,pegawai);
          },
          routes: [
            GoRoute(
                path: "add_penilaian",
                name: "add_penilaian",
                builder: (ctx,state) {
                  Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                  User authUser = extraData["user"] as User;
                  Pegawai pegawai = extraData["pegawai"] as Pegawai;
                  return AddPenilaian(authUser,pegawai);
                },
            ),
            GoRoute(
              path: "add_candidate",
              name: "add_candidate",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                EomPenilaian penilaian = extraData["penilaian"] as EomPenilaian;
                return AddCandidate(authUser, pegawai, penilaian);
              },
            ),
            GoRoute(
              path: "add_user",
              name: "add_user",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                return AddUser();
              },
            ),
            GoRoute(
              path: "pegawai_detail",
              name: "pegawai_detail",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                Pegawai selected_pegawai = extraData["selected_pegawai"] as Pegawai;
                return PegawaiDetailPage(authUser: authUser, pegawai: pegawai, selectedPegawai: selected_pegawai);
              },
            ),
            GoRoute(
              path: "user_detail",
              name: "user_detail",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                UserDetails selected_user = extraData["selected_user"] as UserDetails;
                return UserDetailPage(authUser, pegawai, selected_user);
              },
            ),
            GoRoute(
              path: "tim_detail",
              name: "tim_detail",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                Tim tim = extraData["tim"] as Tim;
                return TimDetailPage(authUser, pegawai, tim);
              },
            ),
            GoRoute(
              path: "add_tim",
              name: "add_tim",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                return AddTim(authUser, pegawai);
              },
            ),
            GoRoute(
              path: "change_password",
              name: "change_password",
              builder: (ctx,state) {
                Map<String,dynamic> extraData = state.extra as Map<String,dynamic>;
                User authUser = extraData["user"] as User;
                Pegawai pegawai = extraData["pegawai"] as Pegawai;
                return ChangePasswordPage(authUser, pegawai);
              },
            )
          ]
      ),
    ]
);