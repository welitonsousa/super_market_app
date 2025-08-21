enum PaymentTypeEnum {
  cash,
  credit_card,
  debit_card,
  pix;

  String get name {
    return switch (this) {
      PaymentTypeEnum.cash => 'Dinheiro',
      PaymentTypeEnum.credit_card => 'Cartão de Crédito',
      PaymentTypeEnum.debit_card => 'Cartão de Débito',
      PaymentTypeEnum.pix => 'Pix',
    };
  }

  static PaymentTypeEnum fromString(String value) {
    return switch (value.toLowerCase()) {
      'dinheiro' => PaymentTypeEnum.cash,
      'cartão de crédito' => PaymentTypeEnum.credit_card,
      'cartão de débito' => PaymentTypeEnum.debit_card,
      'pix' => PaymentTypeEnum.pix,
      _ => PaymentTypeEnum.cash,
    };
  }
}
