Future<List<String>> fetchNames() async {
  await Future.delayed(Duration(seconds: 1));
  return ['mouse', 'laptop', 'keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async {

  try {
    if (shouldFail) {
      throw Exception('เครือข่ายขัดข้อง');
    }
    final items = await fetchNames();
    return 'โหลดสำเร็จ: ${items.length} รายการ';
  } catch (e) {
    return 'โหลดไม่สำเร็จ: $e'; // <-- ต้องอยู่ข้างในปีกกาของ catch (e)
  }
}

void main() async {
  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
  
}