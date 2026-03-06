import 'package:flutter/material.dart';
import '../services/mock_data_service.dart';
import '../widgets/glass_card.dart';

class ApiManagementView extends StatefulWidget {
  final bool isDesktop;

  const ApiManagementView({Key? key, required this.isDesktop}) : super(key: key);

  @override
  State<ApiManagementView> createState() => _ApiManagementViewState();
}

class _ApiManagementViewState extends State<ApiManagementView> {
  String _exchange = 'OKX';
  final _apiKeyController = TextEditingController();
  final _secretKeyController = TextEditingController();
  final _passphraseController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  static const List<String> _exchanges = ['OKX', 'Bybit'];

  @override
  void dispose() {
    _apiKeyController.dispose();
    _secretKeyController.dispose();
    _passphraseController.dispose();
    super.dispose();
  }

  void _submitApiForm() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: 백엔드 API 호출로 암호화 저장
    }
  }

  @override
  Widget build(BuildContext context) {
    final mock = MockDataService();

    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1000),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'API 관리',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '사용자의 API 키는 군사급 암호화(AES-256)를 통해 안전하게 서버에 분리 저장됩니다.',
              style: TextStyle(color: Colors.grey[400], fontSize: 14),
            ),
            const SizedBox(height: 32),
            widget.isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: _buildApiForm()),
                      const SizedBox(width: 32),
                      Expanded(flex: 2, child: _buildApiStatus(mock)),
                    ],
                  )
                : Column(
                    children: [
                      _buildApiForm(),
                      const SizedBox(height: 32),
                      _buildApiStatus(mock),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildApiForm() {
    return glassCard(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.security, color: Colors.purpleAccent),
                SizedBox(width: 12),
                Text(
                  '새 거래소 연결',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              '거래소 선택',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _exchange,
              dropdownColor: Colors.grey[900],
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.black54,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
                  borderRadius: BorderRadius.circular(4),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.cyanAccent),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              style: const TextStyle(color: Colors.white),
              items: _exchanges
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => _exchange = v ?? 'OKX'),
            ),
            const SizedBox(height: 16),
            _inputField(
              'API Key',
              '거래소에서 발급받은 API Key',
              controller: _apiKeyController,
              obscure: false,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'API Key를 입력하세요' : null,
            ),
            const SizedBox(height: 16),
            _inputField(
              'Secret Key',
              'Secret Key (저장 후 다시 볼 수 없습니다)',
              controller: _secretKeyController,
              obscure: true,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Secret Key를 입력하세요' : null,
            ),
            const SizedBox(height: 16),
            _inputField(
              'Passphrase (OKX 전용)',
              'API 생성 시 설정한 Passphrase',
              controller: _passphraseController,
              obscure: true,
              required: _exchange == 'OKX',
              validator: (v) {
                if (_exchange == 'OKX' && (v == null || v.trim().isEmpty)) {
                  return 'OKX는 Passphrase가 필요합니다';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _submitApiForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  '암호화 및 연결 저장',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField(
    String label,
    String hint, {
    required TextEditingController controller,
    required bool obscure,
    bool required = false,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[300],
            fontSize: 12,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[600]),
            filled: true,
            fillColor: Colors.black54,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(4),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.cyanAccent),
              borderRadius: BorderRadius.circular(4),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.redAccent),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildApiStatus(MockDataService mock) {
    bool connected = mock.isApiConnected;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '연결된 API 상태',
          style: TextStyle(color: Colors.grey, fontSize: 12, letterSpacing: 2),
        ),
        const SizedBox(height: 16),
        glassCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.link,
                      color: connected ? Colors.cyanAccent : Colors.redAccent,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'OKX Main',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Text(
                        'Key: 3f8a...9c21',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 10,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                connected ? 'Connected' : 'Disconnected',
                style: TextStyle(
                  color: connected ? Colors.cyanAccent : Colors.redAccent,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
