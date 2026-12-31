# Translating the README

No code needed, and you can do it all in the browser.

## Fix a translation

Open the page, such as [Hindi](README.hi.md), press the pencil, make your change and choose **Propose changes**. If you
would rather not, [tell us the better wording](https://github.com/23f3003492/splitcast/issues/new?template=translation.yml).

## Add a language

1. Copy [`README.es.md`](README.es.md) to `docs/README.xx.md`, where `xx` is the
   [language code](https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes).
2. Translate the words. Leave links, file names and emoji as they are.
3. Add your language to the row of names above the first heading of every README.
4. Run `python tools\check_docs.py`. It tells you if a page or a link was missed.

## Words to watch

- **Share** and **Sync** stay in English, because the app itself is in English.
- For Windows' own buttons, such as *More info* and *Run anyway*, use the exact words Windows shows in your language.
- Write the way you would tell a friend. Short and natural beats word for word.
