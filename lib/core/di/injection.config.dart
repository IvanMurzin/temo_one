// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:temo_one/core/di/modules/core_module.dart' as _i193;
import 'package:temo_one/core/di/modules/secure_storage_module.dart' as _i307;
import 'package:temo_one/core/persistance/key_value_store.dart' as _i657;
import 'package:temo_one/core/persistance/secure_key_value_store.dart' as _i499;
import 'package:temo_one/core/time/clock.dart' as _i497;
import 'package:temo_one/data/config/repository/config_repository_impl.dart'
    as _i1036;
import 'package:temo_one/data/game/datasource/game_local_datasource.dart'
    as _i707;
import 'package:temo_one/data/game/mapper/game_mapper.dart' as _i659;
import 'package:temo_one/data/game/migration/save_migrator.dart' as _i480;
import 'package:temo_one/data/game/repository/game_repository_impl.dart'
    as _i583;
import 'package:temo_one/data/pet/datasource/pet_local_datasource.dart' as _i87;
import 'package:temo_one/data/pet/mapper/pet_mapper.dart' as _i982;
import 'package:temo_one/data/pet/repository/pet_repository_impl.dart' as _i9;
import 'package:temo_one/data/pet/service/pet_dna_generator_impl.dart' as _i610;
import 'package:temo_one/data/pet/service/pet_seed_generator_impl.dart'
    as _i252;
import 'package:temo_one/domain/config/repository/config_repository.dart'
    as _i840;
import 'package:temo_one/domain/game/repository/game_repository.dart' as _i780;
import 'package:temo_one/domain/game/service/care_action_service.dart' as _i827;
import 'package:temo_one/domain/game/service/time_progression_service.dart'
    as _i350;
import 'package:temo_one/domain/minigame/service/minigame_reward_service.dart'
    as _i1008;
import 'package:temo_one/domain/pet/repository/pet_repository.dart' as _i667;
import 'package:temo_one/domain/pet/service/pet_condition_service.dart' as _i10;
import 'package:temo_one/domain/pet/service/pet_dna_generator.dart' as _i659;
import 'package:temo_one/domain/pet/service/pet_seed_generator.dart' as _i578;
import 'package:temo_one/domain/pet/usecase/apply_cosmetic_usecase.dart'
    as _i682;
import 'package:temo_one/domain/pet/usecase/ensure_pet_exists_usecase.dart'
    as _i151;
import 'package:temo_one/domain/pet/usecase/get_pet_usecase.dart' as _i501;
import 'package:temo_one/domain/pet/usecase/regenerate_pet_for_debug_usecase.dart'
    as _i601;
import 'package:temo_one/domain/pet/usecase/save_pet_usecase.dart' as _i435;
import 'package:temo_one/domain/pet/usecase/set_pet_states_usecase.dart'
    as _i769;
import 'package:temo_one/presentation/game/bloc/game_cubit.dart' as _i1001;
import 'package:temo_one/presentation/pet/bloc/pet_cubit.dart' as _i608;
import 'package:temo_one/presentation/pet/rendering/accessories/accessory_registry.dart'
    as _i787;
import 'package:temo_one/presentation/pet/rendering/accessories/bow_accessory.dart'
    as _i230;
import 'package:temo_one/presentation/pet/rendering/accessories/glasses_accessory.dart'
    as _i605;
import 'package:temo_one/presentation/pet/rendering/accessories/items/wristbands_accessory.dart'
    as _i455;
import 'package:temo_one/presentation/pet/rendering/face/cheeks_painter.dart'
    as _i384;
import 'package:temo_one/presentation/pet/rendering/face/eye_painter.dart'
    as _i893;
import 'package:temo_one/presentation/pet/rendering/face/mouth_painter.dart'
    as _i977;
import 'package:temo_one/presentation/pet/rendering/face/muzzle_painter.dart'
    as _i80;
import 'package:temo_one/presentation/pet/rendering/face/nose_painter.dart'
    as _i786;
import 'package:temo_one/presentation/pet/rendering/geometry/head_geometry.dart'
    as _i866;
import 'package:temo_one/presentation/pet/rendering/geometry/path_builders.dart'
    as _i476;
import 'package:temo_one/presentation/pet/rendering/layers/accessories_layer.dart'
    as _i78;
import 'package:temo_one/presentation/pet/rendering/layers/body_layer.dart'
    as _i873;
import 'package:temo_one/presentation/pet/rendering/layers/dirt_overlay_layer.dart'
    as _i1022;
import 'package:temo_one/presentation/pet/rendering/layers/ear_inner_layer.dart'
    as _i912;
import 'package:temo_one/presentation/pet/rendering/layers/face_layer.dart'
    as _i1068;
import 'package:temo_one/presentation/pet/rendering/layers/fx_layer.dart'
    as _i859;
import 'package:temo_one/presentation/pet/rendering/layers/head_layer.dart'
    as _i370;
import 'package:temo_one/presentation/pet/rendering/layers/limbs_layer.dart'
    as _i367;
import 'package:temo_one/presentation/pet/rendering/layers/outline_layer.dart'
    as _i586;
import 'package:temo_one/presentation/pet/rendering/layers/pattern_layer.dart'
    as _i139;
import 'package:temo_one/presentation/pet/rendering/layers/paw_details_layer.dart'
    as _i789;
import 'package:temo_one/presentation/pet/rendering/layers/shadow_layer.dart'
    as _i274;
import 'package:temo_one/presentation/pet/rendering/layers/state_overlays_layer.dart'
    as _i491;
import 'package:temo_one/presentation/pet/rendering/layers/tail_layer.dart'
    as _i72;
import 'package:temo_one/presentation/pet/rendering/layout/pet_layout.dart'
    as _i80;
import 'package:temo_one/presentation/pet/rendering/overlays/dirt_overlay.dart'
    as _i280;
import 'package:temo_one/presentation/pet/rendering/patterns/gradient_pattern.dart'
    as _i229;
import 'package:temo_one/presentation/pet/rendering/patterns/pattern_engine.dart'
    as _i1020;
import 'package:temo_one/presentation/pet/rendering/patterns/speckle_pattern.dart'
    as _i1063;
import 'package:temo_one/presentation/pet/rendering/patterns/spot_pattern.dart'
    as _i517;
import 'package:temo_one/presentation/pet/rendering/patterns/stripe_pattern.dart'
    as _i4;
import 'package:temo_one/presentation/pet/rendering/pet_renderer.dart' as _i417;
import 'package:temo_one/presentation/pet/rendering/style/outline.dart'
    as _i202;
import 'package:temo_one/presentation/pet/rendering/style/pet_paint_factory.dart'
    as _i470;
import 'package:temo_one/presentation/pet/rendering/style/shading.dart'
    as _i802;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final secureStorageModule = _$SecureStorageModule();
    gh.factory<_i827.CareActionService>(() => _i827.CareActionService());
    gh.factory<_i350.TimeProgressionService>(
      () => _i350.TimeProgressionService(),
    );
    gh.factory<_i10.PetConditionService>(() => _i10.PetConditionService());
    gh.lazySingleton<_i497.Clock>(() => coreModule.clock());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => secureStorageModule.secureStorage(),
    );
    gh.lazySingleton<_i480.SaveMigrator>(() => _i480.SaveMigrator());
    gh.lazySingleton<_i982.PetMapper>(() => _i982.PetMapper());
    gh.lazySingleton<_i1008.MinigameRewardService>(
      () => _i1008.MinigameRewardService(),
    );
    gh.lazySingleton<_i455.WristbandsAccessory>(
      () => _i455.WristbandsAccessory(),
    );
    gh.lazySingleton<_i384.CheeksPainter>(() => _i384.CheeksPainter());
    gh.lazySingleton<_i893.EyePainter>(() => _i893.EyePainter());
    gh.lazySingleton<_i977.MouthPainter>(() => _i977.MouthPainter());
    gh.lazySingleton<_i80.MuzzlePainter>(() => _i80.MuzzlePainter());
    gh.lazySingleton<_i786.NosePainter>(() => _i786.NosePainter());
    gh.lazySingleton<_i476.PathBuilders>(() => const _i476.PathBuilders());
    gh.lazySingleton<_i274.ShadowLayer>(() => _i274.ShadowLayer());
    gh.lazySingleton<_i72.TailLayer>(() => _i72.TailLayer());
    gh.lazySingleton<_i80.PetLayout>(() => const _i80.PetLayout());
    gh.lazySingleton<_i280.DirtOverlay>(() => _i280.DirtOverlay());
    gh.lazySingleton<_i229.GradientPattern>(() => _i229.GradientPattern());
    gh.lazySingleton<_i1063.SpecklePattern>(() => _i1063.SpecklePattern());
    gh.lazySingleton<_i517.SpotPattern>(() => _i517.SpotPattern());
    gh.lazySingleton<_i4.StripePattern>(() => _i4.StripePattern());
    gh.lazySingleton<_i202.Outline>(() => const _i202.Outline());
    gh.lazySingleton<_i470.PetPaintFactory>(() => _i470.PetPaintFactory());
    gh.lazySingleton<_i802.Shading>(() => const _i802.Shading());
    gh.lazySingleton<_i491.StateOverlaysLayer>(
      () => _i491.StateOverlaysLayer(gh<_i280.DirtOverlay>()),
    );
    gh.lazySingleton<_i659.PetDnaGenerator>(() => _i610.PetDnaGeneratorImpl());
    gh.lazySingleton<_i659.GameMapper>(
      () => _i659.GameMapper(gh<_i982.PetMapper>()),
    );
    gh.lazySingleton<_i866.HeadGeometry>(
      () => _i866.HeadGeometry(gh<_i476.PathBuilders>()),
    );
    gh.lazySingleton<_i912.EarInnerLayer>(
      () => _i912.EarInnerLayer(gh<_i866.HeadGeometry>()),
    );
    gh.lazySingleton<_i370.HeadLayer>(
      () => _i370.HeadLayer(gh<_i866.HeadGeometry>()),
    );
    gh.lazySingleton<_i840.ConfigRepository>(
      () => _i1036.ConfigRepositoryImpl(),
    );
    gh.lazySingleton<_i578.PetSeedGenerator>(
      () => _i252.PetSeedGeneratorImpl(),
    );
    gh.lazySingleton<_i873.BodyLayer>(
      () => _i873.BodyLayer(gh<_i476.PathBuilders>()),
    );
    gh.lazySingleton<_i367.LimbsLayer>(
      () => _i367.LimbsLayer(gh<_i476.PathBuilders>()),
    );
    gh.lazySingleton<_i789.PawDetailsLayer>(
      () => _i789.PawDetailsLayer(gh<_i476.PathBuilders>()),
    );
    gh.lazySingleton<_i586.OutlineLayer>(
      () => _i586.OutlineLayer(
        gh<_i476.PathBuilders>(),
        gh<_i866.HeadGeometry>(),
        gh<_i202.Outline>(),
      ),
    );
    gh.lazySingleton<_i1068.FaceLayer>(
      () => _i1068.FaceLayer(
        gh<_i80.MuzzlePainter>(),
        gh<_i893.EyePainter>(),
        gh<_i786.NosePainter>(),
        gh<_i977.MouthPainter>(),
        gh<_i384.CheeksPainter>(),
      ),
    );
    gh.lazySingleton<_i1020.PatternEngine>(
      () => _i1020.PatternEngine(
        gh<_i517.SpotPattern>(),
        gh<_i4.StripePattern>(),
        gh<_i1063.SpecklePattern>(),
        gh<_i229.GradientPattern>(),
      ),
    );
    gh.lazySingleton<_i1022.DirtOverlayLayer>(
      () => _i1022.DirtOverlayLayer(
        gh<_i476.PathBuilders>(),
        gh<_i866.HeadGeometry>(),
      ),
    );
    gh.lazySingleton<_i139.PatternLayer>(
      () => _i139.PatternLayer(
        gh<_i476.PathBuilders>(),
        gh<_i1020.PatternEngine>(),
      ),
    );
    gh.lazySingleton<_i230.BowAccessory>(
      () => _i230.BowAccessory(gh<_i202.Outline>()),
    );
    gh.lazySingleton<_i605.GlassesAccessory>(
      () => _i605.GlassesAccessory(gh<_i202.Outline>()),
    );
    gh.lazySingleton<_i787.AccessoryRegistry>(
      () => _i787.AccessoryRegistry(
        gh<_i230.BowAccessory>(),
        gh<_i605.GlassesAccessory>(),
        gh<_i455.WristbandsAccessory>(),
      ),
    );
    gh.lazySingleton<_i657.KeyValueStore>(
      () => _i499.SecureKeyValueStore(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i859.FxLayer>(
      () => _i859.FxLayer(
        gh<_i476.PathBuilders>(),
        gh<_i802.Shading>(),
        gh<_i866.HeadGeometry>(),
      ),
    );
    gh.lazySingleton<_i78.AccessoriesLayer>(
      () => _i78.AccessoriesLayer(gh<_i787.AccessoryRegistry>()),
    );
    gh.lazySingleton<_i417.PetRenderer>(
      () => _i417.PetRenderer(
        gh<_i80.PetLayout>(),
        gh<_i470.PetPaintFactory>(),
        gh<_i274.ShadowLayer>(),
        gh<_i72.TailLayer>(),
        gh<_i873.BodyLayer>(),
        gh<_i370.HeadLayer>(),
        gh<_i139.PatternLayer>(),
        gh<_i367.LimbsLayer>(),
        gh<_i789.PawDetailsLayer>(),
        gh<_i1068.FaceLayer>(),
        gh<_i859.FxLayer>(),
        gh<_i1022.DirtOverlayLayer>(),
        gh<_i912.EarInnerLayer>(),
        gh<_i78.AccessoriesLayer>(),
        gh<_i491.StateOverlaysLayer>(),
      ),
    );
    gh.lazySingleton<_i707.GameLocalDataSource>(
      () => _i707.GameLocalDataSource(gh<_i657.KeyValueStore>()),
    );
    gh.lazySingleton<_i87.PetLocalDataSource>(
      () => _i87.PetLocalDataSource(gh<_i657.KeyValueStore>()),
    );
    gh.lazySingleton<_i667.PetRepository>(
      () => _i9.PetRepositoryImpl(
        gh<_i87.PetLocalDataSource>(),
        gh<_i982.PetMapper>(),
      ),
    );
    gh.lazySingleton<_i780.GameRepository>(
      () => _i583.GameRepositoryImpl(
        gh<_i707.GameLocalDataSource>(),
        gh<_i659.GameMapper>(),
        gh<_i480.SaveMigrator>(),
      ),
    );
    gh.factory<_i682.ApplyCosmeticUseCase>(
      () => _i682.ApplyCosmeticUseCase(gh<_i667.PetRepository>()),
    );
    gh.factory<_i501.GetPetUseCase>(
      () => _i501.GetPetUseCase(gh<_i667.PetRepository>()),
    );
    gh.factory<_i435.SavePetUseCase>(
      () => _i435.SavePetUseCase(gh<_i667.PetRepository>()),
    );
    gh.factory<_i769.SetPetStatesUseCase>(
      () => _i769.SetPetStatesUseCase(gh<_i667.PetRepository>()),
    );
    gh.factory<_i151.EnsurePetExistsUseCase>(
      () => _i151.EnsurePetExistsUseCase(
        gh<_i667.PetRepository>(),
        gh<_i578.PetSeedGenerator>(),
        gh<_i659.PetDnaGenerator>(),
        gh<_i497.Clock>(),
      ),
    );
    gh.factory<_i601.RegeneratePetForDebugUseCase>(
      () => _i601.RegeneratePetForDebugUseCase(
        gh<_i667.PetRepository>(),
        gh<_i578.PetSeedGenerator>(),
        gh<_i659.PetDnaGenerator>(),
        gh<_i497.Clock>(),
      ),
    );
    gh.factory<_i1001.GameCubit>(
      () => _i1001.GameCubit(
        gh<_i780.GameRepository>(),
        gh<_i840.ConfigRepository>(),
        gh<_i350.TimeProgressionService>(),
        gh<_i827.CareActionService>(),
        gh<_i151.EnsurePetExistsUseCase>(),
        gh<_i578.PetSeedGenerator>(),
        gh<_i659.PetDnaGenerator>(),
        gh<_i497.Clock>(),
        gh<_i682.ApplyCosmeticUseCase>(),
        gh<_i769.SetPetStatesUseCase>(),
        gh<_i1008.MinigameRewardService>(),
      ),
    );
    gh.factory<_i608.PetCubit>(
      () => _i608.PetCubit(
        gh<_i151.EnsurePetExistsUseCase>(),
        gh<_i601.RegeneratePetForDebugUseCase>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i193.CoreModule {}

class _$SecureStorageModule extends _i307.SecureStorageModule {}
