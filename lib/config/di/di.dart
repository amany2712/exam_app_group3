import 'package:exam_app/core/constants/app_constants.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';
	
final getIt = GetIt.instance;  
  
@InjectableInit(  
  initializerName: AppConstants.initializerNameDio, // default
  preferRelativeImports: true, // default  
  asExtension: true, // default  
)  
void configureDependencies() => getIt.init();