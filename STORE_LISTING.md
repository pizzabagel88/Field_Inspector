# Google Play Store Listing Template

## App Information

**App Name**: Field Inspector  
**Package Name**: Confirm the final `applicationId` in `android/app/build.gradle` before entering this in Play Console.
**Category**: Tools / Photography  
**Content Rating**: Complete the Play Console questionnaire; do not assume a rating.

---

## Short Description (80 characters max)
Professional field inspection camera with GPS, compass & embedded annotations

---

## Full Description (4000 characters max)

Field Inspector is a camera app designed for field work, documentation, and project tracking. It provides real-time camera annotations that are permanently embedded in saved photos.

## 🌟 Key Features

### Camera & Capture
- **Multi-Camera Support**: Use front or rear cameras seamlessly
- **Advanced Controls**: Flash modes (off/auto/on), pinch-to-zoom, camera switching
- **Image Orientation Preservation**: Photos save in the same orientation as captured

### Professional Annotation System
- **8 Annotation Types**: Project name, date/time, GPS coordinates, compass direction, elevation, inspector name, custom notes, photo sequence
- **Flexible Placement**: Position each annotation on left, right, or disable
- **Drag-to-Reorder**: Customize annotation order via drag-and-drop
- **Embedded Annotations**: All annotations are burned into saved photos permanently
- **Clean Overlay**: Subtle white text, no background overlay for professional appearance

### Gallery Integration
- **Automatic Gallery Saving**: Photos save to device gallery in "Field Inspector" album
- **Gallery Button**: Quick access to device gallery from camera screen
- **Samsung Camera-Style Layout**: Intuitive gallery button left of centered shutter

### Settings & Persistence
- **Persistent Configuration**: All settings saved between sessions
- **Auto-Save**: Changes save automatically
- **Customizable Metadata**: Project name, inspector name, custom notes

## 🎯 Perfect For

- **Field Inspectors**: Document inspections with GPS-stamped photos
- **Construction Professionals**: Track project progress with annotated photos
- **Surveyors**: Capture site conditions with precise location data
- **Real Estate**: Document property conditions with detailed metadata
- **Insurance Adjusters**: Record claim evidence with time-stamped photos
- **Researchers**: Document field studies with location and direction data
- **Archaeologists**: Document excavation sites with precise coordinates
- **Utility Workers**: Record infrastructure conditions with location data

## 🔐 Privacy & Security

- **No App Server or Analytics**: Photos and settings remain on the device
- **No Internet Required**: Core functionality works offline
- **Local Storage Only**: Photos saved to device gallery
- **No Analytics**: No tracking or data transmission
- **Permissions**: Camera, location, and storage permissions required for functionality

## 📱 Technical Details

- **Minimum Android Version**: Android 8.0 (API 26)
- **Target Android Version**: Android 16 (API 36)
- **Permissions**: Camera; optional foreground Location (Fine/Coarse)
- **Offline Capability**: Yes

## 💡 Use Cases

### Construction Sites
Document construction progress with project name, date, GPS coordinates, and inspector information embedded in every photo. Perfect for daily reports and quality assurance.

### Property Inspections
Capture property conditions with detailed annotations including compass direction, elevation, and custom notes. Ideal for home inspectors and real estate professionals.

### Field Research
Record research sites with precise GPS coordinates, elevation data, and custom notes. Perfect for scientific field studies and environmental monitoring.

### Infrastructure Maintenance
Document utility infrastructure with location data, project information, and sequence numbers for organized record-keeping.

## 🎨 User Experience

- **Intuitive Interface**: Clean, professional design inspired by Samsung camera
- **Fast Performance**: Quick photo capture with minimal lag
- **Customizable**: Configure annotations to match your workflow
- **Professional Output**: High-quality photos with embedded metadata

## 📸 Gallery Integration

- **Automatic Saving**: Photos automatically save to your device gallery
- **Field Inspector Album**: All photos organized in dedicated album
- **Easy Access**: Quick gallery button for viewing saved photos
- **Viewing Mode**: Opens gallery in normal viewing mode (not selection)

## 🏗️ Built for Professionals

Field Inspector is built with professionals in mind who need reliable, accurate documentation. The app ensures that every photo contains the metadata you need for:
- **Compliance**: Meet documentation requirements with timestamped, GPS-stamped photos
- **Organization**: Track projects with custom project names and sequence numbers
- **Accuracy**: Precise GPS coordinates and compass direction embedded in photos
- **Professionalism**: Clean, professional output with subtle annotations

---

## Screenshots Required

Capture real screenshots from the installed app. Play Console shows current quantity and size requirements for each device type. Suggested views:
1. **Camera Screen**: Show camera preview with annotation overlay
2. **Settings Screen**: Show annotation configuration options
3. **Gallery View**: Show saved photos in gallery
4. **Annotation Preview**: Close-up of annotation overlay
5. **Settings Options**: Show drag-to-reorder feature
6. **Camera Controls**: Show flash, zoom, and camera switching

**Screenshot Guidelines**:
- Resolution: 1080x1920 (phone), 1920x1080 (tablet)
- Format: PNG or JPG
- No device frames
- Show the real app; avoid private real-world locations or faces
- Show actual app functionality

---

## Icon Requirements

- **High-res icon**: 512x512px
- **Format**: PNG with transparency
- **Design**: Professional camera/field inspection theme
- **No text**: Icon should be self-explanatory

---

## Feature Graphic (1024x500px)

Create a promotional banner showing:
- App name
- Key features (GPS, annotations, gallery)
- Professional field work imagery
- Clean, modern design

---

## Privacy Policy URL

The drafted policy is `docs/privacy.html`. Publish it through GitHub Pages at `https://pizzabagel88.github.io/Field_Inspector/privacy.html` and verify the link works before using it in Play Console. The app's Settings screen links to this address.

---

## Content Rating

Complete the Play Console content-rating questionnaire based on the finished app. Do not select a rating from this draft.

---

## Store Listing Categories

**Primary**: Tools  
**Secondary**: Photography  

---

## Contact Information

**Developer Name**: pizzabagel

**Email**: booksforgenz-6855@pages.plusgoogle.com

**Privacy Policy**: https://pizzabagel88.github.io/Field_Inspector/privacy.html (after enabling GitHub Pages)

---

## Review Guidelines

The app should be approved as it:
- Provides clear utility for field professionals
- Does not collect personal data
- Has transparent permissions
- Functions as described
- Has professional design and functionality

---

## Testing Checklist

Before submitting, test on:
- [ ] Android 8.0 (API 26) - minimum version
- [ ] Android 10 (API 29)
- [ ] Android 13 (API 33)
- [ ] Android 14/15/16 (latest)
- [ ] Various screen sizes (phone, tablet)
- [ ] Camera permissions
- [ ] Location permissions
- [ ] Permission-denial flows and no-location behavior
- [ ] Gallery integration
- [ ] Annotation embedding
- [ ] Photo saving
- [ ] App stability

---

## Known Limitations

- App requires device with camera and GPS
- Compass requires magnetometer sensor
- Location services must be enabled for GPS
- Gallery app must be installed for gallery button
- Minimum Android 8.0 required for adaptive icons

---

## Future Updates (Roadmap)

Consider adding in future versions:
- [ ] Cloud sync for settings
- [ ] Photo export with metadata spreadsheet
- [ ] Custom annotation templates
- [ ] Voice notes integration
- [ ] PDF report generation
- [ ] Multi-language support
- [ ] Dark mode
- [ ] Custom themes

---

## Submission Checklist

- [ ] Package name matches the final Android `applicationId`
- [ ] App name and description finalized
- [ ] Screenshots created and uploaded
- [ ] High-res icon created
- [ ] Feature graphic created
- [ ] Privacy policy URL provided
- [ ] Content rating set
- [ ] Categories selected
- [ ] Keywords optimized
- [ ] Contact information provided
- [ ] Signing key generated and configured
- [ ] Signed release AAB built and uploaded to internal testing
- [ ] Data safety form and privacy policy completed
- [ ] Twelve testers opted into closed testing for 14 continuous days
- [ ] Tested on multiple devices
- [ ] All permissions documented
- [ ] Store listing reviewed for accuracy

---

## Notes

- Release builds require configured signing; they do not fall back to the debug key.
- Flutter's post-build AAB validation on this Windows machine currently requires Android SDK Command-line Tools. See `PLAY_RELEASE.md`.
- New Google Play apps require a signed AAB. An APK is not a substitute.
- Keep keystore file secure and backed up
- Never lose keystore file - you cannot update app without it

---

## Help & Support

For issues or questions:
- Open an issue on GitHub: https://github.com/pizzabagel88/Field_Inspector/issues
- Contact developer: [Your email]
