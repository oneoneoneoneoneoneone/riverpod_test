import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_test/model.dart';
import 'package:flutter_riverpod_test/providers.dart';
import 'package:flutter_riverpod_test/widgets.dart';

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  TextEditingController controller = TextEditingController();
  ValueNotifier<String> radioValue = ValueNotifier(Gender.man.value);
  @override
  void initState() {
    super.initState();
    // listenManual : build 밖에서 listen 사용 가능
    ref.listenManual(authProvider, (previous, next) {
      if (next.accessToken.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('로그인 성공!'),
            duration: Duration(seconds: 2),
            action: SnackBarAction(label: '닫기', onPressed: () {}),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Consumer(
              builder: (context, ref, child) {
                bool state = ref.watch(authProvider).accessToken.isNotEmpty;
                User? user = ref.watch(authProvider).user;

                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text('Access State : $state'),
                      Text('ID : ${user?.id}'),
                      Text('Name : ${user?.name}'),
                      MyDropDownWidget(
                        controller: controller,
                        initialSelection: 'sds',
                        enable: true,
                        items: Gender.values.map((e) => e.value).toList(),
                        onChange: (value) {
                          // print(value);
                          print(controller.text);
                        },
                        textStyle: TextStyle(color: Colors.red),
                      ),
                      MyRadioButton(
                        // selected: radioValue,
                        items: Gender.values.map((e) => e.value).toList(),
                        onChange: (value) {
                          print(radioValue.value);
                          print(value);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: ref.read(authProvider.notifier).login,
                  child: Text('login'),
                ),
                TextButton(
                  onPressed: ref.read(authProvider.notifier).logout,
                  child: Text('logout'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum Gender {
  woman('여성'),
  man('남성'),
  ext('기타');

  final String value;

  const Gender(this.value);

  // String get text {}
}
