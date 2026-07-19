abstract class AppValidator{

  static String? emailValidator(String ? email){
    if(email== null || email .isEmpty ){
      return 'The Filed  cannot empty ';
    }
    final RegExp  regExp  =RegExp(
   r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
    );
    if(regExp .hasMatch( email)){
      return 'Invalid Email Adderess';
    }
    return null ;
  }
  static String? nameValidator(String ?name ){
    if(name == null || name  .isEmpty ){
      return 'The Filed  cannot empty ';
    }
    // if(password .length <6){
    //   return 'To week password';
    // }
    return null;
  }
  static String? phoneValidator(String ?phone ){
    if(phone == null || phone  .isEmpty ){
      return 'The Filed  cannot empty ';
    }
    if(phone .length <11){
      return 'Invalide phone number';
    }
    return null ;
}
}