# While a person types

## A field for Spec

Load the group `Spec`. `PhoneNumberFieldPresenter` formats the number while a
person types it, and says below the field what is wrong.

```smalltalk
PhoneNumberFieldPresenter new
	region: 'FR';
	whenNumberChangedDo: [ :number | number ifNotNil: [ Transcript show: number e164; cr ] ];
	open
```

Put it in a form as any other presenter:

- `number` answers the `PhoneNumber`, or nil when the text is not a valid one.
- `number:` shows a number, and `text:` shows a text. The field then has the
  number that it was given. So a number of another region is shown with its
  country code, and a long extension with `ext.` before it.
- `check` shows the problem and answers whether there is none. A form sends it
  before it accepts what the person typed. An empty field has no problem: the
  form decides whether it needs a number.
- `problem` answers the reason, one of those of
  [Using phone numbers](usage.md#judge).

A number is too short during nearly all the time it takes to type it. So the
field shows a problem at once only when more digits cannot repair it. It shows
the others when the person leaves the field, or when the form sends `check`.

The sentences are in English. Give a block for another language. It takes the
reason and answers a sentence, or nil to keep the English one:

```smalltalk
PhoneNumberFieldPresenter new
	region: 'FR';
	explainWith: [ :problem | problem = #tooShort ifTrue: [ 'Il manque des chiffres.' ] ];
	yourself
```

The cursor stays beside the digit after which it was, also when a person inserts
or removes digits in the middle. A valid number that is pasted is shown in its
usual form. A text of more than 250 characters is not formatted: the field says
that it is too long.

## Without Spec

`PhoneNumberTyping` is in `Core`. It takes one character after the other, and
answers the text to show after each:

```smalltalk
| typing |
typing := PhoneNumberTyping region: 'US'.
'6502530000' asArray collect: [ :each | typing type: each ].
"#('6' '65' '650' '650-2' '650-25' '650-253' '650-2530' '(650) 253-00' '(650) 253-000' '(650) 253-0000')"
```

The text can change its form as more digits come, as above. A character that is
no digit, or a digit too many, stops the formatting: the text is then what the
person typed.

`typeAndRemember:` marks a place, and `rememberedPosition` says where this place
is in the text to show. A field uses them to put its cursor back. `reset` starts
another number.
