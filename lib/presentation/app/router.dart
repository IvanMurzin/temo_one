import "package:go_router/go_router.dart";
import "package:temo_one/presentation/rooms/bathroom/page/bathroom_room_page.dart";
import "package:temo_one/presentation/rooms/kitchen/page/kitchen_room_page.dart";
import "package:temo_one/presentation/rooms/main/page/main_room_page.dart";
import "package:temo_one/presentation/rooms/play/page/play_room_page.dart";
import "package:temo_one/presentation/rooms/room_shell_page.dart";

final GoRouter appRouter = GoRouter(
  initialLocation: "/main",
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return RoomShellPage(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/main",
              builder: (context, state) =>
                  TickerModeBranchWrapper(branchIndex: 0, child: const MainRoomPage()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/bathroom",
              builder: (context, state) =>
                  TickerModeBranchWrapper(branchIndex: 1, child: const BathroomRoomPage()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/kitchen",
              builder: (context, state) =>
                  TickerModeBranchWrapper(branchIndex: 2, child: const KitchenRoomPage()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/play",
              builder: (context, state) =>
                  TickerModeBranchWrapper(branchIndex: 3, child: const PlayRoomPage()),
            ),
          ],
        ),
      ],
    ),
  ],
);
