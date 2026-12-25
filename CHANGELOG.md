# Changelog

## Unreleased

- Numbers are read as people type them, for every country: international and
  national prefixes, extensions, letters, digits of other scripts, `tel:`
  addresses, Italian zeros. A text that cannot be read is a `PhoneNumberError`
  with a reason.
- Numbers are judged: possible or valid, and why not; the type; the region; how
  surely two texts are the same number.
- Numbers are written in E.164, in the international and the national form, in
  RFC 3966, as dialled from another country, as typed, and with a carrier code.
- `PhoneNumberTyping` formats a number while a person types it.
- `PhoneNumberFinder` finds the numbers in a long text.
- `PhoneShortNumber` knows short numbers such as 112, with their cost.
- Optional packages for the place, the carrier and the time zones of a number,
  in the languages of the data.
- An optional package with a field for Spec. It formats while one types and says
  what is wrong.
- The rules of libphonenumber 9.0.46 in a compact form. `scripts/update-data.sh`
  takes the data of another release.
