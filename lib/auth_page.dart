import 'package:flutter/material.dart';
import 'package:lesson701m/agreement_page.dart';
import 'package:flutter/services.dart';
import 'package:lesson701m/otp_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final phoneController = TextEditingController();

  bool isAgreementAccepted = false;
  bool isPhoneValid = false;
  
  final Color primaryColor = Color(0xFF5145E5);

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
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 24),

                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Color(0xFFEEF0FF),
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.phone_iphone_rounded,
                          color: primaryColor,
                          size: 32,
                        ),
                      ),

                      SizedBox(height: 32),

                      Text(
                        'Добро\nпожаловать!',
                        style: TextStyle(
                          fontSize: 34,
                          height: 1.15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF171B26),
                        ),
                      ),

                      SizedBox(height: 16),

                      Text(
                        'Введите номер телефона, чтобы '
                        'войти или зарегистрироваться.',
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Color(0xFF747987),
                        ),
                      ),

                      SizedBox(height: 40),

                      Text(
                        'Номер телефона',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 10),

                      TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter
                              .digitsOnly,
                          LengthLimitingTextInputFormatter(
                            9,
                          ),
                        ],
                        style: TextStyle(fontSize: 18),
                        onChanged: (value) {
                          isPhoneValid = value.length == 9;
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFF5F6FA),
                          hintText: '700 123 456',
                          hintStyle: TextStyle(
                            color: Color(0xFFA0A4AF),
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '🇰🇬',
                                  style: TextStyle(
                                    fontSize: 20,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  '+996',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight:
                                        FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Container(
                                  height: 24,
                                  width: 1,
                                  color: Colors.black12,
                                ),
                              ],
                            ),
                          ),
                          prefixIconConstraints:
                              BoxConstraints(
                                minWidth: 0,
                                minHeight: 0,
                              ),
                          contentPadding:
                              EdgeInsets.symmetric(
                                vertical: 20,
                                horizontal: 16,
                              ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 1.5,
                            ),
                          ),
                        ),
                        
                      ),

                      SizedBox(height: 20),

                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: isAgreementAccepted,
                            activeColor: primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(5),
                            ),
                            onChanged: (value) {
                              setState(() {
                                isAgreementAccepted = value ?? false;
                              });
                            },
                          ),

                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: 8,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Я принимаю условия',
                                    style: TextStyle(
                                      color: Color(
                                        0xFF747987,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 4),

                                  GestureDetector(
                                    onTap: onAgreementTap,
                                    child: Text(
                                      'Пользовательского '
                                      'соглашения',
                                      style: TextStyle(
                                        color: primaryColor,
                                        fontWeight:
                                            FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: onContinueTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        Color(0xFFE7E8EF),
                    disabledForegroundColor:
                        Color(0xFFA0A4AF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Продолжить',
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

  void onAgreementTap() async {
    final result = await Navigator.of(context).push(MaterialPageRoute(builder: (_) => AgreementPage()));
    if (result != null) {
      
      setState(() {
        isAgreementAccepted = result;
      });
    }
  }

  void onContinueTap() {
    final phoneNumber = phoneController.text;
    if (isAgreementAccepted && isPhoneValid) {
       Navigator.of(context).push(MaterialPageRoute(builder: (_) => OtpPage(phoneNumber: phoneNumber)));
    }
  }

  void onChangeAgreement() {
    setState(() {
      isAgreementAccepted = !isAgreementAccepted;
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    phoneController.dispose();
    super.dispose();
    print("Auth Page dispose");
  }
}
