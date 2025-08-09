enum ValidationError {
  notEmpty,
  isShortPassword,
  isShortName,
  emailNotValid,
  containLettersAndNumbersPassword,
  containLettersAndNUmbersName,
  cannotBeMoreThan200Letters,
}

enum WithDrawError {
  fieldCannotBeEmpty,
  amountCannotBeLessThanZero,
  amountCannotBeMoreThanWallet,
  creditCardInvalid,
  creditCardShouldBeAtLeast16,
  creditCardNumberMoreThan19,
  isZeroOrHasNonNumericalValue,
  onlyVisaAndMastercard,
}

enum LoginError {
  fieldNotEmpty,
  phoneNumberLessThanRequiredDigits,
  phoneNumberMoreThanRequiredDigits,
}

enum CarDetailError {
  fieldNotEmpty,
  cannotBeMoreThanRequestedLength,
  cannotBeLessThanRequestedLength,
  cannotBeLessThan1980,
  cannotBeMoreThanCurrentYear,
}
