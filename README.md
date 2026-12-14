
# LiveWallpaper App for MacOS 14+

**Languages:** English | [简体中文](README.zh-Hans.md)


## Local playback fork

The SwiftUI app restores saved videos without requesting Accessibility. Open Settings from the menu bar and use General → Launch at login to manage the macOS login item. Registration is opt-in. The switch reflects the system status when the app becomes active. For scripted setup, quit the app and run `open /Applications/LiveWallpaper.app --args --enable-launch-at-login` once. Each helper checks its own wallpaper window’s visibility through AppKit. It does not enumerate other windows. macOS can still check existing permissions and may ask for access to a protected folder when opening a video.

To hide the status icon, turn off **Settings → General → Show in menu bar**. Open LiveWallpaper again from Applications or a launcher to bring its window forward. Closing the window keeps the wallpaper running. With the icon hidden, use **Quit** under General to exit. Login and explicit `--background` launches keep the window closed.

### Build locally

Use Xcode 26 and Git. From the repository root, run

```bash
git submodule update --init --recursive
SIGN_IDENTITY=- ./scripts/release.sh
```

The ad hoc signed app is in `build/release/dmg/LiveWallpaper.app`. Quit the previous version before replacing it in Applications. The app keeps the original bundle identifier and display settings.

### Smoke test

1. Launch the app and select a local video from the menu bar window.
2. Quit and reopen the app. Check that the selected video resumes without an Accessibility dialog.
3. Switch Spaces, cover the desktop and uncover it. Check that playback remains visible when you return.
4. Hide the menu bar icon, close the window and open the app again. Verify that only one window opens and playback continues.
5. Turn the icon back on, then off. Quit, launch manually and verify that the window appears with the icon still hidden. Check that the login item starts in the background.
6. Quit and confirm that the helper exits with the app.

## Using LiveWallpaper

Under General, use the folder button to choose a directory. The adjacent arrow opens it in Finder. Playback contains video controls. Rotation manages wallpaper changes on launch, wake and a timer.

> [!NOTE]
> No dots should be contained in the file name, except the dot for extension!
> 
> ## Eg:
> 
>  - file.1920x1080.mp4 ❌ ('.'s > 1)
> 
>  - file-1920x1080.mp4 ✅ ('.'s = 1)

> [!NOTE]
> Currently support for `.mp4` and `.mov`

> https://github.com/user-attachments/assets/3d82e07d-b6b9-4a7d-b6de-5dd05dff3128

## Bug reports

Post bugs with result of following command.

 `/Applications/LiveWallpaper.app/Contents/MacOS/LiveWallpaper` 

## Gallery

> ![Application](./asset/application.png)

> ## This is a static image, currently LiveWallpaper doesn't support videos on the lock screen.
> ![lockscreen](./asset/lockscreen.png)

> ![settings](./asset/settings.png)

> https://github.com/user-attachments/assets/36fb169e-b7cc-4489-9459-dab07c8dd2c6




> # Performance
> ![p1](./asset/preformance1.png)
> ![p2](./asset/preformance2.png)
> ![p3](./asset/preformance3.png)


<!-- ## Gallery
> <img width="185" height="134" alt="Screenshot 2025-11-30 at 1 52 01 PM" src="https://github.com/user-attachments/assets/0c91fb29-e729-485b-8f93-7080aed68881" />
> <img width="185" height="134" alt="Screenshot 2025-11-30 at 1 51 53 PM" src="https://github.com/user-attachments/assets/7848d2fd-8cc4-4271-a4c0-2868bdf00422" />
 



> ![Screenshot 2025-05-15 at 6 46 35 AM](https://github.com/user-attachments/assets/167b0c08-454f-4d53-9e65-8798aed6459f)

> <img width="2560" height="1600" alt="Screenshot 2025-11-30 at 1 52 34 PM" src="https://github.com/user-attachments/assets/79a24ed8-cc5a-4246-87d0-9c93e04766f2" />

> <img width="2560" height="1600" alt="Screenshot 2025-11-30 at 1 54 35 PM" src="https://github.com/user-attachments/assets/10466b02-77d5-4814-9fb7-a865e62a41ba" />

 

> https://github.com/user-attachments/assets/748c7078-1f99-4182-876f-08aa59d2bc63 -->
 

For licensing details, see [LICENSE](LICENSE).
