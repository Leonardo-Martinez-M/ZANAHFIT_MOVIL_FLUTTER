int getNavbarRutas(String? route) {
  switch (route) {
    case '/alimentos':
      return 0;
    case '/default':
      return 1;
    case '/racha':
      return 2;
    case '/default':
      return 3;
    case '/default':
      return 4;
    default:
      return 2;
  }
}
