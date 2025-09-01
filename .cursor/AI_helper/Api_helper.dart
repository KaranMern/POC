import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';

Future<void> main(List<String> arguments) async {
  // Handle URL
  String? rawUrl;
  if (arguments.isNotEmpty && arguments.first.trim().isNotEmpty) {
    rawUrl = arguments.first.trim();
    stdout.writeln('Using API URL from command-line argument: $rawUrl');
  } else {
    stdout.writeln('Please type the API URL (response will be shown in JSON format):');
    rawUrl = stdin.readLineSync()?.trim();
  }
  if (rawUrl == null || rawUrl.isEmpty) {
    stdout.writeln('No URL provided. Exiting.');
    return;
  }

  // Handle method
  stdout.writeln('Enter Method (GET/POST/PUT/DELETE):');
  final String methodInput = (stdin.readLineSync() ?? 'GET').trim().toUpperCase();
  final String method = <String>{'GET', 'POST', 'PUT', 'DELETE'}.contains(methodInput)
      ? methodInput
      : 'GET';

  // Handle query params
  final Map<String, String> queryParams = <String, String>{};
  stdout.writeln('Add query params? (yes/no):');
  final String? addParams = stdin.readLineSync()?.trim().toLowerCase();
  if (addParams == 'yes' || addParams == 'y') {
    while (true) {
      stdout.write('Enter key (or press Enter to finish): ');
      final String? key = stdin.readLineSync();
      if (key == null || key.isEmpty) break;

      stdout.write("Enter value for '$key': ");
      final String? value = stdin.readLineSync();
      queryParams[key] = value ?? '';
    }
  }

  // Build final URL
  Uri uri = Uri.parse(rawUrl);
  if (queryParams.isNotEmpty) {
    final Map<String, String> merged = <String, String>{
      ...uri.queryParameters,
      ...queryParams,
    };
    uri = uri.replace(queryParameters: merged);
  }

  // Setup Dio with JSON header
  final Dio dio = Dio(BaseOptions(
    followRedirects: false,
    validateStatus: (int? status) => true,
    responseType: ResponseType.plain,
    headers: {
      "Accept": "application/json",
      "Content-Type": "application/json",
    },
  ));

  try {
    final Response<String> response = await dio.requestUri<String>(
      uri,
      options: Options(method: method),
    );

    stdout.writeln('\n--- ${response.statusCode} ${response.statusMessage ?? ''} ---');

    final String bodyText = response.data ?? '';
    dynamic parsed;
    try {
      parsed = jsonDecode(bodyText);
    } catch (_) {
      parsed = bodyText; // not JSON
    }

    if (parsed is String) {
      stdout.writeln(parsed);
    } else {
      final String pretty = const JsonEncoder.withIndent('  ').convert(parsed);
      stdout.writeln(pretty);
    }
  } on DioException catch (e) {
    final String message = e.response?.data?.toString() ?? e.message ?? 'Unknown error';
    stdout.writeln('Request failed: $message');
  } catch (e) {
    stdout.writeln('Error calling API: $e');
  }
}
