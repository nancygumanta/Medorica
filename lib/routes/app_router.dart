import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'route_names.dart';
import '../screens/main_shell/main_shell_screen.dart';
import '../widgets/common/placeholder_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/doctors/my_doctors_screen.dart';
import '../screens/doctors/add_doctor_screen.dart';
import '../screens/doctors/doctor_details_screen.dart';
import '../screens/dcr/dcr_list_screen.dart';
import '../screens/dcr/create_dcr_screen.dart';
import '../screens/orders/my_orders_screen.dart';
import '../screens/orders/create_order_screen.dart';
import '../screens/orders/order_details_screen.dart';
import '../screens/shops/shops_list_screen.dart';
import '../screens/shops/add_shop_screen.dart';
import '../screens/shops/shop_details_screen.dart';
import '../screens/distributors/distributors_screen.dart';
import '../screens/distributors/distributor_details_screen.dart';
import '../screens/planning/monthly_planning_screen.dart';
import '../screens/gifts/gift_management_screen.dart';
import '../screens/gifts/send_gift_screen.dart';
import '../screens/team/my_team_screen.dart';
import '../screens/attendance/attendance_screen.dart';
import '../models/doctor.dart';
import '../models/order.dart';
import '../models/shop.dart';
import '../models/distributor.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/dashboard',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainShellScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            name: RouteNames.dashboard,
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/my-doctors',
            name: RouteNames.myDoctors,
            builder: (context, state) => const MyDoctorsScreen(),
          ),
          GoRoute(
            path: '/dcr',
            name: RouteNames.dcr,
            builder: (context, state) => const DcrListScreen(),
          ),
          GoRoute(
            path: '/my-orders',
            name: RouteNames.myOrders,
            builder: (context, state) => const MyOrdersScreen(),
          ),
          GoRoute(
            path: '/shops',
            name: RouteNames.shops,
            builder: (context, state) => const ShopsListScreen(),
          ),
          GoRoute(
            path: '/add-shop',
            name: RouteNames.addShop,
            builder: (context, state) => const AddShopScreen(),
          ),
          GoRoute(
            path: '/distributors',
            name: RouteNames.distributors,
            builder: (context, state) => const DistributorsScreen(),
          ),
        ],
      ),
      
      // Top level routes (no bottom nav)
      GoRoute(
        path: '/attendance',
        name: RouteNames.attendance,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AttendanceScreen(),
      ),
      GoRoute(
        path: '/month-plan',
        name: RouteNames.monthPlan,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MonthlyPlanningScreen(),
      ),
      GoRoute(
        path: '/gifts',
        name: RouteNames.gifts,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const GiftManagementScreen(),
      ),
      GoRoute(
        path: '/send-gift',
        name: RouteNames.sendGift,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SendGiftScreen(),
      ),
      GoRoute(
        path: '/add-doctors',
        name: RouteNames.addDoctors,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const AddDoctorScreen(),
      ),
      GoRoute(
        path: '/doctor-details',
        name: RouteNames.doctorDetails,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final doctor = state.extra as Doctor?;
          return DoctorDetailsScreen(doctor: doctor);
        },
      ),
      GoRoute(
        path: '/shop-details',
        name: RouteNames.shopDetails,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final shop = state.extra as Shop;
          return ShopDetailsScreen(shop: shop);
        },
      ),
      GoRoute(
        path: '/distributor-details',
        name: RouteNames.distributorDetails,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final distributor = state.extra as Distributor;
          return DistributorDetailsScreen(distributor: distributor);
        },
      ),
      GoRoute(
        path: '/create-dcr',
        name: RouteNames.createDcr,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CreateDcrScreen(),
      ),
      GoRoute(
        path: '/create-order',
        name: RouteNames.createOrder,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const CreateOrderScreen(),
      ),
      GoRoute(
        path: '/order-details',
        name: RouteNames.orderDetails,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final order = state.extra as Order;
          return OrderDetailsScreen(order: order);
        },
      ),
      GoRoute(
        path: '/visual-ads',
        name: RouteNames.visualAds,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(title: 'Visual Ads'),
      ),
      GoRoute(
        path: '/my-team',
        name: RouteNames.myTeam,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const MyTeamScreen(),
      ),
      GoRoute(
        path: '/salary-slip',
        name: RouteNames.salarySlip,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(title: 'Salary Slip'),
      ),
      GoRoute(
        path: '/profile',
        name: RouteNames.profile,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(title: 'Profile'),
      ),
      GoRoute(
        path: '/alerts',
        name: RouteNames.alerts,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const PlaceholderScreen(title: 'Alerts'),
      ),
    ],
  );
});
