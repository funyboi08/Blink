# Blink

A fast, typo-tolerant Spotlight alternative for macOS, written entirely in [Blood](https://github.com/anomalyco/blood). It finds apps, files and System Settings, keeps a clipboard history, and holds your screenshots until you decide which to save. The window uses Liquid Glass.

Needs macOS 26 or later on a Mac with Apple silicon (M1 or later).

## Install

Paste this in Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/funyboi08/Blink/main/install.sh | sh
```

It downloads the latest release, checks the file, puts Blink in Applications and opens it. Run it again to update. It doesn't use `sudo` or change system settings; you can read [install.sh](install.sh) first.

Or download `Blink.zip` from [Releases](https://github.com/funyboi08/Blink/releases/latest), open it and drag Blink to Applications. Blink isn't notarized by Apple, so macOS blocks it the first time you open it this way. To allow it, go to System Settings > Privacy & Security and click **Open Anyway**.

**First steps**

- Option+Space opens Blink. For Cmd+Space, first turn off "Show Spotlight search" in System Settings > Keyboard > Keyboard Shortcuts > Spotlight, then quit Blink (Cmd+Q) and open it again.
- macOS asks before Blink can read your folders and clipboard. It may ask again after an update.
- To start Blink at login: `/Applications/Blink.app/Contents/MacOS/blink --login on`
- To send screenshots to Blink: `/Applications/Blink.app/Contents/MacOS/blink --screenshots on`. **Screenshots you don't save are deleted when the Mac restarts.**

**Remove it:** run the last two commands with `off`, quit Blink, then delete it from Applications.

## Screenshots

The files and clipboard items shown here are made-up examples.

**Liquid Glass:** the colours behind the window show through.

<img src="images/glass.png" width="700" alt="Blink over a colourful background, which shows through its glass window">

The rest were taken without a background, so the glass looks black.

**Typos still work:** `safri` finds Safari.

<img src="images/typo.png" width="700" alt="Typing safri in Blink shows Safari first">

**System Settings and files together:** `wallpapr` finds the Wallpaper page first, then matching files.

<img src="images/settings.png" width="700" alt="Typing wallpapr shows the Wallpaper settings page, a folder and two pictures">

**Files:**

<img src="images/files.png" width="700" alt="Typing invoice shows two PDFs and a Word document">

**Calculator:**

<img src="images/calculator.png" width="700" alt="Typing 15% of 200 shows 30">

**Clipboard history and screenshots:** save the ones you want.

<img src="images/clipboard.png" width="700" alt="Clipboard list with a link, a text and two screenshots with Save buttons">

## Why use it instead of Spotlight

| | What Blink does |
|---|---|
| Typos | `safri` and `wallpapr` still find Safari and Wallpaper |
| Short names | `nts` finds Notes and `vsc` finds Visual Studio Code. It works for every app, including ones you install later |
| Order | Apps first, then settings, then files, so the app you want isn't buried |
| Screenshots | They go to Blink's list and the clipboard instead of piling up in a folder. Save the ones you want; the rest are deleted when the Mac restarts |
| Clipboard | Copied text and pictures in one searchable list, one key away (Cmd+4) |
| Speed | About 0.3 to 8 ms per search over 18,000 items, measured on one Apple silicon Mac. Spotlight wasn't measured |
| Privacy | Searching happens on your Mac. Only the web search row opens Google, and only when you choose it |
| Open code | You can read and change how results are ranked |

**Where Spotlight is still better:** contacts, calendar, mail, messages, text inside notes, currency rates, web suggestions and app actions. Blink has none of these. It also uses the index macOS keeps for Spotlight to search inside documents, so leave that on.

The rest of this guide is in Hinglish.

## Keys

| Key | Kaam |
|---|---|
| Cmd+Space | Blink kholo ya band karo (Option+Space bhi chalta hai) |
| Cmd+4 ya side ka gol button | Clipboard history |
| Up / Down | Result chuno |
| Enter | File, folder, app ya settings ka page kholo; hisaab ka jawab ya clipboard ka text copy karo |
| Cmd+Enter | Finder mein dikhao |
| Cmd+B | Jo likha hai use web (Google) par search karo |
| Cmd+C | Path (ya clipboard ka text) copy karo |
| Mouse se drag | Likha hua select karo (double-click: ek shabd, triple-click: sab), phir Backspace |
| Escape | Band karo |
| Cmd+Q | Blink ko poora quit karo |

Kuch search examples: `safri`, `vsc` (Visual Studio Code), `taxes invoice` (folder + file), `report .pdf` (sirf PDF).

Blink home folder, Applications aur iCloud Drive dekhta hai. `~/Library`, hidden files aur `node_modules` jaise folders chhod deta hai.

## Kya-kya search hota hai

| Kya | Example |
|---|---|
| System Settings ke pages | `display`, `wallpaper`, `wifi`, `battery`; chhote naam bhi: `dsply` |
| Settings ke andar ke options | `night shift`, `firewall`, `filevault`, `camera` (permission) |
| Settings, kaam ke naam se | `brightness` Displays, `dark mode` Appearance, `do not disturb` Focus |
| Hisaab | `12*(3+4)`, `15% of 200`, `200+10%`, `sqrt(16)` |
| Units | `10 km to miles`, `72f to c`, `5 kg`, `1 gb to mb` |
| Dictionary | `define report` ya `report meaning` |
| Documents ke andar ka text | 3 ya zyada letters likhkar pal bhar ruko; list ke aakhir mein "Contains ..." |

Settings ki list aur unke search words macOS ki apni files se aate hain. Documents ke andar ki search macOS ke apne index se hoti hai: PDF, Word, Pages, spreadsheet, presentation, text aur Markdown.

Spotlight ki yeh cheezein Blink mein nahi hain: contacts, calendar, mail, messages, notes ke andar ki search, currency rates, aur apps ke actions.

## Search ka order

Pehle apps, phir settings ke pages, phir files aur folders. Settings ka page sabse upar tab aata hai jab uska poora naam likha ho aur us naam ki app na ho. App ka chhota naam bhi chalta hai, aur yeh har app par apne aap lagta hai, baad mein install ki hui par bhi:

- bina vowels: `nts` Notes, `sfri` Safari, `clndr` Calendar
- shabdon ke pehle letters: `vsc` Visual Studio Code

Kuch baatein:

- Ek shabd ke naam wali app pehle aati hai jab uske aakhri ek-do letters hi baaki hon: `find` par Finder (phir Find My), `photo` par Photos (phir Photo Booth).
- Likhe hue naam ki koi cheez na mile, toh default browser mein search karne ki row sabse achhe andaaze ke theek neeche aati hai, aur andaaza bhi na ho toh sabse upar. Warna woh pehli screen ke aakhir mein rehti hai. Search Google par hoti hai.
- Chhote naam se zyada se zyada 3 apps files ke upar aati hain, taaki files chhup na jaayein.
- Poora shabd likho (jaise `test` ya `plan`) aur us naam ki file ho, toh sirf milti-julti app uske upar nahi aati. Jis app ke naam mein wahi shabd ho, woh upar hi rehti hai.

## Clipboard

Pichhle 100 copy kiye hue text yaad rakhta hai, sirf memory mein: Blink quit hote hi sab mit jaata hai. Password managers jo text "secret" mark karte hain, woh save nahi hota.

macOS permission maangega. Baar-baar na pooche, iske liye System Settings > Privacy & Security mein clipboard (paste) wali list mein Blink ko Allow karo.

## Screenshots

Screenshots Downloads ki jagah Blink ki clipboard list mein aate hain, aur naya screenshot clipboard mein bhi copy ho jaata hai (seedha Cmd+V). Copy ki hui pictures bhi yahin aati hain.

- **Save** button ya Cmd+S: woh screenshot Downloads mein save karo
- Enter: dobara copy karo. Cmd+Enter: Preview mein kholo
- Mac restart ya shutdown ke baad, jo save nahi kiye woh **hamesha ke liye delete** ho jaate hain

Tab tak woh `~/Library/Caches/local.blink.finder/Screenshots` mein rehte hain. Screen recordings pehle ki tarah Downloads mein jaati hain.

Wapas sab screenshots Downloads mein chahiye (ya Blink hatana ho) toh:

```bash
/Applications/Blink.app/Contents/MacOS/blink --screenshots off
```

## Login par auto-start

```bash
/Applications/Blink.app/Contents/MacOS/blink --login on
```

Band karne ke liye `--login off`. App ka folder badlo toh `--login on` dobara chalao.

## Spotlight wapas on karna

Sirf Spotlight ka Cmd+Space shortcut band hai. System Settings > Keyboard > Keyboard Shortcuts > Spotlight mein "Show Spotlight search" on karo. Pehle Blink quit karo (Cmd+Q) ya uska login item band karo, warna dono Cmd+Space maangenge. 

## Build

Pehle [Blood](https://github.com/anomalyco/blood) install karo. Phir is folder mein:

```bash
export PATH="$HOME/.blood/bin:$PATH"
blood test
mkdir -p dist && blood build --release -o dist/blink && dist/blink --bundle /Applications
open /Applications/Blink.app
```

Pehle chalta hua Blink band karo (Cmd+Q). Naya build daalne par macOS folders aur clipboard ki permission dobara maangta hai.

## Files

- `index.blood`: files ki list memory mein
- `scan.blood`: disk padhna
- `match.blood`: ek shabd kitna milta hai, typos ke saath
- `search.blood`: poori list mein search aur ranking
- `settings.blood`: System Settings ke pages aur options
- `answers.blood`: hisaab aur units
- `app.blood`, `view.blood`: window ka behaviour aur look
- `motion.blood`: animation ke springs
- `shots.blood`: screenshots ka folder, chhoti photos, save aur safai
- `native.blood`: Liquid Glass, clipboard, dictionary aur document index ke macOS calls
- `main.blood`, `bundle.blood`: app chalana, `Blink.app` banana, login item
- `install.sh`: Terminal se install aur update

## License

[MIT](LICENSE)
