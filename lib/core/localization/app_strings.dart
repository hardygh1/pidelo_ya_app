import 'app_language.dart';

/// Flat key-value translation catalog for the whole app.
///
/// This is intentionally a hand-written map rather than ARB/`gen-l10n`:
/// the MVP's copy surface is small enough that a generated pipeline would
/// add build complexity without real benefit. If the string surface grows
/// substantially, migrate this to `flutter gen-l10n`.
abstract final class AppStrings {
  static const Map<String, Map<AppLanguage, String>> _values = {
    // Common
    'common.continue': {AppLanguage.es: 'CONTINUAR', AppLanguage.en: 'CONTINUE'},
    'common.retry': {AppLanguage.es: 'Reintentar', AppLanguage.en: 'Retry'},
    'common.errorTitle': {AppLanguage.es: 'Algo salió mal', AppLanguage.en: 'Something went wrong'},
    'common.errorBody': {
      AppLanguage.es: 'Ocurrió un error. Inténtalo de nuevo.',
      AppLanguage.en: 'An error occurred. Please try again.',
    },
    'common.loading': {AppLanguage.es: 'Cargando...', AppLanguage.en: 'Loading...'},
    'common.close': {AppLanguage.es: 'Cerrar', AppLanguage.en: 'Close'},
    'common.currencyPrefix': {AppLanguage.es: 'S/ ', AppLanguage.en: 'S/ '},

    // Welcome
    'welcome.brand': {AppLanguage.es: 'SABORÉ', AppLanguage.en: 'SABORÉ'},
    'welcome.tagline': {
      AppLanguage.es: 'DISFRUTA. PIDE. RECUERDA.',
      AppLanguage.en: 'ENJOY. ORDER. REMEMBER.',
    },
    'welcome.startOrder': {AppLanguage.es: 'COMENZAR PEDIDO', AppLanguage.en: 'START ORDER'},
    'welcome.trackOrder': {AppLanguage.es: 'CONSULTAR PEDIDO', AppLanguage.en: 'TRACK ORDER'},
    'welcome.help': {AppLanguage.es: '¿Necesitas ayuda?', AppLanguage.en: 'Need help?'},
    'welcome.helpTitle': {AppLanguage.es: 'Estamos para ayudarte', AppLanguage.en: "We're here to help"},
    'welcome.helpBody': {
      AppLanguage.es: 'Un miembro de nuestro equipo se acercará a tu kiosco para ayudarte con tu pedido.',
      AppLanguage.en: 'A team member will come to your kiosk to help you with your order.',
    },

    // Phone
    'phone.titlePrefix': {AppLanguage.es: 'Para comenzar,\ningresa ', AppLanguage.en: 'To get started,\nenter '},
    'phone.titleHighlight': {AppLanguage.es: 'tu número', AppLanguage.en: 'your phone number'},
    'phone.titleSuffix': {AppLanguage.es: ' de celular', AppLanguage.en: ''},
    'phone.hint': {AppLanguage.es: 'Ej: 987 654 321', AppLanguage.en: 'E.g: 987 654 321'},
    'phone.helper': {
      AppLanguage.es: 'Usaremos tu número para avisarte cuando tu pedido esté listo.',
      AppLanguage.en: "We'll use your number to notify you when your order is ready.",
    },
    'phone.footerNote': {
      AppLanguage.es: 'Tu información está segura con nosotros.',
      AppLanguage.en: 'Your information is safe with us.',
    },
    'phone.errorInvalid': {
      AppLanguage.es: 'Ingresa un número válido de 9 dígitos',
      AppLanguage.en: 'Enter a valid 9-digit number',
    },

    // Name
    'name.titlePrefix': {AppLanguage.es: '¿Cómo te llamas?\n', AppLanguage.en: "What's your name?\n"},
    'name.titleHighlight': {AppLanguage.es: 'Ingresa tu nombre', AppLanguage.en: 'Enter your name'},
    'name.hint': {AppLanguage.es: 'Ej: Juan Pérez', AppLanguage.en: 'E.g: John Smith'},
    'name.footerNote': {
      AppLanguage.es: 'Tu información está segura con nosotros.',
      AppLanguage.en: 'Your information is safe with us.',
    },
    'name.errorEmpty': {
      AppLanguage.es: 'Ingresa tu nombre para continuar',
      AppLanguage.en: 'Enter your name to continue',
    },

    // Categories
    'categories.greeting': {AppLanguage.es: 'Hola, {name}', AppLanguage.en: 'Hi, {name}'},
    'categories.subtitle': {
      AppLanguage.es: '¿Qué se te antoja hoy?',
      AppLanguage.en: 'What are you craving today?',
    },
    'categories.searchHint': {AppLanguage.es: 'Buscar productos...', AppLanguage.en: 'Search products...'},
    'categories.searchResultsFor': {
      AppLanguage.es: 'Resultados para "{query}"',
      AppLanguage.en: 'Results for "{query}"',
    },
    'categories.empty': {
      AppLanguage.es: 'No encontramos categorías disponibles.',
      AppLanguage.en: 'No categories available right now.',
    },
    'footer.home': {AppLanguage.es: 'Inicio', AppLanguage.en: 'Home'},
    'footer.promotions': {AppLanguage.es: 'Promociones', AppLanguage.en: 'Promotions'},
    'footer.myOrder': {AppLanguage.es: 'Mi pedido', AppLanguage.en: 'My order'},
    'promotions.comingSoonTitle': {AppLanguage.es: 'Muy pronto', AppLanguage.en: 'Coming soon'},
    'promotions.comingSoonBody': {
      AppLanguage.es: 'Estamos preparando promociones especiales para ti.',
      AppLanguage.en: "We're preparing special promotions for you.",
    },

    // Category names
    'category.combos': {AppLanguage.es: 'Combos', AppLanguage.en: 'Combos'},
    'category.burgers': {AppLanguage.es: 'Hamburguesas', AppLanguage.en: 'Burgers'},
    'category.chicken': {AppLanguage.es: 'Pollo', AppLanguage.en: 'Chicken'},
    'category.drinks': {AppLanguage.es: 'Bebidas', AppLanguage.en: 'Drinks'},
    'category.desserts': {AppLanguage.es: 'Postres', AppLanguage.en: 'Desserts'},

    // Products
    'products.tagPopular': {AppLanguage.es: 'POPULAR', AppLanguage.en: 'POPULAR'},
    'products.tagNew': {AppLanguage.es: 'NUEVO', AppLanguage.en: 'NEW'},
    'products.soldOut': {AppLanguage.es: 'AGOTADO', AppLanguage.en: 'SOLD OUT'},
    'products.add': {AppLanguage.es: 'Agregar', AppLanguage.en: 'Add'},
    'products.emptyTitle': {
      AppLanguage.es: 'No encontramos productos',
      AppLanguage.en: 'No products found',
    },
    'products.emptySubtitle': {
      AppLanguage.es: 'Prueba con otra categoría o búsqueda.',
      AppLanguage.en: 'Try another category or search.',
    },

    // Customization
    'customization.extrasTitle': {AppLanguage.es: 'EXTRAS', AppLanguage.en: 'EXTRAS'},
    'customization.extrasSubtitle': {
      AppLanguage.es: 'Elige los que más te gusten',
      AppLanguage.en: 'Pick your favorites',
    },
    'customization.quantity': {AppLanguage.es: 'CANTIDAD', AppLanguage.en: 'QUANTITY'},
    'customization.addToCart': {AppLanguage.es: 'AGREGAR AL CARRITO', AppLanguage.en: 'ADD TO CART'},

    // Cart
    'cart.title': {AppLanguage.es: 'MI PEDIDO', AppLanguage.en: 'MY ORDER'},
    'cart.subtotal': {AppLanguage.es: 'Subtotal', AppLanguage.en: 'Subtotal'},
    'cart.tax': {AppLanguage.es: 'IGV (18%)', AppLanguage.en: 'Tax (18%)'},
    'cart.total': {AppLanguage.es: 'TOTAL', AppLanguage.en: 'TOTAL'},
    'cart.keepShopping': {AppLanguage.es: 'SEGUIR COMPRANDO', AppLanguage.en: 'KEEP SHOPPING'},
    'cart.continueToPayment': {AppLanguage.es: 'CONTINUAR AL PAGO', AppLanguage.en: 'CONTINUE TO PAYMENT'},
    'cart.emptyTitle': {AppLanguage.es: 'Tu carrito está vacío', AppLanguage.en: 'Your cart is empty'},
    'cart.emptySubtitle': {
      AppLanguage.es: 'Agrega productos deliciosos para continuar.',
      AppLanguage.en: 'Add some delicious products to continue.',
    },

    // Checkout
    'checkout.title': {AppLanguage.es: '¿Cómo deseas pagar?', AppLanguage.en: 'How would you like to pay?'},
    'checkout.nfc': {AppLanguage.es: 'TARJETA NFC', AppLanguage.en: 'NFC CARD'},
    'checkout.nfcHint': {AppLanguage.es: 'Acerca tu tarjeta al lector', AppLanguage.en: 'Tap your card on the reader'},
    'checkout.chip': {AppLanguage.es: 'TARJETA CHIP', AppLanguage.en: 'CHIP CARD'},
    'checkout.chipHint': {
      AppLanguage.es: 'Inserta tu tarjeta en el lector',
      AppLanguage.en: 'Insert your card into the reader',
    },
    'checkout.qr': {AppLanguage.es: 'PAGO CON QR', AppLanguage.en: 'QR PAYMENT'},
    'checkout.qrHint': {
      AppLanguage.es: 'Escanea el código desde tu app',
      AppLanguage.en: 'Scan the code from your app',
    },
    'checkout.processing': {AppLanguage.es: 'Procesando pago...', AppLanguage.en: 'Processing payment...'},
    'checkout.secureNote': {AppLanguage.es: 'Pago 100% seguro', AppLanguage.en: '100% secure payment'},
    'checkout.errorTitle': {AppLanguage.es: 'No se pudo procesar el pago', AppLanguage.en: 'Payment could not be processed'},

    // Success
    'success.title': {AppLanguage.es: '¡Pago exitoso!', AppLanguage.en: 'Payment successful!'},
    'success.orderNumberLabel': {
      AppLanguage.es: 'Tu número de pedido es:',
      AppLanguage.en: 'Your order number is:',
    },
    'success.preparing': {
      AppLanguage.es: 'Estamos preparando tu pedido.',
      AppLanguage.en: "We're preparing your order.",
    },
    'success.finish': {AppLanguage.es: 'FINALIZAR', AppLanguage.en: 'FINISH'},

    // Thank you
    'thankYou.title': {AppLanguage.es: '¡Muchas gracias!', AppLanguage.en: 'Thank you so much!'},
    'thankYou.body': {
      AppLanguage.es: 'Te avisaremos cuando tu pedido esté listo.',
      AppLanguage.en: "We'll let you know when your order is ready.",
    },
    'thankYou.newOrder': {AppLanguage.es: 'NUEVO PEDIDO', AppLanguage.en: 'NEW ORDER'},

    // Track order
    'trackOrder.title': {AppLanguage.es: 'Consultar pedido', AppLanguage.en: 'Track order'},
    'trackOrder.subtitle': {
      AppLanguage.es: 'Ingresa el número de tu pedido',
      AppLanguage.en: 'Enter your order number',
    },
    'trackOrder.hint': {AppLanguage.es: 'Ej: 125', AppLanguage.en: 'E.g: 125'},
    'trackOrder.search': {AppLanguage.es: 'Buscar', AppLanguage.en: 'Search'},
    'trackOrder.notFoundTitle': {
      AppLanguage.es: 'No encontramos ese pedido',
      AppLanguage.en: "We couldn't find that order",
    },
    'trackOrder.notFoundSubtitle': {
      AppLanguage.es: 'Verifica el número e intenta de nuevo.',
      AppLanguage.en: 'Check the number and try again.',
    },
    'trackOrder.emptyTitle': {
      AppLanguage.es: 'Consulta el estado de tu pedido',
      AppLanguage.en: 'Check your order status',
    },
    'trackOrder.emptySubtitle': {
      AppLanguage.es: 'Ingresa tu número de pedido para ver su estado.',
      AppLanguage.en: 'Enter your order number to see its status.',
    },
    'trackOrder.statusPreparing': {AppLanguage.es: 'Preparando', AppLanguage.en: 'Preparing'},
    'trackOrder.statusReady': {AppLanguage.es: 'Listo para recoger', AppLanguage.en: 'Ready for pickup'},
    'trackOrder.statusCompleted': {AppLanguage.es: 'Entregado', AppLanguage.en: 'Delivered'},
  };

  /// Resolves [key] for [language], interpolating `{param}` placeholders
  /// from [params] when provided. Falls back to Spanish, then the raw key,
  /// so a missing translation never crashes the UI.
  static String get(String key, AppLanguage language, {Map<String, String>? params}) {
    final entry = _values[key];
    var value = entry?[language] ?? entry?[AppLanguage.es] ?? key;
    params?.forEach((paramKey, paramValue) {
      value = value.replaceAll('{$paramKey}', paramValue);
    });
    return value;
  }
}
