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
    gh.lazySingleton<_i982.PetMapper>(() => _i982.PetMapper());
    gh.lazySingleton<_i1008.MinigameRewardService>(
      () => _i1008.MinigameRewardService(),
    );
    gh.lazySingleton<_i659.PetDnaGenerator>(() => _i610.PetDnaGeneratorImpl());
    gh.lazySingleton<_i659.GameMapper>(
      () => _i659.GameMapper(gh<_i982.PetMapper>()),
    );
    gh.lazySingleton<_i840.ConfigRepository>(
      () => _i1036.ConfigRepositoryImpl(),
    );
    gh.lazySingleton<_i578.PetSeedGenerator>(
      () => _i252.PetSeedGeneratorImpl(),
    );
    gh.lazySingleton<_i657.KeyValueStore>(
      () => _i499.SecureKeyValueStore(gh<_i558.FlutterSecureStorage>()),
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
