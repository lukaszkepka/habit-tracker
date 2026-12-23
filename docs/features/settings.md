# Description

Allows to change how the whole application works. It's opened with the settings icon in the top menu (see ui_scaffold.md), as a separate screen with a back arrow.

Rules for all options:
- A change is applied immediately, there is no "Save" button.
- The options are stored on the device and kept after the app is closed.
- If saving fails, the previous value stays selected and a message is displayed.

# Options

## Language

Dropdown picker with the languages of the app, each displayed as a flag and a name. One of them is always selected:
- English (flag of the United Kingdom)
- Polski (flag of Poland)

The names are always displayed in their own language, so the user can find them also when the app is in a language he doesn't know.

Until the user picks a language, the app follows the language of the device. If the device uses a language other than English and Polish, the app is in English. After picking, the language of the device doesn't matter.

The selected language applies to:
- All texts of the app, including messages, validation errors and the texts for screen readers
- Names of the days and months, and the date and time pickers
- Notifications. The ones already planned are changed to the new language too

It doesn't apply to:
- Texts entered by the user: names, descriptions and units of the habits, and notes
- Technical details displayed below the error messages

The other feature files quote the English texts.

## Further options

There are no other options yet. Each new one gets its own section above, and follows the rules for all options.
