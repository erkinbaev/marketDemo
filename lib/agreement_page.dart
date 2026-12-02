import 'package:flutter/material.dart';


import 'package:flutter/material.dart';

class AgreementPage extends StatelessWidget {
  const AgreementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFFF5F6FA),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_rounded),
                ),
              ),

              SizedBox(height: 24),

              Text(
                'Пользовательское\nсоглашение',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF171B26),
                ),
              ),

              SizedBox(height: 12),

              Text(
                'Пожалуйста, ознакомьтесь с условиями '
                'использования приложения.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF747987),
                  height: 1.5,
                ),
              ),

              SizedBox(height: 24),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      agreementSection(
                        '1. Общие положения',
                        'Настоящее пользовательское соглашение '
                        'определяет условия использования '
                        'мобильного приложения.',
                      ),

                      agreementSection(
                        '2. Регистрация и авторизация',
                        'Для использования приложения необходимо '
                        'указать номер телефона и подтвердить '
                        'его с помощью кода подтверждения.',
                      ),

                      agreementSection(
                        '3. Права и обязанности',
                        'Пользователь обязуется предоставлять '
                        'достоверную информацию и соблюдать '
                        'правила использования приложения.',
                      ),

                      agreementSection(
                        '4. Конфиденциальность',
                        'Пользователь не должен передавать '
                        'коды подтверждения и другие '
                        'конфиденциальные данные третьим лицам.',
                      ),

                      agreementSection(
                        '5. Принятие соглашения',
                        'Нажимая кнопку «Принять», пользователь '
                        'подтверждает, что ознакомился '
                        'с условиями соглашения и принимает их.',
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => onAcceptTap(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF5145E5),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Принять',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget agreementSection(String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF171B26),
            ),
          ),

          SizedBox(height: 10),

          Text(
            description,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Color(0xFF747987),
            ),
          ),
        ],
      ),
    );
  }

  void onAcceptTap(BuildContext context) {
    Navigator.of(context).pop(true);
  }
}
