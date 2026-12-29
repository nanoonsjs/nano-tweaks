// MusicPill 1.9 - made by nano
// 1.9: public release of 1.8.1 + 1.8.2
// 1.8.2: minimizing / expanding is smooth: the glass shrinks together with the buttons (they showed outside it), the circles' icons fade in once the circles have formed
// 1.8.1: after a short pull the pill bounces when the drop has gone back in, not before
// 1.8: the liquid drop is real liquid glass melting out of the pill; slower Dynamic Pill close with an instant bounce
// 1.7.18: the Dynamic Pill closes slower; the pill bounces the moment the drop lands in it, no delay
// 1.7.17: the liquid drop's neck flows into the pill (no more pill rim line under the neck)
// 1.7.16: back to the 1.7.6 liquid drop (the pill keeps its own glass while you pull, no white border)
// 1.7.6: while you pull, the pill keeps its own LiquidAss glass (clear or tinted, as set there); only the neck and drop are drawn by the shader; no white outline
// 1.7.5: the liquid drop's glass was much darker than the pill's; now it's as light
// 1.7.4: the liquid drop uses the same glass settings as the pill (blur, tint, refraction, color split, shine), so it doesn't go clear while you pull; sharper refraction and a juicier neck
// 1.7.3: the liquid drop glass was drawn upside down (above the pill); now it rises out of the pill
// 1.7.2: the liquid drop is one piece of real liquid glass: pill, neck and drop melt together (smooth union) and bend the light along the whole shape
// 1.7.1: the glass always follows LiquidAss (NanoGlass isn't needed)
// 1.7: Pill Glass slider removed: the pill, drop and buttons use LiquidAss's own glass (its blur setting applies); follows NanoGlass's Liquid Glass switch
// 1.6.9: bug fixes
// 1.6.5: Pill Glass uses real liquid glass (Metal, ported from LiquidGlassKit); the real pill no longer hands its glass to LiquidAss
// 1.6.4: Pill Glass: clear = the tab bar's own glass (copied live), tinted = the usual pill
// 1.6.3: real-looking glass (tilt reflections, vivid colors through it, thickness) and the pill sits lower
// 1.6.2: Pill Glass redone: clear liquid glass like the tab bar (lens + bright edge), live preview in Settings, minimized pill too
// 1.6.1: Pill Glass slider in Settings, from really clear glass to tinted glass
// 1.5.10: the drop can be pulled up anywhere along the pill's top edge, right out to the ends
// 1.5.9: pulling past the drop's height limit opens it right away (letting go still opens it too)
// 1.5.8: no preview; the drop follows your finger up to a height limit and opens when you let go
// 1.5.7: pulled all the way up, the drop becomes a preview of Insights; let go and it opens
// 1.5.6: the drop starts as a soft bump that rises into a drop on a pinching neck; it only opens once the drop is big
// 1.5.2: faster, smoother liquid open/close
// 1.5.1: Dynamic Pill opens as liquid out of the drop and closes back into a drop that's sucked into the pill; Back button in Sleep Timer
// 1.5: settings demo shows the liquid pull
// 1.4.11: the liquid drop is one piece with the pill's glass (dark glossy, light mode too), springy and wobbly; the Dynamic Pill opens out of the drop
// 1.4.10: the liquid drop is the pill's glass; letting go opens it, pulling high opens it
// 1.4.9: liquid pull-up to open the Dynamic Pill; no splash while paused
// 1.4.8: splash shows PAUSED / stops its wave when paused; minimized pill squishes as the splash goes back in
// 1.4.7: player close lands on the pill's real spot (no small/high pill for half a second); Dynamic Pill closes normally, then fades into the real pill with a bounce
// 1.4.6: player close rebuilt (no jump up after), Dynamic Pill fades out as it closes, Song Change Splash shows right away + new look when the pill is minimized, settings demo shows the splash
// 1.4.5: the pill no longer shows behind the Dynamic Pill
// 1.4.4: the pill's spot is locked (no more resizing by itself, no grow while scrolling); Dynamic Pill closes on one real spring every frame; smoother player close
// 1.4.3: Dynamic Pill close/pull-down is one continuous morph: contents shrink and cross-fade into the pill, outline melts away
// 1.4.2: pill no longer changes size after leaving Music and coming back; new open/close morphs; pill settles in when you come back
// 1.4.1: Smooth Lyrics in landscape: every frame, glide, karaoke fill, depth + soft focus, breathing ••• in breaks, ± timing nudge per song
// 1.4: release (hold to peek, song splash, share card, landscape lyrics layouts, favorite, Up Next)
// 1.3.9: landscape: swipe right = next / left = back (setting to reverse), Hide Home Bar setting, no double-tap favorite through it, Favorite star, Up Next next to lyrics
// 1.3.8: landscape: gone when you go Home (no stuck view), Insights hides AirPlay / Insights buttons, even volume row, "Big Cover With Lyrics" (tap cover = play / pause, swipe = change song)
// 1.3.7: landscape: animated icons, reactive volume icons, lyrics centered, volume row centered, AirPlay up top, small volume knob
// 1.3.6: no ... in Insights; hold to peek wins over Music opening the player; splash: comfortable size, follows the pill when it minimizes / expands, tap opens the player
// 1.3.5: hold the pill to peek (cover, live lyric line, time), song change splash (switch), share card + Music's menu in Insights
// 1.3.4: Dynamic Pill closing redone: top comes down first, sides pull in with a tiny squish, pull it down with your finger
// 1.3.3: closing the Dynamic Pill uses a fresh picture of the pill (art and text no longer drop into place after)
// 1.3.2: the pill is never hidden under the Dynamic Pill (no half-second jump after closing)
// 1.3.1: Dynamic Pill opens from where the pill is under your finger, contents in at once, one quick spring; closes in one spring and lands with no fade
// 1.3: release (Dynamic Pill, landscape player with lyrics, new settings, new icon)
// 1.2.88: island always starts and lands exactly on the pill (one spring, no stretched picture); settings page redone with a header and a Dynamic Pill demo
// 1.2.87: tap outside the island closes it (crashed before), smaller swipe stretch
// 1.2.86: swipe jelly and touch light now play on the pill you see (they played on Music's invisible bar under it)
// 1.2.85: island closes smoothly back to the pill, scrolling Insights no longer shrinks the pill, Sleep Timer morphs out of the island
// 1.2.84: pill no longer grows after landscape; landscape uses plain icons, timed lyrics on the right with controls kept, top buttons hide with Insights; swipe up grows the pill into Insights like the Dynamic Island
// 1.2.83: landscape v2 - Music really turns (home bar along the bottom, no status bar), lyrics button, glass control capsule, normal AirPlay icon, still background with Increase Contrast
// 1.2.82: landscape player (turn the phone: cover left, glass controls right, colors from the cover, Insights in two columns), smaller pill on Library
// 1.2.81: jelly bounce after a swipe always shows (flicks on a skip, wobbles home); no second star after lyrics / queue
// 1.2.80: menu grows from the pill with the glass filling in and melts back into it, glass touch light on the pill, pill 4.5pt lower, Up Next row removed
// 1.2.79: menus grow out of the pill and go back into it; the 3s wait after closing the player is gone
// 1.2.78: the pill follows your finger (sideways = skip with jelly, up = glass menu), hold = Music's song menu, tap opens the player (no swipe up), new Insights, live waveform
// 1.2.77: Hold the Pill (glass menu: Up Next, Sleep Timer, Music Insights), Waveform on the cover, jelly bounce on the pill swipe
// 1.2.72-1.2.76: LiquidAss compatibility (its glass wins where both draw, menus keep our layout, pill keeps its size)
// 1.2.71: the artist page's own About and its gray background are left as they are; the "i" About sheet stays
// 1.2.70: stopped moving the artist page's sections by hand (broke the header); the old About is collapsed through the page's own layout instead
// 1.2.69: the old About stays gone (also when Music swaps its views) and the page end no longer jumps; the About sheet keeps the artist name
// 1.2.68: the old About no longer flickers back while scrolling (re-hidden right after Music lays out the page); no gray panel behind Similar Artists
// 1.2.67: About works on Music's stacked artist page (sections in one scroll view): reads About / From / Born / Genre, hides that section and pulls Similar Artists up
// 1.2.66: About reads the artist page's main list (it was reading a small list inside the header)
// 1.2.65: About reading also tries spoken labels and text layers; more debug
// 1.2.64: About sheet finds the artist page's list another way (it wasn't found before)
// 1.2.63: About sheet reads Music's text better and finds the header photo inside layers; keeps checking the page so the bottom About is removed
// 1.2.62: artist pages get an "i" button left of Play that opens an iOS 26 About sheet (photo, name, From / Born, Genre, About); the About part is taken off the bottom of the page
// 1.2.61: removed Animated Tab Icons
// 1.2.59: Up Next Preview is off by default; settings label is "Up Next Duration"
// 1.2.58: Up Next is smaller (and smaller than the pill when minimized); pulling it up barely stretches
// 1.2.57: Up Next shows for every song (an old queue answer pointed at the song already playing), and tries again if it found nothing
// 1.2.56: Up Next re-sends Music's own player request asking for the songs after the playing one
// 1.2.55: Up Next reads the queue from Music's own player answers (already loaded), not a new request
// 1.2.54: Up Next asks for the queue songs' details (the answer was empty without them)
// 1.2.53: Up Next reads the queue answer another way (walks every item), more debug
// 1.2.52: Up Next finds the next song for every song (asks the way Music's queue screen does), new setting for when it shows (5-20 seconds before the end); Pin to Search removed
// 1.2.51: Up Next shows the song name (the "E" badge was read instead), pops out of the pill as a liquid drop, follows the pill when it minimizes / expands, and drops back into it when you pull it away; Pin to Search uses the pill's song if needed
// 1.2.50: fixed Music freezing when opening the queue (Up Next no longer asks Music's player; it reads the queue page, with covers); pins debug
// 1.2.49: "Up Next" capsule grows out of the pill 10s before a song ends (tap to skip, swipe away); pin songs to Search from the player's ••• menu, they show as glass chips on top of Search (tap to find, hold to unpin)
// 1.2.48: the X circle lines up with the search field (its own centered xmark) and has the same jelly press as the bottom circles
// 1.2.47: X centered in its circle and level with the search field; Apple Music / Library switch a bit lower
// 1.2.46: search field and X are bigger (46pt) with more space between them, like iOS 26
// 1.2.45: the liquid neck fades out when you let go instead of vanishing
// 1.2.44: a pressed circle no longer slides over the pill; it stops just short and the liquid neck joins them seamlessly
// 1.2.43: the liquid neck only fills the space between the circle and the pill (no more darker half circle over them)
// 1.2.42: pressing a circle next to the minimized pill joins them with a smooth liquid neck (curved in at the middle, iOS 26), following the bounce live
// 1.2.41: another app playing (YouTube...) no longer shows in the pill, and the pill buttons control Music; squishing a circle into the pill joins them with a liquid glass neck that snaps when you let go
// 1.2.40: removed the favorite stars in search
// 1.2.39: search stars read rows another way (their text views and spoken descriptions)
// 1.2.38: the pill says "Not Playing" when Music opens until something plays; search stars read the rows properly
// 1.2.37: favorite stars in search sit in the left margin (iOS 26) and also mark favorited songs; better row reading
// 1.2.36: holding an artist shows a small iOS 26 card (round photo, name, chevron) with Favorite / Share side by side; favorited artists get a star next to their name in search
// 1.2.35: minimized pill: tapping or swiping up where the big pill used to be no longer opens the player (only the small pill does)
// 1.2.34: album color glow updates the Home / Search circles of the minimized pill right away; Album Color Glow and Double-Tap Cover to Favorite are off by default
// 1.2.33: Album Color Glow (the pill and its circles take a soft tint of the album cover's color) and double-tap the player cover to favorite the song with a star burst
// 1.2.32: artist page star has a haptic and shows the "Favorited" capsule; Play Next / Play Last show the same small capsule instead of the big box; capsules are frosted white in light mode
// 1.2.31: the Home / Search circles next to the minimized pill get the same frosted white glass in light mode
// 1.2.30: the bottom pill in light mode is frosted white glass with a soft rim and shadow (no more dark glass); album cover on the pill is a bit smaller
// 1.2.29: fixed Music freezing when opening the queue after a title swipe (skips now use the lock screen commands), and the swipe only listens to touches on the title
// 1.2.28: title swipe is faster and bounces into place like iOS 26 (slight squish while dragging)
// 1.2.27: title swipe reads where your finger went down correctly
// 1.2.26: title swipe really gets the touch now (it was checking the wrong window)
// 1.2.25: title swipe listens on the whole window (it never got the touch before)
// 1.2.24: title swipe fixed (the player's own scroll gesture was taking it first)
// 1.2.23: swipe the song title on the player left for the next song or right for the previous one (the title follows your finger); new setting "Swipe Title to Skip"
// 1.2.22: Animated Album Covers is off by default (turn it on in MusicPill settings)
// 1.2.21: no more wrong animated covers: covers are no longer guessed from the album page's song list (it also lists other albums), a tie only happens when you press Play / a song on that same album page while it's on screen. Saved covers are cleared once more.
// 1.2.20: animated covers made safer and lighter: the cover video pauses when the player is closed or Music is in the background, an expired saved cover is forgotten instead of showing black, text reading never touches freed objects, fewer page scans, and memory is freed on low memory
// 1.2.19: a song that changes by itself (autoplay / next song) no longer takes the previous album's animated cover; a cover is only tied to an album when you tap Play or a song on that album's page. Old saved covers are cleared once.
// 1.2.18: new setting "Animated Album Covers": a cover found once is saved and plays in the player every time after; turning it off deletes the saved covers
// 1.2.17: animated album covers play in the player again (the album title is read better, and hitting Play on an album page ties its cover to that song)
// 1.2.16: dark mode switch titles stay (the title segments were being hidden as
//         if they were backgrounds).
// 1.2.15: Library title always shows (switch laid out again after narrowing),
//         glass switch in dark mode too, faster drop animation.
// 1.2.14: both Apple Music / Library titles show (plain colour per mode), the
//         switch leaves as a liquid drop into the X and comes back out of it.
// 1.2.13: light mode: frosted glass with a visible rim and soft shadow, back
//         button no longer dark, queue bar white with Increase Contrast, search
//         switch drawn by iOS (both titles show), liquid drop on tapping search.
// 1.2.12: Apple Music / Library switch in light mode: white selected pill on a
//         faint grey track (was black).
// 1.2.11: fixes the crash on launch in 1.2.9/1.2.10 (the light/dark glass colour
//         called itself forever).
// 1.2.10: fixes 1.2.9 freezing / closing Music (light-mode colours were re-set
//         in a loop).
// 1.2.9: Player Colors setting (Automatic / Pink / White); light mode: clear
//         frosted glass with dark icons, readable text, light status blur.
// 1.2.8: follows Increase Contrast: off = white star, Music's own artist colour,
//         see-through queue pill row; on = pink accents, black row (as before).
// 1.2.7: hooks on Music's own button classes retry until they exist (cold start
//         after a reboot).
// 1.2.6: animated cover stops when the next song is from another album (song
//         info refreshed while the player is open, old video dropped on change).
// 1.2.5: animated cover also matched by the playing song's title on the album
//         page; Lossless badge back to Music's own (no glass).
// 1.2.4: animated cover matched to its album by the header text Music draws
//         itself (no labels after a reboot meant no match).
// 1.2.3: animated cover: only the album's own header video is taken (a music
//         video tile elsewhere was picked before), remembered per album.
// 1.2.2: an album / artist share button no longer stays behind on Library.
// 1.2.1: player ••• / Lossless / album download found by symbol and text too
//        (VoiceOver labels are empty after a reboot, which broke them).
// 1.2.0: public release: package id com.nano.musicpill (replaces com.user.musicpill).
// 1.1.1: rootless and rootful packages kept apart (1.1.0 published the rootful one by mistake).
// 1.1.0: release build: arm64 + arm64e (every iPhone that runs iOS 16), rootless
//        and rootful packages, works on iOS 15.0 - 16.x.
// 1.0.48: the account picture was taken for an album's download button and
//         hidden for good; our own buttons are skipped and un-hidden now.
// 1.0.47: account picture drawn by its own image view (UIKit cleared the
//         button's image after other pages), kept in front, debug line.
// 1.0.46: account picture / Edit come back after returning from an album.
// 1.0.45: zoom page transition turned off (back to the normal slide).
// 1.0.44: iOS 26 zoom: tapping an album / playlist / song tile grows its page
//         out of the tile (back shrinks it into the tile) instead of iOS 16's
//         side slide; picture / Edit leave the bar the moment a page opens.
// 1.0.43: Library's Edit/Done text made clear at the source (no flash at all).
// 1.0.42: closing always lands at the bottom pill (a stale frame sent it up).
// 1.0.41: no frame of the player after swipe-down close, Music's Edit/Done is
//         hidden inside the bar's layout pass (no flash when tapping Edit).
// 1.0.40: closing the player animates into the bar when it's expanded too (it
//         vanished in one frame), a paused song after launch isn't "Not Playing".
// 1.0.39: Library glass Edit always shows (Music's Edit found by position, only
//         ours takes taps), nothing opens when tapping the bar with Not Playing.
// 1.0.38: queue History visible again (pills step aside while it's open),
//         Library glass Edit shows before editing too (Apple's untitled item).
// 1.0.37: queue pills stay when scrolling up into history (no flicker back to
//         Music's), star / ••• placed every frame and hidden until placed,
//         Library: Edit is a glass checklist circle left of the picture, both
//         pop away / jelly back on scroll.
// 1.0.36: queue pills placed right under the song row and the list slid just
//         enough below them, no glass ever on the player's •••.
// 1.0.35: queue pills sit under the song row again (list content inset instead
//         of moving the list), Lossless glass only while the badge shows.
// 1.0.34: player star closer to •••, ••• as big as the star, title/artist fade
//         out before the star, star follows ••• every frame (lyrics, queue).
// 1.0.33: full player: favorite star left of ••• (pops + sparks when on),
//         ••• without its circle, artist name in Music's pink, Lossless badge
//         on liquid glass.
// 1.0.32: motion cover runs while the player is open (it wasn't being checked
//         then), album matched by accessibility text / page title too.
// 1.0.31: player artwork found by any picture-holding square view; motion
//         status shown in the player's debug box.
// 1.0.30: motion cover looked for across the whole album page (+ debug of
//         any video layers seen).
// 1.0.29: no black box behind the album buttons on animated covers; animated
//         album cover plays on the full player's artwork (when that album's
//         page has shown it).
// 1.0.28: account picture smaller, liquid pop out / wobble back in.
// 1.0.27: artists without a photo: the page moves down so the centered name,
//         play and star sit below the top buttons instead of under them.
// 1.0.26: account picture back on Search (a wrong check hid it), and also on
//         Library, Radio and Browse.
// 1.0.25: switch back to its rounded look (no stretching; plain dark selected
//         pill, no gray rim), account picture hidden while searching.
// 1.0.24: selected Apple Music/Library pill fills its half (no gray rim),
//         account picture remembered for launch and hidden the moment the
//         Search page scrolls.
// 1.0.23: account picture fully visible and a fixed size, Apple Music/Library
//         switch has no outline and bounces when switched.
// 1.0.22: switch animation only while searching; it's now the bottom bar's real
//         liquid glass flowing into / out of the search field with the same
//         squeeze + wobble; collapsed tab icon at full size; the circle icons
//         fade at once when the bar expands.
// 1.0.21: Apple Music/Library switch has no fill behind it; hiding is a glass
//         drop that flows up into the search field (which gulps it), and
//         drops back out and spreads into the switch at the top.
// 1.0.20: Apple Music/Library switch narrow and centred, hides the moment the
//         list scrolls (squash + pulled up into the search bar, jelly back
//         at the top), account picture from a plain image bar button too.
// 1.0.19: artist fade covers the photo's last line again (8pt), search bar
//         styled on every tick (was square on first open), X centred and
//         smaller, Apple Music/Library a proper rounded glass switch that
//         fades away when the list scrolls and comes back at the very top.
// 1.0.18: artist fade ends at the header's real bottom (no black band when
//         scrolling), search field back to Apple's height as a glass capsule,
//         "Apple Music | Library" glass capsule switch, Cancel is a round glass
//         X, account picture looked up more ways.
// 1.0.17: artist header fade runs solid black past the photo (no light line),
//         softer status blur, Search page: capsule glass search field, title a
//         bit higher, account picture on the right, no "Browse Categories",
//         rounder category cards.
// 1.0.16: artist header lives in the page's header cell and is removed when the
//         page goes away (it stayed on Search after going back).
// 1.0.15: favorite state read right (star.circle.fill), Music's hidden play no
//         longer takes taps (it started radio), side name hidden by position.
// 1.0.14: our own back button (Music's icon vanished while scrolling), top
//         buttons a bit lower, permanent soft blur behind the status bar,
//         Music's side artist name hidden (attributed label).
// 1.0.13: artist header found again (1.0.12's check was too strict).
// 1.0.12: debug box moves with a two-finger drag; Music's own artist name hidden
//         wherever it is; only the header play button inside the page is taken
//         over (not the small one in the top bar, which made a 2nd copy); star
//         icon drawn above its disc.
// 1.0.11: artist look only on Music's artist header (never the player/lyrics);
//         artist name falls back to the page title when it isn't a label.
// 1.0.10: artist name = the big label level with the play button (not "Similar
//         Artists"), header hidden the moment its play button exists, star disc
//         fixed (was a big square), Music's own circles cut away on moved icons.
// 1.0.9: icons moved by their own transform (Music resets its buttons) so back
//        and share/••• line up, smaller share icon, lighter steady glass, no bar
//        background or small title on any page, artist page: name found across
//        the page, no "i" button, star uses Music's own favorite star.
// 1.0.8: top glass is a steady dark disc (no smear while scrolling), ••• icon
//        itself is moved so the capsule is even, list rows scrolling under the
//        top no longer get glass / hidden chevrons, artist detection widened.
// 1.0.7: share button works (it was outside its parent so taps never landed),
//        back circle and share/••• capsule placed like iOS 26, artist page in
//        the iOS 26 look (centered name, big white play, favorite star with a
//        burst, share/••• capsule, rounded latest-release card with a + circle).
// 1.0.6: no freeze when opening an artist / Show Complete Album (layout work is
//        queued, share button belongs to its own page), one glass on back, no
//        gray bar background on album pages, bigger •••, page tinted white.
// 1.0.5: Apple's album buttons are taken over inside Music's own layout pass
//        (never drawn), share taps no longer land on Music's download button,
//        plus (add to library) shows in the row with an "Added to Library"
//        toast and a smooth morph into the download arrow, iOS 26 sizes.
// 1.0.4: ••• glyph shows (Music's blur inside it is turned off, not masked),
//        share + ••• share one glass capsule, share builds the ••• menu and runs
//        its Share action, the row circle draws the download state itself
//        (arrow, live progress ring, checkmark), top download fully hidden,
//        P3 red detected.
// 1.0.3: album top bar: the glass sits behind the button (the ... icon shows),
//        Music's download button stays in the row circle through every state
//        (arrow, progress, checkmark), a share circle replaces it top right,
//        and red text is found and turned white on the album page itself.
// 1.0.2: album top buttons are found by their icons (they aren't always
//        controls), red text also caught in attributed text and buttons, and
//        a "float:" debug line shows what was found.
// 1.0.1: album page top buttons (Music's floating back / download / ... over
//        the artwork): back and ... in 44pt liquid glass circles with jelly,
//        the download button moves into the album row's right circle (live
//        progress), and Music's red artist name / "Show Complete Album" are white.
// 1.0.0: the Favorited / Unfavorited pop-up is the small iOS 26 one: a glass
//        capsule above the pill with a small star (filled) or crossed-out
//        star and the word, instead of Music's big square.
// 0.9.9: the top-row tile fix now runs on every view class of the menu (the
//        tiles aren't collection cells), bigger icons with the title centered
//        under them; the "Loved" / "Unloved" pop-up says "Favorited" /
//        "Unfavorited" with a star.
// 0.9.8: the menu's top-row tiles are laid out by us (icon centered on top,
//        title centered under it, sized to fit), and menu text uses the
//        iOS 26 look (17pt regular, tiles 15pt).
// 0.9.7: menus (the ... button) no longer count as "the player is open"
//        (no fake open animation / pill hiding), and song menus get the iOS 26
//        look: a top row of Download, Favorite and Share; Love is now Favorite
//        (star) and Unlove is Undo (crossed-out star).
// 0.9.6: slow scrolls collapse / expand like iOS 26: tiny per-frame movement
//        now counts, it triggers after ~40pt of travel in one direction, and
//        a change asked for during the anti-flicker pause is applied right
//        after it instead of being dropped.
// 0.9.5: 3-second hidden cooldown on opening the player (after it opens or
//        closes, the pill ignores taps), jelly on the two glass circles, and
//        the left circle takes you to the tab it shows (Library, Home...).
// 0.9.4: the pill and circles use the same glass as your tab bar (its own
//        blur effect is copied), and the search circle always does the same
//        thing: running animations are cleared first, it grows from a dot at
//        the bar's right end, and quick back-and-forth scrolls are ignored.
// 0.9.3: closing keeps the player's shape (scales down and folds into the
//        pill instead of squashing), Music's own swipe-down is switched off
//        everywhere on the player, and nothing else can close it mid-drag.
// 0.9.2: no flash of the full player when a swipe-down closes it (the player
//        is hidden before its size is reset, not after).
// 0.9.1: swipe-down to close follows your finger (the player slides, shrinks
//        and rounds its corners with the drag), then glides into the pill
//        from where you let go with your flick's speed, or springs back up.
// 0.9.0: our own closing animation: Apple's player-close transition is skipped
//        and the player shrinks straight into the glass pill.
// 0.8.9: undo 0.8.8's hiding of Music's bar container (Music reuses it for the
//        player transition: hiding it could hide the player and crash Music).
//        The pill-grow open animation stays; it only runs once per opening.
// 0.8.8: the player grows out of the pill (a copy of the pill swells to full
//        screen and fades as the player comes up), and Music's gray bar
//        container is hidden along with its bar.
// 0.8.7: the pill comes back as soon as the player starts closing (covers
//        Music's gray closing bar), and its blur glass is rebuilt every time
//        it reappears (iOS stops drawing a blur that was hidden mid-transition).
// 0.8.6: no old-bar flash when the player opens (Music's bar stays hidden,
//        our pill fades out as a snapshot), real blur glass matching the tab
//        bar again (blur views are never faded now), and the pill keeps the
//        last song instead of flashing "Not Playing".
// 0.8.5: tapping the pill opens the player: Music's own bar stays under our
//        pill (invisible via an empty mask, so it still gets touches) and our
//        pill only keeps its play / next buttons; when collapsed, Music's bar
//        moves under the small pill. Swipes reach Music's bar the same way.
// 0.8.4: iOS 26 scrolling title in the pill (pause, glide left with a copy
//        following, faded edges), tapping the pill opens the player again
//        (more ways to reach Music's own tap, result in debug).
// 0.8.3: our pill is used in both states (artwork, title + E, artist, play,
//        next), so the bar looks like iOS 26 expanded too; glass no longer
//        disappears (no fading of blur views); swipe left / right on the pill
//        skips in both states; on the Search tab the left circle shows the
//        last other tab (Library) and the search circle turns red.
// 0.8.2: no freeze: the collapsed pill reads song info from MediaRemote in the
//        background instead of asking Music's player on the main thread.
// 0.8.1: collapsed row redone: our own iOS 26 pill (artwork, full-size title
//        with the E badge, artist, play) instead of shrinking Music's bar,
//        circles sized / spaced like iOS 26, the search circle no longer
//        blows up, and a more liquid morph (stretch, overshoot, settle).
// 0.8.0: iOS 26 tab bar collapse. Scrolling down squeezes the tab bar into a
//        glass circle (current tab), Search splits off into its own circle,
//        and the pill drops into the row between them (skip button hides).
//        Scrolling back up / tapping the circle melts it all back out.
// 0.7.4: queue pills, new method. The queue list is slid down 54pt (transform)
//        and the pills fill the space at its top. Music's own scroll math is
//        untouched, so nothing can end up under the pills; the list's bottom
//        54pt is trimmed (mask + touch area) so it never covers the controls.
// 0.7.3: queue pills are trimmed at the list's top edge (slide under the song
//        info instead of over it), Music's auto-scroll is corrected so the
//        pills show when the queue opens, and Repeat One is read from Music's
//        own repeat button icon.
// 0.7.2: queue pills sit between the song info and "Continue Playing" (made
//        with the table's section-header top padding, so Music's own
//        scrolling can't push the song under them) and have a solid background.
// 0.7.1: iOS 26 queue: shuffle / repeat / autoplay as a pill row above
//        "Continue Playing" (54pt band made with the list's top inset), round
//        queue button (it's 28pt, too small for 0.7.0's check).
// 0.7.0: full player queue: "Playing Next" -> "Continue Playing", round queue
//        button, and a debug map of the player screen to build the iOS 26
//        shuffle/repeat/autoplay row next.
// 0.6.5: normal pill another 4% bigger (about 6% over Small); dragging the page
//        down (finger moving down) grows it 10% more, dragging up returns it
//        to normal. Reversed from 0.6.4, and no reset at the top.
// 0.6.3: no flash of the old Play/Shuffle when an album opens. They're hidden
//        the moment they appear and the new row is built right away, instead
//        of waiting for the next 1/4-second check.
// 0.6.2: the row's right circle shows Music's real download control live
//        (arrow, download progress, checkmark) via a portal view; back-button
//        glass sits behind the chevron, 34pt like iOS 26, off the screen edge.
// 0.6.1: no more flicker. Music's resets of the buttons we replace/clear are now
//        blocked when they happen (hooks) instead of corrected 4x a second, and
//        the top glass is attached to the buttons so it moves with them.
// 0.6.0: scrolling song title in the pill; iOS 26 style album/playlist buttons
//        (shuffle circle, white Play, download circle); glass top buttons.
// 0.5.3: shrink/round the bar's INNER content view instead of its container.
//        Music keeps resetting the container's transform after the full player
//        closes, so forcing it there made it flicker. Plus a back-off if
//        anything still fights over the size.
// 0.5.2: pill is always Small (size setting removed) and is forced back to Small
//        after the full player closes, even when Music leaves its own transform on it.
// 0.5.1: pill stays small after closing the full player; see-through background always on.
// 0.5.0: pill size setting (Normal / Compact / Small) and swipe left/right on
//        the pill for next/previous track.
// Apple Music only.
//  1. "Listen Now" tab -> "Home" with a house icon.
//  2. Now-playing bar -> rounded floating glass pill (iOS 26 style).
//     Only corner radius + transform on the bar; never its frame. All work runs
//     after the layout pass, so it can't loop.
//  3. Hides the shared gray blur behind the now-playing bar and tab bar
//     (PaletteContainerView's UIVisualEffectView) so the gap is see-through.
//  4. Debug overlay listing what it found near the tab bar.
//
// Settings: Music is sandboxed and can't read our prefs through cfprefsd, so
// the switches did nothing in 0.3.0. We now read the plist file directly
// (Dopamine keeps tweak prefs under /var/jb) and fall back to cfprefsd.
#import <UIKit/UIKit.h>
#import <CoreMotion/CoreMotion.h>
#include "../shared/LGCompat.h"
#include "LiquidGlass.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#import <dlfcn.h>
#import <objc/message.h>
#import <MediaPlayer/MediaPlayer.h>
#import <AVFoundation/AVFoundation.h>
// Light mode: clear frosted glass with dark icons; dark mode: dark glass, white icons.
static UIColor *Dyn(UIColor *light, UIColor *dark) {
    return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *tc) { return tc.userInterfaceStyle == UIUserInterfaceStyleDark ? dark : light; }];
}
static UIColor *GlassIcon(void) { static UIColor *c; if (!c) c = Dyn(UIColor.blackColor, UIColor.whiteColor); return c; }
static UIColor *GlassIconDim(void) { static UIColor *c; if (!c) c = Dyn([UIColor colorWithWhite:0 alpha:0.55], [UIColor colorWithWhite:1 alpha:0.62]); return c; }
static BOOL HighContrast(void);
// Light mode glass needs a visible rim and shadow (white on white disappeared).
// Applied each pass: CGColors don't follow light / dark on their own.
static void MPGlassAny(UIView *g);   // 1.6.7, below
static void GlassEdge(UIView *g) {
    if (!g) return;
    if (MPLGClass()) { MPGlassAny(g); return; }
    BOOL light = g.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark;
    NSNumber *was = objc_getAssociatedObject(g, @selector(traitCollection));
    if (was && was.boolValue == light) return;
    objc_setAssociatedObject(g, @selector(traitCollection), @(light), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    g.layer.borderWidth = light ? 0.8 : 0.75;
    g.layer.borderColor = (light ? [UIColor colorWithWhite:0 alpha:0.10] : [UIColor colorWithWhite:1 alpha:0.18]).CGColor;
    g.layer.shadowColor = UIColor.blackColor.CGColor;
    g.layer.shadowOpacity = light ? 0.10 : 0;
    g.layer.shadowRadius = 10; g.layer.shadowOffset = CGSizeMake(0, 3);
    if (light && g.clipsToBounds && !g.subviews.count) g.clipsToBounds = NO;   // plain fills: let the shadow show
}
static UIColor *GlassFillDyn(void) { static UIColor *c; if (!c) c = Dyn([UIColor colorWithWhite:1 alpha:0.58], [UIColor colorWithRed:0.16 green:0.16 blue:0.17 alpha:0.94]); return c; }
static UIView *GlyphIn(UIView *v, int depth);

// UIKit's private live-mirror view: draws another view's current contents
// (including its animations) somewhere else.
@interface UIView (MPPortal)
- (instancetype)initWithSourceView:(UIView *)source;
@end

#define DOM CFSTR("com.user.musicpill")
#define DOM_NS @"com.user.musicpill"
#define NOTIFY CFSTR("com.user.musicpill/prefschanged")
#define DEBUG_TAG 0x4D504442
#define GLASS_TAG 0x4D50474C
#define MARQUEE_TAG 0x4D504D51
#define ROW_TAG 0x4D50524F
#define NAVGLASS_TAG 0x4D504E47
#define FLOATGLASS_TAG 0x4D50464C
#define SHARE_TAG 0x4D505348
#define PORTAL_TAG 0x4D50504F
#define PLAYERDEBUG_TAG 0x4D505044
#define QUEUEROW_TAG 0x4D505152
#define QUEUE_EXTRA 54.0
#define COLLAPSE_TAG 0x4D50434C

static BOOL gRename = YES, gRound = YES, gDebug = NO, gSwipe = YES;
static BOOL gPillHoldPref, gWavePref, gTapOpenPref = YES, gLandscapePref, gLibMiniPref, gSplashPref, gLSArtLyricsPref, gLSHideHomePref, gLSReverseSwipePref, gSmoothLyricsPref, gKaraokePref = YES, gLyricsDepthPref = YES;
static BOOL OnLibraryTab(void);   // read into the extras (Extras.h) below
static BOOL gCollapse = YES, gCollapsed = NO;
static CFTimeInterval gCollapseChangedAt;   // 1.19.2: the pill just minimized / expanded (the splash waits)
static CGFloat gPillDrop = 0;
static CGFloat gPillWidth = 0;   // 1.19: 0 = MusicPill's size, 100 = full width like stock iOS 26   // 1.18: lower the pill (expanded, above the tab bar) by this many points
static NSString *gSwipeDebug = @"-";
static __weak UIScrollView *gArtistCV;
static void ApplyAboutHide(UIScrollView *sv);
static NSString *gAboutDebug = @"-";
static void FavStarTick(UIWindow *w);
// Artists you favorited (by name), so search can show a star next to them.
static NSMutableSet *FavArtists(void) {
    static NSMutableSet *set;
    if (!set) set = [NSMutableSet setWithArray:[[NSUserDefaults standardUserDefaults] arrayForKey:@"mp.favArtists"] ?: @[]];
    return set;
}
static NSString *SongKey(NSString *title, NSString *artist) {
    return [NSString stringWithFormat:@"s:%@|%@", title.lowercaseString ?: @"", artist.lowercaseString ?: @""];
}
static void SetFavSong(NSString *title, NSString *artist, BOOL fav) {
    if (!title.length || !artist.length) return;
    NSMutableSet *s = FavArtists();
    NSString *k = SongKey(title, artist);
    if (fav == [s containsObject:k]) return;
    if (fav) [s addObject:k]; else [s removeObject:k];
    [[NSUserDefaults standardUserDefaults] setObject:s.allObjects forKey:@"mp.favArtists"];
}
static void SetFavArtist(NSString *name, BOOL fav) {
    name = [name stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (!name.length || name.length > 80) return;
    NSMutableSet *s = FavArtists();
    if (fav == [s containsObject:name]) return;
    if (fav) [s addObject:name]; else [s removeObject:name];
    [[NSUserDefaults standardUserDefaults] setObject:s.allObjects forKey:@"mp.favArtists"];
}
static BOOL gArtistColors = NO;      // 1.10: iOS 27 style artist pages (colors from the artist's photo)
static BOOL gAlbumGlow = NO;         // pill + circles tinted with the album cover's color
static BOOL gUpNext = NO;           // "Up Next" capsule 10s before a song ends
static BOOL gPins = NO;             // pinned songs on the Search page (dropped)
static double gUpNextSecs = 10;     // how long before the end Up Next shows (5-20)
static NSString *gUpNextDebug = @"-";
static BOOL gDoubleTapFav = NO;      // double-tap the player's artwork to favorite
static UIColor *gGlowColor;
static __weak UIView *gPlayerArt;
static CGPoint gSwipeStart;
static BOOL gTitleSwipe = YES;   // swipe the player title left / right to skip
static BOOL gMotionCovers = NO;    // animated album covers in the player (saved per album)
static NSString *gFloatDebug = @"-";
static NSString *gNowAlbum;   // album of the song playing (MediaRemote)
static NSString *gNowTitle;   // song playing (MediaRemote)
static NSString *gNowArtist;  // its artist (MediaRemote)
static NSString *gFavDebug = @"-";
static const void *kKeepRed = &kKeepRed;   // labels we colour pink on purpose
static CFTimeInterval gPlayerCooldownUntil;   // no reopening the player before this
static NSString *gDismissDebug = @"-";
static void PlayerClosedOurWay(UIWindow *win, UIView *snap, CGRect from);
static void MaybeInstallDrag(UIViewController *vc);
static CGFloat gCloseVelocity;   // finger speed when a drag closes the player
static BOOL gDragging, gOurClose;
static void SetUnclipped(UIView *mini, UIView *root, BOOL on);
static __weak id gPillObj;
static NSString *gCollapseDebug = @"-";
static BOOL gMarquee = YES, gAlbum = YES, gNavGlass = YES, gQueueLook = YES;
static NSString *gAlbumDebug = @"-", *gNavDebug = @"-", *gMarqueeDebug = @"-";
// The see-through background is always on (no longer a setting).
static const BOOL gHideBG = YES;
// Fixed at Small (the size picked in Settings in 0.5.0). 0 Normal, 1 Compact, 2 Small.
static const int gSize = 2;
// Pill scale on top of Small: ~6% bigger normally (1.02 x 1.04), and 10% bigger
// than that while the page is dragged down.
static BOOL gExpanded = NO;
#define PILL_GROW_NORMAL (1.02 * 1.04)
#define PILL_GROW_SCROLL (1.02 * 1.04 * 1.10)
static NSString *gPrefsSource = @"defaults";
static __weak UITabBar *gLastTabBar;

static const void *kMini = &kMini;

// Associated objects that point at views Music owns were stored "assign" (not retained, not
// zeroed). When Music threw one of those views away (it does this in the background after a
// while), the tweak's timers read the dead pointer and Music crashed in objc_msgSend. These keep
// a weak reference instead: it turns into nil when the view goes away.
@interface MPAssocWeakRef : NSObject
@property (nonatomic, weak) id obj;
@end
@implementation MPAssocWeakRef
@end
static void MPWeakSet(id host, const void *key, id value) {
    if (!host) return;
    MPAssocWeakRef *b = nil;
    if (value) { b = [MPAssocWeakRef new]; b.obj = value; }
    objc_setAssociatedObject(host, key, b, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static id MPWeakGet(id host, const void *key) {
    if (!host) return nil;
    id v = objc_getAssociatedObject(host, key);
    return [v isKindOfClass:[MPAssocWeakRef class]] ? ((MPAssocWeakRef *)v).obj : nil;
}
static const void *kBusy = &kBusy;
static const void *kHome = &kHome;
static const void *kStyled = &kStyled;
static const void *kHiddenBG = &kHiddenBG;
static const void *kApplied = &kApplied;
static const void *kSwipeAdded = &kSwipeAdded;
static const void *kFight = &kFight;
static const void *kHidByUs = &kHidByUs;
static const void *kClearedBG = &kClearedBG;
static const void *kQueueTable = &kQueueTable;
static const void *kQueuePad = &kQueuePad; // original clipsToBounds of the queue list
static NSString *gQueueDebug = @"-";

#pragma mark - prefs

static NSDictionary *ReadPrefsFile(NSString **source) {
    NSString *name = [DOM_NS stringByAppendingString:@".plist"];
    NSArray *dirs = @[@"/var/jb/var/mobile/Library/Preferences/", @"/var/mobile/Library/Preferences/"];
    NSDictionary *best = nil; NSDate *bestDate = nil;
    for (NSString *dir in dirs) {
        NSString *p = [dir stringByAppendingString:name];
        NSDictionary *d = [NSDictionary dictionaryWithContentsOfFile:p];
        if (![d isKindOfClass:[NSDictionary class]]) continue;
        NSDate *m = [[NSFileManager defaultManager] attributesOfItemAtPath:p error:nil][NSFileModificationDate];
        if (!best || (m && bestDate && [m compare:bestDate] == NSOrderedDescending)) {
            best = d; bestDate = m;
            if (source) *source = p;
        }
    }
    return best;
}

static BOOL PrefBool(NSDictionary *file, NSString *key, BOOL def) {
    id v = file[key];
    if (!v) {
        CFPropertyListRef cf = CFPreferencesCopyAppValue((__bridge CFStringRef)key, DOM);
        if (cf) v = (__bridge_transfer id)cf;
    }
    return v ? [v boolValue] : def;
}

static int gPlayerStyle = 0;
static int gTabColorMode = 0;
static BOOL gTouchDown; static CFTimeInterval gTouchUpAt;   // 1.16: a finger on screen (LiquidAss hover)
static NSString *gTabCustomHex;
static void ApplyTabColorAll(void);
static UIColor *WantedTabColor(void);
static UIColor *WantedAccent(void);
static BOOL IsMusicPink(UIColor *c);
static const void *kWinOrigTint = &kWinOrigTint;
static BOOL gWinTinting;   // 0 = follow Increase Contrast, 1 = pink accents, 2 = standard (white)
// 1.7: no Pill Glass slider: LiquidAss's own glass (its blur setting applies) when it's there and NanoGlass is on, else the tinted pill
#define gPillGlass (MPLGClass() ? 0.0 : 1.0)
@class UIVisualEffectView; static void PillGlassLevel(UIVisualEffectView *g); static void MPGlassRefreshAll(void);
static void LoadPrefs(void) {
    CFPreferencesAppSynchronize(DOM);
    NSString *src = nil;
    NSDictionary *file = ReadPrefsFile(&src);
    gPrefsSource = src ?: @"cfprefs/defaults";
    gRename = PrefBool(file, @"rename", YES);
    gLGCompatOn = PrefBool(file, @"lgcompat", YES);
    // 1.21.3: with Liquid Glass (nya.lol) MusicPill's own glass always wins, as in Photos26 (the compatibility switch
    // is for LiquidAss). With it on, ours stepped aside for theirs while theirs was hidden for ours on the top bars
    // (the search field among them): the two kept undoing each other and Search froze.
    if (LGPresentNya() && !LGPresentLA()) gLGCompatOn = NO;
    gRound  = PrefBool(file, @"round", YES);
    gDebug  = PrefBool(file, @"debug", NO);
    gSwipe  = PrefBool(file, @"swipe", YES);
    gPillHoldPref = PrefBool(file, @"pillhold", NO);
    gSplashPref = PrefBool(file, @"splash", NO);
    gLSArtLyricsPref = PrefBool(file, @"lsartlyrics", NO);
    gLSHideHomePref = PrefBool(file, @"lshidehome", NO);
    gLSReverseSwipePref = PrefBool(file, @"lsreverseswipe", NO);
    gSmoothLyricsPref = PrefBool(file, @"smoothlyrics", NO);
    gKaraokePref = PrefBool(file, @"karaoke", YES);
    gLyricsDepthPref = PrefBool(file, @"lyricsdepth", YES);
    gWavePref = PrefBool(file, @"wave", NO);
    gTapOpenPref = PrefBool(file, @"tapopen", YES);
    gLandscapePref = PrefBool(file, @"landscape", NO);
    gLibMiniPref = PrefBool(file, @"libmini", NO);
    gMarquee  = PrefBool(file, @"marquee", YES);
    gAlbum    = PrefBool(file, @"album", YES);
    gNavGlass = PrefBool(file, @"navglass", YES);
    gQueueLook = PrefBool(file, @"queuelook", YES);
    gCollapse = PrefBool(file, @"collapse", YES);
    gMotionCovers = PrefBool(file, @"motioncovers", NO);
    gTitleSwipe = PrefBool(file, @"titleswipe", YES);
    gAlbumGlow = PrefBool(file, @"albumglow", NO);
    gArtistColors = PrefBool(file, @"artistcolors", NO);
    gDoubleTapFav = PrefBool(file, @"doubletapfav", NO);
    gUpNext = PrefBool(file, @"upnext", NO);
    gPins = NO;   // Pin to Search was dropped
    gUpNextSecs = 10;
    { id v = file[@"pilldrop"]; if (!v) { CFPropertyListRef cf = CFPreferencesCopyAppValue(CFSTR("pilldrop"), DOM); if (cf) v = (__bridge_transfer id)cf; }
      gPillDrop = [v respondsToSelector:@selector(doubleValue)] ? MAX(0, MIN(20, round([v doubleValue]))) : 0; }
    { id v = file[@"pillwidth"]; if (!v) { CFPropertyListRef cf = CFPreferencesCopyAppValue(CFSTR("pillwidth"), DOM); if (cf) v = (__bridge_transfer id)cf; }
      gPillWidth = [v respondsToSelector:@selector(doubleValue)] ? MAX(0, MIN(100, round([v doubleValue]))) : 0; }
    { id v = file[@"upnextsecs"]; if (!v) { CFPropertyListRef cf = CFPreferencesCopyAppValue(CFSTR("upnextsecs"), DOM); if (cf) v = (__bridge_transfer id)cf; }
      if ([v respondsToSelector:@selector(doubleValue)]) gUpNextSecs = MAX(5, MIN(20, round([v doubleValue]))); }
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"mp.motionCovers"];
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"mp.motionCovers2"];   // 1.2.19/20's list (some wrong)   // 1.2.18's list (could hold wrong covers)
    // Turned off: forget every saved cover.
    if (!gMotionCovers) [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"mp.motionCovers3"];
    id ps = file[@"playerstyle"];
    if (!ps) { CFPropertyListRef cf = CFPreferencesCopyAppValue(CFSTR("playerstyle"), DOM); if (cf) ps = (__bridge_transfer id)cf; }
    gPlayerStyle = [ps respondsToSelector:@selector(intValue)] ? [ps intValue] : 0;
    // 1.11: tab bar color: 0 pink (Music's own), 1 blue (iOS 27), 2 your own hex color
    id tc = file[@"tabcolor"];
    if (!tc) { CFPropertyListRef cf = CFPreferencesCopyAppValue(CFSTR("tabcolor"), DOM); if (cf) tc = (__bridge_transfer id)cf; }
    gTabColorMode = [tc respondsToSelector:@selector(intValue)] ? [tc intValue] : 0;
    id hx = file[@"tabcustom"];
    if (!hx) { CFPropertyListRef cf = CFPreferencesCopyAppValue(CFSTR("tabcustom"), DOM); if (cf) hx = (__bridge_transfer id)cf; }
    gTabCustomHex = [hx isKindOfClass:[NSString class]] ? hx : nil;
    dispatch_async(dispatch_get_main_queue(), ^{ ApplyTabColorAll(); });
}

static void Update(UITabBar *tb);

// iOS 26 wording on the queue screen.
static NSString *MapQueueText(NSString *s) {
    if (!gQueueLook || ![s isKindOfClass:[NSString class]]) return s;
    if ([s isEqualToString:@"Playing Next"]) return @"Continue Playing";
    if ([s isEqualToString:@"Autoplaying similar music"]) return @"AutoPlaying similar music";
    if ([s isEqualToString:@"Loved"]) return @"Favorited";
    if ([s isEqualToString:@"Unloved"]) return @"Unfavorited";
    return s;
}

// Only Music's full player counts (menus and sheets are presented too).
static BOOL IsPlayerVC(UIViewController *p) {
    if (!p) return NO;
    NSString *n = NSStringFromClass([p class]);
    return [n containsString:@"Player"] || [n containsString:@"NowPlaying"];
}
static UIViewController *PresentedPlayer(UIViewController *root) {
    UIViewController *p = root.presentedViewController;
    return IsPlayerVC(p) ? p : nil;
}
static BOOL PlayerIsUp(UIWindow *w, UIView **playerView) {
    UIViewController *p = PresentedPlayer(w.rootViewController);
    if (!p || p.isBeingDismissed) return NO;
    if (playerView) *playerView = p.view;
    return YES;
}

// The queue button (bottom right of the full player) gets a filled background
// when selected; make that background a circle like iOS 26.
static void RoundIfQueueButton(UIView *v) {
    if (!gQueueLook) return;
    CGFloat w = v.bounds.size.width, h = v.bounds.size.height;
    if (w < 24 || w > 70 || fabs(w - h) > 6) return;
    UIWindow *win = v.window;
    UIView *player = nil;
    if (!win || !PlayerIsUp(win, &player) || ![v isDescendantOfView:player]) return;
    CGRect r = [v convertRect:v.bounds toView:win];
    CGFloat H = win.bounds.size.height;
    if (CGRectGetMinY(r) < H * 0.78 || CGRectGetMidX(r) < win.bounds.size.width * 0.6) return;
    // The queue button is a 28pt button whose selected image is a red rounded
    // square; clipping the button to a circle turns that into a red circle.
    BOOL imageButton = [v isKindOfClass:[UIButton class]] && w <= 40;
    BOOL filled = v.backgroundColor && CGColorGetAlpha(v.backgroundColor.CGColor) >= 0.05;
    if (!imageButton && !filled) return;
    CGFloat radius = MIN(w, h) / 2;
    if (v.layer.cornerRadius != radius) { v.layer.cornerRadius = radius; v.layer.cornerCurve = kCACornerCurveContinuous; }
    if (imageButton && !v.clipsToBounds) v.clipsToBounds = YES;
}
static void AlbumControlLaidOut(UIControl *c);
static void PositionQueueRow(UIScrollView *table);

static void ReloadAndApply(void) {
    LoadPrefs();
    UITabBar *tb = gLastTabBar;
    if (tb) { @try { Update(tb); } @catch (__unused id e) {} }
    // the pill's glass level may have changed
    UIView *host = [tb.superview viewWithTag:COLLAPSE_TAG];
    for (UIView *v in host.subviews) if ([v respondsToSelector:@selector(applyLook)]) { [v setNeedsLayout]; [v performSelector:@selector(applyLook)]; }
    for (UIView *v in host.subviews) { UIView *cg = [v viewWithTag:1]; if ([cg isKindOfClass:[UIVisualEffectView class]] && v.accessibilityIdentifier.length) PillGlassLevel((UIVisualEffectView *)cg); }
    MPGlassRefreshAll();
}

static void PrefsChanged(CFNotificationCenterRef c, void *o, CFNotificationName n, const void *obj, CFDictionaryRef u) {
    // Settings may finish writing the file a moment after the notification.
    dispatch_async(dispatch_get_main_queue(), ^{ ReloadAndApply(); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.4 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ ReloadAndApply(); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ ReloadAndApply(); });
}

#pragma mark - Listen Now -> Home

static BOOL IsListenNow(NSString *s) {
    return gRename && [s isKindOfClass:[NSString class]] && [s isEqualToString:@"Listen Now"];
}
static UIImage *House(void) { return [UIImage systemImageNamed:@"house.fill"]; }

static void MarkHome(UITabBarItem *it) {
    if (objc_getAssociatedObject(it, kHome)) return;
    objc_setAssociatedObject(it, kHome, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    it.image = House();
    it.selectedImage = House();
}

static void FixTabItems(UITabBar *tb) {
    if (!gRename) return;
    for (UITabBarItem *it in tb.items)
        if ([it.title isEqualToString:@"Home"] || [it.title isEqualToString:@"Listen Now"]) {
            if ([it.title isEqualToString:@"Listen Now"]) it.title = @"Home";
            MarkHome(it);
        }
}

%hook UITabBarItem
- (instancetype)initWithTitle:(NSString *)title image:(UIImage *)image tag:(NSInteger)tag {
    if (IsListenNow(title)) {
        id me = %orig(@"Home", House(), tag);
        if (me) objc_setAssociatedObject(me, kHome, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return me;
    }
    return %orig;
}
- (instancetype)initWithTitle:(NSString *)title image:(UIImage *)image selectedImage:(UIImage *)sel {
    if (IsListenNow(title)) {
        id me = %orig(@"Home", House(), House());
        if (me) objc_setAssociatedObject(me, kHome, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return me;
    }
    return %orig;
}
- (void)setTitle:(NSString *)title {
    if (IsListenNow(title)) {
        %orig(@"Home");
        __weak UITabBarItem *weak = self;
        dispatch_async(dispatch_get_main_queue(), ^{ if (weak) MarkHome(weak); });
        return;
    }
    %orig;
}
- (void)setImage:(UIImage *)image {
    %orig((gRename && objc_getAssociatedObject(self, kHome)) ? House() : image);
}
- (void)setSelectedImage:(UIImage *)image {
    %orig((gRename && objc_getAssociatedObject(self, kHome)) ? House() : image);
}
%end

// Library's Edit / Done text is invisible at the source (its colour), so no
// swap or animation can ever show it; our glass button stands in for it.
static void InvisibleBarItem(UIBarButtonItem *it) {
    if (!it || it.customView) return;
    NSDictionary *clear = @{NSForegroundColorAttributeName: UIColor.clearColor};
    UIControlState states[4] = { UIControlStateNormal, UIControlStateHighlighted, UIControlStateDisabled, UIControlStateSelected };
    for (int i = 0; i < 4; i++) [it setTitleTextAttributes:clear forState:states[i]];
    it.tintColor = UIColor.clearColor;
}
static void InvisibleLibraryEdit(UINavigationItem *ni) {
    if (![ni.title isEqualToString:@"Library"]) return;
    for (UIBarButtonItem *it in ni.rightBarButtonItems) InvisibleBarItem(it);
}
// ---- iOS 26 zoom: pages grow out of the tile you tapped, and shrink back ----
static __weak UIView *gTapCell;
static CFTimeInterval gTapTime;
static const void *kZoomCell = &kZoomCell, *kZoomRect = &kZoomRect;
static BOOL gZoomOn = NO;   // zoom turned off (user prefers the normal slide)
static UIView *CellUnder(UIView *v) {
    for (UIView *p = v; p; p = p.superview) {
        if ([p isKindOfClass:[UICollectionViewCell class]] || [p isKindOfClass:[UITableViewCell class]]) return p;
        if ([p isKindOfClass:[UIWindow class]]) break;
    }
    return nil;
}
static void HideTopExtras(UINavigationController *nav) {
    UINavigationBar *nb = nav.navigationBar;
    [nb viewWithTag:0x4D504156].hidden = YES;   // account picture
    [nb viewWithTag:0x4D504544].hidden = YES;   // Library edit
}
static UIView *ZoomBackdrop(UIView *page, UIView *in) {
    UIView *bd = [page snapshotViewAfterScreenUpdates:NO] ?: [UIView new];
    bd.frame = [page convertRect:page.bounds toView:in];
    bd.userInteractionEnabled = NO;
    UIView *dim = [[UIView alloc] initWithFrame:bd.bounds];
    dim.tag = 1; dim.backgroundColor = UIColor.blackColor; dim.alpha = 0;
    [bd addSubview:dim];
    return bd;
}
static void ZoomPush(UINavigationController *nav, UIViewController *vc, CGRect from) {
    UIWindow *w = nav.view.window;
    UIView *oldPage = nav.topViewController.view;
    UIView *bd = ZoomBackdrop(oldPage, w);
    [w addSubview:bd];
    UIView *newPage = vc.view;
    [nav.view layoutIfNeeded]; [newPage layoutIfNeeded];
    CGRect full = [newPage convertRect:newPage.bounds toView:w];
    if (CGRectIsEmpty(full)) full = w.bounds;
    UIView *snap = [newPage snapshotViewAfterScreenUpdates:YES];
    if (!snap) { [bd removeFromSuperview]; return; }
    UIView *wrap = [[UIView alloc] initWithFrame:from];
    wrap.clipsToBounds = YES; wrap.userInteractionEnabled = NO;
    wrap.layer.cornerRadius = 18; wrap.layer.cornerCurve = kCACornerCurveContinuous;
    wrap.backgroundColor = UIColor.blackColor;
    CGFloat s = from.size.width / full.size.width;
    snap.layer.anchorPoint = CGPointZero;
    snap.frame = CGRectMake(0, 0, full.size.width, full.size.height);
    snap.layer.position = CGPointZero;
    snap.transform = CGAffineTransformMakeScale(s, s);
    [wrap addSubview:snap];
    [w addSubview:wrap];
    newPage.alpha = 0;
    UIView *dim = [bd viewWithTag:1];
    [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.86 initialSpringVelocity:0.3 options:0 animations:^{
        wrap.frame = full;
        wrap.layer.cornerRadius = 0;
        snap.transform = CGAffineTransformIdentity;
        bd.transform = CGAffineTransformMakeScale(0.94, 0.94);
        dim.alpha = 0.55;
    } completion:^(BOOL d) {
        newPage.alpha = 1;
        [wrap removeFromSuperview];
        [bd removeFromSuperview];
    }];
}
static void ZoomPop(UINavigationController *nav, UIView *oldSnap, CGRect full, UIViewController *back, UIView *cell, CGRect stored) {
    UIWindow *w = nav.view.window;
    [nav.view layoutIfNeeded];
    CGRect to = (cell.window == w) ? [cell convertRect:cell.bounds toView:w] : stored;
    UIView *bd = ZoomBackdrop(back.view, w);
    bd.transform = CGAffineTransformMakeScale(0.94, 0.94);
    [bd viewWithTag:1].alpha = 0.55;
    UIView *wrap = [[UIView alloc] initWithFrame:full];
    wrap.clipsToBounds = YES; wrap.userInteractionEnabled = NO;
    wrap.layer.cornerCurve = kCACornerCurveContinuous;
    wrap.backgroundColor = UIColor.blackColor;
    oldSnap.layer.anchorPoint = CGPointZero;
    oldSnap.frame = CGRectMake(0, 0, full.size.width, full.size.height);
    oldSnap.layer.position = CGPointZero;
    [wrap addSubview:oldSnap];
    [w addSubview:bd];
    [w addSubview:wrap];
    back.view.alpha = 0;
    CGFloat s = to.size.width / full.size.width;
    UIView *dim = [bd viewWithTag:1];
    [UIView animateWithDuration:0.46 delay:0 usingSpringWithDamping:0.88 initialSpringVelocity:0.3 options:0 animations:^{
        wrap.frame = to;
        wrap.layer.cornerRadius = 18;
        oldSnap.transform = CGAffineTransformMakeScale(s, s);
        bd.transform = CGAffineTransformIdentity;
        dim.alpha = 0;
    } completion:nil];
    [UIView animateWithDuration:0.16 delay:0.3 options:0 animations:^{ wrap.alpha = 0; } completion:^(BOOL d) {
        [wrap removeFromSuperview];
    }];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        back.view.alpha = 1;
        [bd removeFromSuperview];
    });
}

static CFTimeInterval gMotionTapAt;          // last tap on an album page that has a cover video
static __weak UIView *gMotionTapPage;
%hook UIWindow
// 1.12: Blue / Custom recolor all of Music (its pink comes from the window's tint)
- (void)setTintColor:(UIColor *)c {
    UIColor *want = gWinTinting ? nil : WantedAccent();
    if (want && (!c || IsMusicPink(c))) { if (c) objc_setAssociatedObject(self, kWinOrigTint, c, OBJC_ASSOCIATION_RETAIN_NONATOMIC); %orig(want); return; }
    %orig;
}
- (void)sendEvent:(UIEvent *)e {
    if (e.type == UIEventTypeTouches) {
        BOOL down = NO;
        for (UITouch *t in e.allTouches) if (t.phase != UITouchPhaseEnded && t.phase != UITouchPhaseCancelled) down = YES;
        if (gTouchDown && !down) {
            gTouchUpAt = CACurrentMediaTime();
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ if (gTabColorMode) ApplyTabColorAll(); });
        }
        gTouchDown = down;
        UITouch *t0 = e.allTouches.anyObject;
        if (t0.phase == UITouchPhaseBegan) {
            UIView *mpg = gMotionTapPage;
            if (mpg && t0.view && [t0.view isDescendantOfView:mpg]) gMotionTapAt = CACurrentMediaTime();
            else gMotionTapAt = 0;   // a tap anywhere else (another album, the pill...) cancels it
            UIView *c = CellUnder(t0.view);
            if (c && c.bounds.size.width < self.bounds.size.width * 0.98) { gTapCell = c; gTapTime = CACurrentMediaTime(); }
            else if (c) { gTapCell = c; gTapTime = CACurrentMediaTime(); }
            else gTapCell = nil;
        }
    }
    %orig;
}
%end

%hook UINavigationController
- (void)pushViewController:(UIViewController *)vc animated:(BOOL)animated {
    UIView *cell = gTapCell;
    BOOL zoom = gZoomOn && animated && self.view.window && cell.window == self.view.window && CACurrentMediaTime() - gTapTime < 1.2 &&
                self.presentedViewController == nil && self.topViewController && [cell isDescendantOfView:self.topViewController.view];
    HideTopExtras(self);
    if (!zoom) { %orig; return; }
    gTapCell = nil;
    CGRect from = [cell convertRect:cell.bounds toView:self.view.window];
    // The tile's artwork is where it grows from (rows: the whole row).
    MPWeakSet(vc, kZoomCell, cell);
    objc_setAssociatedObject(vc, kZoomRect, [NSValue valueWithCGRect:from], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    UIView *oldBackdropSrc = self.topViewController.view;
    (void)oldBackdropSrc;
    UIWindow *w = self.view.window;
    UIView *pre = ZoomBackdrop(self.topViewController.view, w);   // holds the screen while the push happens
    [w addSubview:pre];
    %orig(vc, NO);
    @try { ZoomPush(self, vc, from); } @catch (__unused id e) { vc.view.alpha = 1; }
    [pre removeFromSuperview];
}
- (UIViewController *)popViewControllerAnimated:(BOOL)animated {
    UIViewController *top = self.topViewController;
    NSValue *rv = objc_getAssociatedObject(top, kZoomRect);
    UIGestureRecognizerState gs = self.interactivePopGestureRecognizer.state;
    BOOL interactive = gs == UIGestureRecognizerStateBegan || gs == UIGestureRecognizerStateChanged;
    HideTopExtras(self);
    if (!gZoomOn || !animated || !rv || interactive || self.viewControllers.count < 2 || !self.view.window) return %orig;
    UIWindow *w = self.view.window;
    CGRect full = [top.view convertRect:top.view.bounds toView:w];
    UIView *snap = [top.view snapshotViewAfterScreenUpdates:NO];
    UIView *cell = MPWeakGet(top, kZoomCell);
    UIViewController *back = self.viewControllers[self.viewControllers.count - 2];
    if (!snap) return %orig;
    UIView *hold = [snap snapshotViewAfterScreenUpdates:NO] ?: [UIView new];
    hold.frame = full; hold.userInteractionEnabled = NO;
    [w addSubview:hold];
    UIViewController *r = %orig(NO);
    @try { ZoomPop(self, snap, full, back, cell, rv.CGRectValue); } @catch (__unused id e) { back.view.alpha = 1; }
    [hold removeFromSuperview];
    return r;
}
%end

%hook UINavigationItem
- (void)setTitle:(NSString *)title { %orig(IsListenNow(title) ? @"Home" : title); }
- (void)setRightBarButtonItems:(NSArray *)items animated:(BOOL)animated { %orig; @try { InvisibleLibraryEdit(self); } @catch (__unused id e) {} }
- (void)setRightBarButtonItem:(UIBarButtonItem *)item animated:(BOOL)animated { %orig; @try { InvisibleLibraryEdit(self); } @catch (__unused id e) {} }
- (void)setRightBarButtonItems:(NSArray *)items { %orig; @try { InvisibleLibraryEdit(self); } @catch (__unused id e) {} }
- (void)setRightBarButtonItem:(UIBarButtonItem *)item { %orig; @try { InvisibleLibraryEdit(self); } @catch (__unused id e) {} }
%end


%hook UIViewController
- (void)setTitle:(NSString *)title { %orig(IsListenNow(title) ? @"Home" : title); }
- (void)viewDidAppear:(BOOL)animated {
    %orig;
    @try { MaybeInstallDrag(self); } @catch (__unused id e) {}
}
// Closing the full player: skip Apple's transition and shrink it into our pill.
- (void)dismissViewControllerAnimated:(BOOL)animated completion:(void (^)(void))completion {
    UIViewController *presented = self.presentedViewController ?: self;
    UIWindow *win = presented.view.window;
    UIViewController *root = win.rootViewController;
    NSString *cn = NSStringFromClass([presented class]);
    BOOL player = animated && root && root.presentedViewController == presented && presented.presentedViewController == nil &&
                  ([cn containsString:@"Player"] || [cn containsString:@"NowPlaying"]);
    if (animated && root.presentedViewController == presented) gDismissDebug = cn;
    if (!player || !gCollapse || !gRound || !gLastTabBar || gLastTabBar.window != win) { %orig; return; }
    if (gDragging && !gOurClose) return;   // mid-drag: only our drag may close it
    gOurClose = NO;
    UIView *snap = [presented.view snapshotViewAfterScreenUpdates:NO];
    CGRect from = [presented.view convertRect:presented.view.bounds toView:win];
    // Hide it before undoing the drag's shrink, so it never flashes full size.
    UIView *pv = presented.view;
    pv.hidden = YES;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    pv.transform = CGAffineTransformIdentity;
    pv.layer.cornerRadius = 0;
    [CATransaction commit];
    pv.alpha = 0;
    %orig(NO, ^{
        // Unhidden only once it's gone (an async unhide showed it for a frame).
        pv.hidden = NO; pv.alpha = 1;
        if (completion) completion();
    });
    @try { PlayerClosedOurWay(win, snap, from); } @catch (__unused id e) {}
}
%end

#pragma mark - iOS 26 song menus

static NSString *MenuKind(UIMenuElement *e) {
    if (![e isKindOfClass:[UIAction class]]) return nil;
    NSString *t = e.title.lowercaseString;
    if ([t isEqualToString:@"love"] || [t isEqualToString:@"favorite"] || [t isEqualToString:@"favorite artist"] || [t isEqualToString:@"add to favorites"]) return @"love";
    if ([t isEqualToString:@"unlove"] || [t isEqualToString:@"undo"] || [t hasPrefix:@"remove from favorites"] || [t hasPrefix:@"unfavorite"] || [t hasPrefix:@"undo favorite"]) return @"unlove";
    if ([t isEqualToString:@"download"]) return @"download";
    if ([t hasPrefix:@"share song"] || [t hasPrefix:@"share album"] || [t hasPrefix:@"share playlist"] || [t isEqualToString:@"share"] || [t hasPrefix:@"share artist"]) return @"share";
    return nil;
}
static UIImage *MenuSym(NSString *n) { return [UIImage systemImageNamed:n withConfiguration:[UIImageSymbolConfiguration configurationWithWeight:UIImageSymbolWeightMedium]]; }

// Rename / re-icon the actions in place; collect the three top-row actions.
static void RestyleMenu(NSArray *children, NSMutableDictionary *found) {
    for (UIMenuElement *e in children) {
        if ([e isKindOfClass:[UIMenu class]]) { RestyleMenu(((UIMenu *)e).children, found); continue; }
        NSString *k = MenuKind(e);
        if (!k) continue;
        UIAction *a = (UIAction *)e;
        if ([k isEqualToString:@"love"]) { a.title = @"Favorite"; a.image = MenuSym(@"star"); found[@"fav"] = a; }
        else if ([k isEqualToString:@"unlove"]) { a.title = @"Undo"; a.image = MenuSym(@"star.slash"); a.attributes &= ~UIMenuElementAttributesDestructive; found[@"fav"] = a; }
        else if ([k isEqualToString:@"download"]) { a.image = MenuSym(@"arrow.down.circle.fill"); found[@"download"] = a; }
        else if ([k isEqualToString:@"share"]) { a.title = @"Share"; a.image = MenuSym(@"square.and.arrow.up.fill"); if (!found[@"share"]) found[@"share"] = a; }
    }
}
static NSArray *WithoutElements(NSArray *children, NSSet *drop) {
    NSMutableArray *out = [NSMutableArray array];
    for (__strong UIMenuElement *e in children) {
        if ([drop containsObject:e]) continue;
        if ([e isKindOfClass:[UIMenu class]]) {
            UIMenu *m = (UIMenu *)e;
            NSArray *kids = WithoutElements(m.children, drop);
            if (!kids.count) continue;
            if (kids.count != m.children.count) e = [m menuByReplacingChildren:kids];
        }
        [out addObject:e];
    }
    return out;
}
#define MP_ROW_ID @"com.user.musicpill.toprow"
static UIAction *PinMenuAction(void);
static NSArray *IOS26MenuChildren(NSArray *children, UIMenuOptions options) {
    NSMutableDictionary *found = [NSMutableDictionary dictionary];
    RestyleMenu(children, found);
    if (options & UIMenuOptionsDisplayInline) return children;   // sections: only rename
    for (UIMenuElement *e in children) if ([e isKindOfClass:[UIMenu class]] && [((UIMenu *)e).identifier isEqualToString:MP_ROW_ID]) return children;
    NSMutableArray *row = [NSMutableArray array];
    for (NSString *k in @[@"download", @"fav", @"share"]) if (found[k]) [row addObject:found[k]];
    if (row.count < 2) return children;
    UIMenu *top = [UIMenu menuWithTitle:@"" image:nil identifier:MP_ROW_ID options:UIMenuOptionsDisplayInline children:row];
    if ([top respondsToSelector:@selector(setPreferredElementSize:)]) {
        // medium: icon over title, side by side. LiquidAss's menus stretch that row huge, so with LiquidAss
        // the three stay at the top as their own section of normal rows; everything else is laid out the same.
        if (!(gLGCompatOn && LGPresentLA())) ((void (*)(id, SEL, NSInteger))objc_msgSend)(top, @selector(setPreferredElementSize:), 1);
        NSArray *rest = WithoutElements(children, [NSSet setWithArray:row]);
        UIAction *pin = PinMenuAction();
        if (pin) rest = [rest arrayByAddingObject:[UIMenu menuWithTitle:@"" image:nil identifier:@"com.user.musicpill.pin" options:UIMenuOptionsDisplayInline children:@[pin]]];
        return [@[top] arrayByAddingObjectsFromArray:rest];
    }
    return children;
}

// Menu cells (UIKit's context menu list): fix the top-row tiles and fonts.
static void FixMenuCell(UIView *cell) {
    if (!gQueueLook) return;
    if (!cell.window) return;
    NSMutableArray *imgs = [NSMutableArray array], *labels = [NSMutableArray array];
    NSMutableArray *stack = [NSMutableArray arrayWithArray:cell.subviews];
    while (stack.count) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.hidden) continue;
        if ([v isKindOfClass:[UIImageView class]] && ((UIImageView *)v).image) [imgs addObject:v];
        else if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) [labels addObject:v];
        [stack addObjectsFromArray:v.subviews];
    }
    CGFloat winW = cell.window.bounds.size.width ?: UIScreen.mainScreen.bounds.size.width;
    BOOL tile = cell.bounds.size.width < winW * 0.36 && cell.bounds.size.width > 40 && cell.bounds.size.height < 110 && imgs.count == 1 && labels.count == 1;
    if (tile && imgs.count && labels.count) {
        UIImageView *iv = imgs.firstObject; UILabel *l = labels.firstObject;
        CGSize S = cell.bounds.size;
        UIFont *f = [UIFont systemFontOfSize:15 weight:UIFontWeightRegular];
        if (![l.font isEqual:f]) l.font = f;
        l.textAlignment = NSTextAlignmentCenter;
        l.adjustsFontSizeToFitWidth = YES; l.minimumScaleFactor = 0.75; l.numberOfLines = 1;
        CGFloat ih = 30, gap = 6, lh = ceil(f.lineHeight);
        CGFloat top = MAX(6, (S.height - ih - gap - lh) / 2);
        CGPoint ic = [iv.superview convertPoint:CGPointMake(S.width / 2, top + ih / 2) fromView:cell];
        iv.contentMode = UIViewContentModeCenter;
        iv.bounds = CGRectMake(0, 0, ih + 8, ih);
        iv.center = ic;
        CGRect lr = [l.superview convertRect:CGRectMake(4, top + ih + gap, S.width - 8, lh) fromView:cell];
        l.frame = lr;
        iv.preferredSymbolConfiguration = [UIImageSymbolConfiguration configurationWithPointSize:24 weight:UIImageSymbolWeightMedium];
        return;
    }
    if (![NSStringFromClass([cell class]) containsString:@"Cell"]) return;
    // Ordinary rows: iOS 26 font (regular 17).
    for (UILabel *l in labels) {
        if (l.font.pointSize >= 15 && l.font.pointSize <= 20) {
            UIFont *f = [UIFont systemFontOfSize:17 weight:UIFontWeightRegular];
            if (![l.font isEqual:f]) l.font = f;
        }
    }
}

// The menu's views are private UIKit classes: hook layoutSubviews on every
// _UIContextMenu* view class so the tiles are fixed whatever they're called.
static NSMutableDictionary *gMenuLayoutIMPs;
static void MenuLayoutHook(UIView *self, SEL _cmd) {
    IMP orig = NULL;
    for (Class c = object_getClass(self); c && !orig; c = class_getSuperclass(c)) orig = [gMenuLayoutIMPs[NSStringFromClass(c)] pointerValue];
    if (orig) ((void (*)(id, SEL))orig)(self, _cmd);
    @try { FixMenuCell(self); } @catch (__unused id e) {}
}
static void HookMenuClasses(void) {
    gMenuLayoutIMPs = [NSMutableDictionary dictionary];
    unsigned int n = 0;
    Class *all = objc_copyClassList(&n);
    SEL sel = @selector(layoutSubviews);
    for (unsigned int i = 0; i < n; i++) {
        const char *name = class_getName(all[i]);
        if (strncmp(name, "_UIContextMenu", 14) != 0) continue;
        Class c = all[i];
        BOOL isView = NO;
        for (Class s = class_getSuperclass(c); s; s = class_getSuperclass(s)) if (s == [UIView class]) { isView = YES; break; }
        if (!isView) continue;
        // only classes that implement layoutSubviews themselves
        unsigned int mc = 0; Method *ms = class_copyMethodList(c, &mc); BOOL own = NO;
        for (unsigned int j = 0; j < mc; j++) if (method_getName(ms[j]) == sel) { own = YES; break; }
        free(ms);
        if (!own) continue;
        IMP old = NULL;
        MSHookMessageEx(c, sel, (IMP)MenuLayoutHook, &old);
        if (old) gMenuLayoutIMPs[@(name)] = [NSValue valueWithPointer:(const void *)old];
    }
    free(all);
}

%hook UIMenu
+ (UIMenu *)menuWithTitle:(NSString *)title image:(UIImage *)image identifier:(UIMenuIdentifier)identifier options:(UIMenuOptions)options children:(NSArray *)children {
    if (gQueueLook && ![identifier isEqualToString:MP_ROW_ID]) { @try { children = IOS26MenuChildren(children, options); } @catch (__unused id e) {} }
    return %orig(title, image, identifier, options, children);
}
- (UIMenu *)menuByReplacingChildren:(NSArray *)children {
    if (gQueueLook && ![self.identifier isEqualToString:MP_ROW_ID]) { @try { children = IOS26MenuChildren(children, self.options); } @catch (__unused id e) {} }
    return %orig(children);
}
%end

#pragma mark - geometry helpers

// Frame of v in root's coordinates, ignoring v's own transform.
static CGRect UntransformedRect(UIView *v, UIView *root) {
    if (!v.superview) return CGRectNull;
    CGPoint c = [v.superview convertPoint:v.center toView:root];
    CGSize s = v.bounds.size;
    return CGRectMake(c.x - s.width / 2, c.y - s.height / 2, s.width, s.height);
}

static BOOL BarSized(UIView *v, UIView *root) {
    if (v.hidden || v.alpha < 0.01 || v.tag == DEBUG_TAG || v.tag == GLASS_TAG) return NO;
    CGFloat h = v.bounds.size.height;
    return h >= 44 && h <= 100 && v.bounds.size.width >= root.bounds.size.width * 0.6;
}

static BOOL Geometry(UIView *v, UIView *root, CGRect tabRect, CGFloat minGap) {
    if (!BarSized(v, root)) return NO;
    CGRect r = UntransformedRect(v, root);
    if (CGRectIsNull(r)) return NO;
    CGFloat gap = CGRectGetMinY(tabRect) - CGRectGetMaxY(r);
    return gap >= minGap && gap <= 40;
}

#pragma mark - find the now-playing bar

// iOS 16 Music: PaletteContainerView (h~172, the gray blur behind bar + tab bar)
//   -> UIVisualEffectView -> ... -> PaletteContainerView...ContainerView (h~68)  <- the bar
static UIView *FindByName(UIView *view, UIView *root, CGRect tabRect, UITabBar *tb, int depth) {
    for (UIView *sub in view.subviews) {
        if (sub == tb || [sub isKindOfClass:[UIScrollView class]]) continue;
        NSString *n = NSStringFromClass([sub class]);
        BOOL nameHit = [n containsString:@"MiniPlayer"] ||
                       ([n containsString:@"PaletteContainerView"] && [n hasSuffix:@"ContainerView"] && ![n isEqualToString:@"PaletteContainerView"] && ![n hasSuffix:@"20PaletteContainerView"]);
        if (nameHit && Geometry(sub, root, tabRect, -20)) return sub;
        if (depth < 7) { UIView *f = FindByName(sub, root, tabRect, tb, depth + 1); if (f) return f; }
    }
    return nil;
}

static UIView *FindByShape(UIView *view, UIView *root, CGRect tabRect, UITabBar *tb, int depth) {
    for (UIView *sub in view.subviews) {
        if (sub == tb || [sub isKindOfClass:[UIScrollView class]] || [sub isKindOfClass:[UITabBar class]]) continue;
        if (Geometry(sub, root, tabRect, -12)) return sub; // outermost match
        if (depth < 5) { UIView *f = FindByShape(sub, root, tabRect, tb, depth + 1); if (f) return f; }
    }
    return nil;
}

// The big gray blur: a PaletteContainerView taller than the bar, and its effect views.
static UIView *FindPalette(UIView *view, int depth) {
    for (UIView *sub in view.subviews) {
        if ([sub isKindOfClass:[UIScrollView class]]) continue;
        NSString *n = NSStringFromClass([sub class]);
        if ([n containsString:@"PaletteContainerView"] && sub.bounds.size.height > 100) return sub;
        if (depth < 4) { UIView *f = FindPalette(sub, depth + 1); if (f) return f; }
    }
    return nil;
}

#pragma mark - styling

// The bar container (PaletteContainerView...ContainerView) holds one full-size
// content view (the "UIView h=68" in the debug box). Music animates the
// container; it leaves the content view alone, so that's where we style.
static UIView *InnerContent(UIView *c) {
    for (UIView *s in c.subviews) {
        if (s.tag == GLASS_TAG || s.tag == DEBUG_TAG || s.hidden) continue;
        if (fabs(s.bounds.size.width - c.bounds.size.width) < 2 && fabs(s.bounds.size.height - c.bounds.size.height) < 2) return s;
    }
    return c;
}

static CGRect gCollapsedPill;

// The tab bar's own glass (from your tab bar tweak or iOS), so ours matches it.
static UIVisualEffect *TabGlassEffect(void) {
    static UIVisualEffect *cached;
    UITabBar *tb = gLastTabBar;
    if (tb) {
        NSMutableArray *stack = [NSMutableArray arrayWithObject:tb];
        UIVisualEffectView *best = nil; int guard = 0;
        while (stack.count && guard++ < 300) {
            UIView *v = stack.firstObject; [stack removeObjectAtIndex:0];
            if ([v isKindOfClass:[UIVisualEffectView class]] && ((UIVisualEffectView *)v).effect && !v.hidden && v.alpha > 0.01 &&
                v.bounds.size.width > tb.bounds.size.width * 0.5) { best = (UIVisualEffectView *)v; break; }
            [stack addObjectsFromArray:v.subviews];
        }
        if (best.effect) cached = best.effect;
    }
    return cached ?: [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
}   // where the pill sits when collapsed (root coords)
static BOOL gLSActive;               // the landscape player is up and Music may turn (Landscape.h)
static CFTimeInterval gLSSettle;     // after turning back: leave the pill alone until Music has settled
static CGAffineTransform PillTransform(UIView *m) {
    CGFloat W = m.bounds.size.width, H = m.bounds.size.height;
    // Collapsed: Music's (invisible) bar sits right under our small pill so taps reach it.
    if (gCollapsed && !CGRectIsEmpty(gCollapsedPill) && gLastTabBar && W > 0 && H > 0) {
        UIView *root = gLastTabBar.superview;
        CGRect u = UntransformedRect(m, root);
        CGFloat sx = gCollapsedPill.size.width / W, sy = gCollapsedPill.size.height / H;
        return CGAffineTransformScale(CGAffineTransformMakeTranslation(CGRectGetMidX(gCollapsedPill) - CGRectGetMidX(u), CGRectGetMidY(gCollapsedPill) - CGRectGetMidY(u)), sx, sy);
    }

    // Total horizontal inset for Normal / Compact / Small.
    CGFloat inset = gSize == 0 ? 24 : (gSize == 1 ? 56 : 96);
    CGFloat s = W > inset + 100 ? (W - inset) / W : 1;
    s = MIN(1.0, s * (gExpanded ? PILL_GROW_SCROLL : PILL_GROW_NORMAL));
    if (OnLibraryTab()) s *= 0.86;   // Library: a smaller pill
    // Scaling shrinks around the center; shift down a bit so a smaller pill
    // keeps the same small gap above the tab bar instead of floating up.
    CGFloat ty = 4.5 + H * (1 - s) / 2;   // 1.6.3: 6pt lower again, closer to the tab bar
    if (LGPresentNya() && !LGPresentLA()) ty -= 11;   // 1.21: Liquid Glass (nya.lol) already moves Music's bar down: same gap above the tab bar as with LiquidAss
    ty += gPillDrop;   // 1.18: Lower Pill setting (Music's own bar moves with it, so taps still land)
    // 1.19: Pill Width setting: only the width grows (our pill draws itself at its new size; Music's own bar,
    // hidden underneath, just stretches so taps still land everywhere on it)
    CGFloat sx = s;
    if (gPillWidth > 0) { CGFloat full = OnLibraryTab() ? 0.98 : 1.0; sx = s + (full - s) * 0.45 * (gPillWidth / 100.0); }   // 1.19.1: 100 = the stock iOS 26 width (old 45)
    return CGAffineTransformScale(CGAffineTransformMakeTranslation(0, ty), sx, s);
}

// force: the bar is settled (no animation running, full player closed), so put
// our size back no matter what transform Music left on it. Closing the full
// player leaves Music's own (non-identity) transform behind, which is why
// 0.5.1 never shrank it again.
static BOOL gPillAway;               // 1.4.2: Music is in the background: the bar is plain size, hands off
static CFTimeInterval gPillSnapUntil;  // just came back: put the size on at once, no spring
static void ApplyPillTransform(UIView *m, BOOL force) {
    // 1.2.84: never size the pill while Music turns: a turned bar with our scale on it got bigger every turn
    if (gLSActive || CACurrentMediaTime() < gLSSettle) return;
    if (gPillAway) return;
    CGAffineTransform t = PillTransform(m);
    if (CACurrentMediaTime() < gPillSnapUntil) {
        if (!CGAffineTransformEqualToTransform(m.transform, t)) {
            [m.layer removeAnimationForKey:@"transform"];
            [CATransaction begin]; [CATransaction setDisableActions:YES]; m.transform = t; [CATransaction commit];
        }
        objc_setAssociatedObject(m, kApplied, [NSValue valueWithCGAffineTransform:t], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(m, kFight, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    NSValue *last = objc_getAssociatedObject(m, kApplied);
    // Back-off: if we've had to force it more than 4 times in 2 seconds,
    // something else is fighting us. Stop forcing for 5 seconds so it can't flicker.
    if (force) {
        CFTimeInterval now = CACurrentMediaTime();
        NSArray *f = objc_getAssociatedObject(m, kFight); // @[windowStart, count, backoffUntil]
        double start = f ? [f[0] doubleValue] : now, until = f ? [f[2] doubleValue] : 0;
        int count = f ? [f[1] intValue] : 0;
        if (now < until) force = NO;
        else if (!CGAffineTransformEqualToTransform(m.transform, t)) {
            if (now - start > 2.0) { start = now; count = 0; }
            count++;
            if (count > 4) { until = now + 5.0; count = 0; start = now; force = NO; }
        }
        objc_setAssociatedObject(m, kFight, @[@(start), @(count), @(until)], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    BOOL ours = force || CGAffineTransformIsIdentity(m.transform) ||
                (last && CGAffineTransformEqualToTransform(m.transform, last.CGAffineTransformValue));
    if (ours && !CGAffineTransformEqualToTransform(m.transform, t)) {
        // Already styled once and now coming back from Music's reset: ease
        // back down instead of snapping.
        if (last && m.window) {
            [UIView animateWithDuration:0.35 delay:0 usingSpringWithDamping:0.85 initialSpringVelocity:0
                                options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState
                             animations:^{ m.transform = t; } completion:nil];
        } else {
            m.transform = t;
        }
    }
    if (ours) objc_setAssociatedObject(m, kApplied, [NSValue valueWithCGAffineTransform:t], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

#pragma mark - swipe to skip

typedef Boolean (*MRSendCommandFn)(int command, CFDictionaryRef options);

static void SkipTrack(BOOL next) {
    static MRSendCommandFn send;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        void *h = dlopen("/System/Library/PrivateFrameworks/MediaRemote.framework/MediaRemote", RTLD_LAZY);
        if (h) send = (MRSendCommandFn)dlsym(h, "MRMediaRemoteSendCommand");
    });
    // MediaRemote commands: 4 = next track, 5 = previous track.
    if (send && send(next ? 4 : 5, NULL)) return;
    MPMusicPlayerController *p = [MPMusicPlayerController systemMusicPlayer];
    if (next) [p skipToNextItem]; else [p skipToPreviousItem];
}

@interface MPSwipeTarget : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end

@implementation MPSwipeTarget
+ (instancetype)shared { static MPSwipeTarget *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPSwipeTarget new]; }); return t; }
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)g { return gSwipe && gRound; }
- (void)swiped:(UISwipeGestureRecognizer *)g {
    UIView *m = g.view;
    if (!m || !gSwipe) return;
    BOOL next = g.direction == UISwipeGestureRecognizerDirectionLeft;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    SkipTrack(next);
    id pillObj = gPillObj;
    if (pillObj && [pillObj respondsToSelector:@selector(bumpDir:)]) [pillObj performSelector:@selector(bumpDir:) withObject:@(next ? -1 : 1)];
    // Little slide-and-bounce so the swipe feels like it did something.
    CGAffineTransform base = PillTransform(m);
    CGAffineTransform nudge = CGAffineTransformScale(CGAffineTransformTranslate(base, next ? -24 : 24, 0), 1.07, 0.9);   // jelly: stretched toward the swipe, squashed
    [UIView animateWithDuration:0.12 delay:0 options:UIViewAnimationOptionCurveEaseOut | UIViewAnimationOptionAllowUserInteraction animations:^{
        m.transform = nudge;
    } completion:^(BOOL done) {
        [UIView animateWithDuration:0.7 delay:0 usingSpringWithDamping:0.38 initialSpringVelocity:0.9
                            options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState
                         animations:^{ m.transform = base; }
                         completion:^(BOOL d) {
            objc_setAssociatedObject(m, kApplied, [NSValue valueWithCGAffineTransform:base], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }];
    }];
    objc_setAssociatedObject(m, kApplied, [NSValue valueWithCGAffineTransform:base], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
@end

static void AddSwipes(UIView *m) {
    return;   // 1.2.78: the pill follows your finger instead (Extras.h, MPPillPan)
    if (objc_getAssociatedObject(m, kSwipeAdded)) return;
    objc_setAssociatedObject(m, kSwipeAdded, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    for (NSNumber *dir in @[@(UISwipeGestureRecognizerDirectionLeft), @(UISwipeGestureRecognizerDirectionRight)]) {
        UISwipeGestureRecognizer *s = [[UISwipeGestureRecognizer alloc] initWithTarget:[MPSwipeTarget shared] action:@selector(swiped:)];
        s.direction = dir.unsignedIntegerValue;
        s.delegate = [MPSwipeTarget shared];
        s.cancelsTouchesInView = YES; // a swipe shouldn't also count as a tap that opens the player
        [m addGestureRecognizer:s];
    }
}

// LiquidAss enlarges the bottom area (tab bar and the bar above it) while you touch the tab bar.
// The now playing pill counters that scale every frame, so it stays its size.
static const void *kDragT = &kDragT, *kCounterT = &kCounterT;
// the pill's inside moves by our drag (Extras.h) on top of the LiquidAss counter-scale; both are sublayer transforms
static void ApplyPillST(UIView *v) {
    NSValue *d = objc_getAssociatedObject(v, kDragT), *c = objc_getAssociatedObject(v, kCounterT);
    CATransform3D t = CATransform3DConcat(d ? d.CATransform3DValue : CATransform3DIdentity, c ? c.CATransform3DValue : CATransform3DIdentity);
    if (!CATransform3DEqualToTransform(v.layer.sublayerTransform, t)) {
        [CATransaction begin]; [CATransaction setDisableActions:YES]; v.layer.sublayerTransform = t; [CATransaction commit];
    }
}
@interface MPSteady : NSObject
@property (nonatomic, weak) UIView *mini;
@property (nonatomic, strong) CADisplayLink *link;
+ (instancetype)shared;
@end
@implementation MPSteady
+ (instancetype)shared { static MPSteady *s; static dispatch_once_t o; dispatch_once(&o, ^{ s = [MPSteady new]; }); return s; }
- (void)watch:(UIView *)m {
    if (!LGPresent()) return;
    self.mini = m;
    if (!self.link) { self.link = [CADisplayLink displayLinkWithTarget:self selector:@selector(step)]; [self.link addToRunLoop:NSRunLoop.mainRunLoop forMode:NSRunLoopCommonModes]; }
}
- (void)step {
    UIView *m = self.mini;
    if (!m.window || !m.superview) { [self.link invalidate]; self.link = nil; return; }
    CGRect u = [m.superview convertRect:CGRectMake(0, 0, 100, 100) toView:nil];
    CGFloat sx = u.size.width / 100, sy = u.size.height / 100;
    CATransform3D t = (fabs(sx - 1) < 0.003 && fabs(sy - 1) < 0.003) || sx < 0.5 || sy < 0.5 ? CATransform3DIdentity : CATransform3DMakeScale(1 / sx, 1 / sy, 1);
    objc_setAssociatedObject(m, kCounterT, [NSValue valueWithCATransform3D:t], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (![m.layer animationForKey:@"mp.release"]) ApplyPillST(m);
}
@end
static void StylePill(UIView *m) {
    [[MPSteady shared] watch:m];
    CGFloat r = m.bounds.size.height / 2;
    if (m.layer.cornerRadius != r) {
        m.layer.cornerRadius = r;
        m.layer.cornerCurve = kCACornerCurveContinuous;
    }
    if (!objc_getAssociatedObject(m, kStyled)) {
        objc_setAssociatedObject(m, kStyled, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        m.clipsToBounds = YES;
        m.layer.borderWidth = 0.75;
        m.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
    }
    // Own glass background, so the pill still has one when the gray blur is hidden.
    UIView *glass = [m viewWithTag:GLASS_TAG];
    if (gHideBG && !glass) {
        UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemThinMaterialDark]];
        g.tag = GLASS_TAG;
        g.userInteractionEnabled = NO;
        g.frame = m.bounds;
        g.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [m insertSubview:g atIndex:0];
    } else if (!gHideBG && glass) {
        [glass removeFromSuperview];
    }
    ApplyPillTransform(m, NO);
    AddSwipes(m);
}

static void UnstylePill(UIView *m) {
    if (!m || !objc_getAssociatedObject(m, kStyled)) return;
    objc_setAssociatedObject(m, kStyled, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    NSValue *last = objc_getAssociatedObject(m, kApplied);
    if (last && CGAffineTransformEqualToTransform(m.transform, last.CGAffineTransformValue)) m.transform = CGAffineTransformIdentity;
    objc_setAssociatedObject(m, kApplied, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    m.layer.cornerRadius = 0;
    m.layer.borderWidth = 0;
    [[m viewWithTag:GLASS_TAG] removeFromSuperview];
}

// The bar's content lives INSIDE the effect view we hide, so hiding the effect
// view would hide the bar too. Instead, clear only the blur layers and keep the
// content view visible.
static void SetBackdropClear(UIView *palette, BOOL clear) {
    if (!palette) return;
    for (UIView *s in palette.subviews) {
        if (![s isKindOfClass:[UIVisualEffectView class]]) continue;
        UIVisualEffectView *ev = (UIVisualEffectView *)s;
        for (UIView *part in ev.subviews) {
            if (part == ev.contentView) continue;
            if (clear) {
                if (part.alpha != 0) { part.alpha = 0; objc_setAssociatedObject(part, kHiddenBG, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
            } else if (objc_getAssociatedObject(part, kHiddenBG)) {
                part.alpha = 1;
                objc_setAssociatedObject(part, kHiddenBG, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
    }
}

#pragma mark - debug overlay

static void CollectCandidates(UIView *view, UIView *root, CGRect tabRect, UITabBar *tb, int depth, NSMutableArray *out) {
    for (UIView *sub in view.subviews) {
        if (out.count >= 10) return;
        if (sub == tb || sub.tag == DEBUG_TAG || sub.tag == GLASS_TAG || sub.tag == MARQUEE_TAG || [sub isKindOfClass:[UIScrollView class]]) continue;
        CGRect r = UntransformedRect(sub, root);
        if (!CGRectIsNull(r)) {
            CGFloat gap = CGRectGetMinY(tabRect) - CGRectGetMaxY(r);
            if (r.size.width >= root.bounds.size.width * 0.6 && r.size.height >= 30 && r.size.height <= 220 && gap > -160 && gap < 60) {
                NSString *name = NSStringFromClass([sub class]);
                if (name.length > 40) name = [@"…" stringByAppendingString:[name substringFromIndex:name.length - 39]];
                [out addObject:[NSString stringWithFormat:@"%@ h=%.0f gap=%.0f d=%d a=%.1f%@", name, r.size.height, gap, depth, sub.alpha, sub.hidden ? @" hidden" : @""]];
            }
        }
        if (depth < 6) CollectCandidates(sub, root, tabRect, tb, depth + 1, out);
    }
}

static CGFloat gDebugY = 110;
@interface MPDebugDrag : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end
@implementation MPDebugDrag
+ (instancetype)shared { static MPDebugDrag *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPDebugDrag new]; }); return t; }
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }
- (void)pan:(UIPanGestureRecognizer *)g {
    UIView *l = [g.view viewWithTag:DEBUG_TAG];
    if (!l) return;
    static CGFloat startY;
    if (g.state == UIGestureRecognizerStateBegan) startY = gDebugY;
    CGFloat maxY = g.view.bounds.size.height - 60;
    gDebugY = MAX(0, MIN(maxY, startY + [g translationInView:g.view].y));
    CGRect f = l.frame; f.origin.y = gDebugY; l.frame = f;
}
@end
static void UpdateDebug(UITabBar *tb, UIView *root, CGRect tabRect, UIView *mini) {
    UIWindow *w = tb.window;
    if (!w) return;
    UILabel *l = (UILabel *)[w viewWithTag:DEBUG_TAG];
    if (!gDebug || PlayerIsUp(w, NULL)) { [l removeFromSuperview]; return; }
    if (![l isKindOfClass:[UILabel class]]) {
        l = [UILabel new];
        l.tag = DEBUG_TAG;
        l.numberOfLines = 0;
        l.font = [UIFont monospacedSystemFontOfSize:10 weight:UIFontWeightRegular];
        l.textColor = UIColor.whiteColor;
        l.backgroundColor = [UIColor colorWithRed:0.35 green:0 blue:0.35 alpha:0.85];
        l.userInteractionEnabled = NO;
        l.layer.cornerRadius = 8;
        l.clipsToBounds = YES;
        [w addSubview:l];
        static const void *kDbgPan = &kDbgPan;
        if (!objc_getAssociatedObject(w, kDbgPan)) {
            // Two fingers anywhere move the box up / down; one finger still uses the app.
            UIPanGestureRecognizer *p = [[UIPanGestureRecognizer alloc] initWithTarget:[MPDebugDrag shared] action:@selector(pan:)];
            p.minimumNumberOfTouches = 2; p.maximumNumberOfTouches = 2;
            p.cancelsTouchesInView = NO; p.delaysTouchesBegan = NO; p.delaysTouchesEnded = NO;
            p.delegate = [MPDebugDrag shared];
            [w addGestureRecognizer:p];
            objc_setAssociatedObject(w, kDbgPan, p, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
    }
    NSMutableArray *c = [NSMutableArray array];
    CollectCandidates(root, root, tabRect, tb, 0, c);
    NSString *found = @"none";
    if (mini) {
        NSString *n = NSStringFromClass([mini class]);
        if (n.length > 40) n = [@"…" stringByAppendingString:[n substringFromIndex:n.length - 39]];
        found = [NSString stringWithFormat:@"%@ h=%.0f", n, mini.bounds.size.height];
    }
    NSString *text = [NSString stringWithFormat:@" MusicPill 1.9 debug\n prefs: %@\n rename=%d round=%d size=%d swipe=%d\n tab y=%.0f h=%.0f\n PICKED: %@\n title: %@\n album: %@\n nav: %@\n float: %@\n collapse: %@\n %@",
                      gPrefsSource, gRename, gRound, gSize, gSwipe,
                      CGRectGetMinY(tabRect), tabRect.size.height, found, gMarqueeDebug, gAlbumDebug, gNavDebug, gFloatDebug, gCollapseDebug,
                      [c componentsJoinedByString:@"\n "]];
    if (![l.text isEqualToString:text]) l.text = text;
    CGFloat width = w.bounds.size.width - 24;
    CGSize s = [l sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)];
    CGRect f = CGRectMake(12, gDebugY, width, s.height + 8);
    if (!CGRectEqualToRect(l.frame, f)) l.frame = f;
    [w bringSubviewToFront:l];
}

#pragma mark - driver

static void SetCollapsed(BOOL collapse, BOOL animated);
static void Update(UITabBar *tb) {
    FixTabItems(tb);
    // Full player open: bars back to normal so Music's own animation looks right.
    if (gCollapsed) {
        UIViewController *rv = tb.window.rootViewController;
        if (PresentedPlayer(rv)) SetCollapsed(NO, NO);
        else { UIView *m = MPWeakGet(tb, kMini); if (m.alpha > 0.01) m.alpha = 0; }
    }
    UIView *root = tb.superview;
    if (!root || !tb.window) return;
    CGRect tabRect = UntransformedRect(tb, root);

    UIView *palette = FindPalette(root, 0);
    SetBackdropClear(palette, gRound && gHideBG);

    UIView *mini = MPWeakGet(tb, kMini);
    if (gRound) {
        // Stick with the bar we already picked while it's on screen and bar-sized.
        // Re-picking is what caused two nested pills in 0.3.0.
        BOOL keep = mini && mini.window && [mini isDescendantOfView:root] && BarSized(mini, root);
        if (!keep) {
            UIView *byName = FindByName(root, root, tabRect, tb, 0);
            UIView *found = byName ? InnerContent(byName) : FindByShape(root, root, tabRect, tb, 0);
            if (found != mini) UnstylePill(mini);
            mini = found;
            MPWeakSet(tb, kMini, mini);
        }
        if (mini) StylePill(mini);
    } else if (mini) {
        UnstylePill(mini);
    }
    UpdateDebug(tb, root, tabRect, gRound ? mini : nil);
}

#pragma mark - iOS 26 collapse

static __weak UIView *gGooCircle;
static CADisplayLink *gGooLink;
static UIVisualEffectView *gGooBridge;
static CFTimeInterval gGooEnd;
static CGFloat gGooReleaseAlpha;
// The neck between two circles that are about to merge (metaball): two curves
// leaving each circle's edge and pinching in toward the middle. nil when apart.
static UIBezierPath *GooPath(CGFloat r1, CGFloat r2, CGPoint c1, CGPoint c2, CGFloat maxDist) {
    CGFloat d = hypot(c2.x - c1.x, c2.y - c1.y);
    if (r1 <= 0 || r2 <= 0 || d > maxDist || d <= fabs(r1 - r2)) return nil;
    CGFloat v = 0.5, handle = 2.4;
    CGFloat u1 = 0, u2 = 0;
    if (d < r1 + r2) {
        u1 = acos(MAX(-1, MIN(1, (r1 * r1 + d * d - r2 * r2) / (2 * r1 * d))));
        u2 = acos(MAX(-1, MIN(1, (r2 * r2 + d * d - r1 * r1) / (2 * r2 * d))));
    }
    CGFloat ang = atan2(c2.y - c1.y, c2.x - c1.x);
    CGFloat spread = acos(MAX(-1, MIN(1, (r1 - r2) / d)));
    CGFloat a1 = ang + u1 + (spread - u1) * v, a2 = ang - u1 - (spread - u1) * v;
    CGFloat a3 = ang + M_PI - u2 - (M_PI - u2 - spread) * v, a4 = ang - M_PI + u2 + (M_PI - u2 - spread) * v;
    CGPoint p1 = CGPointMake(c1.x + r1 * cos(a1), c1.y + r1 * sin(a1));
    CGPoint p2 = CGPointMake(c1.x + r1 * cos(a2), c1.y + r1 * sin(a2));
    CGPoint p3 = CGPointMake(c2.x + r2 * cos(a3), c2.y + r2 * sin(a3));
    CGPoint p4 = CGPointMake(c2.x + r2 * cos(a4), c2.y + r2 * sin(a4));
    CGFloat total = r1 + r2;
    CGFloat d2 = MIN(v * handle, hypot(p3.x - p1.x, p3.y - p1.y) / total) * MIN(1, d * 2 / total);
    CGFloat h1 = r1 * d2, h2 = r2 * d2;
    CGPoint k1 = CGPointMake(p1.x + h1 * cos(a1 - M_PI_2), p1.y + h1 * sin(a1 - M_PI_2));
    CGPoint k2 = CGPointMake(p2.x + h1 * cos(a2 + M_PI_2), p2.y + h1 * sin(a2 + M_PI_2));
    CGPoint k3 = CGPointMake(p3.x + h2 * cos(a3 + M_PI_2), p3.y + h2 * sin(a3 + M_PI_2));
    CGPoint k4 = CGPointMake(p4.x + h2 * cos(a4 - M_PI_2), p4.y + h2 * sin(a4 - M_PI_2));
    UIBezierPath *b = [UIBezierPath bezierPath];
    // Only the neck itself: its ends follow each circle's own edge (the side facing
    // the other one), so it never lies over the circles (that showed as a darker
    // half circle). The circles stay whole and the neck joins their edges.
    CGFloat e2 = a4; while (e2 < a3) e2 += 2 * M_PI;
    CGFloat e1 = a1; while (e1 < a2) e1 += 2 * M_PI;
    [b moveToPoint:p1];
    [b addCurveToPoint:p3 controlPoint1:k1 controlPoint2:k3];
    [b addArcWithCenter:c2 radius:r2 startAngle:a3 endAngle:e2 clockwise:YES];
    [b addCurveToPoint:p2 controlPoint1:k4 controlPoint2:k2];
    [b addArcWithCenter:c1 radius:r1 startAngle:a2 endAngle:e1 clockwise:YES];
    [b closePath];
    return b;
}
@interface MPCollapse : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
- (void)tapTab;
- (void)tapSearch;
- (void)jelly:(UILongPressGestureRecognizer *)g;
@end


static UIView *TabButtonRow(UITabBar *tb, CGFloat *rowY, UIView *root) {
    UIView *first = nil;
    for (UIView *s in tb.subviews) if ([NSStringFromClass([s class]) containsString:@"TabBarButton"] && !s.hidden) { first = s; break; }
    if (first) *rowY = CGRectGetMidY([first.superview convertRect:first.frame toView:root]);
    else *rowY = CGRectGetMinY(UntransformedRect(tb, root)) + 28;
    return first;
}

static __weak UITabBarItem *gLastOtherTab;
static BOOL IsSearchItem(UITabBar *tb, UITabBarItem *it) {
    if (!it) return NO;
    if ([it.title.lowercaseString containsString:@"search"]) return YES;
    return it == tb.items.lastObject && tb.items.count >= 4;
}
static UIImage *SelectedTabImage(UITabBar *tb) {
    UITabBarItem *it = tb.selectedItem;
    if (IsSearchItem(tb, it)) it = gLastOtherTab ?: tb.items[MAX(0, (NSInteger)tb.items.count - 2)];
    else if (it) gLastOtherTab = it;
    UIImage *img = it.selectedImage ?: it.image;
    if (!img) return nil;
    // Tab bar images are drawn small; in the circle they get the search icon's size.
    if (img.isSymbolImage) {
        img = [img imageByApplyingSymbolConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:22 weight:UIImageSymbolWeightSemibold]];
    } else if (img.size.height > 0 && img.size.height < 27) {
        CGFloat s = 27 / img.size.height;
        CGSize ns = CGSizeMake(round(img.size.width * s), 27);
        UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:ns];
        UIImage *src = [img imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
        img = [r imageWithActions:^(UIGraphicsImageRendererContext *c) { [src drawInRect:CGRectMake(0, 0, ns.width, ns.height)]; }];
    }
    return [img imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
}

// Light mode: frosted white glass with a soft grey rim and shadow (iOS 26), not the
// tab bar's dark glass. Dark mode keeps the dark glass. Used by the pill and the
// Home / Search circles next to the minimized pill.
static void FrostGlass(UIVisualEffectView *g, UIView *shadowHost) {
    if (![g isKindOfClass:[UIVisualEffectView class]]) return;
    LGCompatRegister(g);
    BOOL light = g.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark;
    NSNumber *was = objc_getAssociatedObject(g, (const void *)&FrostGlass);
    if (!was || was.boolValue != light) {
        objc_setAssociatedObject(g, (const void *)&FrostGlass, @(light), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        UIView *tint = [g.contentView viewWithTag:0x4D50574C];
        if (light) {
            g.effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialLight];
            if (!tint) {
                tint = [[UIView alloc] initWithFrame:g.contentView.bounds];
                tint.tag = 0x4D50574C; tint.userInteractionEnabled = NO;
                tint.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
                [g.contentView insertSubview:tint atIndex:0];
            }
            tint.backgroundColor = [UIColor colorWithWhite:1 alpha:0.62];
            g.layer.borderWidth = 0.8;
            g.layer.borderColor = [UIColor colorWithWhite:0 alpha:0.08].CGColor;
            shadowHost.layer.shadowColor = UIColor.blackColor.CGColor;
            shadowHost.layer.shadowOpacity = 0.12; shadowHost.layer.shadowRadius = 14; shadowHost.layer.shadowOffset = CGSizeMake(0, 4);
        } else {
            g.effect = TabGlassEffect();
            [tint removeFromSuperview];
            g.layer.borderWidth = 0.75;
            g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.2].CGColor;
            shadowHost.layer.shadowOpacity = 0;
        }
    }
    UIView *tintNow = [g.contentView viewWithTag:0x4D50574C];
    for (CALayer *l in tintNow.layer.sublayers) if ([l.name isEqualToString:@"mp.shine"] && !CGRectEqualToRect(l.frame, tintNow.bounds)) {
        [CATransaction begin]; [CATransaction setDisableActions:YES]; l.frame = tintNow.bounds; l.cornerRadius = g.layer.cornerRadius; l.masksToBounds = YES; [CATransaction commit];
    }
    if (shadowHost.layer.shadowOpacity > 0 && !CGRectIsEmpty(shadowHost.bounds)) {
        CGFloat r = MIN(shadowHost.bounds.size.width, shadowHost.bounds.size.height) / 2;
        shadowHost.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:shadowHost.bounds cornerRadius:r].CGPath;
    }
}
// Album color glow: a soft wash of the cover's main color inside the glass.
#define GLOW_TAG 0x4D50474C
static void ApplyGlow(UIVisualEffectView *g, BOOL animated) {
    if (![g isKindOfClass:[UIVisualEffectView class]]) return;
    UIView *glow = [g.contentView viewWithTag:GLOW_TAG];
    if (!gAlbumGlow || !gGlowColor) { if (glow.alpha > 0) [UIView animateWithDuration:animated ? 0.5 : 0 animations:^{ glow.alpha = 0; }]; return; }
    if (!glow) {
        glow = [[UIView alloc] initWithFrame:g.contentView.bounds];
        glow.tag = GLOW_TAG; glow.userInteractionEnabled = NO; glow.alpha = 0;
        glow.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [g.contentView addSubview:glow];
    }
    BOOL light = g.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark;
    CGFloat h = 0, sa = 0, b = 0, a = 0;
    [gGlowColor getHue:&h saturation:&sa brightness:&b alpha:&a];
    UIColor *c = [UIColor colorWithHue:h saturation:MIN(1, sa * 1.35) brightness:light ? MAX(b, 0.75) : MIN(MAX(b, 0.45), 0.85) alpha:1];
    CGFloat want = sa < 0.12 ? 0 : (light ? 0.30 : 0.38);   // black & white covers: no tint
    if ([glow.backgroundColor isEqual:c] && fabs(glow.alpha - want) < 0.01) return;
    void (^go)(void) = ^{ glow.backgroundColor = c; glow.alpha = want; };
    if (animated) [UIView animateWithDuration:0.6 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:go completion:nil];
    else go();
}
// The cover's main color: shrink it to a few pixels and average them, leaning
// toward the most colorful ones so a bright accent isn't washed out by black.
static UIColor *MainColorOf(UIImage *img) {
    CGImageRef cg = img.CGImage;
    if (!cg) return nil;
    const int N = 12;
    uint8_t px[N * N * 4];
    memset(px, 0, sizeof(px));
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(px, N, N, 8, N * 4, cs, kCGImageAlphaPremultipliedLast);
    CGColorSpaceRelease(cs);
    if (!ctx) return nil;
    CGContextSetInterpolationQuality(ctx, kCGInterpolationMedium);
    CGContextDrawImage(ctx, CGRectMake(0, 0, N, N), cg);
    CGContextRelease(ctx);
    double r = 0, gg = 0, bb = 0, wsum = 0;
    for (int i = 0; i < N * N; i++) {
        double R = px[i*4] / 255.0, G = px[i*4+1] / 255.0, B = px[i*4+2] / 255.0;
        double mx = MAX(R, MAX(G, B)), mn = MIN(R, MIN(G, B));
        double sat = mx > 0 ? (mx - mn) / mx : 0;
        double wt = 0.15 + sat * sat * 3 + (mx > 0.2 ? 0.2 : 0);
        r += R * wt; gg += G * wt; bb += B * wt; wsum += wt;
    }
    if (wsum <= 0) return nil;
    return [UIColor colorWithRed:r / wsum green:gg / wsum blue:bb / wsum alpha:1];
}
static UIView *GlassCircle(NSString *ident, UIView *host) {
    for (UIView *v in host.subviews) if ([v.accessibilityIdentifier isEqualToString:ident]) return v;
    UIView *c = [UIView new];
    c.accessibilityIdentifier = ident;
    c.clipsToBounds = NO;
    UIView *g = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
    g.tag = 1; g.userInteractionEnabled = NO; g.clipsToBounds = YES;
    g.layer.cornerCurve = kCACornerCurveContinuous;
    g.layer.borderWidth = 0.75; g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
    [c addSubview:g];
    UIImageView *iv = [UIImageView new];
    iv.tag = 2; iv.contentMode = UIViewContentModeCenter; iv.userInteractionEnabled = NO;
    [c addSubview:iv];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:[MPCollapse shared]
                                                                          action:[ident isEqualToString:@"tab"] ? @selector(tapTab) : @selector(tapSearch)];
    [c addGestureRecognizer:tap];
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[MPCollapse shared] action:@selector(jelly:)];
    lp.minimumPressDuration = 0;
    lp.cancelsTouchesInView = NO;
    lp.delegate = (id<UIGestureRecognizerDelegate>)[MPCollapse shared];
    [c addGestureRecognizer:lp];
    [host addSubview:c];
    return c;
}
static void RebuildCircleGlass(UIView *c) {
    UIView *old = [c viewWithTag:1];
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
    g.tag = 1; g.userInteractionEnabled = NO; g.clipsToBounds = YES;
    g.layer.cornerCurve = kCACornerCurveContinuous;
    g.layer.borderWidth = 0.75; g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
    g.frame = old ? old.frame : c.bounds; g.layer.cornerRadius = old.layer.cornerRadius;
    [c insertSubview:g atIndex:0];
    [old removeFromSuperview];
    FrostGlass(g, c);
    PillGlassLevel(g);
}
static void LayoutCircle(UIView *c, CGRect f) {
    c.bounds = CGRectMake(0, 0, f.size.width, f.size.height);
    c.center = CGPointMake(CGRectGetMidX(f), CGRectGetMidY(f));
    UIView *g = [c viewWithTag:1];
    g.frame = c.bounds;
    g.layer.cornerRadius = MIN(f.size.width, f.size.height) / 2;
    [c viewWithTag:2].frame = c.bounds;
    FrostGlass((UIVisualEffectView *)g, c);
    ApplyGlow((UIVisualEffectView *)g, YES);
    PillGlassLevel((UIVisualEffectView *)g);
}

@interface MPPassHost : UIView @end
@implementation MPPassHost
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e { UIView *h = [super hitTest:p withEvent:e]; return h == self ? nil : h; }
@end

static UIView *CollapseHost(UITabBar *tb) {
    UIView *root = tb.superview;
    UIView *h = [root viewWithTag:COLLAPSE_TAG];
    if (h.superview != root) {
        h = [MPPassHost new];
        h.tag = COLLAPSE_TAG;
        [root addSubview:h];
    }
    [root bringSubviewToFront:h];
    h.frame = root.bounds;
    return h;
}



static void SetCollapsedFwd(BOOL c);
// ---- our compact iOS 26 pill (shown only while collapsed) ----
typedef Boolean (*MRSendFn)(int command, CFDictionaryRef options);
static void SendMR(int cmd) {
    static MRSendFn send; static dispatch_once_t once;
    dispatch_once(&once, ^{
        void *h = dlopen("/System/Library/PrivateFrameworks/MediaRemote.framework/MediaRemote", RTLD_LAZY);
        if (h) send = (MRSendFn)dlsym(h, "MRMediaRemoteSendCommand");
    });
    if (send) send(cmd, NULL);
}

// Stand-in for a gesture recognizer so Music's tap handler sees "ended".
@interface MPGRProxy : NSProxy
@property (nonatomic, strong) UIGestureRecognizer *gr;
@end
@implementation MPGRProxy
- (UIGestureRecognizerState)state { return UIGestureRecognizerStateEnded; }
- (BOOL)isKindOfClass:(Class)c { return [_gr isKindOfClass:c]; }
- (BOOL)respondsToSelector:(SEL)s { return [_gr respondsToSelector:s]; }
- (NSMethodSignature *)methodSignatureForSelector:(SEL)s { return [_gr methodSignatureForSelector:s]; }
- (void)forwardInvocation:(NSInvocation *)i { [i invokeWithTarget:_gr]; }
@end

static NSString *gOpenDebug = @"-";
// Open the full player the way a tap on Music's bar does.
static BOOL OpenPlayer(UIView *mini) {
    for (UIView *v = mini; v; v = v.superview) {
        for (UIGestureRecognizer *g in v.gestureRecognizers) {
            if (![g isKindOfClass:[UITapGestureRecognizer class]] || !g.enabled) continue;
            NSArray *targets = nil;
            @try { targets = [g valueForKey:@"_targets"]; } @catch (__unused id e) {}
            for (id tg in targets) {
                id target = nil; SEL action = NULL;
                @try { target = [tg valueForKey:@"_target"]; } @catch (__unused id e) {}
                Ivar iv = class_getInstanceVariable([tg class], "_action");
                if (iv) action = *(SEL *)((uint8_t *)(__bridge void *)tg + ivar_getOffset(iv));
                if (!target || !action || ![target respondsToSelector:action]) continue;
                NSString *tc = NSStringFromClass([target class]);
                if ([tc isEqualToString:@"MPMiniPill"] || [tc isEqualToString:@"MPCollapse"] || [tc isEqualToString:@"MPSwipeTarget"]) continue;
                MPGRProxy *p = [MPGRProxy alloc]; p.gr = g;
                ((void (*)(id, SEL, id))objc_msgSend)(target, action, p);
                gOpenDebug = [NSString stringWithFormat:@"tap -[%@ %@]", tc, NSStringFromSelector(action)];
                return YES;
            }
        }
        if ([NSStringFromClass([v class]) isEqualToString:@"PaletteContainerView"] || [NSStringFromClass([v class]) hasSuffix:@".PaletteContainerView"]) break;
    }
    // A control covering the bar (Music may use a button).
    NSMutableArray *stack = [NSMutableArray arrayWithObject:mini ?: [UIView new]];
    for (UIView *v = mini.superview; v && stack.count < 4; v = v.superview) [stack addObject:v];
    for (UIView *top in [stack copy]) {
        if ([top isKindOfClass:[UIControl class]] && top.bounds.size.width > mini.bounds.size.width * 0.6) {
            [(UIControl *)top sendActionsForControlEvents:UIControlEventTouchUpInside];
            gOpenDebug = [NSString stringWithFormat:@"control %@", NSStringFromClass([top class])];
            return YES;
        }
    }
    // Accessibility: the bar's own "activate".
    for (UIView *v = mini; v; v = v.superview) {
        if (v.isAccessibilityElement && [v accessibilityActivate]) { gOpenDebug = [NSString stringWithFormat:@"a11y %@", NSStringFromClass([v class])]; return YES; }
        if ([NSStringFromClass([v class]) hasSuffix:@"PaletteContainerView"]) break;
    }
    gOpenDebug = @"nothing found to open the player";
    return NO;
}

static NSString *MusicBarTitle(UIView *mini);
static BOOL gEverPlayed;   // something has played since Music opened
static void UpNextCheck(NSDictionary *info, NSString *title, UIView *pill);
static int gNowPlayingPID;  // the app whose song MediaRemote reports
static NSArray *gQueueCache;          // songs after the current one, as the queue page lists them
static NSString *gQueueCacheFor;      // the song playing when they were read
static NSString *gPinsDebug = @"-";
static BOOL gOtherApp;      // that app isn't Music (YouTube etc.)
// One of Music's own (hidden) bar buttons, by its symbol: so play / next act on
// Music even when another app is the one "now playing".
static UIControl *MusicBarButton(NSArray *syms) {
    UIView *mini = gLastTabBar ? MPWeakGet(gLastTabBar, kMini) : nil;
    if (!mini) return nil;
    NSMutableArray *st = [NSMutableArray arrayWithObject:mini];
    int g = 0;
    while (st.count && g++ < 200) {
        UIView *v = st.lastObject; [st removeLastObject];
        if ([v isKindOfClass:NSClassFromString(@"MPMiniPill")]) continue;
        if ([v isKindOfClass:[UIControl class]]) {
            NSMutableArray *is = [NSMutableArray arrayWithObject:v];
            int gi = 0;
            while (is.count && gi++ < 20) {
                UIView *x = is.lastObject; [is removeLastObject];
                NSString *d = [x isKindOfClass:[UIImageView class]] ? ((UIImageView *)x).image.description : nil;
                if ([x isKindOfClass:[UIButton class]]) d = [((UIButton *)x) imageForState:UIControlStateNormal].description ?: d;
                for (NSString *sym in syms) if ([d containsString:sym]) return (UIControl *)v;
                [is addObjectsFromArray:x.subviews];
            }
        }
        [st addObjectsFromArray:v.subviews];
    }
    return nil;
}
@interface MPMiniPill : UIView
@property (nonatomic, strong) UIView *glass;
@property (nonatomic, strong) UIImageView *art, *badge;
@property (nonatomic, strong) UILabel *title, *artist, *title2;
@property (nonatomic, strong) UIView *titleBox, *titleStrip;
@property (nonatomic, strong) CAGradientLayer *fade;
@property (nonatomic, copy) NSString *scrollKey;
@property (nonatomic, strong) UIButton *play, *next;
@property (nonatomic) BOOL compact;
- (void)refresh;
@end
@implementation MPMiniPill
- (instancetype)initWithFrame:(CGRect)f {
    if (!(self = [super initWithFrame:f])) return nil;
    _glass = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
    _glass.userInteractionEnabled = NO; _glass.clipsToBounds = YES;
    _glass.layer.cornerCurve = kCACornerCurveContinuous;
    _glass.layer.borderWidth = 0.75; _glass.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
    [self addSubview:_glass];
    _art = [UIImageView new]; _art.contentMode = UIViewContentModeScaleAspectFill; _art.clipsToBounds = YES;
    _art.layer.cornerRadius = 8; _art.layer.cornerCurve = kCACornerCurveContinuous;
    _art.backgroundColor = [UIColor colorWithWhite:1 alpha:0.12];
    [self addSubview:_art];
    // Title lives in a clipped box with faded edges so it can scroll.
    _titleBox = [UIView new]; _titleBox.clipsToBounds = YES; _titleBox.userInteractionEnabled = NO;
    [self addSubview:_titleBox];
    _titleStrip = [UIView new]; [_titleBox addSubview:_titleStrip];
    _title = [UILabel new]; _title.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold]; _title.textColor = GlassIcon();
    [_titleStrip addSubview:_title];
    _title2 = [UILabel new]; _title2.font = _title.font; _title2.textColor = _title.textColor; _title2.hidden = YES;
    [_titleStrip addSubview:_title2];
    _fade = [CAGradientLayer layer];
    _fade.startPoint = CGPointMake(0, 0.5); _fade.endPoint = CGPointMake(1, 0.5);
    _artist = [UILabel new]; _artist.font = [UIFont systemFontOfSize:14 weight:UIFontWeightRegular]; _artist.textColor = GlassIconDim();
    [self addSubview:_artist];
    _badge = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"e.square.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:12 weight:UIImageSymbolWeightMedium]]];
    _badge.tintColor = GlassIconDim(); _badge.contentMode = UIViewContentModeCenter;
    [self addSubview:_badge];
    _play = [UIButton buttonWithType:UIButtonTypeSystem];
    _play.tintColor = GlassIcon();
    [_play addTarget:self action:@selector(togglePlay) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_play];
    _next = [UIButton buttonWithType:UIButtonTypeSystem];
    _next.tintColor = GlassIcon();
    [_next setImage:[UIImage systemImageNamed:@"forward.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:20 weight:UIImageSymbolWeightSemibold]] forState:UIControlStateNormal];
    [_next addTarget:self action:@selector(skipNext) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_next];
    return self;
}
// Only our buttons take touches; taps and swipes anywhere else fall through to
// Music's own (invisible) bar underneath, which opens the player / skips.
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e {
    for (UIButton *b in @[_play, _next]) {
        if (b.hidden || b.alpha < 0.05) continue;
        if (CGRectContainsPoint(CGRectInset(b.frame, -4, -6), p)) return b;
    }
    return nil;
}
- (void)bumpDir:(NSNumber *)d { [self bump:d.doubleValue]; }
- (void)rebuildGlass {
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
    g.userInteractionEnabled = NO; g.clipsToBounds = YES;
    g.layer.cornerCurve = kCACornerCurveContinuous;
    g.layer.borderWidth = 0.75; g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
    g.frame = self.bounds; g.layer.cornerRadius = self.bounds.size.height / 2;
    [self insertSubview:g aboveSubview:_glass];
    [_glass removeFromSuperview];
    _glass = g;
    [self applyLook];
}
// Light mode: frosted white glass with a soft grey rim and shadow (iOS 26), not the
// tab bar's dark glass. Dark mode keeps the dark glass.
- (void)applyLook { FrostGlass((UIVisualEffectView *)_glass, self); ApplyGlow((UIVisualEffectView *)_glass, NO); PillGlassLevel((UIVisualEffectView *)_glass); }
- (void)traitCollectionDidChange:(UITraitCollection *)prev {
    [super traitCollectionDidChange:prev];
    [self setNeedsLayout];
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGSize S = self.bounds.size;
    _glass.frame = self.bounds; _glass.layer.cornerRadius = S.height / 2;
    [self applyLook];
    // Artwork a bit smaller, with more room around it (iOS 26).
    CGFloat a = round(S.height * 0.66);
    _art.frame = CGRectMake(12, round((S.height - a) / 2), a, a);
    _art.layer.cornerRadius = 7;
    CGFloat pw = 44, btns = _compact ? pw : pw * 2;
    CGFloat x = 12 + a + 11, maxW = S.width - x - btns - 8;
    CGFloat bw = _badge.hidden ? 0 : 18;
    CGFloat full = ceil([_title sizeThatFits:CGSizeMake(2000, 30)].width);
    CGFloat boxW = MIN(full, maxW - bw);
    BOOL scrolls = full > maxW - bw + 0.5;
    _titleBox.frame = CGRectMake(x, S.height / 2 - 21, boxW, 22);
    _title.frame = CGRectMake(0, 0, full, 22);
    CGFloat gap = 34;
    _title2.text = _title.text; _title2.hidden = !scrolls;
    _title2.frame = CGRectMake(full + gap, 0, full, 22);
    _titleStrip.frame = CGRectMake(0, 0, full * 2 + gap, 22);
    _badge.frame = CGRectMake(x + boxW + 3, S.height / 2 - 20, 15, 19);
    // Faded edges only while it scrolls.
    if (scrolls) {
        _fade.frame = _titleBox.bounds;
        CGFloat e = MIN(0.12, 14 / MAX(boxW, 1));
        _fade.colors = @[(id)UIColor.clearColor.CGColor, (id)UIColor.blackColor.CGColor, (id)UIColor.blackColor.CGColor, (id)UIColor.clearColor.CGColor];
        _fade.locations = @[@0, @(e), @(1 - e), @1];
        _titleBox.layer.mask = _fade;
    } else _titleBox.layer.mask = nil;
    NSString *key = [NSString stringWithFormat:@"%@|%.0f|%d", _title.text, boxW, scrolls];
    if (![key isEqualToString:_scrollKey]) {
        _scrollKey = key;
        [_titleStrip.layer removeAnimationForKey:@"marquee"];
        if (scrolls) {
            // iOS 26: rest, then glide left until the copy takes its place; repeat.
            CGFloat dist = full + gap, speed = 32, pause = 2.0;
            CFTimeInterval move = dist / speed, total = move + pause;
            CAKeyframeAnimation *m = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.x"];
            m.values = @[@0, @0, @(-dist)];
            m.keyTimes = @[@0, @(pause / total), @1];
            m.timingFunctions = @[[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear], [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear]];
            m.duration = total; m.repeatCount = HUGE_VALF;
            [_titleStrip.layer addAnimation:m forKey:@"marquee"];
        }
    }
    _artist.frame = CGRectMake(x, S.height / 2 + 1, maxW, 18);
    _next.frame = CGRectMake(S.width - pw - 8, (S.height - pw) / 2, pw, pw);
    _play.frame = CGRectMake(S.width - btns - 8, (S.height - pw) / 2, pw, pw);
    _next.alpha = _compact ? 0 : 1;
}
- (void)refresh {
    // Ask MediaRemote (async, off the main thread); never Music's own player.
    typedef void (*InfoFn)(dispatch_queue_t, void (^)(CFDictionaryRef));
    typedef void (*PlayingFn)(dispatch_queue_t, void (^)(Boolean));
    static InfoFn info; static PlayingFn playing; static dispatch_once_t once;
    dispatch_once(&once, ^{
        void *h = dlopen("/System/Library/PrivateFrameworks/MediaRemote.framework/MediaRemote", RTLD_LAZY);
        if (h) { info = (InfoFn)dlsym(h, "MRMediaRemoteGetNowPlayingInfo"); playing = (PlayingFn)dlsym(h, "MRMediaRemoteGetNowPlayingApplicationIsPlaying"); }
    });
    static void (*getPID)(dispatch_queue_t, void (^)(int));
    static dispatch_once_t once2;
    dispatch_once(&once2, ^{
        void *h = dlopen("/System/Library/PrivateFrameworks/MediaRemote.framework/MediaRemote", RTLD_LAZY);
        if (h) getPID = (void (*)(dispatch_queue_t, void (^)(int)))dlsym(h, "MRMediaRemoteGetNowPlayingApplicationPID");
    });
    if (getPID) getPID(dispatch_get_main_queue(), ^(int pid) { gNowPlayingPID = pid; });
    __weak MPMiniPill *weak = self;
    dispatch_queue_t q = dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0);
    if (info) info(q, ^(CFDictionaryRef d) {
        NSDictionary *dict = (__bridge NSDictionary *)d;
        NSString *title = dict[@"kMRMediaRemoteNowPlayingInfoTitle"], *artist = dict[@"kMRMediaRemoteNowPlayingInfoArtist"];
        NSString *albumName = dict[@"kMRMediaRemoteNowPlayingInfoAlbum"];
        if ([albumName isKindOfClass:[NSString class]]) dispatch_async(dispatch_get_main_queue(), ^{ gNowAlbum = albumName; });
        if ([title isKindOfClass:[NSString class]]) dispatch_async(dispatch_get_main_queue(), ^{ gNowTitle = title; });
        BOOL explicitTrack = [dict[@"kMRMediaRemoteNowPlayingInfoIsExplicitTrack"] boolValue];
        NSData *art = dict[@"kMRMediaRemoteNowPlayingInfoArtworkData"];
        static NSData *lastArt; static UIImage *lastImg;
        UIImage *img = nil;
        if ([art isKindOfClass:[NSData class]]) {
            if ([art isEqualToData:lastArt]) img = lastImg;
            else { img = [UIImage imageWithData:art]; lastArt = art; lastImg = img; }
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            MPMiniPill *me = weak; if (!me) return;
            // Music just opened: it remembers the last song, but nothing is playing
            // yet, so say "Not Playing" until you start something.
            if (!gEverPlayed) {
                if (![me.title.text isEqualToString:@"Not Playing"]) me.title.text = @"Not Playing";
                if (me.artist.text.length) me.artist.text = @"";
                me.badge.hidden = YES; me.art.image = nil;
                [me setNeedsLayout];
                return;
            }
            BOOL have = [title isKindOfClass:[NSString class]] && [title length];
            if (have) { @try { UpNextCheck(dict, title, me); } @catch (__unused id e) {} }
            // Another app (YouTube...) is the one playing: MediaRemote reports its
            // video. Show Music's own song instead (what Music's bar says), no art.
            UIView *mb = gLastTabBar ? MPWeakGet(gLastTabBar, kMini) : nil;
            NSString *barTitle = mb ? MusicBarTitle(mb) : nil;
            BOOL otherPID = gNowPlayingPID > 0 && gNowPlayingPID != getpid();
            gOtherApp = have && otherPID && barTitle.length && ![barTitle isEqualToString:title];
            if (gOtherApp) {
                NSString *t3 = [barTitle isEqualToString:@"Not Playing"] ? @"Not Playing" : barTitle;
                if (![me.title.text isEqualToString:t3]) me.title.text = t3;
                if (me.artist.text.length) me.artist.text = @"";
                me.badge.hidden = YES; me.art.image = nil;
                if (![me.play.accessibilityValue isEqualToString:@"play.fill"]) {
                    me.play.accessibilityValue = @"play.fill";
                    [me.play setImage:[UIImage systemImageNamed:@"play.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:20 weight:UIImageSymbolWeightSemibold]] forState:UIControlStateNormal];
                }
                [me setNeedsLayout];
                return;
            }
            if (!have && me.title.text.length && ![me.title.text isEqualToString:@"Not Playing"]) return;   // keep the last song
            if (!have) {
                UIView *m = gLastTabBar ? MPWeakGet(gLastTabBar, kMini) : nil;
                NSString *mt = m ? MusicBarTitle(m) : nil;
                if (mt.length && ![mt isEqualToString:@"Not Playing"]) { if (![me.title.text isEqualToString:mt]) me.title.text = mt; [me setNeedsLayout]; return; }
            }
            NSString *t2 = have ? title : @"Not Playing";
            NSString *a2 = [artist isKindOfClass:[NSString class]] ? artist : @"";
            if (![me.title.text isEqualToString:t2]) me.title.text = t2;
            if (![me.artist.text isEqualToString:a2]) me.artist.text = a2;
            me.badge.hidden = !explicitTrack;
            if (img && me.art.image != img) {
                me.art.image = img;
                UIImage *src = img;
                dispatch_async(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
                    UIColor *c = MainColorOf(src);
                    dispatch_async(dispatch_get_main_queue(), ^{
                        MPMiniPill *me2 = weak; if (!me2 || !c) return;
                        gGlowColor = c;
                        ApplyGlow((UIVisualEffectView *)me2.glass, YES);
                        // The Home / Search circles next to the minimized pill too, right away
                        // (they only updated when the pill was expanded and minimized again).
                        for (UIView *v in me2.superview.subviews)
                            if ([v.accessibilityIdentifier isEqualToString:@"tab"] || [v.accessibilityIdentifier isEqualToString:@"search"])
                                ApplyGlow((UIVisualEffectView *)[v viewWithTag:1], YES);
                    });
                });
            }
            else if (!img && !have) me.art.image = nil;
            [me setNeedsLayout];
        });
    });
    if (playing) playing(q, ^(Boolean p) {
        dispatch_async(dispatch_get_main_queue(), ^{
            MPMiniPill *me = weak; if (!me) return;
            if (gOtherApp) return;
            if (p && !gEverPlayed) { gEverPlayed = YES; [me refresh]; }
            NSString *sym = p ? @"pause.fill" : @"play.fill";
            if (![me.play.accessibilityValue isEqualToString:sym]) {
                me.play.accessibilityValue = sym;
                [me.play setImage:[UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:20 weight:UIImageSymbolWeightSemibold]] forState:UIControlStateNormal];
            }
        });
    });
}
- (void)skipNext {
    UIControl *mbn = gOtherApp ? MusicBarButton(@[@"forward"]) : nil;
    if (mbn) [mbn sendActionsForControlEvents:UIControlEventTouchUpInside]; else SkipTrack(YES);
    [self bump:-1];
}
- (void)swiped:(UISwipeGestureRecognizer *)g {
    if (!gSwipe) return;
    BOOL next = g.direction == UISwipeGestureRecognizerDirectionLeft;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    SkipTrack(next);
    [self bump:next ? -1 : 1];
}
// Slide-and-bounce so a skip feels like it did something, then pick up the new song.
- (void)bump:(CGFloat)dir {
    CAKeyframeAnimation *k = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.x"];
    k.values = @[@0, @(22 * dir), @(-6 * dir), @0]; k.keyTimes = @[@0, @0.25, @0.65, @1]; k.duration = 0.45;
    k.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    [self.layer addAnimation:k forKey:@"bump"];
    for (NSNumber *d in @[@0.2, @0.6, @1.2]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(d.doubleValue * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [self refresh]; });
}
- (void)togglePlay {
    UIControl *mbp = gOtherApp ? MusicBarButton(@[@"play", @"pause"]) : nil;
    if (mbp) { [mbp sendActionsForControlEvents:UIControlEventTouchUpInside]; gOtherApp = NO; }
    else SendMR(2);
    UIImageView *iv = _play.imageView;
    CAKeyframeAnimation *k = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
    k.values = @[@1, @0.6, @1.12, @1]; k.keyTimes = @[@0, @0.3, @0.7, @1]; k.duration = 0.35;
    [iv.layer addAnimation:k forKey:@"p"];
    for (NSNumber *d in @[@0.15, @0.5]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(d.doubleValue * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ [self refresh]; });
}
- (void)open {
    UITabBar *tb = gLastTabBar;
    {
        UIView *m = tb ? MPWeakGet(tb, kMini) : nil;
        NSString *mt = m ? MusicBarTitle(m) : nil;
        if ([self.title.text isEqualToString:@"Not Playing"] && (!mt.length || [mt isEqualToString:@"Not Playing"])) { [self bump:0]; return; }
    }
    UIView *mini = tb ? MPWeakGet(tb, kMini) : nil;
    if (!OpenPlayer(mini)) SetCollapsedFwd(NO);
}
@end

static const CGFloat kCD = 52;     // circle / pill height, like iOS 26
static const CGFloat kSide = 30;   // circles' distance from the screen edges
static const CGFloat kGap = 14;    // gap between circle and pill

static CGRect PillWantRect(UIView *mini, UIView *host);
static CGRect LockedPillRect(CGRect live, UIView *host, UIView *mini);
static void SetCollapsed(BOOL collapse, BOOL animated) {
    UITabBar *tb = gLastTabBar;
    UIView *root = tb.superview;
    UIView *mini = tb ? MPWeakGet(tb, kMini) : nil;
    if (collapse == gCollapsed) return;
    static CFTimeInterval lastToggle;
    static BOOL pending; static BOOL pendingWant;
    CFTimeInterval since = CACurrentMediaTime() - lastToggle;
    if (animated && since < 0.45) {
        // Too soon after the last change: apply it once the pause is over.
        pendingWant = collapse;
        if (!pending) {
            pending = YES;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((0.47 - since) * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                pending = NO;
                SetCollapsed(pendingWant, YES);
            });
        }
        return;
    }
    lastToggle = CACurrentMediaTime();
    if (collapse && (!gCollapse || !gRound || !tb.window || tb.hidden || !mini.window || !objc_getAssociatedObject(mini, kStyled))) return;
    UIView *host = CollapseHost(tb);
    UIView *tab = GlassCircle(@"tab", host), *search = GlassCircle(@"search", host);
    MPMiniPill *pill = nil;
    for (UIView *v in host.subviews) if ([v isKindOfClass:[MPMiniPill class]]) pill = (MPMiniPill *)v;
    if (!pill) { pill = [MPMiniPill new]; pill.hidden = YES; [host addSubview:pill]; }
    CGFloat W = root.bounds.size.width, rowY = 0;
    TabButtonRow(tb, &rowY, root);
    CGRect tr = UntransformedRect(tb, root);
    CGRect wide = CGRectMake(CGRectGetMinX(tr) + 14, rowY - 29, tr.size.width - 28, 58);   // the tab bar's pill
    CGRect left = CGRectMake(kSide, rowY - kCD / 2, kCD, kCD), right = CGRectMake(W - kSide - kCD, rowY - kCD / 2, kCD, kCD);
    CGRect rightStart = CGRectMake(CGRectGetMaxX(wide) - kCD - 6, rowY - kCD / 2, kCD, kCD);
    gCollapsedPill = CGRectMake(CGRectGetMaxX(left) + kGap, rowY - kCD / 2, CGRectGetMinX(right) - kGap - CGRectGetMaxX(left) - kGap, kCD);
    CGRect miniRect = [mini convertRect:mini.bounds toView:host];   // where Music's bar is drawn now
    UIImageView *ti = (UIImageView *)[tab viewWithTag:2], *si = (UIImageView *)[search viewWithTag:2];
    ti.image = SelectedTabImage(tb); ti.tintColor = tb.tintColor ?: UIColor.systemPinkColor;
    si.image = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:20 weight:UIImageSymbolWeightSemibold]];
    BOOL onSearch = IsSearchItem(tb, tb.selectedItem);
    si.tintColor = onSearch ? (tb.tintColor ?: UIColor.systemPinkColor) : GlassIcon();
    if (onSearch) ti.tintColor = GlassIcon();
    if (gCollapsed != collapse) gCollapseChangedAt = CACurrentMediaTime();
    gCollapsed = collapse;
    UIViewAnimationOptions o = UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState;
    // Liquid squish: stretch along the motion, then settle with a little wobble.
    void (^wobble)(UIView *, CGFloat, CGFloat, CGFloat) = ^(UIView *v, CGFloat sx, CGFloat sy, CFTimeInterval delay) {
        CAKeyframeAnimation *kx = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.x"];
        kx.values = @[@1, @(sx), @(1 + (1 - sx) * 0.6), @(1 - (1 - sx) * 0.2), @1];
        CAKeyframeAnimation *ky = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.y"];
        ky.values = @[@1, @(sy), @(1 + (1 - sy) * 0.6), @(1 - (1 - sy) * 0.2), @1];
        for (CAKeyframeAnimation *k in @[kx, ky]) {
            k.keyTimes = @[@0, @0.28, @0.55, @0.8, @1]; k.duration = 0.62;
            k.beginTime = CACurrentMediaTime() + delay;
            k.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
            k.additive = NO;
        }
        [v.layer addAnimation:kx forKey:@"wx"]; [v.layer addAnimation:ky forKey:@"wy"];
    };

    if (collapse) {
        RebuildCircleGlass(tab); RebuildCircleGlass(search);
        tab.hidden = search.hidden = pill.hidden = NO;
        pill.alpha = 1; si.alpha = 1;
        for (UIView *v in @[tab, search, ti, si]) [v.layer removeAllAnimations];
        tab.transform = search.transform = CGAffineTransformIdentity;
        LayoutCircle(tab, wide); tab.alpha = 1;
        LayoutCircle(search, rightStart); search.alpha = 0;   // 1.8.2: fades in as it rolls out (no tiny circle popping in)
        search.transform = CGAffineTransformMakeScale(0.25, 0.25);
        si.alpha = 0;
        ti.alpha = 0; ti.transform = CGAffineTransformMakeScale(0.4, 0.4);   // the tab icon appears once its circle has formed
        [pill refresh];
        if (pill.hidden || CGRectIsEmpty(pill.frame)) { pill.frame = miniRect; [pill layoutIfNeeded]; }
        // 1. The bar's glass takes over from Music's tab bar, and Music's mini bar hands over to our pill.
        [UIView animateWithDuration:0.12 delay:0 options:o animations:^{ tb.alpha = 0; } completion:nil];
        SetUnclipped(mini, root, YES);
        CGAffineTransform under = PillTransform(mini);
        if (mini) objc_setAssociatedObject(mini, kApplied, [NSValue valueWithCGAffineTransform:under], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        mini.transform = under;
        // 2. The bar squeezes into the left circle (overshoots a touch, settles).
        [UIView animateWithDuration:0.62 delay:0 usingSpringWithDamping:0.68 initialSpringVelocity:0.6 options:o animations:^{
            LayoutCircle(tab, left);
        } completion:nil];
        wobble(tab, 0.9, 1.12, 0.08);
        [UIView animateWithDuration:0.5 delay:0.12 usingSpringWithDamping:0.6 initialSpringVelocity:0.6 options:o animations:^{ ti.transform = CGAffineTransformIdentity; } completion:nil];
        [UIView animateWithDuration:0.24 delay:0.2 options:o | UIViewAnimationOptionCurveEaseOut animations:^{ ti.alpha = 1; } completion:nil];
        [UIView animateWithDuration:0.22 delay:0.06 options:o | UIViewAnimationOptionCurveEaseOut animations:^{ search.alpha = 1; } completion:nil];
        [UIView animateWithDuration:0.22 delay:0.24 options:o | UIViewAnimationOptionCurveEaseOut animations:^{ si.alpha = 1; } completion:nil];
        // 3. Search buds off the right end and rolls into its own circle.
        [UIView animateWithDuration:0.6 delay:0.02 usingSpringWithDamping:0.66 initialSpringVelocity:0.5 options:o animations:^{
            LayoutCircle(search, right);
            search.transform = CGAffineTransformIdentity;
        } completion:nil];
        // 4. The pill drops into the row and narrows.
        [UIView animateWithDuration:0.64 delay:0.02 usingSpringWithDamping:0.72 initialSpringVelocity:0.4 options:o animations:^{
            pill.compact = YES;
            pill.frame = gCollapsedPill; [pill layoutIfNeeded];
        } completion:nil];
        wobble(pill, 1.05, 0.9, 0.06);

    } else {
        CGRect miniHome = miniRect;
        // 1.21.4: a real cross-fade: Music's bar comes in exactly while our stretched glass goes out (the glass was
        // switched off in one frame, so the bar blinked from ours to Music's)
        [UIView animateWithDuration:0.2 delay:0.2 options:o | UIViewAnimationOptionCurveEaseInOut animations:^{ tb.alpha = 1; } completion:nil];
        [ti.layer removeAllAnimations]; [si.layer removeAllAnimations];
        [UIView animateWithDuration:0.08 delay:0 options:o animations:^{ ti.alpha = 0; si.alpha = 0; } completion:nil];
        for (UIView *v in @[tab, search]) [v.layer removeAllAnimations];
        [UIView animateWithDuration:0.56 delay:0 usingSpringWithDamping:0.74 initialSpringVelocity:0.4 options:o animations:^{
            LayoutCircle(tab, wide);
        } completion:nil];
        wobble(tab, 1.06, 0.9, 0.0);
        [UIView animateWithDuration:0.2 delay:0.22 options:o | UIViewAnimationOptionCurveEaseInOut animations:^{ tab.alpha = 0; } completion:^(BOOL f) {
            if (!gCollapsed) { tab.hidden = YES; tab.alpha = 1; }
        }];
        [UIView animateWithDuration:0.32 delay:0 usingSpringWithDamping:0.95 initialSpringVelocity:0.2 options:o animations:^{
            LayoutCircle(search, rightStart);
            search.transform = CGAffineTransformMakeScale(0.25, 0.25);
        } completion:nil];
        [UIView animateWithDuration:0.2 delay:0.08 options:o animations:^{ search.alpha = 0; } completion:nil];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.34 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (!gCollapsed) { search.hidden = YES; search.transform = CGAffineTransformIdentity; }
        });
        // Our pill rises back up to Music's bar and hands over.
        // 1.17: Music's mini bar can be gone by now (scrolling while it's being rebuilt): skip it then
        if (mini) {
            CGAffineTransform home = PillTransform(mini);
            objc_setAssociatedObject(mini, kApplied, [NSValue valueWithCGAffineTransform:home], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            mini.transform = home;
            SetUnclipped(mini, root, NO);
            miniHome = [mini convertRect:mini.bounds toView:host];
            miniHome = LockedPillRect(PillWantRect(mini, host), host, mini);
        }
        [UIView animateWithDuration:0.56 delay:0 usingSpringWithDamping:0.76 initialSpringVelocity:0.3 options:o animations:^{
            pill.compact = NO;
            pill.frame = miniHome; [pill layoutIfNeeded];
        } completion:nil];
    }
    gCollapseDebug = [NSString stringWithFormat:@"%@ row=%.0f closed=%@", collapse ? @"collapsed" : @"expanded", rowY, gDismissDebug];
}
static void SetCollapsedFwd(BOOL c) { SetCollapsed(c, YES); }

static const void *kMiniMask = &kMiniMask;
static void HideMini(UIView *m, BOOL hide);
static void HideOne(UIView *m, BOOL hide);
static void HideMini(UIView *m, BOOL hide) {
    if (!m) return;
    HideOne(m, hide);
}
static void HideOne(UIView *m, BOOL hide) {
    if (hide && !objc_getAssociatedObject(m, kMiniMask)) {
        m.layer.mask = [CALayer layer];   // draws nothing, still gets touches
        objc_setAssociatedObject(m, kMiniMask, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    } else if (!hide && objc_getAssociatedObject(m, kMiniMask)) {
        m.layer.mask = nil;
        objc_setAssociatedObject(m, kMiniMask, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
}
static NSHashTable *gUnclipped;
static __weak UIView *gUnderMini;   // Music's bar while it's moved under the collapsed pill
static NSHashTable *gMiniChain;      // the views holding Music's bar (its old spot keeps them alive)
static __weak UIView *gMiniRoot;
static void SetUnclipped(UIView *mini, UIView *root, BOOL on) {
    if (!gUnclipped) gUnclipped = [NSHashTable weakObjectsHashTable];
    if (!gMiniChain) gMiniChain = [NSHashTable weakObjectsHashTable];
    [gMiniChain removeAllObjects];
    if (on) {
        for (UIView *p = mini.superview; p && p != root; p = p.superview) { if (p.clipsToBounds) { p.clipsToBounds = NO; [gUnclipped addObject:p]; } [gMiniChain addObject:p]; }
        gUnderMini = mini; gMiniRoot = root;
    } else {
        for (UIView *p in [gUnclipped allObjects]) p.clipsToBounds = YES;
        [gUnclipped removeAllObjects];
        gUnderMini = nil;
    }
}

static CGFloat ScreenCorner(void) {
    static CGFloat r = -1;
    if (r < 0) { r = 44; @try { NSNumber *n = [UIScreen.mainScreen valueForKey:@"_displayCornerRadius"]; if ([n isKindOfClass:[NSNumber class]] && n.doubleValue > 1) r = n.doubleValue; } @catch (__unused id e) {} }
    return r;
}
static UIColor *MainColorOf(UIImage *img);
static UIColor *PillMorphTint(UIImage *art) {
    UIColor *c = art ? MainColorOf(art) : nil;
    CGFloat h = 0, sa = 0, b = 0, al = 1;
    if (c && [c getHue:&h saturation:&sa brightness:&b alpha:&al]) return [UIColor colorWithHue:h saturation:MIN(sa, 0.75) brightness:MAX(0.14, MIN(b * 0.45, 0.32)) alpha:1];
    return [UIColor colorWithWhite:0.1 alpha:1];
}
static void PillOpenMorph(UIView *pillView, UIView *snap, UIWindow *win) {
    MPMiniPill *pill = (MPMiniPill *)pillView;
    CGRect from = [pill convertRect:pill.bounds toView:win];
    CGFloat W = win.bounds.size.width, H = win.bounds.size.height;
    CGRect to = win.bounds;
    UIView *wrap = [[UIView alloc] initWithFrame:from];
    wrap.userInteractionEnabled = NO; wrap.clipsToBounds = YES;
    wrap.layer.cornerRadius = from.size.height / 2; wrap.layer.cornerCurve = kCACornerCurveContinuous;
    UIColor *tintC = PillMorphTint(pill.art.image);
    wrap.backgroundColor = [tintC colorWithAlphaComponent:0];
    // the pill's look, pinned to the top-left so it doesn't stretch; it fades and drifts up as the glass grows
    snap.frame = (CGRect){CGPointZero, from.size};
    snap.autoresizingMask = UIViewAutoresizingNone;
    [wrap addSubview:snap];
    [win addSubview:wrap];
    // the cover flies on its own, above everything
    UIImageView *art = nil;
    if (pill.art.image && pill.art.window) {
        art = [[UIImageView alloc] initWithImage:pill.art.image];
        art.contentMode = UIViewContentModeScaleAspectFill; art.clipsToBounds = YES;
        art.frame = [pill.art convertRect:pill.art.bounds toView:win];
        art.layer.cornerRadius = pill.art.layer.cornerRadius > 0 ? pill.art.layer.cornerRadius : art.bounds.size.width / 2;
        art.layer.cornerCurve = kCACornerCurveContinuous;
        [win addSubview:art];
        pill.art.alpha = 0;
    }
    CGFloat side = MIN(W - 60, H * 0.42), top = win.safeAreaInsets.top + MAX(48, H * 0.075);
    CGRect artTo = CGRectMake((W - side) / 2, top, side, side);
    UISpringTimingParameters *sp = [[UISpringTimingParameters alloc] initWithDampingRatio:0.86 initialVelocity:CGVectorMake(0, 0.4)];
    UIViewPropertyAnimator *grow = [[UIViewPropertyAnimator alloc] initWithDuration:0.52 timingParameters:sp];
    [grow addAnimations:^{
        wrap.frame = to;
        wrap.layer.cornerRadius = ScreenCorner();
        wrap.backgroundColor = tintC;
        snap.transform = CGAffineTransformMakeTranslation(0, -18);
        art.frame = artTo; art.layer.cornerRadius = 14;
    }];
    [grow startAnimation];
    [UIView animateWithDuration:0.16 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{ snap.alpha = 0; } completion:nil];
    // hand over to the real player once it's up underneath
    [UIView animateWithDuration:0.2 delay:0.3 options:UIViewAnimationOptionCurveEaseInOut animations:^{ wrap.alpha = 0; art.alpha = 0; } completion:^(__unused BOOL d) {
        [wrap removeFromSuperview]; [art removeFromSuperview]; pill.art.alpha = 1;
    }];
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleSoft] impactOccurred];
}

// 1.4.4: the pill's spot is LOCKED. Once Music's bar has sat still at the pill size for a moment, that spot
// (size, and distance from the bottom of the screen) is remembered, and our pill stays exactly there from
// then on, whatever Music does to its own bar afterwards. Separate spots for Library (smaller pill) and
// for screen widths; nothing else moves it.
static NSMutableDictionary<NSString *, NSValue *> *gPillLocks;
// 1.4.6: where the pill belongs, worked out from Music's bar's LAYOUT and our own size (not from whatever
// transform Music has on its bar right now): just after the player closes Music's bar is briefly unshrunk,
// and copying that made our pill jump up for a moment.
static CGRect PillWantRect(UIView *mini, UIView *host) {
    UIView *root = host.superview ?: host;
    CGRect u = UntransformedRect(mini, root);
    if (CGRectIsNull(u) || u.size.width < 1) return [mini convertRect:mini.bounds toView:host];
    u = [root convertRect:u toView:host];
    CGAffineTransform t = PillTransform(mini);
    CGFloat w = u.size.width * t.a, h = u.size.height * t.d;
    return CGRectMake(CGRectGetMidX(u) + t.tx - w / 2, CGRectGetMidY(u) + t.ty - h / 2, w, h);
}
static CGRect LockedPillRect(CGRect live, UIView *host, UIView *mini) {
    CGFloat HW = host.bounds.size.width, HH = host.bounds.size.height;
    if (HW < 100 || HH < 100) return live;
    if (!gPillLocks) gPillLocks = [NSMutableDictionary dictionary];
    NSString *key = [NSString stringWithFormat:@"%.0fx%.0f-%d-d%.0f-w%.0f", HW, HH, (int)OnLibraryTab(), gPillDrop, gPillWidth];
    NSValue *v = gPillLocks[key];
    if (v) {
        CGRect L = v.CGRectValue;   // x = left, y = gap to the bottom, w, h
        return CGRectMake(L.origin.x, HH - L.origin.y - L.size.height, L.size.width, L.size.height);
    }
    // not locked yet: lock once it has been the same for half a second, settled at our size
    static CGRect cand; static CFTimeInterval candAt; static NSString *candKey;
    BOOL settled = UIApplication.sharedApplication.applicationState == UIApplicationStateActive && !gPillAway &&
                   CACurrentMediaTime() >= gPillSnapUntil &&
                   live.size.width > 120 && live.size.width <= HW && live.size.height > 30 && live.size.height < 100 &&
                   CGRectGetMaxY(live) <= HH && CGRectGetMaxY(live) > HH * 0.6;
    if (!settled) { candAt = 0; return live; }
    CGRect rl = CGRectMake(round(live.origin.x * 2) / 2, round(live.origin.y * 2) / 2, round(live.size.width * 2) / 2, round(live.size.height * 2) / 2);
    if (candAt == 0 || ![candKey isEqualToString:key] || !CGRectEqualToRect(cand, rl)) { cand = rl; candAt = CACurrentMediaTime(); candKey = key; return live; }
    if (CACurrentMediaTime() - candAt < 0.5) return live;
    gPillLocks[key] = [NSValue valueWithCGRect:CGRectMake(rl.origin.x, HH - CGRectGetMaxY(rl), rl.size.width, rl.size.height)];
    return rl;
}

// 1.6.4: the pill's glass. Clear = the very same glass as the tab bar: the tab bar's own backdrop (its blur,
// refraction and color filters, whoever draws them) is copied onto the pill, live. Tinted = the pill's usual
// look. In between, the tab bar glass gets a little tint on top.
static const void *kGlassFx = &kGlassFx, *kClearSrc = &kClearSrc;
static __weak CALayer *gTabBackdrop;
// the tab bar's backdrop layer: the widest one sitting on the tab bar
static CALayer *TabBackdrop(void) {
    UITabBar *tb = gLastTabBar;
    if (!tb.window) return gTabBackdrop;
    CALayer *cur = gTabBackdrop;
    if (cur && cur.superlayer) return cur;
    CGRect T = [tb convertRect:tb.bounds toView:nil];
    UIView *root = tb.superview ?: tb;
    CALayer *best = nil; CGFloat bestW = 0;
    NSMutableArray *q = [NSMutableArray arrayWithObject:root.layer]; int n = 0;
    Class BD = NSClassFromString(@"CABackdropLayer");
    while (q.count && n++ < 4000) {
        CALayer *l = q.lastObject; [q removeLastObject];
        if (BD && [l isKindOfClass:BD] && !l.hidden && l.opacity > 0.05 && ![l.name hasPrefix:@"mp."]) {
            CGRect r = [l convertRect:l.bounds toLayer:nil];
            CGRect ix = CGRectIntersection(r, T);
            if (!CGRectIsNull(ix) && ix.size.height > T.size.height * 0.4 && r.size.width > T.size.width * 0.5 && r.size.height < T.size.height * 2.5 && r.size.width > bestW) { best = l; bestW = r.size.width; }
        }
        [q addObjectsFromArray:l.sublayers ?: @[]];
    }
    gTabBackdrop = best;
    return best;
}
static void GlassCleanupOld(UIVisualEffectView *g) {
    // effects from 1.6.1 - 1.6.3
    for (CALayer *l in [g.contentView.layer.sublayers copy]) if ([l.name hasPrefix:@"mp.lens"] || [l.name hasPrefix:@"mp.glare"] || [l.name hasPrefix:@"mp.in"]) [l removeFromSuperlayer];
    for (CALayer *l in [g.layer.sublayers copy]) if ([l.name isEqualToString:@"mp.rim"]) [l removeFromSuperlayer];
}
static void GlassLook(UIVisualEffectView *g, CGFloat t, BOOL light) {
    if (![g isKindOfClass:[UIVisualEffectView class]]) return;
    t = MAX(0, MIN(1, t));
    GlassCleanupOld(g);
    BOOL normal = t >= 0.9 && !MPLGClass();   // 1.6.7: with LiquidAss, tinted = the same glass, blurred
    CALayer *mine = nil;
    for (CALayer *l in g.layer.sublayers) if ([l.name isEqualToString:@"mp.clear"]) mine = l;
    UIView *frost = [g.contentView viewWithTag:0x4D50574C];
    UIView *tv = [g.contentView viewWithTag:0x4D50544E];
    if (normal) {
        // the usual pill
        [mine removeFromSuperlayer];
        for (UIView *v in [g.contentView.subviews copy]) if ([v isKindOfClass:[MPLiquidGlassView class]] || MPIsLGGlass(v)) [v removeFromSuperview];
        for (UIView *v in [gLGKeepHidden allObjects]) LGSetHidden(v, NO);
        [gLGKeepHidden removeAllObjects];
        g.layer.borderWidth = 0.75;
        UIVisualEffect *fx = objc_getAssociatedObject(g, kGlassFx); if (fx && !g.effect) g.effect = fx;
        objc_setAssociatedObject(g, kGlassFx, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        frost.hidden = NO; frost.alpha = 1;
        [tv removeFromSuperview];
        return;
    }
    // our own glass from here on: LiquidAss compatibility mustn't hide it, and their glass on the pill steps aside
    if (gLGOurs) [gLGOurs removeObject:g];
    LGOursHidden(g, NO);
    // 1.6.6: LiquidAss's own glass (the tab bar) is never touched any more; 1.6.5 hid it by mistake
    for (UIView *v in [gLGKeepHidden allObjects]) LGSetHidden(v, NO);
    [gLGKeepHidden removeAllObjects];
    if (g.effect) { objc_setAssociatedObject(g, kGlassFx, g.effect, OBJC_ASSOCIATION_RETAIN_NONATOMIC); g.effect = nil; }
    frost.hidden = YES;
    CGFloat rad = g.layer.cornerRadius > 0 ? g.layer.cornerRadius : g.bounds.size.height / 2;
    // 1.6.6: LiquidAss installed: the very glass the tab bar uses, drawn by the system (smooth while scrolling)
    UIView *lgv = nil;
    for (UIView *v in g.contentView.subviews) if (MPIsLGGlass(v)) lgv = v;
    if (!lgv) { lgv = MPLGMake(g.contentView.bounds); if (lgv) [g.contentView insertSubview:lgv atIndex:0]; }
    if (lgv) {
        for (UIView *v in [g.contentView.subviews copy]) if ([v isKindOfClass:[MPLiquidGlassView class]]) [v removeFromSuperview];
        for (CALayer *l in [g.layer.sublayers copy]) if ([l.name isEqualToString:@"mp.clear"]) [l removeFromSuperlayer];
        MPLGFit(lgv, g.contentView.bounds, rad);
        MPLGStyle(lgv, t, light);
        [tv removeFromSuperview];
        if (g.layer.shadowOpacity > 0) g.layer.shadowOpacity = 0;
        g.layer.borderWidth = 0;   // LiquidAss draws its own edge
        return;
    }
    // 1.6.5: real liquid glass (refraction, color split at the edges, glare), rendered with Metal
    MPLiquidGlassView *lg = nil;
    for (UIView *v in g.contentView.subviews) if ([v isKindOfClass:[MPLiquidGlassView class]]) lg = (MPLiquidGlassView *)v;
    if (!lg) {
        lg = [[MPLiquidGlassView alloc] initWithFrame:g.contentView.bounds];
        if (lg) { lg.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight; [g.contentView insertSubview:lg atIndex:0]; }
    }
    if (lg) {
        lg.frame = g.contentView.bounds;
        lg.layer.cornerRadius = rad;
        CGFloat a = 0.1 + 0.7 * (t / 0.9);
        lg.glassTint = light ? [UIColor colorWithRed:0.9 green:0.95 blue:1 alpha:a] : [UIColor colorWithRed:0 green:0.05 blue:0.1 alpha:a];
        for (CALayer *l in [g.layer.sublayers copy]) if ([l.name isEqualToString:@"mp.clear"]) [l removeFromSuperlayer];
        [tv removeFromSuperview];
        g.layer.borderWidth = 0;
        return;
    }
    CALayer *src = TabBackdrop();
    Class BD = NSClassFromString(@"CABackdropLayer");
    if (!mine && BD) { mine = [BD layer]; mine.name = @"mp.clear"; [g.layer insertSublayer:mine atIndex:0]; }
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    mine.frame = g.bounds;
    mine.cornerRadius = g.layer.cornerRadius; mine.masksToBounds = YES;
    if (src && MPWeakGet(g, kClearSrc) != src) {
        NSMutableArray *fs = [NSMutableArray array];
        for (id f in src.filters ?: @[]) [fs addObject:[f copy]];
        mine.filters = fs;
        for (NSString *k in @[@"scale", @"zoom", @"marginWidth", @"allowsInPlaceFiltering"]) { @try { id v = [src valueForKey:k]; if (v) [mine setValue:v forKey:k]; } @catch (__unused id e) {} }
        mine.backgroundColor = src.backgroundColor;
        MPWeakSet(g, kClearSrc, src);
    } else if (!src && !mine.filters.count) {
        // no tab bar to copy (Settings preview): a light, clear glass
        Class F = NSClassFromString(@"CAFilter");
        id blur = ((id (*)(id, SEL, NSString *))objc_msgSend)(F, NSSelectorFromString(@"filterWithType:"), @"gaussianBlur");
        [blur setValue:@4 forKey:@"inputRadius"];
        id sat = ((id (*)(id, SEL, NSString *))objc_msgSend)(F, NSSelectorFromString(@"filterWithType:"), @"colorSaturate");
        [sat setValue:@1.4 forKey:@"inputAmount"];
        if (blur && sat) mine.filters = @[blur, sat];
    }
    [CATransaction commit];
    // tint, rising toward the tinted end
    CGFloat k = t / 0.9;
    if (k > 0.02) {
        if (!tv) {
            tv = [[UIView alloc] initWithFrame:g.contentView.bounds]; tv.tag = 0x4D50544E; tv.userInteractionEnabled = NO;
            tv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            [g.contentView insertSubview:tv atIndex:0];
        }
        tv.backgroundColor = light ? [UIColor colorWithWhite:1 alpha:0.6 * k] : [UIColor colorWithWhite:0.05 alpha:0.6 * k];
    } else [tv removeFromSuperview];
    // the thin light edge the tab bar has
    g.layer.borderWidth = 0.75;
    g.layer.borderColor = light ? [UIColor colorWithWhite:1 alpha:0.75].CGColor : [UIColor colorWithWhite:1 alpha:0.22].CGColor;
}
static void PillGlassLevel(UIVisualEffectView *g) {
    if (![g isKindOfClass:[UIVisualEffectView class]]) return;
    GlassLook(g, gPillGlass, g.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark);
}
// 1.6.7: every glass button (back, X, edit, top bar buttons, search field ...) gets the pill's glass
static NSHashTable *gMPGlassAll;
static const void *kMPGlassBg = &kMPGlassBg;
static void MPGlassAny(UIView *g) {
    if (!g) return;
    if (!gMPGlassAll) gMPGlassAll = [NSHashTable weakObjectsHashTable];
    if ([g isKindOfClass:[UIVisualEffectView class]]) {
        if (MPLGClass()) { [gMPGlassAll addObject:g]; PillGlassLevel((UIVisualEffectView *)g); }
        else if ([gMPGlassAll containsObject:g]) PillGlassLevel((UIVisualEffectView *)g);   // back to its own look
        return;
    }
    if (!MPLGClass()) {
        // NanoGlass switched off: the button's own glass comes back
        for (UIView *v in [g.subviews copy]) if (MPIsLGGlass(v)) [v removeFromSuperview];
        UIColor *bg = objc_getAssociatedObject(g, kMPGlassBg); if (bg) g.backgroundColor = bg;
        objc_setAssociatedObject(g, @selector(traitCollection), nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (bg) { g.layer.borderWidth = 0.75; g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor; }
        return;
    }
    if (!gMPGlassAll) gMPGlassAll = [NSHashTable weakObjectsHashTable];
    [gMPGlassAll addObject:g];
    UIView *lgv = nil;
    for (UIView *v in g.subviews) if (MPIsLGGlass(v)) { lgv = v; break; }
    if (!lgv) {
        lgv = MPLGMake(g.bounds); if (!lgv) return;
        lgv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [g insertSubview:lgv atIndex:0];
    } else if (g.subviews.firstObject != lgv) [g sendSubviewToBack:lgv];
    if (g.backgroundColor && ![g.backgroundColor isEqual:UIColor.clearColor]) { objc_setAssociatedObject(g, kMPGlassBg, g.backgroundColor, OBJC_ASSOCIATION_RETAIN_NONATOMIC); g.backgroundColor = UIColor.clearColor; }
    if (g.layer.borderWidth != 0) g.layer.borderWidth = 0;
    if (g.layer.shadowOpacity != 0) g.layer.shadowOpacity = 0;
    if (!g.clipsToBounds) g.clipsToBounds = YES;
    CGFloat r = g.layer.cornerRadius > 0 ? g.layer.cornerRadius : MIN(g.bounds.size.width, g.bounds.size.height) / 2;
    MPLGFit(lgv, g.bounds, r);
    MPLGStyle(lgv, gPillGlass, g.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark);
}
static void MPGlassRefreshAll(void) { for (UIView *g in [gMPGlassAll allObjects]) if (g.window) { MPGlassAny(g); [g.superview setNeedsLayout]; } }

// Our pill stands in for Music's bar in both states. Expanded, it sits exactly
// where Music's (hidden) bar is; while the full player is up, Music's bar is back.
static __weak UIView *gHiddenMini;
static CFTimeInterval gFastRefreshUntil;
static void SyncPill(void) {
    UITabBar *tb = gLastTabBar;
    UIView *root = tb.superview;
    UIView *mini = tb ? MPWeakGet(tb, kMini) : nil;
    if (!root || !tb.window) return;
    UIView *host = [root viewWithTag:COLLAPSE_TAG];
    MPMiniPill *pill = nil;
    for (UIView *v in host.subviews) if ([v isKindOfClass:[MPMiniPill class]]) pill = (MPMiniPill *)v;
    UIViewController *rv = tb.window.rootViewController;
    BOOL playerUp = PresentedPlayer(rv) != nil && !PresentedPlayer(rv).isBeingDismissed;
    BOOL on = gCollapse && gRound && mini.window && objc_getAssociatedObject(mini, kStyled) && !playerUp && !mini.hidden;
    if (!on && playerUp && pill && !pill.hidden && gCollapse && gRound) {
        // Full player opening: Music's bar stays hidden (no old-bar flash);
        // our pill fades away as a snapshot (fading the blur itself breaks it).
        if (gCollapsed) SetCollapsed(NO, NO);
        // 1.4.2: the pill becomes the player. Its glass stretches up to the full screen with the screen's
        // own corner shape, tinted with the album's color, while the cover flies from the pill to where the
        // big cover sits and the pill's text melts away. Then it hands over to the real player.
        UIWindow *win = tb.window;
        UIView *snap = pill.window ? [pill snapshotViewAfterScreenUpdates:NO] : nil;
        if (snap && win) PillOpenMorph(pill, snap, win);
        pill.hidden = YES;
        return;
    }
    if (!on && playerUp) { pill.hidden = YES; return; }
    // 1.18: while you scroll, Music takes its bar off screen for a moment and rebuilds it (more often around
    // collapsing / expanding): don't drop our pill for that blink, only if it's really gone for a bit
    static CFTimeInterval offSince;
    if (!on && pill && !pill.hidden && gCollapse && gRound && tb.window) {
        CFTimeInterval now = CACurrentMediaTime();
        if (offSince == 0) offSince = now;
        if (now - offSince < 0.6) { dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.65 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ SyncPill(); }); return; }
    }
    if (on) offSince = 0;
    if (!on) {
        offSince = 0;
        if (gCollapsed && playerUp) SetCollapsed(NO, NO);
        pill.hidden = YES;
        UIView *hm = gHiddenMini; gHiddenMini = nil;
        HideMini(hm, NO);
        if (hm && hm.alpha < 0.01) hm.alpha = 1;
        return;
    }
    if (!host) host = CollapseHost(tb);
    if (!pill) {
        pill = [MPMiniPill new];
        [host addSubview:pill];
        [pill refresh];
    }
    if (pill.hidden) {
        pill.hidden = NO; pill.alpha = 1;
        [pill performSelector:@selector(rebuildGlass)];
        [pill refresh]; gFastRefreshUntil = CACurrentMediaTime() + 3;
    }
    gHiddenMini = mini;
    gPillObj = pill;
    if (mini.alpha < 0.01) mini.alpha = 1;
    // Hidden cooldown: for 3 seconds after the player opens or closes, the pill ignores taps.
    BOOL cool = CACurrentMediaTime() < gPlayerCooldownUntil;
    if (mini.userInteractionEnabled == cool) mini.userInteractionEnabled = !cool;
    HideMini(mini, YES);
    BOOL pillAnimating = NO;
    for (NSString *k in pill.layer.animationKeys) if (![k hasPrefix:@"mp."]) pillAnimating = YES;
    if (!gCollapsed && !pillAnimating && !gLSActive && !gPillAway && CACurrentMediaTime() >= gLSSettle) {
        CGRect r = LockedPillRect(PillWantRect(mini, host), host, mini);
        static CGRect lastWant;
        if (!CGRectEqualToRect(pill.frame, r)) {
            pill.compact = NO;
            CGFloat jump = fabs(CGRectGetWidth(pill.frame) - r.size.width) + fabs(CGRectGetMidY(pill.frame) - CGRectGetMidY(r));
            // a real change of spot (Library's smaller pill): glide there once; small differences just snap
            if (jump > 3 && !CGRectEqualToRect(lastWant, r) && pill.window && CACurrentMediaTime() >= gPillSnapUntil) {
                [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.86 initialSpringVelocity:0 options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{ pill.frame = r; [pill layoutIfNeeded]; } completion:nil];
            } else if (!pill.layer.animationKeys.count || jump <= 3) {
                [UIView performWithoutAnimation:^{ pill.frame = r; [pill setNeedsLayout]; }];
            }
        }
        lastWant = r;
    }
    static CFTimeInterval lastRefresh;
    CGFloat every = CACurrentMediaTime() < gFastRefreshUntil ? 0.3 : 1.0;
    if (CACurrentMediaTime() - lastRefresh > every) { lastRefresh = CACurrentMediaTime(); [pill refresh]; }
}

// The player (as a snapshot) shrinks straight into the pill.
static void PlayerClosedOurWay(UIWindow *win, UIView *snap, CGRect from) {
    gPlayerCooldownUntil = CACurrentMediaTime() + 0.25;   // was 3s; just enough to ignore a double tap
    SyncPill();   // the pill is back right away underneath
    UITabBar *tb = gLastTabBar;
    UIView *host = [tb.superview viewWithTag:COLLAPSE_TAG];
    MPMiniPill *pill = nil;
    for (UIView *v in host.subviews) if ([v isKindOfClass:[MPMiniPill class]]) pill = (MPMiniPill *)v;
    CGRect lockedTo = CGRectNull;
    {   // straight onto its locked spot, whatever Music's bar is doing this instant
        UIView *mn = MPWeakGet(tb, kMini);
        if (pill && mn && host && !gCollapsed) {
            CGRect r = LockedPillRect(PillWantRect(mn, host), host, mn);
            lockedTo = [host convertRect:r toView:win];
            if (pill.hidden) { pill.hidden = NO; [pill performSelector:@selector(rebuildGlass)]; [pill refresh]; }
            for (NSString *k in pill.layer.animationKeys) if ([k hasPrefix:@"mp."]) [pill.layer removeAnimationForKey:k];
            [pill.layer removeAnimationForKey:@"position"]; [pill.layer removeAnimationForKey:@"bounds"];
            [UIView performWithoutAnimation:^{ pill.frame = r; [pill layoutIfNeeded]; }];
        }
    }
    if (!snap) return;
    // Where it lands: our pill, else Music's bar, else just above the tab bar.
    // Only a spot in the bottom part of the screen counts (stale frames sent it up).
    CGFloat WH = win.bounds.size.height, WW = win.bounds.size.width;
    BOOL (^ok)(CGRect) = ^BOOL(CGRect r) { return r.size.height > 20 && r.size.width > 100 && CGRectGetMidY(r) > WH * 0.6 && CGRectGetMidY(r) < WH; };
    UIView *target = nil;
    CGRect to = CGRectZero;
    UIView *mini = MPWeakGet(tb, kMini);
    if (pill && pill.window && !CGRectIsNull(lockedTo) && ok(lockedTo)) { target = pill; to = lockedTo; }
    else if (pill && !pill.hidden && pill.alpha > 0.05 && pill.window && ok([pill convertRect:pill.bounds toView:win])) { target = pill; to = [pill convertRect:pill.bounds toView:win]; }
    else if (mini.window && ok([mini convertRect:mini.bounds toView:win])) { target = mini; to = [mini convertRect:mini.bounds toView:win]; }
    else {
        CGRect tr = tb.window ? [tb convertRect:tb.bounds toView:win] : CGRectMake(0, WH - 100, WW, 100);
        to = CGRectMake(16, CGRectGetMinY(tr) - 64, WW - 32, 56);
    }
    // 1.4.6: the player shrinks evenly toward the pill (no squashed box with the cover in it). The window
    // around it narrows straight onto the pill on one spring; the player's picture fades out early, the pill's
    // picture fades in, then the real pill takes over in the same spot.
    UIView *wrap = [[UIView alloc] initWithFrame:from];
    wrap.userInteractionEnabled = NO;
    wrap.clipsToBounds = YES;
    wrap.layer.cornerRadius = ScreenCorner();
    wrap.layer.cornerCurve = kCACornerCurveContinuous;
    wrap.backgroundColor = PillMorphTint(pill.art.image);
    snap.autoresizingMask = UIViewAutoresizingNone;
    snap.layer.anchorPoint = CGPointMake(0.5, 0);
    snap.frame = wrap.bounds;
    [wrap addSubview:snap];
    BOOL wantPic = target == pill;
    if (wantPic) {
        // the pill's picture is taken a frame later, once it has drawn (it was hidden while the player was up)
        dispatch_async(dispatch_get_main_queue(), ^{
            UIView *pp = pill.window ? [pill snapshotViewAfterScreenUpdates:NO] : nil;
            pill.alpha = 0;
            if (!pp || !wrap.superview) return;
            pp.alpha = 0; pp.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            pp.frame = wrap.bounds; [wrap addSubview:pp];
            [UIView animateWithDuration:0.24 delay:0.08 options:UIViewAnimationOptionCurveEaseOut animations:^{ pp.alpha = 1; } completion:nil];
        });
    }
    [win addSubview:wrap];
    CGFloat s = to.size.width / MAX(1, from.size.width);
    CGFloat dist = MAX(1, CGRectGetMidY(to) - CGRectGetMidY(from));
    CGFloat v0 = MAX(0, MIN(4, gCloseVelocity / dist));
    gCloseVelocity = 0;
    UISpringTimingParameters *sp = [[UISpringTimingParameters alloc] initWithDampingRatio:0.92 initialVelocity:CGVectorMake(v0, v0)];
    UIViewPropertyAnimator *fold = [[UIViewPropertyAnimator alloc] initWithDuration:0.48 timingParameters:sp];
    [fold addAnimations:^{
        wrap.frame = to;
        wrap.layer.cornerRadius = to.size.height / 2;
        snap.transform = CGAffineTransformMakeScale(s, s);
        snap.center = CGPointMake(to.size.width / 2, -to.size.height * 0.2);
    }];
    __weak UIView *wt = target; __weak MPMiniPill *wp = pill;
    [fold addCompletion:^(__unused UIViewAnimatingPosition p) {
        MPMiniPill *pp = wp; UIView *t = wt;
        if (pp && pp.alpha < 0.01) pp.alpha = 1;
        [UIView animateWithDuration:0.12 animations:^{ wrap.alpha = 0; } completion:^(__unused BOOL f) { [wrap removeFromSuperview]; }];
        if (t) [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleSoft] impactOccurred];
    }];
    [fold startAnimation];
    [UIView animateWithDuration:0.18 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{ snap.alpha = 0; } completion:nil];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ MPMiniPill *p = wp; if (p && p.alpha < 0.01) p.alpha = 1; if (wrap.superview) [wrap removeFromSuperview]; });
}

#pragma mark - drag to close

@interface MPPlayerDrag : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end
static const void *kDragAdded = &kDragAdded;
static UIScrollView *ScrollUnder(UIView *v) {
    for (UIView *p = v; p; p = p.superview) if ([p isKindOfClass:[UIScrollView class]] && ![p isKindOfClass:[UITextView class]]) return (UIScrollView *)p;
    return nil;
}
@implementation MPPlayerDrag
+ (instancetype)shared { static MPPlayerDrag *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPPlayerDrag new]; }); return t; }
- (BOOL)gestureRecognizerShouldBegin:(UIPanGestureRecognizer *)g {
    CGPoint v = [g velocityInView:g.view];
    if (v.y <= 0 || fabs(v.x) > v.y) return NO;          // downward drags only
    UIView *hit = [g.view hitTest:[g locationInView:g.view] withEvent:nil];
    if ([hit isKindOfClass:[UISlider class]] || [NSStringFromClass([hit class]) containsString:@"Slider"]) return NO;
    UIScrollView *s = ScrollUnder(hit);
    if (s && s != (id)g.view && s.contentSize.height > s.bounds.size.height + 1 &&
        s.contentOffset.y > -s.adjustedContentInset.top + 1) return NO;   // a list that's scrolled: let it scroll
    return YES;
}
- (void)pan:(UIPanGestureRecognizer *)g {
    UIView *v = g.view;
    UIViewController *vc = (UIViewController *)MPWeakGet(v, kDragAdded);
    CGFloat ty = MAX(0, [g translationInView:v.superview].y);
    CGFloat H = MAX(1, v.bounds.size.height);
    CGFloat p = MIN(1, ty / H);
    if (g.state == UIGestureRecognizerStateBegan) {
        gDragging = YES;
        v.layer.cornerCurve = kCACornerCurveContinuous;
        v.layer.masksToBounds = YES;
    }
    if (g.state == UIGestureRecognizerStateBegan || g.state == UIGestureRecognizerStateChanged) {
        // Follows the finger 1:1, shrinking and rounding as it goes.
        CGFloat s = 1 - 0.12 * p;
        v.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, ty), s, s);
        v.layer.cornerRadius = 12 + 40 * MIN(1, p * 3);
        return;
    }
    gDragging = NO;
    CGFloat vy = [g velocityInView:v.superview].y;
    BOOL close = g.state == UIGestureRecognizerStateEnded && (ty > H * 0.22 || vy > 900) && vy > -200;
    if (close && vc) {
        gCloseVelocity = MAX(0, vy);
        gOurClose = YES;
        [vc dismissViewControllerAnimated:YES completion:nil];
        gOurClose = NO;
    } else {
        [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.78 initialSpringVelocity:0.4 options:UIViewAnimationOptionAllowUserInteraction animations:^{
            v.transform = CGAffineTransformIdentity;
            v.layer.cornerRadius = 0;
        } completion:nil];
    }
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return NO; }
@end

// When the full player appears: our drag replaces Music's swipe-down.
static void MaybeInstallDrag(UIViewController *vc) {
    {
        NSString *n = NSStringFromClass([vc class]);
        if (vc.view.window.rootViewController.presentedViewController == vc && ([n containsString:@"Player"] || [n containsString:@"NowPlaying"]))
            gPlayerCooldownUntil = CACurrentMediaTime() + 0.25;   // was 3s; just enough to ignore a double tap
    }
    if (!gCollapse || !gRound) return;
    UIWindow *win = vc.view.window;
    UIViewController *root = win.rootViewController;
    NSString *cn = NSStringFromClass([vc class]);
    if (!root || root.presentedViewController != vc || !([cn containsString:@"Player"] || [cn containsString:@"NowPlaying"])) return;
    UIView *v = vc.view;
    if (MPWeakGet(v, kDragAdded)) return;
    MPWeakSet(v, kDragAdded, vc);
    // Music's own swipe-down (pans on the player and its container, not lists).
    for (UIView *p = v; p && p != win; p = p.superview)
        for (UIGestureRecognizer *g in p.gestureRecognizers)
            if ([g isKindOfClass:[UIPanGestureRecognizer class]] && ![p isKindOfClass:[UIScrollView class]]) g.enabled = NO;
    NSMutableArray *stack = [NSMutableArray arrayWithArray:v.subviews];
    int guard = 0;
    while (stack.count && guard++ < 3000) {
        UIView *s = stack.lastObject; [stack removeLastObject];
        NSString *sn = NSStringFromClass([s class]);
        BOOL keep = [s isKindOfClass:[UIScrollView class]] || [s isKindOfClass:[UISlider class]] || [s isKindOfClass:[UIControl class]] ||
                    [sn containsString:@"Slider"] || [sn containsString:@"TimeControl"] || [sn containsString:@"Volume"] || [sn containsString:@"Scrub"];
        if (!keep)
            for (UIGestureRecognizer *g in s.gestureRecognizers)
                if ([g isKindOfClass:[UIPanGestureRecognizer class]] && g.view == s) g.enabled = NO;
        [stack addObjectsFromArray:s.subviews];
    }
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:[MPPlayerDrag shared] action:@selector(pan:)];
    pan.delegate = [MPPlayerDrag shared];
    pan.maximumNumberOfTouches = 1;
    [v addGestureRecognizer:pan];
}

@interface MPPillTicker : NSObject
+ (instancetype)shared;
- (void)tick:(CADisplayLink *)l;
@end
static void PlayerStarSync(void);
@implementation MPPillTicker
+ (instancetype)shared { static MPPillTicker *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPPillTicker new]; }); return t; }
- (void)tick:(CADisplayLink *)l {
    if (UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
    @try { SyncPill(); } @catch (__unused id e) {}
    @try { PlayerStarSync(); } @catch (__unused id e) {}   // star follows ••• every frame (lyrics/queue moves it)
}
@end

@implementation MPCollapse
+ (instancetype)shared { static MPCollapse *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPCollapse new]; }); return t; }
- (void)tapTab {
    // Go to the tab the circle shows (the current one, or the last one before Search).
    UITabBar *tb = gLastTabBar;
    UITabBarItem *it = tb.selectedItem;
    if (IsSearchItem(tb, it)) it = gLastOtherTab ?: (tb.items.count >= 2 ? tb.items[tb.items.count - 2] : nil);
    NSUInteger idx = it ? [tb.items indexOfObject:it] : NSNotFound;
    SetCollapsed(NO, YES);
    UITabBarController *tc = [tb.delegate isKindOfClass:[UITabBarController class]] ? (UITabBarController *)tb.delegate : nil;
    if (tc && idx != NSNotFound && idx < tc.viewControllers.count && tc.selectedIndex != idx) {
        UIViewController *vc = tc.viewControllers[idx];
        if (![tc.delegate respondsToSelector:@selector(tabBarController:shouldSelectViewController:)] || [tc.delegate tabBarController:tc shouldSelectViewController:vc]) {
            tc.selectedIndex = idx;
            if ([tc.delegate respondsToSelector:@selector(tabBarController:didSelectViewController:)]) [tc.delegate tabBarController:tc didSelectViewController:vc];
        }
    }
}
// iOS 26 jelly on the glass circles: swell under the finger, lean toward it, wobble back.
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }
- (void)jelly:(UILongPressGestureRecognizer *)g {
    UIView *c = g.view;
    UIViewAnimationOptions o = UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState;
    if (g.state == UIGestureRecognizerStateBegan) {
        [UIView animateWithDuration:0.35 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.8 options:o animations:^{
            c.transform = CGAffineTransformMakeScale(1.18, 1.18);
        } completion:nil];
        // 1.6.7: no more glass neck joining a pressed circle to the pill
    } else if (g.state == UIGestureRecognizerStateChanged) {
        CGPoint p = [g locationInView:c];
        UIView *pill = nil;
        for (UIView *v in c.superview.subviews) if ([v isKindOfClass:NSClassFromString(@"MPMiniPill")] && !v.hidden && v.alpha > 0.01) pill = v;
        // Toward the pill it can be pulled further, so the two glasses can touch.
        CGFloat dirToPill = pill ? (CGRectGetMidX(pill.frame) > c.center.x ? 1 : -1) : 0;
        CGFloat rx = tanh((p.x - c.bounds.size.width / 2) / 40);
        CGFloat ox = rx * 8, oy = tanh((p.y - c.bounds.size.height / 2) / 40) * 8;
        CGFloat sx = 1.18 + fabs(ox) * 0.012 - fabs(oy) * 0.006, sy = 1.18 + fabs(oy) * 0.012 - fabs(ox) * 0.006;
        // Never over the pill: it stops a few points short, and the liquid neck
        // joins the two (overlapping showed the circle's whole edge on the pill).
        if (pill && dirToPill != 0) {
            CGFloat half = c.bounds.size.width * sx / 2, minGap = 5;
            if (dirToPill > 0) ox = MIN(ox, CGRectGetMinX(pill.frame) - minGap - half - c.center.x);
            else ox = MAX(ox, CGRectGetMaxX(pill.frame) + minGap + half - c.center.x);
        }
        [UIView animateWithDuration:0.18 delay:0 options:o | UIViewAnimationOptionCurveEaseOut animations:^{
            c.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(ox, oy), sx, sy);
        } completion:nil];
        (void)pill;
    } else if (g.state >= UIGestureRecognizerStateEnded) {
        [UIView animateWithDuration:0.7 delay:0 usingSpringWithDamping:0.38 initialSpringVelocity:0.9 options:o animations:^{
            c.transform = CGAffineTransformIdentity;
        } completion:nil];
        if (c == gGooCircle) gGooEnd = CACurrentMediaTime() + 0.5;   // fade the neck out while it springs back
        gGooReleaseAlpha = gGooBridge && !gGooBridge.hidden ? gGooBridge.alpha : 0;
    }
}
// Liquid connection (iOS 26): while a circle is pressed it swells, and a smooth
// glass neck (a "metaball" bridge, curved in at the middle) joins it to the pill
// next to it; let go and the neck thins and lets go as the circle shrinks back.
// Follows the live animation every frame.
- (void)startGoo:(UIView *)c {
    gGooCircle = c; gGooEnd = 0;
    if (!gGooLink) {
        gGooLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(gooTick:)];
        [gGooLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    }
}
- (void)stopGoo {
    UIView *gc = [gGooCircle viewWithTag:1];
    if (gc) {
        BOOL dark = gc.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
        gc.layer.borderColor = (dark ? [UIColor colorWithWhite:1 alpha:0.2] : [UIColor colorWithWhite:0 alpha:0.08]).CGColor;
    }
    [gGooLink invalidate]; gGooLink = nil;
    [gGooBridge removeFromSuperview]; gGooBridge = nil;
    gGooCircle = nil;
}
- (void)gooTick:(CADisplayLink *)link {
    @try {
        UIView *c = gGooCircle, *host = c.superview;
        UIView *pill = nil;
        for (UIView *v in host.subviews) if ([v isKindOfClass:NSClassFromString(@"MPMiniPill")] && !v.hidden && v.alpha > 0.01) pill = v;
        if (!c || !pill || (gGooEnd > 0 && CACurrentMediaTime() > gGooEnd)) { [self stopGoo]; return; }
        CALayer *cl = c.layer.presentationLayer ?: c.layer, *pl = pill.layer.presentationLayer ?: pill.layer;
        CGRect cf = cl.frame, pf = pl.frame;
        CGFloat r1 = MIN(cf.size.width, cf.size.height) / 2, r2 = pf.size.height / 2;
        CGPoint c1 = CGPointMake(CGRectGetMidX(cf), CGRectGetMidY(cf));
        BOOL right = CGRectGetMidX(pf) > c1.x;
        CGPoint c2 = CGPointMake(right ? CGRectGetMinX(pf) + r2 : CGRectGetMaxX(pf) - r2, CGRectGetMidY(pf));
        CGFloat press = MAX(0, MIN(1, (cf.size.width / MAX(c.bounds.size.width, 1) - 1) / 0.18));
        BOOL released = gGooEnd > 0;
        // Let go: the neck stays joined and just fades out over half a second.
        CGFloat fade = released ? MAX(0, (gGooEnd - CACurrentMediaTime()) / 0.5) : 1;
        UIBezierPath *path = GooPath(r1, r2, c1, c2, r1 + r2 + 26 * (released ? 1 : press));
        if (released && !path) { if (gGooBridge) gGooBridge.alpha = gGooReleaseAlpha * fade; return; }   // keep the last shape, fading
        if (!path || (!released && press < 0.03)) { gGooBridge.hidden = YES; return; }
        UIVisualEffectView *b = gGooBridge;
        if (!b) {
            b = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
            b.userInteractionEnabled = NO;
            gGooBridge = b;
        }
        if (b.superview != host) [host insertSubview:b atIndex:0];
        FrostGlass(b, nil); ApplyGlow(b, NO);
        b.layer.borderWidth = 0;
        CGRect box = CGRectInset(path.bounds, -2, -2);
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        b.hidden = NO;
        b.frame = box;
        [path applyTransform:CGAffineTransformMakeTranslation(-box.origin.x, -box.origin.y)];
        CAShapeLayer *m = [b.layer.mask isKindOfClass:[CAShapeLayer class]] ? (CAShapeLayer *)b.layer.mask : nil;
        if (!m) { m = [CAShapeLayer layer]; b.layer.mask = m; }
        m.frame = b.bounds; m.path = path.CGPath;
        b.alpha = released ? gGooReleaseAlpha * fade : MIN(1, press * 1.6);
        UIView *cg = [c viewWithTag:1];
        CGFloat rimA = 0.22 * (1 - b.alpha);
        cg.layer.borderColor = [UIColor colorWithWhite:(cg.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark ? 1 : 0) alpha:(cg.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark ? rimA : rimA * 0.4)].CGColor;
        [CATransaction commit];
    } @catch (__unused id e) { [self stopGoo]; }
}
- (void)tapSearch {
    UITabBar *tb = gLastTabBar;
    UITabBarController *tc = [tb.delegate isKindOfClass:[UITabBarController class]] ? (UITabBarController *)tb.delegate : nil;
    NSUInteger idx = NSNotFound;
    for (NSUInteger i = 0; i < tb.items.count; i++) {
        UITabBarItem *it = tb.items[i];
        if (it.tag == 0 && [it.title.lowercaseString containsString:@"search"]) idx = i;
    }
    if (idx == NSNotFound && tb.items.count) idx = tb.items.count - 1;
    SetCollapsed(NO, YES);
    if (tc && idx < tc.viewControllers.count) {
        UIViewController *vc = tc.viewControllers[idx];
        if (![tc.delegate respondsToSelector:@selector(tabBarController:shouldSelectViewController:)] || [tc.delegate tabBarController:tc shouldSelectViewController:vc]) {
            tc.selectedIndex = idx;
            if ([tc.delegate respondsToSelector:@selector(tabBarController:didSelectViewController:)]) [tc.delegate tabBarController:tc didSelectViewController:vc];
        }
    }
}
@end

#pragma mark - grow while scrolling

static void SetPillExpanded(BOOL expanded) {
    return;   // 1.4.4: the pill keeps one size (growing while you scrolled looked like it resized by itself)
    if (gExpanded == expanded) return;
    gExpanded = expanded;
    UITabBar *tb = gLastTabBar;
    UIView *mini = tb ? MPWeakGet(tb, kMini) : nil;
    if (!mini || !mini.window || !objc_getAssociatedObject(mini, kStyled)) return;
    CGAffineTransform t = PillTransform(mini);
    // Record first so the watchdog treats this size as ours and doesn't fight it.
    objc_setAssociatedObject(mini, kApplied, [NSValue valueWithCGAffineTransform:t], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:0.8 initialSpringVelocity:0
                        options:UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState
                     animations:^{ mini.transform = t; } completion:nil];
}

static void PageScrolled(UIScrollView *sv, CGFloat dy, CGFloat y) {
    static CGFloat acc = 0;
    if ((dy > 0) != (acc > 0)) acc = 0; // direction changed
    acc += dy;
    if (gCollapse) {
        // iOS 26: scrolling down collapses the bars, scrolling back up (or reaching the top) opens them.
        if (y <= -sv.adjustedContentInset.top + 4) { SetCollapsed(NO, YES); return; }
        if (acc > 40) SetCollapsed(YES, YES);
        else if (acc < -40) SetCollapsed(NO, YES);
        return;
    }
    // dy < 0: finger moving down (page moves back toward the top) -> bigger.
    // dy > 0: finger moving up (page moves down) -> normal.
    if (acc < -12) SetPillExpanded(YES);
    else if (acc > 12) SetPillExpanded(NO);
}

static char gQueueShiftKey;
static __weak UIView *gPlayerMoreQ;
static const void *kNarrowSeg = &kNarrowSeg;
#define SEG_W 236.0
// 1.21.5: with Liquid Glass (nya.lol), Search's Apple Music / Library switch is left as it is: Liquid Glass draws
// it itself, and resizing it under Liquid Glass (narrower, 7 pt lower, segments laid out again) made Liquid Glass
// wait forever inside its own layout: Music froze as soon as Search opened.
%hook UISegmentedControl
- (void)setFrame:(CGRect)f {
    if (LGPresentNya()) { %orig; return; }
    BOOL narrowed = NO;
    if (objc_getAssociatedObject(self, kNarrowSeg) && f.size.width > SEG_W) {
        f = CGRectMake(round(CGRectGetMidX(f) - SEG_W / 2), f.origin.y, SEG_W, f.size.height);
        narrowed = YES;
    }
    // A little lower, under the taller search field (once per UIKit position,
    // never stacking).
    if (objc_getAssociatedObject(self, kNarrowSeg)) {
        static char kSegY;
        NSNumber *applied = objc_getAssociatedObject(self, &kSegY);
        if (!applied || fabs(applied.doubleValue - f.origin.y) > 0.5) {
            f.origin.y += 7;
            objc_setAssociatedObject(self, &kSegY, @(f.origin.y), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
    }
    %orig(f);
    if (narrowed) [self setNeedsLayout];
}
- (void)layoutSubviews {
    %orig;
    if (LGPresentNya()) return;
    if (!objc_getAssociatedObject(self, kNarrowSeg) || self.numberOfSegments < 2) return;
    // Each title's segment exactly in its half.
    NSMutableArray *segs = [NSMutableArray array];
    for (UIView *s in self.subviews) if ([NSStringFromClass([s class]) isEqualToString:@"UISegment"]) [segs addObject:s];
    if (segs.count != (NSUInteger)self.numberOfSegments) return;
    [segs sortUsingComparator:^NSComparisonResult(UIView *a, UIView *b) { return a.frame.origin.x < b.frame.origin.x ? NSOrderedAscending : NSOrderedDescending; }];
    CGFloat w = self.bounds.size.width / segs.count, h = self.bounds.size.height;
    for (NSUInteger i = 0; i < segs.count; i++) {
        UIView *s = segs[i];
        CGRect want = CGRectMake(round(i * w), 0, round(w), h);
        if (!CGRectEqualToRect(s.frame, want)) s.frame = want;
        s.hidden = NO; s.alpha = 1;
    }
}
- (void)setBounds:(CGRect)b {
    if (!LGPresentNya() && objc_getAssociatedObject(self, kNarrowSeg) && b.size.width > SEG_W) b.size.width = SEG_W;
    %orig(b);
}
%end

static void ScopeEval(BOOL animated);
static void PinsEval(UIScrollView *list, UISearchController *sc, UISearchBar *sb);
static char kPinsInset;
static __weak UIScrollView *gScopeList;
static __weak UIScrollView *gAvatarList;
static void AvatarEval(void);
%hook UIScrollView
- (void)setContentInset:(UIEdgeInsets)inset {
    // Queue list is slid down 54pt; add 54pt at the bottom so the last song
    // can still scroll fully into view above the trimmed edge.
    if (objc_getAssociatedObject(self, kQueueTable)) inset.bottom += QUEUE_EXTRA;
    if (objc_getAssociatedObject(self, &kPinsInset)) inset.top += 60;   // room for the pinned songs row   // last song still reachable above the trimmed edge
    %orig(inset);
}
- (BOOL)pointInside:(CGPoint)p withEvent:(UIEvent *)event {
    // Queue list: no touches in its trimmed bottom (play controls stay tappable).
    NSNumber *sh = objc_getAssociatedObject(self, kQueueTable) ? objc_getAssociatedObject(self, &gQueueShiftKey) : nil;
    if (sh && p.y >= self.bounds.origin.y + self.bounds.size.height - sh.doubleValue) return NO;
    return %orig;
}
- (void)setContentOffset:(CGPoint)offset {
    CGPoint old = self.contentOffset;
    %orig;
    if (self == gScopeList) { @try { ScopeEval(YES); } @catch (__unused id e) {} }
    if (self == gAvatarList) { @try { AvatarEval(); } @catch (__unused id e) {} }
    if (objc_getAssociatedObject(self, kQueueTable)) { @try { PositionQueueRow(self); } @catch (__unused id e) {} }
    if (!gRound) return;
    // Only the user scrolling a full page: not side-scrolling rows, not small views.
    if (!(self.isTracking || self.isDecelerating)) return;
    if (self.bounds.size.height < 300) return;
    CGFloat dy = offset.y - old.y, dx = offset.x - old.x;
    if (dy == 0 || (fabs(dx) > fabs(dy) && fabs(dx) > 0.5)) return;
    UITabBar *tb = gLastTabBar;
    if (!tb || self.window != tb.window) return;
    UIViewController *root = self.window.rootViewController;
    if (PresentedPlayer(root) && !PresentedPlayer(root).isBeingDismissed) return; // full player
    // our own panels (Insights, Sleep Timer, landscape) scroll without touching the pill or the tab bar
    for (UIView *p = self.superview; p; p = p.superview) { NSString *n = NSStringFromClass(p.class); if ([n hasPrefix:@"MPIsland"] || [n hasPrefix:@"MPSheet"] || [n hasPrefix:@"MPLandscape"]) return; }
    PageScrolled(self, dy, offset.y);
}
%end

%hook UIControl
// Our hidden originals (Play/Shuffle/Download): if Music tries to bring them
// back, keep them invisible. This is what stops the old buttons flickering in.
- (void)setAlpha:(CGFloat)alpha {
    if (alpha > 0 && objc_getAssociatedObject(self, kHidByUs)) { %orig(0); return; }
    %orig;
}
// When Music lays out its (hidden) Play/Shuffle, move our row with it right away.
- (void)layoutSubviews {
    %orig;
    if (objc_getAssociatedObject(self, kHidByUs)) AlbumControlLaidOut(self);
}
%end

%hook UIView
// Music's bar moved under the collapsed pill sits outside its container:
// let touches reach it there.
- (BOOL)pointInside:(CGPoint)p withEvent:(UIEvent *)e {
    if (gCollapsed) {
        UIView *m = gUnderMini;
        if (m && m.window && self != m && [m isDescendantOfView:self]) {
            if ([m pointInside:[self convertPoint:p toView:m] withEvent:e]) return YES;
        }
    }
    return %orig;
}
// Minimized: the spot where Music's bar used to be is empty, but its holders were
// still there, so a tap or swipe up on it opened the player. Only Music's bar itself
// (sitting under our small pill) takes touches now; everything else falls through.
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e {
    UIView *r = %orig;
    if (!gCollapsed || !r) return r;
    BOOL chain = [gMiniChain containsObject:self];
    if (!chain && self != gMiniRoot) return r;
    UIView *m = gUnderMini;
    if (!m) return r;
    if (r == m || [r isDescendantOfView:m]) return r;
    if (chain) return nil;
    // The root: only its own empty area (not the tab bar, our circles, the pill...).
    return r == self ? nil : r;
}
// Music's gray circles we cleared behind the top buttons stay clear.
- (void)setBackgroundColor:(UIColor *)color {
    if (color && gNavGlass && objc_getAssociatedObject(self, kClearedBG)) { %orig(UIColor.clearColor); return; }
    %orig;
    // Round the queue button's background the moment Music colors it, so the
    // square never shows.
    if (color && gQueueLook && self.window) { @try { RoundIfQueueButton(self); } @catch (__unused id e) {} }
}
%end

static char kTallField;
static void StyleSearchBar(UISearchBar *sb);
%hook UISearchTextField
- (void)setFrame:(CGRect)f {
    if (objc_getAssociatedObject(self, &kTallField)) {
        UISearchBar *sb = nil;
        for (UIView *p = self.superview; p && !sb; p = p.superview) if ([p isKindOfClass:[UISearchBar class]]) sb = (UISearchBar *)p;
        UIButton *cancel = nil;
        @try { cancel = [sb valueForKey:@"cancelButton"]; } @catch (__unused id e) {}
        // The X is showing: leave a clear gap (iOS 26 spaces them apart).
        if ([cancel isKindOfClass:[UIButton class]] && cancel.window && !cancel.hidden && cancel.alpha > 0.01 && f.size.width > 120) f.size.width -= 16;
    }
    %orig(f);
}
%end
%hook UISearchBar
- (void)didMoveToWindow {
    %orig;
    if (self.window) { @try { StyleSearchBar(self); } @catch (__unused id e) {} }
}
- (void)layoutSubviews {
    %orig;
    @try { StyleSearchBar(self); } @catch (__unused id e) {}
}
%end

static UIControl *HideMusicEdit(UINavigationBar *nb, BOOL *editingOut);
#define EDIT_TAG_FWD 0x4D504544
%hook UINavigationBar
- (void)layoutSubviews {
    %orig;
    // Library: Music's Edit/Done is swapped on tap; hide the new one before it's drawn.
    if ([self viewWithTag:EDIT_TAG_FWD] && ![self viewWithTag:EDIT_TAG_FWD].hidden) { @try { HideMusicEdit(self, NULL); } @catch (__unused id e) {} }
}
// White top icons; Music sets its red tint per page, which flashed red.
- (void)setTintColor:(UIColor *)color { %orig(gNavGlass ? GlassIcon() : color); }
%end

%hook UIBarButtonItem
- (void)setTintColor:(UIColor *)color {
    if ([color isEqual:UIColor.clearColor]) { %orig; return; }   // Library's invisible Edit
    if ([self.tintColor isEqual:UIColor.clearColor]) return;
    %orig(gNavGlass ? GlassIcon() : color);
}
- (void)setTitle:(NSString *)title {
    %orig;
    // editButtonItem flips Edit <-> Done on the same item: keep it invisible.
    if ([self.tintColor isEqual:UIColor.clearColor]) { @try { InvisibleBarItem(self); } @catch (__unused id e) {} }
}
%end

// ---- 1.11: tab bar color (pink = Music's own, blue = iOS 27, or your own) ----
static UIColor *ColorFromHex(NSString *h) {
    NSString *t = [[h stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet] stringByReplacingOccurrencesOfString:@"#" withString:@""];
    if (t.length == 3) t = [NSString stringWithFormat:@"%C%C%C%C%C%C", [t characterAtIndex:0], [t characterAtIndex:0], [t characterAtIndex:1], [t characterAtIndex:1], [t characterAtIndex:2], [t characterAtIndex:2]];
    if (t.length != 6) return nil;
    unsigned int v = 0;
    if (![[NSScanner scannerWithString:t] scanHexInt:&v]) return nil;
    return [UIColor colorWithRed:((v >> 16) & 0xFF) / 255.0 green:((v >> 8) & 0xFF) / 255.0 blue:(v & 0xFF) / 255.0 alpha:1];
}
static BOOL IsResetTint(UIColor *c);
static BOOL IsMusicPink(UIColor *c) {
    CGFloat R, G, B, A;
    if (![c getRed:&R green:&G blue:&B alpha:&A]) return NO;
    return R > 0.8 && G < 0.45 && B > 0.2 && B < 0.6;
}
static BOOL IsResetTint(UIColor *c) {
    if (!c || IsMusicPink(c) || [c isEqual:UIColor.labelColor]) return YES;
    CGFloat R, G, B, A;
    UIColor *rc = [c resolvedColorWithTraitCollection:[UITraitCollection traitCollectionWithUserInterfaceStyle:UIUserInterfaceStyleDark]];
    return [rc getRed:&R green:&G blue:&B alpha:&A] && R > 0.9 && G > 0.9 && B > 0.9 && A > 0.9;
}
// iOS 27: the tab bar is blue but the rest of Music is monochrome (the player keeps blue). Custom: everything.
static UIColor *WantedAccent(void) {
    if (gTabColorMode == 1) return UIColor.labelColor;
    return WantedTabColor();
}
static UIColor *WantedTabColor(void) {
    if (gTabColorMode == 1) return [UIColor colorWithRed:0.29 green:0.62 blue:0.98 alpha:1];   // iOS 27's tab bar blue
    if (gTabColorMode == 2) return ColorFromHex(gTabCustomHex.length ? gTabCustomHex : @"#FF9500");
    return nil;
}
static const void *kTabOrigTint = &kTabOrigTint;
static const void *kTabLastSet = &kTabLastSet;
static BOOL gTabTinting;
static void ApplyTabColor(UITabBar *tb) {
    if (!tb) return;
    UIColor *want = WantedTabColor();
    NSMutableDictionary *orig = objc_getAssociatedObject(tb, kTabOrigTint);
    if (want && !orig) {
        orig = [NSMutableDictionary dictionary];
        if (tb.tintColor) orig[@"tint"] = tb.tintColor;
        if (tb.standardAppearance) orig[@"std"] = [tb.standardAppearance copy];
        if (tb.scrollEdgeAppearance) orig[@"edge"] = [tb.scrollEdgeAppearance copy];
        objc_setAssociatedObject(tb, kTabOrigTint, orig, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    gTabTinting = YES;
    if (want) {
        UIColor *last = objc_getAssociatedObject(tb, kTabLastSet);
        BOOL fingerUp = !gTouchDown && CACurrentMediaTime() - gTouchUpAt > 0.5;   // never during LiquidAss's hover
        if (![tb.tintColor isEqual:want] && (!tb.tintColor || IsMusicPink(tb.tintColor) || !last || [tb.tintColor isEqual:last] || (fingerUp && IsResetTint(tb.tintColor)))) { tb.tintColor = want; objc_setAssociatedObject(tb, kTabLastSet, want, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        // Music may color the selected tab through its appearance too
        UITabBarAppearance *(^tint)(UITabBarAppearance *) = ^UITabBarAppearance *(UITabBarAppearance *a) {
            UITabBarAppearance *c = [a copy];
            for (UITabBarItemAppearance *ia in @[c.stackedLayoutAppearance, c.inlineLayoutAppearance, c.compactInlineLayoutAppearance]) {
                ia.selected.iconColor = want;
                NSMutableDictionary *ta = [ia.selected.titleTextAttributes mutableCopy] ?: [NSMutableDictionary dictionary];
                ta[NSForegroundColorAttributeName] = want; ia.selected.titleTextAttributes = ta;
            }
            return c;
        };
        // only where Music itself colors the selected tab (else LiquidAss's hover can't recolor tabs)
        UITabBarAppearance *os = orig[@"std"], *oe = orig[@"edge"];
        UIColor *cur = tb.standardAppearance.stackedLayoutAppearance.selected.iconColor;
        if (os.stackedLayoutAppearance.selected.iconColor && tb.standardAppearance && ![cur isEqual:want]) tb.standardAppearance = tint(tb.standardAppearance);
        if (oe.stackedLayoutAppearance.selected.iconColor && tb.scrollEdgeAppearance && ![tb.scrollEdgeAppearance.stackedLayoutAppearance.selected.iconColor isEqual:want]) tb.scrollEdgeAppearance = tint(tb.scrollEdgeAppearance);
    } else if (orig) {
        tb.tintColor = orig[@"tint"];
        if (orig[@"std"]) tb.standardAppearance = orig[@"std"];
        tb.scrollEdgeAppearance = orig[@"edge"];
        objc_setAssociatedObject(tb, kTabOrigTint, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(tb, kTabLastSet, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    gTabTinting = NO;
}
// 1.13: Search's scope chips (Top Results, Artists...): the selected one is a light chip, its title must be dark
static const void *kChipOrigText = &kChipOrigText;
static BOOL LightBehind(UIView *l) {
    UIView *top = l;
    for (int i = 0; i < 4 && top.superview; i++) top = top.superview;
    CGPoint c = [l convertPoint:CGPointMake(CGRectGetMidX(l.bounds), CGRectGetMidY(l.bounds)) toView:top];
    NSMutableArray *st = [NSMutableArray arrayWithObject:top]; int g = 0;
    while (st.count && g++ < 60) {
        UIView *v = st.firstObject; [st removeObjectAtIndex:0];
        if (v == l || v.hidden || v.alpha < 0.05) continue;
        CGRect f = [v convertRect:v.bounds toView:top];
        if (!CGRectContainsPoint(f, c)) continue;
        CGColorRef bg = v.backgroundColor.CGColor ?: v.layer.backgroundColor;
        if (bg && CGColorGetAlpha(bg) > 0.5 && f.size.width < top.bounds.size.width * 0.8) {
            UIColor *u = [UIColor colorWithCGColor:bg]; CGFloat w = 0, a = 0;
            if ([u getWhite:&w alpha:&a] && w > 0.75) return YES;
            CGFloat R, G, B; if ([u getRed:&R green:&G blue:&B alpha:&a] && 0.299 * R + 0.587 * G + 0.114 * B > 0.75) return YES;
        }
        [st addObjectsFromArray:v.subviews];
    }
    return NO;
}
static void ScopeChipContrast(UIWindow *w) {
    if (!w) return;
    CGFloat band = w.safeAreaInsets.top + 140;
    NSMutableArray *st = [NSMutableArray arrayWithObject:w]; int g = 0;
    while (st.count && g++ < 2500) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.hidden || v.alpha < 0.01) continue;
        if ([v isKindOfClass:[UILabel class]]) {
            UILabel *l = (UILabel *)v;
            if (!l.text.length) continue;
            CGRect f = [l convertRect:l.bounds toView:nil];
            if (f.origin.y > band || f.origin.y < w.safeAreaInsets.top) continue;
            BOOL light = LightBehind(l);
            UIColor *orig = objc_getAssociatedObject(l, kChipOrigText);
            if (light) {
                if (!orig) objc_setAssociatedObject(l, kChipOrigText, l.textColor ?: UIColor.whiteColor, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                if (![l.textColor isEqual:UIColor.blackColor]) l.textColor = UIColor.blackColor;
            } else if (orig) {
                l.textColor = orig; objc_setAssociatedObject(l, kChipOrigText, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
            continue;
        }
        CGRect vf = [v convertRect:v.bounds toView:nil];
        if (v != w && vf.origin.y > band) continue;
        [st addObjectsFromArray:v.subviews];
    }
}
static void ApplyWindowTint(UIWindow *w) {
    UIColor *want = WantedAccent();
    gWinTinting = YES;
    if (want) {
        if (!objc_getAssociatedObject(w, kWinOrigTint)) objc_setAssociatedObject(w, kWinOrigTint, w.tintColor ?: [NSNull null], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (![w.tintColor isEqual:want]) w.tintColor = want;
    } else {
        id o = objc_getAssociatedObject(w, kWinOrigTint);
        if (o) { w.tintColor = [o isKindOfClass:[UIColor class]] ? o : nil; objc_setAssociatedObject(w, kWinOrigTint, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
    }
    gWinTinting = NO;
}
static void ApplyTabColorAll(void) {
    for (UIWindow *w in UIApplication.sharedApplication.windows) { @try { ApplyWindowTint(w); } @catch (__unused id e) {} }
    if (gLastTabBar) { ApplyTabColor(gLastTabBar); [gLastTabBar setNeedsLayout]; }
}

%hook UITabBar
- (void)setTintColor:(UIColor *)c {
    UIColor *want = gTabTinting ? nil : WantedTabColor();
    if (want && (!c || IsMusicPink(c))) {   // Music setting its pink back: remember it for "Pink", keep ours (other colors, e.g. LiquidAss's hover, pass)
        NSMutableDictionary *orig = objc_getAssociatedObject(self, kTabOrigTint);
        if (orig && c) orig[@"tint"] = c;
        %orig(want); return;
    }
    %orig;
}
- (void)setAlpha:(CGFloat)a {
    if (gCollapsed && self == gLastTabBar && a > 0.01) { %orig(0); return; }
    %orig;
}
- (void)setHidden:(BOOL)h {
    %orig;
    if (h && gCollapsed && self == gLastTabBar) {
        dispatch_async(dispatch_get_main_queue(), ^{ SetCollapsed(NO, YES); });
    }
}
- (void)setSelectedItem:(UITabBarItem *)it {
    %orig;
    if (it && !IsSearchItem(self, it)) gLastOtherTab = it;
    if (gCollapsed && self == gLastTabBar) dispatch_async(dispatch_get_main_queue(), ^{ SetCollapsed(NO, YES); });
}
- (void)layoutSubviews {
    %orig;
    gLastTabBar = self;
    if (gTabColorMode || objc_getAssociatedObject(self, kTabOrigTint)) { @try { ApplyTabColor(self); if (self.window) ApplyWindowTint(self.window); } @catch (__unused id e) {} }
    if (objc_getAssociatedObject(self, kBusy)) return;
    objc_setAssociatedObject(self, kBusy, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    __weak UITabBar *weak = self;
    // Run after this layout pass finishes.
    dispatch_async(dispatch_get_main_queue(), ^{
        UITabBar *tb = weak;
        if (!tb) return;
        @try { Update(tb); } @catch (__unused id e) {}
        objc_setAssociatedObject(tb, kBusy, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    });
}
%end


#pragma mark - scrolling title (marquee)

static const void *kMarqText = &kMarqText;
static const void *kHidLabel = &kHidLabel;

static void FindLabels(UIView *v, int depth, NSMutableArray *out) {
    for (UIView *s in v.subviews) {
        if (s.tag == MARQUEE_TAG || s.tag == GLASS_TAG || s.hidden) continue;
        if ([s isKindOfClass:[UILabel class]] && ((UILabel *)s).text.length) [out addObject:s];
        if (depth < 6) FindLabels(s, depth + 1, out);
    }
}

static UIView *FindMarqueeView(UIView *v, int depth) {
    for (UIView *s in v.subviews) {
        if ([NSStringFromClass([s class]) containsString:@"Marquee"]) return s;
        if (depth < 6) { UIView *f = FindMarqueeView(s, depth + 1); if (f) return f; }
    }
    return nil;
}

static void RemoveMarquee(UILabel *label) {
    UIView *m = [label.superview viewWithTag:MARQUEE_TAG];
    if (m.superview == label.superview) [m removeFromSuperview];
    if (objc_getAssociatedObject(label, kHidLabel)) {
        label.alpha = 1;
        objc_setAssociatedObject(label, kHidLabel, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
}

static UILabel *CopyLabel(UILabel *src) {
    UILabel *l = [UILabel new];
    l.text = src.text;
    l.font = src.font;
    l.textColor = src.textColor;
    [l sizeToFit];
    return l;
}

static void BuildMarquee(UILabel *label, CGFloat textW) {
    UIView *box = [[UIView alloc] initWithFrame:label.frame];
    box.tag = MARQUEE_TAG;
    box.clipsToBounds = YES;
    box.userInteractionEnabled = NO;

    const CGFloat gap = 40;
    UIView *strip = [[UIView alloc] initWithFrame:CGRectMake(0, 0, textW * 2 + gap, box.bounds.size.height)];
    UILabel *a = CopyLabel(label), *b = CopyLabel(label);
    CGFloat y = (box.bounds.size.height - a.bounds.size.height) / 2;
    a.frame = CGRectMake(0, y, textW, a.bounds.size.height);
    b.frame = CGRectMake(textW + gap, y, textW, b.bounds.size.height);
    [strip addSubview:a];
    [strip addSubview:b];
    [box addSubview:strip];

    // Soft fade on both edges.
    CAGradientLayer *mask = [CAGradientLayer layer];
    mask.frame = box.bounds;
    mask.startPoint = CGPointMake(0, 0.5);
    mask.endPoint = CGPointMake(1, 0.5);
    mask.colors = @[(id)UIColor.clearColor.CGColor, (id)UIColor.blackColor.CGColor, (id)UIColor.blackColor.CGColor, (id)UIColor.clearColor.CGColor];
    mask.locations = @[@0, @0.04, @0.92, @1];
    box.layer.mask = mask;

    // Hold, scroll one full loop at a steady speed, repeat. Loops seamlessly
    // because the second copy lands exactly where the first started.
    CGFloat distance = textW + gap;
    CFTimeInterval hold = 2.0, move = distance / 32.0;
    CAKeyframeAnimation *anim = [CAKeyframeAnimation animationWithKeyPath:@"transform.translation.x"];
    anim.values = @[@0, @0, @(-distance)];
    anim.keyTimes = @[@0, @(hold / (hold + move)), @1];
    anim.duration = hold + move;
    anim.repeatCount = HUGE_VALF;
    anim.removedOnCompletion = NO;
    [strip.layer addAnimation:anim forKey:@"musicpill.marquee"];

    [label.superview insertSubview:box aboveSubview:label];
}

static void MarqueeTick(UIView *mini) {
    if (!mini || !mini.window) return;
    // 1. Apple's own marquee view, if the bar has one: just switch it on.
    UIView *apple = FindMarqueeView(mini, 0);
    if (apple) {
        @try { [apple setValue:@(gMarquee) forKey:@"marqueeEnabled"]; gMarqueeDebug = @"apple marquee"; return; }
        @catch (__unused id e) {}
    }
    // 2. Otherwise our own: the biggest-font label in the bar is the title.
    NSMutableArray *labels = [NSMutableArray array];
    FindLabels(mini, 0, labels);
    UILabel *title = nil;
    for (UILabel *l in labels) if (!title || l.font.pointSize > title.font.pointSize) title = l;
    if (!title) { gMarqueeDebug = @"no label"; return; }

    CGFloat textW = ceil([title.text sizeWithAttributes:@{NSFontAttributeName: title.font}].width);
    BOOL needs = gMarquee && textW > title.bounds.size.width + 1 && title.bounds.size.width > 20;
    UIView *box = [title.superview viewWithTag:MARQUEE_TAG];
    if (box && box.superview != title.superview) box = nil;
    gMarqueeDebug = [NSString stringWithFormat:@"%@ text=%.0f box=%.0f %@", NSStringFromClass([title class]), textW, title.bounds.size.width, needs ? @"scroll" : @"fits"];

    if (!needs) { if (box || objc_getAssociatedObject(title, kHidLabel)) RemoveMarquee(title); return; }

    NSString *sig = [NSString stringWithFormat:@"%@|%.1f|%.1f", title.text, title.bounds.size.width, title.font.pointSize];
    if (!box || ![objc_getAssociatedObject(title, kMarqText) isEqualToString:sig]) {
        [box removeFromSuperview];
        BuildMarquee(title, textW);
        objc_setAssociatedObject(title, kMarqText, sig, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        box = [title.superview viewWithTag:MARQUEE_TAG];
    }
    if (!CGRectEqualToRect(box.frame, title.frame)) {
        box.frame = title.frame;
        box.layer.mask.frame = box.bounds;
    }
    if (title.alpha != 0) {
        title.alpha = 0;
        objc_setAssociatedObject(title, kHidLabel, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
}

#pragma mark - iOS 26 album / playlist buttons

static __weak UIControl *gPlayCtl, *gShuffleCtl, *gDownloadCtl;
// The download/checkmark slot in the top bar (leftmost right-hand button).
static __weak UIView *gSlotView;
static BOOL gPortalLive = NO;

static UIControl *FirstControl(UIView *v, int depth) {
    if ([v isKindOfClass:[UIControl class]]) return (UIControl *)v;
    if (depth > 6) return nil;
    for (UIView *s in v.subviews) { UIControl *c = FirstControl(s, depth + 1); if (c) return c; }
    return nil;
}
static __weak UIView *gRowParent;
static CFTimeInterval gLastHeaderSearch;

static UIControl *ControlAbove(UIView *v) {
    int d = 0;
    for (UIView *p = v; p && d < 6; p = p.superview, d++)
        if ([p isKindOfClass:[UIControl class]]) return (UIControl *)p;
    return nil;
}

static BOOL InBottomBars(UIView *v) {
    for (UIView *p = v; p; p = p.superview) {
        if ([p isKindOfClass:[UITabBar class]] || objc_getAssociatedObject(p, kStyled)) return YES;
        NSString *n = NSStringFromClass([p class]);
        if ([n containsString:@"PaletteContainerView"]) return YES;
    }
    return NO;
}

static void FindHeaderControls(UIView *v, int depth, UIControl **play, UIControl **shuffle, UIControl **download) {
    for (UIView *s in v.subviews) {
        if (s.hidden || s.tag == ROW_TAG || s.tag == DEBUG_TAG || s.tag == NAVGLASS_TAG) continue;
        if ([s isKindOfClass:[UILabel class]]) {
            NSString *txt = ((UILabel *)s).text;
            if (!*play && [txt isEqualToString:@"Play"]) { UIControl *c = ControlAbove(s); if (c && !InBottomBars(c)) *play = c; }
            else if (!*shuffle && [txt isEqualToString:@"Shuffle"]) { UIControl *c = ControlAbove(s); if (c && !InBottomBars(c)) *shuffle = c; }
        }
        if (!*download && [s isKindOfClass:[UIControl class]] && ([s.accessibilityLabel isEqualToString:@"Download"] || [((UIImageView *)GlyphIn(s, 0)).image.description containsString:@"arrow.down"]) && !InBottomBars(s))
            *download = (UIControl *)s;
        if (*play && *shuffle && *download) return;
        if (depth < 30) FindHeaderControls(s, depth + 1, play, shuffle, download);
    }
}

static UIView *CommonParent(UIView *a, UIView *b) {
    for (UIView *p = a.superview; p; p = p.superview)
        if ([b isDescendantOfView:p]) return p;
    return nil;
}

static void HideOriginal(UIView *v) {
    if (v.alpha != 0) { v.alpha = 0; objc_setAssociatedObject(v, kHidByUs, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
}
static void ShowOriginal(UIView *v) {
    if (v && objc_getAssociatedObject(v, kHidByUs)) {
        objc_setAssociatedObject(v, kHidByUs, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        v.alpha = 1;
    }
}

static void Forward(UIControl *c) {
    if (!c) return;
    UIControlEvents ev = c.allControlEvents;
    if (ev & UIControlEventTouchUpInside) [c sendActionsForControlEvents:UIControlEventTouchUpInside];
    else if (ev & UIControlEventPrimaryActionTriggered) [c sendActionsForControlEvents:UIControlEventPrimaryActionTriggered];
}

@interface MPRowTarget : NSObject
+ (instancetype)shared;
@end
static CFTimeInterval gAddPendingUntil;
static void ShowToast(UILabel *label, NSString *icon, NSString *text);
@implementation MPRowTarget
+ (instancetype)shared { static MPRowTarget *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPRowTarget new]; }); return t; }
- (void)tap:(UIButton *)b {
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    if (b.tag == 1) Forward(gPlayCtl);
    else if (b.tag == 2) Forward(gShuffleCtl);
    else if (b.tag == 3) {
        UIView *slot = gSlotView;
        if (!slot) return;
        if ([objc_getAssociatedObject(b, @selector(MirrorDownload)) isEqual:@"plus"]) {
            gAddPendingUntil = CACurrentMediaTime() + 4;
            ShowToast(nil, @"checkmark", @"Added to Library");
        }
        Forward(FirstControl(slot, 0));
    }
}
@end

static UIButton *RowButton(NSInteger tag, NSString *symbol, NSString *title, BOOL white) {
    UIButtonConfiguration *cfg = white ? [UIButtonConfiguration filledButtonConfiguration] : [UIButtonConfiguration filledButtonConfiguration];
    cfg.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    cfg.baseBackgroundColor = white ? UIColor.whiteColor : [UIColor colorWithWhite:0.20 alpha:1];
    cfg.baseForegroundColor = white ? UIColor.blackColor : UIColor.whiteColor;
    cfg.image = [UIImage systemImageNamed:symbol withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:white ? 17 : 18 weight:UIImageSymbolWeightSemibold]];
    if (title) {
        cfg.title = title;
        cfg.imagePadding = 7;
        cfg.titleTextAttributesTransformer = ^NSDictionary *(NSDictionary *in) {
            NSMutableDictionary *d = [in mutableCopy];
            d[NSFontAttributeName] = [UIFont systemFontOfSize:19 weight:UIFontWeightSemibold];
            return d;
        };
    }
    cfg.contentInsets = NSDirectionalEdgeInsetsZero;
    UIButton *b = [UIButton buttonWithConfiguration:cfg primaryAction:nil];
    b.tag = tag;
    [b addTarget:[MPRowTarget shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
    if (!white) {
        b.layer.borderWidth = 0.6;
        b.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.08].CGColor;
        b.layer.cornerCurve = kCACornerCurveContinuous;
    }
    return b;
}

static NSHashTable *gPreHidden; // Play/Shuffle hidden early, before the row exists
static CFTimeInterval gPreHideTime;

static void ShowPreHidden(UIControl *keepA, UIControl *keepB) {
    for (UIControl *c in [gPreHidden allObjects]) if (c != keepA && c != keepB) ShowOriginal(c);
    [gPreHidden removeAllObjects];
}

static void TearDownRow(void) {
    UIView *parent = gRowParent;
    [[parent viewWithTag:ROW_TAG] removeFromSuperview];
    ShowOriginal(gPlayCtl); ShowOriginal(gShuffleCtl); ShowOriginal(gDownloadCtl);
    ShowPreHidden(nil, nil);
    gPortalLive = NO;
}

static UIView *GlyphIn(UIView *v, int depth);

// The row's right circle draws Music's download state itself: arrow, a live
// progress ring (copied from Music's ring), then the checkmark.
static NSString *gDLState = @"-";
static CAShapeLayer *FindRing(CALayer *l, int depth) {
    if (depth > 8) return nil;
    CAShapeLayer *best = nil;
    for (CALayer *s in l.sublayers) {
        if ([s isKindOfClass:[CAShapeLayer class]] && ((CAShapeLayer *)s).path && !s.hidden && ((CAShapeLayer *)s).strokeColor && ((CAShapeLayer *)s).lineWidth > 0) {
            CAShapeLayer *sh = (CAShapeLayer *)s;
            if (!best || sh.strokeEnd < best.strokeEnd) best = sh;
        }
        CAShapeLayer *d = FindRing(s, depth + 1);
        if (d && (!best || d.strokeEnd < best.strokeEnd)) best = d;
    }
    return best;
}
static void MirrorDownload(UIButton *bDL, UIView *slot, CGFloat h) {
    NSString *d = nil;
    UIView *g = GlyphIn(slot, 0);
    if ([g isKindOfClass:[UIImageView class]]) d = ((UIImageView *)g).image.description.lowercaseString;
    CAShapeLayer *src = FindRing(slot.layer, 0);
    NSString *state;
    if ([d containsString:@"checkmark"]) state = @"done";
    else if ([d containsString:@"plus"]) state = CACurrentMediaTime() < gAddPendingUntil ? @"idle" : @"add";
    else if ([d containsString:@"arrow.down"] || [d containsString:@"icloud"]) state = src && src.strokeEnd > 0.001 && src.strokeEnd < 0.999 ? @"progress" : @"idle";
    else state = @"progress";   // stop square or no glyph: downloading
    CGFloat p = src ? ((CAShapeLayer *)(src.presentationLayer ?: src)).strokeEnd : -1;
    gDLState = [NSString stringWithFormat:@"%@ p=%.2f glyph=%@", state, p, d ? [d substringFromIndex:MIN(d.length, [d rangeOfString:@"symbol("].location == NSNotFound ? 0 : [d rangeOfString:@"symbol("].location)] : @"none"];
    if (gDLState.length > 70) gDLState = [gDLState substringToIndex:70];

    NSString *sym = [state isEqualToString:@"done"] ? @"checkmark" : [state isEqualToString:@"progress"] ? @"stop.fill" : [state isEqualToString:@"add"] ? @"plus" : @"arrow.down";
    CGFloat pt = [state isEqualToString:@"progress"] ? 11 : 18;
    NSString *prevSym = objc_getAssociatedObject(bDL, @selector(MirrorDownload));
    if (![prevSym isEqual:sym]) {
        objc_setAssociatedObject(bDL, @selector(MirrorDownload), sym, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        UIImage *img = [UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:pt weight:[state isEqualToString:@"progress"] ? UIImageSymbolWeightBlack : UIImageSymbolWeightSemibold]];
        void (^apply)(void) = ^{ UIButtonConfiguration *cfg = bDL.configuration; cfg.image = img; bDL.configuration = cfg; };
        if (prevSym && bDL.window) {
            // Smooth swap (plus -> arrow -> progress -> checkmark): squish, cross-fade, spring back.
            [UIView animateWithDuration:0.12 delay:0 options:UIViewAnimationOptionBeginFromCurrentState animations:^{ bDL.transform = CGAffineTransformMakeScale(0.82, 0.82); } completion:^(BOOL f) {
                [UIView transitionWithView:bDL duration:0.22 options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction animations:apply completion:nil];
                [UIView animateWithDuration:0.55 delay:0 usingSpringWithDamping:0.5 initialSpringVelocity:0.8 options:UIViewAnimationOptionAllowUserInteraction animations:^{ bDL.transform = CGAffineTransformIdentity; } completion:nil];
            }];
        } else apply();
    }
    CAShapeLayer *track = nil, *ring = nil;
    for (CALayer *l in bDL.layer.sublayers) {
        if ([l.name isEqualToString:@"mp.track"]) track = (CAShapeLayer *)l;
        if ([l.name isEqualToString:@"mp.ring"]) ring = (CAShapeLayer *)l;
    }
    BOOL prog = [state isEqualToString:@"progress"];
    if (prog && !ring) {
        track = [CAShapeLayer layer]; track.name = @"mp.track";
        ring = [CAShapeLayer layer]; ring.name = @"mp.ring";
        for (CAShapeLayer *x in @[track, ring]) { x.fillColor = UIColor.clearColor.CGColor; x.lineWidth = 2.5; x.lineCap = kCALineCapRound; [bDL.layer addSublayer:x]; }
        track.strokeColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
        ring.strokeColor = UIColor.whiteColor.CGColor;
    }
    track.hidden = ring.hidden = !prog;
    if (!prog) { [ring removeAnimationForKey:@"spin"]; return; }
    CGRect rr = CGRectMake(h / 2 - 12, h / 2 - 12, 24, 24);
    if (!CGRectEqualToRect(ring.frame, rr)) {
        UIBezierPath *bp = [UIBezierPath bezierPathWithArcCenter:CGPointMake(12, 12) radius:11 startAngle:-M_PI_2 endAngle:M_PI * 1.5 clockwise:YES];
        track.frame = rr; ring.frame = rr; track.path = bp.CGPath; ring.path = bp.CGPath;
    }
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    if (p >= 0.001 && p < 0.999) {
        [ring removeAnimationForKey:@"spin"];
        ring.transform = CATransform3DIdentity;
        ring.strokeEnd = p;
    } else {
        // Waiting / unknown progress: spinning arc.
        ring.strokeEnd = 0.25;
        if (![ring animationForKey:@"spin"]) {
            CABasicAnimation *a = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
            a.fromValue = @0; a.toValue = @(M_PI * 2); a.duration = 0.9; a.repeatCount = HUGE_VALF;
            [ring addAnimation:a forKey:@"spin"];
        }
    }
    [CATransaction commit];
}

static void AlbumTick(UIWindow *w) {
    if (!w) return;
    if (!gAlbum) { TearDownRow(); gAlbumDebug = @"off"; return; }

    UIControl *play = gPlayCtl, *shuffle = gShuffleCtl;
    BOOL lost = !play || !shuffle || !play.window || !shuffle.window;
    if (lost) {
        CFTimeInterval now = CACurrentMediaTime();
        if (now - gLastHeaderSearch < 0.2) return;
        gLastHeaderSearch = now;
        UIControl *p = nil, *s = nil, *d = nil;
        FindHeaderControls(w, 0, &p, &s, &d);
        if (!p || !s) {
            // One of the pair may not have its label yet. Give it half a second
            // before showing any early-hidden button again (no flash either way).
            if (gPreHidden.count && CACurrentMediaTime() - gPreHideTime < 0.5) { gLastHeaderSearch = 0; return; }
            TearDownRow();
            gPlayCtl = nil; gShuffleCtl = nil; gDownloadCtl = nil;
            gAlbumDebug = [NSString stringWithFormat:@"play=%d shuffle=%d", p != nil, s != nil];
            return;
        }
        gPlayCtl = p; gShuffleCtl = s; gDownloadCtl = d;
        play = p; shuffle = s;
    }
    UIView *parent = CommonParent(play, shuffle);
    // Only take over if the originals can be triggered from our buttons.
    if (!parent || !play.allControlEvents || !shuffle.allControlEvents) {
        TearDownRow();
        gAlbumDebug = [NSString stringWithFormat:@"%@ ev=%lu/%lu parent=%d (can't forward taps)",
                       NSStringFromClass([play class]), (unsigned long)play.allControlEvents, (unsigned long)shuffle.allControlEvents, parent != nil];
        return;
    }
    if (gRowParent && gRowParent != parent) TearDownRow();
    gRowParent = parent;

    UIView *row = [parent viewWithTag:ROW_TAG];
    if (row.superview != parent) row = nil;
    if (!row) {
        row = [UIView new];
        row.tag = ROW_TAG;
        UIView *cover = [UIView new];
        cover.tag = 9;
        cover.backgroundColor = UIColor.clearColor;   // Music's buttons are hidden anyway; a fill hid animated covers
        cover.userInteractionEnabled = NO;
        [row addSubview:cover];
        [row addSubview:RowButton(2, @"shuffle", nil, NO)];
        [row addSubview:RowButton(1, @"play.fill", @"Play", YES)];
        [row addSubview:RowButton(3, @"arrow.down", nil, NO)];
        [parent addSubview:row];
    }
    [parent bringSubviewToFront:row];

    CGRect pf = [play convertRect:play.bounds toView:parent];
    CGRect sf = [shuffle convertRect:shuffle.bounds toView:parent];
    CGRect u = CGRectUnion(pf, sf);
    CGFloat h = MAX(u.size.height, 40);
    CGRect rf = CGRectMake(u.origin.x, CGRectGetMidY(u) - h / 2, u.size.width, h);
    if (!CGRectEqualToRect(row.frame, rf)) row.frame = rf;
    // Cover exactly where Music's buttons are (not the taller row), so nothing
    // of the old buttons shows even for a frame.
    UIView *cover = [row viewWithTag:9];
    CGRect cf = CGRectOffset(u, -rf.origin.x, -rf.origin.y);
    if (!CGRectEqualToRect(cover.frame, cf)) cover.frame = cf;

    // Right circle: Music's own download control from the top bar, mirrored
    // live, so the arrow, the download progress and the checkmark all show
    // here in the same spot.
    UIView *slot = gSlotView;
    BOOL showDL = slot && slot.window;
    UIButton *bShuffle = [row viewWithTag:2], *bPlay = [row viewWithTag:1], *bDL = [row viewWithTag:3];
    CGFloat W = rf.size.width, gap = 11, playW = MIN(W * 0.45, 220);
    CGFloat x0 = (W - playW) / 2;
    CGRect fs = CGRectMake(x0 - gap - h, 0, h, h), fp = CGRectMake(x0, 0, playW, h), fd = CGRectMake(x0 + playW + gap, 0, h, h);
    if (!CGRectEqualToRect(bShuffle.frame, fs)) bShuffle.frame = fs;
    if (!CGRectEqualToRect(bPlay.frame, fp)) bPlay.frame = fp;
    if (!CGRectEqualToRect(bDL.frame, fd)) bDL.frame = fd;
    bShuffle.layer.cornerRadius = h / 2;
    bDL.layer.cornerRadius = h / 2;
    for (UIView *s in [bDL.subviews copy]) if (s.tag == PORTAL_TAG) [s removeFromSuperview];
    if (showDL) MirrorDownload(bDL, slot, h);
    gPortalLive = showDL;
    bDL.hidden = !showDL;

    HideOriginal(play);
    HideOriginal(shuffle);
    ShowPreHidden(play, shuffle);
    gAlbumDebug = [NSString stringWithFormat:@"row ok slot=%@ dl=%@", slot ? NSStringFromClass([slot class]) : @"none", gDLState];
}

#pragma mark - instant album triggers

static __weak UIWindow *gAlbumWindow;
static BOOL gAlbumPending;

static void ScheduleAlbum(UIWindow *w) {
    if (w) gAlbumWindow = w;
    static BOOL inside;
    static CFTimeInterval lastSync;
    if (w && !inside && CACurrentMediaTime() - lastSync > 0.05) {
        lastSync = CACurrentMediaTime();
        // Build our row right now (same layout pass), so Music's buttons never show.
        inside = YES;
        @try { AlbumTick(w); } @catch (__unused id e) {}
        inside = NO;
    }
    if (gAlbumPending) return;
    gAlbumPending = YES;
    dispatch_async(dispatch_get_main_queue(), ^{
        gAlbumPending = NO;
        UIWindow *win = gAlbumWindow;
        if (win) { @try { AlbumTick(win); } @catch (__unused id e) {} }
    });
}

static void AlbumControlLaidOut(UIControl *c) {
    if (gAlbum && (c == gPlayCtl || c == gShuffleCtl)) ScheduleAlbum(c.window);
}

static BOOL InOurRow(UIView *v) {
    for (UIView *p = v; p; p = p.superview) if (p.tag == ROW_TAG) return YES;
    return NO;
}

// Called the moment a "Play"/"Shuffle" label shows up: hide its button now and
// build the row on this same pass, so the old buttons are never drawn.
static void PreHide(UILabel *label) {
    if (!gAlbum || !label.window || InOurRow(label)) return;
    UIControl *c = ControlAbove(label);
    if (!c || InBottomBars(c)) return;
    if (c != gPlayCtl && c != gShuffleCtl) {
        if (!gPreHidden) gPreHidden = [NSHashTable weakObjectsHashTable];
        HideOriginal(c);
        [gPreHidden addObject:c];
        gPreHideTime = CACurrentMediaTime();
        gLastHeaderSearch = 0; // search immediately, no throttle
    }
    ScheduleAlbum(label.window);
}

static BOOL IsHeaderTitle(NSString *s) {
    return [s isKindOfClass:[NSString class]] && ([s isEqualToString:@"Play"] || [s isEqualToString:@"Shuffle"]);
}

// iOS 26 style pop-up: Music's big square HUD is hidden, a small glass capsule
// with a star and the word shows above the pill instead.
static void ShowToast(UILabel *label, NSString *icon, NSString *text);
static void ShowToast(UILabel *label, NSString *icon, NSString *text);
// Music's big square "Playing Next" / "Playing Last" box (after Play Next / Play
// Last) becomes our small capsule. Only that box: the queue's own "Playing Next"
// header is a full-width row, not a square in the middle of the screen.
static UIColor *MusicPink(void);
static void ShowQueueToastTry(UILabel *label, BOOL last, int tries);
static void ShowQueueToast(UILabel *label, BOOL last) { ShowQueueToastTry(label, last, 0); }
static void ShowQueueToastTry(UILabel *label, BOOL last, int tries) {
    UIWindow *w = label.window;
    if (!w) {
        // The box may not be on screen yet: look again shortly.
        if (label && tries < 6) {
            __weak UILabel *weak = label;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.04 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ @try { ShowQueueToastTry(weak, last, tries + 1); } @catch (__unused id e) {} });
        }
        return;
    }
    UIView *box = nil;
    for (UIView *p = label.superview; p && p != w; p = p.superview) {
        CGSize s = p.bounds.size;
        if (s.width < w.bounds.size.width * 0.9 && s.height < w.bounds.size.height * 0.7) box = p;
        else break;
    }
    CGSize bs = box.bounds.size;
    if (!box || bs.width < 150 || bs.width > 360 || bs.height < 150 || bs.height > 360 || fabs(bs.width - bs.height) > 90) return;
    CGFloat cx = CGRectGetMidX([box convertRect:box.bounds toView:w]);
    if (fabs(cx - w.bounds.size.width / 2) > 40) return;
    ShowToast(label, last ? @"text.line.last.and.arrowtriangle.forward" : @"text.line.first.and.arrowtriangle.forward", last ? @"Playing Last" : @"Playing Next");
}
static void ShowFavToast(UILabel *label, BOOL fav) {
    ShowToast(label, fav ? @"star.fill" : @"star.slash", fav ? @"Favorited" : @"Unfavorited");
}
static void ShowToast(UILabel *label, NSString *icon, NSString *text) {
    UIWindow *w = label.window ?: gLastTabBar.window;
    if (!w) return;
    // Hide Music's HUD box (the label's biggest ancestor smaller than the screen).
    UIView *box = nil;
    for (UIView *p = label.superview; p && p != w; p = p.superview) {
        if (p.bounds.size.width < w.bounds.size.width * 0.9 && p.bounds.size.height < w.bounds.size.height * 0.7) box = p;
        else break;
    }
    if (box && label) { box.layer.mask = [CALayer layer]; }
    static CFTimeInterval last; static NSString *lastKind;
    NSString *kind = text;
    if (CACurrentMediaTime() - last < 0.6 && [kind isEqualToString:lastKind]) return;
    last = CACurrentMediaTime(); lastKind = kind;
    static __weak UIView *current;
    [current removeFromSuperview];
    UIView *cap = [UIView new];
    cap.userInteractionEnabled = NO;
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemThinMaterialDark]];
    g.clipsToBounds = YES; g.layer.cornerCurve = kCACornerCurveContinuous;
    [cap addSubview:g];
    cap.overrideUserInterfaceStyle = w.traitCollection.userInterfaceStyle;
    UIImageView *iv = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:icon
                                                    withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:17 weight:UIImageSymbolWeightSemibold]]];
    iv.tintColor = [icon hasPrefix:@"star"] ? MusicPink() : GlassIcon(); iv.contentMode = UIViewContentModeCenter;
    [cap addSubview:iv];
    UILabel *l = [UILabel new];
    l.text = text;
    l.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
    l.textColor = GlassIcon();
    [cap addSubview:l];
    CGFloat lw = ceil([l.text sizeWithAttributes:@{NSFontAttributeName: l.font}].width);
    CGFloat H = 50, W = 22 + 24 + 12 + lw + 26;
    // Just above the pill / bars.
    CGFloat bottom = w.bounds.size.height - w.safeAreaInsets.bottom - 150;
    UIView *host = [gLastTabBar.superview viewWithTag:COLLAPSE_TAG];
    for (UIView *v in host.subviews) if ([v isKindOfClass:NSClassFromString(@"MPMiniPill")] && !v.hidden) bottom = [v convertRect:v.bounds toView:w].origin.y - 14;
    cap.frame = CGRectMake(round((w.bounds.size.width - W) / 2), bottom - H, W, H);
    g.frame = cap.bounds; g.layer.cornerRadius = H / 2;
    FrostGlass(g, cap);   // frosted white in light mode, dark glass in dark mode
    iv.frame = CGRectMake(22, 0, 24, H);
    l.frame = CGRectMake(22 + 24 + 12, 0, lw, H);
    [w addSubview:cap];
    current = cap;
    cap.alpha = 0; cap.transform = CGAffineTransformMakeScale(0.85, 0.85);
    [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0.5 options:0 animations:^{
        cap.alpha = 1; cap.transform = CGAffineTransformIdentity;
    } completion:nil];
    [UIView animateWithDuration:0.3 delay:1.6 options:0 animations:^{
        cap.alpha = 0; cap.transform = CGAffineTransformMakeScale(0.9, 0.9);
    } completion:^(BOOL d) { [cap removeFromSuperview]; }];
}

static BOOL IsMusicRed(UIColor *c) {
    CGFloat r = 0, g = 0, b = 0, a = 0;
    if (!c) return NO;
    c = [c resolvedColorWithTraitCollection:[UITraitCollection traitCollectionWithUserInterfaceStyle:UIUserInterfaceStyleDark]];
    if (![c getRed:&r green:&g blue:&b alpha:&a] || a < 0.5) return NO;
    // Music's red is Display P3, so in sRGB terms blue can be below 0.
    return r > 0.75 && r - g > 0.35 && r - b > 0.3 && g < 0.55;
}
static BOOL InBars(UIView *v) {
    for (UIView *p = v.superview; p; p = p.superview) if ([p isKindOfClass:[UITabBar class]] || p.tag == COLLAPSE_TAG) return YES;
    return NO;
}

%hook UILabel
- (void)tintColorDidChange {
    %orig;
    if (gAlbum && IsMusicRed(self.textColor) && !InBars(self) && !objc_getAssociatedObject(self, kKeepRed)) self.textColor = UIColor.labelColor;
}
- (void)didMoveToSuperview {
    %orig;
    if (gAlbum && self.superview && IsMusicRed(self.textColor) && !InBars(self) && !objc_getAssociatedObject(self, kKeepRed)) self.textColor = UIColor.labelColor;
}
- (void)setTextColor:(UIColor *)c {
    // iOS 26: the artist name and "Show Complete Album" are white, not red.
    if (gAlbum && IsMusicRed(c) && !InBars(self) && !objc_getAssociatedObject(self, kKeepRed)) { %orig(UIColor.labelColor); return; }
    %orig;
}
- (void)setText:(NSString *)text {
    NSString *mapped = MapQueueText(text);
    %orig(mapped);
    if ([text isKindOfClass:[NSString class]] && ([text isEqualToString:@"Playing Next"] || [text isEqualToString:@"Playing Last"])) {
        __weak UILabel *weak = self;
        BOOL last = [text isEqualToString:@"Playing Last"];
        dispatch_async(dispatch_get_main_queue(), ^{ @try { ShowQueueToast(weak, last); } @catch (__unused id e) {} });
    }
    if (mapped != text && ([mapped isEqualToString:@"Favorited"] || [mapped isEqualToString:@"Unfavorited"])) {
        BOOL fav = [mapped isEqualToString:@"Favorited"];
        __weak UILabel *weak = self;
        dispatch_async(dispatch_get_main_queue(), ^{ @try { ShowFavToast(weak, fav); } @catch (__unused id e) {} });
    }
    if (gAlbum && IsHeaderTitle(mapped) && self.window) { @try { PreHide(self); } @catch (__unused id e) {} }
}
- (void)setAttributedText:(NSAttributedString *)text {
    if (gAlbum && text.length && !InBars(self)) {
        __block NSMutableAttributedString *m = nil;
        [text enumerateAttribute:NSForegroundColorAttributeName inRange:NSMakeRange(0, text.length) options:0 usingBlock:^(id val, NSRange r, BOOL *stop) {
            if ([val isKindOfClass:[UIColor class]] && IsMusicRed(val)) { if (!m) m = [text mutableCopy]; [m addAttribute:NSForegroundColorAttributeName value:UIColor.labelColor range:r]; }
        }];
        if (m) text = m;
    }
    if (gQueueLook && text.length) {
        NSString *m = MapQueueText(text.string);
        if (m != text.string) {
            NSMutableAttributedString *x = [text mutableCopy];
            [x replaceCharactersInRange:NSMakeRange(0, x.length) withString:m];
            text = x;
        }
    }
    %orig(text);
}
- (void)didMoveToWindow {
    %orig;
    if (gAlbum && self.window && IsHeaderTitle(self.text)) { @try { PreHide(self); } @catch (__unused id e) {} }
}
%end

#pragma mark - glass top buttons

static __weak UIView *gRightHost;

static void CollectBarButtons(UIView *v, int depth, NSMutableArray *out) {
    for (UIView *s in v.subviews) {
        if (s.hidden || s.alpha < 0.01 || s.tag == NAVGLASS_TAG) continue;
        NSString *n = NSStringFromClass([s class]);
        if ([n containsString:@"ButtonBarButton"] || [n containsString:@"BackButton"]) {
            if (s.bounds.size.width > 2) [out addObject:s];
            continue;
        }
        if (depth < 6) CollectBarButtons(s, depth + 1, out);
    }
}

static UIView *GlyphIn(UIView *v, int depth) {
    for (UIView *s in v.subviews) {
        if (s.hidden || s.alpha < 0.01 || s.bounds.size.width < 2 || s.tag == NAVGLASS_TAG) continue;
        if ([s isKindOfClass:[UIImageView class]] && ((UIImageView *)s).image) return s;
        if (depth < 5) { UIView *g = GlyphIn(s, depth + 1); if (g) return g; }
    }
    return nil;
}

// Music's own gray circles behind its top buttons: clear them once. The
// setBackgroundColor hook below keeps them clear, so they can't flash back.
static void ClearCircles(UIView *v, int depth) {
    for (UIView *s in v.subviews) {
        if ([s isKindOfClass:[UIImageView class]] || [s isKindOfClass:[UILabel class]] || s.tag == NAVGLASS_TAG) continue;
        if (!objc_getAssociatedObject(s, kClearedBG) && s.backgroundColor && CGColorGetAlpha(s.backgroundColor.CGColor) > 0.01 &&
            fabs(s.bounds.size.width - s.bounds.size.height) < 3 && s.bounds.size.width >= 20) {
            objc_setAssociatedObject(s, kClearedBG, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            s.backgroundColor = UIColor.clearColor;
        }
        if (depth < 4) ClearCircles(s, depth + 1);
    }
}

static UIView *GlassIn(UIView *host) {
    for (UIView *s in host.subviews) if (s.tag == NAVGLASS_TAG) return s;
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemThinMaterialDark]];
    g.tag = NAVGLASS_TAG;
    g.userInteractionEnabled = NO;
    g.clipsToBounds = YES;
    g.layer.cornerCurve = kCACornerCurveContinuous;
    g.layer.borderWidth = 0.75;
    g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.15].CGColor;
    [host insertSubview:g atIndex:0];
    return g;
}

static void RemoveGlass(UIView *v, int depth) {
    for (UIView *s in [v.subviews copy]) {
        if (s.tag == NAVGLASS_TAG) { [s removeFromSuperview]; continue; }
        if (depth < 8) RemoveGlass(s, depth + 1);
    }
}

static void SetFrameIfNew(UIView *v, CGRect f, CGFloat radius) {
    if (!CGRectEqualToRect(v.frame, f)) v.frame = f;
    if (v.layer.cornerRadius != radius) v.layer.cornerRadius = radius;
    if (v.tag == NAVGLASS_TAG) MPGlassAny(v);
}

// Glass goes right behind the icon, in the icon's own container, so it moves
// and fades with the button during transitions and never covers the icon.
static UIView *GlassBelow(UIView *glyph) {
    UIView *host = glyph.superview;
    UIView *g = nil;
    for (UIView *s in host.subviews) if (s.tag == NAVGLASS_TAG) { g = s; break; }
    if (!g) {
        UIVisualEffectView *e = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemThinMaterialDark]];
        e.tag = NAVGLASS_TAG;
        e.userInteractionEnabled = NO;
        e.clipsToBounds = YES;
        e.layer.cornerCurve = kCACornerCurveContinuous;
        e.layer.borderWidth = 0.75;
        e.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.15].CGColor;
        g = e;
        [host insertSubview:g belowSubview:glyph];
    } else if ([host.subviews indexOfObject:g] > [host.subviews indexOfObject:glyph]) {
        [host insertSubview:g belowSubview:glyph];
    }
    return g;
}

static void MaskOut(UIView *v);
// ---- Search page, iOS 26 look ----
static NSString *gSearchDebug = @"-";
// A taller capsule search field (the background image sets its height).
static UIColor *GlassFill(void) { return GlassFillDyn(); }
#define XDISC_TAG 0x4D505844
static void Wobble(UIView *v, CGFloat sx, CGFloat sy, CFTimeInterval delay);
@interface MPSegBounce : NSObject
+ (instancetype)shared;
- (void)searchTapped:(UIView *)tf;
@end
@implementation MPSegBounce
+ (instancetype)shared { static MPSegBounce *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPSegBounce new]; }); return t; }
- (void)searchTapped:(UIView *)tf {
    // Liquid drop: the field dips and swells, then settles with a wobble.
    CAKeyframeAnimation *k = [CAKeyframeAnimation animationWithKeyPath:@"transform"];
    k.values = @[[NSValue valueWithCATransform3D:CATransform3DIdentity],
                 [NSValue valueWithCATransform3D:CATransform3DMakeScale(0.96, 1.08, 1)],
                 [NSValue valueWithCATransform3D:CATransform3DMakeScale(1.04, 0.94, 1)],
                 [NSValue valueWithCATransform3D:CATransform3DMakeScale(0.99, 1.02, 1)],
                 [NSValue valueWithCATransform3D:CATransform3DIdentity]];
    k.keyTimes = @[@0, @0.25, @0.5, @0.75, @1]; k.duration = 0.55;
    k.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    [tf.layer addAnimation:k forKey:@"drop"];
    // A ripple of glass spreading out from where it landed.
    UIView *r = [[UIView alloc] initWithFrame:tf.bounds];
    r.userInteractionEnabled = NO; r.layer.cornerRadius = tf.bounds.size.height / 2;
    r.layer.borderWidth = 1.5; r.layer.borderColor = [UIColor colorWithWhite:tf.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark ? 1 : 0 alpha:0.18].CGColor;
    [tf addSubview:r];
    [UIView animateWithDuration:0.5 delay:0.05 options:UIViewAnimationOptionCurveEaseOut animations:^{ r.transform = CGAffineTransformMakeScale(1.06, 1.35); r.alpha = 0; } completion:^(BOOL d) { [r removeFromSuperview]; }];
}
- (void)changed:(UISegmentedControl *)seg {
    // Jelly bounce on the switch, and the selected pill pops.
    Wobble(seg, 1.05, 0.9, 0);
    for (UIView *s in seg.subviews) {
        if (![s isKindOfClass:[UIImageView class]] || s.alpha < 0.05 || s.hidden) continue;
        if (s.frame.size.width <= 2 || s.frame.size.width >= seg.bounds.size.width - 4) continue;
        Wobble(s, 1.12, 0.86, 0.04);
    }
}
@end
static void StyleSegment(UISegmentedControl *seg) {
    if (LGPresentNya()) return;   // 1.21.5: Liquid Glass styles it (restyling it under Liquid Glass froze Search)
    CGFloat h = seg.bounds.size.height;
    if (h < 10) return;
    if (!objc_getAssociatedObject(seg, @selector(StyleSegment:))) {
        objc_setAssociatedObject(seg, @selector(StyleSegment:), @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(seg, kNarrowSeg, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        seg.frame = seg.frame;   // apply the narrow width now

        seg.selectedSegmentTintColor = Dyn([UIColor colorWithWhite:1 alpha:0.95], [UIColor colorWithWhite:1 alpha:0.24]);
        seg.layer.borderWidth = 0;
        [seg addTarget:[MPSegBounce shared] action:@selector(changed:) forControlEvents:UIControlEventValueChanged];
        seg.layer.cornerCurve = kCACornerCurveContinuous;
    }
    {
        BOOL dark = seg.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
        NSNumber *was = objc_getAssociatedObject(seg, @selector(setTitleTextAttributes:forState:));
        if (!was || was.boolValue != dark) {
            objc_setAssociatedObject(seg, @selector(setTitleTextAttributes:forState:), @(dark), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            UIFont *fnt = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
            UIColor *txt = dark ? UIColor.whiteColor : UIColor.blackColor;
            NSDictionary *ta = @{NSForegroundColorAttributeName: txt, NSFontAttributeName: fnt};
            for (NSNumber *s in @[@(UIControlStateNormal), @(UIControlStateSelected), @(UIControlStateHighlighted), @(UIControlStateSelected | UIControlStateHighlighted)])
                [seg setTitleTextAttributes:ta forState:s.unsignedIntegerValue];
        }
    }
    // Track: nothing in dark mode, a faint grey in light mode so the switch reads.
    static UIColor *track;
    if (!track) track = Dyn([UIColor colorWithWhite:0 alpha:0.07], [UIColor colorWithWhite:1 alpha:0.12]);
    if (seg.backgroundColor != track) seg.backgroundColor = track;
    // UISegmentedControl resets its corners on layout, so this runs every time.
    if (seg.layer.cornerRadius != h / 2) seg.layer.cornerRadius = h / 2;
    if (seg.layer.borderWidth != 0) seg.layer.borderWidth = 0;
    if (!seg.clipsToBounds) seg.clipsToBounds = YES;
    for (UIView *s in seg.subviews) {
        // UISegment (each title) is itself an image view: never treat it as a background.
        if ([NSStringFromClass([s class]) isEqualToString:@"UISegment"]) { if (s.alpha != 1) s.alpha = 1; continue; }
        if (![s isKindOfClass:[UIImageView class]]) {
            if (s.backgroundColor && CGColorGetAlpha(s.backgroundColor.CGColor) > 0.01 && ![s isKindOfClass:[UILabel class]]) s.backgroundColor = UIColor.clearColor;
            continue;
        }
        CGRect f = s.frame;
        if (f.size.width <= 2) { if (!s.hidden) s.hidden = YES; continue; }                       // dividers
        if (f.size.width >= seg.bounds.size.width - 4) { if (s.alpha != 0) s.alpha = 0; continue; } // Apple's gray background
        if (!CGAffineTransformIsIdentity(s.transform) && ![s.layer animationForKey:@"wx"]) s.transform = CGAffineTransformIdentity;   // undo 1.0.24
        if (f.size.height > 10 && seg.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark) {
            // Only the pill under the selected half is the selection; light mode also
            // gives each half its own background view, which stays see-through.
            CGFloat segW = seg.numberOfSegments ? seg.bounds.size.width / seg.numberOfSegments : seg.bounds.size.width;
            NSInteger idx = (NSInteger)floor(CGRectGetMidX(f) / MAX(1, segW));
            BOOL selected = idx == seg.selectedSegmentIndex;
            UIImageView *iv = (UIImageView *)s;
            if (!selected) { if (iv.alpha != 0) iv.alpha = 0; continue; }
            if (iv.alpha != 1) iv.alpha = 1;
            CGFloat bh = s.bounds.size.height;
            if (s.layer.cornerRadius != bh / 2) { s.layer.cornerRadius = bh / 2; s.layer.cornerCurve = kCACornerCurveContinuous; s.clipsToBounds = YES; }
            // Plain fill instead of Apple's pill image: white pill in light mode, dark in dark.
            if (iv.image) iv.image = nil;
            static UIColor *fill;
            if (!fill) fill = Dyn([UIColor colorWithWhite:1 alpha:0.98], [UIColor colorWithWhite:1 alpha:0.24]);
            if (iv.backgroundColor != fill) iv.backgroundColor = fill;
            if (iv.layer.shadowOpacity != 0) iv.layer.shadowOpacity = 0;
        }
    }
    for (NSUInteger i = 0; i < seg.numberOfSegments; i++)
        if ([[seg titleForSegmentAtIndex:i] isEqualToString:@"Your Library"]) [seg setTitle:@"Library" forSegmentAtIndex:i];
}
static void StyleSearchBar(UISearchBar *sb) {
    static BOOL busy;
    if (busy || !sb.window) return;
    busy = YES;
    @try {
        // Field: Apple's height, as a glass capsule.
        UISearchTextField *tf = sb.searchTextField;
        if (tf.borderStyle != UITextBorderStyleNone) tf.borderStyle = UITextBorderStyleNone;
        // iOS 26: a taller field (46pt). A clear background image of that height
        // sets UIKit's field height; our glass fill and rim draw the look.
        static char kTall;
        if (!objc_getAssociatedObject(sb, &kTall)) {
            objc_setAssociatedObject(sb, &kTall, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(1, 46)];
            UIImage *clear = [[r imageWithActions:^(__unused UIGraphicsImageRendererContext *c) {}] resizableImageWithCapInsets:UIEdgeInsetsZero];
            [sb setSearchFieldBackgroundImage:clear forState:UIControlStateNormal];
            objc_setAssociatedObject(tf, &kTallField, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            [sb setNeedsLayout];
        }
        static char kFillSet;
        {
            BOOL light = tf.traitCollection.userInterfaceStyle != UIUserInterfaceStyleDark;
            UIColor *rim = light ? [UIColor colorWithWhite:0 alpha:0.10] : [UIColor colorWithWhite:1 alpha:0.16];
            if (!CGColorEqualToColor(tf.layer.borderColor, rim.CGColor)) tf.layer.borderColor = rim.CGColor;
        }
        if (!objc_getAssociatedObject(tf, &kFillSet)) { objc_setAssociatedObject(tf, &kFillSet, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); tf.backgroundColor = GlassFill(); }
        CGFloat h = tf.bounds.size.height;
        if (h > 0 && tf.layer.cornerRadius != h / 2) {
            tf.layer.cornerRadius = h / 2; tf.layer.cornerCurve = kCACornerCurveContinuous; tf.clipsToBounds = YES;
            tf.layer.borderWidth = 0.75; tf.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.16].CGColor;
            [tf addTarget:[MPSegBounce shared] action:@selector(searchTapped:) forControlEvents:UIControlEventEditingDidBegin];
        }
        MPGlassAny(tf);
        // "Apple Music | Library" scope bar: small glass capsule.
        NSMutableArray *st = [NSMutableArray arrayWithObject:sb];
        int g = 0;
        while (st.count && g++ < 120) {
            UIView *v = st.lastObject; [st removeLastObject];
            if ([v isKindOfClass:[UISegmentedControl class]]) { StyleSegment((UISegmentedControl *)v); continue; }
            [st addObjectsFromArray:v.subviews];
        }
        // Cancel -> round glass X.
        UIButton *cancel = nil;
        @try { cancel = [sb valueForKey:@"cancelButton"]; } @catch (__unused id e) {}
        if ([cancel isKindOfClass:[UIButton class]]) {
            if ([cancel currentTitle].length) [cancel setTitle:@"" forState:UIControlStateNormal];
            if (![cancel imageForState:UIControlStateNormal])
                [cancel setImage:[UIImage systemImageNamed:@"xmark" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightMedium]] forState:UIControlStateNormal];
            // Music's own xmark is hidden (UIKit keeps moving it); ours sits in the
            // middle of the disc, and the disc sits level with the field's middle.
            if (![cancel.tintColor isEqual:UIColor.clearColor]) cancel.tintColor = UIColor.clearColor;
            UIView *disc = [cancel viewWithTag:XDISC_TAG];
            if (!disc) {
                disc = [UIView new];
                disc.tag = XDISC_TAG; disc.userInteractionEnabled = NO;
                disc.backgroundColor = GlassFill();
                disc.layer.borderWidth = 0.75; disc.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.16].CGColor;
                UIImageView *x = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"xmark" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightMedium]]];
                x.tag = 7; x.contentMode = UIViewContentModeCenter; x.tintColor = GlassIcon();
                x.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
                [disc addSubview:x];
                [cancel insertSubview:disc atIndex:0];
                // Same jelly press as the bottom circles.
                UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[MPCollapse shared] action:@selector(jelly:)];
                lp.minimumPressDuration = 0; lp.cancelsTouchesInView = NO;
                lp.delegate = (id<UIGestureRecognizerDelegate>)[MPCollapse shared];
                [cancel addGestureRecognizer:lp];
            }
            CGFloat D = 46;
            CGPoint ic = cancel.imageView ? cancel.imageView.center : CGPointMake(CGRectGetMidX(cancel.bounds), CGRectGetMidY(cancel.bounds));
            CGFloat cy = ic.y;
            if (tf.window) cy = [tf convertPoint:CGPointMake(0, tf.bounds.size.height / 2) toView:cancel].y;
            if (fabs(cy - ic.y) > 30) cy = ic.y;
            CGRect df = CGRectMake(round(ic.x - D / 2), round(cy - D / 2), D, D);
            // (not while it's being squished: that moves everything together)
            if (CGAffineTransformIsIdentity(cancel.transform) && !CGRectEqualToRect(disc.frame, df)) { disc.frame = df; disc.layer.cornerRadius = D / 2; [disc viewWithTag:7].frame = disc.bounds; }
            MPGlassAny(disc);
            [cancel sendSubviewToBack:disc];
            if (cancel.imageView) [cancel bringSubviewToFront:cancel.imageView];
        }
    } @catch (__unused id e) {}
    busy = NO;
}

// Music's account picture (from the Listen Now / Home bar) for the Search title.
static NSString *gAccountDebug = @"";
static UIView *AccountView(UIWindow *w, UIBarButtonItem **outItem) {
    UIViewController *root = w.rootViewController;
    UITabBarController *tbc = nil;
    NSMutableArray *q = [NSMutableArray arrayWithObject:root];
    int g = 0;
    while (q.count && g++ < 50 && !tbc) {
        UIViewController *v = q.firstObject; [q removeObjectAtIndex:0];
        if ([v isKindOfClass:[UITabBarController class]]) { tbc = (UITabBarController *)v; break; }
        [q addObjectsFromArray:v.childViewControllers];
    }
    NSMutableArray *vcs = [NSMutableArray array];
    NSMutableArray *todo = [NSMutableArray arrayWithArray:tbc.viewControllers ?: @[]];
    g = 0;
    while (todo.count && g++ < 200) {
        UIViewController *v = todo.firstObject; [todo removeObjectAtIndex:0];
        [vcs addObject:v];
        [todo addObjectsFromArray:v.childViewControllers];
    }
    NSMutableString *dbg = [NSMutableString string];
    for (UIViewController *v in vcs) {
        UINavigationItem *ni = v.navigationItem;
        UIView *acc = nil;
        for (NSString *k in @[@"_largeTitleAccessoryView", @"largeTitleAccessoryView", @"_largeTitleTrailingAccessoryView"]) {
            @try { id o = [ni valueForKey:k]; if ([o isKindOfClass:[UIView class]]) { acc = o; break; } } @catch (__unused id e) {}
        }
        if (acc) { if (outItem) *outItem = nil; gAccountDebug = [NSString stringWithFormat:@"acc %@", NSStringFromClass([acc class])]; return acc; }
        for (UIBarButtonItem *it in [ni.rightBarButtonItems arrayByAddingObjectsFromArray:ni.leftBarButtonItems ?: @[]]) {
            if (dbg.length < 60) [dbg appendFormat:@"%@ ", it.customView ? NSStringFromClass([it.customView class]) : @"img"];
            if (!it.customView && it.image && it.image.size.width >= 20) {
                if (outItem) *outItem = it;
                gAccountDebug = [NSString stringWithFormat:@"image item in %@", NSStringFromClass([v class])];
                return nil;
            }
            if (it.customView && ([NSStringFromClass([it.customView class]) localizedCaseInsensitiveContainsString:@"account"] || [NSStringFromClass([it.customView class]) localizedCaseInsensitiveContainsString:@"profile"] || [NSStringFromClass([it.customView class]) localizedCaseInsensitiveContainsString:@"avatar"])) {
                if (outItem) *outItem = it;
                gAccountDebug = [NSString stringWithFormat:@"item %@", NSStringFromClass([it.customView class])];
                return it.customView;
            }
        }
    }
    gAccountDebug = [NSString stringWithFormat:@"vcs=%lu items: %@", (unsigned long)vcs.count, dbg];
    return nil;
}
static UIImage *ImageInView(UIView *v) {
    if ([v isKindOfClass:[UIImageView class]] && ((UIImageView *)v).image && v.bounds.size.width >= 16) return ((UIImageView *)v).image;
    if ([v isKindOfClass:[UIButton class]] && [(UIButton *)v currentImage]) return [(UIButton *)v currentImage];
    for (UIView *s in v.subviews) { UIImage *i = ImageInView(s); if (i) return i; }
    return nil;
}
@interface MPAvatar : NSObject
+ (instancetype)shared;
@end
static __weak UIBarButtonItem *gAccountItem;
static __weak UIView *gAccountView;
@implementation MPAvatar
+ (instancetype)shared { static MPAvatar *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPAvatar new]; }); return t; }
- (void)tap:(UIButton *)b {
    UIBarButtonItem *it = gAccountItem;
    UIView *cv = it.customView ?: gAccountView;
    UIControl *c = [cv isKindOfClass:[UIControl class]] ? (UIControl *)cv : FirstControl(cv, 0);
    if (c) { Forward(c); return; }
    if (it.target && it.action) { ((void (*)(id, SEL, id))objc_msgSend)(it.target, it.action, it); }
}
@end
#define AVATAR_TAG 0x4D504156
static __weak UIButton *gAvatarBtn;
static void Wobble(UIView *v, CGFloat sx, CGFloat sy, CFTimeInterval delay);
static __weak UIButton *gEditBtn;
static void LiquidPop(UIView *b, BOOL show, CFTimeInterval delay) {
    if (!b) return;
    [b.layer removeAllAnimations];
    UIViewAnimationOptions o = UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction;
    if (!show) {
        // Squash wide, pinch into a drop, vanish upward.
        [UIView animateKeyframesWithDuration:0.36 delay:delay options:UIViewKeyframeAnimationOptionBeginFromCurrentState | UIViewKeyframeAnimationOptionCalculationModeCubic animations:^{
            [UIView addKeyframeWithRelativeStartTime:0 relativeDuration:0.3 animations:^{ b.transform = CGAffineTransformMakeScale(1.18, 0.82); }];
            [UIView addKeyframeWithRelativeStartTime:0.3 relativeDuration:0.35 animations:^{ b.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, -3), 0.7, 0.95); }];
            [UIView addKeyframeWithRelativeStartTime:0.65 relativeDuration:0.35 animations:^{ b.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, -8), 0.12, 0.2); b.alpha = 0; }];
        } completion:nil];
    } else {
        // Drop swells back into the circle and wobbles to rest.
        b.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, -8), 0.15, 0.25);
        [UIView animateWithDuration:0.14 delay:delay options:o animations:^{ b.alpha = 1; } completion:nil];
        [UIView animateWithDuration:0.62 delay:delay usingSpringWithDamping:0.5 initialSpringVelocity:0.9 options:o animations:^{
            b.transform = CGAffineTransformIdentity;
        } completion:nil];
        Wobble(b, 1.12, 0.88, 0.12 + delay);
    }
}
static BOOL RunAction(UIAction *a, id sender);
static __weak UIControl *gEditCtl;
static void Forward(UIControl *c);
static UIControl *HideMusicEdit(UINavigationBar *nb, BOOL *editingOut);
@interface MPEdit : NSObject
+ (instancetype)shared;
@end
static __weak UIBarButtonItem *gEditItem;
@implementation MPEdit
+ (instancetype)shared { static MPEdit *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPEdit new]; }); return t; }
- (void)tap:(UIButton *)b {
    Wobble(b, 1.15, 0.85, 0);
    UIControl *c = gEditCtl;
    if (c) {
        Forward(c);
        UINavigationBar *nb = (UINavigationBar *)b.superview;
        if ([nb isKindOfClass:[UINavigationBar class]]) {
            HideMusicEdit(nb, NULL);
            dispatch_async(dispatch_get_main_queue(), ^{ HideMusicEdit(nb, NULL); });
        }
        return;
    }
    UIBarButtonItem *it = gEditItem;
    if (it.target && it.action) { ((void (*)(id, SEL, id))objc_msgSend)(it.target, it.action, it); return; }
    if (it.primaryAction) { RunAction(it.primaryAction, b); }
}
@end
#define EDIT_TAG 0x4D504544
static char kEditSym;
static void InvisibleBarItem(UIBarButtonItem *it);
static UIControl *HideMusicEdit(UINavigationBar *nb, BOOL *editingOut) {
    UIControl *ctl = nil;
    BOOL editing = NO;
    NSMutableArray *st = [NSMutableArray arrayWithArray:nb.subviews];
    int g = 0;
    while (st.count && g++ < 300) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.tag == EDIT_TAG || v.tag == AVATAR_TAG || [NSStringFromClass([v class]) containsString:@"LargeTitle"]) continue;
        if ([v isKindOfClass:[UIControl class]]) {
            CGRect f = [v convertRect:v.bounds toView:nb];
            if (CGRectGetMidX(f) > nb.bounds.size.width * 0.6 && f.size.width < 120) {
                ctl = (UIControl *)v;
                if (!ctl.layer.mask) ctl.layer.mask = [CALayer layer];
                if (ctl.userInteractionEnabled) ctl.userInteractionEnabled = NO;
                NSMutableArray *s2 = [NSMutableArray arrayWithObject:v];
                int g2 = 0;
                while (s2.count && g2++ < 30) { UIView *x = s2.lastObject; [s2 removeLastObject]; if ([x isKindOfClass:[UILabel class]] && [((UILabel *)x).text isEqualToString:@"Done"]) editing = YES; [s2 addObjectsFromArray:x.subviews]; }
            }
            continue;
        }
        [st addObjectsFromArray:v.subviews];
    }
    if (editingOut) *editingOut = editing;
    return ctl;
}
static void LibraryEdit(UINavigationBar *nb, CGRect avatarFrame, BOOL avatarHidden, BOOL isLibrary) {
    UIButton *eb = (UIButton *)[nb viewWithTag:EDIT_TAG];
    if (!isLibrary) { eb.hidden = YES; return; }
    for (UIBarButtonItem *it in nb.topItem.rightBarButtonItems) if (!it.customView && ![it.tintColor isEqual:UIColor.clearColor]) InvisibleBarItem(it);
    BOOL editing = NO;
    UIControl *ctl = HideMusicEdit(nb, &editing);
    if (!ctl) { eb.hidden = YES; return; }
    gEditCtl = ctl;
    CGFloat D = avatarFrame.size.width;
    if (!eb) {
        eb = [UIButton buttonWithType:UIButtonTypeCustom];
        eb.tag = EDIT_TAG;
        UIView *disc = [UIView new];
        disc.tag = 1; disc.userInteractionEnabled = NO;
        disc.backgroundColor = GlassFillDyn();
        disc.layer.borderWidth = 0.75; disc.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
        disc.layer.cornerCurve = kCACornerCurveContinuous;
        [eb addSubview:disc];
        eb.tintColor = GlassIcon();
        [eb addTarget:[MPEdit shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
        [nb addSubview:eb];
    }
    NSString *sym = editing ? @"checkmark" : @"checklist";
    if (![objc_getAssociatedObject(eb, &kEditSym) isEqual:sym]) {
        objc_setAssociatedObject(eb, &kEditSym, sym, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        UIImage *img = [UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:15 weight:UIImageSymbolWeightSemibold]] ?: [UIImage systemImageNamed:@"list.bullet"];
        [UIView transitionWithView:eb duration:0.2 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{ [eb setImage:img forState:UIControlStateNormal]; } completion:nil];
    }
    UIView *disc = [eb viewWithTag:1];
    GlassEdge(disc);
    if (!CGRectEqualToRect(disc.frame, CGRectMake(0, 0, D, D))) { disc.frame = CGRectMake(0, 0, D, D); disc.layer.cornerRadius = D / 2; }
    MPGlassAny(disc);
    CGPoint c = CGPointMake(CGRectGetMinX(avatarFrame) - 10 - D / 2, CGRectGetMidY(avatarFrame));
    if (!CGRectEqualToRect(eb.bounds, CGRectMake(0, 0, D, D)) || !CGPointEqualToPoint(eb.center, c)) { eb.bounds = CGRectMake(0, 0, D, D); eb.center = c; }
    if (eb.imageView) [eb bringSubviewToFront:eb.imageView];
    if (nb.subviews.lastObject != eb) [nb bringSubviewToFront:eb];
    eb.hidden = avatarHidden;
    UIButton *av = gAvatarBtn;
    if (av && !eb.layer.animationKeys.count && fabs(eb.alpha - av.alpha) > 0.01 && !av.layer.animationKeys.count) eb.alpha = av.alpha;
    if (eb.layer.mask) eb.layer.mask = nil;
    if (!eb.userInteractionEnabled) eb.userInteractionEnabled = YES;
    gEditBtn = eb;
}
static void AvatarEval(void) {
    UIButton *b = gAvatarBtn;
    UIScrollView *list = gAvatarList;
    if (!b || !list.window) return;
    BOOL atTop = list.contentOffset.y <= -list.adjustedContentInset.top + 4;
    NSNumber *st = objc_getAssociatedObject(b, &gAvatarList);
    BOOL shown = !st || st.boolValue;
    if (atTop == shown) {
        // Settled but left invisible (an interrupted pop-away): put it back.
        if (shown && !b.layer.animationKeys.count && (b.alpha < 0.99 || !CGAffineTransformIsIdentity(b.transform))) {
            b.alpha = 1; b.transform = CGAffineTransformIdentity;
            UIButton *eb = gEditBtn;
            if (eb && !eb.layer.animationKeys.count) { eb.alpha = 1; eb.transform = CGAffineTransformIdentity; }
        }
        return;
    }
    objc_setAssociatedObject(b, &gAvatarList, @(atTop), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    LiquidPop(b, atTop, 0);
    UIButton *eb = gEditBtn;
    if (eb.window && eb.superview == b.superview) LiquidPop(eb, atTop, 0.05);
}
static __weak UISegmentedControl *gScopeSeg;
static __weak UISearchBar *gScopeBar;
static __weak UISearchController *gScopeSC;
static BOOL ViewShowing(UIView *v) {
    for (UIView *p = v; p; p = p.superview) if (p.hidden || p.alpha < 0.05) return NO;
    return v.window != nil && v.bounds.size.height > 4;
}
// Liquid glass (same glass as the bottom bar) that flows between the switch and the field.
static UIView *LiquidBlob(CGRect f, UIView *content) {
    UIView *b = [[UIView alloc] initWithFrame:f];
    b.userInteractionEnabled = NO;
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
    g.tag = 1; g.frame = b.bounds; g.clipsToBounds = YES;
    g.layer.cornerRadius = MIN(f.size.width, f.size.height) / 2; g.layer.cornerCurve = kCACornerCurveContinuous;
    g.layer.borderWidth = 0.75; g.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.22].CGColor;
    [b addSubview:g];
    MPGlassAny(g);
    if (content) {
        content.tag = 2; content.frame = b.bounds;
        content.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [g.contentView addSubview:content];
    }
    return b;
}
static void LiquidTo(UIView *b, CGRect f) {
    b.bounds = CGRectMake(0, 0, f.size.width, f.size.height);
    b.center = CGPointMake(CGRectGetMidX(f), CGRectGetMidY(f));
    UIView *g = [b viewWithTag:1];
    g.frame = b.bounds;
    g.layer.cornerRadius = MIN(f.size.width, f.size.height) / 2;
}
static void Wobble(UIView *v, CGFloat sx, CGFloat sy, CFTimeInterval delay) {
    CAKeyframeAnimation *kx = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.x"];
    kx.values = @[@1, @(sx), @(1 + (1 - sx) * 0.5), @(1 - (1 - sx) * 0.15), @1];
    CAKeyframeAnimation *ky = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale.y"];
    ky.values = @[@1, @(sy), @(1 + (1 - sy) * 0.5), @(1 - (1 - sy) * 0.15), @1];
    for (CAKeyframeAnimation *k in @[kx, ky]) {
        k.keyTimes = @[@0, @0.28, @0.55, @0.8, @1]; k.duration = 0.6;
        k.beginTime = CACurrentMediaTime() + delay;
        k.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    }
    [v.layer addAnimation:kx forKey:@"wx"]; [v.layer addAnimation:ky forKey:@"wy"];
}
static void ScopeEval(BOOL animated) {
    UISegmentedControl *seg = gScopeSeg;
    UIScrollView *list = gScopeList;
    UISearchBar *sb = gScopeBar;
    UIWindow *w = seg.window;
    if (!w || !list.window) return;
    // Only while actually searching (the switch isn't on the plain Search page).
    if (!gScopeSC.isActive) return;
    NSNumber *state = objc_getAssociatedObject(seg, &gScopeSeg);
    BOOL shown = !state || state.boolValue;
    if (shown && !ViewShowing(seg)) return;
    BOOL atTop = list.contentOffset.y <= -list.adjustedContentInset.top + 2;
    if (atTop == shown) return;
    objc_setAssociatedObject(seg, &gScopeSeg, @(atTop), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (!CGAffineTransformIsIdentity(seg.transform)) seg.transform = CGAffineTransformIdentity;

    static __weak UIView *live;
    [live removeFromSuperview];
    CGRect sf = [seg convertRect:seg.bounds toView:w];
    UISearchTextField *tf = sb.searchTextField;
    CGRect ff = [tf convertRect:tf.bounds toView:w];
    if (!animated) { seg.alpha = atTop ? 1 : 0; return; }
    UIViewAnimationOptions o = UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction;
    // The X (Cancel) button is where the glass goes and comes from.
    UIView *x = nil;
    @try { x = [sb valueForKey:@"cancelButton"]; } @catch (__unused id e) {}
    UIView *xd = [x viewWithTag:XDISC_TAG] ?: x;
    CGRect xf = xd.window ? [xd convertRect:xd.bounds toView:w] : CGRectMake(CGRectGetMaxX(ff) - 40, CGRectGetMinY(ff), 40, 40);
    CGFloat H = sf.size.height;
    CGPoint sc = CGPointMake(CGRectGetMidX(sf), CGRectGetMidY(sf)), xc = CGPointMake(CGRectGetMidX(xf), CGRectGetMidY(xf));
    CGPoint mid = CGPointMake((sc.x + xc.x) / 2, (sc.y + xc.y) / 2 + 6);
    CGFloat dist = hypot(xc.x - sc.x, xc.y - sc.y);
    CGRect stretch = CGRectMake(mid.x - dist * 0.32, mid.y - H * 0.32, dist * 0.64, H * 0.64);   // long drop in the middle
    CGRect drop = CGRectMake(xc.x - H * 0.36, xc.y - H * 0.36, H * 0.72, H * 0.72);               // small round drop at the X
    void (^xWobble)(CFTimeInterval) = ^(CFTimeInterval d) { if (xd) Wobble(xd, 1.18, 0.86, d); };

    if (!atTop) {
        UIView *snap = [seg snapshotViewAfterScreenUpdates:NO];
        UIView *b = LiquidBlob(sf, snap);
        [w addSubview:b];
        live = b;
        seg.alpha = 0;
        [UIView animateWithDuration:0.1 delay:0 options:o animations:^{ snap.alpha = 0; } completion:nil];
        // 1. pinches in, 2. stretches into a long drop half way, 3. rounds into a drop
        //    that lands in the X, which swallows it with a wobble.
        [UIView animateKeyframesWithDuration:0.38 delay:0 options:UIViewKeyframeAnimationOptionCalculationModeCubic | UIViewKeyframeAnimationOptionBeginFromCurrentState animations:^{
            [UIView addKeyframeWithRelativeStartTime:0 relativeDuration:0.22 animations:^{ LiquidTo(b, CGRectInset(sf, sf.size.width * 0.18, H * 0.04)); }];
            [UIView addKeyframeWithRelativeStartTime:0.22 relativeDuration:0.36 animations:^{ LiquidTo(b, stretch); }];
            [UIView addKeyframeWithRelativeStartTime:0.58 relativeDuration:0.30 animations:^{ LiquidTo(b, drop); }];
            [UIView addKeyframeWithRelativeStartTime:0.88 relativeDuration:0.12 animations:^{ LiquidTo(b, CGRectInset(drop, H * 0.2, H * 0.2)); b.alpha = 0; }];
        } completion:^(BOOL d) { [b removeFromSuperview]; }];
        xWobble(0.32);
    } else {
        UIView *snap = [seg snapshotViewAfterScreenUpdates:YES];
        UIView *b = LiquidBlob(CGRectInset(drop, H * 0.2, H * 0.2), snap);
        snap.alpha = 0; b.alpha = 0;
        [w addSubview:b];
        live = b;
        xWobble(0);
        // The X lets a drop go, it stretches back across and spreads into the switch.
        [UIView animateKeyframesWithDuration:0.4 delay:0 options:UIViewKeyframeAnimationOptionCalculationModeCubic | UIViewKeyframeAnimationOptionBeginFromCurrentState animations:^{
            [UIView addKeyframeWithRelativeStartTime:0 relativeDuration:0.14 animations:^{ b.alpha = 1; LiquidTo(b, drop); }];
            [UIView addKeyframeWithRelativeStartTime:0.14 relativeDuration:0.34 animations:^{ LiquidTo(b, stretch); }];
            [UIView addKeyframeWithRelativeStartTime:0.48 relativeDuration:0.30 animations:^{ LiquidTo(b, CGRectInset(sf, sf.size.width * 0.12, 0)); }];
            [UIView addKeyframeWithRelativeStartTime:0.78 relativeDuration:0.22 animations:^{ LiquidTo(b, sf); }];
        } completion:^(BOOL d) {
            Wobble(b, 1.05, 0.9, 0);
            [UIView animateWithDuration:0.12 delay:0 options:o animations:^{ seg.alpha = 1; b.alpha = 0; } completion:^(BOOL f) { [b removeFromSuperview]; }];
        }];
        [UIView animateWithDuration:0.14 delay:0.3 options:o animations:^{ snap.alpha = 1; } completion:nil];
    }
}
static void ScopeAutoHide(UISearchBar *sb, UINavigationBar *nb) {
    UISegmentedControl *seg = nil;
    NSMutableArray *st = [NSMutableArray arrayWithObject:sb];
    int g = 0;
    while (st.count && g++ < 120 && !seg) {
        UIView *v = st.lastObject; [st removeLastObject];
        if ([v isKindOfClass:[UISegmentedControl class]]) { seg = (UISegmentedControl *)v; break; }
        [st addObjectsFromArray:v.subviews];
    }
    if (!seg.window) return;
    UISearchController *sc = nb.topItem.searchController;
    UIView *page = sc.searchResultsController.view;
    if (!page.window || page.hidden || page.alpha < 0.01) {
        UIResponder *r = nb;
        while (r && ![r isKindOfClass:[UINavigationController class]]) r = r.nextResponder;
        page = ((UINavigationController *)r).topViewController.view;
    }
    UIScrollView *list = nil;
    NSMutableArray *s2 = [NSMutableArray arrayWithObject:page ?: seg.window];
    g = 0;
    while (s2.count && g++ < 400) {
        UIView *v = s2.firstObject; [s2 removeObjectAtIndex:0];
        if (v.hidden || v.alpha < 0.01) continue;
        if ([v isKindOfClass:[UIScrollView class]] && v.bounds.size.height > seg.window.bounds.size.height * 0.4 && ![sb isDescendantOfView:v]) {
            if (!list || v.bounds.size.height * v.bounds.size.width > list.bounds.size.height * list.bounds.size.width) list = (UIScrollView *)v;
            continue;
        }
        [s2 addObjectsFromArray:v.subviews];
    }
    gScopeSeg = seg; gScopeBar = sb; gScopeList = list; gScopeSC = sc;
    ScopeEval(YES);
    @try { PinsEval(list, sc, sb); } @catch (__unused id e) {}
}

static void SearchPage(UINavigationBar *nb) {
    BOOL isSearch = [nb.topItem.title isEqualToString:@"Search"];
    UISearchBar *bar = nb.topItem.searchController.searchBar;
    if (bar.window) { StyleSearchBar(bar); if (isSearch) ScopeAutoHide(bar, nb); }
    UIView *large = nil;
    for (UIView *s in nb.subviews) if ([NSStringFromClass([s class]) containsString:@"LargeTitle"]) large = s;
    UIView *av = [nb viewWithTag:AVATAR_TAG];
    // The account picture goes on the main page of Search, Library, Radio and Browse.
    NSString *pt = nb.topItem.title;
    UIResponder *nr = nb;
    while (nr && ![nr isKindOfClass:[UINavigationController class]]) nr = nr.nextResponder;
    UINavigationController *nav = (UINavigationController *)nr;
    BOOL avatarPage = pt && [@[@"Search", @"Library", @"Radio", @"Browse"] containsObject:pt] && nav.viewControllers.count <= 1;
    if (!avatarPage) { av.hidden = YES; [nb viewWithTag:0x4D504544].hidden = YES; return; }
    // The page's list (the picture fades as soon as it scrolls).
    {
        NSMutableArray *q = [NSMutableArray arrayWithObject:nav.topViewController.view ?: nb];
        int gq = 0;
        UIScrollView *found = nil;
        while (q.count && gq++ < 300 && !found) {
            UIView *v = q.firstObject; [q removeObjectAtIndex:0];
            if ([v isKindOfClass:[UIScrollView class]] && v.bounds.size.height > 300 && !v.hidden) { found = (UIScrollView *)v; break; }
            [q addObjectsFromArray:v.subviews];
        }
        if (found && gAvatarList != found) gAvatarList = found;
    }
    UILabel *title = nil;
    NSMutableArray *st = [NSMutableArray arrayWithObject:large ?: nb];
    int gd = 0;
    while (st.count && gd++ < 60) {
        UIView *v = st.lastObject; [st removeLastObject];
        if ([v isKindOfClass:[UILabel class]] && [((UILabel *)v).text isEqualToString:pt]) { title = (UILabel *)v; break; }
        [st addObjectsFromArray:v.subviews];
    }
    if (isSearch && title && fabs(title.transform.ty + 10) > 0.5) title.transform = CGAffineTransformMakeTranslation(0, -10);   // Search title a little higher
    // Account picture on the right.
    UIBarButtonItem *it = nil;
    UIView *accView = AccountView(nb.window, &it);
    gAccountItem = it; gAccountView = accView;
    UIImage *img = accView ? ImageInView(accView) : it.image;
    NSString *cache = [NSTemporaryDirectory() stringByAppendingPathComponent:@"musicpill_avatar.png"];
    static UIImage *cached;
    if (img) {
        // Remember it, so it's there right away next launch (Home's page isn't loaded yet then).
        if (img != cached) { cached = img; [UIImagePNGRepresentation(img) writeToFile:cache atomically:YES]; }
    } else {
        if (!cached) cached = [UIImage imageWithContentsOfFile:cache];
        img = cached;
        static BOOL triedLoad;
        if (!triedLoad) {
            triedLoad = YES;
            // Load Home's first page once so Music makes its account button (needed for taps).
            UIViewController *root = nb.window.rootViewController;
            NSMutableArray *q = [NSMutableArray arrayWithObject:root];
            int gq = 0;
            while (q.count && gq++ < 50) {
                UIViewController *v = q.firstObject; [q removeObjectAtIndex:0];
                if ([v isKindOfClass:[UITabBarController class]]) {
                    UIViewController *first = ((UITabBarController *)v).viewControllers.firstObject;
                    if ([first isKindOfClass:[UINavigationController class]]) first = ((UINavigationController *)first).viewControllers.firstObject;
                    @try { [first loadViewIfNeeded]; } @catch (__unused id e) {}
                    break;
                }
                [q addObjectsFromArray:v.childViewControllers];
            }
        }
    }
    if (large && img) {
        // Lives in the bar itself: the big-title strip cut off its top half.
        UIButton *b = (UIButton *)[nb viewWithTag:AVATAR_TAG];
        if (b && b.superview != nb) { [b removeFromSuperview]; b = nil; }
        if (!b) {
            b = [UIButton buttonWithType:UIButtonTypeCustom];
            b.tag = AVATAR_TAG;
            b.clipsToBounds = YES;
            b.layer.borderWidth = 1.5; b.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.25].CGColor;
            b.imageView.contentMode = UIViewContentModeScaleAspectFill;
            [b addTarget:[MPAvatar shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
            [nb addSubview:b];
        }
        // The picture is its own image view filling the circle (a button's image view
        // got resized / cleared by UIKit after other pages opened).
        if ([b imageForState:UIControlStateNormal]) [b setImage:nil forState:UIControlStateNormal];
        UIImageView *pic = (UIImageView *)[b viewWithTag:7];
        if (![pic isKindOfClass:[UIImageView class]]) {
            pic = [UIImageView new]; pic.tag = 7; pic.userInteractionEnabled = NO;
            pic.contentMode = UIViewContentModeScaleAspectFill; pic.clipsToBounds = YES;
            [b addSubview:pic];
        }
        if (pic.image != img) pic.image = img;
        CGFloat D = 38;
        // Level with the title's resting spot, same size always (no stretching on pull-down).
        CGRect tf = title ? [title convertRect:title.bounds toView:nb] : [large convertRect:large.bounds toView:nb];
        CGFloat cy = round(CGRectGetMinY(tf) + MIN(tf.size.height, 41) / 2);
        CGRect f = CGRectMake(nb.bounds.size.width - 18 - D, round(cy - D / 2), D, D);
        if (!CGRectEqualToRect(b.bounds, CGRectMake(0, 0, D, D)) || !CGPointEqualToPoint(b.center, CGPointMake(CGRectGetMidX(f), CGRectGetMidY(f)))) {
            b.bounds = CGRectMake(0, 0, D, D); b.center = CGPointMake(CGRectGetMidX(f), CGRectGetMidY(f)); b.layer.cornerRadius = D / 2;
        }
        if (!CGRectEqualToRect(pic.frame, b.bounds)) pic.frame = b.bounds;
        // Undo anything that took it for one of Music's buttons (it got masked out).
        if (b.layer.mask) b.layer.mask = nil;
        if (!b.userInteractionEnabled) b.userInteractionEnabled = YES;
        if (pic.hidden || pic.alpha < 1) { pic.hidden = NO; pic.alpha = 1; }
        if (nb.subviews.lastObject != b && b.superview == nb) [nb bringSubviewToFront:b];

        gAvatarBtn = b;
        UISearchController *asc = nb.topItem.searchController;
        CGRect fw = [nb convertRect:f toView:nil];
        b.hidden = large.hidden || large.alpha < 0.5 || asc.isActive || CGRectGetMinY(fw) < nb.window.safeAreaInsets.top;
        @try { LibraryEdit(nb, f, b.hidden, [pt isEqualToString:@"Library"]); } @catch (__unused id e) {}
        // Re-check every tick: opening a page scrolls the list behind the scenes and
        // coming back doesn't always report a scroll, which left the picture popped away.
        if (!b.hidden) { @try { AvatarEval(); } @catch (__unused id e) {} }
    }
    if (!isSearch) {
        UIButton *ab = gAvatarBtn;
        gSearchDebug = [NSString stringWithFormat:@"%@ avatar=%d btn=%d hid=%d a=%.2f t=%.2f pic=%d", pt, img != nil, ab != nil, ab.hidden, ab.alpha, ab.transform.a, ((UIImageView *)[ab viewWithTag:7]).image != nil];
        return;
    }
    // "Browse Categories" goes, category cards get iOS 26 rounding.
    UIResponder *r = nb;
    while (r && ![r isKindOfClass:[UINavigationController class]]) r = r.nextResponder;
    UIView *page = ((UINavigationController *)r).topViewController.view;
    int cards = 0;
    if (page) {
        NSMutableArray *s2 = [NSMutableArray arrayWithObject:page];
        int g2 = 0;
        while (s2.count && g2++ < 2500) {
            UIView *v = s2.lastObject; [s2 removeLastObject];
            if ([v isKindOfClass:[UILabel class]]) {
                if ([((UILabel *)v).text isEqualToString:@"Browse Categories"]) MaskOut(v);
                continue;
            }
            if ([v isKindOfClass:[UICollectionViewCell class]] && v.bounds.size.width > 120 && v.bounds.size.height > 80) {
                UIView *cv = ((UICollectionViewCell *)v).contentView;
                if (cv.layer.cornerRadius != 22) { cv.layer.cornerRadius = 22; cv.layer.cornerCurve = kCACornerCurveContinuous; cv.clipsToBounds = YES; }
                for (UIView *s in cv.subviews) if (s.layer.cornerRadius > 0 && s.layer.cornerRadius < 22) { s.layer.cornerRadius = 22; s.layer.cornerCurve = kCACornerCurveContinuous; }
                cards++;
                continue;
            }
            [s2 addObjectsFromArray:v.subviews];
        }
    }
    gSearchDebug = [NSString stringWithFormat:@"title=%d avatar=%d(%@) cards=%d", title != nil, img != nil, gAccountDebug, cards];
}

static void NavTick(UINavigationBar *nb) {
    if (!nb || !nb.window) return;
    if (!gNavGlass) { RemoveGlass(nb, 0); gNavDebug = @"off"; return; }
    @try { SearchPage(nb); } @catch (__unused id e) {}
    static char kTintSet;
    if (!objc_getAssociatedObject(nb, &kTintSet)) { objc_setAssociatedObject(nb, &kTintSet, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); nb.tintColor = GlassIcon(); }
    // No gray bar background and no small centered title (e.g. "Library") when
    // scrolled; the big title in the page stays.
    for (UIView *s in nb.subviews) {
        if ([NSStringFromClass([s class]) containsString:@"BarBackground"] && !s.layer.mask) s.layer.mask = [CALayer layer];
    }
    NSString *title = nb.topItem.title;
    if (title.length) {
        NSMutableArray *st = [NSMutableArray arrayWithArray:nb.subviews];
        int gd = 0;
        while (st.count && gd++ < 200) {
            UIView *v = st.lastObject; [st removeLastObject];
            if ([NSStringFromClass([v class]) containsString:@"LargeTitle"]) continue;
            if ([v isKindOfClass:[UILabel class]] && [((UILabel *)v).text isEqualToString:title]) { if (!v.layer.mask) v.layer.mask = [CALayer layer]; continue; }
            [st addObjectsFromArray:v.subviews];
        }
    }

    NSMutableArray *buttons = [NSMutableArray array];
    CollectBarButtons(nb, 0, buttons);
    CGFloat mid = nb.bounds.size.width / 2;
    const CGFloat H = 34;          // iOS 26 top buttons are ~34pt
    const CGFloat edge = 12;       // keep circles off the screen edge
    NSMutableArray *right = [NSMutableArray array];
    for (UIView *b in buttons) {
        ClearCircles(b, 0);
        UIView *g = GlyphIn(b, 0);
        CGRect inNav = [(g ?: b) convertRect:(g ?: b).bounds toView:nb];
        if (CGRectGetMidX(inNav) < mid) {
            if (!g) continue;
            if (gAlbum) {
                // The big floating circle (FloatTick) is the only glass on back.
                for (UIView *s in [g.superview.subviews copy]) if (s.tag == NAVGLASS_TAG) [s removeFromSuperview];
                continue;
            }
            // Nudge the back button right so its circle doesn't hit the edge.
            CGFloat untransformedMid = CGRectGetMidX(inNav) - b.transform.tx;
            CGFloat tx = MAX(0, round(edge + H / 2 - untransformedMid));
            if (b.transform.tx != tx) b.transform = CGAffineTransformMakeTranslation(tx, 0);
            CGRect r = g.frame;
            SetFrameIfNew(GlassBelow(g), CGRectMake(round(CGRectGetMidX(r) - H / 2), round(CGRectGetMidY(r) - H / 2), H, H), H / 2);
        } else {
            [right addObject:b];
        }
    }
    [right sortUsingComparator:^NSComparisonResult(UIView *a, UIView *b) {
        CGFloat x = CGRectGetMinX([a convertRect:a.bounds toView:nb]), y = CGRectGetMinX([b convertRect:b.bounds toView:nb]);
        return x < y ? NSOrderedAscending : (x > y ? NSOrderedDescending : NSOrderedSame);
    }];
    // Leftmost of 2+ right-hand buttons is the add/download/checkmark slot.
    if (right.count >= 2) gSlotView = right.firstObject;
    else if (gSlotView && ![gSlotView isDescendantOfView:nb] && gSlotView.window) {}   // floating album button (FloatTick)
    else gSlotView = nil;
    if (gPortalLive && right.count >= 2) [right removeObjectAtIndex:0]; // shown in the album row instead

    UIView *host = nil, *single = nil;
    if (right.count == 1) { single = GlyphIn(right.firstObject, 0); host = single.superview; }
    else if (right.count > 1) {
        host = [right.firstObject superview];
        for (UIView *b in right) while (host && ![b isDescendantOfView:host]) host = host.superview;
    }
    UIView *old = gRightHost;
    if (old && old != host) for (UIView *s in [old.subviews copy]) if (s.tag == NAVGLASS_TAG) [s removeFromSuperview];
    gRightHost = host;
    if (single) {
        CGRect r = single.frame;
        CGFloat w = MAX(H, r.size.width + 16);
        SetFrameIfNew(GlassBelow(single), CGRectMake(round(CGRectGetMidX(r) - w / 2), round(CGRectGetMidY(r) - H / 2), round(w), H), H / 2);
    } else if (host) {
        CGRect u = CGRectNull;
        for (UIView *b in right) {
            UIView *g = GlyphIn(b, 0) ?: b;
            u = CGRectUnion(u, [g convertRect:g.bounds toView:host]);
        }
        CGFloat w = MAX(H, u.size.width + 28);
        SetFrameIfNew(GlassIn(host), CGRectMake(round(CGRectGetMidX(u) - w / 2), round(CGRectGetMidY(u) - H / 2), round(w), H), H / 2);
    }
    gNavDebug = [NSString stringWithFormat:@"%lu buttons, %lu right, slot=%d", (unsigned long)buttons.count, (unsigned long)right.count, gSlotView != nil];
}

#pragma mark - album page floating buttons

static const void *kFloatGlass = &kFloatGlass;
@interface MPFloatJelly : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end
@implementation MPFloatJelly
+ (instancetype)shared { static MPFloatJelly *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPFloatJelly new]; }); return t; }
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)a shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)b { return YES; }
- (void)press:(UILongPressGestureRecognizer *)g {
    UIView *glass = objc_getAssociatedObject(g.view, kFloatGlass);
    if (!glass) return;
    UIViewAnimationOptions o = UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState;
    if (g.state == UIGestureRecognizerStateBegan) {
        [UIView animateWithDuration:0.35 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.8 options:o animations:^{ glass.transform = CGAffineTransformMakeScale(1.18, 1.18); } completion:nil];
    } else if (g.state == UIGestureRecognizerStateChanged) {
        CGPoint p = [g locationInView:glass];
        CGFloat ox = tanh((p.x - glass.bounds.size.width / 2) / 40) * 7, oy = tanh((p.y - glass.bounds.size.height / 2) / 40) * 7;
        [UIView animateWithDuration:0.18 delay:0 options:o animations:^{
            glass.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(ox, oy), 1.18 + fabs(ox) * 0.01, 1.18 + fabs(oy) * 0.01);
        } completion:nil];
    } else if (g.state >= UIGestureRecognizerStateEnded) {
        [UIView animateWithDuration:0.7 delay:0 usingSpringWithDamping:0.38 initialSpringVelocity:0.9 options:o animations:^{ glass.transform = CGAffineTransformIdentity; } completion:nil];
    }
}
@end

static void AttachJelly(UIView *c, UIView *glass) {
    objc_setAssociatedObject(c, kFloatGlass, glass, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (objc_getAssociatedObject(c, kSwipeAdded)) return;
    objc_setAssociatedObject(c, kSwipeAdded, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[MPFloatJelly shared] action:@selector(press:)];
    lp.minimumPressDuration = 0; lp.cancelsTouchesInView = NO; lp.delaysTouchesEnded = NO;
    lp.delegate = [MPFloatJelly shared];
    [c addGestureRecognizer:lp];
}

// Music's own gray circle on a top button goes away; the glyph stays (white).
static const void *kNoEffect = &kNoEffect;
static void StripMusicCircle(UIView *c) {
    ClearCircles(c, 0);
    // 1.13: any other backdrop Music (or a glass tweak) leaves behind the ••• (showed as a faint square in our capsule)
    {
        NSMutableArray *st = [NSMutableArray arrayWithArray:c.subviews]; int g = 0;
        while (st.count && g++ < 200) {
            UIView *s = st.lastObject; [st removeLastObject];
            if ([s isKindOfClass:[UIImageView class]] || [s isKindOfClass:[UILabel class]] || s.tag == NAVGLASS_TAG) continue;
            if (s.backgroundColor && CGColorGetAlpha(s.backgroundColor.CGColor) > 0.01 && s.bounds.size.width >= 16 && s.bounds.size.width <= 80) {
                objc_setAssociatedObject(s, kClearedBG, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); s.backgroundColor = UIColor.clearColor;
            }
            if (s.layer.backgroundColor && CGColorGetAlpha(s.layer.backgroundColor) > 0.01 && s.bounds.size.width <= 80) s.layer.backgroundColor = nil;
            NSString *cn = NSStringFromClass(s.class);
            if (([cn containsString:@"Backdrop"] || [cn containsString:@"Glass"] || [cn containsString:@"Material"]) && !GlyphIn(s, 0) && s.alpha > 0) s.alpha = 0;
            for (CALayer *l in s.layer.sublayers) if ([NSStringFromClass(l.class) containsString:@"Backdrop"] && !l.hidden) l.hidden = YES;
            [st addObjectsFromArray:s.subviews];
        }
        for (CALayer *l in c.layer.sublayers) if ([NSStringFromClass(l.class) containsString:@"Backdrop"] && !l.hidden) l.hidden = YES;
    }
    if (c.backgroundColor && CGColorGetAlpha(c.backgroundColor.CGColor) > 0.01) { objc_setAssociatedObject(c, kClearedBG, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); c.backgroundColor = UIColor.clearColor; }
    NSMutableArray *stack = [NSMutableArray arrayWithArray:c.subviews];
    int guard = 0;
    while (stack.count && guard++ < 200) {
        UIView *s = stack.lastObject; [stack removeLastObject];
        if ([s isKindOfClass:[UIVisualEffectView class]]) {
            UIVisualEffectView *ev = (UIVisualEffectView *)s;
            if (ev.layer.mask) ev.layer.mask = nil;       // 1.0.3 masked it, which hid the glyph inside
            if (ev.effect) { ev.effect = nil; objc_setAssociatedObject(ev, kNoEffect, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        }
        [stack addObjectsFromArray:s.subviews];
    }
    if (!objc_getAssociatedObject(c, kNoEffect)) { objc_setAssociatedObject(c, kNoEffect, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); c.tintColor = GlassIcon(); }
}

static UIView *FloatGlassIn(id owner, UIView *host, UIView *below, const void *key) {
    UIView *g = objc_getAssociatedObject(owner, key);
    if (!g || g.superview != host) {
        [g removeFromSuperview];
        // Same look whatever scrolls under it (a blur turned smeary over artwork).
        UIView *e = [UIView new];
        e.backgroundColor = GlassFillDyn();
        e.userInteractionEnabled = NO; e.clipsToBounds = YES;
        e.layer.cornerCurve = kCACornerCurveContinuous;
        e.layer.borderWidth = 0.75; e.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
        e.tag = FLOATGLASS_TAG;
        g = e;
        objc_setAssociatedObject(owner, key, g, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    NSUInteger gi = [host.subviews indexOfObject:g], bi = [host.subviews indexOfObject:below];
    if (bi != NSNotFound && (gi == NSNotFound || gi > bi)) [host insertSubview:g belowSubview:below];
    return g;
}

static CGPoint GlyphCenter(UIView *c, UIView *host) {
    UIView *glyph = GlyphIn(c, 0);
    if (glyph) return [glyph convertPoint:CGPointMake(CGRectGetMidX(glyph.bounds), CGRectGetMidY(glyph.bounds)) toView:host];
    return [c.superview convertPoint:c.center toView:host];
}

static void SetGlassFrame(UIView *g, CGRect f) {
    if (CGAffineTransformIsIdentity(g.transform) && !CGRectEqualToRect(g.frame, f)) g.frame = f;
    if (g.layer.cornerRadius != f.size.height / 2) g.layer.cornerRadius = f.size.height / 2;
    GlassEdge(g);
}

static const void *kBackGlass = &kBackGlass, *kPairGlass = &kPairGlass;
static void GlassCircleFor(UIControl *c, CGFloat D) {
    if (!c || !c.superview) return;
    UIView *host = c.superview;
    UIView *g = FloatGlassIn(c, host, c, kBackGlass);
    AttachJelly(c, g);
    StripMusicCircle(c);
    CGPoint ctr = GlyphCenter(c, host);
    SetGlassFrame(g, CGRectMake(round(ctr.x - D / 2), round(ctr.y - D / 2), D, D));
    g.hidden = c.hidden || c.alpha < 0.01;
}

// Share + ••• share one glass capsule, like iOS 26.
static __weak UIView *gMoreBtn;
// ---- Music's ••• menu, built off-screen so its actions can be run directly ----
static NSString *MenuKind(UIMenuElement *e);
static UIAction *FindKind(NSArray *kids, NSArray *kinds) {
    for (UIMenuElement *e in kids) {
        if ([e isKindOfClass:[UIMenu class]]) { UIAction *a = FindKind(((UIMenu *)e).children, kinds); if (a) return a; continue; }
        if (![e isKindOfClass:[UIAction class]]) continue;
        NSString *k = MenuKind(e);
        if (k && [kinds containsObject:k]) return (UIAction *)e;
        if ([kinds containsObject:@"share"] && [e.title.lowercaseString hasPrefix:@"share"] && ![e.title.lowercaseString containsString:@"shareplay"] && ![e.title.lowercaseString containsString:@"lyric"]) return (UIAction *)e;
    }
    return nil;
}
static UIContextMenuInteraction *MenuInteractionNear(UIView *v) {
    NSMutableArray *stack = [NSMutableArray arrayWithObject:v];
    int guard = 0;
    while (stack.count && guard++ < 60) {
        UIView *s = stack.lastObject; [stack removeLastObject];
        for (id i in s.interactions) if ([i isKindOfClass:[UIContextMenuInteraction class]]) return i;
        [stack addObjectsFromArray:s.subviews];
    }
    for (UIView *p = v.superview; p && guard++ < 70; p = p.superview)
        for (id i in p.interactions) if ([i isKindOfClass:[UIContextMenuInteraction class]] && p.bounds.size.width < 80) return i;
    return nil;
}
static UIMenu *MenuOf(UIView *more, UIContextMenuInteraction **outMi) {
    if (!more) return nil;
    UIMenu *menu = nil;
    UIControl *ctl = [more isKindOfClass:[UIControl class]] ? (UIControl *)more : nil;
    if ([ctl isKindOfClass:[UIButton class]]) menu = ((UIButton *)ctl).menu;
    UIContextMenuInteraction *mi = MenuInteractionNear(more);
    if (outMi) *outMi = mi;
    if (!menu && mi && [mi.delegate respondsToSelector:@selector(contextMenuInteraction:configurationForMenuAtLocation:)]) {
        @try {
            CGPoint loc = [more convertPoint:CGPointMake(CGRectGetMidX(more.bounds), CGRectGetMidY(more.bounds)) toView:mi.view];
            UIContextMenuConfiguration *cfg = [mi.delegate contextMenuInteraction:mi configurationForMenuAtLocation:loc];
            UIContextMenuActionProvider prov = nil;
            @try { prov = [cfg valueForKey:@"actionProvider"]; } @catch (__unused id e) {}
            if (prov) menu = prov(@[]);
        } @catch (__unused id e) {}
    }
    return menu;
}
static BOOL RunAction(UIAction *a, id sender) {
    if (!a) return NO;
    @try {
        SEL perf = NSSelectorFromString(@"performWithSender:target:");
        if ([a respondsToSelector:perf]) { ((void (*)(id, SEL, id, id))objc_msgSend)(a, perf, sender, nil); return YES; }
        void (^h)(UIAction *) = [a valueForKey:@"handler"];
        if (h) { h(a); return YES; }
    } @catch (__unused id e) {}
    return NO;
}
static void OpenMenu(UIView *more, UIContextMenuInteraction *mi) {
    SEL pres = NSSelectorFromString(@"_presentMenuAtLocation:");
    if (mi && [mi respondsToSelector:pres]) {
        CGPoint loc = [more convertPoint:CGPointMake(CGRectGetMidX(more.bounds), CGRectGetMidY(more.bounds)) toView:mi.view];
        ((void (*)(id, SEL, CGPoint))objc_msgSend)(mi, pres, loc);
    } else if ([more isKindOfClass:[UIControl class]]) [(UIControl *)more sendActionsForControlEvents:UIControlEventTouchUpInside];
}

static __weak UIView *gMoreBtn;
static NSString *gShareDebug = @"-";
@interface MPShare : NSObject
+ (instancetype)shared;
- (void)tap:(UIButton *)b;
@end
@implementation MPShare
+ (instancetype)shared { static MPShare *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPShare new]; }); return t; }
- (void)tap:(UIButton *)b {
    UIView *more = gMoreBtn;
    if (!more) { gShareDebug = @"tap, no ••• button"; return; }
    UIContextMenuInteraction *mi = nil;
    UIMenu *menu = MenuOf(more, &mi);
    UIAction *a = FindKind(menu.children, @[@"share"]);
    gShareDebug = [NSString stringWithFormat:@"tap menu=%lu mi=%d share=%@", (unsigned long)menu.children.count, mi != nil, a.title];
    if (RunAction(a, b ?: more)) return;
    OpenMenu(more, mi);   // fallback: the ••• menu (Share is in it)
}
@end

// Moves a Music button sideways so its icon sits at a fixed x on screen. Skipped
// while the page is sliding in or out (big offsets), so pushes still look right.
// Only the icon of a Music button shows (its own gray circle is cut away), so
// moving the icon never leaves Music's circle behind.
static void GlyphOnly(UIView *c) {
    UIView *g = GlyphIn(c, 0);
    if (!g) return;
    CGRect r = CGRectInset([g convertRect:g.bounds toView:c], -8, -8);
    CALayer *m = c.layer.mask;
    if (!m || ![m.name isEqualToString:@"mp.glyphonly"]) {
        m = [CALayer layer];
        m.name = @"mp.glyphonly";
        m.backgroundColor = UIColor.blackColor.CGColor;
        c.layer.mask = m;
    }
    if (!CGRectEqualToRect(m.frame, r)) { [CATransaction begin]; [CATransaction setDisableActions:YES]; m.frame = r; [CATransaction commit]; }
}
#define TOPDY 8.0   // our top buttons sit a bit lower than Music's
static void AlignGlyph(UIView *c, CGFloat targetX, CGFloat scale, CGFloat dy) {
    UIView *g = GlyphIn(c, 0);
    if (!g || !c.window) return;
    CGFloat vis = GlyphCenter(c, nil).x;
    CGFloat untrans = vis - g.transform.tx;
    CGFloat tx = round(targetX - untrans);
    if (fabs(tx) > 45) return;   // page is sliding in/out: leave it
    if (fabs(g.transform.tx - tx) > 0.5 || fabs(g.transform.a - scale) > 0.01 || fabs(g.transform.ty - dy) > 0.5)
        g.transform = CGAffineTransformMake(scale, 0, 0, scale, tx, dy);
}

#define TOPBTN 46.0
#define TOPMARGIN 18.0
#define PAIRW 117.0
static const void *kShareBtn = &kShareBtn;
// Share + ••• share one glass capsule, like iOS 26 (album and artist pages).
@interface MPWeakBox : NSObject
@property (nonatomic, weak) id obj;
@end
@implementation MPWeakBox
@end
static NSHashTable *gShareBtns;   // every share button made (they live outside their page)
static const void *kShareOwner = &kShareOwner;
static void PlaceSharePair(UIView *more) {
    // Share buttons whose page is gone (popped album / artist) go too; they sit in
    // a shared ancestor, so they outlived their page and showed up on Library.
    for (UIButton *sb in [gShareBtns allObjects]) {
        UIView *owner = ((MPWeakBox *)objc_getAssociatedObject(sb, kShareOwner)).obj;
        if (!owner || !owner.window || owner != more) { [sb removeFromSuperview]; [gShareBtns removeObject:sb]; if (owner) objc_setAssociatedObject(owner, kShareBtn, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
    }
    static __weak UIView *lastMore;
    UIView *prev = lastMore;
    if (prev && prev != more) {
        [(UIView *)objc_getAssociatedObject(prev, kShareBtn) setHidden:YES];
        [(UIView *)objc_getAssociatedObject(prev, kPairGlass) setHidden:YES];
    }
    lastMore = more;
    if (!more || !more.superview || !more.window) return;
    UIWindow *w = more.window;
    UIView *host = more.superview;
    [(UIView *)objc_getAssociatedObject(more, kBackGlass) setHidden:YES];
    StripMusicCircle(more);
    UIView *dots = GlyphIn(more, 0);
    AlignGlyph(more, w.bounds.size.width - TOPMARGIN - 28, 1.15, TOPDY);
    GlyphOnly(more);

    UIView *g = FloatGlassIn(more, host, more, kPairGlass);
    AttachJelly(more, g);
    (void)dots;
    CGPoint c = GlyphCenter(more, host);
    SetGlassFrame(g, CGRectMake(round(c.x + 28 - PAIRW), round(c.y - TOPBTN / 2), PAIRW, TOPBTN));
    g.hidden = more.hidden;

    // The share button lives in a big ancestor: Music's ••• sits in a tiny view,
    // and a button outside its parent's bounds never gets the tap.
    CGPoint sc = [host convertPoint:CGPointMake(c.x - 61, c.y) toView:nil];
    UIView *bigHost = nil;
    for (UIView *p = host; p && p != w; p = p.superview) {
        CGPoint q = [w convertPoint:sc toView:p];
        if (CGRectContainsRect(p.bounds, CGRectMake(q.x - 22, q.y - 22, 44, 44)) && p.userInteractionEnabled) { bigHost = p; break; }
    }
    if (!bigHost) bigHost = w;
    UIButton *b = objc_getAssociatedObject(more, kShareBtn);
    if (!b || b.superview != bigHost) {
        [b removeFromSuperview];
        b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.tintColor = GlassIcon(); b.tag = SHARE_TAG;
        [b setImage:[UIImage systemImageNamed:@"square.and.arrow.up" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightMedium]] forState:UIControlStateNormal];
        [b addTarget:[MPShare shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
        objc_setAssociatedObject(more, kShareBtn, b, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        MPWeakBox *box = [MPWeakBox new]; box.obj = more;
        objc_setAssociatedObject(b, kShareOwner, box, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (!gShareBtns) gShareBtns = [NSHashTable weakObjectsHashTable];
        [gShareBtns addObject:b];
        AttachJelly(b, g);
    }
    if (bigHost.subviews.lastObject != b) [bigHost addSubview:b];
    CGPoint bc = [w convertPoint:sc toView:bigHost];
    CGRect bf = CGRectMake(round(bc.x - 26), round(bc.y - 23), 52, 46);
    if (!CGRectEqualToRect(b.frame, bf)) b.frame = bf;
    b.hidden = more.hidden;
}

// Music's top download button is hidden for good (still tappable from our row).
static void HideTopDownload(UIView *dl) {
    if (dl && !dl.layer.mask) dl.layer.mask = [CALayer layer];
    if (dl.userInteractionEnabled) dl.userInteractionEnabled = NO;
}

#pragma mark - artist page (iOS 26 look)

#define ARTIST_TAG 0x4D504152
#define CARD_TAG 0x4D504344
#define PLUS_TAG 0x4D50504C
static __weak UIView *gArtistPlay;
static __weak UIView *gArtistPage;
static __weak UIView *gArtistOverlay;   // our header, removed when its page goes away   // play found (even before the name)
static __weak UIView *gArtistStar;   // Music's own favorite star (top right)
static __weak UIView *gArtistName;
static NSString *gArtistNameText;
static NSString *gArtistDebug = @"-";
static NSString *gAddDebug = @"";
static BOOL gArtistFav, gArtistFavKnown;
static CFTimeInterval gArtistFavLock;

static void MaskOut(UIView *v) { if (v && !v.layer.mask) v.layer.mask = [CALayer layer]; }

static BOOL HasText(UIView *v, int depth) {
    if (v.hidden || v.alpha < 0.01) return NO;
    if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) return YES;
    if (depth > 4) return NO;
    for (UIView *s in v.subviews) if (HasText(s, depth + 1)) return YES;
    return NO;
}
static BOOL InTag(UIView *v, NSInteger tag) {
    for (UIView *p = v; p; p = p.superview) if (p.tag == tag) return YES;
    return NO;
}
// Music's round red play button at the bottom right of the artist photo.
static NSString *gArtistWhy;
static BOOL LooksLikeArtistPlay(UIView *b) {
    UIWindow *w = b.window;
    gArtistWhy = nil;
    if (!w || b.hidden) return NO;
    if (![NSStringFromClass([b class]) containsString:@"HeaderPlayButton"]) return NO;
    CGRect f = [b convertRect:b.bounds toView:nil];
    CGFloat W = w.bounds.size.width;
    if (f.size.width < 24 || f.size.width > 72 || f.size.height < 24 || f.size.height > 72) return NO;
    if (CGRectGetMidX(f) < W * 0.6 || CGRectGetMidY(f) < w.safeAreaInsets.top + 100 || CGRectGetMidY(f) > w.bounds.size.height * 0.7) return NO;
    UIView *g = [b isKindOfClass:[UIImageView class]] ? b : GlyphIn(b, 0);
    if (![g isKindOfClass:[UIImageView class]]) return NO;
    NSString *d = ((UIImageView *)g).image.description.lowercaseString;
    if (![d containsString:@"play"] && ![d containsString:@"pause"]) return NO;
    gArtistWhy = [NSString stringWithFormat:@"%@ %.0fx%.0f@%.0f,%.0f", NSStringFromClass([b class]), f.size.width, f.size.height, CGRectGetMidX(f), CGRectGetMidY(f)];
    if (HasText(b, 0)) { gArtistWhy = [gArtistWhy stringByAppendingString:@" text"]; return NO; }
    if (InBottomBars(b) || InTag(b, ROW_TAG) || InTag(b, ARTIST_TAG) || InTag(b, CARD_TAG)) { gArtistWhy = [gArtistWhy stringByAppendingString:@" ours/bars"]; return NO; }
    return YES;
}
static NSString *gNameDebug = @"";
static UILabel *ArtistNameNear(UIView *play) {
    CGRect pf = [play convertRect:play.bounds toView:nil];
    UIView *root = play.superview;
    for (UIView *p = play.superview; p; p = p.superview) { root = p; if ([p isKindOfClass:[UICollectionView class]] || [p isKindOfClass:[UITableView class]]) break; }
    NSMutableArray *stack = [NSMutableArray arrayWithObject:root];
    UILabel *best = nil;
    NSMutableString *dbg = [NSMutableString string];
    int guard = 0;
    while (stack.count && guard++ < 3000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.tag == ARTIST_TAG || v.tag == CARD_TAG || v.tag == PLUS_TAG) continue;
        if ([v isKindOfClass:[UILabel class]]) {
            UILabel *l = (UILabel *)v;
            if (!l.text.length || l.hidden) continue;
            CGRect lf = [l convertRect:l.bounds toView:nil];
            if (fabs(CGRectGetMidY(lf) - CGRectGetMidY(pf)) > 90) continue;
            if (dbg.length < 90) [dbg appendFormat:@"'%@'%.0f ", [l.text substringToIndex:MIN(l.text.length, (NSUInteger)10)], l.font.pointSize];
            CGFloat W = play.window.bounds.size.width;
            BOOL onScreen = CGRectGetMinX(lf) >= -1 && CGRectGetMaxX(lf) <= W + 1;
            CGFloat dy = fabs(CGRectGetMidY(lf) - CGRectGetMidY(pf));
            if (onScreen && dy < 45 && (l.font.pointSize >= 24 || lf.size.height >= 30) && CGRectGetMinX(lf) < CGRectGetMinX(pf)) {
                CGFloat bdy = best ? fabs(CGRectGetMidY([best convertRect:best.bounds toView:nil]) - CGRectGetMidY(pf)) : 1e9;
                if (dy < bdy) best = l;
            }
            continue;
        }
        [stack addObjectsFromArray:v.subviews];
    }
    gNameDebug = dbg;
    return best;
}

static NSString *PageTitleOf(UIView *v) {
    UIResponder *r = v;
    while (r && ![r isKindOfClass:[UIViewController class]]) r = r.nextResponder;
    for (UIViewController *vc = (UIViewController *)r; vc; vc = vc.parentViewController) {
        if ([vc isKindOfClass:[UINavigationController class]] || [vc isKindOfClass:[UITabBarController class]]) break;
        NSString *s = vc.navigationItem.title ?: vc.title;
        if (s.length) return s;
    }
    return nil;
}
// The name may be drawn by a non-label view: the widest text-like view level
// with the play button, to the left of it.
static UIView *NameViewNear(UIView *play, NSMutableString *dbg) {
    CGRect pf = [play convertRect:play.bounds toView:nil];
    CGFloat W = play.window.bounds.size.width;
    UIView *a = play;
    for (int i = 0; i < 4 && a.superview; i++) a = a.superview;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:a];
    UIView *best = nil;
    int guard = 0;
    while (stack.count && guard++ < 400) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v == play || v.tag == ARTIST_TAG || v.hidden) continue;
        CGRect f = [v convertRect:v.bounds toView:nil];
        BOOL level = fabs(CGRectGetMidY(f) - CGRectGetMidY(pf)) < 40 && CGRectGetMaxX(f) <= CGRectGetMinX(pf) + 4;
        if (level && f.size.height >= 20 && f.size.height <= 80 && f.size.width >= 40 && f.size.width <= W * 0.8 && ![v isKindOfClass:[UIImageView class]] && v.subviews.count <= 2) {
            if (dbg.length < 80) [dbg appendFormat:@"%@ ", NSStringFromClass([v class])];
            if (!best || f.size.width > best.bounds.size.width) best = v;
        }
        [stack addObjectsFromArray:v.subviews];
    }
    return best;
}

static UIView *GlassDisc(CGFloat D) {
    UIView *e = [UIView new];
    e.backgroundColor = GlassFillDyn();
    e.userInteractionEnabled = NO; e.clipsToBounds = YES;
    e.frame = CGRectMake(0, 0, D, D); e.layer.cornerRadius = D / 2;
    e.layer.cornerCurve = kCACornerCurveContinuous;
    e.layer.borderWidth = 0.75; e.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
    MPGlassAny(e);
    return e;
}

static void RefreshArtistFav(void) {
    if (CACurrentMediaTime() < gArtistFavLock) return;
    UIAction *a = FindKind(MenuOf(gMoreBtn, NULL).children, @[@"love", @"unlove"]);
    if (!a) { gArtistFavKnown = NO; return; }
    gArtistFavKnown = YES;
    gArtistFav = [MenuKind(a) isEqualToString:@"unlove"];
}

static void SetStar(UIButton *star, BOOL on, BOOL animated) {
    UIImage *img = [UIImage systemImageNamed:on ? @"star.fill" : @"star" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:21 weight:UIImageSymbolWeightSemibold]];
    NSNumber *cur = objc_getAssociatedObject(star, kNoEffect);
    if (cur && cur.boolValue == on) return;
    objc_setAssociatedObject(star, kNoEffect, @(on), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [star setImage:img forState:UIControlStateNormal];
    if (!animated) return;
    // Pop + spring back, and a little burst of sparks when it turns on.
    star.imageView.transform = CGAffineTransformMakeScale(0.45, 0.45);
    [UIView animateWithDuration:0.6 delay:0 usingSpringWithDamping:0.42 initialSpringVelocity:1.2 options:UIViewAnimationOptionAllowUserInteraction animations:^{
        star.imageView.transform = CGAffineTransformIdentity;
    } completion:nil];
    if (!on) return;
    CGPoint c = CGPointMake(star.bounds.size.width / 2, star.bounds.size.height / 2);
    UIView *ring = [[UIView alloc] initWithFrame:CGRectMake(c.x - 20, c.y - 20, 40, 40)];
    ring.userInteractionEnabled = NO; ring.layer.cornerRadius = 20;
    ring.layer.borderWidth = 2; ring.layer.borderColor = (star.tintColor ?: UIColor.whiteColor).CGColor;
    [star addSubview:ring];
    ring.transform = CGAffineTransformMakeScale(0.4, 0.4);
    [UIView animateWithDuration:0.5 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{ ring.transform = CGAffineTransformMakeScale(1.6, 1.6); ring.alpha = 0; } completion:^(BOOL f) { [ring removeFromSuperview]; }];
    for (int i = 0; i < 8; i++) {
        UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(c.x - 2.5, c.y - 2.5, 5, 5)];
        dot.userInteractionEnabled = NO; dot.layer.cornerRadius = 2.5; dot.backgroundColor = star.tintColor ?: UIColor.whiteColor;
        [star addSubview:dot];
        CGFloat ang = i * M_PI / 4 + M_PI / 8;
        [UIView animateWithDuration:0.55 delay:0.04 options:UIViewAnimationOptionCurveEaseOut animations:^{
            dot.center = CGPointMake(c.x + cos(ang) * 38, c.y + sin(ang) * 38);
            dot.transform = CGAffineTransformMakeScale(0.3, 0.3); dot.alpha = 0;
        } completion:^(BOOL f) { [dot removeFromSuperview]; }];
    }
}

@interface MPArtist : NSObject
+ (instancetype)shared;
- (void)info:(UIButton *)b;
@end
static NSDictionary *AboutScan(UIView *inPage, BOOL force);
static void ShowAboutSheet(UIView *from, NSDictionary *about);
@implementation MPArtist
+ (instancetype)shared { static MPArtist *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPArtist new]; }); return t; }
- (void)play:(UIButton *)b {
    UIView *p = gArtistPlay;
    UIControl *c = [p isKindOfClass:[UIControl class]] ? (UIControl *)p : FirstControl(p, 0);
    Forward(c);
    b.transform = CGAffineTransformMakeScale(0.88, 0.88);
    [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.45 initialSpringVelocity:1 options:UIViewAnimationOptionAllowUserInteraction animations:^{ b.transform = CGAffineTransformIdentity; } completion:nil];
}
- (void)info:(UIButton *)b {
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    b.transform = CGAffineTransformMakeScale(0.85, 0.85);
    [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.45 initialSpringVelocity:1 options:UIViewAnimationOptionAllowUserInteraction animations:^{ b.transform = CGAffineTransformIdentity; } completion:nil];
    NSDictionary *a = nil;
    @try { a = AboutScan(b, YES); } @catch (__unused id e) {}
    ShowAboutSheet(b, a);
}
- (void)star:(UIButton *)b {
    UIView *ms = gArtistStar;
    if (ms.window) {
        // Music's own favorite star from the top bar (hidden there, used from here).
        UIControl *c = [ms isKindOfClass:[UIControl class]] ? (UIControl *)ms : FirstControl(ms, 0);
        Forward(c);
        gArtistFav = !gArtistFav; gArtistFavKnown = YES;
        gArtistFavLock = CACurrentMediaTime() + 1.5;
        SetStar(b, gArtistFav, YES);
        [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
        ShowFavToast(nil, gArtistFav);
        if (gArtistNameText.length) SetFavArtist(gArtistNameText, gArtistFav);
        return;
    }
    UIView *more = gMoreBtn;
    UIContextMenuInteraction *mi = nil;
    UIAction *a = FindKind(MenuOf(more, &mi).children, @[@"love", @"unlove"]);
    if (!a) { gArtistDebug = @"no Favorite in the ••• menu"; OpenMenu(more, mi); return; }
    BOOL willBeFav = ![MenuKind(a) isEqualToString:@"unlove"];
    RunAction(a, b);
    gArtistFav = willBeFav; gArtistFavKnown = YES;
    gArtistFavLock = CACurrentMediaTime() + 1.5;
    SetStar(b, willBeFav, YES);
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
    ShowFavToast(nil, willBeFav);
    if (gArtistNameText.length) SetFavArtist(gArtistNameText, willBeFav);
}
@end

// Builds / updates our header over Music's (name centered, play big and white,
// favorite star). Safe to call from Music's layout pass.
static BOOL InPageList(UIView *v) {
    // The page's header play button, not the small copy Music shows in the top bar.
    for (UIView *p = v.superview; p; p = p.superview) if ([p isKindOfClass:[UINavigationBar class]]) return NO;
    UIWindow *w = v.window;
    CGRect f = [v convertRect:v.bounds toView:nil];
    if (CGRectGetMidY(f) < w.safeAreaInsets.top + 80) return v == gArtistPlay;   // scrolled up: keep the one we have
    return YES;
}
// Music's own name text anywhere on screen (e.g. a big title label), so it can be hidden.
static void HideNameCopies(UIWindow *w, NSString *name) {
    if (!name.length) return;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:w];
    int guard = 0;
    while (stack.count && guard++ < 5000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.tag == ARTIST_TAG || v.tag == COLLAPSE_TAG || v.tag == DEBUG_TAG || [v isKindOfClass:[UITabBar class]] || [v isKindOfClass:NSClassFromString(@"MPMiniPill")]) continue;
        if ([v isKindOfClass:[UILabel class]]) {
            UILabel *l = (UILabel *)v;
            NSString *lt = l.text ?: l.attributedText.string;
            BOOL big = l.font.pointSize >= 24 || l.bounds.size.height >= 30;
            if (big && [lt caseInsensitiveCompare:name] == NSOrderedSame) MaskOut(l);
            continue;
        }
        [stack addObjectsFromArray:v.subviews];
    }
}
static NSString *gSideDebug = @"";
static void HideTextLayers(CALayer *l, int depth) {
    if (depth > 6) return;
    for (CALayer *s in l.sublayers) {
        if ([s isKindOfClass:[CATextLayer class]] && !s.hidden) s.hidden = YES;
        HideTextLayers(s, depth + 1);
    }
}
static void HideSideName(UIView *play) {
    UIWindow *w = play.window;
    if (!w) return;
    CGRect pf = [play convertRect:play.bounds toView:nil];
    // Points across where Music draws the name (left part, level with its play button).
    CGFloat ys[] = { CGRectGetMidY(pf), CGRectGetMidY(pf) - 10, CGRectGetMidY(pf) + 10 };
    CGFloat xs[] = { 40, 80, 120 };
    UIView *top = play;
    for (int i = 0; i < 6 && top.superview; i++) top = top.superview;
    NSMutableString *dbg = [NSMutableString string];
    for (int yi = 0; yi < 3; yi++) for (int xi = 0; xi < 3; xi++) {
        CGPoint pt = CGPointMake(xs[xi], ys[yi]);
        // deepest view containing the point (not ours, not images, not big)
        UIView *v = top, *deep = nil;
        BOOL moved = YES;
        int guard = 0;
        while (moved && guard++ < 30) {
            moved = NO;
            for (UIView *s in [v.subviews reverseObjectEnumerator]) {
                if (s.hidden || s.alpha < 0.01 || s.tag == ARTIST_TAG || s.tag == CARD_TAG) continue;
                CGRect f = [s convertRect:s.bounds toView:nil];
                if (!CGRectContainsPoint(f, pt)) continue;
                v = s; moved = YES;
                if (![s isKindOfClass:[UIImageView class]] && f.size.height <= 100 && ![play isDescendantOfView:s]) deep = s;
                break;
            }
        }
        if (deep && !deep.layer.mask) {
            if (dbg.length < 120) [dbg appendFormat:@"%@ ", NSStringFromClass([deep class])];
            deep.layer.mask = [CALayer layer];
        }
        HideTextLayers(v.layer, 0);
    }
    if (dbg.length) gSideDebug = dbg;
}
// ---- 1.10: iOS 27 artist pages: the page takes its colors from the artist's photo ----
// The most vivid color of an image (a hue that many saturated pixels share), not the muddy average.
static UIColor *VividColorOf(UIImage *img) {
    CGImageRef cg = img.CGImage;
    if (!cg) return nil;
    const int N = 24;
    uint8_t px[N * N * 4]; memset(px, 0, sizeof(px));
    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGContextRef ctx = CGBitmapContextCreate(px, N, N, 8, N * 4, cs, kCGImageAlphaPremultipliedLast);
    CGColorSpaceRelease(cs);
    if (!ctx) return nil;
    CGContextSetInterpolationQuality(ctx, kCGInterpolationMedium);
    CGContextDrawImage(ctx, CGRectMake(0, 0, N, N), cg);
    CGContextRelease(ctx);
    double w[24] = {0}, hr[24] = {0}, hg[24] = {0}, hb[24] = {0}, total = 0;
    for (int i = 0; i < N * N; i++) {
        double R = px[i*4] / 255.0, G = px[i*4+1] / 255.0, B = px[i*4+2] / 255.0;
        CGFloat h, sat, br, a;
        [[UIColor colorWithRed:R green:G blue:B alpha:1] getHue:&h saturation:&sat brightness:&br alpha:&a];
        if (br < 0.18 || sat < 0.2) continue;
        double wt = sat * sat * (br > 0.95 ? 0.6 : 1);
        int bin = MIN(23, (int)(h * 24));
        w[bin] += wt; hr[bin] += R * wt; hg[bin] += G * wt; hb[bin] += B * wt; total += wt;
    }
    int best = -1; double bw = 0;
    for (int i = 0; i < 24; i++) { double sw = w[i] + 0.5 * (w[(i + 23) % 24] + w[(i + 1) % 24]); if (sw > bw) { bw = sw; best = i; } }
    if (best < 0 || total < 6) return MainColorOf(img);   // a black & white photo: its average tone
    return [UIColor colorWithRed:hr[best] / w[best] green:hg[best] / w[best] blue:hb[best] / w[best] alpha:1];
}
static UIImage *ArtistPhotoIn(UIView *container, CGFloat W) {
    UIImage *best = nil; CGFloat area = 0;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:container];
    int guard = 0;
    while (stack.count && guard++ < 400) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.tag == ARTIST_TAG) continue;
        if ([v isKindOfClass:[UIImageView class]] && ((UIImageView *)v).image && v.bounds.size.width >= W * 0.6 && !v.hidden && v.alpha > 0.01) {
            CGFloat a = v.bounds.size.width * v.bounds.size.height;
            if (a > area) { area = a; best = ((UIImageView *)v).image; }
        }
        [stack addObjectsFromArray:v.subviews];
    }
    return best;
}
static const void *kArtistTint = &kArtistTint;
// 1.16: iOS 27 artist / album pages: the whole page takes a deep color from the photo / cover,
// the header fades into it, and the artist's name is drawn like a logo in the photo's vivid color.
static const void *kPageOrigBG = &kPageOrigBG;
static const void *kPageCellsAt = &kPageCellsAt;
static const void *kCellCleared = &kCellCleared;
static UIColor *DeepColorFrom(UIColor *c) {
    CGFloat h, sat, br, a;
    if (![c getHue:&h saturation:&sat brightness:&br alpha:&a]) return [UIColor colorWithWhite:0.14 alpha:1];
    if (sat < 0.12) return [UIColor colorWithWhite:MAX(0.12, MIN(0.2, br * 0.3)) alpha:1];
    return [UIColor colorWithHue:h saturation:MIN(0.7, MAX(0.38, sat * 0.9)) brightness:0.3 alpha:1];
}
static BOOL DarkOpaque(UIColor *c) {
    if (!c) return NO;
    CGFloat R, G, B, A;
    UIColor *rc = [c resolvedColorWithTraitCollection:[UITraitCollection traitCollectionWithUserInterfaceStyle:UIUserInterfaceStyleDark]];
    if (![rc getRed:&R green:&G blue:&B alpha:&A]) { CGFloat w; if (![rc getWhite:&w alpha:&A]) return NO; R = G = B = w; }
    return A > 0.85 && (0.299 * R + 0.587 * G + 0.114 * B) < 0.16;
}
static void ClearDarkBacking(UIView *v, CGFloat minW, int depth) {
    if (!v || depth > 3) return;
    for (UIView *s in v.subviews) {
        if ([s isKindOfClass:[UIImageView class]] || [s isKindOfClass:[UILabel class]] || s.tag == ARTIST_TAG) continue;
        if (s.bounds.size.width >= minW * 0.9 && DarkOpaque(s.backgroundColor)) s.backgroundColor = UIColor.clearColor;
        if ([s isKindOfClass:[UIScrollView class]] && DarkOpaque(s.backgroundColor)) s.backgroundColor = UIColor.clearColor;
        ClearDarkBacking(s, minW, depth + 1);
    }
}
static void PageTint(UIScrollView *cv, UIColor *bg) {
    if (!cv) return;
    if (bg) {
        if (!objc_getAssociatedObject(cv, kPageOrigBG)) objc_setAssociatedObject(cv, kPageOrigBG, cv.backgroundColor ?: (id)[NSNull null], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (![cv.backgroundColor isEqual:bg]) [UIView animateWithDuration:0.45 animations:^{ cv.backgroundColor = bg; }];
        // the rows / shelves on the page: their own black backing has to go so the color shows
        NSNumber *at = objc_getAssociatedObject(cv, kPageCellsAt);
        if (at && CACurrentMediaTime() - at.doubleValue < 0.3) return;
        objc_setAssociatedObject(cv, kPageCellsAt, @(CACurrentMediaTime()), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        for (UIView *c in cv.subviews) {
            if (![c isKindOfClass:[UICollectionReusableView class]] && ![c isKindOfClass:[UITableViewCell class]] && ![c isKindOfClass:[UITableViewHeaderFooterView class]]) continue;
            if (!objc_getAssociatedObject(c, kCellCleared)) {
                objc_setAssociatedObject(c, kCellCleared, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                if ([c isKindOfClass:[UICollectionViewCell class]] && ((UICollectionViewCell *)c).backgroundConfiguration) ((UICollectionViewCell *)c).backgroundConfiguration = [UIBackgroundConfiguration clearConfiguration];
                if ([c isKindOfClass:[UITableViewCell class]] && ((UITableViewCell *)c).backgroundConfiguration) ((UITableViewCell *)c).backgroundConfiguration = [UIBackgroundConfiguration clearConfiguration];
            }
            if (DarkOpaque(c.backgroundColor)) c.backgroundColor = UIColor.clearColor;
            if ([c isKindOfClass:[UICollectionViewCell class]]) { UIView *bv = ((UICollectionViewCell *)c).backgroundView; if (DarkOpaque(bv.backgroundColor)) bv.backgroundColor = UIColor.clearColor; }
            ClearDarkBacking(c, c.bounds.size.width, 0);
        }
    } else {
        id o = objc_getAssociatedObject(cv, kPageOrigBG);
        if (o) { cv.backgroundColor = [o isKindOfClass:[UIColor class]] ? o : nil; objc_setAssociatedObject(cv, kPageOrigBG, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
    }
}
static UIScrollView *PageScrollOf(UIView *v) {
    for (UIView *p = v.superview; p; p = p.superview) if ([p isKindOfClass:[UIScrollView class]] && p.bounds.size.height > 300) return (UIScrollView *)p;
    return nil;
}
static void ArtistColors(UIView *ov, UIView *container, CGFloat W) {
    UILabel *nl = (UILabel *)[ov viewWithTag:1];
    CAGradientLayer *fade = nil;
    for (CALayer *l in [ov.layer.sublayers copy]) {
        if ([l.name isEqualToString:@"mp.fade"]) fade = (CAGradientLayer *)l;
        if ([l.name isEqualToString:@"mp.wash"]) [l removeFromSuperlayer];   // 1.10's wash: gone
    }
    UIColor *vivid = nil, *deep = nil;
    if (gArtistColors && !HighContrast()) {
        UIImage *img = ArtistPhotoIn(container, W);
        if (!img && container.superview) img = ArtistPhotoIn(container.superview, W);
        NSArray *cached = objc_getAssociatedObject(ov, kArtistTint);
        if (img && cached.count == 3 && cached[0] == img) { vivid = cached[1]; deep = cached[2]; }
        else if (img) {
            vivid = VividColorOf(img); UIColor *main = MainColorOf(img) ?: vivid;
            deep = DeepColorFrom(main);
            if (vivid && deep) objc_setAssociatedObject(ov, kArtistTint, @[img, vivid, deep], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
    }
    UIScrollView *cv = PageScrollOf(container);
    PageTint(cv, deep);
    UIColor *end = deep ?: UIColor.blackColor;
    NSArray *fc = @[(id)[end colorWithAlphaComponent:0].CGColor, (id)[end colorWithAlphaComponent:0.55].CGColor, (id)end.CGColor];
    if (fade && ![objc_getAssociatedObject(fade, kArtistTint) isEqual:end]) {
        objc_setAssociatedObject(fade, kArtistTint, end, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        CABasicAnimation *a = [CABasicAnimation animationWithKeyPath:@"colors"]; a.fromValue = fade.colors; a.toValue = fc; a.duration = 0.45;
        fade.colors = fc; [fade addAnimation:a forKey:@"tint"];
    }
    // The name like an artist logo: heavy, all caps, in the photo's vivid color (white if it wouldn't read)
    UIColor *nameColor = UIColor.whiteColor;
    if (vivid && deep) {
        CGFloat h, sat, br, a, dh, ds, db;
        [vivid getHue:&h saturation:&sat brightness:&br alpha:&a]; [deep getHue:&dh saturation:&ds brightness:&db alpha:&a];
        CGFloat hueGap = fabs(h - dh); hueGap = MIN(hueGap, 1 - hueGap);
        if (sat > 0.3 && (hueGap > 0.08 || ds < 0.15)) nameColor = [UIColor colorWithHue:h saturation:MIN(0.9, sat) brightness:MAX(0.82, br) alpha:1];
    }
    BOOL logo = deep != nil;
    if ([objc_getAssociatedObject(nl, kArtistTint) boolValue] != logo || ![nl.textColor isEqual:nameColor]) {
        objc_setAssociatedObject(nl, kArtistTint, @(logo), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        UIFont *f = [UIFont systemFontOfSize:44 weight:UIFontWeightBold];
        if (logo) {
            UIFont *b = [UIFont systemFontOfSize:48 weight:UIFontWeightBlack];
            UIFontDescriptor *d = [b.fontDescriptor fontDescriptorByAddingAttributes:@{UIFontDescriptorTraitsAttribute: @{UIFontWidthTrait: @(-0.4), UIFontWeightTrait: @(UIFontWeightBlack)}}];
            f = d ? [UIFont fontWithDescriptor:d size:48] : b;
        }
        [UIView transitionWithView:nl duration:0.35 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{ nl.font = f; nl.textColor = nameColor; } completion:nil];
    }
    NSString *shown = logo ? nl.text.uppercaseString : nl.text;
    if (logo && ![nl.text isEqualToString:shown]) nl.text = shown;
}
// 1.16: album pages get the same deep page color from their cover (iOS 26.4 / 27)
static void AlbumColors(UIView *rowParent) {
    UIScrollView *cv = nil;
    for (UIView *p = rowParent; p; p = p.superview) if ([p isKindOfClass:[UIScrollView class]] && p.bounds.size.height > 300) { cv = (UIScrollView *)p; break; }
    if (!cv) return;
    UIColor *deep = nil;
    if (gArtistColors && !HighContrast()) {
        // the cover: the biggest square picture near the top of the page
        UIImage *img = nil; CGFloat area = 0; CGFloat W = cv.bounds.size.width;
        NSMutableArray *st = [NSMutableArray arrayWithObject:cv]; int g = 0;
        while (st.count && g++ < 600) {
            UIView *v = st.lastObject; [st removeLastObject];
            if (v.hidden) continue;
            if ([v isKindOfClass:[UIImageView class]] && ((UIImageView *)v).image) {
                CGSize z = v.bounds.size;
                CGRect f = [v convertRect:v.bounds toView:cv];
                if (z.width >= W * 0.45 && fabs(z.width - z.height) < z.width * 0.1 && f.origin.y < cv.contentOffset.y + 700 && z.width * z.height > area) { area = z.width * z.height; img = ((UIImageView *)v).image; }
                continue;
            }
            [st addObjectsFromArray:v.subviews];
        }
        NSArray *cached = objc_getAssociatedObject(cv, kArtistTint);
        if (img && cached.count == 2 && cached[0] == img) deep = cached[1];
        else if (img) { UIColor *m = MainColorOf(img); if (m) { deep = DeepColorFrom(m); objc_setAssociatedObject(cv, kArtistTint, @[img, deep], OBJC_ASSOCIATION_RETAIN_NONATOMIC); } }
        else if (cached.count == 2) deep = cached[1];   // cover scrolled away: keep the color
    }
    PageTint(cv, deep);
}
static void ArtistTick(UIView *play) {
    if (!play.window || !InPageList(play)) return;
    {
        NSNumber *t0 = objc_getAssociatedObject(play, &gAddDebug);
        if (!t0 || CACurrentMediaTime() - t0.doubleValue <= 1.5) MaskOut(play);   // hidden before it's drawn
    }
    UIView *name = gArtistName;
    NSString *nameText = gArtistNameText;
    if (!name || !name.window || ![name isDescendantOfView:play.window]) {
        UILabel *l = ArtistNameNear(play);
        if (l) { name = l; nameText = l.text; }
        else {
            nameText = PageTitleOf(play);
            NSMutableString *nd = [NSMutableString string];
            name = nameText ? NameViewNear(play, nd) : nil;
            gNameDebug = [gNameDebug stringByAppendingFormat:@" title=%@ view=%@", nameText, nd];
            if (!name && nameText) name = play;   // no separate view: just use the title
        }
    }
    if ([name isKindOfClass:[UILabel class]] && ((UILabel *)name).text.length) nameText = ((UILabel *)name).text;
    // The header sits at the top of the page: a "play" lower down is a song row.
    { CGRect pr = [play convertRect:play.bounds toView:nil]; if (CGRectGetMinY(pr) > play.window.bounds.size.height * 0.75 && !gArtistPlay) return; }
    if (!nameText.length) name = nil;
    gArtistPage = play;
    if (!name) {
        // Hidden early; if it turns out there's no artist name here, show it again.
        NSNumber *t0 = objc_getAssociatedObject(play, &gAddDebug);
        if (!t0) objc_setAssociatedObject(play, &gAddDebug, @(CACurrentMediaTime()), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        else if (CACurrentMediaTime() - t0.doubleValue > 1.5 && play.layer.mask) play.layer.mask = nil; gArtistDebug = [NSString stringWithFormat:@"play=%@ (no name) near: %@", gArtistWhy ?: NSStringFromClass([play class]), gNameDebug]; return; }
    // Our header lives in the page's own header cell, so it leaves with the page.
    UIView *container = nil;
    for (UIView *p = play.superview; p; p = p.superview) if ([p isKindOfClass:[UICollectionReusableView class]]) { container = p; break; }
    if (!container) {
        container = CommonParent(play, name);
        while (container.superview && container.bounds.size.width < play.window.bounds.size.width * 0.9 && ![container.superview isKindOfClass:[UIScrollView class]]) container = container.superview;
    }
    if (!container) return;
    if (gArtistPlay != play || ![gArtistNameText isEqualToString:nameText]) {
        // A new artist header: drop overlays left from another one.
        UIView *old = gArtistPlay;
        for (UIView *p = old.superview; p; p = p.superview) for (UIView *s in [p.subviews copy]) if (s.tag == ARTIST_TAG && old != play) [s removeFromSuperview];
    }
    gArtistPlay = play; gArtistName = name; gArtistNameText = nameText;
    if (play.userInteractionEnabled) play.userInteractionEnabled = NO;   // taps there went to Music's radio play
    HideSideName(play);
    {
        static CFTimeInterval lastHide;
        if (CACurrentMediaTime() - lastHide > 0.3) { lastHide = CACurrentMediaTime(); HideNameCopies(play.window, nameText); }
    }
    MaskOut(play); MaskOut(name);

    MPPassHost *ov = nil;
    for (UIView *s in container.subviews) if (s.tag == ARTIST_TAG) ov = (MPPassHost *)s;
    const CGFloat OH = 260, PD = 78, SD = 52;
    if (!ov) {
        ov = [MPPassHost new];
        ov.tag = ARTIST_TAG;
        CAGradientLayer *gl = [CAGradientLayer layer];
        gl.name = @"mp.fade";
        gl.colors = @[(id)[UIColor colorWithWhite:0 alpha:0].CGColor, (id)[UIColor colorWithWhite:0 alpha:0.55].CGColor, (id)[UIColor colorWithWhite:0 alpha:1].CGColor];
        gl.locations = @[@0, @(0.45 * OH / (OH + 8)), @(OH / (OH + 8))];
        [ov.layer addSublayer:gl];
        UILabel *l = [UILabel new];
        l.tag = 1; l.textAlignment = NSTextAlignmentCenter; l.textColor = UIColor.whiteColor;
        l.font = [UIFont systemFontOfSize:44 weight:UIFontWeightBold];
        l.adjustsFontSizeToFitWidth = YES; l.minimumScaleFactor = 0.5;
        [ov addSubview:l];
        UIButton *pb = [UIButton buttonWithType:UIButtonTypeCustom];
        pb.tag = 3; pb.backgroundColor = UIColor.whiteColor; pb.tintColor = UIColor.blackColor;
        pb.layer.cornerRadius = PD / 2;
        [pb setImage:[[UIImage systemImageNamed:@"play.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightBold]] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate] forState:UIControlStateNormal];
        pb.imageEdgeInsets = UIEdgeInsetsMake(0, 4, 0, 0);
        [pb addTarget:[MPArtist shared] action:@selector(play:) forControlEvents:UIControlEventTouchUpInside];
        [ov addSubview:pb];
        UIButton *st = [UIButton buttonWithType:UIButtonTypeCustom];
        st.tag = 4; st.tintColor = UIColor.whiteColor;
        [st addSubview:GlassDisc(SD)];
        [st addTarget:[MPArtist shared] action:@selector(star:) forControlEvents:UIControlEventTouchUpInside];
        [ov addSubview:st];
        // "i": the artist's About, in its own sheet (iOS 26).
        UIButton *ib = [UIButton buttonWithType:UIButtonTypeCustom];
        ib.tag = 5; ib.tintColor = UIColor.whiteColor;
        [ib addSubview:GlassDisc(SD)];
        [ib setImage:[UIImage systemImageNamed:@"info" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:21 weight:UIImageSymbolWeightBold]] forState:UIControlStateNormal];
        [ib addTarget:[MPArtist shared] action:@selector(info:) forControlEvents:UIControlEventTouchUpInside];
        [ov addSubview:ib];
        [container addSubview:ov];
        SetStar(st, NO, NO);
    }
    if (gArtistOverlay && gArtistOverlay != ov) [gArtistOverlay removeFromSuperview];
    gArtistOverlay = ov;
    if (container.subviews.lastObject != ov) [container bringSubviewToFront:ov];
    CGRect pf = [play convertRect:play.bounds toView:container], lf = [name convertRect:name.bounds toView:container];
    CGFloat bottom = MAX(CGRectGetMaxY(pf), CGRectGetMaxY(lf)) + 12, W = container.bounds.size.width;
    // Run to the very bottom of Music's header cell, so no strip of photo shows under it.
    if ([container isKindOfClass:[UICollectionReusableView class]] && container.bounds.size.height - bottom < 60 && container.bounds.size.height > bottom) bottom = container.bounds.size.height;
    CGRect of = CGRectMake(0, bottom - OH, W, OH + 8);   // 8pt solid past the fade covers the photo's last line
    // Artists without a photo have a short header: our name would end up under the
    // top buttons. Push the page down (once, at rest) so there's room above it.
    {
        UIScrollView *cv = nil;
        for (UIView *p = container.superview; p; p = p.superview) if ([p isKindOfClass:[UIScrollView class]]) { cv = (UIScrollView *)p; break; }
        UIWindow *win = play.window;
        BOOL atRest = cv && fabs(cv.contentOffset.y + cv.adjustedContentInset.top) < 2 && !cv.isTracking && !cv.isDecelerating;
        if (cv && atRest && !objc_getAssociatedObject(cv, &gArtistOverlay)) {
            objc_setAssociatedObject(cv, &gArtistOverlay, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            CGFloat nameTop = [container convertPoint:CGPointMake(0, bottom - OH + (OH - 14 - PD) - 66) toView:win].y;
            CGFloat want = win.safeAreaInsets.top + 70;
            if (nameTop < want) {
                UIResponder *r = cv;
                while (r && ![r isKindOfClass:[UIViewController class]]) r = r.nextResponder;
                UIViewController *vc = (UIViewController *)r;
                if (vc) {
                    UIEdgeInsets add = vc.additionalSafeAreaInsets;
                    add.top += round(want - nameTop);
                    vc.additionalSafeAreaInsets = add;
                }
                if (container.clipsToBounds) container.clipsToBounds = NO;
            }
        }
    }
    if (!CGRectEqualToRect(ov.frame, of)) {
        ov.frame = of;
        for (CALayer *l in ov.layer.sublayers) if ([l.name isEqualToString:@"mp.fade"]) { [CATransaction begin]; [CATransaction setDisableActions:YES]; l.frame = ov.bounds; [CATransaction commit]; }
        CGFloat rowY = OH - 14 - PD / 2;
        [ov viewWithTag:1].frame = CGRectMake(20, rowY - PD / 2 - 66, W - 40, 54);
        [ov viewWithTag:3].frame = CGRectMake(W / 2 - PD / 2, rowY - PD / 2, PD, PD);
        [ov viewWithTag:4].frame = CGRectMake(W / 2 + 91 - SD / 2, rowY - SD / 2, SD, SD);
        [ov viewWithTag:5].frame = CGRectMake(W / 2 - 91 - SD / 2, rowY - SD / 2, SD, SD);
    }
    { UIButton *ib = (UIButton *)[ov viewWithTag:5]; if (ib.imageView && ib.subviews.lastObject != ib.imageView) [ib bringSubviewToFront:ib.imageView]; }
    @try { ArtistColors(ov, container, W); } @catch (__unused id e) {}
    // Learn the page's About (and take it off the bottom of the page).
    { static CFTimeInterval lastAbout; if (CACurrentMediaTime() - lastAbout > 1.5) { lastAbout = CACurrentMediaTime(); @try { AboutScan(container, NO); } @catch (__unused id e) {} } }
    UILabel *l = (UILabel *)[ov viewWithTag:1];
    { NSString *nt = [objc_getAssociatedObject(l, kArtistTint) boolValue] ? nameText.uppercaseString : nameText; if (![l.text isEqualToString:nt]) l.text = nt; }
    UIButton *pb = (UIButton *)[ov viewWithTag:3];
    UIView *g = GlyphIn(play, 0);
    BOOL pausing = [g isKindOfClass:[UIImageView class]] && [((UIImageView *)g).image.description containsString:@"pause"];
    NSString *ps = pausing ? @"pause.fill" : @"play.fill";
    if (![objc_getAssociatedObject(pb, kNoEffect) isEqual:ps]) {
        objc_setAssociatedObject(pb, kNoEffect, ps, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [pb setImage:[[UIImage systemImageNamed:ps withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:30 weight:UIImageSymbolWeightBold]] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate] forState:UIControlStateNormal];
        pb.imageEdgeInsets = UIEdgeInsetsMake(0, pausing ? 0 : 4, 0, 0);
    }
    UIView *ms = gArtistStar;
    if (ms.window) {
        UIView *sg = GlyphIn(ms, 0);
        if ([sg isKindOfClass:[UIImageView class]]) {
            NSString *sd = ((UIImageView *)sg).image.description;
            gArtistFavKnown = YES;
            if (CACurrentMediaTime() > gArtistFavLock) gArtistFav = [sd containsString:@"star"] && [sd containsString:@".fill"];
        }
    }
    if (gArtistFavKnown && CACurrentMediaTime() > gArtistFavLock) SetStar((UIButton *)[ov viewWithTag:4], gArtistFav, NO);
    UIButton *stb = (UIButton *)[ov viewWithTag:4];
    if (stb.imageView && stb.subviews.lastObject != stb.imageView) [stb bringSubviewToFront:stb.imageView];
    if (gArtistFavKnown && nameText.length) SetFavArtist(nameText, gArtistFav);
    gArtistDebug = [NSString stringWithFormat:@"ok name='%@' fav=%d/%d about: %@", nameText, gArtistFavKnown, gArtistFav, gAboutDebug];
}

// Latest release: a rounded card, and a round + instead of "+ Add".
@interface MPArtistAdd : NSObject
+ (instancetype)shared;
@end
static const void *kAddCtl = &kAddCtl;
@implementation MPArtistAdd
+ (instancetype)shared { static MPArtistAdd *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPArtistAdd new]; }); return t; }
- (void)tap:(UIButton *)b {
    UIControl *c = objc_getAssociatedObject(b, kAddCtl);
    if (!c) return;
    BOOL adding = [objc_getAssociatedObject(b, kNoEffect) isEqual:@"plus"];
    Forward(c);
    if (adding) {
        ShowToast(nil, @"checkmark", @"Added to Library");
        objc_setAssociatedObject(b, kClearedBG, @(CACurrentMediaTime() + 4), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
}
@end
static NSString *ControlText(UIView *v) {
    NSMutableArray *stack = [NSMutableArray arrayWithObject:v];
    int guard = 0;
    while (stack.count && guard++ < 40) {
        UIView *s = stack.lastObject; [stack removeLastObject];
        if ([s isKindOfClass:[UILabel class]] && ((UILabel *)s).text.length) return ((UILabel *)s).text;
        [stack addObjectsFromArray:s.subviews];
    }
    return nil;
}
static void SetPlusSymbol(UIButton *b, NSString *sym) {
    if ([objc_getAssociatedObject(b, kNoEffect) isEqual:sym]) return;
    BOOL had = objc_getAssociatedObject(b, kNoEffect) != nil;
    objc_setAssociatedObject(b, kNoEffect, sym, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    UIImage *img = [UIImage systemImageNamed:sym withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightSemibold]];
    if (!had) { [b setImage:img forState:UIControlStateNormal]; return; }
    [UIView animateWithDuration:0.12 animations:^{ b.transform = CGAffineTransformMakeScale(0.8, 0.8); } completion:^(BOOL f) {
        [UIView transitionWithView:b duration:0.22 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{ [b setImage:img forState:UIControlStateNormal]; } completion:nil];
        [UIView animateWithDuration:0.55 delay:0 usingSpringWithDamping:0.5 initialSpringVelocity:0.8 options:UIViewAnimationOptionAllowUserInteraction animations:^{ b.transform = CGAffineTransformIdentity; } completion:nil];
    }];
}
static void ArtistAddTick(UIView *root) {
    int seenAdd = 0, withCtl = 0;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:root];
    NSMutableSet *live = [NSMutableSet set];
    int guard = 0;
    while (stack.count && guard++ < 3000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.tag == ARTIST_TAG || v.tag == PLUS_TAG || v.tag == CARD_TAG) continue;
        if ([v isKindOfClass:[UILabel class]]) {
            NSString *tx = ((UILabel *)v).text;
            if (!([tx isEqualToString:@"Add"] || [tx isEqualToString:@"Added"])) continue;
            seenAdd++;
            UIControl *c = ControlAbove(v);
            if (c) withCtl++;
            UIView *cell = nil;
            for (UIView *p = c.superview; p; p = p.superview) if ([p isKindOfClass:[UICollectionViewCell class]]) { cell = p; break; }
            if (!c || !cell) continue;
            UIView *cv = ((UICollectionViewCell *)cell).contentView;
            [live addObject:[NSValue valueWithNonretainedObject:cv]];
            MaskOut(c);
            // Artwork = the biggest image in the cell.
            UIImageView *art = nil; CGFloat best = 0;
            NSMutableArray *st2 = [NSMutableArray arrayWithObject:cv];
            int g2 = 0;
            while (st2.count && g2++ < 200) {
                UIView *s = st2.lastObject; [st2 removeLastObject];
                if (s.tag == PLUS_TAG || s.tag == CARD_TAG) continue;
                if ([s isKindOfClass:[UIImageView class]]) {
                    CGFloat a = s.bounds.size.width * s.bounds.size.height;
                    if (a > best) { best = a; art = (UIImageView *)s; }
                }
                [st2 addObjectsFromArray:s.subviews];
            }
            UIView *card = [cv viewWithTag:CARD_TAG];
            UIButton *plus = (UIButton *)[cv viewWithTag:PLUS_TAG];
            if (!card) {
                card = [UIView new];
                card.tag = CARD_TAG; card.userInteractionEnabled = NO;
                card.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
                card.layer.cornerRadius = 28; card.layer.cornerCurve = kCACornerCurveContinuous;
                card.layer.borderWidth = 0.75; card.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.09].CGColor;
                [cv insertSubview:card atIndex:0];
            }
            if (!plus) {
                plus = [UIButton buttonWithType:UIButtonTypeCustom];
                plus.tag = PLUS_TAG; plus.tintColor = GlassIcon();
                UIView *disc = GlassDisc(44);
                [plus addSubview:disc];
                [plus addTarget:[MPArtistAdd shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
                [cv addSubview:plus];
            }
            objc_setAssociatedObject(plus, kAddCtl, c, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            CGRect af = art ? [art convertRect:art.bounds toView:cv] : CGRectInset(cv.bounds, 10, 10);
            CGFloat pad = 10, W = cv.bounds.size.width;
            CGFloat cardX = MAX(4, CGRectGetMinX(af) - pad);
            CGRect cf = CGRectMake(cardX, CGRectGetMinY(af) - pad, W - 2 * cardX, af.size.height + 2 * pad);
            if (!CGRectEqualToRect(card.frame, cf)) card.frame = cf;
            if (art && art.layer.cornerRadius < 13) { art.layer.cornerRadius = 14; art.layer.cornerCurve = kCACornerCurveContinuous; art.clipsToBounds = YES; }
            CGRect pf = CGRectMake(CGRectGetMaxX(cf) - 39 - 22, CGRectGetMidY(cf) - 22, 44, 44);
            if (!CGRectEqualToRect(plus.frame, pf)) plus.frame = pf;
            [cv bringSubviewToFront:plus];
            if (plus.imageView && plus.subviews.lastObject != plus.imageView) [plus bringSubviewToFront:plus.imageView];
            NSNumber *pending = objc_getAssociatedObject(plus, kClearedBG);
            BOOL added = ![ControlText(c) isEqualToString:@"Add"] || (pending && CACurrentMediaTime() < pending.doubleValue);
            SetPlusSymbol(plus, added ? @"checkmark" : @"plus");
            continue;
        }
        [stack addObjectsFromArray:v.subviews];
    }
    gAddDebug = [NSString stringWithFormat:@" add=%d/%d", seenAdd, withCtl];
}

static void ArtistScan(UIWindow *w) {
    UIView *play = gArtistPlay ?: gArtistPage;
    if (play && play.window == w) { ArtistTick(play); }
    else {
        // The artist page is gone (back, or another tab): take our header with it.
        UIView *ov = gArtistOverlay;
        if (ov) { [ov removeFromSuperview]; gArtistOverlay = nil; }
        static CFTimeInterval last;
        if (CACurrentMediaTime() - last < 0.25) return;
        last = CACurrentMediaTime();
        gArtistPlay = nil;
        NSMutableArray *stack = [NSMutableArray arrayWithObject:w];
        int guard = 0;
        UIView *found = nil;
        NSMutableString *seen = [NSMutableString string];
        while (stack.count && guard++ < 6000 && !found) {
            UIView *v = stack.lastObject; [stack removeLastObject];
            if (v.hidden || v.alpha < 0.01 || [v isKindOfClass:[UITabBar class]] || v.tag == COLLAPSE_TAG || v.tag == ARTIST_TAG) continue;
            BOOL tappable = [v isKindOfClass:[UIControl class]] || v.gestureRecognizers.count;
            BOOL looks = v.bounds.size.width >= 24 && v.bounds.size.width <= 72 && LooksLikeArtistPlay(v);
            if (looks && !tappable) gArtistWhy = [gArtistWhy stringByAppendingString:@" notap"];
            if (tappable && looks) {
                ArtistTick(v);
                if (gArtistPlay == v) { found = v; break; }
                continue;
            }
            if (gArtistWhy && seen.length < 160) { [seen appendFormat:@"[%@] ", gArtistWhy]; gArtistWhy = nil; }
            [stack addObjectsFromArray:v.subviews];
        }
        if (!found) { if (![gArtistDebug containsString:@"no name"]) gArtistDebug = [NSString stringWithFormat:@"none %@", seen]; return; }
    }
    UIView *root = gArtistPlay;
    for (UIView *p = root; p; p = p.superview) if ([p isKindOfClass:[UICollectionView class]]) { root = p; break; }
    if (root && root != gArtistPlay) ArtistAddTick(root);
}

static BOOL IsMusicRed(UIColor *c);
// Album page: red labels / buttons (artist name, "Show Complete Album") -> white.
static NSString *gRedDebug = @"-";
static void RedToWhite(UIView *rowParent) {

    UIView *root = rowParent;
    for (UIView *p = rowParent; p; p = p.superview) if ([p isKindOfClass:[UIScrollView class]]) { root = p; break; }
    if (!objc_getAssociatedObject(root, kNoEffect)) { objc_setAssociatedObject(root, kNoEffect, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); root.tintColor = UIColor.labelColor; }
    int labels = 0;
    NSMutableString *redOther = [NSMutableString string];
    NSMutableArray *stack = [NSMutableArray arrayWithObject:root];
    int guard = 0;
    while (stack.count && guard++ < 4000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.hidden) continue;
        if ([v isKindOfClass:[UILabel class]]) {
            UILabel *l = (UILabel *)v;
            labels++;
            if ([l.text containsString:@"Complete"]) {
                CGFloat r = 0, g = 0, b = 0, a = 0;
                [[l.textColor resolvedColorWithTraitCollection:l.traitCollection] getRed:&r green:&g blue:&b alpha:&a];
                gRedDebug = [NSString stringWithFormat:@"%@ rgb=%.2f,%.2f,%.2f %@", NSStringFromClass([l class]), r, g, b, NSStringFromClass([l.superview class])];
            }
            if (IsMusicRed(l.textColor)) l.textColor = UIColor.labelColor;
            NSAttributedString *as = l.attributedText;
            if (as.length) {
                __block BOOL red = NO;
                [as enumerateAttribute:NSForegroundColorAttributeName inRange:NSMakeRange(0, as.length) options:0 usingBlock:^(id val, NSRange rg, BOOL *stop) { if ([val isKindOfClass:[UIColor class]] && IsMusicRed(val)) { red = YES; *stop = YES; } }];
                if (red) {
                    NSMutableAttributedString *m = [as mutableCopy];
                    [m addAttribute:NSForegroundColorAttributeName value:UIColor.labelColor range:NSMakeRange(0, m.length)];
                    l.attributedText = m;
                }
            }
            continue;
        }
        if ([v isKindOfClass:[UIButton class]]) {
            UIButton *bt = (UIButton *)v;
            if (IsMusicRed(bt.tintColor) && bt.titleLabel.text.length) bt.tintColor = UIColor.labelColor;
            if (IsMusicRed([bt titleColorForState:UIControlStateNormal])) [bt setTitleColor:UIColor.labelColor forState:UIControlStateNormal];
            UIButtonConfiguration *cfg = nil;
            if ([bt respondsToSelector:@selector(configuration)]) cfg = bt.configuration;
            if (cfg && IsMusicRed(cfg.baseForegroundColor)) { cfg.baseForegroundColor = UIColor.labelColor; bt.configuration = cfg; }
        }
        if (redOther.length < 120 && ![v isKindOfClass:[UIImageView class]] && IsMusicRed(v.tintColor) && v.subviews.count == 0) [redOther appendFormat:@"%@ ", NSStringFromClass([v class])];
        [stack addObjectsFromArray:v.subviews];
    }
    if (![gRedDebug containsString:@"rgb"] || redOther.length)
        gRedDebug = [NSString stringWithFormat:@"%@ root=%@ labels=%d redviews=%@", [gRedDebug containsString:@"rgb"] ? gRedDebug : @"", NSStringFromClass([root class]), labels, redOther];
}

// Our own back button: Music's is hidden (its look changed while scrolling and
// its icon vanished), ours pops the page.
static const void *kOurBack = &kOurBack;
@interface MPBack : NSObject
+ (instancetype)shared;
@end
@implementation MPBack
+ (instancetype)shared { static MPBack *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPBack new]; }); return t; }
- (void)tap:(UIButton *)b {
    UIView *music = MPWeakGet(b, kOurBack);
    UIResponder *r = music;
    while (r && ![r isKindOfClass:[UIViewController class]]) r = r.nextResponder;
    UINavigationController *nav = [(UIViewController *)r navigationController];
    if ([r isKindOfClass:[UINavigationController class]]) nav = (UINavigationController *)r;
    if (nav.viewControllers.count > 1) { [nav popViewControllerAnimated:YES]; return; }
    UIControl *c = [music isKindOfClass:[UIControl class]] ? (UIControl *)music : FirstControl(music, 0);
    Forward(c);
}
@end
#define BACK_TAG 0x4D504241
static __weak UIButton *gLastBack;
static void PlaceBack(UIView *back, UIWindow *w) {
    UIView *g = GlyphIn(back, 0);
    if (g && !CGAffineTransformIsIdentity(g.transform)) g.transform = CGAffineTransformIdentity;
    if (!CGAffineTransformIsIdentity(back.transform)) back.transform = CGAffineTransformIdentity;
    CGPoint gc = GlyphCenter(back, nil);
    CGPoint want = CGPointMake(TOPMARGIN + TOPBTN / 2, gc.y + TOPDY);
    if (fabs(gc.x - 30) > 50) return;   // page sliding in / out
    UIView *host = nil;
    for (UIView *p = back.superview; p && p != w; p = p.superview) {
        CGPoint q = [w convertPoint:want toView:p];
        if (CGRectContainsRect(p.bounds, CGRectMake(q.x - TOPBTN / 2, q.y - TOPBTN / 2, TOPBTN, TOPBTN)) && p.userInteractionEnabled) { host = p; break; }
    }
    if (!host) host = w;
    UIButton *b = MPWeakGet(back, kOurBack);
    if (!b || b.superview != host) {
        [b removeFromSuperview];
        b = [UIButton buttonWithType:UIButtonTypeCustom];
        b.tag = BACK_TAG;
        UIView *disc = [UIView new];
        disc.userInteractionEnabled = NO;
        disc.frame = CGRectMake(0, 0, TOPBTN, TOPBTN); disc.layer.cornerRadius = TOPBTN / 2;
        disc.backgroundColor = GlassFillDyn(); disc.tag = 77;
        disc.layer.borderWidth = 0.75; disc.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
        [b addSubview:disc];
        UIImageView *ch = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.backward" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:19 weight:UIImageSymbolWeightSemibold]]];
        ch.tintColor = GlassIcon(); ch.contentMode = UIViewContentModeCenter;
        ch.frame = CGRectMake(-1, 0, TOPBTN, TOPBTN); ch.userInteractionEnabled = NO;
        [b addSubview:ch];
        MPWeakSet(b, kOurBack, back);
        [b addTarget:[MPBack shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
        AttachJelly(b, disc);
        objc_setAssociatedObject(back, kOurBack, b, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [host addSubview:b];
    }
    MPWeakSet(b, kOurBack, back);
    if (host.subviews.lastObject != b) [host bringSubviewToFront:b];
    CGPoint q = [w convertPoint:want toView:host];
    CGRect bf = CGRectMake(round(q.x - TOPBTN / 2), round(q.y - TOPBTN / 2), TOPBTN, TOPBTN);
    if (!CGRectEqualToRect(b.frame, bf)) b.frame = bf;
    if (!back.layer.mask || [back.layer.mask.name isEqualToString:@"mp.glyphonly"]) back.layer.mask = [CALayer layer];
    [(UIView *)objc_getAssociatedObject(back, kFloatGlass) setHidden:YES];
    [(UIView *)objc_getAssociatedObject(back, kBackGlass) setHidden:YES];
    if (gLastBack && gLastBack != b) gLastBack.hidden = YES;
    gLastBack = b;
    GlassEdge([b viewWithTag:77]);
    b.hidden = back.hidden;
}

// A soft blur behind the status bar, always there (not while the player is up).
#define STATUSBLUR_TAG 0x4D505342
static void StatusBlur(UIWindow *w) {
    UIVisualEffectView *v = (UIVisualEffectView *)[w viewWithTag:STATUSBLUR_TAG];
    BOOL show = !PlayerIsUp(w, NULL) && w.safeAreaInsets.top > 0;
    if (!show) { v.hidden = YES; return; }
    CGFloat H = w.safeAreaInsets.top + 14;
    if (!v) {
        v = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterial]];
        v.tag = STATUSBLUR_TAG; v.userInteractionEnabled = NO;
        CAGradientLayer *m = [CAGradientLayer layer];
        m.colors = @[(id)UIColor.blackColor.CGColor, (id)UIColor.blackColor.CGColor, (id)UIColor.clearColor.CGColor];
        m.locations = @[@0, @0.6, @1];
        v.layer.mask = m;
        [w addSubview:v];
    }
    v.hidden = NO;
    if (v.alpha != 0.7) v.alpha = 0.7;
    CGRect f = CGRectMake(0, 0, w.bounds.size.width, H);
    if (!CGRectEqualToRect(v.frame, f)) { v.frame = f; v.layer.mask.frame = v.bounds; }
    UIView *dbg = [w viewWithTag:DEBUG_TAG];
    if (dbg) [w insertSubview:v belowSubview:dbg]; else if (w.subviews.lastObject != v) [w bringSubviewToFront:v];
}

// ---- Animated album cover in the full player (iOS 26) ----
// Music only plays motion covers on album pages. When one is showing, we keep its
// video player; when the full player opens on a song from that album, the same
// video plays on the player's artwork (looping, muted).
#define MOTION_TAG 0x4D504D4F
static __weak AVPlayer *gMotionPlayer;
static __weak UIView *gMotionPage;
static NSString *gMotionDebug = @"-";
static NSMutableString *gVideoSeen;
static NSString *PageTitleOf(UIView *v);
// Text a view shows: a label's text, its VoiceOver label, or (for Music's own
// text-drawing views) the string it keeps inside.
static NSString *DrawnText(UIView *v) {
    if ([v isKindOfClass:[UILabel class]]) return ((UILabel *)v).text ?: ((UILabel *)v).attributedText.string;
    if (v.accessibilityLabel.length) return v.accessibilityLabel;
    if (![NSStringFromClass([v class]) containsString:@"TextDrawing"]) return nil;
    for (Class c = [v class]; c && c != [UIView class]; c = class_getSuperclass(c)) {
        unsigned n = 0;
        Ivar *iv = class_copyIvarList(c, &n);
        for (unsigned i = 0; i < n; i++) {
            const char *enc = ivar_getTypeEncoding(iv[i]);
            if (!enc || enc[0] != '@') continue;
            id o = nil;
            @try { o = object_getIvar(v, iv[i]); } @catch (__unused id e) {}
            NSString *s = [o isKindOfClass:[NSAttributedString class]] ? ((NSAttributedString *)o).string : ([o isKindOfClass:[NSString class]] ? o : nil);
            if (s.length) { free(iv); return s; }
        }
        free(iv);
    }
    for (NSString *k in @[@"attributedText", @"text", @"string"]) {
        id o = nil;
        @try { o = [v valueForKey:k]; } @catch (__unused id e) {}
        if ([o isKindOfClass:[NSAttributedString class]]) return ((NSAttributedString *)o).string;
        if ([o isKindOfClass:[NSString class]] && [o length]) return o;
    }
    return nil;
}
static BOOL PageHasLabel(UIView *page, NSString *text) {
    if (!text.length) return NO;
    NSString *pt = PageTitleOf(page);
    if (pt.length && [pt caseInsensitiveCompare:text] == NSOrderedSame) return YES;
    NSString *t1 = text.lowercaseString;
    for (NSString *suf in @[@" - single", @" - ep"]) if ([t1 hasSuffix:suf]) t1 = [t1 substringToIndex:t1.length - suf.length];
    NSMutableArray *st = [NSMutableArray arrayWithObject:page];
    int g = 0;
    while (st.count && g++ < 1500) {
        UIView *v = st.lastObject; [st removeLastObject];
        NSString *l = DrawnText(v);
        if (l.length) {
            l = l.lowercaseString;
            for (NSString *suf in @[@" - single", @" - ep"]) if ([l hasSuffix:suf]) l = [l substringToIndex:l.length - suf.length];
            if ([l isEqualToString:t1] || [l hasPrefix:[t1 stringByAppendingString:@","]]) return YES;
        }
        if ([v isKindOfClass:[UILabel class]]) continue;
        [st addObjectsFromArray:v.subviews];
    }
    return NO;
}
static NSMapTable *gMotionByAlbum;   // album title -> its cover video player
// Loose key: lowercase, no " - Single"/" - EP", no "(feat. ...)" / "[...]",
// letters and digits only, so the page text and the now-playing info line up.
static NSString *AlbumKey(NSString *s) {
    s = s.lowercaseString ?: @"";
    for (NSString *suf in @[@" - single", @" - ep"]) if ([s hasSuffix:suf]) s = [s substringToIndex:s.length - suf.length];
    NSMutableString *o = [NSMutableString string];
    int depth = 0;
    for (NSUInteger i = 0; i < s.length; i++) {
        unichar c = [s characterAtIndex:i];
        if (c == '(' || c == '[') { depth++; continue; }
        if (c == ')' || c == ']') { if (depth) depth--; continue; }
        if (depth) continue;
        if ([[NSCharacterSet alphanumericCharacterSet] characterIsMember:c]) [o appendFormat:@"%C", c];
    }
    return o.length ? o : s;
}
// Every string a view draws (Music's text views keep more than one; the first
// one isn't always the text you see).
static void DrawnTextsInto(UIView *v, NSMutableSet *out) {
    if ([v isKindOfClass:[UILabel class]]) { NSString *t = ((UILabel *)v).text ?: ((UILabel *)v).attributedText.string; if (t.length) [out addObject:t]; return; }
    if (v.accessibilityLabel.length) [out addObject:v.accessibilityLabel];
    if (![NSStringFromClass([v class]) containsString:@"TextDrawing"]) return;
    for (Class c = [v class]; c && c != [UIView class]; c = class_getSuperclass(c)) {
        unsigned n = 0;
        Ivar *iv = class_copyIvarList(c, &n);
        for (unsigned i = 0; i < n; i++) {
            const char *enc = ivar_getTypeEncoding(iv[i]);
            if (!enc || enc[0] != '@') continue;
            // Text ivars only: a weak / unowned one (a delegate, a parent) may point
            // at something already freed, and touching it would crash Music.
            const char *nm = ivar_getName(iv[i]);
            NSString *name = nm ? [@(nm) lowercaseString] : @"";
            if (![name containsString:@"text"] && ![name containsString:@"string"] && ![name containsString:@"title"]) continue;
            if ([name containsString:@"delegate"] || [name containsString:@"weak"] || [name containsString:@"parent"] || [name containsString:@"owner"]) continue;
            id o = nil;
            @try { o = object_getIvar(v, iv[i]); } @catch (__unused id e) {}
            NSString *t = [o isKindOfClass:[NSAttributedString class]] ? ((NSAttributedString *)o).string : ([o isKindOfClass:[NSString class]] ? o : nil);
            if (t.length > 1 && t.length < 160) [out addObject:t];
        }
        free(iv);
    }
    for (NSString *k in @[@"attributedText", @"text", @"string"]) {
        id o = nil;
        @try { o = [v valueForKey:k]; } @catch (__unused id e) {}
        NSString *t = [o isKindOfClass:[NSAttributedString class]] ? ((NSAttributedString *)o).string : ([o isKindOfClass:[NSString class]] ? o : nil);
        if (t.length > 1 && t.length < 160) [out addObject:t];
    }
}
static NSMutableArray *gMotionKeep;          // the last few cover players, kept alive
static CFTimeInterval gMotionPageSeenAt;     // last time an album page with a cover video was on screen
static __weak AVPlayer *gMotionPageSeenPlayer;
static NSString *PageTitleOf(UIView *v);
// The song playing right now (the pill only refreshes when it's showing, so with
// the player open the album / title went stale and the old video stayed).
static void RefreshNowPlaying(void) {
    static CFTimeInterval last;
    if (CACurrentMediaTime() - last < 0.4) return;
    last = CACurrentMediaTime();
    static void (*get)(dispatch_queue_t, void (^)(CFDictionaryRef));
    if (!get) {
        void *h = dlopen("/System/Library/PrivateFrameworks/MediaRemote.framework/MediaRemote", RTLD_LAZY);
        if (h) get = (void (*)(dispatch_queue_t, void (^)(CFDictionaryRef)))dlsym(h, "MRMediaRemoteGetNowPlayingInfo");
    }
    if (!get) return;
    get(dispatch_get_main_queue(), ^(CFDictionaryRef cd) {
        if (gOtherApp) return;   // another app's video, not Music's song
        NSDictionary *d = (__bridge NSDictionary *)cd;
        NSString *al = d[@"kMRMediaRemoteNowPlayingInfoAlbum"], *ti = d[@"kMRMediaRemoteNowPlayingInfoTitle"];
        if ([al isKindOfClass:[NSString class]]) gNowAlbum = al;
        if ([ti isKindOfClass:[NSString class]]) gNowTitle = ti;
        NSString *ar = d[@"kMRMediaRemoteNowPlayingInfoArtist"];
        if ([ar isKindOfClass:[NSString class]]) gNowArtist = ar;
    });
}
// Saved covers: album -> its cover video's URL, kept in Music's own settings so
// a cover found once plays every time after (no need to open the album again).
static NSString *MotionURLOf(AVPlayer *p) {
    AVAsset *a = p.currentItem.asset;
    return [a isKindOfClass:[AVURLAsset class]] ? ((AVURLAsset *)a).URL.absoluteString : nil;
}
static void SaveMotionCover(NSString *album, AVPlayer *p) {
    NSString *u = MotionURLOf(p), *k = AlbumKey(album ?: @"");
    if (!gMotionCovers || !u.length || k.length < 1) return;
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    NSMutableDictionary *m = [[d dictionaryForKey:@"mp.motionCovers3"] mutableCopy] ?: [NSMutableDictionary dictionary];
    if ([m[k] isEqualToString:u]) return;
    if (m.count >= 400) [m removeObjectForKey:m.allKeys.firstObject];   // keep the list small
    m[k] = u;
    [d setObject:m forKey:@"mp.motionCovers3"];
}
static NSString *SavedMotionURL(NSString *album) {
    if (!gMotionCovers || !album.length) return nil;
    return [[NSUserDefaults standardUserDefaults] dictionaryForKey:@"mp.motionCovers3"][AlbumKey(album)];
}
// Our own looping, muted player for a saved cover.
static AVQueuePlayer *gOwnMotion;
static AVPlayerLooper *gOwnLooper;
static NSString *gOwnURL;
static void PauseOwnMotion(void) {
    if (gOwnMotion && gOwnMotion.rate != 0) [gOwnMotion pause];
}
static void ForgetMotionCover(NSString *album) {
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    NSMutableDictionary *m = [[d dictionaryForKey:@"mp.motionCovers3"] mutableCopy];
    if (!m[AlbumKey(album ?: @"")]) return;
    [m removeObjectForKey:AlbumKey(album ?: @"")];
    [d setObject:m forKey:@"mp.motionCovers3"];
}
static AVPlayer *OwnMotionPlayer(NSString *url) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        // Never keep a cover video running while Music is in the background.
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(__unused NSNotification *n) { PauseOwnMotion(); }];
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidReceiveMemoryWarningNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(__unused NSNotification *n) {
            [gOwnMotion pause]; [gOwnLooper disableLooping]; gOwnLooper = nil; gOwnMotion = nil; gOwnURL = nil;
            [gMotionKeep removeAllObjects];
        }];
    });
    if (![url isEqualToString:gOwnURL] || !gOwnMotion) {
        NSURL *u = [NSURL URLWithString:url];
        if (!u) return nil;
        [gOwnMotion pause];
        AVPlayerItem *it = [AVPlayerItem playerItemWithURL:u];
        gOwnMotion = [AVQueuePlayer queuePlayerWithItems:@[]];
        gOwnMotion.muted = YES;
        gOwnMotion.preventsDisplaySleepDuringVideoPlayback = NO;
        gOwnLooper = [AVPlayerLooper playerLooperWithPlayer:gOwnMotion templateItem:it];
        gOwnURL = url;
        [gOwnMotion play];
    }
    if (gOwnMotion.currentItem.status == AVPlayerItemStatusFailed || gOwnLooper.status == AVPlayerLooperStatusFailed) return nil;
    return gOwnMotion;
}
static void MotionTick(UIWindow *w) {
    if (PlayerIsUp(w, NULL) || CACurrentMediaTime() - gMotionPageSeenAt < 3) RefreshNowPlaying();
    // You hit Play on an album page with a cover video: the song that starts is from
    // that album, so tie the two together even if the page's title couldn't be read.
    // Only when YOU tapped on that album page just before (Play / a song row):
    // a song that changes by itself (autoplay, skip) must never take the cover.
    static NSString *lastAlbum;
    if (gNowAlbum.length && ![gNowAlbum isEqualToString:lastAlbum]) {
        lastAlbum = gNowAlbum;
        AVPlayer *sp = gMotionPageSeenPlayer;
        UIView *tp = gMotionTapPage;
        BOOL pageOnTop = tp.window != nil && gRowParent.window != nil && [gRowParent isDescendantOfView:tp];
        if (gMotionCovers && sp && pageOnTop && CACurrentMediaTime() - gMotionTapAt < 6) {
            gMotionTapAt = 0;
            if (!gMotionByAlbum) gMotionByAlbum = [NSMapTable strongToWeakObjectsMapTable];
            [gMotionByAlbum setObject:sp forKey:AlbumKey(gNowAlbum)];
            SaveMotionCover(gNowAlbum, sp);
        }
    }
    // 1. On an album page with a motion cover: remember its player.
    UIView *rp = gRowParent;
    static NSString *videoDebug = @"";
    if (rp.window == w) {
        // The whole album page (its view controller's view): the cover video sits
        // behind the list, not inside it.
        UIResponder *r = rp;
        while (r && ![r isKindOfClass:[UIViewController class]]) r = r.nextResponder;
        UIView *page = ((UIViewController *)r).view ?: rp;
        static CFTimeInterval lastScan;
        if (CACurrentMediaTime() - lastScan > 0.5) {
            lastScan = CACurrentMediaTime();
            gVideoSeen = [NSMutableString string];
            // The cover video: a big player layer above the album's Play row (not a
            // music-video tile or anything else further down the page).
            CGFloat rowTop = [rp convertPoint:CGPointZero toView:nil].y;
            NSMutableArray *ls = [NSMutableArray arrayWithObject:page.layer];
            AVPlayerLayer *pick = nil;
            int g = 0;
            while (ls.count && g++ < 3000) {
                CALayer *l = ls.lastObject; [ls removeLastObject];
                if ([l isKindOfClass:[AVPlayerLayer class]] && ((AVPlayerLayer *)l).player && !l.hidden) {
                    CGRect f = [l convertRect:l.bounds toLayer:w.layer];
                    if (f.size.width >= w.bounds.size.width * 0.6 && CGRectGetMinY(f) < rowTop) { pick = (AVPlayerLayer *)l; break; }
                    if (gVideoSeen.length < 120) [gVideoSeen appendFormat:@"skip%.0fx%.0f@%.0f ", f.size.width, f.size.height, f.origin.y];
                }
                [ls addObjectsFromArray:l.sublayers ?: @[]];
            }
            if (pick.player) {
                gMotionPlayer = pick.player; gMotionPage = page;
                gMotionPageSeenAt = CACurrentMediaTime(); gMotionPageSeenPlayer = pick.player;
                gMotionTapPage = page;
                if (!gMotionKeep) gMotionKeep = [NSMutableArray array];
                if (![gMotionKeep containsObject:pick.player]) {
                    [gMotionKeep addObject:pick.player];
                    while (gMotionKeep.count > 2) [gMotionKeep removeObjectAtIndex:0];
                }
                // Remembered per album (every text in the header above the Play row, as
                // Music draws the title without a label), so the player finds it later.
                if (!gMotionByAlbum) gMotionByAlbum = [NSMapTable strongToWeakObjectsMapTable];
                NSMutableArray *keys = [NSMutableArray array];
                NSString *pt = PageTitleOf(rp);
                if (pt.length) [keys addObject:pt];
                NSMutableArray *vs = [NSMutableArray arrayWithObject:page];
                int gv = 0;
                while (vs.count && gv++ < 1500 && keys.count < 12) {
                    UIView *v = vs.lastObject; [vs removeLastObject];
                    if (v.hidden) continue;
                    CGRect vf = [v convertRect:v.bounds toView:nil];
                    if (CGRectGetMinY(vf) > rowTop) continue;
                    NSMutableSet *ts = [NSMutableSet set];
                    DrawnTextsInto(v, ts);
                    if (ts.count) { [keys addObjectsFromArray:ts.allObjects]; continue; }
                    [vs addObjectsFromArray:v.subviews];
                }
                for (NSString *k in keys) [gMotionByAlbum setObject:pick.player forKey:AlbumKey(k)];
                [gVideoSeen appendFormat:@"cover keys=%@", [keys componentsJoinedByString:@"/"]];
            }
            videoDebug = [gVideoSeen copy];
        }
    }
    // 2. Full player up: put the video on its artwork when the album matches.
    UIView *pv = nil;
    BOOL up = PlayerIsUp(w, &pv);
    UIView *art = nil;
    NSMutableString *cands = [NSMutableString string];
    if (up) {
        // The artwork: the biggest square-ish view showing a picture (an image view,
        // or a view whose layer holds the image).
        CGFloat best = 0;
        NSMutableArray *st = [NSMutableArray arrayWithObject:pv];
        int g = 0;
        while (st.count && g++ < 900) {
            UIView *v = st.lastObject; [st removeLastObject];
            if (v.hidden || v.alpha < 0.01 || v.tag == MOTION_TAG || v.tag == PLAYERDEBUG_TAG) continue;
            CGSize s = v.bounds.size;
            BOOL square = s.width > w.bounds.size.width * 0.3 && fabs(s.width - s.height) < 12;
            BOOL pic = ([v isKindOfClass:[UIImageView class]] && ((UIImageView *)v).image) || v.layer.contents != nil || [NSStringFromClass([v class]) containsString:@"Artwork"];
            if (square && cands.length < 140) [cands appendFormat:@"%@%@ %.0f ", NSStringFromClass([v class]), pic ? @"*" : @"", s.width];
            if (square && pic && s.width * s.height >= best) { best = s.width * s.height; art = v; }
            [st addObjectsFromArray:v.subviews];
        }
    }
    gPlayerArt = art;
    static __weak UIView *shown;
    AVPlayer *mp = gMotionPlayer;
    // This album's own cover video (by title), else the last page's if it matches.
    AVPlayer *byTitle = nil;
    for (NSString *k in gMotionByAlbum.keyEnumerator.allObjects) if ([AlbumKey(k) isEqualToString:AlbumKey(gNowAlbum ?: @"")]) { byTitle = [gMotionByAlbum objectForKey:k]; break; }
    // (No matching by the page's song list anymore: it also lists OTHER albums
    // under "More by" / "Other Versions", which gave covers to the wrong album.)
    if (byTitle) SaveMotionCover(gNowAlbum, byTitle);
    // Prefer the saved cover (our own looping player): it works on every launch.
    NSString *savedURL = SavedMotionURL(gNowAlbum);
    if (savedURL.length) {
        AVPlayer *own = OwnMotionPlayer(savedURL);
        if (own) byTitle = own;
        // The saved link stopped working (expired): forget it, it's learned again
        // the next time you play that album from its page.
        else if ([gOwnURL isEqualToString:savedURL]) { ForgetMotionCover(gNowAlbum); gOwnMotion = nil; gOwnLooper = nil; gOwnURL = nil; }
    }
    if (!gMotionCovers) byTitle = nil;
    if (byTitle) mp = byTitle;
    // Song changed: drop the old video at once, then match again.
    static NSString *lastSong;
    if (gNowTitle && ![gNowTitle isEqualToString:lastSong]) {
        lastSong = gNowTitle;
        [shown removeFromSuperview];
        if (art) MPWeakSet(art, &gMotionByAlbum, nil);
    }
    BOOL match = up && art && mp && byTitle;
    if (match && MPWeakGet(art, &gMotionByAlbum) != mp) {
        // A different song's video was showing: swap it.
        [[art viewWithTag:MOTION_TAG] removeFromSuperview];
        MPWeakSet(art, &gMotionByAlbum, mp);
    }
    if (!match) {
        [shown removeFromSuperview];
        PauseOwnMotion();   // nothing on screen: no video decoding / data in the background
        gMotionDebug = [NSString stringWithFormat:@"player=%d art=%d video=%d song=%@ albums=%lu pages=%lu album=%@ page=%d match=%d saved=%lu on=%d seen=%@ cands=%@", up, art != nil, mp != nil, gNowTitle, (unsigned long)gMotionByAlbum.count, (unsigned long)0, gNowAlbum, gMotionPage != nil, gMotionPage ? PageHasLabel(gMotionPage, gNowAlbum) : 0, (unsigned long)[[NSUserDefaults standardUserDefaults] dictionaryForKey:@"mp.motionCovers3"].count, gMotionCovers, videoDebug, cands];
        return;
    }
    UIView *mv = [art viewWithTag:MOTION_TAG];
    if (!mv) {
        [shown removeFromSuperview];
        mv = [[UIView alloc] initWithFrame:art.bounds];
        mv.tag = MOTION_TAG; mv.userInteractionEnabled = NO; mv.clipsToBounds = YES;
        mv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        AVPlayerLayer *l = [AVPlayerLayer playerLayerWithPlayer:mp];
        l.videoGravity = AVLayerVideoGravityResizeAspectFill;
        l.name = @"mp.motion";
        [mv.layer addSublayer:l];
        [art addSubview:mv];
        shown = mv;
    }
    CGFloat r = MAX(art.layer.cornerRadius, art.superview.layer.cornerRadius);
    if (mv.layer.cornerRadius != r) { mv.layer.cornerRadius = r; mv.layer.cornerCurve = kCACornerCurveContinuous; }
    for (CALayer *l in mv.layer.sublayers) if ([l.name isEqualToString:@"mp.motion"] && !CGRectEqualToRect(l.frame, mv.bounds)) {
        [CATransaction begin]; [CATransaction setDisableActions:YES]; l.frame = mv.bounds; [CATransaction commit];
    }
    // Keep it moving: muted, and looped from the start when it ends.
    if (!mp.muted) mp.muted = YES;
    if (mp.rate == 0 && mp.currentItem) {
        if (CMTimeCompare(mp.currentTime, mp.currentItem.duration) >= 0 || mp.currentItem.status == AVPlayerItemStatusReadyToPlay) {
            if (CMTIME_IS_NUMERIC(mp.currentItem.duration) && CMTimeCompare(mp.currentTime, mp.currentItem.duration) >= 0) [mp seekToTime:kCMTimeZero];
            [mp play];
        }
    }
    gMotionDebug = [NSString stringWithFormat:@"showing on %@ rate=%.1f", NSStringFromClass([art class]), mp.rate];
}

static void FloatTick(UIWindow *w) {
    @try { MotionTick(w); } @catch (__unused id e) {}
    if (PlayerIsUp(w, NULL)) return;   // the player's ••• is not a page button
    if (!w || !gNavGlass) return;
    CGFloat top = w.safeAreaInsets.top, band = top + 80, W = w.bounds.size.width;
    // Icons in the top band (any view), then the small square-ish view holding each.
    NSMutableArray *found = [NSMutableArray array];
    NSMutableArray *stack = [NSMutableArray arrayWithObject:w];
    int guard = 0;
    while (stack.count && guard++ < 8000) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v.hidden || v.alpha < 0.01 || [v isKindOfClass:[UITabBar class]] || v.tag == COLLAPSE_TAG || v.tag == DEBUG_TAG || v.tag == NAVGLASS_TAG || v.tag == SHARE_TAG || v.tag == FLOATGLASS_TAG || v.tag == 0x4D504156 || v.tag == 0x4D504544 || v.tag == BACK_TAG) continue;
        CGRect f = [v convertRect:v.bounds toView:nil];
        if (f.origin.y > band || CGRectGetMaxY(f) < top - 20) continue;
        if ([v isKindOfClass:[UIImageView class]] && ((UIImageView *)v).image && f.size.width <= 40 && f.size.height <= 40 && CGRectGetMidY(f) < band && CGRectGetMidY(f) > top - 10) {
            [found addObject:v];
            continue;
        }
        [stack addObjectsFromArray:v.subviews];
    }
    UIView *back = nil, *more = nil, *dl = nil;
    NSMutableArray *dbg = [NSMutableArray array];
    for (UIImageView *iv in found) {
        UIView *holder = iv;
        for (UIView *p = iv.superview; p && p != w; p = p.superview) {
            CGSize z = p.bounds.size;
            if (z.width > 70 || z.height > 70) break;
            holder = p;
            if ([p isKindOfClass:[UIControl class]]) break;
        }
        BOOL inList = NO;
        for (UIView *p = holder; p && p != w; p = p.superview) if ([p isKindOfClass:[UIScrollView class]]) { inList = YES; break; }
        if (inList) continue;
        NSString *d = iv.image.description.lowercaseString;
        NSString *sym = @"?";
        NSRange r = [d rangeOfString:@"symbol("];
        if (r.location != NSNotFound) { NSString *rest = [d substringFromIndex:r.location]; sym = [rest substringToIndex:MIN(rest.length, (NSUInteger)40)]; }
        CGFloat x = CGRectGetMidX([iv convertRect:iv.bounds toView:nil]);
        if (dbg.count < 4) [dbg addObject:[NSString stringWithFormat:@"%@@%.0f(%@)", sym, x, NSStringFromClass([holder class])]];
        if ([d containsString:@"ellipsis"]) more = holder;
        else if (([d containsString:@"chevron.left"] || [d containsString:@"chevron.backward"]) && x < W / 3) back = holder;
        else if (x > W / 2) dl = holder;   // download in any state: arrow, progress (stop), checkmark
    }
    if (back) PlaceBack(back, w);
    else gLastBack.hidden = YES;
    StatusBlur(w);
    // Mid-download Music swaps in a progress view with no image; keep the last one we caught.
    if (!dl && gSlotView && gSlotView.window == w) {
        CGRect sf = [gSlotView convertRect:gSlotView.bounds toView:nil];
        if (CGRectGetMidY(sf) < band && CGRectGetMidX(sf) > W / 2) dl = gSlotView;
    }
    gMoreBtn = more;
    BOOL album = gRowParent && gRowParent.window == w;
    if (dl && album) { gSlotView = dl; HideTopDownload(dl); }
    @try { ArtistScan(w); } @catch (__unused id e) {}
    BOOL artist = (gArtistPlay && gArtistPlay.window == w) || (gArtistPage && gArtistPage.window == w);
    if (artist && dl) { UIView *sg = GlyphIn(dl, 0); if ([sg isKindOfClass:[UIImageView class]] && [((UIImageView *)sg).image.description containsString:@"star"]) { gArtistStar = dl; HideTopDownload(dl); } }
    PlaceSharePair(album || artist ? more : nil);
    static __weak UIView *favMore;
    if (artist && more && more != favMore) { favMore = more; @try { RefreshArtistFav(); } @catch (__unused id e) {} }
    if (!album && !artist && more) GlassCircleFor((UIControl *)more, TOPBTN);
    if (gRowParent && gRowParent.window == w) { RedToWhite(gRowParent); @try { AlbumColors(gRowParent); } @catch (__unused id e) {} }
    gFloatDebug = [NSString stringWithFormat:@"motion: %@ | upnext: %@ | search: %@ | artist: %@ | share: %@ | red: %@ | %lu icons back=%@ more=%@ dl=%@ | %@", gMotionDebug, gUpNextDebug, gSearchDebug, gArtistDebug, gShareDebug, gRedDebug, (unsigned long)found.count, NSStringFromClass([back class]), NSStringFromClass([more class]), NSStringFromClass([dl class]), [dbg componentsJoinedByString:@" "]];
}

// Music's top buttons (Swift SymbolButton): when the download one changes state
// it's a fresh view; pick it up right away so the row circle keeps mirroring it.
static IMP gSymLayoutOrig;
static void SymLayoutHook(UIView *self, SEL _cmd) {
    if (gSymLayoutOrig) ((void (*)(id, SEL))gSymLayoutOrig)(self, _cmd);
    static BOOL busy;
    if (busy || !gAlbum) return;
    @try {
        UIWindow *w = self.window;
        if (!w) return;
        CGRect f = [self convertRect:self.bounds toView:nil];
        if (CGRectGetMidY(f) > w.safeAreaInsets.top + 80) {
            if (LooksLikeArtistPlay(self)) { busy = YES; @try { ArtistTick(self); } @catch (__unused id e) {} busy = NO; }
            return;
        }
        if (CGRectGetMidX(f) < w.bounds.size.width / 2) return;
        UIView *g = GlyphIn(self, 0);
        BOOL more = [((UIImageView *)g).image.description containsString:@"ellipsis"];
        // Done right here, inside Music's own layout pass, so Apple's version is
        // never put on screen, not even for one frame.
        if (more) StripMusicCircle(self);
        else {
            if (!self.layer.mask) self.layer.mask = [CALayer layer];
            self.userInteractionEnabled = NO;   // taps go to our share button
            if (self == gSlotView && gRowParent.window == w) return;
            gSlotView = self;
        }
        // The rest waits for the next run-loop turn (once), so moving our views
        // can never re-trigger this layout in a loop.
        static BOOL queued;
        if (!queued) {
            queued = YES;
            __weak UIWindow *ww = w;
            dispatch_async(dispatch_get_main_queue(), ^{
                queued = NO;
                UIWindow *win = ww;
                if (!win) return;
                busy = YES;
                @try { AlbumTick(win); FloatTick(win); } @catch (__unused id e) {}
                busy = NO;
            });
        }
    } @catch (__unused id e) { busy = NO; }
}
static IMP gHeadPlayLayoutOrig;
static void HeadPlayLayoutHook(UIView *self, SEL _cmd) {
    if (gHeadPlayLayoutOrig) ((void (*)(id, SEL))gHeadPlayLayoutOrig)(self, _cmd);
    static BOOL busy;
    if (busy) return;
    busy = YES;
    @try {
        if (self.window && !InBottomBars(self)) {
            // Its class alone says "artist header": hide it before it's ever drawn.
            ArtistTick(self);
        }
    } @catch (__unused id e) {}
    busy = NO;
}
static IMP gHeadPlayWinOrig;
static void HeadPlayWinHook(UIView *self, SEL _cmd) {
    if (gHeadPlayWinOrig) ((void (*)(id, SEL))gHeadPlayWinOrig)(self, _cmd);
    @try { if (self.window && !InBottomBars(self)) ArtistTick(self); } @catch (__unused id e) {}
}
// Each hook once, and retried until its class exists (a cold start right after
// a reboot can load Music's classes later than the tweak).
static BOOL HookSymbolButtonOnce(void) {
    static BOOL hpDone, symDone;
    if (!hpDone) {
        Class hp = objc_getClass("MusicPageHeaderPlayButton") ?: objc_getClass("MusicApplication.MusicPageHeaderPlayButton");
        if (hp) {
            MSHookMessageEx(hp, @selector(layoutSubviews), (IMP)HeadPlayLayoutHook, &gHeadPlayLayoutOrig);
            MSHookMessageEx(hp, @selector(didMoveToWindow), (IMP)HeadPlayWinHook, &gHeadPlayWinOrig);
            hpDone = YES;
        }
    }
    if (!symDone) {
        Class sym = objc_getClass("MusicApplication.SymbolButton");
        if (sym) { MSHookMessageEx(sym, @selector(layoutSubviews), (IMP)SymLayoutHook, &gSymLayoutOrig); symDone = YES; }
    }
    return hpDone && symDone;
}
static void HookSymbolButton(void) {
    if (HookSymbolButtonOnce()) return;
    dispatch_async(dispatch_get_main_queue(), ^{
        __block int tries = 0;
        [NSTimer scheduledTimerWithTimeInterval:0.3 repeats:YES block:^(NSTimer *tm) {
            if (HookSymbolButtonOnce() || ++tries > 200) [tm invalidate];
        }];
    });
}

static UINavigationBar *TopNavBar(UIWindow *w) {
    UIViewController *vc = w.rootViewController;
    while (vc.presentedViewController && !vc.presentedViewController.isBeingDismissed) vc = vc.presentedViewController;
    if ([vc isKindOfClass:[UITabBarController class]]) vc = ((UITabBarController *)vc).selectedViewController;
    if ([vc isKindOfClass:[UINavigationController class]]) return ((UINavigationController *)vc).navigationBar;
    return vc.navigationController.navigationBar;
}

// Opening and closing the full player resets the bar without laying out the
// tab bar again, so nothing re-shrank it. Check a few times a second (cheap:
// it only compares a transform) and re-apply once the bar is settled.
#pragma mark - iOS 26 queue pill row

static __weak UIControl *gQShuffle, *gQRepeat, *gQAuto;
static __weak UIScrollView *gQueueTable;

static UIView *FindQueueHeader(UIView *v, int depth) {
    for (UIView *s in v.subviews) {
        if (s.hidden) continue;
        if ([NSStringFromClass([s class]) containsString:@"NowPlayingQueueHeaderView"]) return s;
        if (depth < 22) { UIView *f = FindQueueHeader(s, depth + 1); if (f) return f; }
    }
    return nil;
}

static void CollectControls(UIView *v, int depth, NSMutableArray *out) {
    for (UIView *s in v.subviews) {
        if ([s isKindOfClass:[UIControl class]]) { [out addObject:s]; continue; }
        if (depth < 8) CollectControls(s, depth + 1, out);
    }
}

// A header button is "on" if it's selected or has a filled background (Music
// draws active toggles with a red rounded square behind the icon).
static BOOL ToggleOn(UIControl *c) {
    if (!c) return NO;
    if (c.isSelected) return YES;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:c];
    int n = 0;
    while (stack.count && n++ < 40) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if (v != c && v.backgroundColor && CGColorGetAlpha(v.backgroundColor.CGColor) > 0.3 &&
            v.bounds.size.width >= c.bounds.size.width * 0.7) return YES;
        [stack addObjectsFromArray:v.subviews];
    }
    return NO;
}

static void StyleQueuePill(UIButton *b, NSString *symbol, BOOL on) {
    UIButtonConfiguration *cfg = b.configuration ?: [UIButtonConfiguration filledButtonConfiguration];
    UIColor *bg = on ? [UIColor colorWithWhite:0.56 alpha:1] : [UIColor colorWithWhite:0.17 alpha:1];
    UIColor *fg = on ? UIColor.blackColor : UIColor.whiteColor;
    if ([cfg.baseBackgroundColor isEqual:bg] && [cfg.baseForegroundColor isEqual:fg] &&
        [objc_getAssociatedObject(b, kQueueTable) isEqual:symbol]) return;
    cfg.cornerStyle = UIButtonConfigurationCornerStyleCapsule;
    cfg.baseBackgroundColor = bg;
    cfg.baseForegroundColor = fg;
    cfg.image = [UIImage systemImageNamed:symbol withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:17 weight:UIImageSymbolWeightSemibold]];
    cfg.contentInsets = NSDirectionalEdgeInsetsZero;
    b.configuration = cfg;
    objc_setAssociatedObject(b, kQueueTable, symbol, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

// Repeat One: Music's repeat button switches to the "repeat.1" symbol.
static BOOL ImageIsRepeatOne(UIImage *img) {
    return img && [img.description containsString:@"repeat.1"];
}
static BOOL RepeatOneOn(UIControl *c) {
    if (!c) return NO;
    if ([c isKindOfClass:[UIButton class]] && ImageIsRepeatOne(((UIButton *)c).currentImage)) return YES;
    NSMutableArray *stack = [NSMutableArray arrayWithObject:c];
    int n = 0;
    while (stack.count && n++ < 40) {
        UIView *v = stack.lastObject; [stack removeLastObject];
        if ([v isKindOfClass:[UIImageView class]] && ImageIsRepeatOne(((UIImageView *)v).image)) return YES;
        [stack addObjectsFromArray:v.subviews];
    }
    NSString *val = c.accessibilityValue.lowercaseString;
    if ([val containsString:@"one"] || [val containsString:@"song"] || [val containsString:@"1"]) return YES;
    return [MPMusicPlayerController systemMusicPlayer].repeatMode == MPMusicRepeatModeOne;
}

static const void *kQueueRowObj = &kQueueRowObj;
static UIView *QueueRowOf(UIScrollView *list) { return objc_getAssociatedObject(list, kQueueRowObj); }
static void RefreshQueueRow(void) {
    UIScrollView *table = gQueueTable;
    UIView *row = QueueRowOf(table);
    if (!row) return;
    BOOL repeatOne = RepeatOneOn(gQRepeat);
    StyleQueuePill([row viewWithTag:11], @"shuffle", ToggleOn(gQShuffle));
    StyleQueuePill([row viewWithTag:12], repeatOne ? @"repeat.1" : @"repeat", repeatOne || ToggleOn(gQRepeat));
    StyleQueuePill([row viewWithTag:13], @"infinity", ToggleOn(gQAuto));
    [row viewWithTag:13].hidden = gQAuto == nil;
}

@interface MPQueueTarget : NSObject
+ (instancetype)shared;
@end
@implementation MPQueueTarget
+ (instancetype)shared { static MPQueueTarget *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPQueueTarget new]; }); return t; }
- (void)tap:(UIButton *)b {
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    UIControl *c = b.tag == 11 ? gQShuffle : (b.tag == 12 ? gQRepeat : gQAuto);
    Forward(c);
    // Music updates its button a moment later; mirror it quickly.
    dispatch_async(dispatch_get_main_queue(), ^{ RefreshQueueRow(); });
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ RefreshQueueRow(); });
}
@end

static __weak UIView *gQueueHeader;

static void LayoutPillButtons(UIView *row) {
    CGFloat pad = 20, gap = 10, h = 40, n = 3, W = row.bounds.size.width;
    CGFloat w = (W - pad * 2 - gap * (n - 1)) / n;
    for (int i = 0; i < 3; i++) {
        UIView *b = [row viewWithTag:11 + i];
        CGRect bf = CGRectMake(pad + i * (w + gap), (QUEUE_EXTRA - h) / 2, w, h);
        if (!CGRectEqualToRect(b.frame, bf)) b.frame = bf;
    }
}


// The pill row lives inside the list, in the 54pt just above what's scrolled
// into view. With the list slid down 54pt, that band lands exactly where the
// top of the list used to be, and it moves/fades with the list.
static void PositionQueueRow(UIScrollView *list) {
    UIView *row = QueueRowOf(list);
    UIView *host = list.superview;
    UIWindow *w = list.window;
    if (!row || !host || !w) return;
    if (row.superview != host) { [row removeFromSuperview]; [host addSubview:row]; }
    // Pills go right under the song row (the ••• sits in that row), like iOS 26.
    UIView *more = gPlayerMoreQ;
    CGFloat anchor;
    if (more.window == w) anchor = [more convertPoint:CGPointMake(0, more.bounds.size.height / 2) toView:nil].y + 36;
    else anchor = [list convertPoint:CGPointMake(0, list.bounds.origin.y) toView:nil].y + 50;
    if (more.window == w && anchor > w.safeAreaInsets.top + 220) {
        // Scrolled up into History: the song row slides down with it. Pills hide,
        // the whole list shows; everything comes back when scrolled down again.
        if (!row.hidden) [UIView animateWithDuration:0.15 animations:^{ row.alpha = 0; } completion:^(BOOL d) { row.hidden = YES; }];
        if ([list.layer.mask.name isEqualToString:@"mp.queue"]) list.layer.mask = nil;
        return;
    }
    if (row.hidden || row.alpha < 1) { row.hidden = NO; [UIView animateWithDuration:0.15 animations:^{ row.alpha = 1; }]; }
    CGRect rw = CGRectMake(0, anchor, w.bounds.size.width, QUEUE_EXTRA);
    CGRect rf = [host convertRect:rw fromView:nil];
    rf.origin.x = list.frame.origin.x; rf.size.width = list.frame.size.width;
    if (!CGRectEqualToRect(row.frame, rf)) row.frame = rf;
    if ([host.subviews indexOfObject:row] < [host.subviews indexOfObject:list]) [host insertSubview:row aboveSubview:list];
    if (list.hidden || list.alpha < 0.05) row.hidden = YES;
    {
        // Increase Contrast: solid black behind the pills; otherwise see-through.
        UIColor *want = HighContrast() ? UIColor.systemBackgroundColor : UIColor.clearColor;
        if (row.backgroundColor != want) row.backgroundColor = want;
    }
    LayoutPillButtons(row);

    // Slide the list so its first header ("Continue Playing") starts below the pills.
    NSNumber *shN = objc_getAssociatedObject(list, &gQueueShiftKey);
    UIView *hdr = gQueueHeader;
    BOOL atTop = list.contentOffset.y <= -list.adjustedContentInset.top + 1;
    // 1.14: worked out again whenever the list rests at its top (a header like "From <album>" / "Autoplaying" was cut off)
    if (hdr.window == w && atTop && !list.isTracking && !list.isDecelerating) {
        // 1.15: measured from the header's first visible line of text ("From <album>"), not the header's box
        CGFloat textTop = CGFLOAT_MAX;
        NSMutableArray *hs = [NSMutableArray arrayWithObject:hdr]; int hg = 0;
        while (hs.count && hg++ < 120) {
            UIView *v = hs.lastObject; [hs removeLastObject];
            if (v.hidden || v.alpha < 0.01 || (v.layer.mask && v != hdr && !v.layer.mask.contents && CGRectIsEmpty(v.layer.mask.frame))) continue;
            BOOL text = ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) || [NSStringFromClass(v.class) containsString:@"TextDrawing"];
            if (text && v.bounds.size.height > 4) { textTop = MIN(textTop, [v convertPoint:CGPointZero toView:nil].y); continue; }
            [hs addObjectsFromArray:v.subviews];
        }
        CGFloat curSh = list.transform.ty;
        CGFloat need;
        if (textTop < CGFLOAT_MAX) need = curSh + ((anchor + QUEUE_EXTRA + 10) - textTop);
        else { CGFloat hTop = [hdr convertPoint:CGPointZero toView:nil].y - curSh; need = (anchor + QUEUE_EXTRA + 6) - (hTop - 10); }
        need = round(MAX(0, MIN(160, need)));
        if (!shN || fabs(shN.doubleValue - need) > 1) {
            shN = @(need);
            objc_setAssociatedObject(list, &gQueueShiftKey, shN, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
    }
    CGFloat sh = shN.doubleValue;
    if (fabs(list.transform.ty - sh) > 0.5) list.transform = CGAffineTransformMakeTranslation(0, sh);
    if (list.clipsToBounds) list.clipsToBounds = NO;
    // Visible: from below the pills down to the list's own (unshifted) bottom.
    CGRect b = list.bounds;
    CGFloat topIn = [list convertPoint:CGPointMake(0, anchor + QUEUE_EXTRA) fromView:nil].y;
    topIn = MAX(b.origin.y, topIn);
    CGFloat bottomIn = b.origin.y + b.size.height - sh;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    CALayer *mask = list.layer.mask;
    if (!mask || ![mask.name isEqualToString:@"mp.queue"]) { mask = [CALayer layer]; mask.name = @"mp.queue"; mask.backgroundColor = UIColor.blackColor.CGColor; list.layer.mask = mask; }
    CGRect mf = CGRectMake(b.origin.x, topIn, b.size.width, MAX(0, bottomIn - topIn));
    if (!CGRectEqualToRect(mask.frame, mf)) mask.frame = mf;
    [CATransaction commit];
}

static void UnflagQueueTable(UIScrollView *list) {
    if (!list || !objc_getAssociatedObject(list, kQueueTable)) return;
    [QueueRowOf(list) removeFromSuperview];
    objc_setAssociatedObject(list, kQueueRowObj, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(list, kQueueTable, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    UIEdgeInsets i = list.contentInset; i.bottom -= QUEUE_EXTRA; list.contentInset = i;
    list.transform = CGAffineTransformIdentity;
    objc_setAssociatedObject(list, &gQueueShiftKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    list.layer.mask = nil;
    NSNumber *clip = objc_getAssociatedObject(list, kQueuePad);
    if (clip) list.clipsToBounds = clip.boolValue;
    ShowOriginal(gQShuffle); ShowOriginal(gQRepeat); ShowOriginal(gQAuto);
}

static void QueueTick(UIView *player) {
    UIView *header = gQueueLook ? FindQueueHeader(player, 0) : nil;
    UIScrollView *table = nil;
    for (UIView *p = header.superview; p; p = p.superview) if ([p isKindOfClass:[UIScrollView class]]) { table = (UIScrollView *)p; break; }
    UIScrollView *old = gQueueTable;
    if (!header && old.window && objc_getAssociatedObject(old, kQueueTable)) {
        // Header scrolled off (history above): keep everything as is, no flicker.
        HideOriginal(gQShuffle); HideOriginal(gQRepeat); if (gQAuto) HideOriginal(gQAuto);
        PositionQueueRow(old);
        RefreshQueueRow();
        return;
    }
    if (old && old != table) UnflagQueueTable(old);
    if (!header || !table) { gQueueTable = nil; gQueueDebug = header ? @"no table" : @"no header"; return; }

    NSMutableArray *ctls = [NSMutableArray array];
    CollectControls(header, 0, ctls);
    [ctls sortUsingComparator:^NSComparisonResult(UIView *a, UIView *b) {
        CGFloat x = [a convertRect:a.bounds toView:nil].origin.x, y = [b convertRect:b.bounds toView:nil].origin.x;
        return x < y ? NSOrderedAscending : (x > y ? NSOrderedDescending : NSOrderedSame);
    }];
    UIControl *sh = nil, *rp = nil, *ap = nil;
    for (UIControl *c in ctls) {
        NSString *n = NSStringFromClass([c class]).lowercaseString;
        if ([n containsString:@"shuffle"]) sh = c;
        else if ([n containsString:@"repeat"]) rp = c;
        else if ([n containsString:@"autoplay"] || [n containsString:@"infinit"]) ap = c;
    }
    // Fall back to left-to-right order: shuffle, repeat, autoplay.
    if (!sh && ctls.count >= 1) sh = ctls[0];
    if (!rp && ctls.count >= 2) rp = ctls[1];
    if (!ap && ctls.count >= 3) ap = ctls[2];
    if (!sh || !rp || !sh.allControlEvents || !rp.allControlEvents) {
        UnflagQueueTable(table);
        gQueueTable = nil;
        gQueueDebug = [NSString stringWithFormat:@"header ok, %lu controls, can't forward", (unsigned long)ctls.count];
        return;
    }
    gQShuffle = sh; gQRepeat = rp; gQAuto = ap;
    gQueueTable = table;
    gQueueHeader = header;
    // Remember the songs listed under the header (the "Up Next" capsule uses them).
    static CFTimeInterval lastCache;
    if (CACurrentMediaTime() - lastCache > 1.0) {
        lastCache = CACurrentMediaTime();
        @try {
            CGFloat hy = CGRectGetMaxY([header convertRect:header.bounds toView:table]);
            NSMutableArray *rows = [NSMutableArray array];
            for (UIView *cell in table.subviews) {
                if (![cell isKindOfClass:[UITableViewCell class]] && ![cell isKindOfClass:[UICollectionViewCell class]]) continue;
                if (cell.hidden || CGRectGetMinY(cell.frame) < hy - 2) continue;
                NSMutableArray *texts = [NSMutableArray array]; UIImage *img = nil; CGFloat area = 0;
                NSMutableArray *cs = [NSMutableArray arrayWithObject:cell];
                int gc = 0;
                while (cs.count && gc++ < 200) {
                    UIView *v = cs.lastObject; [cs removeLastObject];
                    if (v.hidden) continue;
                    NSString *t = [v isKindOfClass:[UILabel class]] ? ((UILabel *)v).text : ([NSStringFromClass([v class]) containsString:@"TextDrawing"] ? DrawnText(v) : nil);
                    // Not the explicit "E" badge (a symbol, no real letters).
                    NSString *letters = [[t componentsSeparatedByCharactersInSet:NSCharacterSet.alphanumericCharacterSet.invertedSet] componentsJoinedByString:@""];
                    if (letters.length < 1 || [t isEqualToString:@"E"]) t = nil;
                    if (t.length) { [texts addObject:@{@"t": t, @"y": @([v convertPoint:CGPointZero toView:cell].y)}]; continue; }
                    UIImage *im = [v isKindOfClass:[UIImageView class]] ? ((UIImageView *)v).image : nil;
                    if (!im && v.layer.contents && CFGetTypeID((__bridge CFTypeRef)v.layer.contents) == CGImageGetTypeID()) im = [UIImage imageWithCGImage:(__bridge CGImageRef)v.layer.contents];
                    CGFloat ar = v.bounds.size.width * v.bounds.size.height;
                    if (im && ar > area && v.bounds.size.width >= 30 && fabs(v.bounds.size.width - v.bounds.size.height) < 6) { area = ar; img = im; }
                    [cs addObjectsFromArray:v.subviews];
                }
                [texts sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y2) { return [x[@"y"] compare:y2[@"y"]]; }];
                if (!texts.count) continue;
                NSMutableDictionary *d = [@{@"t": texts[0][@"t"], @"y": @(CGRectGetMinY(cell.frame))} mutableCopy];
                if (texts.count > 1) d[@"a"] = texts[1][@"t"];
                if (img) d[@"img"] = img;
                [rows addObject:d];
            }
            [rows sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y2) { return [x[@"y"] compare:y2[@"y"]]; }];
            if (rows.count) { gQueueCache = rows; gQueueCacheFor = gNowTitle; }
        } @catch (__unused id e) {}
    }

    if (!objc_getAssociatedObject(table, kQueueTable)) {
        objc_setAssociatedObject(table, kQueuePad, @(table.clipsToBounds), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(table, kQueueTable, @"shift", OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        table.contentInset = table.contentInset;   // through the hook: +54 at the bottom
        UIView *row = [UIView new];
        row.tag = QUEUEROW_TAG;
        // Solid background so the list never shows through behind the pills.
        UIColor *bg = table.backgroundColor;
        row.backgroundColor = (bg && CGColorGetAlpha(bg.CGColor) > 0.9) ? bg : UIColor.blackColor;
        row.accessibilityHint = @"mp.queuerow";
        for (int i = 0; i < 3; i++) {
            UIButton *b = [UIButton buttonWithConfiguration:[UIButtonConfiguration filledButtonConfiguration] primaryAction:nil];
            b.tag = 11 + i;
            [b addTarget:[MPQueueTarget shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
            [row addSubview:b];
        }
        objc_setAssociatedObject(table, kQueueRowObj, row, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [table.superview addSubview:row];
    }
    HideOriginal(sh); HideOriginal(rp); if (ap) HideOriginal(ap);
    PositionQueueRow(table);
    RefreshQueueRow();
    gQueueDebug = [NSString stringWithFormat:@"row ok (%@, %@) %@ / %@ / %@", objc_getAssociatedObject(table, kQueueTable), NSStringFromClass([table class]),
                   NSStringFromClass([sh class]), NSStringFromClass([rp class]), ap ? NSStringFromClass([ap class]) : @"-"];
}

#pragma mark - full player

static void SweepQueueButtons(UIView *v, int depth) {
    for (UIView *s in v.subviews) {
        if (s.hidden || [s isKindOfClass:[UIScrollView class]]) continue;
        RoundIfQueueButton(s);
        if (depth < 14) SweepQueueButtons(s, depth + 1);
    }
}

static NSString *ShortName(UIView *v) {
    NSString *n = NSStringFromClass([v class]);
    NSRange dot = [n rangeOfString:@"." options:NSBackwardsSearch];
    if (dot.location != NSNotFound) n = [n substringFromIndex:dot.location + 1];
    if (n.length > 30) n = [@"…" stringByAppendingString:[n substringFromIndex:n.length - 29]];
    return n;
}

static void MapPlayer(UIView *v, UIWindow *w, int depth, NSMutableArray *out) {
    for (UIView *s in v.subviews) {
        if (out.count >= 34) return;
        if (s.hidden || s.alpha < 0.01 || s.tag == PLAYERDEBUG_TAG) continue;
        BOOL isCtl = [s isKindOfClass:[UIControl class]];
        BOOL isHeader = [s isKindOfClass:[UILabel class]] &&
            ([((UILabel *)s).text isEqualToString:@"Continue Playing"] || [((UILabel *)s).text isEqualToString:@"Playing Next"]);
        if (isCtl || isHeader) {
            CGRect r = [s convertRect:s.bounds toView:w];
            NSString *ax = s.accessibilityLabel ?: (isHeader ? ((UILabel *)s).text : @"");
            NSString *chain = [NSString stringWithFormat:@"%@<%@", ShortName(s.superview), ShortName(s.superview.superview)];
            [out addObject:[NSString stringWithFormat:@"%@ '%@' %.0f,%.0f %.0fx%.0f in %@",
                            ShortName(s), ax, r.origin.x, r.origin.y, r.size.width, r.size.height, chain]];
        }
        if (isCtl) continue;
        if (depth < 18) MapPlayer(s, w, depth + 1, out);
    }
}

static void PlayerDebug(UIView *player, UIWindow *w) {
    UILabel *l = (UILabel *)[w viewWithTag:PLAYERDEBUG_TAG];
    if (!gDebug || !player) { [l removeFromSuperview]; return; }
    if (![l isKindOfClass:[UILabel class]]) {
        l = [UILabel new];
        l.tag = PLAYERDEBUG_TAG;
        l.numberOfLines = 0;
        l.font = [UIFont monospacedSystemFontOfSize:8.5 weight:UIFontWeightRegular];
        l.textColor = UIColor.whiteColor;
        l.backgroundColor = [UIColor colorWithRed:0.35 green:0 blue:0.35 alpha:0.88];
        l.userInteractionEnabled = NO;
        l.layer.cornerRadius = 8;
        l.clipsToBounds = YES;
        [w addSubview:l];
    }
    NSMutableArray *lines = [NSMutableArray array];
    MapPlayer(player, w, 0, lines);
    NSString *text = [NSString stringWithFormat:@" MusicPill player map (open the queue, screenshot this)\n motion: %@\n swipe: %@\n queue: %@\n %@", gMotionDebug, gSwipeDebug, gQueueDebug, [lines componentsJoinedByString:@"\n "]];
    if (![l.text isEqualToString:text]) l.text = text;
    CGFloat width = w.bounds.size.width - 16;
    CGSize s = [l sizeThatFits:CGSizeMake(width, CGFLOAT_MAX)];
    CGRect f = CGRectMake(8, 50, width, MIN(s.height + 6, w.bounds.size.height - 100));
    if (!CGRectEqualToRect(l.frame, f)) l.frame = f;
    [w bringSubviewToFront:l];
}

static void MotionTick(UIWindow *w);
#define BLOCK_TAG 0x4D50424B
// Title Music's own bar shows (nil if none); a paused song after launch counts as loaded.
static NSString *MusicBarTitle(UIView *mini) {
    NSMutableArray *st = [NSMutableArray arrayWithObject:mini];
    int g = 0;
    while (st.count && g++ < 200) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.tag == BLOCK_TAG || [v isKindOfClass:NSClassFromString(@"MPMiniPill")]) continue;
        if ([v isKindOfClass:[UILabel class]] && ((UILabel *)v).text.length) return ((UILabel *)v).text;
        [st addObjectsFromArray:v.subviews];
    }
    return nil;
}
static void NotPlayingBlock(UIView *mini) {
    NSString *mt = MusicBarTitle(mini);
    BOOL idle = !mt.length || [mt isEqualToString:@"Not Playing"];
    UIView *blk = [mini viewWithTag:BLOCK_TAG];
    if (!idle) { [blk removeFromSuperview]; return; }
    CGFloat stopX = mini.bounds.size.width;
    NSMutableArray *st = [NSMutableArray arrayWithObject:mini];
    int g = 0;
    while (st.count && g++ < 200) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.tag == BLOCK_TAG) continue;
        if ([v isKindOfClass:[UIControl class]] && v.bounds.size.width < 80 && !v.hidden) {
            CGFloat x = [v convertPoint:CGPointZero toView:mini].x;
            if (x > mini.bounds.size.width * 0.4) stopX = MIN(stopX, x);
            continue;
        }
        [st addObjectsFromArray:v.subviews];
    }
    if (!blk) { blk = [UIView new]; blk.tag = BLOCK_TAG; blk.backgroundColor = UIColor.clearColor; blk.userInteractionEnabled = YES; [mini addSubview:blk]; }
    CGRect f = CGRectMake(0, 0, MAX(0, stopX - 4), mini.bounds.size.height);
    if (!CGRectEqualToRect(blk.frame, f)) blk.frame = f;
    if (mini.subviews.lastObject != blk) [mini bringSubviewToFront:blk];
}

// ---- Full player, iOS 26 details ----
static UIColor *MusicPink(void) { return WantedAccent() ?: [UIColor colorWithRed:0.98 green:0.24 blue:0.37 alpha:1]; }
// Music's player looks different with Increase Contrast: pink accents there;
// otherwise iOS 26's plain look (white star, Music's own artist colour).
static BOOL HighContrast(void) {
    if (gPlayerStyle == 1) return YES;
    if (gPlayerStyle == 2) return NO;
    return UIAccessibilityDarkerSystemColorsEnabled();
}
static UIColor *StarColor(void) { return HighContrast() ? MusicPink() : UIColor.whiteColor; }
#define PSTAR_TAG 0x4D505354
#define LOSSGLASS_TAG 0x4D504C47
static __weak UIView *gPlayerMore;
static __weak UIButton *gPlayerStar;
static NSHashTable *gMarquees;   // the player's scrolling title / artist rows
static void FadeBefore(UIView *v, CGFloat stopX) {
    if (!v.window) return;
    CGFloat x0 = [v convertPoint:CGPointZero toView:nil].x;
    CGFloat wdt = MAX(0, stopX - x0);
    if (wdt >= v.bounds.size.width) { if ([v.layer.mask.name isEqualToString:@"mp.fade"]) v.layer.mask = nil; return; }
    CAGradientLayer *m = (CAGradientLayer *)v.layer.mask;
    if (![m isKindOfClass:[CAGradientLayer class]] || ![m.name isEqualToString:@"mp.fade"]) {
        m = [CAGradientLayer layer]; m.name = @"mp.fade";
        m.startPoint = CGPointMake(0, 0.5); m.endPoint = CGPointMake(1, 0.5);
        m.colors = @[(id)UIColor.blackColor.CGColor, (id)UIColor.blackColor.CGColor, (id)UIColor.clearColor.CGColor];
        v.layer.mask = m;
    }
    CGFloat w = v.bounds.size.width;
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    m.frame = v.bounds;
    m.locations = @[@0, @(MAX(0, (wdt - 18) / w)), @(wdt / w)];
    [CATransaction commit];
}
static void PlayerStarSync(void) {
    UIButton *star = gPlayerStar;
    UIView *more = gPlayerMore;
    if (!star.window) return;
    if (!more.window || star.window != more.window) { star.alpha = 0; return; }
    BOOL show = ViewShowing(more);
    if (star.hidden == show) star.hidden = !show;
    if (!show) return;
    UIView *dots = GlyphIn(more, 0);
    if (dots && fabs(dots.transform.a - 1.35) > 0.01) dots.transform = CGAffineTransformMakeScale(1.35, 1.35);
    // 1.13: the bigger ••• must never be clipped by its own button or a fade meant for the title
    for (UIView *p = dots.superview; p && p != more.superview; p = p.superview) if (p.clipsToBounds) p.clipsToBounds = NO;
    if (more.clipsToBounds) more.clipsToBounds = NO;
    for (UIView *p = more; p && p != more.window; p = p.superview) if ([p.layer.mask.name isEqualToString:@"mp.fade"]) p.layer.mask = nil;
    if (star.alpha < 1 && !star.layer.animationKeys.count) star.alpha = 1;
    CGPoint mc = GlyphCenter(more, nil);
    CGPoint q = [star.superview convertPoint:CGPointMake(mc.x - 40, mc.y) fromView:nil];
    CGPoint c = CGPointMake(round(q.x), round(q.y));
    if (!CGPointEqualToPoint(star.center, c)) star.center = c;
    // Title and artist rows end before the star.
    CGFloat stopX = [star convertPoint:CGPointZero toView:nil].x - 2;
    CGFloat sy = [star convertPoint:CGPointMake(22, 22) toView:nil].y;
    for (UIView *m in [gMarquees allObjects]) {
        if (!m.window) continue;
        CGFloat my = [m convertPoint:CGPointMake(0, m.bounds.size.height / 2) toView:nil].y;
        if (fabs(my - sy) < 45 && ![more isDescendantOfView:m] && ![star isDescendantOfView:m]) FadeBefore(m, stopX);
    }
}
static BOOL gSongFav, gSongFavKnown;
static CFTimeInterval gSongFavLock;
static void RefreshSongFav(void) {
    if (CACurrentMediaTime() < gSongFavLock) return;
    UIAction *a = FindKind(MenuOf(gPlayerMore, NULL).children, @[@"love", @"unlove"]);
    gSongFavKnown = a != nil;
    if (a) gSongFav = [MenuKind(a) isEqualToString:@"unlove"];
    if (a) SetFavSong(gNowTitle, gNowArtist, gSongFav);
}
@interface MPSongStar : NSObject
+ (instancetype)shared;
@end
@implementation MPSongStar
+ (instancetype)shared { static MPSongStar *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPSongStar new]; }); return t; }
- (void)tap:(UIButton *)b {
    UIView *more = gPlayerMore;
    UIContextMenuInteraction *mi = nil;
    UIAction *a = FindKind(MenuOf(more, &mi).children, @[@"love", @"unlove"]);
    if (!a) { OpenMenu(more, mi); return; }
    BOOL willFav = ![MenuKind(a) isEqualToString:@"unlove"];
    RunAction(a, b);
    gSongFav = willFav; gSongFavKnown = YES;
    SetFavSong(gNowTitle, gNowArtist, willFav);
    gSongFavLock = CACurrentMediaTime() + 1.5;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
    SetStar(b, willFav, YES);
}
@end
static NSString *ControlText(UIView *v);
// Swipe the title / artist left (next song) or right (previous song) on the full
// player. The text follows your finger, slides out when you let go past the
// threshold, and the new song's title slides in from the other side.
static NSArray *TitleRows(void) {
    UIButton *star = gPlayerStar;
    NSMutableArray *rows = [NSMutableArray array];
    CGFloat sy = star.window ? [star convertPoint:CGPointMake(22, 22) toView:nil].y : -1;
    for (UIView *m in [gMarquees allObjects]) {
        if (!m.window || m.hidden || m.alpha < 0.01) continue;
        CGFloat my = [m convertPoint:CGPointMake(0, m.bounds.size.height / 2) toView:nil].y;
        if (sy < 0 || fabs(my - sy) < 45) [rows addObject:m];
    }
    return rows;
}
static void SetRowsOffset(NSArray *rows, CGFloat dx, CGFloat alpha) {
    for (UIView *m in rows) {
        // A little squish while it moves (iOS 26 feel); back to full size at rest.
        CGFloat sc = 1 - MIN(fabs(dx) / 900.0, 0.06);
        m.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(dx, 0), sc, sc);
        m.alpha = alpha;
    }
}
// Skip with MediaRemote (the lock screen's commands; they don't wait for an
// answer). MPMusicPlayerController inside Music talks to Music itself and could
// lock it up (opening the queue after a swipe froze the app).
static void TitleSkip(BOOL next) {
    static Boolean (*send)(int, CFDictionaryRef);
    static void (*getInfo)(dispatch_queue_t, void (^)(CFDictionaryRef));
    if (!send) {
        void *h = dlopen("/System/Library/PrivateFrameworks/MediaRemote.framework/MediaRemote", RTLD_LAZY);
        if (h) {
            send = (Boolean (*)(int, CFDictionaryRef))dlsym(h, "MRMediaRemoteSendCommand");
            getInfo = (void (*)(dispatch_queue_t, void (^)(CFDictionaryRef)))dlsym(h, "MRMediaRemoteGetNowPlayingInfo");
        }
    }
    if (!send) return;
    if (next || !getInfo) { send(next ? 4 : 5, NULL); return; }
    // "Previous" restarts the song when it's past the first few seconds; then send
    // it twice so it really goes back to the previous song.
    getInfo(dispatch_get_main_queue(), ^(CFDictionaryRef cd) {
        NSDictionary *d = (__bridge NSDictionary *)cd;
        double el = [d[@"kMRMediaRemoteNowPlayingInfoElapsedTime"] doubleValue];
        NSDate *ts = d[@"kMRMediaRemoteNowPlayingInfoTimestamp"];
        double rate = [d[@"kMRMediaRemoteNowPlayingInfoPlaybackRate"] doubleValue];
        if ([ts isKindOfClass:[NSDate class]] && rate > 0) el += -[ts timeIntervalSinceNow] * rate;
        send(5, NULL);
        if (el > 2.5) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ send(5, NULL); });
    });
}
@interface MPTitleSwipe : NSObject <UIGestureRecognizerDelegate>
@property (nonatomic, strong) NSArray *rows;
@property (nonatomic) BOOL busy;
+ (instancetype)shared;
@end
@implementation MPTitleSwipe
+ (instancetype)shared { static MPTitleSwipe *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPTitleSwipe new]; }); return t; }
- (BOOL)gestureRecognizerShouldBegin:(UIPanGestureRecognizer *)g {
    if (!gTitleSwipe || self.busy || gLSActive || ![g isKindOfClass:[UIPanGestureRecognizer class]]) { gSwipeDebug = @"off/busy"; return NO; }
    CGPoint v = [g velocityInView:g.view];
    CGPoint t0 = [g translationInView:g.view];
    if (fabs(v.x) + fabs(t0.x) < (fabs(v.y) + fabs(t0.y)) * 1.2) { gSwipeDebug = [NSString stringWithFormat:@"vertical v=%.0f,%.0f", v.x, v.y]; return NO; }   // up / down stays Music's (close the player)
    NSArray *rows = TitleRows();
    if (!rows.count) { gSwipeDebug = [NSString stringWithFormat:@"no rows (marquees=%lu)", (unsigned long)gMarquees.count]; return NO; }
    CGRect box = CGRectNull;
    for (UIView *m in rows) box = CGRectUnion(box, [m convertRect:m.bounds toView:nil]);
    UIButton *star = gPlayerStar;
    CGFloat stopX = star.window && !star.hidden ? [star convertPoint:CGPointZero toView:nil].x - 4 : CGRectGetMaxX(box);
    box = CGRectMake(MIN(CGRectGetMinX(box), 16), CGRectGetMinY(box) - 12, stopX - MIN(CGRectGetMinX(box), 16), box.size.height + 24);
    CGPoint start = gSwipeStart;
    if (!CGRectContainsPoint(box, start)) { gSwipeDebug = [NSString stringWithFormat:@"outside %.0f,%.0f box=%.0f,%.0f %.0fx%.0f", start.x, start.y, box.origin.x, box.origin.y, box.size.width, box.size.height]; return NO; }
    gSwipeDebug = [NSString stringWithFormat:@"began rows=%lu", (unsigned long)rows.count];
    self.rows = rows;
    return YES;
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)g shouldReceiveTouch:(UITouch *)t {
    if (!gTitleSwipe) return NO;
    // (The recognizer sits on the window itself, and a window's .window is nil.)
    UIWindow *w = [g.view isKindOfClass:[UIWindow class]] ? (UIWindow *)g.view : g.view.window;
    if (!w || !PlayerIsUp(w, NULL)) return NO;   // only on the full player
    gSwipeDebug = [NSString stringWithFormat:@"touch on %@", NSStringFromClass([t.view class])];
    gSwipeStart = [t locationInView:w];   // where the finger went down (window points)
    // Anywhere else (queue list, lyrics, sliders) the swipe stays out of the way.
    NSArray *rows = TitleRows();
    CGRect box = CGRectNull;
    for (UIView *m in rows) box = CGRectUnion(box, [m convertRect:m.bounds toView:nil]);
    if (CGRectIsNull(box) || !CGRectContainsPoint(CGRectInset(box, -16, -14), gSwipeStart)) return NO;
    return YES;
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)g shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)o {
    // Music's own pans (closing the player) wait a moment for ours to decide.
    // (Scroll views too: the player's content is a scroll view, whose pan used to
    // grab the swipe first. Ours gives up at once outside the title.)
    return [o isKindOfClass:[UIPanGestureRecognizer class]] || [o isKindOfClass:[UISwipeGestureRecognizer class]];
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)g shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)o { return NO; }
- (void)pan:(UIPanGestureRecognizer *)g {
    NSArray *rows = self.rows;
    if (!rows.count) return;
    CGFloat W = g.view.bounds.size.width ?: 390;
    CGFloat dx = [g translationInView:g.view].x;
    if (g.state == UIGestureRecognizerStateBegan || g.state == UIGestureRecognizerStateChanged) {
        for (UIView *m in rows) [m.layer removeAllAnimations];
        SetRowsOffset(rows, dx, MAX(0.15, 1 - fabs(dx) / (W * 0.7)));
        return;
    }
    CGFloat vx = [g velocityInView:g.view].x;
    BOOL commit = g.state == UIGestureRecognizerStateEnded && (fabs(dx) > W * 0.22 || (fabs(vx) > 650 && dx * vx > 0));
    if (!commit) {
        [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction animations:^{
            SetRowsOffset(rows, 0, 1);
        } completion:nil];
        self.rows = nil;
        return;
    }
    BOOL next = dx < 0;
    self.busy = YES;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    CGFloat out = next ? -W : W;
    [UIView animateWithDuration:0.11 delay:0 options:UIViewAnimationOptionCurveEaseIn | UIViewAnimationOptionBeginFromCurrentState animations:^{
        SetRowsOffset(rows, out * 0.45, 0);
    } completion:^(__unused BOOL f) {
        @try { TitleSkip(next); } @catch (__unused id e) {}
        // The new song's text comes in from the other side.
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.08 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            NSArray *now = TitleRows();
            NSMutableSet *all = [NSMutableSet setWithArray:rows];
            [all addObjectsFromArray:now];
            [UIView performWithoutAnimation:^{ SetRowsOffset(all.allObjects, -out * 0.3, 0); }];
            // Springs in fast and overshoots a touch past its spot, then settles: the bounce.
            [UIView animateWithDuration:0.42 delay:0 usingSpringWithDamping:0.58 initialSpringVelocity:1.2 options:UIViewAnimationOptionAllowUserInteraction animations:^{
                SetRowsOffset(all.allObjects, 0, 1);
            } completion:^(__unused BOOL f2) { self.busy = NO; }];
            // Never leave the title stuck off-screen.
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                for (UIView *m in all) if (m.alpha < 1 || !CGAffineTransformIsIdentity(m.transform)) { m.transform = CGAffineTransformIdentity; m.alpha = 1; }
                self.busy = NO;
            });
        });
    }];
    self.rows = nil;
}
@end
// Double-tap the cover to favorite the song (like a post): a big star pops on the
// art and little stars burst out.
static void StarBurst(UIView *art) {
    UIWindow *w = art.window;
    if (!w) return;
    CGRect f = [art convertRect:art.bounds toView:w];
    CGPoint c = CGPointMake(CGRectGetMidX(f), CGRectGetMidY(f));
    UIImageSymbolConfiguration *big = [UIImageSymbolConfiguration configurationWithPointSize:92 weight:UIImageSymbolWeightBold];
    UIImageView *star = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"star.fill" withConfiguration:big]];
    star.tintColor = UIColor.whiteColor;
    star.layer.shadowColor = UIColor.blackColor.CGColor; star.layer.shadowOpacity = 0.35; star.layer.shadowRadius = 12; star.layer.shadowOffset = CGSizeZero;
    star.center = c; star.userInteractionEnabled = NO;
    [w addSubview:star];
    star.transform = CGAffineTransformMakeScale(0.2, 0.2); star.alpha = 0;
    [UIView animateWithDuration:0.45 delay:0 usingSpringWithDamping:0.5 initialSpringVelocity:0.8 options:0 animations:^{
        star.transform = CGAffineTransformIdentity; star.alpha = 1;
    } completion:^(__unused BOOL d) {
        [UIView animateWithDuration:0.3 delay:0.35 options:UIViewAnimationOptionCurveEaseIn animations:^{
            star.transform = CGAffineTransformMakeScale(1.25, 1.25); star.alpha = 0;
        } completion:^(__unused BOOL d2) { [star removeFromSuperview]; }];
    }];
    // Little stars flying out.
    UIImageSymbolConfiguration *small = [UIImageSymbolConfiguration configurationWithPointSize:16 weight:UIImageSymbolWeightBold];
    int n = 10;
    for (int i = 0; i < n; i++) {
        UIImageView *p = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"star.fill" withConfiguration:small]];
        p.tintColor = (i % 2) ? UIColor.whiteColor : MusicPink();
        p.center = c; p.userInteractionEnabled = NO; p.alpha = 0;
        [w addSubview:p];
        double ang = (2 * M_PI * i) / n + (arc4random_uniform(100) / 100.0 - 0.5) * 0.4;
        CGFloat dist = 90 + arc4random_uniform(50);
        CGFloat sc = 0.6 + arc4random_uniform(60) / 100.0;
        p.transform = CGAffineTransformMakeScale(0.3, 0.3);
        [UIView animateWithDuration:0.65 delay:0.05 options:UIViewAnimationOptionCurveEaseOut animations:^{
            p.alpha = 1;
            p.center = CGPointMake(c.x + cos(ang) * dist, c.y + sin(ang) * dist);
            p.transform = CGAffineTransformRotate(CGAffineTransformMakeScale(sc, sc), (CGFloat)ang);
        } completion:^(__unused BOOL d) {
            [UIView animateWithDuration:0.25 animations:^{ p.alpha = 0; p.transform = CGAffineTransformMakeScale(0.1, 0.1); } completion:^(__unused BOOL d2) { [p removeFromSuperview]; }];
        }];
    }
}
@interface MPArtTap : NSObject <UIGestureRecognizerDelegate>
+ (instancetype)shared;
@end
@implementation MPArtTap
+ (instancetype)shared { static MPArtTap *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPArtTap new]; }); return t; }
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)g shouldReceiveTouch:(UITouch *)t {
    if (!gDoubleTapFav || gLSActive) return NO;   // 1.3.9: double-taps on the landscape player went through to it
    UIWindow *w = [g.view isKindOfClass:[UIWindow class]] ? (UIWindow *)g.view : g.view.window;
    UIView *art = gPlayerArt;
    if (!w || !art.window || !PlayerIsUp(w, NULL)) return NO;
    CGRect f = [art convertRect:art.bounds toView:w];
    return CGRectContainsPoint(f, [t locationInView:w]);
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)g shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)o { return YES; }
- (void)doubleTap:(UITapGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateEnded) return;
    UIView *art = gPlayerArt;
    if (!art.window) return;
    StarBurst(art);
    UIButton *star = gPlayerStar;
    if (gSongFavKnown && gSongFav) {
        // Already a favorite: just the pop (double-tap never un-favorites).
        [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
        return;
    }
    if (star.window) [[MPSongStar shared] tap:star];
    else [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
}
@end
static void InstallArtTap(UIWindow *w) {
    static const char kAT = 0;
    if (!w || objc_getAssociatedObject(w, &kAT)) return;
    UITapGestureRecognizer *t = [[UITapGestureRecognizer alloc] initWithTarget:[MPArtTap shared] action:@selector(doubleTap:)];
    t.numberOfTapsRequired = 2;
    t.delegate = [MPArtTap shared];
    t.cancelsTouchesInView = NO; t.delaysTouchesEnded = NO;
    [w addGestureRecognizer:t];
    objc_setAssociatedObject(w, &kAT, t, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static void InstallTitleSwipe(UIView *player) {
    static const char kTS = 0;
    player = player.window;   // the window sees every touch, whatever view the title is in
    if (!player || objc_getAssociatedObject(player, &kTS)) return;
    UIPanGestureRecognizer *g = [[UIPanGestureRecognizer alloc] initWithTarget:[MPTitleSwipe shared] action:@selector(pan:)];
    g.delegate = [MPTitleSwipe shared];
    g.maximumNumberOfTouches = 1;
    g.cancelsTouchesInView = YES;
    [player addGestureRecognizer:g];
    objc_setAssociatedObject(player, &kTS, g, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    gSwipeDebug = @"installed";
}
static void PlayerExtras(UIView *player, UIWindow *w) {
    @try { InstallTitleSwipe(player); InstallArtTap(player.window); } @catch (__unused id e) {}
    CGFloat H = w.bounds.size.height;
    UIView *more = nil, *loss = nil; UIButton *artist = nil;
    NSMutableArray *st = [NSMutableArray arrayWithObject:player];
    int g = 0;
    while (st.count && g++ < 900) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.hidden || v.alpha < 0.01 || v.tag == PSTAR_TAG || v.tag == PLAYERDEBUG_TAG) continue;
        CGRect f = [v convertRect:v.bounds toView:nil];
        NSString *ax = v.accessibilityLabel;
        // VoiceOver labels are empty until accessibility loads (e.g. after a reboot),
        // so buttons are also recognised by their symbol / text.
        BOOL symBtn = [v isKindOfClass:[UIControl class]] && [NSStringFromClass([v class]) containsString:@"SymbolButton"];
        NSString *glyph = symBtn ? ((UIImageView *)GlyphIn(v, 0)).image.description : nil;
        if (symBtn && !ax.length) {
            NSString *txt = ControlText(v);
            if ([glyph containsString:@"ellipsis"]) ax = @"More";
            else if (txt.length) ax = txt;
        }
        if (!more && symBtn && [ax isEqualToString:@"More"] && ViewShowing(v)) more = v;
        else if ([v isKindOfClass:[UIControl class]] && CGRectGetMidY(f) > H * 0.4 && CGRectGetMidY(f) < H * 0.9) {
            NSString *cn = NSStringFromClass([v class]);
            if (NO) {}
            else if (!loss && [cn containsString:@"SymbolButton"] && ([ax containsString:@"Lossless"] || [ax containsString:@"Dolby"] || [ax containsString:@"Atmos"] || [ax containsString:@"Hi-Res"])) loss = v;
            else if (!artist && [v isKindOfClass:[UIButton class]] && [NSStringFromClass([v.superview class]) containsString:@"Marquee"]) artist = (UIButton *)v;
        }
        if ([NSStringFromClass([v class]) hasSuffix:@"MarqueeView"]) {
            if (!gMarquees) gMarquees = [NSHashTable weakObjectsHashTable];
            [gMarquees addObject:v];
        }
        if ([v isKindOfClass:[UIButton class]] && [NSStringFromClass([v.superview class]) containsString:@"Marquee"] && ViewShowing(v)) {
            objc_setAssociatedObject(((UIButton *)v).titleLabel, kKeepRed, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            if (HighContrast()) { if (![[(UIButton *)v titleColorForState:UIControlStateNormal] isEqual:MusicPink()]) [(UIButton *)v setTitleColor:MusicPink() forState:UIControlStateNormal]; }
            else if ([[(UIButton *)v titleColorForState:UIControlStateNormal] isEqual:MusicPink()]) [(UIButton *)v setTitleColor:nil forState:UIControlStateNormal];
        }
        [st addObjectsFromArray:v.subviews];
    }
    // Artist name in Music's pink, like iOS 26.
    if (artist) {
        objc_setAssociatedObject(artist.titleLabel, kKeepRed, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (HighContrast()) {
            if (![[artist titleColorForState:UIControlStateNormal] isEqual:MusicPink()]) [artist setTitleColor:MusicPink() forState:UIControlStateNormal];
            if (![artist.titleLabel.textColor isEqual:MusicPink()]) artist.titleLabel.textColor = MusicPink();
        } else {
            objc_setAssociatedObject(artist.titleLabel, kKeepRed, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            if ([[artist titleColorForState:UIControlStateNormal] isEqual:MusicPink()]) [artist setTitleColor:nil forState:UIControlStateNormal];
        }
    }
    // ••• without its circle; a favourite star just left of it.
    if (more) {
        gPlayerMore = more; gPlayerMoreQ = more;
        StripMusicCircle(more);
        const void *keys[4] = { kFloatGlass, kBackGlass, kPairGlass, kShareBtn };
        for (int ki = 0; ki < 4; ki++) {
            UIView *gl = objc_getAssociatedObject(more, keys[ki]);
            if (gl) { [gl removeFromSuperview]; objc_setAssociatedObject(more, keys[ki], nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        }
        for (UIView *s in more.superview.subviews) if (s.tag == FLOATGLASS_TAG) s.hidden = YES;
        if ([more isKindOfClass:[UIButton class]]) {
            UIButton *mb = (UIButton *)more;
            if (mb.configuration && mb.configuration.background.backgroundColor && ![mb.configuration.background.backgroundColor isEqual:UIColor.clearColor]) {
                UIButtonConfiguration *c = mb.configuration; c.background.backgroundColor = UIColor.clearColor; mb.configuration = c;
            }
            if (HighContrast() && mb.tintColor && ![mb.tintColor isEqual:MusicPink()]) mb.tintColor = MusicPink();
        }
        UIView *dots = GlyphIn(more, 0);
        if (dots && fabs(dots.transform.a - 1.35) > 0.01) dots.transform = CGAffineTransformMakeScale(1.35, 1.35);
        CGPoint mc = GlyphCenter(more, nil);
        CGPoint want = CGPointMake(mc.x - 40, mc.y);
        UIView *host = nil;
        for (UIView *p = more.superview; p && p != w; p = p.superview) {
            CGPoint q = [w convertPoint:want toView:p];
            if (CGRectContainsRect(p.bounds, CGRectMake(q.x - 22, q.y - 22, 44, 44)) && p.userInteractionEnabled && ![p isKindOfClass:[UIStackView class]]) { host = p; break; }
        }
        if (!host) host = player;
        UIButton *star = (UIButton *)[host viewWithTag:PSTAR_TAG];
        // ••• moved to another container (lyrics / queue and back): take the same star along,
        // and clear any other star left anywhere in the player (that was the second star)
        UIButton *old = gPlayerStar;
        if (!star && old && [old isDescendantOfView:player]) { [host addSubview:old]; star = old; }
        if (star != MPWeakGet(player, @selector(PlayerStarSync))) {
            MPWeakSet(player, @selector(PlayerStarSync), star);
            NSMutableArray *q = [NSMutableArray arrayWithObject:player]; int n = 0;
            while (q.count && n++ < 3000) {
                UIView *o = q.firstObject; [q removeObjectAtIndex:0];
                if (o.tag == PSTAR_TAG && o != star) { [o removeFromSuperview]; continue; }
                [q addObjectsFromArray:o.subviews];
            }
        }
        if (!star) {
            for (UIView *o in [player.subviews copy]) if (o.tag == PSTAR_TAG) [o removeFromSuperview];
            star = [UIButton buttonWithType:UIButtonTypeCustom];
            star.tag = PSTAR_TAG;
            star.tintColor = StarColor();
            [star addTarget:[MPSongStar shared] action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];
            star.alpha = 0;   // shown once placed next to •••
            [host addSubview:star];
            SetStar(star, NO, NO);
            gSongFavKnown = NO;
        }
        CGPoint q = [w convertPoint:want toView:host];
        CGRect sf = CGRectMake(round(q.x - 22), round(q.y - 22), 44, 44);
        if (!CGRectEqualToRect(star.frame, sf)) star.frame = sf;
        if (host.subviews.lastObject != star) [host bringSubviewToFront:star];
        gPlayerStar = star;
        if (![star.tintColor isEqual:StarColor()]) star.tintColor = StarColor();
        static NSString *lastSong;
        if (gNowTitle && ![gNowTitle isEqualToString:lastSong]) {
            lastSong = gNowTitle;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ @try { RefreshSongFav(); } @catch (__unused id e) {} });
        }
        static CFTimeInterval lastRefresh;
        if (CACurrentMediaTime() - lastRefresh > 2) { lastRefresh = CACurrentMediaTime(); @try { RefreshSongFav(); } @catch (__unused id e) {} }
        if (gSongFavKnown && CACurrentMediaTime() > gSongFavLock) SetStar(star, gSongFav, NO);
    }
    // Lossless / Dolby badge on liquid glass instead of its outline (only while it shows).
    static __weak UIView *lossGlass;
    BOOL lossShowing = loss && ViewShowing(loss) && (HasText(loss, 0) || GlyphIn(loss, 0));
    if (!lossShowing) lossGlass.hidden = YES;
    for (UIView *s in [loss.superview.subviews copy]) if (s.tag == LOSSGLASS_TAG) [s removeFromSuperview];
    if (NO && lossShowing && loss.superview) {
        NSMutableArray *ls = [NSMutableArray arrayWithObject:loss.layer];
        int lg = 0;
        while (ls.count && lg++ < 40) {
            CALayer *l = ls.lastObject; [ls removeLastObject];
            if (l.borderWidth > 0) l.borderWidth = 0;
            if ([l isKindOfClass:[CAShapeLayer class]] && ((CAShapeLayer *)l).lineWidth > 0 && ((CAShapeLayer *)l).fillColor == NULL) l.hidden = YES;
            [ls addObjectsFromArray:l.sublayers ?: @[]];
        }
        if ([loss isKindOfClass:[UIButton class]] && ((UIButton *)loss).configuration) {
            UIButtonConfiguration *c = ((UIButton *)loss).configuration;
            if (c.background.strokeWidth > 0) { c.background.strokeWidth = 0; ((UIButton *)loss).configuration = c; }
        }
        UIView *hostL = loss.superview;
        UIVisualEffectView *gl = (UIVisualEffectView *)[hostL viewWithTag:LOSSGLASS_TAG];
        if (!gl) {
            gl = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
            gl.tag = LOSSGLASS_TAG; gl.userInteractionEnabled = NO; gl.clipsToBounds = YES;
            gl.layer.borderWidth = 0.75; gl.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.2].CGColor;
            gl.layer.cornerCurve = kCACornerCurveContinuous;
            [hostL insertSubview:gl belowSubview:loss];
        }
        CGRect lf = CGRectInset(loss.frame, -4, -3);
        if (!CGRectEqualToRect(gl.frame, lf)) { gl.frame = lf; gl.layer.cornerRadius = lf.size.height / 2; }
        MPGlassAny(gl);
        gl.hidden = NO;
        gl.alpha = loss.alpha;
        lossGlass = gl;
    }
}

// 1.4.2: leaving Music, iOS lays the app out again for its app-switcher picture. With the pill's scale still on
// Music's bar that layout came out a little off every time, so the pill came back bigger or smaller each visit.
// Now the bar goes back to plain size while Music is away (our pill keeps its spot and size, so the picture is
// right), and on the way back the size goes on again at once, before you see it; then the pill settles in.
static void PillAway(void) {
    if (gPillAway) return;
    UIView *mini = gLastTabBar ? MPWeakGet(gLastTabBar, kMini) : nil;
    if (!mini || gLSActive || !objc_getAssociatedObject(mini, kStyled)) return;
    gPillAway = YES;
    [mini.layer removeAnimationForKey:@"transform"];
    [CATransaction begin]; [CATransaction setDisableActions:YES]; mini.transform = CGAffineTransformIdentity; [CATransaction commit];
    objc_setAssociatedObject(mini, kApplied, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(mini, kFight, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static void PillResnap(void) {
    UIView *mini = gLastTabBar ? MPWeakGet(gLastTabBar, kMini) : nil;
    gPillAway = NO;
    if (!mini || gLSActive || !objc_getAssociatedObject(mini, kStyled)) return;
    if (CACurrentMediaTime() >= gPillSnapUntil) gPillSnapUntil = CACurrentMediaTime() + 0.9;
    ApplyPillTransform(mini, YES);
    SyncPill();
}
static void PillSettleIn(void) {
    UIView *host = [gLastTabBar.superview viewWithTag:COLLAPSE_TAG];
    MPMiniPill *pill = nil;
    for (UIView *v in host.subviews) if ([v isKindOfClass:[MPMiniPill class]]) pill = (MPMiniPill *)v;
    if (!pill || pill.hidden || !pill.window || pill.alpha < 0.05) return;
    // a soft rise and swell, like it's coming up to meet you
    CASpringAnimation *ty = [CASpringAnimation animationWithKeyPath:@"transform.translation.y"];
    ty.fromValue = @10; ty.toValue = @0; ty.additive = YES; ty.damping = 16; ty.stiffness = 220; ty.mass = 1; ty.duration = ty.settlingDuration;
    CASpringAnimation *sc = [CASpringAnimation animationWithKeyPath:@"transform.scale"];
    sc.fromValue = @0.93; sc.toValue = @1; sc.damping = 13; sc.stiffness = 240; sc.mass = 1; sc.duration = sc.settlingDuration;
    CABasicAnimation *op = [CABasicAnimation animationWithKeyPath:@"opacity"];
    op.fromValue = @0.35; op.toValue = @1; op.duration = 0.28; op.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    [pill.layer addAnimation:ty forKey:@"mp.enterY"]; [pill.layer addAnimation:sc forKey:@"mp.enterS"]; [pill.layer addAnimation:op forKey:@"mp.enterO"];
}
static void StartPillAwayWatch(void) {
    static BOOL done; if (done) return; done = YES;
    static BOOL wasAway;
    NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
    [nc addObserverForName:UIApplicationDidEnterBackgroundNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(__unused NSNotification *n) { wasAway = YES; PillAway(); }];
    [nc addObserverForName:UIApplicationWillEnterForegroundNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(__unused NSNotification *n) {
        gPillSnapUntil = CACurrentMediaTime() + 1.2;
        PillResnap();
    }];
    [nc addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(__unused NSNotification *n) {
        BOOL back = wasAway; wasAway = NO;
        if (gPillAway || back) gPillSnapUntil = CACurrentMediaTime() + 1.0;
        PillResnap();
        if (back) PillSettleIn();
        // Music can still lay out a moment later: keep it exact for the first second
        for (NSNumber *d in @[@0.08, @0.25, @0.6]) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(d.doubleValue * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (UIApplication.sharedApplication.applicationState == UIApplicationStateActive) PillResnap();
        });
    }];
}
static void StartWatchdog(void) {
    static int tick = 0;
    StartPillAwayWatch();
    CADisplayLink *dl = [CADisplayLink displayLinkWithTarget:[MPPillTicker shared] selector:@selector(tick:)];
    if (@available(iOS 15.0, *)) dl.preferredFrameRateRange = CAFrameRateRangeMake(30, 60, 60);
    [dl addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    [NSTimer scheduledTimerWithTimeInterval:0.25 repeats:YES block:^(NSTimer *timer) {
        if (UIApplication.sharedApplication.applicationState != UIApplicationStateActive) return;
        tick++;
        UITabBar *tb = gLastTabBar;
        UIWindow *w = tb.window;
        if (gScopeSC.isActive && (tick % 2 == 0)) { @try { ScopeChipContrast(w); } @catch (__unused id e) {} }
        UIView *mini = tb ? MPWeakGet(tb, kMini) : nil;
        UIViewController *root = w.rootViewController;
        BOOL playerUp = PresentedPlayer(root) && !PresentedPlayer(root).isBeingDismissed;
        // 1.14: iOS 27 accent: Music is monochrome, the player keeps blue (star, •••, artist)
        { UIViewController *pv = PresentedPlayer(root); static char kPlayerTinted;
          if (pv.viewIfLoaded) {
              UIColor *pt = nil;   // 1.15: the player follows the monochrome look too
              if (pt && ![pv.view.tintColor isEqual:pt]) { pv.view.tintColor = pt; objc_setAssociatedObject(pv.view, &kPlayerTinted, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
              else if (!pt && objc_getAssociatedObject(pv.view, &kPlayerTinted)) { pv.view.tintColor = nil; objc_setAssociatedObject(pv.view, &kPlayerTinted, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
          } }

        // Keep the pill small.
        if (gRound && mini && mini.window && !mini.hidden && mini.alpha >= 0.01 &&
            !mini.layer.animationKeys.count && !playerUp && objc_getAssociatedObject(mini, kStyled)) {
            @try {
                CGFloat r = mini.bounds.size.height / 2;
                if (mini.layer.cornerRadius != r) mini.layer.cornerRadius = r;
                ApplyPillTransform(mini, YES);
            } @catch (__unused id e) {}
        }
        // Nothing playing: taps on the bar (outside its buttons) do nothing.
        if (mini && mini.window) { @try { NotPlayingBlock(mini); } @catch (__unused id e) {} }
        // Scrolling title.
        if (mini && !playerUp) { @try { MarqueeTick(mini); } @catch (__unused id e) {} }
        // Album/playlist buttons and glass top buttons.
        if (w && !playerUp) {
            @try { AlbumTick(w); } @catch (__unused id e) {}
            { static CFTimeInterval lastAb; UIScrollView *acv = gArtistCV;
              if (acv.window == w) { @try { ApplyAboutHide((UIScrollView *)acv); } @catch (__unused id e) {} }
              if (acv.window == w && CACurrentMediaTime() - lastAb > 1.0) { lastAb = CACurrentMediaTime(); @try { AboutScan(acv, NO); } @catch (__unused id e) {} } }
            @try { NavTick(TopNavBar(w)); } @catch (__unused id e) {}
            @try { FloatTick(w); } @catch (__unused id e) {}
        }
        // Full player: round queue button (backup for the hook) + debug map.
        UIView *player = nil;
        if (w && PlayerIsUp(w, &player)) {
            @try { SweepQueueButtons(player, 0); } @catch (__unused id e) {}
            @try { QueueTick(player); } @catch (__unused id e) {}
            @try { MotionTick(w); } @catch (__unused id e) {}   // animated cover on the artwork
            @try { PlayerExtras(player, w); } @catch (__unused id e) {}
            if (tick % 4 == 0) { @try { PlayerDebug(player, w); } @catch (__unused id e) {} }
        } else if (w) {
            [[w viewWithTag:PLAYERDEBUG_TAG] removeFromSuperview];
        }
        // Keep the debug box current.
        if (gDebug && tb && tick % 4 == 0) { @try { Update(tb); } @catch (__unused id e) {} }
    }];
}

#pragma mark - artist long-press preview + favorite stars in search

static BOOL MenuHas(NSArray *kids, NSArray *prefixes) {
    for (UIMenuElement *e in kids) {
        if ([e isKindOfClass:[UIMenu class]]) { if (MenuHas(((UIMenu *)e).children, prefixes)) return YES; continue; }
        NSString *t = e.title.lowercaseString ?: @"";
        for (NSString *p in prefixes) if ([t hasPrefix:p]) return YES;
    }
    return NO;
}
// An artist's menu: "Create Station", and nothing you'd only do to a song / album.
static BOOL IsArtistMenu(UIMenu *m) {
    if (!m) return NO;
    return MenuHas(m.children, @[@"create station"]) && !MenuHas(m.children, @[@"play next", @"play last", @"add to library", @"add to a playlist", @"add to playlist", @"download", @"delete from library", @"remove"]);
}
#define APREV_TAG 0x4D504150
static NSString *gMenuArtistName;
// iOS 26 artist preview: a small card, round photo on the left, name and a
// chevron next to it. Built over Music's own preview (so tapping it still opens
// the artist), copying the photo and name out of it as they load.
static void StyleArtistPreview(UIViewController *vc) {
    UIView *root = vc.view;
    if (!root || [root viewWithTag:APREV_TAG]) return;
    CGFloat W = MIN(UIScreen.mainScreen.bounds.size.width - 90, 300), H = 128;
    vc.preferredContentSize = CGSizeMake(W, H);
    UIView *card = [[UIView alloc] initWithFrame:root.bounds];
    card.tag = APREV_TAG;
    card.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    card.backgroundColor = Dyn(UIColor.whiteColor, [UIColor colorWithRed:0.13 green:0.13 blue:0.14 alpha:1]);
    UIImageView *photo = [UIImageView new];
    photo.tag = 1; photo.contentMode = UIViewContentModeScaleAspectFill; photo.clipsToBounds = YES;
    photo.backgroundColor = Dyn([UIColor colorWithWhite:0 alpha:0.06], [UIColor colorWithWhite:1 alpha:0.08]);
    [card addSubview:photo];
    UILabel *name = [UILabel new];
    name.tag = 2; name.font = [UIFont systemFontOfSize:22 weight:UIFontWeightBold];
    name.textColor = UIColor.labelColor; name.adjustsFontSizeToFitWidth = YES; name.minimumScaleFactor = 0.7;
    [card addSubview:name];
    UIImageView *chev = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:17 weight:UIImageSymbolWeightSemibold]]];
    chev.tag = 3; chev.tintColor = UIColor.secondaryLabelColor; chev.contentMode = UIViewContentModeCenter;
    [card addSubview:chev];
    [root addSubview:card];
    __weak UIViewController *wvc = vc;
    __weak UIView *wcard = card;
    __block int n = 0;
    [NSTimer scheduledTimerWithTimeInterval:0.05 repeats:YES block:^(NSTimer *t) {
        UIViewController *v = wvc; UIView *c = wcard;
        if (!v || !c || ++n > 200) { [t invalidate]; return; }
        @try {
            UIView *r = v.view;
            if (!CGSizeEqualToSize(v.preferredContentSize, CGSizeMake(W, H))) v.preferredContentSize = CGSizeMake(W, H);
            if (r.subviews.lastObject != c) [r bringSubviewToFront:c];
            c.frame = r.bounds;
            CGSize S = c.bounds.size;
            CGFloat d = MIN(S.height - 24, 104);
            UIImageView *ph = [c viewWithTag:1]; UILabel *nm = [c viewWithTag:2]; UIView *ch = [c viewWithTag:3];
            ph.frame = CGRectMake(14, (S.height - d) / 2, d, d); ph.layer.cornerRadius = d / 2;
            ch.frame = CGRectMake(S.width - 36, 0, 24, S.height);
            nm.frame = CGRectMake(CGRectGetMaxX(ph.frame) + 16, 0, CGRectGetMinX(ch.frame) - CGRectGetMaxX(ph.frame) - 22, S.height);
            // Copy the photo and the name from Music's preview underneath.
            UIImage *best = nil; CGFloat area = 0; NSString *txt = nil;
            NSMutableArray *st = [NSMutableArray arrayWithArray:r.subviews];
            int g = 0;
            while (st.count && g++ < 400) {
                UIView *x = st.lastObject; [st removeLastObject];
                if (x == c) continue;
                CGFloat a = x.bounds.size.width * x.bounds.size.height;
                UIImage *im = [x isKindOfClass:[UIImageView class]] ? ((UIImageView *)x).image : nil;
                if (!im && x.layer.contents && CFGetTypeID((__bridge CFTypeRef)x.layer.contents) == CGImageGetTypeID())
                    im = [UIImage imageWithCGImage:(__bridge CGImageRef)x.layer.contents];
                if (im && a > area && x.bounds.size.width > 60) { area = a; best = im; }
                NSString *tx = DrawnText(x);
                if (tx.length && tx.length < 80 && !txt) txt = tx;
                [st addObjectsFromArray:x.subviews];
            }
            if (best && ph.image != best) ph.image = best;
            if (txt.length && ![nm.text isEqualToString:txt]) { nm.text = txt; gMenuArtistName = txt; }
        } @catch (__unused id e) {}
    }];
}
%hook UIContextMenuConfiguration
+ (instancetype)configurationWithIdentifier:(id<NSCopying>)identifier previewProvider:(UIContextMenuContentPreviewProvider)previewProvider actionProvider:(UIContextMenuActionProvider)actionProvider {
    if (!gQueueLook || !previewProvider || !actionProvider) return %orig;
    UIContextMenuContentPreviewProvider pp = [previewProvider copy];
    UIContextMenuActionProvider ap = [actionProvider copy];
    UIContextMenuContentPreviewProvider wrapped = ^UIViewController *{
        UIViewController *vc = pp();
        @try {
            UIMenu *m = ap(@[]);
            if (vc && IsArtistMenu(m)) {
                gMenuArtistName = nil;
                [vc loadViewIfNeeded];
                StyleArtistPreview(vc);
                // The menu tells us if this artist is a favorite: remember it for search.
                UIAction *f = FindKind(m.children, @[@"love", @"unlove"]);
                if (f) {
                    BOOL isFav = [MenuKind(f) isEqualToString:@"unlove"];
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        if (gMenuArtistName.length) SetFavArtist(gMenuArtistName, isFav);
                    });
                }
            }
        } @catch (__unused id e) {}
        return vc;
    };
    UIContextMenuActionProvider wrappedActions = ^UIMenu *(NSArray<UIMenuElement *> *suggested) {
        UIMenu *m = ap(suggested);
        @try {
            if (!IsArtistMenu(m)) return m;
            // Favorite from this menu: also update the star in search.
            UIAction *f = FindKind(m.children, @[@"love", @"unlove"]);
            if (f) {
                BOOL willFav = ![MenuKind(f) isEqualToString:@"unlove"];
                UIAction *mine = [UIAction actionWithTitle:f.title image:f.image identifier:nil handler:^(UIAction *a) {
                    RunAction(f, a);
                    if (gMenuArtistName.length) SetFavArtist(gMenuArtistName, willFav);
                    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
                }];
                mine.attributes = f.attributes;
                NSMutableArray *kids = [NSMutableArray array];
                for (UIMenuElement *e in m.children) {
                    if (e == f) { [kids addObject:mine]; continue; }
                    if ([e isKindOfClass:[UIMenu class]]) {
                        UIMenu *sub = (UIMenu *)e;
                        NSMutableArray *sk = [NSMutableArray array];
                        for (UIMenuElement *x in sub.children) [sk addObject:x == f ? mine : x];
                        [kids addObject:[sub menuByReplacingChildren:sk]];
                        continue;
                    }
                    [kids addObject:e];
                }
                m = [m menuByReplacingChildren:kids];
            }
        } @catch (__unused id e) {}
        return m;
    };
    return %orig(identifier, wrapped, wrappedActions);
}
%end

// A star after a favorited artist's name in search results.
#define FAVSTAR_TAG 0x4D504653
__attribute__((unused)) static void FavStarTick(UIWindow *w) {
    static CFTimeInterval last;
    if (CACurrentMediaTime() - last < 0.3) return;
    last = CACurrentMediaTime();
    NSSet *favs = FavArtists();
    NSMutableArray *cells = [NSMutableArray array];
    NSMutableArray *st = [NSMutableArray arrayWithObject:w];
    int g = 0;
    while (st.count && g++ < 6000) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.hidden || v.alpha < 0.01 || [v isKindOfClass:[UITabBar class]] || v.tag == COLLAPSE_TAG || v.tag == DEBUG_TAG) continue;
        if ([v isKindOfClass:[UICollectionViewCell class]] || [v isKindOfClass:[UITableViewCell class]]) { [cells addObject:v]; continue; }
        [st addObjectsFromArray:v.subviews];
    }
    int rows = 0, starred = 0;
    NSString *sample = @"";
    for (UIView *cell in cells) {
        // The row's texts with their heights: the name / title on top, then
        // "Artist" or "Song · Who" under it. Search rows draw their text in views
        // whose names vary, so: labels, any "Text..." view (read like Music's text
        // drawing views), and text layers.
        NSMutableArray *texts = [NSMutableArray array];
        NSMutableArray *cs = [NSMutableArray arrayWithArray:cell.subviews];
        NSMutableArray *classes = [NSMutableArray array];
        int gc = 0;
        while (cs.count && gc++ < 300) {
            UIView *v = cs.lastObject; [cs removeLastObject];
            if (v.tag == FAVSTAR_TAG || v.hidden || v.alpha < 0.01) continue;
            NSString *cn = NSStringFromClass([v class]);
            NSString *t = nil;
            if ([v isKindOfClass:[UILabel class]]) t = ((UILabel *)v).text;
            else if ([cn containsString:@"Text"] || [cn containsString:@"Label"]) {
                t = DrawnText(v);
                if (!t.length) {
                    for (Class c = [v class]; c && c != [UIView class] && !t.length; c = class_getSuperclass(c)) {
                        unsigned n = 0; Ivar *iv = class_copyIvarList(c, &n);
                        for (unsigned i = 0; i < n && !t.length; i++) {
                            const char *enc = ivar_getTypeEncoding(iv[i]), *nm = ivar_getName(iv[i]);
                            if (!enc || enc[0] != '@' || !nm) continue;
                            NSString *ln = [@(nm) lowercaseString];
                            if ([ln containsString:@"delegate"] || [ln containsString:@"weak"] || [ln containsString:@"parent"]) continue;
                            id o = nil; @try { o = object_getIvar(v, iv[i]); } @catch (__unused id e) {}
                            if ([o isKindOfClass:[NSAttributedString class]]) t = ((NSAttributedString *)o).string;
                            else if ([o isKindOfClass:[NSString class]]) t = o;
                        }
                        free(iv);
                    }
                }
            }
            if (!t.length) for (CALayer *l in v.layer.sublayers) if ([l isKindOfClass:[CATextLayer class]]) {
                id str = ((CATextLayer *)l).string;
                t = [str isKindOfClass:[NSAttributedString class]] ? ((NSAttributedString *)str).string : ([str isKindOfClass:[NSString class]] ? str : nil);
                if (t.length) break;
            }
            if (t.length && t.length > 1) { [texts addObject:@{@"t": t, @"y": @([v convertPoint:CGPointZero toView:cell].y)}]; continue; }
            if (!v.subviews.count && classes.count < 6) [classes addObject:cn];
            [cs addObjectsFromArray:v.subviews];
        }
        [texts sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y2) { return [x[@"y"] compare:y2[@"y"]]; }];
        NSString *name = nil, *sub = nil, *who = nil;
        if (texts.count >= 2) { name = texts[0][@"t"]; sub = texts[1][@"t"]; }
        // Or the row's spoken description: "Never Lose Me, Song, Flo Milli" / "Che, Artist".
        if (!name) {
            NSString *ax = cell.accessibilityLabel.length ? cell.accessibilityLabel : nil;
            if (!ax.length) for (UIView *x in cell.subviews) if (x.accessibilityLabel.length > 3) { ax = x.accessibilityLabel; break; }
            NSArray *parts = [ax componentsSeparatedByString:@", "];
            for (NSUInteger i = 1; i < parts.count; i++) {
                NSString *kind = parts[i];
                if ([kind isEqualToString:@"Artist"] || [kind isEqualToString:@"Song"]) {
                    name = [[parts subarrayWithRange:NSMakeRange(0, i)] componentsJoinedByString:@", "];
                    sub = kind;
                    NSMutableArray *rest = [NSMutableArray array];
                    for (NSUInteger j = i + 1; j < parts.count; j++) if (![parts[j] isEqualToString:@"Explicit"]) [rest addObject:parts[j]];
                    who = [rest componentsJoinedByString:@", "];
                    break;
                }
            }
            if (ax.length && !texts.count) [texts addObject:@{@"t": ax, @"y": @0}];
        }
        BOOL fav = NO, known = NO;
        if (name && sub) {
            NSString *subL = sub.lowercaseString;
            if ([subL isEqualToString:@"artist"]) { known = YES; fav = [favs containsObject:name]; }
            else if ([subL hasPrefix:@"song"]) {
                known = YES;
                if (!who) {
                    NSRange dot = [sub rangeOfString:@"·"];
                    who = dot.location != NSNotFound ? [[sub substringFromIndex:dot.location + 1] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet]
                                                     : (texts.count >= 3 ? texts[2][@"t"] : @"");
                }
                fav = [favs containsObject:SongKey(name, who)];
            }
        }
        if (!sample.length) {
            NSMutableArray *ts = [NSMutableArray array];
            for (NSDictionary *o in texts) [ts addObject:o[@"t"]];
            sample = [NSString stringWithFormat:@"%@ [%@]", [ts componentsJoinedByString:@"/"], [classes componentsJoinedByString:@","]];
        }
        if (known) rows++;
        UIImageView *star = (UIImageView *)[cell viewWithTag:FAVSTAR_TAG];
        if (!fav) { [star removeFromSuperview]; continue; }
        starred++;
        if (!star) {
            star = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"star.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:11 weight:UIImageSymbolWeightBold]]];
            star.tag = FAVSTAR_TAG; star.tintColor = MusicPink(); star.contentMode = UIViewContentModeCenter;
            star.userInteractionEnabled = NO;
            [cell addSubview:star];
            star.alpha = 0; star.transform = CGAffineTransformMakeScale(0.4, 0.4);
            [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.6 options:0 animations:^{ star.alpha = 1; star.transform = CGAffineTransformIdentity; } completion:nil];
        }
        if (cell.clipsToBounds) cell.clipsToBounds = NO;
        // In the left margin, level with the row (iOS 26).
        CGPoint c = [cell convertPoint:CGPointMake(12, 0) fromView:nil];
        c = CGPointMake(round(c.x), round(cell.bounds.size.height / 2));
        if (!CGPointEqualToPoint(star.center, c)) { star.bounds = CGRectMake(0, 0, 16, 16); star.center = c; }
        if (cell.subviews.lastObject != star) [cell bringSubviewToFront:star];
    }
    gFavDebug = [NSString stringWithFormat:@"saved=%lu cells=%lu rows=%d starred=%d e.g. %@", (unsigned long)favs.count, (unsigned long)cells.count, rows, starred, sample.length > 160 ? [sample substringToIndex:160] : sample];
}
%hook UICollectionViewCell
- (void)prepareForReuse { %orig; [[self viewWithTag:FAVSTAR_TAG] removeFromSuperview]; }
%end
%hook UITableViewCell
- (void)prepareForReuse { %orig; [[self viewWithTag:FAVSTAR_TAG] removeFromSuperview]; }
%end

#pragma mark - Up Next capsule

// The song after this one, from the queue list (remembered each time the queue
// page is open). Asking Music's player directly froze Music when the queue was
// opened, so it isn't used.
static id KV(id o, NSString *k) { if (!o) return nil; @try { return [o valueForKey:k]; } @catch (__unused id e) { return nil; } }
// Music's own player answers (what its screens show), remembered as Music reads
// them: the queue in them is already loaded with titles and covers.
static NSHashTable *gResponses;
static id (*origTracklist)(id, SEL);
static id MyTracklist(id self, SEL _cmd) {
    id r = origTracklist(self, _cmd);
    if (![NSThread isMainThread]) return r;   // the list is only touched on the main thread
    if (!gResponses) gResponses = [NSHashTable weakObjectsHashTable];
    if (gResponses.count > 12) [gResponses removeAllObjects];
    [gResponses addObject:self];
    return r;
}
static void HookResponses(void) {
    Class C = NSClassFromString(@"MPCPlayerResponse");
    if (C && class_getInstanceMethod(C, @selector(tracklist))) MSHookMessageEx(C, @selector(tracklist), (IMP)MyTracklist, (IMP *)&origTracklist);
}
// The song after the playing one in a tracklist (nil if it doesn't list one).
static NSString *ItemTitle(id item) {
    id meta = KV(item, @"metadataObject");
    id song = KV(meta, @"song") ?: KV(meta, @"flattenedGenericObject");
    NSString *t = KV(song, @"title");
    return [t isKindOfClass:[NSString class]] ? t : nil;
}
static id NextInTracklist(id tl, NSUInteger *count) {
    id items = KV(tl, @"items");
    NSIndexPath *ip = KV(tl, @"playingItemIndexPath");
    NSMutableArray *all = [NSMutableArray array];
    __block NSInteger at = -1;
    SEL en = NSSelectorFromString(@"enumerateItemsUsingBlock:");
    if ([items respondsToSelector:en]) {
        void (^eb)(id, NSIndexPath *, BOOL *) = ^(id it, NSIndexPath *p2, BOOL *stop) {
            if ([ip isKindOfClass:[NSIndexPath class]] && [p2 isEqual:ip]) at = all.count;
            if (it) [all addObject:it];
            if (all.count > 400) *stop = YES;
        };
        @try { ((void (*)(id, SEL, id))objc_msgSend)(items, en, eb); } @catch (__unused id e) {}
    }
    if (count) *count = all.count;
    if (at < 0 || at + 1 >= (NSInteger)all.count) return nil;
    // An old answer (from an earlier song) would point at the wrong next song.
    NSString *playing = ItemTitle(all[at]);
    if (gNowTitle.length && playing.length && ![playing isEqualToString:gNowTitle]) return nil;
    return all[at + 1];
}
// Ask for the queue the same way Music's own queue screen does (an async player
// request, answered later), then take the item after the playing one.
static void MPCNextTrack(void (^done)(NSString *t, NSString *a, UIImage *img));
static void SongOf(id item, void (^done)(NSString *t, NSString *a, UIImage *img)) {
    id meta = KV(item, @"metadataObject");
    id song = KV(meta, @"song") ?: KV(meta, @"flattenedGenericObject");
    NSString *t = KV(song, @"title"), *ar = KV(KV(song, @"artist"), @"name");
    if (![t isKindOfClass:[NSString class]]) t = nil;
    if (![ar isKindOfClass:[NSString class]]) ar = nil;
    id catalog = KV(song, @"artworkCatalog");
    SEL reqImg = NSSelectorFromString(@"requestImageWithCompletionHandler:");
    if (t && catalog && [catalog respondsToSelector:reqImg]) {
        @try { [catalog setValue:[NSValue valueWithCGSize:CGSizeMake(96, 96)] forKey:@"fittingSize"]; } @catch (__unused id e) {}
        __block BOOL called = NO;
        void (^ic)(UIImage *) = ^(UIImage *im) {
            if (called) return; called = YES;
            dispatch_async(dispatch_get_main_queue(), ^{ done(t, ar, [im isKindOfClass:[UIImage class]] ? im : nil); });
        };
        @try { ((void (*)(id, SEL, id))objc_msgSend)(catalog, reqImg, ic); } @catch (__unused id e) { ic(nil); }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ ic(nil); });
    } else done(t, ar, nil);
}
static void MusicNextTrack(void (^done)(NSString *t, NSString *a, UIImage *img)) {
    NSUInteger best = 0, n = 0;
    id found = nil;
    for (id r in [gResponses allObjects]) {
        id tl = nil; @try { tl = origTracklist ? origTracklist(r, @selector(tracklist)) : KV(r, @"tracklist"); } @catch (__unused id e) {}
        id nx = NextInTracklist(tl, &n);
        if (n > best) best = n;
        if (nx) { found = nx; break; }
    }
    gUpNextDebug = [NSString stringWithFormat:@"music responses=%lu biggest=%lu found=%d", (unsigned long)gResponses.count, (unsigned long)best, found != nil];
    if (found) { SongOf(found, done); return; }
    // Music only loads the playing song for its own screens. Re-send one of its
    // own requests (right player, right details), asking for the songs after it.
    id base = nil;
    for (id r in [gResponses allObjects]) { id rq = KV(r, @"request"); if (rq) { base = rq; break; } }
    SEL perf = NSSelectorFromString(@"performWithCompletion:");
    if (base && [base respondsToSelector:@selector(copyWithZone:)] && [base respondsToSelector:perf]) {
        @try {
            id req = [base copy];
            id itemProps = KV(req, @"playingItemProperties");
            if (itemProps) { @try { [req setValue:itemProps forKey:@"queueItemProperties"]; } @catch (__unused id e) {} }
            Class PS = NSClassFromString(@"MPPropertySet");
            SEL empty = NSSelectorFromString(@"emptyPropertySet");
            if (!KV(req, @"queueSectionProperties") && [PS respondsToSelector:empty]) { @try { [req setValue:((id (*)(id, SEL))objc_msgSend)(PS, empty) forKey:@"queueSectionProperties"]; } @catch (__unused id e) {} }
            SEL setRange = NSSelectorFromString(@"setTracklistRange:");
            Method m = class_getInstanceMethod([req class], setRange);
            const char *enc = m ? method_getTypeEncoding(m) : NULL;
            if (enc && strstr(enc, "=qq}")) {
                struct { NSInteger a; NSInteger b; } range = {0, 4};
                ((void (*)(id, SEL, typeof(range)))objc_msgSend)(req, setRange, range);
            }
            NSString *pre = gUpNextDebug;
            void (^cb)(id, NSError *) = ^(id resp, NSError *err) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    NSUInteger n2 = 0;
                    id nx = nil;
                    @try { nx = NextInTracklist(KV(resp, @"tracklist"), &n2); } @catch (__unused id e) {}
                    gUpNextDebug = [NSString stringWithFormat:@"%@ | resend n=%lu found=%d props=%d err=%@", pre, (unsigned long)n2, nx != nil, itemProps != nil, err ? @(err.code) : @"-"];
                    if (nx) SongOf(nx, done); else MPCNextTrack(done);
                });
            };
            ((void (*)(id, SEL, id))objc_msgSend)(req, perf, cb);
            return;
        } @catch (__unused id e) {}
    }
    MPCNextTrack(done);
}
static void MPCNextTrack(void (^done)(NSString *t, NSString *a, UIImage *img)) {
    Class R = NSClassFromString(@"MPCPlayerRequest"), P = NSClassFromString(@"MPCPlayerPath");
    if (!R || !P || ![P respondsToSelector:NSSelectorFromString(@"deviceActivePlayerPath")]) { gUpNextDebug = @"no MPC"; done(nil, nil, nil); return; }
    @try {
        id path = ((id (*)(id, SEL))objc_msgSend)(P, NSSelectorFromString(@"deviceActivePlayerPath"));
        id req = [R new];
        @try { [req setValue:path forKey:@"playerPath"]; } @catch (__unused id e) {}
        @try { [req setValue:@"MusicPill" forKey:@"label"]; } @catch (__unused id e) {}
        SEL setRange = NSSelectorFromString(@"setTracklistRange:");
        Method m = class_getInstanceMethod(R, setRange);
        const char *enc = m ? method_getTypeEncoding(m) : NULL;
        BOOL ranged = NO;
        if (enc && strstr(enc, "=qq}")) {
            struct { NSInteger a; NSInteger b; } range = {0, 3};
            ((void (*)(id, SEL, typeof(range)))objc_msgSend)(req, setRange, range);
            ranged = YES;
        }
        NSString *encS = enc ? @(enc) : @"none";
        // Which details to load for the queue items (none by default, so the list
        // came back empty): each item's song with its title, artist and artwork.
        Class PS = NSClassFromString(@"MPPropertySet");
        NSString *(^K)(const char *) = ^NSString *(const char *n) { NSString * __strong *p = (NSString * __strong *)dlsym(RTLD_DEFAULT, n); return p ? *p : nil; };
        NSString *kTitle = K("MPModelPropertySongTitle"), *kArt = K("MPModelPropertySongArtwork"), *kArtist = K("MPModelRelationshipSongArtist");
        NSString *kName = K("MPModelPropertyPersonName"), *kGenSong = K("MPModelRelationshipGenericSong");
        SEL psr = NSSelectorFromString(@"propertySetWithProperties:relationships:"), psp = NSSelectorFromString(@"propertySetWithProperties:");
        if (PS && kTitle && kGenSong && [PS respondsToSelector:psr] && [PS respondsToSelector:psp]) {
            NSMutableArray *songProps = [NSMutableArray arrayWithObject:kTitle];
            if (kArt) [songProps addObject:kArt];
            NSMutableDictionary *songRel = [NSMutableDictionary dictionary];
            if (kArtist && kName) songRel[kArtist] = ((id (*)(id, SEL, id))objc_msgSend)(PS, psp, @[kName]);
            id songSet = ((id (*)(id, SEL, id, id))objc_msgSend)(PS, psr, songProps, songRel);
            id itemSet = ((id (*)(id, SEL, id, id))objc_msgSend)(PS, psr, @[], @{kGenSong: songSet});
            for (NSString *key in @[@"queueItemProperties", @"playingItemProperties"]) { @try { [req setValue:itemSet forKey:key]; } @catch (__unused id e) {} }
            @try { [req setValue:((id (*)(id, SEL, id))objc_msgSend)(PS, psp, @[]) forKey:@"queueSectionProperties"]; } @catch (__unused id e) {}
            encS = [encS stringByAppendingString:@" props"];
        }
        SEL perf = NSSelectorFromString(@"performWithCompletion:");
        if (![req respondsToSelector:perf]) { gUpNextDebug = @"no perform"; done(nil, nil, nil); return; }
        void (^cb)(id, NSError *) = ^(id resp, NSError *err) {
            NSString *t = nil, *ar = nil; id catalog = nil;
            @try {
                id tl = KV(resp, @"tracklist");
                id items = KV(tl, @"items");
                NSIndexPath *ip = KV(tl, @"playingItemIndexPath");
                id next = nil;
                // Every item in order, then the one after the playing one.
                NSMutableArray *all = [NSMutableArray array];
                __block NSInteger playingAt = -1;
                SEL en = NSSelectorFromString(@"enumerateItemsUsingBlock:");
                if ([items respondsToSelector:en]) {
                    void (^eb)(id, NSIndexPath *, BOOL *) = ^(id it, NSIndexPath *p2, BOOL *stop) {
                        if ([p2 isKindOfClass:[NSIndexPath class]] && [ip isKindOfClass:[NSIndexPath class]] && [p2 isEqual:ip]) playingAt = all.count;
                        if (it) [all addObject:it];
                    };
                    @try { ((void (*)(id, SEL, id))objc_msgSend)(items, en, eb); } @catch (__unused id e) {}
                }
                if (playingAt >= 0 && playingAt + 1 < (NSInteger)all.count) next = all[playingAt + 1];
                gUpNextDebug = [NSString stringWithFormat:@"%@ | own tl=%@ items=%@ n=%lu at=%ld ip=%@ ranged=%d enc=%@", gUpNextDebug, NSStringFromClass([tl class]), NSStringFromClass([items class]), (unsigned long)all.count, (long)playingAt, ip, ranged, encS.length > 30 ? [encS substringToIndex:30] : encS];
                if (!next && items && [ip isKindOfClass:[NSIndexPath class]]) {
                    SEL gi = NSSelectorFromString(@"globalIndexForIndexPath:"), ig = NSSelectorFromString(@"indexPathForGlobalIndex:"), at = NSSelectorFromString(@"itemAtIndexPath:");
                    if ([items respondsToSelector:gi] && [items respondsToSelector:ig] && [items respondsToSelector:at]) {
                        NSInteger g = ((NSInteger (*)(id, SEL, id))objc_msgSend)(items, gi, ip);
                        NSInteger total = [KV(items, @"totalItemCount") integerValue];
                        if (g >= 0 && (total <= 0 || g + 1 < total)) {
                            NSIndexPath *nip = ((id (*)(id, SEL, NSInteger))objc_msgSend)(items, ig, g + 1);
                            if (nip) next = ((id (*)(id, SEL, id))objc_msgSend)(items, at, nip);
                        }
                    }
                }
                id meta = KV(next, @"metadataObject");
                id song = KV(meta, @"song") ?: KV(meta, @"flattenedGenericObject");
                t = KV(song, @"title"); ar = KV(KV(song, @"artist"), @"name");
                catalog = KV(song, @"artworkCatalog");
                gUpNextDebug = [NSString stringWithFormat:@"%@ next=%@ err=%@", gUpNextDebug, t ?: @"nil", err ? @(err.code) : @"-"];
                if (!t && next) gUpNextDebug = [gUpNextDebug stringByAppendingFormat:@" item=%@ meta=%@", NSStringFromClass([next class]), NSStringFromClass([meta class])];
            } @catch (__unused id e) { gUpNextDebug = @"mpc exception"; }
            NSString *tt = [t isKindOfClass:[NSString class]] ? t : nil, *aa = [ar isKindOfClass:[NSString class]] ? ar : nil;
            SEL reqImg = NSSelectorFromString(@"requestImageWithCompletionHandler:");
            if (catalog && [catalog respondsToSelector:reqImg]) {
                @try { [catalog setValue:[NSValue valueWithCGSize:CGSizeMake(96, 96)] forKey:@"fittingSize"]; } @catch (__unused id e) {}
                __block BOOL called = NO;
                void (^ic)(UIImage *) = ^(UIImage *im) {
                    if (called) return; called = YES;
                    dispatch_async(dispatch_get_main_queue(), ^{ done(tt, aa, [im isKindOfClass:[UIImage class]] ? im : nil); });
                };
                @try { ((void (*)(id, SEL, id))objc_msgSend)(catalog, reqImg, ic); }
                @catch (__unused id e) { ic(nil); }
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ ic(nil); });
            } else dispatch_async(dispatch_get_main_queue(), ^{ done(tt, aa, nil); });
        };
        ((void (*)(id, SEL, id))objc_msgSend)(req, perf, cb);
    } @catch (__unused id e) { gUpNextDebug = @"mpc failed"; done(nil, nil, nil); }
}
// The song after this one: Music's player request first; the queue list
// (remembered whenever the queue page is open) as a backup.
static void FetchNextTrack(void (^done)(NSString *title, NSString *artist, UIImage *art)) {
    NSArray *q = gQueueCache;
    NSString *now = gNowTitle;
    NSDictionary *cached = nil;
    if (q.count && now.length) {
        if ([gQueueCacheFor isEqualToString:now]) cached = q.firstObject;
        else for (NSUInteger i = 0; i + 1 < q.count; i++) if ([q[i][@"t"] isEqualToString:now]) { cached = q[i + 1]; break; }
    }
    MusicNextTrack(^(NSString *t, NSString *a, UIImage *img) {
        if (t.length) done(t, a, img ?: ([cached[@"t"] isEqualToString:t] ? cached[@"img"] : nil));
        else done(cached[@"t"], cached[@"a"], cached[@"img"]);
    });
}
#define UPNEXT_TAG 0x4D50554E
static __weak UIView *gUpNextCap, *gUpNextPill;
static CGRect UpNextFrame(UIView *pill, CGRect pf) {
    // Smaller than the pill: a bit narrower when it's full size, and narrower
    // still when the pill is minimized.
    CGFloat H = 46, W = gCollapsed ? MAX(170, pf.size.width * 0.8) : MAX(220, MIN(pf.size.width * 0.86, 300));
    return CGRectMake(round(CGRectGetMidX(pf) - W / 2), round(CGRectGetMinY(pf) - 10 - H), W, H);
}
@interface MPUpNext : NSObject
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic) BOOL dragging;
+ (instancetype)shared;
@end
@implementation MPUpNext
+ (instancetype)shared { static MPUpNext *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPUpNext new]; }); return t; }
// Stays over the pill as it minimizes / expands.
- (void)follow:(CADisplayLink *)l {
    UIView *cap = gUpNextCap, *pill = gUpNextPill;
    if (!cap.superview || !pill) { [self.link invalidate]; self.link = nil; return; }
    if (pill.hidden || pill.alpha < 0.05) { cap.hidden = YES; return; }
    cap.hidden = NO;
    if (self.dragging || objc_getAssociatedObject(cap, @selector(follow:))) return;   // being pulled / animating
    CALayer *pl = pill.layer.presentationLayer ?: pill.layer;
    CGRect f = UpNextFrame(pill, pl.frame);
    if (CGAffineTransformIsIdentity(cap.transform)) {
        if (fabs(cap.bounds.size.width - f.size.width) > 0.5) cap.bounds = CGRectMake(0, 0, f.size.width, f.size.height);
        CGPoint c = CGPointMake(CGRectGetMidX(f), CGRectGetMidY(f));
        if (hypot(cap.center.x - c.x, cap.center.y - c.y) > 0.5) cap.center = c;
    }
}
- (void)busy:(UIView *)v on:(BOOL)on { objc_setAssociatedObject(v, @selector(follow:), on ? @YES : nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
// Gone: it turns into a drop and falls back into the pill, which jiggles.
- (void)dismiss:(UIView *)v toward:(UIView *)pill {
    if (!v.superview || objc_getAssociatedObject(v, @selector(dismiss:toward:))) return;
    objc_setAssociatedObject(v, @selector(dismiss:toward:), @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [self busy:v on:YES];
    CGFloat dy = pill.superview == v.superview ? CGRectGetMinY(pill.frame) + 8 - v.center.y : 40;
    for (UIView *s in v.subviews) if (![s isKindOfClass:[UIVisualEffectView class]]) [UIView animateWithDuration:0.12 animations:^{ s.alpha = 0; }];
    CGAffineTransform start = v.transform;
    [UIView animateKeyframesWithDuration:0.42 delay:0 options:UIViewKeyframeAnimationOptionCalculationModeCubic | UIViewKeyframeAnimationOptionBeginFromCurrentState animations:^{
        // squeeze into a tall drop...
        [UIView addKeyframeWithRelativeStartTime:0 relativeDuration:0.4 animations:^{ v.transform = CGAffineTransformScale(CGAffineTransformTranslate(start, 0, dy * 0.25), 0.28, 0.9); }];
        // ...that falls into the pill and is swallowed
        [UIView addKeyframeWithRelativeStartTime:0.4 relativeDuration:0.6 animations:^{ v.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, dy), 0.12, 0.3); v.alpha = 0; }];
    } completion:^(__unused BOOL d) {
        [v removeFromSuperview];
        CAKeyframeAnimation *k = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
        k.values = @[@1, @1.05, @0.98, @1.01, @1]; k.duration = 0.45;
        [pill.layer addAnimation:k forKey:@"mp.upnext.swallow"];
    }];
}
- (void)tapped:(UITapGestureRecognizer *)g {
    UIView *v = g.view;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    SkipTrack(YES);
    [self dismiss:v toward:gUpNextPill];
}
// Pull it: it stretches like liquid after your finger; let go far enough (or
// flick) and it drops into the pill, otherwise it springs back.
- (void)pulled:(UIPanGestureRecognizer *)g {
    UIView *v = g.view;
    CGPoint t = [g translationInView:v.superview];
    if (g.state == UIGestureRecognizerStateBegan) { self.dragging = YES; return; }
    if (g.state == UIGestureRecognizerStateChanged) {
        CGFloat tx = t.x * 0.35, ty, stretch;
        if (t.y > 0) { ty = t.y; stretch = MIN(t.y / 220, 0.3); }
        else { ty = -18 * tanh(-t.y / 70); stretch = MIN(-t.y / 900, 0.05); }   // upward: barely gives, like a rubber band
        v.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(tx, ty), 1 - stretch * 0.6, 1 + stretch * 0.5);
        return;
    }
    self.dragging = NO;
    CGPoint vel = [g velocityInView:v.superview];
    if (t.y > 34 || vel.y > 500 || fabs(t.x) > 110 || fabs(vel.x) > 900) {
        [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleSoft] impactOccurred];
        [self dismiss:v toward:gUpNextPill];
    } else {
        [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.55 initialSpringVelocity:0.6 options:UIViewAnimationOptionAllowUserInteraction animations:^{ v.transform = CGAffineTransformIdentity; } completion:nil];
    }
}
@end
static void ShowUpNext(UIView *pill, NSString *title, NSString *artist, UIImage *art) {
    UIView *host = pill.superview;
    if (!host || pill.hidden) return;
    [[host viewWithTag:UPNEXT_TAG] removeFromSuperview];
    CGRect f = UpNextFrame(pill, pill.frame);
    CGFloat H = f.size.height, W = f.size.width;
    UIView *cap = [[UIView alloc] initWithFrame:f];
    cap.tag = UPNEXT_TAG;
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
    g.frame = cap.bounds; g.clipsToBounds = YES; g.layer.cornerRadius = H / 2; g.layer.cornerCurve = kCACornerCurveContinuous;
    g.userInteractionEnabled = NO; g.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [cap addSubview:g];
    FrostGlass(g, cap); ApplyGlow(g, NO);
    MPGlassAny(g);
    UIImageView *iv = [[UIImageView alloc] initWithFrame:CGRectMake(7, (H - 32) / 2, 32, 32)];
    iv.image = art; iv.contentMode = UIViewContentModeScaleAspectFill; iv.clipsToBounds = YES;
    iv.layer.cornerRadius = 8; iv.layer.cornerCurve = kCACornerCurveContinuous;
    iv.backgroundColor = Dyn([UIColor colorWithWhite:0 alpha:0.08], [UIColor colorWithWhite:1 alpha:0.1]);
    [cap addSubview:iv];
    UILabel *k = [[UILabel alloc] initWithFrame:CGRectMake(47, 6, W - 47 - 40, 13)];
    k.text = @"Up Next"; k.font = [UIFont systemFontOfSize:11 weight:UIFontWeightSemibold]; k.textColor = GlassIconDim();
    k.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    [cap addSubview:k];
    UILabel *t = [[UILabel alloc] initWithFrame:CGRectMake(47, 19, W - 47 - 40, 20)];
    t.text = artist.length ? [NSString stringWithFormat:@"%@ · %@", title, artist] : title;
    t.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold]; t.textColor = GlassIcon();
    t.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    [cap addSubview:t];
    UIImageView *fw = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"forward.fill" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:14 weight:UIImageSymbolWeightSemibold]]];
    fw.tintColor = GlassIcon(); fw.contentMode = UIViewContentModeCenter;
    fw.frame = CGRectMake(W - 38, 0, 30, H); fw.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
    [cap addSubview:fw];
    MPUpNext *u = [MPUpNext shared];
    [cap addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:u action:@selector(tapped:)]];
    [cap addGestureRecognizer:[[UIPanGestureRecognizer alloc] initWithTarget:u action:@selector(pulled:)]];
    [host insertSubview:cap belowSubview:pill];
    gUpNextCap = cap; gUpNextPill = pill;
    if (!u.link) { u.link = [CADisplayLink displayLinkWithTarget:u selector:@selector(follow:)]; [u.link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes]; }
    // Pops out of the pill: a small drop rises from it, stretches, then swells
    // into the capsule with a bounce.
    [u busy:cap on:YES];
    for (UIView *s in @[iv, k, t, fw]) s.alpha = 0;
    CGFloat dy = CGRectGetMinY(pill.frame) + 6 - cap.center.y;
    cap.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, dy), 0.1, 0.35);
    cap.alpha = 0;
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleSoft] impactOccurred];
    CAKeyframeAnimation *kp = [CAKeyframeAnimation animationWithKeyPath:@"transform.scale"];
    kp.values = @[@1, @1.04, @0.99, @1]; kp.duration = 0.35;
    [pill.layer addAnimation:kp forKey:@"mp.upnext.pop"];
    [UIView animateWithDuration:0.2 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        cap.alpha = 1;
        cap.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, dy * 0.45), 0.24, 0.85);   // tall drop rising
    } completion:^(__unused BOOL d) {
        [UIView animateWithDuration:0.6 delay:0 usingSpringWithDamping:0.58 initialSpringVelocity:0.7 options:UIViewAnimationOptionAllowUserInteraction animations:^{
            cap.transform = CGAffineTransformIdentity;
        } completion:^(__unused BOOL d2) { [u busy:cap on:NO]; }];
        [UIView animateWithDuration:0.25 delay:0.12 options:0 animations:^{ for (UIView *s in @[iv, k, t, fw]) s.alpha = 1; } completion:nil];
    }];
    __weak UIView *wcap = cap; __weak UIView *wpill = pill;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(11 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (wcap && !u.dragging) [u dismiss:wcap toward:wpill];
    });
}
static void UpNextCheck(NSDictionary *info, NSString *title, UIView *pill) {
    static NSString *shownFor, *lastTitle;
    UIView *host = pill.superview;
    if (![title isEqualToString:lastTitle]) {
        lastTitle = title;
        UIView *old = [host viewWithTag:UPNEXT_TAG];
        if (old) [[MPUpNext shared] dismiss:old toward:pill];   // the song changed: it's done its job
    }
    if (!gUpNext || gOtherApp || [shownFor isEqualToString:title] || pill.hidden) return;
    double dur = [info[@"kMRMediaRemoteNowPlayingInfoDuration"] doubleValue];
    double el = [info[@"kMRMediaRemoteNowPlayingInfoElapsedTime"] doubleValue];
    double rate = [info[@"kMRMediaRemoteNowPlayingInfoPlaybackRate"] doubleValue];
    NSDate *ts = info[@"kMRMediaRemoteNowPlayingInfoTimestamp"];
    if (rate <= 0 || dur < 30) return;
    if ([ts isKindOfClass:[NSDate class]]) el += -[ts timeIntervalSinceNow] * rate;
    double left = dur - el;
    if (left > gUpNextSecs + 0.5 || left < 2) return;
    shownFor = title;
    __weak UIView *wpill = pill;
    FetchNextTrack(^(NSString *nt, NSString *na, UIImage *art) {
        UIView *p = wpill;
        if ((!nt.length || [nt isEqualToString:title]) && [lastTitle isEqualToString:title]) { shownFor = nil; return; }   // try again on the next refresh
        if (!p || !nt.length || [nt isEqualToString:title] || ![lastTitle isEqualToString:title]) return;
        ShowUpNext(p, nt, na, art);
    });
}

#pragma mark - pinned songs on Search

#define PINS_TAG 0x4D50504E
#define PINS_H 60.0
static NSArray *Pins(void) { return [[NSUserDefaults standardUserDefaults] arrayForKey:@"mp.pins"] ?: @[]; }
static void SavePins(NSArray *a) { [[NSUserDefaults standardUserDefaults] setObject:a forKey:@"mp.pins"]; }
static NSInteger PinIndex(NSString *t, NSString *a) {
    NSArray *ps = Pins();
    for (NSUInteger i = 0; i < ps.count; i++) if ([ps[i][@"t"] isEqualToString:t ?: @""] && [ps[i][@"a"] isEqualToString:a ?: @""]) return i;
    return -1;
}
// "Pin to Search" in the player's ••• menu (the song playing).
static UIAction *PinMenuAction(void) {
    if (!gPins) return nil;
    UIWindow *w = gLastTabBar.window;
    if (!gNowTitle.length) gNowTitle = ((MPMiniPill *)gPillObj).title.text;
    if (!gNowArtist.length) gNowArtist = ((MPMiniPill *)gPillObj).artist.text;
    if (!w || !PlayerIsUp(w, NULL) || !gNowTitle.length || [gNowTitle isEqualToString:@"Not Playing"]) { gPinsDebug = [NSString stringWithFormat:@"menu: player=%d title=%lu", w ? PlayerIsUp(w, NULL) : -1, (unsigned long)gNowTitle.length]; return nil; }
    NSString *t = gNowTitle, *a = gNowArtist ?: @"";
    BOOL pinned = PinIndex(t, a) >= 0;
    return [UIAction actionWithTitle:pinned ? @"Unpin from Search" : @"Pin to Search" image:[UIImage systemImageNamed:pinned ? @"pin.slash" : @"pin"] identifier:nil handler:^(__unused UIAction *x) {
        NSMutableArray *ps = [Pins() mutableCopy];
        NSInteger i = PinIndex(t, a);
        if (i >= 0) [ps removeObjectAtIndex:i];
        else {
            NSMutableDictionary *d = [@{@"t": t, @"a": a} mutableCopy];
            UIImage *img = ((MPMiniPill *)gPillObj).art.image;
            if (img) {
                UIGraphicsImageRenderer *r = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(80, 80)];
                NSData *jpg = UIImageJPEGRepresentation([r imageWithActions:^(__unused UIGraphicsImageRendererContext *c) { [img drawInRect:CGRectMake(0, 0, 80, 80)]; }], 0.8);
                if (jpg) d[@"img"] = jpg;
            }
            [ps insertObject:d atIndex:0];
            while (ps.count > 10) [ps removeLastObject];
        }
        SavePins(ps);
        [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
        ShowToast(nil, i >= 0 ? @"pin.slash.fill" : @"pin.fill", i >= 0 ? @"Unpinned" : @"Pinned to Search");
    }];
}
static __weak UISearchController *gPinsSC;
@interface MPPins : NSObject
+ (instancetype)shared;
@end
@implementation MPPins
+ (instancetype)shared { static MPPins *t; static dispatch_once_t o; dispatch_once(&o, ^{ t = [MPPins new]; }); return t; }
// Tap: search for it (the song comes up first).
- (void)tap:(UITapGestureRecognizer *)g {
    NSArray *ps = Pins();
    NSInteger i = g.view.tag - 1;
    if (i < 0 || i >= (NSInteger)ps.count) return;
    UISearchController *sc = gPinsSC;
    UISearchBar *sb = sc.searchBar;
    if (!sb) return;
    NSString *q = [NSString stringWithFormat:@"%@ %@", ps[i][@"t"], ps[i][@"a"]];
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight] impactOccurred];
    sb.text = q;
    @try {
        if ([sb.delegate respondsToSelector:@selector(searchBar:textDidChange:)]) [sb.delegate searchBar:sb textDidChange:q];
        if ([sc.searchResultsUpdater respondsToSelector:@selector(updateSearchResultsForSearchController:)]) [sc.searchResultsUpdater updateSearchResultsForSearchController:sc];
        if ([sb.delegate respondsToSelector:@selector(searchBarSearchButtonClicked:)]) [sb.delegate searchBarSearchButtonClicked:sb];
    } @catch (__unused id e) {}
    [sb.searchTextField resignFirstResponder];
}
// Hold: unpin (it squishes away).
- (void)hold:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    UIView *chip = g.view;
    NSInteger i = chip.tag - 1;
    NSMutableArray *ps = [Pins() mutableCopy];
    if (i < 0 || i >= (NSInteger)ps.count) return;
    [ps removeObjectAtIndex:i];
    SavePins(ps);
    [[[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium] impactOccurred];
    [UIView animateWithDuration:0.3 animations:^{ chip.transform = CGAffineTransformMakeScale(0.2, 0.2); chip.alpha = 0; }
                     completion:^(__unused BOOL d) { [[chip.superview.superview viewWithTag:PINS_TAG] setNeedsLayout]; objc_setAssociatedObject(chip.superview, @selector(hold:), nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }];
}
@end
static void PinsEval(UIScrollView *list, UISearchController *sc, UISearchBar *sb) {
    if (!list) return;
    UIView *row = [list viewWithTag:PINS_TAG];
    NSArray *ps = Pins();
    BOOL want = gPins && sc.isActive && sb.text.length == 0 && ps.count > 0;
    gPinsDebug = [NSString stringWithFormat:@"on=%d active=%d text=%lu pins=%lu", gPins, sc.isActive, (unsigned long)sb.text.length, (unsigned long)ps.count];
    BOOL inset = objc_getAssociatedObject(list, &kPinsInset) != nil;
    if (!want) {
        if (inset) {
            UIEdgeInsets i = list.contentInset; i.top -= PINS_H;
            objc_setAssociatedObject(list, &kPinsInset, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            list.contentInset = i;
        }
        [row removeFromSuperview];
        return;
    }
    gPinsSC = sc;
    if (!inset) {
        objc_setAssociatedObject(list, &kPinsInset, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        list.contentInset = list.contentInset;   // the hook adds the room
        if (list.contentOffset.y > -list.adjustedContentInset.top - 1) list.contentOffset = CGPointMake(0, -list.adjustedContentInset.top);
    }
    UIScrollView *strip = (UIScrollView *)row;
    // Rebuild only when the pins changed.
    NSString *sig = [[ps valueForKey:@"t"] componentsJoinedByString:@"|"];
    if (!strip || ![objc_getAssociatedObject(strip, &gPinsSC) isEqualToString:sig]) {
        [strip removeFromSuperview];
        strip = [UIScrollView new];
        strip.tag = PINS_TAG; strip.showsHorizontalScrollIndicator = NO; strip.alwaysBounceHorizontal = YES;
        strip.clipsToBounds = NO;
        objc_setAssociatedObject(strip, &gPinsSC, sig, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        CGFloat x = 20, H = 44;
        for (NSUInteger i = 0; i < ps.count; i++) {
            NSDictionary *p = ps[i];
            UIFont *f = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
            NSString *t = p[@"t"];
            CGFloat tw = MIN(ceil([t sizeWithAttributes:@{NSFontAttributeName: f}].width), 170);
            CGFloat W = 6 + 32 + 10 + tw + 16;
            UIView *chip = [[UIView alloc] initWithFrame:CGRectMake(x, (PINS_H - H) / 2, W, H)];
            chip.tag = i + 1;
            UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:TabGlassEffect()];
            g.frame = chip.bounds; g.clipsToBounds = YES; g.layer.cornerRadius = H / 2; g.layer.cornerCurve = kCACornerCurveContinuous;
            g.userInteractionEnabled = NO;
            [chip addSubview:g];
            MPGlassAny(g);
            UIImageView *iv = [[UIImageView alloc] initWithFrame:CGRectMake(6, 6, 32, 32)];
            iv.image = [p[@"img"] isKindOfClass:[NSData class]] ? [UIImage imageWithData:p[@"img"]] : nil;
            iv.contentMode = UIViewContentModeScaleAspectFill; iv.clipsToBounds = YES; iv.layer.cornerRadius = 16;
            iv.backgroundColor = Dyn([UIColor colorWithWhite:0 alpha:0.08], [UIColor colorWithWhite:1 alpha:0.1]);
            [chip addSubview:iv];
            UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(48, 0, tw, H)];
            l.text = t; l.font = f; l.textColor = GlassIcon();
            [chip addSubview:l];
            [chip addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:[MPPins shared] action:@selector(tap:)]];
            UILongPressGestureRecognizer *lp = [[UILongPressGestureRecognizer alloc] initWithTarget:[MPPins shared] action:@selector(hold:)];
            lp.minimumPressDuration = 0.5;
            [chip addGestureRecognizer:lp];
            [strip addSubview:chip];
            x += W + 10;
            // pop in one after another
            chip.alpha = 0; chip.transform = CGAffineTransformMakeScale(0.6, 0.6);
            [UIView animateWithDuration:0.45 delay:0.04 * i usingSpringWithDamping:0.6 initialSpringVelocity:0.5 options:0 animations:^{ chip.alpha = 1; chip.transform = CGAffineTransformIdentity; } completion:nil];
        }
        strip.contentSize = CGSizeMake(x + 10, PINS_H);
        [list addSubview:strip];
    }
    // Glass look follows light / dark.
    for (UIView *chip in strip.subviews) for (UIView *g in chip.subviews) if ([g isKindOfClass:[UIVisualEffectView class]]) { FrostGlass((UIVisualEffectView *)g, nil); ApplyGlow((UIVisualEffectView *)g, NO); }
    CGRect want2 = CGRectMake(0, -PINS_H, list.bounds.size.width, PINS_H);
    if (!CGRectEqualToRect(strip.frame, want2)) strip.frame = want2;
}

#pragma mark - artist About sheet

#define ABOUTHIDE_KEY "mp.aboutHide"
static char kAboutData;
static NSString *TextOf(UIView *v) {
    if ([v isKindOfClass:[UILabel class]]) return ((UILabel *)v).text ?: ((UILabel *)v).attributedText.string;
    if (![NSStringFromClass([v class]) containsString:@"Text"]) return nil;
    // Music's text views: the longest string they hold (the first one isn't
    // always the text you see).
    NSString *best = nil;
    for (Class c = [v class]; c && c != [UIView class]; c = class_getSuperclass(c)) {
        unsigned n = 0; Ivar *iv = class_copyIvarList(c, &n);
        for (unsigned i = 0; i < n; i++) {
            const char *enc = ivar_getTypeEncoding(iv[i]), *nm = ivar_getName(iv[i]);
            if (!enc || enc[0] != '@' || !nm) continue;
            NSString *ln = [@(nm) lowercaseString];
            if ([ln containsString:@"delegate"] || [ln containsString:@"weak"] || [ln containsString:@"parent"] || [ln containsString:@"owner"]) continue;
            id o = nil; @try { o = object_getIvar(v, iv[i]); } @catch (__unused id e) {}
            NSString *t = [o isKindOfClass:[NSAttributedString class]] ? ((NSAttributedString *)o).string : ([o isKindOfClass:[NSString class]] ? o : nil);
            if (t.length > best.length && t.length < 20000) best = t;
        }
        free(iv);
    }
    for (NSString *k in @[@"attributedText", @"text"]) {
        id o = nil; @try { o = [v valueForKey:k]; } @catch (__unused id e) {}
        NSString *t = [o isKindOfClass:[NSAttributedString class]] ? ((NSAttributedString *)o).string : ([o isKindOfClass:[NSString class]] ? o : nil);
        if (t.length > best.length) best = t;
    }
    return best ?: DrawnText(v);
}

// Reads the About part at the bottom of an artist page: the text, From, Born,
// Genre, and the header photo. Also remembers where it sits so it can be taken
// off the page. force: scroll the list there for a moment (invisibly) to load it.
// The artist page is a vertical stack (one scroll view, one child per section:
// header, Top Songs, Albums, ..., About, Similar Artists).
static UIScrollView *PageScroller(UIView *inPage) {
    UIScrollView *sv = nil;
    UIWindow *w = inPage.window;
    for (UIView *p = inPage.superview; p; p = p.superview)
        if ([p isKindOfClass:[UIScrollView class]] && (!w || p.bounds.size.height > w.bounds.size.height * 0.5)) sv = (UIScrollView *)p;
    return sv;
}
static NSArray *Sections(UIScrollView *sv) {
    NSMutableArray *a = [NSMutableArray array];
    for (UIView *v in sv.subviews) if (v.bounds.size.width > sv.bounds.size.width * 0.8 && v.bounds.size.height > 8 && ![v isKindOfClass:[UIImageView class]]) [a addObject:v];
    [a sortUsingComparator:^NSComparisonResult(UIView *x, UIView *y) { return x.frame.origin.y < y.frame.origin.y ? NSOrderedAscending : NSOrderedDescending; }];
    return a;
}
static NSArray *TextsIn(UIView *root) {
    NSMutableArray *out = [NSMutableArray array];
    NSMutableArray *st = [NSMutableArray arrayWithObject:root];
    int g = 0;
    while (st.count && g++ < 1500) {
        UIView *v = st.lastObject; [st removeLastObject];
        if (v.hidden) continue;
        NSString *t = TextOf(v);
        if (!t.length && v.accessibilityLabel.length && !v.subviews.count) t = v.accessibilityLabel;
        if (t.length) { [out addObject:@{@"t": t, @"y": @([v convertPoint:CGPointZero toView:root].y)}]; continue; }
        [st addObjectsFromArray:v.subviews];
    }
    [out sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y) { return [x[@"y"] compare:y[@"y"]]; }];
    return out;
}
static char kAboutHidden;   // on the scroll view: set once the About was found
static char kAboutSig, kAboutGap;
static void ApplyAboutHide(UIScrollView *sv);
static NSMutableDictionary *gPageLayoutIMPs;
static void PageLayout(UIScrollView *self, SEL _cmd) {
    IMP orig = NULL;
    for (Class c = object_getClass(self); c && !orig; c = class_getSuperclass(c)) orig = [gPageLayoutIMPs[NSStringFromClass(c)] pointerValue];
    if (orig) ((void (*)(id, SEL))orig)(self, _cmd);
    if (objc_getAssociatedObject(self, &kAboutHidden)) { @try { ApplyAboutHide(self); } @catch (__unused id e) {} }
}
static NSMutableDictionary *gPageSizeIMPs;
static void PageSetContentSize(UIScrollView *self, SEL _cmd, CGSize size) {
    IMP orig = NULL;
    for (Class c = object_getClass(self); c && !orig; c = class_getSuperclass(c)) orig = [gPageSizeIMPs[NSStringFromClass(c)] pointerValue];
    NSNumber *gap = objc_getAssociatedObject(self, &kAboutGap);
    if (gap) size.height = MAX(self.bounds.size.height, size.height - gap.doubleValue);
    if (orig) ((void (*)(id, SEL, CGSize))orig)(self, _cmd, size);
}
__attribute__((unused)) static void HookPageLayout(UIScrollView *sv) {
    Class c = object_getClass(sv);
    if (!gPageSizeIMPs) gPageSizeIMPs = [NSMutableDictionary dictionary];
    if (!gPageSizeIMPs[NSStringFromClass(c)] && c != [UIScrollView class]) {
        if (!class_getInstanceMethod(c, @selector(setContentSize:)) || method_getImplementation(class_getInstanceMethod(c, @selector(setContentSize:))) == method_getImplementation(class_getInstanceMethod([UIScrollView class], @selector(setContentSize:))))
            class_addMethod(c, @selector(setContentSize:), method_getImplementation(class_getInstanceMethod([UIScrollView class], @selector(setContentSize:))), "v@:{CGSize=dd}");
        IMP old = NULL;
        MSHookMessageEx(c, @selector(setContentSize:), (IMP)PageSetContentSize, &old);
        if (old) gPageSizeIMPs[NSStringFromClass(c)] = [NSValue valueWithPointer:(const void *)old];
    }
    if (!gPageLayoutIMPs) gPageLayoutIMPs = [NSMutableDictionary dictionary];
    NSString *k = NSStringFromClass(c);
    if (gPageLayoutIMPs[k] || c == [UIScrollView class]) return;
    // only a class that has its own layoutSubviews (else we'd hook UIScrollView for everyone)
    unsigned n = 0; Method *ms = class_copyMethodList(c, &n); BOOL own = NO;
    for (unsigned i = 0; i < n; i++) if (method_getName(ms[i]) == @selector(layoutSubviews)) own = YES;
    free(ms);
    if (!own) { class_addMethod(c, @selector(layoutSubviews), class_getMethodImplementation([UIScrollView class], @selector(layoutSubviews)), "v@:"); }
    IMP old = NULL;
    MSHookMessageEx(c, @selector(layoutSubviews), (IMP)PageLayout, &old);
    if (old) gPageLayoutIMPs[k] = [NSValue valueWithPointer:(const void *)old];
}
static NSDictionary *AboutScan(UIView *inPage, BOOL force) {
    UIScrollView *sv = [inPage isKindOfClass:[UIScrollView class]] && inPage.bounds.size.height > 300 ? (UIScrollView *)inPage : PageScroller(inPage);
    if (!sv) { gAboutDebug = @"no page"; return nil; }
    gArtistCV = (id)sv;
    NSDictionary *have = objc_getAssociatedObject(sv, &kAboutData);
    if (have[@"about"] && !force) { ApplyAboutHide(sv); return have; }
    NSMutableDictionary *out = [have mutableCopy] ?: [NSMutableDictionary dictionary];
    NSHashTable *hide = [NSHashTable weakObjectsHashTable];
    NSMutableArray *dbg = [NSMutableArray array];
    BOOL (^read)(void) = ^BOOL {
        BOOL got = NO;
        for (UIView *sec in Sections(sv)) {
            NSArray *tx = TextsIn(sec);
            NSString *cn = NSStringFromClass([sec class]);
            if (dbg.count < 9) [dbg addObject:[NSString stringWithFormat:@"%@:%lu", cn.length > 18 ? [cn substringFromIndex:cn.length - 18] : cn, (unsigned long)tx.count]];
            BOOL isAbout = NO;
            for (NSUInteger i = 0; i < tx.count; i++) {
                NSString *t = tx[i][@"t"], *u = t.uppercaseString, *next = i + 1 < tx.count ? tx[i + 1][@"t"] : nil;
                if ([t isEqualToString:@"About"]) {
                    isAbout = YES;
                    NSString *body = nil;
                    for (NSUInteger j = i + 1; j < tx.count && j < i + 4; j++) if ([tx[j][@"t"] length] > body.length && [tx[j][@"t"] length] > 25) body = tx[j][@"t"];
                    if (body) { out[@"about"] = body; got = YES; }
                } else if (next && ([u isEqualToString:@"FROM"] || [u isEqualToString:@"HOMETOWN"])) { out[@"from"] = next; isAbout = YES; }
                else if (next && ([u isEqualToString:@"BORN"] || [u isEqualToString:@"FORMED"])) { out[@"born"] = next; out[@"bornLabel"] = [u isEqualToString:@"FORMED"] ? @"Formed" : @"Born"; isAbout = YES; }
                else if (next && [u isEqualToString:@"GENRE"]) { out[@"genre"] = next; isAbout = YES; }
            }
            if (isAbout) [hide addObject:sec];
        }
        return got;
    };
    BOOL got = read();
    if (!got && force) {
        CGPoint keep = sv.contentOffset;
        CGFloat maxY = MAX(-sv.adjustedContentInset.top, sv.contentSize.height - sv.bounds.size.height + sv.adjustedContentInset.bottom);
        for (NSNumber *f in @[@1.0, @0.85, @0.7]) {
            sv.contentOffset = CGPointMake(keep.x, maxY * f.doubleValue);
            [sv layoutIfNeeded];
            if ((got = read())) break;
        }
        sv.contentOffset = keep;
        [sv layoutIfNeeded];
    }
    // Header photo: the biggest picture in the first section.
    if (!out[@"photo"]) {
        UIView *first = Sections(sv).firstObject;
        UIImage *best = nil; CGFloat area = 0;
        NSMutableArray *st = first ? [NSMutableArray arrayWithObject:first] : [NSMutableArray array];
        int g = 0;
        while (st.count && g++ < 600) {
            UIView *v = st.lastObject; [st removeLastObject];
            if (v.tag == ARTIST_TAG) continue;
            UIImage *im = [v isKindOfClass:[UIImageView class]] ? ((UIImageView *)v).image : nil;
            CGFloat a2 = v.bounds.size.width * v.bounds.size.height;
            if (im && a2 > area && v.bounds.size.width > 200) { area = a2; best = im; }
            for (CALayer *l in [@[v.layer] arrayByAddingObjectsFromArray:v.layer.sublayers ?: @[]]) {
                id c = l.contents;
                CGFloat la = l.bounds.size.width * l.bounds.size.height;
                if (c && CFGetTypeID((__bridge CFTypeRef)c) == CGImageGetTypeID() && la > area && l.bounds.size.width > 200) { area = la; best = [UIImage imageWithCGImage:(__bridge CGImageRef)c]; }
            }
            [st addObjectsFromArray:v.subviews];
        }
        if (best) out[@"photo"] = best;
    }
    if (gArtistNameText.length) out[@"name"] = gArtistNameText;
    objc_setAssociatedObject(sv, &kAboutData, out, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (hide.count && out[@"about"] && !objc_getAssociatedObject(sv, &kAboutSig)) {
        NSMutableArray *sig = [NSMutableArray array];
        for (UIView *v in hide) { [sig addObject:@{@"cls": NSStringFromClass([v class]), @"top": @(v.frame.origin.y), @"h": @(v.bounds.size.height)}]; objc_setAssociatedObject(v, &kAboutSig, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
        objc_setAssociatedObject(sv, &kAboutSig, sig, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(sv, &kAboutHidden, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        ApplyAboutHide(sv);
    }
    BOOL al = NO; for (UIView *v in hide) if (!v.translatesAutoresizingMaskIntoConstraints) al = YES;
    gAboutDebug = [NSString stringWithFormat:@"autolayout=%d page=%@ secs: %@ about=%d hide=%lu photo=%d", al, NSStringFromClass([sv class]).length > 20 ? [NSStringFromClass([sv class]) substringFromIndex:NSStringFromClass([sv class]).length - 20] : NSStringFromClass([sv class]), [dbg componentsJoinedByString:@" "], out[@"about"] != nil, (unsigned long)hide.count, out[@"photo"] != nil];
    return out;
}
// Hide the About sections and pull everything under them up. Music lays the
// stack out again from time to time, so this runs after each of its layouts.
// The gray panel Music puts behind the bottom sections (About + Similar Artists):
// the page's own black instead.
static void ClearGray(UIView *sec) {
    NSMutableArray *st = [NSMutableArray arrayWithObject:sec];
    int g = 0;
    while (st.count && g++ < 60) {
        UIView *v = st.firstObject; [st removeObjectAtIndex:0];
        UIColor *c = v.backgroundColor;
        CGFloat w = 0, a = 0;
        if (c && [c getWhite:&w alpha:&a] && a > 0.5 && v.bounds.size.width > sec.bounds.size.width * 0.8) {
            BOOL dark = v.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
            if ((dark && w > 0.04 && w < 0.35) || (!dark && w > 0.8 && w < 0.985)) v.backgroundColor = UIColor.clearColor;
        } else if (c && a == 0) {
            CGFloat r = 0, gg = 0, b = 0;
            if ([c getRed:&r green:&gg blue:&b alpha:&a] && a > 0.5 && fabs(r - gg) < 0.03 && fabs(gg - b) < 0.04 && v.bounds.size.width > sec.bounds.size.width * 0.8) {
                BOOL dark = v.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
                if ((dark && r > 0.04 && r < 0.35) || (!dark && r > 0.8 && r < 0.985)) v.backgroundColor = UIColor.clearColor;
            }
        }
        if (st.count < 40) [st addObjectsFromArray:v.subviews];
    }
}
// Collapse the About sections the way Music's own layout understands: a zero
// height constraint (the sections are chained top to bottom, so everything
// under them moves up by itself, no fighting, no flicker).
static char kAboutZero;
static void ApplyAboutHide(UIScrollView *sv) {
    return;   // the page's own About stays as Music shows it
    NSArray *sig = objc_getAssociatedObject(sv, &kAboutSig);
    if (!sig.count) return;
    BOOL after = NO;
    for (UIView *v in Sections(sv)) {
        if (after && !v.hidden) ClearGray(v);   // no gray panel behind Similar Artists
        BOOL match = NO;
        for (NSDictionary *d in sig) if ([NSStringFromClass([v class]) isEqualToString:d[@"cls"]] && [objc_getAssociatedObject(v, &kAboutSig) boolValue]) match = YES;
        if (!match) continue;
        after = YES;
        if (!v.hidden) v.hidden = YES;
        if (!v.clipsToBounds) v.clipsToBounds = YES;
        if (!objc_getAssociatedObject(v, &kAboutZero) && !v.translatesAutoresizingMaskIntoConstraints) {
            NSLayoutConstraint *z = [v.heightAnchor constraintEqualToConstant:0];
            z.priority = UILayoutPriorityRequired;
            z.active = YES;
            objc_setAssociatedObject(v, &kAboutZero, z, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
    }
}
@interface MPAboutVC : UIViewController
@property (nonatomic, strong) NSDictionary *about;
@end
@implementation MPAboutVC
- (void)close { [self dismissViewControllerAnimated:YES completion:nil]; }
- (void)viewDidLoad {
    [super viewDidLoad];
    UIColor *bg = Dyn(UIColor.systemBackgroundColor, [UIColor colorWithRed:0.04 green:0.04 blue:0.05 alpha:1]);
    self.view.backgroundColor = bg;
    UIScrollView *sv = [[UIScrollView alloc] initWithFrame:self.view.bounds];
    sv.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    sv.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    sv.alwaysBounceVertical = YES;
    [self.view addSubview:sv];
    CGFloat W = self.view.bounds.size.width, pad = 24, y = 0;
    NSDictionary *a = self.about;
    // Photo on top, fading into the page.
    CGFloat PH = round(W * 1.0);
    UIImageView *photo = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, W, PH)];
    photo.image = a[@"photo"]; photo.contentMode = UIViewContentModeScaleAspectFill; photo.clipsToBounds = YES;
    photo.backgroundColor = Dyn([UIColor colorWithWhite:0.9 alpha:1], [UIColor colorWithWhite:0.12 alpha:1]);
    [sv addSubview:photo];
    CAGradientLayer *fade = [CAGradientLayer layer];
    fade.frame = CGRectMake(0, PH * 0.45, W, PH * 0.55 + 1);
    UIColor *bgR = [bg resolvedColorWithTraitCollection:self.traitCollection];
    fade.colors = @[(id)[bgR colorWithAlphaComponent:0].CGColor, (id)[bgR colorWithAlphaComponent:0.75].CGColor, (id)bgR.CGColor];
    fade.locations = @[@0, @0.6, @1];
    [photo.layer addSublayer:fade];
    y = PH - 70;
    UILabel *name = [[UILabel alloc] initWithFrame:CGRectMake(pad, y, W - pad * 2, 54)];
    name.text = a[@"name"] ?: gArtistNameText; name.font = [UIFont systemFontOfSize:40 weight:UIFontWeightBold];
    name.textColor = UIColor.labelColor; name.adjustsFontSizeToFitWidth = YES; name.minimumScaleFactor = 0.5;
    name.tag = ARTIST_TAG;   // not one of Music's name copies we hide on the artist page
    [sv addSubview:name];
    y += 74;
    // From | Born
    UIFont *capF = [UIFont systemFontOfSize:17 weight:UIFontWeightRegular], *valF = [UIFont systemFontOfSize:20 weight:UIFontWeightMedium];
    CGFloat colW = (W - pad * 2 - 16) / 2, rowH = 0;
    NSArray *cols = @[@[@"From", a[@"from"] ?: @""], @[a[@"bornLabel"] ?: @"Born", a[@"born"] ?: @""]];
    for (NSUInteger i = 0; i < 2; i++) {
        if (![cols[i][1] length]) continue;
        CGFloat x = pad + i * (colW + 16);
        UILabel *c = [[UILabel alloc] initWithFrame:CGRectMake(x, y, colW, 22)];
        c.text = cols[i][0]; c.font = capF; c.textColor = UIColor.secondaryLabelColor;
        [sv addSubview:c];
        UILabel *v = [UILabel new]; v.text = cols[i][1]; v.font = valF; v.textColor = UIColor.labelColor; v.numberOfLines = 0;
        CGSize vs = [v sizeThatFits:CGSizeMake(colW, 400)];
        v.frame = CGRectMake(x, y + 26, colW, vs.height);
        [sv addSubview:v];
        rowH = MAX(rowH, 26 + vs.height);
    }
    if (rowH > 0) y += rowH + 22;
    if ([a[@"genre"] length]) {
        UILabel *c = [[UILabel alloc] initWithFrame:CGRectMake(pad, y, 200, 22)];
        c.text = @"Genre"; c.font = capF; c.textColor = UIColor.secondaryLabelColor;
        [sv addSubview:c];
        UILabel *chip = [UILabel new];
        chip.text = a[@"genre"]; chip.font = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium]; chip.textColor = UIColor.labelColor;
        chip.textAlignment = NSTextAlignmentCenter;
        CGFloat cw = ceil([chip.text sizeWithAttributes:@{NSFontAttributeName: chip.font}].width) + 30;
        chip.frame = CGRectMake(pad, y + 28, cw, 32);
        chip.layer.cornerRadius = 16; chip.layer.borderWidth = 1;
        chip.layer.borderColor = [UIColor.separatorColor resolvedColorWithTraitCollection:self.traitCollection].CGColor;
        chip.backgroundColor = Dyn([UIColor colorWithWhite:0 alpha:0.04], [UIColor colorWithWhite:1 alpha:0.06]);
        chip.clipsToBounds = YES;
        [sv addSubview:chip];
        y += 28 + 32 + 30;
    }
    if ([a[@"about"] length]) {
        UILabel *h = [[UILabel alloc] initWithFrame:CGRectMake(pad, y, W - pad * 2, 30)];
        h.text = @"About"; h.font = [UIFont systemFontOfSize:22 weight:UIFontWeightBold]; h.textColor = UIColor.labelColor;
        [sv addSubview:h];
        y += 40;
        UILabel *body = [UILabel new];
        body.numberOfLines = 0; body.font = [UIFont systemFontOfSize:19 weight:UIFontWeightRegular];
        body.textColor = UIColor.secondaryLabelColor;
        NSMutableParagraphStyle *ps = [NSMutableParagraphStyle new]; ps.lineSpacing = 4;
        body.attributedText = [[NSAttributedString alloc] initWithString:a[@"about"] attributes:@{NSParagraphStyleAttributeName: ps, NSFontAttributeName: body.font, NSForegroundColorAttributeName: UIColor.secondaryLabelColor}];
        CGSize bs = [body sizeThatFits:CGSizeMake(W - pad * 2, 10000)];
        body.frame = CGRectMake(pad, y, W - pad * 2, bs.height);
        [sv addSubview:body];
        y += bs.height + 40;
    } else {
        UILabel *none = [[UILabel alloc] initWithFrame:CGRectMake(pad, y, W - pad * 2, 60)];
        none.text = @"No About for this artist yet."; none.textColor = UIColor.secondaryLabelColor; none.font = valF;
        [sv addSubview:none];
        y += 80;
    }
    sv.contentSize = CGSizeMake(W, y + 30);
    // Close: round glass X, top left.
    UIButton *x = [UIButton buttonWithType:UIButtonTypeSystem];
    x.frame = CGRectMake(18, 18, 48, 48);
    UIVisualEffectView *g = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemThinMaterialDark]];
    g.frame = x.bounds; g.layer.cornerRadius = 24; g.clipsToBounds = YES; g.userInteractionEnabled = NO;
    [x addSubview:g];
    [x setImage:[UIImage systemImageNamed:@"xmark" withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:18 weight:UIImageSymbolWeightSemibold]] forState:UIControlStateNormal];
    x.tintColor = UIColor.whiteColor;
    [x bringSubviewToFront:x.imageView];
    [x addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:x];
}
@end
static void ShowAboutSheet(UIView *from, NSDictionary *about) {
    UIViewController *top = from.window.rootViewController;
    while (top.presentedViewController) top = top.presentedViewController;
    if (!top) return;
    MPAboutVC *vc = [MPAboutVC new];
    vc.about = about ?: @{};
    vc.modalPresentationStyle = UIModalPresentationPageSheet;
    if (@available(iOS 15.0, *)) {
        UISheetPresentationController *sp = vc.sheetPresentationController;
        sp.detents = @[UISheetPresentationControllerDetent.largeDetent];
        sp.preferredCornerRadius = 38;
    }
    [top presentViewController:vc animated:YES completion:nil];
}

#include "Extras.h"
#include "Landscape.h"
#include "PillPeek.h"
static void ShareNowPlayingFwd(UIView *from) { ShareNowPlaying(from); }
#include "Settings.h"

%ctor {
    NSString *bid = [[NSBundle mainBundle] bundleIdentifier];
    if ([bid isEqualToString:@"com.apple.Preferences"]) { StartSettings(); return; }   // MusicPill's settings page only
    if (![bid isEqualToString:@"com.apple.Music"]) return;
    LoadPrefs();
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL, PrefsChanged, NOTIFY, NULL, CFNotificationSuspensionBehaviorCoalesce);
    %init;
    HookMenuClasses();
    HookResponses();
    HookSymbolButton();
    dispatch_async(dispatch_get_main_queue(), ^{ StartWatchdog(); StartExtras(); StartLandscape(); StartPeek(); });
    // 1.21: Liquid Glass (nya.lol): empty glass left where a bar button was taken away (the old Edit button) fades out
    // 1.21.2: and in Music its glass on the top bars goes away completely: MusicPill's own glass buttons are the ones shown
    gLGNyaHideBars = YES;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{ LGCompatStart(); });
}
