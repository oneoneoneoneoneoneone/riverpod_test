import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod_test/auth_provider.dart';
import 'package:flutter_riverpod_test/model.dart';

final helloWorldProvider = Provider((_) => 'Hello world');
final counterProvider = StateProvider<int>((_) => 0);
final authProvider = NotifierProvider<AuthProvider, AuthData>(AuthProvider.new);
