# FEATURES — what "Womble MPEG Video Wizard DVD" does

This document describes what the original Windows program does, as told by its own help file, its interface text file (English.ini), its "Tip of the Day" file and its Readme. It is the basis for planning a new, original Mac app. Nothing here comes from the program code.

How to read this document:

- Names of menu items, buttons, options and formats are written exactly as the program shows them, including its own spelling.
- "Not stated in the help" means the sources do not say. Nothing has been guessed.
- "(ini)" after an item means the item appears only in the interface text file, without an explanation in the help. Its exact place or behaviour is then not confirmed.
- "Help" means the HTML help file. "MVW" and "MVW-DVD" are the short names the help uses for the program.

---

## 1. What the program is

| Fact | Value |
|---|---|
| Name | Womble MPEG Video Wizard DVD (short: MVW-DVD) |
| Version | 5.0.1.112 (interface text file). The Readme calls it "Revision 5.112 (10/2015)". |
| Date | October 2015 |
| Maker | Womble Multimedia, Inc. (www.womble.com). Copyright line: 1998-2015. |
| Platform | Windows desktop program (Windows 2000, XP, Vista, 7 are named in the Readme) |
| Older sister products | "MPEG Video Wizard" (same editor without DVD authoring and without the AC-3 encoder) and the older "MPEG2VCR" |

Note on versions: the help file itself is marked 5.0.1.111 and the tips file 5.0.0.101. They are slightly older than the program.

What it is for: it is an editor for MPEG video files (MPEG-1 and MPEG-2, with limited MPEG-4 support). Its main promise is that you can cut, join and rearrange MPEG recordings exactly on the frame you choose, and that the parts you did not change are copied to the new file as they are, without compressing them again. Only the small parts that really changed (a fade, a transition, a title over the picture) are compressed again. This keeps the picture quality and makes saving about as fast as copying a file. The program also has a timeline with four tracks, transitions, image filters, a title editor, sound mixing, an AC-3 (Dolby Digital) sound encoder, export to MPEG-4 and AVI, a set of MPEG repair tools, and a DVD maker with menus and disc burning.

Features list given by the help and the Readme:

- Frame accurate editing: step forward and backward one frame at a time.
- Fast scrubbing (dragging a slider through the whole film) and fast frame stepping.
- No re-encoding when editing DVD-compliant MPEG recordings.
- Smart rendering with minimum video and audio re-encoding.
- AC-3 audio encoder (2 channels or 5.1) and DVD authoring with DVD menus.
- MPEG-2 to MPEG-4 conversion.
- Multi-track timeline.
- Title editor for text and graphics; still image overlay for text and logos.
- Transition library; most transitions can be added with the mouse only.
- Two audio tracks for mixing voice and music.
- MPEG tool box.
- DVD burning tool.
- Several windows that can be arranged freely (layouts).
- Interface languages: English, German, Chinese Simplified officially. Users supplied French, Italian, Russian, Polish, Arabic, Czech and Ukrainian language files.

Supported MPEG formats according to the Readme:

- Video: all MPEG-1 and MPEG-2 video, and limited MPEG-4 video formats.
- Audio: MPEG layer-I and II, Linear PCM, and an AC-3 5.1 channel encoder.
- Systems (the way video and audio are packed together in one file): all MPEG-1, MPEG-2 and limited MPEG-4 formats.

---

## 2. The windows of the program

The program is not one big window. It is a small toolbar plus several separate windows called "components". The four main ones are the Project Manager, the Input Monitor, the Output Monitor and the Timeline.

| Window | What it is for |
|---|---|
| Editor Toolbar (the help also calls it "Taskbar") | The master control. Opens and closes all other windows. Holds the Tools, Component Layout and Help menus and the Exit button. Shows the version and build date. |
| Project Manager (ini: "Project/Media Manager") | Stores and lists projects, media files, effects and saved clips. Four main pages: Project, Files, Effect, Clips. |
| Input Monitor | Video player for source files. Here you look at a file, mark a segment, cut parts out, save a segment ("trim"), take snapshots, set bookmarks. |
| Output Monitor | Video player for the result on the Timeline. Same look as the Input Monitor, with fewer menu entries. |
| Timeline (Timeline Editor) | The main editing window. Four tracks where clips are placed, trimmed, split, moved, faded and joined with transitions. |
| Bookmark window (Bookmark manager / Bookmark Browser) | Belongs to the Input Monitor. Lists bookmarks (index points) of the loaded file. Can create them automatically and turn them into clips. |
| Trim Manager | Belongs to the Input Monitor. A batch list of segments to be saved as separate files later. |
| Transition Panel (ini: "Transition Setup") | Dialog to pick a transition, its style and its values, and the audio transition. |
| Filter dialog (ini: "Filter Setup") | Dialog to add, remove, order and adjust image filters of a clip. |
| Title Editor | Small text and graphics editor for making title clips. |
| Export window (also called "MPEG Writer", ini: "Export") | Saves the Timeline (or a project file) as a new MPEG file. Pages: General, Video, Audio, Monitor. Has a Batch list. |
| MP4 Export window (ini: "Export MP4") | Saves a project as MPEG-4 (MP4 or MOV). Pages: General, Video, Audio. Has a batch list. |
| AVI Exporter (ini: "Export AVI") | Saves a project as an AVI file. |
| DVD Maker (ini also: "Womble DVD Editor") | DVD authoring: video titles, chapters, menus, preview, export to a DVD folder, burning. |
| Tool windows | MPEG Multiplexer, MPEG DeMultiplexer, MPEG Format Converter, MPEG GOP Fixer, MPEG MBS Scanner, DVD Reader, Editor Project Package, DVD Burning Tool, DirectShow Filter Setup. |
| Options window | Settings, on eight pages. |
| Other small windows | Audio Shift, Audio Sound Normalization, Volume Control, Clip Fades, Clip Location & Duration, Begin & End, Set Transparency, Properties, Clip Information, Tip of the Day, Check for Updates, About, licence window. |

Drag and drop connects the windows. Examples given in the help:

- Files from the system file browser can be dropped on the Timeline, the Project Manager, the Input Monitor, the Export Batch list, the Trim Manager, the Editor Project Package window and the DVD Maker.
- Clips can be dragged from the Project Manager to the Input Monitor or to a Timeline track.
- The picture in the Input Monitor can be dragged to the Timeline, to the Project Manager (Video and Audio pages) or into the Trim list.
- Bookmarks can be dragged to the Timeline or to the Clips page.
- The Title Editor has a "Drag Box" to drag the current title to the title track or to the Project Manager.
- Clips on the Timeline can be dragged out to other windows only when the Timeline's "Frozen" switch is on.
- Some windows have a "Drag Box". The help explains it as a handle that means "drag the selected items from this window to another window", because dragging inside the window already has another meaning.

F1 opens the help at the page for the window that has the focus. F10 opens the Options at the page for the window that has the focus.

---

## 3. Menus and toolbars

### 3.1 Editor Toolbar

Buttons (the help does not give the exact order):

| Button | What it does |
|---|---|
| Project/Media Manager | Opens or closes the Project Manager. |
| Timeline | Opens or closes the Timeline (toggle). |
| Input Monitor | Opens or closes the Input Monitor. |
| Output Monitor | Opens or closes the Output Monitor. |
| Export | Opens or closes the Export window. |
| Title Editor | Opens or closes the Title Editor. |
| DVD Maker | Opens or closes the DVD Maker. |
| Tools (with arrow) | Pulls down the Tools menu. |
| Component Layout (with arrow) | Pulls down the layout menu. |
| Help (with arrow) | Pulls down the Help menu. |
| Exit | Closes the program. The program can also be closed with the X on the toolbar or "Close" in the toolbar menu. |

When a fixed layout is active, the buttons of the windows that belong to that layout are disabled. They work again after "Unbind Windows" (see section 18).

### 3.2 Tools menu

| Item | What it does |
|---|---|
| MPEG Multiplexer | Opens the tool that joins one video stream and audio streams into one MPEG file. |
| MPEG DeMultiplexer | Opens the tool that splits an MPEG file into separate video and audio files. |
| MPEG Format Converter (help also: "MPEG Systems Stream Converter") | Opens the tool that changes the packing format of an MPEG file without touching picture or sound. |
| MPEG GOP Fixer | Opens the tool that checks and repairs time code, time stamp and GOP size errors. |
| MPEG MBS Scanner | Opens the tool that finds the separate segments inside a multi-segment MPEG file. |
| DVD Reader Tool | Opens a DVD folder and lets you pick a video title to edit. |
| Editor Project Package | Packs a project and all its media into one file, or unpacks it. |
| MP4 Exporter | Opens the MP4 Export window. |
| AVI Exporter | Opens the AVI Exporter. |
| DVD Burning Tool | Burns a DVD folder to a disc or writes an ISO file. |
| DirectShow Filter Setup (ini) | Dialog to choose external Windows decoders. Not described in the help. See section 15.11. |
| Options... (F10) | Opens the Options window. |

The exact order of the items is not stated in the help.

### 3.3 Component Layout menu

| Item | What it does |
|---|---|
| Default | Standard arrangement of the four main windows. |
| Maximum, Minimum, Output, Input, TwoTimeline, Export (ini) | Other ready-made arrangements. The help only says the menu lists "the most commonly used editor component combinations"; what each one shows is not stated in the help. |
| Resizable | A layout in which windows can be resized. It is the one ready-made layout that leaves the toolbar buttons enabled. |
| Bind Windows | Glues the windows together so they move and come to the front as one. |
| Unbind Windows | Frees the windows so each can be moved, hidden and shown on its own. |
| Save User Layout... | Saves the present arrangement under a name. It is then added to this menu. The dialog has Add, Delete, "Del all" (ini). |
| Reset Layout (F8) (ini) | Puts the layout back. Not explained in the help. |
| (user layouts) | Each saved user layout appears as its own entry. |

### 3.4 Help menu

| Item | What it does |
|---|---|
| Contents, Index..., Search... | Open the help file. |
| Tip of the Day... | Shows the tips window (Prev Tip, Next Tip, FAQ, Close, "Show tips at startup"). |
| Check for Updates... | Connects to the maker's web server, shows a list of changes, downloads update files. |
| Buy Now... | Only shown while the program is unlicensed. |
| Enter License Key... | Only shown while the program is unlicensed. |
| Upgrade... (ini) | Not explained in the help. |
| About... | Shows version and build date. |

### 3.5 Toolbar context menu (right click on the toolbar)

| Item | What it does |
|---|---|
| Clear All | Clears all components and sets all Options back to the values of a fresh installation. Also the way to get back a window that ended up outside the screen. The help advises saving the timeline project and the DVD project first. |
| Reset Taskbar | Puts the toolbar back to its default place (upper right corner of the screen). |
| Hide Taskbar, Always On Top, Close All, Close (ini) | Present in the interface text; not explained in the help. |
| Switch to Magic Cube / Switch to Taskbar, Large Magic Cube, Animation On (ini) | The interface text shows that the toolbar has a second form called "Magic Cube". The help does not describe it. |

The interface text also contains choices that seem to belong to the Clear All window: "Reset editor options", "Delete all the items of project manager and markers", "Reset options and configurations for the Timeline", "Delete user defined Export templates", "Reset user defined layout", "Delete audio peak data cache files". How they are presented is not stated in the help.

### 3.6 Project Manager

Pages (tabs):

| Page | Sub pages | Content |
|---|---|---|
| Project | none | Editor project files. |
| Files | Video, Image, Audio, Title | Media files. |
| Effect | 2D, 3D, Filter, Audio, MyList | Transitions, image filters, audio transitions, and the user's own saved effects. |
| Clips | Video and Audio are named in the help | A clipboard for segments, to share clips between projects. |

Buttons at the top of the window:

| Button | What it does |
|---|---|
| Import | Opens a file dialog and adds projects or media files to the current page. |
| Delete | Removes the selected items from the list. The files stay on disk. |
| Large icons | Shows items as large icons. Only in this view can items be rearranged by dragging. |
| Small icons | Shows items as small icons. |
| Details | Shows items as rows with details. |

Context menu (right click). The items differ per page; the help shows only some of them, the rest come from the interface text:

| Item | What it does |
|---|---|
| Import Items | Same as the Import button. |
| Cut Selected Items, Copy Selected Items, Paste Copied Items (ini) | Clipboard actions on list items. |
| Delete Selected Items | Removes the selected items from the list (also the Delete key). Several items can be selected with Ctrl. |
| Large Icon View, Small Icon View, Detail View | Change the view. |
| Arrange Icons: By Name, By Size, By Extension, By Type (ini) | Sort the list. |
| Select All (ini) | Selects all items. |
| Clip Information | Shows details about the clip (file name, type, size, video format, picture size, duration, frame rate, audio layer, bit rate, sample rate, channels). |
| Properties / Property | For a transition: opens the Transition Panel. |
| Find the File... | For an item marked with a red X (file moved, renamed or deleted): lets you point to the file again. |
| Load List..., Save List..., Clear List | Save the list of the page as a text file, load it back, or empty the page. |
| Export... | For a project: opens the Export window with this project. |
| Export AVI..., Export MP4..., Add to Export Batch (ini) | Send a project to the other exporters or to the export batch list. |
| Pack Project... (ini) | Sends the project to the Editor Project Package tool. |
| Edit in Timeline, Edit in Title Editor, Preview (ini) | Open the item in the matching window. |
| Trim Clip..., Convert Clip Format (ini) | Not explained in the help. |
| Add To MyList | Copies an effect, with its present settings, to the MyList page. |
| Apply to Timeline... | For a selected group of transitions: puts them on the Timeline. The dialog (ini: "Apply Transitons to Timeline") has the choices "Replace existing transitions" and "Apply transition between selected items". |
| Open folder (Ctrl+F8) (ini) | Not explained in the help. |

Mouse actions:

- Double click on a project loads it into the Timeline.
- Double click on a video clip plays it in the Input Monitor. With Ctrl held, the whole source file is loaded and the clip is shown as the marked segment.
- Double click on a title clip opens it in the Title Editor (or plays it in the Input Monitor, depending on an option).
- Double click on a transition or filter opens its settings. A single click on a transition icon plays a small animation of it.
- Click on a name and type to rename an item.

### 3.7 Input Monitor: buttons

| Button | What it does |
|---|---|
| Forward / Pause | Starts or pauses forward play. |
| Reverse / Pause | Starts or pauses reverse play. |
| Next | Steps forward one or more frames, depending on the speed setting. |
| Previous | Steps backward one or more frames, depending on the speed setting. |
| Mark In | Sets the start of a segment. |
| Mark Out | Sets the end of a segment. |
| Segment | Plays the segment between Mark In and Mark Out. |
| Speed (N / M / F) | Three-state button. N = normal, all frames. M = only I- and P-frames (about 3 times faster for most files). F = only I-frames (about 12 to 15 times faster). Input Monitor only. |
| Trim Cut ("Cut (X)") | Removes the frames from Mark In to Mark Out, both included. Input Monitor only. |
| Trim Left | Removes everything before the Mark In frame. Input Monitor only. |
| Trim Right | Removes everything after the Mark Out frame. Input Monitor only. |
| Mute | Mutes or un-mutes the sound. |
| Volume | A stripe to drag for the listening volume. |
| Time code display | Current position in hours, minutes, seconds, frames. |
| Length display | Total length of the clip or of the Timeline in hours, minutes, seconds. |
| Slider | Drag to move through the file. |

The Output Monitor has the same buttons except Speed and the three Trim buttons.

### 3.8 Input Monitor: control menu (right click in the picture)

| Item | Shortcut | What it does |
|---|---|---|
| Open... | Ctrl+O | Opens a file and plays it. |
| Close | Ctrl+X | Closes the file. |
| Recently Loaded Files | | List of the last opened files. The maximum number is an option. |
| Trim... | Ctrl+S | Saves the marked segment as a new file. If parts were cut out, all remaining parts are saved into one file. |
| Trim Manager/Add... | Ctrl+T | Opens the Trim Manager, or, if it is open, adds the segment to its batch list. |
| Add to Clips | Ctrl+E | Puts the segment on the Clips page of the Project Manager. |
| Add to Timeline | G | Appends the segment as the last clip of the video track (or of the first audio track for a sound file). |
| Forward/Pause | D / Space | Forward play or pause. |
| Reverse/Pause | A / Space | Reverse play or pause. |
| Home | Home | Jumps to the start. |
| Jump to Mark In | [ | Jumps to the Mark In frame. |
| Jump to Mark Out | ] | Jumps to the Mark Out frame. |
| Clear Mark | C | Removes the marks. |
| Subtitle | | Sub-menu, see below. |
| Zoom | | Sub-menu, see below. |
| Display Mode | | Sub-menu, see below. |
| Play Mode | | Sub-menu, see below. |
| Audio | | Sub-menu, see below. |
| Speed | | Sub-menu, see below. |
| Find Next Blank Fade | Ctrl+F | Searches forward for a short run of blank pictures with very low or no sound (the kind of gap that separates programmes from adverts). A tip says the gap must be at least 3 to 5 frames. Esc stops the search. |
| Bookmark Add | F2 | Adds the current frame to the bookmark list. |
| Bookmark Browser... | F3 | Opens or closes the Bookmark window. |
| Save Image As... | F4 | Saves the current picture to a file you name. |
| Snapshot | F5 | Saves the current picture with an automatic file name. |
| Undo | Ctrl+Z | Takes back the last Trim Cut, Trim Left, Trim Right or "Cut Unchecked Bookmark Segments". |
| Redo | Ctrl+Y | Takes back the last Undo. Works for all consecutive Undos. |
| Properties | Ctrl+P | Shows file details and encoding values. Also shows the cut list as a picture. Also the place to choose which video and audio stream to use when the file has several. |

Sub-menu Subtitle:

| Item | What it does |
|---|---|
| Display (Alt+T) | Turns the subtitle display on or off. |
| Track 1, Track 2, Track 3, ... | Chooses a subtitle track. The language name is shown when known, for example "Track 1 (English)". |
| Swap the two subtitles vertically (Alt+W) | When two subtitles are shown, exchanges their places. |
| [A] and [B] | Marks shown next to the two chosen tracks. |

Sub-menu Zoom:

| Item | Shortcut | What it does |
|---|---|---|
| Full Screen | Alt+Enter | Fills the screen. |
| Layout Size | Alt+4 | Back to the window size of the layout. |
| 50% | Alt+1 | Half size. |
| 100% | Alt+2 | Full size. |
| 200% | Alt+3 | Double size. |
| 25% | Alt+5 | Quarter size. |

Sub-menu Display Mode:

| Item | Shortcut | What it does |
|---|---|---|
| PAR | | Shows the picture with the pixel shape stored in the file. |
| 16:9 | | Forces a 16:9 display. |
| 4:3 | | Forces a 4:3 display. |
| Fit to window | | Fills the window. |
| Original Image Size | Alt+O | No resizing for aspect ratio. |
| Use YUV Overlay | | Takes the hardware overlay display away from the other monitor. Disabled when not available. |
| Deinterlace Image | Alt+I | Removes the comb effect of interlaced video by repeating one of the two fields. |
| Field Display Mode (Top Field First) (ini) | Alt+F | Not explained in the help. |
| Field Display Mode (Bottom Field First) (ini) | Shift+Alt+F | Not explained in the help. |

Sub-menu Play Mode:

| Item | Shortcut | What it does |
|---|---|---|
| Looping | Alt+L | Starts again at the end. |
| Segment | Alt+S | Plays only between Mark In and Mark Out. |
| Single click Style | | One click in the picture starts or stops play. |

Sub-menu Audio:

| Item | Shortcut | What it does |
|---|---|---|
| Mute | Ctrl+M | Silence. |
| Default | Ctrl+I | Both channels as they are. |
| Mute Left | Ctrl+L | Silences the left channel. |
| Mute Right | Ctrl+R | Silences the right channel. |
| Duplicate Left | Ctrl+Y (as listed in the help) | Left channel is played on both sides. |
| Duplicate Right | Ctrl+U | Right channel is played on both sides. |
| Combine Left | Ctrl+J | Both channels are mixed into the left; right is silent. |
| Combine Right | Ctrl+K | Both channels are mixed into the right; left is silent. |
| Swap channels | | Left and right are exchanged. |
| Shift... | Ctrl+H | Opens the Audio Shift window. |

Sub-menu Speed: exact play speeds from 1/5 to 16 times. See the shortcut table in section 17.1. There is no sound in reverse play, nor in forward play slower than 1/2 or faster than 2.

### 3.9 Output Monitor: control menu

The help says only that it has "the same but fewer entries" than the Input Monitor menu. The exact list is not stated in the help.

### 3.10 Bookmark window

Buttons:

| Button | What it does |
|---|---|
| Open / Load | Loads a saved bookmark list file. |
| Save | Saves the bookmark list as a text file. |
| Icon View | Bookmarks as large pictures. |
| List View | Bookmarks as a list of start time codes. |
| Details | Bookmarks with start, end and length. |
| Add | Adds the current frame as a bookmark. |
| Step (with unit) | The distance between automatic bookmarks, in frames, seconds or minutes. |
| Split | Creates bookmarks from start to end, one every Step. |
| BlankFades | Searches the whole file for blank fades and makes a bookmark at each. |
| Scene | Makes bookmarks at scene changes. |
| Key Frame (ini) | Not explained in the help. |
| Drag box ("Drag all checked items") | Handle to drag all checked bookmarks to the Timeline video track or to the Clips page. |

Context menu (right click in the list):

| Item | Shortcut (ini) | What it does |
|---|---|---|
| Delete | Del | Removes the highlighted bookmark. |
| Delete All | Ctrl+X | Removes all bookmarks. |
| Select All | Ctrl+A | Selects the whole list. |
| Enable All | Ctrl+E | Reloads the file in the Input Monitor, so bookmarks disabled by earlier cuts are usable again. |
| Check All Items, Uncheck All Items (ini) | | Set or clear all check marks. |
| Check/Clear Selected (ini) | Ctrl+C | Toggles the check mark of the selected items. |
| Uncheck Short Bookmarks (< 120 sec.) | | Clears the check mark of every segment shorter than the minimum length set in Settings. |
| Merge Unchecked Bookmarks | Ctrl+R | Joins neighbouring unchecked bookmarks into one. |
| Merge Checked Bookmarks | Ctrl+Q | Joins neighbouring checked bookmarks into one. |
| Cut Unchecked Bookmark Segments | Ctrl+D | Cuts all unchecked segments out of the file in the Input Monitor, so only checked ones play. |
| Save Checked Bookmark Segments... | Ctrl+W | Saves all checked segments into one MPEG file. The help says this equals "Add Checked Bookmark Segments to Timeline" followed by an export with automatic settings. |
| Add Checked Bookmark Segments to Timeline | T | Puts all checked segments on the video track. |
| Stop Player / Start Player | S | Stops or starts the Input Monitor without leaving the bookmark window. |
| Jump and Play Forward | D | With one bookmark selected: jumps there and plays forward. Otherwise: toggles forward play. |
| Jump and Play Reverse | A | Same, in reverse. |
| Set Mark In | I | Mark In of the Input Monitor. |
| Set Mark Out | O | Mark Out of the Input Monitor. |
| Add Marked Segment to Timeline | G | Adds the marked segment to the Timeline. |
| Cut Mark Segment (ini) | X | Not explained in the help. |
| Cut One Bookmark (ini) | Z | Not explained in the help. |
| Load bookmark list... / Save bookmark list... (ini) | Ctrl+O / Ctrl+S | Same as the Load and Save buttons. |
| Settings... | | Opens "Bookmark Manager Settings". |

### 3.11 Trim Manager

The help describes it only briefly. From the help and the interface text:

| Item | What it does |
|---|---|
| Trim Add (Ctrl+T) | Adds the present marked segment to the batch list. |
| Start All | Saves all listed segments. |
| Delete, Delete All | Removes items. |
| Move up, Move Down | Reorders items. |
| Save List, Load List | Saves or loads the list as a "Trim List File (*.tls)". |
| Change output file, Change output directory | Changes the target name or folder of items. |
| Close on completion, Always on top | Window behaviour. |

Dropping the Input Monitor picture on the list makes one item per remaining segment of the cut list. Dropping clips from the Clips page makes one file per clip.

### 3.12 Timeline: file buttons, time code box, toolbox

File buttons (upper left corner):

| Button | Shortcut | What it does |
|---|---|---|
| New Project | Ctrl+N | Starts a new project and clears all tracks. |
| Open File | Ctrl+O | Opens a project file (*.wbp). |
| Save | Ctrl+S | Saves the changes to the project file. |
| Save as | Ctrl+Shift+S | Saves the project under a new name. |

Time code box:

| Control | What it does |
|---|---|
| Step | Five vertical lines. Clicking one selects one of five step sizes for moving the edit line with the arrow keys. The five sizes are set in the Options. |
| Select Right | Switch. When on, clicking a clip also selects all later clips on the same track. |
| Snap | Switch. When on, clip edges and the edit line catch each other like magnets. |
| Frozen | Switch. When on, clips can be dragged out of the Timeline to other windows, but cannot be moved inside the Timeline. |
| Time Code | Position of the edit line in hours, minutes, seconds, frames. |
| A toggle | Opens or closes the time code and toolbox display. |

Toolbox (22 buttons: 10 pairs and 2 single buttons):

| Buttons | Shortcut | What they do |
|---|---|---|
| Zoom in / Zoom out | + / - | Finer or coarser ruler scale. |
| Mark in / Mark out | I / O | Set the start and end of the work area. |
| Undo / Redo | Ctrl+Z / see section 17.2 | Take back or repeat the last editing step. |
| Justify to left / Justify to right | | Line up the left or right edges of selected clips on different tracks. The clip selected last is the reference. |
| Lock / Disable | Alt+L / Alt+D | Lock selected clips against change; switch selected clips off or on for preview. |
| Split / Delete | Ctrl+Q / Del | Cut the selected clip in two at the edit line; remove the selected clips. |
| Marker / Clear | M / Alt+M | Set or remove a marker at the edit line; remove all markers. |
| Group / Ungroup | | Join neighbouring clips into a group; undo the group. |
| Previous marker / Next marker | Ctrl+Shift+Tab / Ctrl+Tab | Jump to the nearest marker before or after the edit line. |
| Previous clip / Next clip | Shift+Tab / Tab | Jump to the nearest clip edge. Mark in and Mark out can also be jump points. |
| DVD export ("DVD Maker") | Shift+D | Sends the timeline project to the DVD Maker. |
| Export | E | Starts the export of the project to a new MPEG file. |

### 3.13 Timeline: ruler menu (right click on the ruler)

| Item | Shortcut | What it does |
|---|---|---|
| Frame Rate | | Chooses the frame rate of the Timeline and of the time code display. The list of rates is not stated in the help. |
| Drop Frame Time Code (ini) | | Not explained in the help. See section 19 on time code. |
| Preview Video Size | | Chooses the picture size used for the Output Monitor. Has "Custom Size" (ini). The list of sizes is not stated in the help. |
| Fast Preview (ini) | | Not explained in the help. |
| Best Fit | Numpad * | Chooses the scale that shows all clips in the window. |
| Best Fit Workarea | W (ini) | Chooses the scale that shows the whole work area. |
| Zoom In | Numpad + | Finer scale. |
| Zoom Out | Numpad - | Coarser scale. |
| Max Zoom In | Ctrl + Numpad + | Finest scale. |
| Max Zoom Out | Ctrl + Numpad - | Coarsest scale. |
| 1 Frame, 1 Second, 2 Second, 5 Second, 10 Second, 15 Second, 30 Second, 1 Minute, 2 Minute, 5 Minute, 10 Minute, 15 Minute, 30 Minute | | Fixed scales: the time for one major tick of the ruler. |
| "00:03:30 per major tick" (example) | | Not a command. Shows the present scale when it is not one of the fixed ones. |
| Previous Scale | BackSpace | Goes back to the scale used before. |

### 3.14 Timeline: track menu (right click on a track or on the track button at its left)

| Item | What it does |
|---|---|
| Clear Gap | Removes the empty space between the two clips near the mouse position. |
| Clear All Gaps | Removes all empty spaces between clips on this track. |
| Fill Gap (Ctrl+G) (ini) | Not explained in the help. |
| Select All | Selects all clips on the track. |
| Paste | Inserts the copied clips near the mouse position. |
| Import... | Adds files to the track through a file dialog (mentioned in a tip). |
| Delete All Clips | Empties the track. |
| Delete all transitions | Removes all transitions on the video track. A note in the interface text says transitions over locked or grouped clips are not changed. |
| Disable | Makes the track count as empty without removing its clips. |
| Mute | Silences the whole track. |
| Lock / Unlock | Protects the track against change, or frees it. |
| Output to Left Channel / Output to Right Channel | For an audio track: sends the track only to the left or only to the right channel of the result. |

### 3.15 Timeline: clip menu (right click on a clip)

| Item | Shortcut | What it does |
|---|---|---|
| Split | Ctrl+Q | Cuts the clip in two at the edit line. |
| Trim Left | Shift+L | Cuts at the edit line, removes the left part and closes the gap. |
| Trim Right | Shift+R | Cuts at the edit line, removes the right part and closes the gap. |
| Delete Left | Ctrl+Shift+L | Cuts at the edit line and removes the left part, leaving the gap. |
| Delete Right | Ctrl+Shift+R | Cuts at the edit line and removes the right part, leaving the gap. |
| Cut | Ctrl+X | Removes the clip and keeps it for a later Paste. |
| Copy | Ctrl+C | Keeps a copy for a later Paste. |
| Delete | Del | Removes the clip without keeping it. The gap stays. |
| Shifted Delete | Shift+Del | Removes the clip and closes the gap. |
| Trim Clip Outside Workarea | T (ini) | Cuts off the parts of the selected clip that lie outside the work area. |
| Best Fit Workarea to Selected Clips | F (ini) | Sets the work area from the leftmost to the rightmost edge of the selected clips, then zooms to it. |
| Disable | Alt+D | Makes the clip count as empty without removing it. |
| Lock | Alt+L | Protects the clip against change. |
| Audio | | Sub-menu, see below. |
| Video | | Sub-menu, see below. |
| Speed | | Changes the play speed of the clip, which makes it longer or shorter. Has "Customize..." (ini). The list of speeds is not stated in the help. |
| Fade... | Alt+F | Sets video and audio fade-in and fade-out lengths for the clip. |
| Add Default Fades | Alt+A | Adds the default fades to all selected clips, or removes them if already there. |
| Add Default Fade-In, Add Default Fade-Out (ini) | | Not explained in the help. |
| Location & Duration... | Ctrl+F (as listed in the help) | Dialog to type the position and length of the clip. |
| Begin & End... | Ctrl+B | Dialog to type the start and end of the clip. |
| Transparency... | | For a clip on the title track: how it is mixed over the video. See section 10.6. |
| Edit Title | Ctrl+T (ini) | Opens a title clip in the Title Editor. |
| Add to Clips | Ctrl+E | Copies the clip to the Clips page of the Project Manager. |
| Find the File... (ini) | | For a clip whose file is missing (shown with a red cross). |
| Properties | Ctrl+P (ini) | Shows video and audio details of the clip. Also the place to choose another video or audio stream of a file that has several. For a transition it opens the Transition Panel. |

Sub-menu Video:

| Item | Shortcut | What it does |
|---|---|---|
| Maintain Aspect Ratio | | Scales the picture so its original shape is kept. |
| Reverse | Alt+R | Plays the clip backwards. Its sound is muted. |
| Filter... | Ctrl+F (ini) | Opens the filter dialog to add, change or remove image filters. |
| Deinterlace Image | Alt+I | Removes the comb effect by repeating one field. |
| Extend last frame | | Makes a one-frame MPEG-2 video from the last picture and appends it as a still image clip. Its length is the "Image length" option. |
| Extend first frame | | Same with the first picture, inserted in front of the clip. |
| WBP-Clip: Use workarea | | Only for a project used as a clip: trims it to the work area stored in that project. |
| WBP-Clip: Get markers | | Only for a project used as a clip: copies its markers into the present Timeline. |
| Turn Off video / Turn On Video (ini) | Alt+V | Not explained in the help. |

Sub-menu Audio:

| Item | Shortcut | What it does |
|---|---|---|
| Sound Line Editor... (help: "Edit Sound Line") | Ctrl+D | Shows the volume line on the clip for editing. |
| Close Sound Line Editor | | Ends volume line editing. |
| Delete Point, Delete All Points | | Remove one or all points of the volume line. |
| Volume Control... | Ctrl+W | Opens the volume sliders (Master, Left, Right, Mute). |
| Mute | Ctrl+M | Silences the clip. |
| Default, Mute Left, Mute Right, Duplicate Left, Duplicate Right, Combine Left, Combine Right, Swap Channels | Ctrl+I, Ctrl+L, Ctrl+R, Ctrl+Y, Ctrl+U, Ctrl+J, Ctrl+K, none | Channel controls, same meaning as in the monitor Audio menu. |
| Normalize... | Alt+N | Opens "Audio Sound Normalization". |
| View Audio Peaks / Hide Audio Peaks | Ctrl+P in the help, Ctrl+K in the ini | Draws or hides the loudness curve on the clip. |
| Audio Peaks Display | Alt+P | Chooses what the curve shows: Combined, Both Channels, Left Channel, Right Channel. |

Menu on a transition (right click on the transition part):

| Item | What it does |
|---|---|
| Delete | Removes the transition (also the Delete key). |
| Duration... | Dialog to type the length of the transition. |
| Audio Transition | Sub-menu: Cross Fade, Mix Equally, Mute, Cut at Middle, Use First Clip, Use Second Clip. |
| Properties | Opens the Transition Panel. |

### 3.16 Title Editor

File buttons: New, Open, Save, SaveAs (title files, *.wbt).

Toolbox page "Text":

| Control | What it does |
|---|---|
| Bold, Italic, UnderLine | Text style. |
| Set TextColor | Text colour. |
| Font Size | Size of the text. |
| Font | Typeface. |
| Background Color | Colour behind the title. |
| LineSpace | Distance between lines. |
| Align Left, Center, Align Right | Horizontal placement. |
| Align Top, Verticl Center, Align Bottom | Vertical placement. |

Toolbox page "Graphics":

| Control | What it does |
|---|---|
| Line, Rect, Round, RoundRect, Polygon | Draw a line, rectangle, circle, rounded rectangle, polygon. |
| Text ("T") | Inserts a text object that behaves like a graphic. |
| Fill and Line / FillOnly / LineOnly | Draw with border and fill, fill only, or border only. |
| LineWidth | Border width ("Set width..."). |
| LineColor | Border colour. |
| FillColor | Fill colour. |
| Gradient | Check box plus a small box to pick start and end colours and the direction of the shading. |

Toolbox page "Shadow":

| Control | What it does |
|---|---|
| Shadow type | No Shadow; Solid; Single; Soft = 1 to Soft = 6. |
| Shadow color | Colour of the shadow. |
| Gradient | Shading for the shadow. |
| Shadow X offset, Shadow Y offset | How far the shadow is moved sideways and up or down. |

Other controls:

| Control | What it does |
|---|---|
| Movie Effect | List of 16 movements, see section 10.5. |
| Play, Stop | Preview of the movie effect. |
| Speed slider (Slower, Faster) | Speed of the movie effect preview. |
| Drag box | Drag the title to the Timeline title track or to the Project Manager. The title is saved automatically. |
| Docking / Float Page (ini) | Not explained in the help. |

Context menu:

| Item | Shortcut (ini) | What it does |
|---|---|---|
| Bring forward | W | One layer up. |
| Bring to front | A | To the top layer. |
| Send backward | S | One layer down. |
| Send to back | D | To the bottom layer. |
| Screen Size... | | Sets the pixel size of the title: choose from a list or type Width and Height. The list is not stated in the help. |
| Select All | Ctrl+A | Selects all objects. |

### 3.17 Export window

| Place | Controls |
|---|---|
| General page | Input project file; output file name; File Format list; for MPEG-2 Transport a small text button (VBR/CBR) that opens the bit rate window; save range with Start, End and the buttons All and WorkArea; summary of the video and audio settings; estimated output size and free disk space (ini). |
| Video page | Reference, Format, Resolution, Frame Rate, Bit Rate, lock icons, Expert button. |
| Audio page | Reference, Format, Channels, Sample Rate, Bit Rate, lock icons. |
| Monitor page | Start, Pause / Resume, Abort, Preview check box, Template button, Detail button (encode map), progress. |
| Bottom | Batch switch to show or hide the batch list. |

Ctrl+X resets the Export window and unloads the project.

Batch list buttons and its context menu are listed in section 12.9. The DVD Maker menus are listed in section 14.

---

## 4. Files

### 4.1 Files the program opens

Video (the file dialog filter lists these endings):

`avi, mpg, mpeg, mpv, dat, vob, vbs, vro, ts, tp, rec, m2t, m2v, mts, m2ts, wmv, asf, rm, rmvb, mov, mp4, m4v`

The help text also names "mp2" as a video file ending.

Audio:

`wav, mp1, mp2, mp3, m1a, mpa, ac3, wma, ra`

The help names the kinds as MPEG, MP3, AC-3, AVI, Wave audio and RM.

Images:

`bmp, jpg, jpe, jpeg, gif, png, ico, wmf, tga`

Important limits on what can be opened:

- MPEG-1 and MPEG-2 files are read by the program's own decoder. Only these can be saved without re-encoding.
- AVI files need a matching decoder installed in Windows. The FAQ says only "Video for Windows" decoders are recognised. The Readme adds limited support for other formats (it names AVCHD) through "DirectShow" filters, and MPEG-4 (DivX) through user-installed libraries. The interface text names four decoders that can be chosen: "Womble MPEG decoder", "Internal MP4 decoder", "Video For Windows (external)", "DirectShow decoder (external)".
- DV in AVI: only "DV Type-2", and only when a decoder is found.
- Motion JPEG in AVI: needs an installed decoder; the sound of such a file cannot be read.
- MP3 files with variable bit rate are not supported (message in the interface text).
- Copy-protected DVDs cannot be opened.

Project and list files (the program's own formats):

| Ending | What it is |
|---|---|
| .wbp | Editor (timeline) project. A text file. Holds file names, start points and lengths of all clips, plus transitions, speed, volume, channel settings and more. It does not hold the media itself. |
| .wbt | Title made in the Title Editor (text or graphics). |
| .wbd | DVD project. A text file. Holds titles, chapters and the whole menu design. |
| .wpk | Project package: one file that contains a project and all its media. |
| .mbs | Segment file. A small text file that names one or more MPEG files and, optionally, a start and end byte position. The program loads it as if it were one continuous MPEG file. |
| .wpl | List of editor projects (Project page). |
| .wbl | List of video, audio or title clips (Files and Clips pages). |
| .wml | List of the user's effects (MyList). |
| .mls | Bookmark list ("Marker List File") of the Input Monitor. |
| .tls | Trim list of the Trim Manager (ini). |
| .wlt | List of DVD projects. |
| .mlt | List of the user's DVD menu templates. |
| .wcl | "Editor chapter lists" (ini). Not explained in the help. |
| .wgl | GOP Fixer batch list (ini). |
| .m4l | MP4 batch list (ini). |
| export batch list | A text file; its ending is not stated in the help. |

Bookmark and chapter files from other products:

| File | Use |
|---|---|
| BeyondTV "BTV Chapter Cut List File (*.chapters.xml)" | Loaded in the Bookmark window. Each entry is an advert segment given by two byte positions. The bookmarks for these segments come in unchecked, so dragging the list to the Timeline gives only the programme parts. |
| ReplayTV "ReplayTV Index File (*.evt)" | Loaded in the Bookmark window as a list of time codes. |
| "ReplayTV Index Text Dump File (*.txt)" | Text form of the same. |
| Chapter lists for the DVD Maker: *.ifo, *.chf, *.chp, *.txt | Loaded with "Load chapters list...". The text form has one chapter per line, as a time code (00:01:02:03) or a frame number, in rising order, at most 99. |

For the BeyondTV and ReplayTV files the matching MPEG file must be open and found at the same place as the index file, otherwise loading may fail. The interface text shows a warning when the index does not match the open file, with the choice to load it anyway.

Other inputs:

- A DVD folder (VIDEO_TS) through the DVD Reader tool.
- For DVD button frames: only 32-bit PNG and TGA pictures. The transparent inside of the frame is marked by the fixed colour R=1, G=3, B=5.
- Background music for DVD menus: wav, mp1, mp2, mp3, mpa, wma, ac3, ra.

### 4.2 Files the program writes

| Output | Details |
|---|---|
| MPEG-1 Audio | Sound only. The real file type follows the audio format chosen on the Audio page. File filters offer *.mpa (MPEG audio), *.mp3, *.ac3, *.wav (PCM). |
| MPEG-1 Video | Picture only, MPEG-1 (*.mpv). |
| MPEG-2 Video | Picture only, MPEG-2 (*.mpv). |
| MPEG-1 System | Picture and sound packed together, MPEG-1 (*.mpg). |
| VCD (MPEG-1 System) | The restricted MPEG-1 form used for Video CD. |
| MPEG-2 Program | Picture and sound packed together, MPEG-2 (*.mpg). The form used on DVDs. |
| SVCD (MPEG-2 Program) | The restricted MPEG-2 form used for Super Video CD. |
| MPEG-2 Transport | The broadcast form of MPEG-2. Variable or constant bit rate. |
| MPEG-4 | *.mp4 in three flavours (plain, for Sony PSP, for Apple iPod) and QuickTime *.mov. For PSP a thumbnail file (*.THM) is written too. |
| AVI | *.avi through the AVI Exporter, using encoders installed in Windows. |
| DVD folder | A "VIDEO_TS" folder with the DVD video (.VOB) files and the DVD information files, plus an empty "AUDIO_TS" folder. |
| ISO image | *.iso, made from a DVD folder by the DVD Burning Tool. |
| DVD disc | Burned by the DVD Burning Tool. |
| Trimmed MPEG file | From the Input Monitor: the marked segment or the remaining segments, with content and compression unchanged. |
| Elementary streams | From the DeMultiplexer: separate video-only and audio-only files. |
| Snapshot | A 24-bit bitmap file of the current frame. The snapshot settings in the interface text include "Image Format"; other choices are not stated in the help. |
| Project, title, package, list files | .wbp, .wbt, .wbd, .wpk, .mbs and the list files of 4.1. |
| Chapter list | *.txt from the DVD Maker. |
| Extracted VOB | The DVD Reader has "Extract VOB file..." (ini). Not explained in the help. |

What it does not write: there is no stand-alone "VOB" choice in the MPEG export. The FAQ explains that an edited VOB loses its DVD navigation data, so the program saves such video as a normal MPEG-2 Program file. VOB files are written only as part of a DVD folder by the DVD Maker.

---

## 5. Monitors

### 5.1 Playback

- Forward and reverse play, pause, and stepping, from buttons, keys and the mouse wheel.
- The slider can be dragged as fast as the mouse moves ("scrubbing").
- Three quick speeds on the Speed button (Input Monitor): N (all frames), M (I- and P-frames only), F (I-frames only). Sound is off in M and F. Files that contain only I-frames gain little from M and F.
- Exact speeds from the Speed sub-menu: 1/5, 1/2, 1, 2, 4, 8, 16 times, forward (Ctrl+number) and reverse (Shift+number).
- Jumps: to start, to end, to Mark In, to Mark Out, and by a set amount (5% with Up/Down, 10% with Page Up/Page Down in the default key map; the amounts can be changed on the KeyMap options page).
- Looping, play of the marked segment only, and "single click style" (click in the picture to start or stop).
- Display: zoom 25%, 50%, 100%, 200%, layout size, full screen; aspect modes PAR, 16:9, 4:3, fit to window, original size; deinterlace.
- In full screen the control bar can hide itself after a few seconds without mouse movement (option).
- Listening volume and mute; channel controls (mute, duplicate, combine, swap).
- The Input Monitor can also play a project file (.wbp) as if it were one clip, a title clip, and an .mbs file.

Ways to load something into the Input Monitor:

1. "Open..." in its menu.
2. Drop a file from the system file browser.
3. Drag a clip from the Project Manager.
4. Double click a clip in the Project Manager.
5. Double click a clip on the Timeline. With Ctrl held, the whole file is loaded and the clip becomes the marked segment.

### 5.2 Mark In, Mark Out and trimming

Two different things are both called "trim" in the program:

A. Choosing a segment to use in a project. Set Mark In and Mark Out, then drag the picture to the Timeline, or use "Add to Timeline" or "Add to Clips". No file is written.

B. Saving a shortened file ("Trim..."). The segment is written to disk as a new MPEG file. Content and compression values are not changed.

Details of B:

- "Trim..." (Ctrl+S) saves at once. "Trim Manager/Add..." (Ctrl+T) puts the job on a batch list to be saved later.
- Trim saving works only for MPEG files that the program can decode itself. The help says a good sign is whether the file could be exported with full stream copy.
- Option "GOP Trim": the cut is made on GOP boundaries (at I-frames) instead of on the exact frame. This is faster and more robust, but not frame accurate. The saved file always contains both the Mark In and the Mark Out frame. The option applies to all jobs in the trim batch list.
- The names of trim files are made automatically by a rule chosen in the Options.

Cutting inside the Input Monitor (added in October 2006 according to the help):

- Trim Cut (X) removes Mark In to Mark Out, both frames included.
- Trim Left (N) removes everything before Mark In.
- Trim Right (M) removes everything after Mark Out.
- Del cuts the single current frame.
- After any cut the monitor holds a "cut list": the list of remaining segments. The file on disk is not changed. The cut list is shown as a picture in Properties.
- Undo and Redo work on these cuts.
- "Trim..." on a cut list saves all remaining segments into one file. To save each remaining segment as its own file, drag the picture into the Trim list; one job per segment is created.
- "Add to Timeline" (G) puts the remaining segments on the Timeline.

Quick way to remove adverts, as the help describes it: open the recording, go full screen, press S twice for I-frame speed, play with Space (or A and D), stop and fine-position with the mouse wheel, mark the advert block, press X, repeat, then press G to send the rest to the Timeline or use Trim to save it. The help says a two hour film takes about 5 to 10 minutes.

### 5.3 Frame stepping

| Step | Keys |
|---|---|
| One frame | Left / Right arrow, or mouse wheel |
| To the previous / next P-frame | Shift + Left / Right (or Shift + wheel) |
| To the previous / next I-frame | Ctrl + Left / Right (or Ctrl + wheel) |

The Next and Previous buttons step "one or more frames depending on the speed" setting.

### 5.4 Snapshot

- "Save Image As..." (F4) asks for a name and place.
- "Snapshot" (F5) saves at once with an automatic name.
- The picture is a 24-bit bitmap of the frame shown.
- Automatic names use either a running number or the time code of the frame, after a name base that is "Snapshot" unless changed. The save folder can be chosen (ini: "Select snapshot image save folder").
- Works in both monitors.

### 5.5 Scan for segments (multi-segment files)

Some MPEG files are really several recordings in one file. The help calls them MBS files ("Multiple Bit Stream"). A file counts as MBS when, somewhere inside, one of these changes:

1. the time base (for example the time code starts again);
2. the video settings (picture size, frame rate, bit rate);
3. the audio settings (sample rate, bit rate, number of channels).

Typical sources named: camcorders with a built-in MPEG recorder, .vro files and .rec files from DVD recorders, and some .vob files. The program cannot handle such a file correctly as one piece. A sign is that the file is reported much shorter than its size suggests.

What the scan does: it reads through the file, finds every restart and every change, and writes one small .mbs file per segment. Each .mbs file names the original file and the start and end byte position of the segment. No video data is copied. Each .mbs file can then be opened like a normal MPEG file.

When a file is opened in the Input Monitor and the program suspects it is an MBS file, the scanner opens and starts by itself (option "Start MBS file scanning automatically").

The reverse use: an .mbs file can list several files that are really one stream cut in pieces (for example VTS_01_1.vob to VTS_01_4.vob of one DVD title). The program then plays and edits them as one continuous file. The help shows the format:

```
[MBSFile]
NumFile= 4
File= D:\VIDEO_TS\VTS_01_1.vob
File= D:\VIDEO_TS\VTS_01_2.vob
File= D:\VIDEO_TS\VTS_01_3.vob
File= D:\VIDEO_TS\VTS_01_4.vob
```

and, for one segment of one file:

```
[MBSFile]
NumFile= 1
File= D:\DVD recorder\PBC_ch9.vro
Segment= 0 93235200
```

### 5.6 Audio Shift

Purpose: fix sound that comes too early or too late against the picture.

- Opened from the Audio sub-menu of the Input Monitor ("Shift...", Ctrl+H).
- A slider moves the sound earlier or later. A bar graphic shows the direction.
- Finer control: mouse wheel changes the value by 10, Left/Right arrow by 100, Up/Down arrow by 200. The unit shown in the interface text is "millisecond".
- Delete clears the shift. Home and End jump to the two ends of the range.
- The size of the range is not stated in the help.

### 5.7 Two subtitles at once

- The Input Monitor can show DVD subtitle text, and two subtitle tracks at the same time. The help suggests it for language learning.
- Steps: open the film (for a whole DVD folder use the DVD Reader), turn the display on with Alt+T, choose the first track from the Subtitle sub-menu, then hold Ctrl and choose the second track.
- The player places the second text above or below the first, depending on free space, so they do not overlap.
- Alt+W swaps their places. The order of choosing also decides which one is on top.
- The film is not scanned for subtitles when opened, so the track list can be empty until the first subtitle has been reached.
- The choice is remembered for the next time the same film is opened.

### 5.8 Properties

- Shows file name, type, size; video format, picture size, length, frame rate, bit rate (variable or constant); audio layer, bit rate, sample rate, channels; video ID and audio ID.
- Shows the cut list as a map.
- For a file with several video or audio streams (for example a DVD title with several languages, or a broadcast recording with several channels), the stream to use is switched here by its stream ID.
- The interface text also shows a decoder choice with "Test" and "Test All" buttons and the box "Start 'Test All' automatically after a new input file selection". Not explained in the help.

---

## 6. Bookmarks

A bookmark is a marked frame of the file in the Input Monitor. It is an index point, and at the same time it stands for a clip: from this bookmark to the next one, or to the end of the file.

Adding by hand: "Bookmark Add" (F2) in the monitor menu, or the Add button in the Bookmark window (F3).

Adding automatically:

| Function | What it does |
|---|---|
| Split | Bookmarks at equal distance (the Step value, in frames, seconds or minutes) from start to end. |
| BlankFades | Bookmarks at every blank fade: a short run of blank pictures with very low or no sound. This usually separates programme parts from adverts. The search can take several minutes for a one hour recording. |
| Scene | Bookmarks at scene changes, found with the scene change detection used in MPEG compression. |

Check marks: each bookmark has a check mark. Checked means "keep". The menu commands work on checked or unchecked bookmarks (see 3.10).

The advert-removal method with bookmarks, as the help describes it:

1. Open the recording. Press F3.
2. Press "BlankFades".
3. Switch to the Details view.
4. Use "Uncheck Short Bookmarks (< 120 sec.)". Adverts are short, so they lose their check marks.
5. Use "Merge Unchecked Bookmarks".
6. Use "Cut Unchecked Bookmark Segments". The monitor now plays only the programme.
7. Check the result in Properties. Save with "Save Checked Bookmark Segments...", or drag the checked bookmarks to the Timeline.

Settings ("Bookmark Manager Settings", from the interface text; the help only says it gives "more control over the parameters used in bookmark search functions"):

- Bookmark Filter Settings: "Minimum segment length in second" (the 120 in the menu text is this value); "Merge consecutive unchecked items after filtering"; "Automatically apply the filter after the list being changed".
- Blank Fade Search Settings, Video Search Rules: "minimum bookmark distance (second)", "maximum bookmark distance (second)", "minimum consecutive blank images".
- Audio Search Rules: "average sound volume threshold"; "Apply the audio threshold for the fade detection".
- "Bookmark List Format": frame, second, or time code.
- Buttons: Default, Reset, Help, OK.

Other facts:

- Bookmark lists are saved and loaded as .mls files, so one film can have several lists.
- BeyondTV and ReplayTV files can be loaded as bookmark lists (section 4.1).
- When a DVD title is loaded through the DVD Reader, its chapters arrive as bookmarks; the check boxes of the DVD Reader chapter list are used only for this.
- Bookmarks can be dragged to the Timeline, to the Clips page, and to the Export Batch list.

---

## 7. Timeline

### 7.1 Tracks

There are exactly four tracks, from top to bottom:

| Track | Name in the program | What it takes |
|---|---|---|
| 1 | Video Track | Video clips and image clips. Transitions are placed here. |
| 2 | Title Track | Title clips and image clips. They are laid over the video track. Unless the option "No video clips on the title (2nd) track" is on, it also takes video clips. With that option on, a video clip with sound dropped here is treated as an audio clip. |
| 3 | Music Track | Audio clips (first audio track). |
| 4 | Voice Track | Audio clips (second audio track). |

There is only one real video track. The transition "Adopted Video Overlay" exists to imitate a second video track in a limited way (section 8.1).

The sound of a video clip stays with the clip on the video track. The two audio tracks are mixed on top of it.

Limits from the interface text: a track holds at most 512 clips. There is also a maximum number of clips per project; the number is not given in the text files.

Other parts of the Timeline window:

- Ruler: shows the time scale and the markers.
- Edit line: the current position. Drag it to see that moment in the Output Monitor.
- Scroll bar: scrolls through time. It also shows the work area; its blue arrowheads can be dragged to set the work area.
- File buttons, time code box and toolbox (section 3.12).
- A clip whose file is missing is shown with a red cross.

### 7.2 Adding clips

1. Drag one or more clips from the Video, Audio, Image or Title pages of the Project Manager to a track.
2. Drag files from the system file browser to a track.
3. Drag the picture from the Input Monitor to a track. The clip is the present marked segment. It can be changed later on the Timeline.
4. "Add to Timeline" (G) in the Input Monitor: appended at the end of the video track (sound files: at the end of the first audio track).
5. Drag bookmarks from the Bookmark window (by hand or with its Drag box). Each bookmark becomes the segment up to the next bookmark.
6. Drag the Drag box of the Title Editor to the title track.
7. "Import..." in the track menu.
8. Drop a project file (.wbp) on the Timeline: this opens the project. Drop it with Ctrl held: it is added as one clip (see 7.3).

Default lengths: image clips and title clips get a default length from the Options (title: 5 seconds unless changed). With the option box "Fill gap" checked, an image dropped into a gap between two clips takes exactly the length of the gap.

To copy the sound of a video clip onto an audio track: drag the video clip to the audio track with Ctrl held, or copy and paste it there (both ways are described in the FAQ).

### 7.3 A project used as a clip (WBP clip)

- Since the update of October 2007 a saved project can be used as a single video (or audio) clip inside another project.
- On the Timeline: hold Ctrl while dropping the .wbp file or the project icon on a track.
- In the Input Monitor no special key is needed: open or drop a .wbp file and it plays as one clip.
- This can be nested: a project that contains a WBP clip can itself be used as a WBP clip. The help shows a four-pictures-on-one-screen example built with four nested projects and the "Picture in picture" transition. It warns that playback can become very slow.
- Clip menu entries for such a clip: "WBP-Clip: Use workarea" and "WBP-Clip: Get markers".
- A project file that is used as a WBP clip in the open project cannot be chosen as the save name (message in the interface text).

### 7.4 Selecting

| Action | Result |
|---|---|
| Click a clip | Selects it. |
| Ctrl + click | Adds a clip to the selection. |
| Click the first clip, Shift + click the last | Selects all clips of that track between them. |
| "Select Right" switch on, or Space held while clicking | Selects the clicked clip and all later clips on the same track ("Select Next All"). |
| Ctrl+A, or "Select All" in the track menu | Selects all clips of the track. |
| Double click | Plays the clip in the Input Monitor. With Ctrl: loads the whole file with the clip as marked segment. |

### 7.5 Trimming on the Timeline

- Drag the left or right edge of a clip. The mouse pointer becomes a two-way arrow at the edge.
- Zoom in first for fine work.
- Two-clip trim: select two neighbouring clips with Ctrl, put the pointer between them, hold Space and drag. The Input Monitor shows two pictures side by side: the last frame of the left clip and the first frame of the right clip. With the option "Display images in the Input monitor when stretching clips" on, Space is not needed.
- Menu commands at the edit line: Trim Left, Trim Right (remove a part and close the gap), Delete Left, Delete Right (remove a part and leave the gap).
- "Trim Clip Outside Workarea" cuts selected clips back to the work area.
- "Location & Duration..." and "Begin & End..." set position and length by typing. Values can be typed as seconds, frames or time code ("Time Format"). The interface text also shows "Apply duration to all image clips".

### 7.6 Splitting

Select a clip, put the edit line where the cut should be, press the Split button (Ctrl+Q). The clip becomes two clips. Nothing is removed.

### 7.7 Cut, copy, paste, delete

| Command | Shortcut | Result |
|---|---|---|
| Cut | Ctrl+X | Removes the clip and keeps it for Paste. |
| Copy | Ctrl+C | Keeps a copy for Paste. |
| Paste | Ctrl+V | Inserts at the place clicked on a track. |
| Delete | Del | Removes the selected clips. The gap stays. |
| Shifted Delete | Shift+Del | Removes and closes the gap. |
| Clear Gap / Clear All Gaps | | Close one gap or all gaps of a track. |
| Delete All Clips | | Empties the track. |

Cut, copy and paste also work on a group of clips.

### 7.8 Other clip properties

| Property | Meaning |
|---|---|
| Disable | The clip stays in place but is treated as empty (not shown, not heard). Toggle with Alt+D. |
| Lock | The clip cannot be changed. A small icon marks it. Toggle with Alt+L. |
| Reverse | The video plays backwards, without sound. Alt+R. |
| Speed | Faster or slower play; the clip gets shorter or longer. |
| Maintain Aspect Ratio | Keeps the shape of the picture when it is scaled to the project size. |
| Deinterlace Image | Alt+I. |
| Extend first frame / Extend last frame | Adds a still of the first or last picture as an extra image clip. |
| Transparency | For clips on the title track (section 10.6). |

### 7.9 Markers

- A marker is a reference point on the ruler, shown in red.
- Set or remove at the edit line: toolbox button or M.
- Remove all: toolbox button or Alt+M.
- Jump to the previous or next marker: toolbox buttons, Ctrl+Shift+Tab and Ctrl+Tab. The Output Monitor follows.
- N puts a marker at the start of every clip on the video track. This exists only as a key, not as a button.
- Markers become the default DVD chapter points when the project is sent to the DVD Maker.
- "WBP-Clip: Get markers" copies the markers of a nested project.

### 7.10 Snapping

With the Snap switch on:

- a clip edge dragged near the edit line jumps exactly onto it;
- to snap to a marker, first jump the edit line to the marker, then drag the clip near it;
- a clip edge dragged near the edge of a clip on another track jumps into line with it;
- the edit line itself also catches clip edges.

### 7.11 Grouping

- Select clips with Ctrl, press Group. A small icon marks grouped clips. Clicking one clip selects the whole group.
- Only neighbouring clips on the same track can be grouped.
- A transition cannot be added to grouped clips. Filters and fades still can.
- Ungroup undoes it.

### 7.12 Work area

The work area is the stretch between Mark in and Mark out on the Timeline. It is the same thing as the marked segment of the Output Monitor. It is used to export only part of the project and to zoom ("Best Fit Workarea").

Four ways to set it:

1. Drag the blue arrowheads of the scroll bar.
2. Put the edit line in place and press the Mark in or Mark out button.
3. Ctrl + click on the Timeline sets Mark in; Shift + click sets Mark out.
4. Put the edit line in place and press I or O.

Jump to Mark in with [ and to Mark out with ].

### 7.13 Locking

- Track: right click on an empty part of the track, "Lock" / "Unlock". Protects all clips on it.
- Clip: select it, press the Lock button (or Alt+L). Press again to unlock.

### 7.14 Justify

"Justify to left" and "Justify to right" line up the left or right edges of selected clips on different tracks with the edge of the clip that was selected last.

### 7.15 Undo and redo

The toolbox has Undo and Redo for editing steps on the Timeline. How many steps are kept is not stated in the help.

### 7.16 Preview

- The Output Monitor plays the Timeline. Space, D and A work on the Timeline too.
- "Preview forward" with Numpad 1 to 7 and "Preview backward" with Ctrl + Numpad 1 to 7 (the help lists these keys without saying which speed each number means).
- The ruler menu sets the frame rate of the Timeline and the preview picture size.

---

## 8. Transitions and fades

### 8.1 Video transitions

A transition is a short overlap of two neighbouring clips on the video track, shown with an effect. To put a transition inside one continuous clip, split the clip first.

How to use:

| Task | How |
|---|---|
| Add | Drag a transition icon from the Effect page and drop it between two clips on the video track. |
| Add many | Select several transitions on the Effect page (Shift or Ctrl), right click, "Apply to Timeline...". |
| Change length with the mouse | Zoom in (for example "5 Second"), click the transition part, drag its edge. |
| Change length by number | Right click the transition, "Duration...". |
| Remove | Select it and press Delete, or "Delete" in its menu. |
| Remove all | Track menu of the video track, "Delete all transitions". |
| Replace | Drop another transition on it, or open Properties and pick another name in the Transition Panel. |

Every new transition gets the same starting length, set in the Timeline options. The exception is "Adopted Video Overlay", which takes the longest length possible: the length of the shorter of the two clips.

List in the help, family "2D":

Add Dissolve; Adopted Video Overlay; Blend; Blind Based Wipe; Build Based Wipe; Center Rotate Wipe; Center Split; Clock Based Wipe; Cross Based Wipe; Cross Zoom; Double Slide; Edge Feather; Fade; Gauze; Gradient Wipe; Haul Based Wipe; Image Spiral; Line Based Wipe; Lens; Mesh; Mosaic Based Wipe; Multi-Triangle Door; Non Add Dissolve; Obscure; Overlap Alpha Blend; Patch; Picture in picture; Push Based Wipe; Random Dissolve; Region Based Wipe; Rotate Based Wipe; Split; Split Back; Swap; Swing; Stretch in; Triangle Push; Triangle Slide; User-Defined Zoom; Wind; Wipe; X Ray; Zoom; Zoom Box.

List in the help, family "3D":

Bubbles; Center Peel; Cube; Curtain; Disport; Door; Drive Off; Flag; Flip; Fold; Folding Box; Page Turn; Peel Back; Projection; Roll; Rotary Cube; Shatter; Window Grid; Z-Stretch.

Names that appear in the interface text but not in the help list: Slide Based Wipe; Spiral Based Wipe; Triangle Rotate; Single Triangle Door. The interface text writes "3D Distort" where the help writes "Disport". The interface text has 67 transition names in total.

Each transition has a "Style" and some have extra values. The interface text gives the style names. Examples:

- Directions: Left to Right, Right to Left, Top to Bottom, Bottom to Top, and the four diagonals.
- Shapes: Rectangle Open/Close, Round Open/Close, Four parts Open/Close, Diamond Open/Close.
- Clock styles: Anticlockwise, Clockwise, Double, Four Times, Single Open, Double Open; and versions starting from each corner or side.
- Cross styles: Horizontal/Vertical Close Cross and Open Cross.
- Zoom styles: Horizontal, Vertical or Rectangle Zoom Out / Zoom in.
- Fade styles: Normal Switch, Fade out, Fade in, Fade out&in.
- Roll styles: Roll In / Roll Out to Right, Left, Bottom, Top.
- Door styles: Pushing Door, Sliding Door, Double Door, Multi Door, each Open or Close.
- Others: Checker Wipe, Band Wipe, Push1-4, Slide1-4, Split Open/Close, Swing-In/Swing-Out, Fold/Unfold, Gauze 1-3, White/Black, colour choices (Black and White, Blue, Red, Green, Yellow, Cyan).
- Units: Pixel or Percent. Mode: Transition or Overlay.

Extra values named in the interface text: number of strips (cross, blind, build, obscure, X and Y strips), spiral height %, mosaic X and Y, transparent colour (R,G,B), Position (x, y), Size (width, height), roll width %, X % and Y %, Box_X and Box_Y (below 50), "2nd video blend", and Y (Luma) %, U (Cb) %, V (Cr) %. Which value belongs to which transition is not stated in the help.

"Picture in picture" (from the example in the help): Style "Percent" or "Pixel"; "Position(x,y)"; "Size (width, height)". With the transition stretched over the full clip length it shows one video inside another for the whole clip.

### 8.2 Transition Panel

Opened with Property / Properties on a transition (on the Effect page or on the Timeline), or by double click on its icon.

- "Transition Name": pick another transition from the list (tabs 2D, 3D).
- "Style" and the values of that transition.
- "Preview".
- "Audio Transition": the sound mixing rule (8.4).
- Buttons: MyList (save this setup to MyList), Reset (back to original values), Apply, OK, Cancel, Help.

### 8.3 Video fades

- A fade works on one clip only: fade in from black at its start, fade out to black at its end.
- "Fade..." in the clip menu opens "Clip Fades": lengths for Fade In and Fade Out, for video and for audio, typed as seconds, frames or time code. Buttons in the interface text: Get Default, Set Default, Clear, All.
- "Add Default Fades" puts the default fade lengths on all selected clips. Choosing it again on a clip that has the default fades removes them.
- The menu shows a check mark at "Fade..." when the clip has fades, and at "Add Default Fades" when they equal the defaults.
- Each of the four tracks has its own default fade lengths.
- Fades can be used on video, image and title clips, and on audio clips.

### 8.4 Sound during a transition (audio transition)

When two video clips with sound overlap, their sound has to be mixed. Choices:

| Name in the menu | Name on the Effect > Audio page | What happens |
|---|---|---|
| Cross Fade | Cross Fade | First sound goes down while the second comes up. |
| Cut at Middle | Middel Cut | Hard switch from first to second at half the transition. |
| Mix Equally | Equal Mix | Both at half strength for the whole transition. |
| Use First Clip | Use 1st Clip | Only the first clip is heard. |
| Use Second Clip | Use 2nd Clip | Only the second clip is heard. |
| Custom (% of the 2nd clip)... | Custom Mix... | You choose the share of the second clip in percent. |
| Mute | Mute | Silence during the transition. |

Set it from the transition's menu, from the Transition Panel, or, for clips on the audio tracks, by dragging an operator from the Effect > Audio page onto them.

### 8.5 Effect clipboard: MyList

- A page of the Project Manager that keeps transitions and filters with your own values, so they can be reused.
- Add: set up the effect (double click its icon), then right click it and choose "Add To MyList", or press the MyList button in the setup window.
- The entry can be renamed.
- The list can be saved to and loaded from a file (.wml), for example one list per project.

---

## 9. Image filters

An image filter changes the picture of one clip, the same way on every frame. Several filters can be put on the same clip. The filter dialog has a "Filter Order" (ini), with Move Up and Move Down.

How to use:

- Drag a filter from Effect > Filter onto a clip on the video track. A small label near the lower right corner of the clip shows that it has a filter.
- Or: clip menu, Video, "Filter...". The dialog shows the available filters on the left and the clip's filters on the right. Buttons (ini): Add, Remove, Remove All, Move Up, Move Down. This is also where a filter is removed or replaced.
- Double click a filter icon on the Effect page to change its default values.

### 9.1 List of filters

| Filter | What it does | Settings named in the interface text |
|---|---|---|
| Aspect Ratio Converter | Converts the picture between 4:3 and 16:9. | "16:9 -> 4:3 Horizontally", "16:9 -> 4:3 Vertically", "4:3 -> 16:9 Horizontally", "4:3 -> 16:9 Vertically" |
| Blur | Softens the picture. | Style: "Blur" or "Gaussian Blur"; "Blur Range"; "Blur Size" (Width, Height) |
| Brightness/Contrast | Simple change of light and contrast. | Brightness, Contrast |
| Clipper | Cuts rows of pixels off the edges and fills them with a colour. The picture is not resized. | Top, Bottom, Left, Right; Units Pixels or Percent; Fill Color |
| Color Balance | Changes the overall mix of colours. | Red, Green, Blue |
| Color Pass | Makes the picture grey except for one chosen colour. | Color, Similarity / Threshold |
| Color Replace | Selects a colour and replaces it by another. | Target Color, Replace Color, Similarity, Threshold, Feather |
| Cropper | Cuts rows of pixels off the edges and enlarges the rest back to the original size. | Left, Top, Right, Bottom; Pixels or Percent |
| Diffuse | Shuffles pixels to soften focus. | Amount |
| Dynamic Brightness | Changes brightness along a curve made of straight pieces. | A curve; "Double click to add a point. Move one point to change the brightness." |
| Edge Feather | Soft black border on all four sides. | Feather |
| Emboss | Sharpens edges and removes colour, lit from an angle. | Style: Relief, Sunken, Protruding; Angle |
| Fade | Brightness change at the start and end of the clip, in chosen styles. | Fade in, Fade out, Length, Style |
| Flip | Mirrors the picture. | Horizontal, Vertical |
| Hue / Saturation | Changes hue and saturation. | Hue, Saturation |
| Invert | Inverts the colours. | none named |
| Mosaic | Fills a region with large one-colour blocks. | Position, "Mosaic Map Size", "Mosaic Block Size", Width, Height, Units Pixel or Percent |
| Noise Reduction | Makes the picture less grainy. | Style: "Harmonic mean", "Median Filter"; Threshold |
| Old Film | "Old cinema" look. | Brown, Black and White, Multicolor |
| Pan | Moves and zooms a window over the picture; made for turning a still into moving video. | See 9.3 |
| Rotation | Turns the picture by an angle. | Angle |
| Sharpen | Raises contrast at colour edges. | Style: "Sharpen" or "Gaussian Sharpen"; "Sharpen Range"; Threshold |
| Solarize | Mixes the negative and the positive picture. | Threshold |
| Translation | Moves the picture on the screen. | Position; Horizontal, Vertical; Pixels or Percent |
| Zoom | Scales the picture up or down. | Zoom in, Zoom out; "Maintain aspect ratio" |

The match between settings and filters comes from the interface text, where the strings are not grouped per filter. It should be checked before it is relied on. Ranges of the values are not stated in the help.

### 9.2 Cropper

- Main use: remove unwanted edges, such as black bars.
- You give four values, one per side (the help says pixels; the interface text also offers percent, and has the note "The Cropper is pixel based").
- After the edges are removed, the rest is enlarged to the original picture size.
- For a crop that changes over time, the help points to the Pan filter.

### 9.3 Pan

- You define two rectangles inside the original picture: "Start" and "End". Each is given as "Pixels: (left, top, width, height)".
- Each rectangle has an "Offset Time".
- A "Transparency" (alpha) value gives a simple control of light intensity.
- The clip is divided into three parts:
  1. Start part: from the first frame to the Start offset time. Every frame is cropped to the Start rectangle. With offset 00:00:00:00 this part is one frame.
  2. Transition part: from there to the End offset time. The crop rectangle moves step by step from Start to End. With an End offset of 00:00:00:00 this part runs to the end of the clip.
  3. End part: the rest. Every frame is cropped to the End rectangle. With an End offset of 00:00:00:00 this part is only the last frame.

---

## 10. Title editor

### 10.1 What it is

A small editor for text and simple graphics. The result is a title clip, saved as a .wbt file. Titles go on the title track, over the video, or stand alone.

### 10.2 Text

- Double click in the edit area to type text in "Text Mode".
- Controls: bold, italic, underline, text colour, font size, font, background colour, line spacing, horizontal alignment (left, centre, right), vertical alignment (top, centre, bottom).
- Advice in the help: on a television about 10 to 14% of the outer picture is not visible, so leave a margin.

### 10.3 Graphics

- Shapes: line, rectangle, circle, rounded rectangle, polygon.
- Text as a graphic object: press the "T" button, click once in the edit area, type. Only this kind of text can be layered with shapes and can have a shadow. Text typed in Text Mode does not mix well with graphics.
- Drawing mode: border and fill, fill only, border only.
- Border width, border colour, fill colour.
- Gradient: two colours and a direction.

### 10.4 Shadow and layers

- Shadow type (No Shadow; Solid; Single; Soft = 1 to 6), shadow colour, gradient, horizontal and vertical distance.
- Shadows work on graphics only.
- Layer order: Bring forward, Bring to front, Send backward, Send to back.
- Objects can be resized and moved with the mouse.

### 10.5 Screen size and movie effects

- "Screen Size...": the pixel size of the title. Choose it to match the picture size of the video you will export, for best quality.
- The context menu may not open while a text or graphic is being edited; click outside the object first.

Movie effects (how the title moves while it is shown):

1. Static
2. Fade out
3. Fade in
4. Fade cross (help: "Fade across")
5. Pass from bottom to top
6. Pass from top to bottom
7. Pass from right to left
8. Pass from left to right
9. Move in from top
10. Move in from bottom
11. Move out to top
12. Move out to bottom
13. Move in from left
14. Move in from right
15. Move out to left
16. Move out to right

A play button previews the effect; a slider sets the speed.

### 10.6 Putting a title over video

- Save the title, then drag it from the Drag box to the title track. It can also be listed on the Title page of the Project Manager.
- Default length 5 seconds (changeable in the Options).
- "Transparency..." in the clip menu ("Set Transparency" window) controls the mix:
  - A value from 0 to 100. The help gives the rule: result = (1 - alpha) x movie + alpha x text, with alpha = (100 - transparency) / 100. It is applied only to the text pixels.
  - "Use Transparent Color": one colour of the title is treated as see-through. The default is "Automatic select mass color in the image", meaning the colour that covers the most pixels, normally the background.
  - "User special color": you pick the see-through colour yourself (from a palette or "Other Color..."). The help shows this used to cut a rectangle out of the video and fill the rest with a colour.
  - "Alpha Blend" (ini) is the name of the first mode.
- Movie effects of the title and clip fades on the Timeline can be combined.
- Images (for example a logo) can be placed on the title track in the same way.

---

## 11. Audio

### 11.1 Basics

- All sound editing is done on the Timeline.
- Sound sources: the sound inside video clips, plus two extra audio tracks (Music Track and Voice Track).
- Audio clips are moved, trimmed, split and faded like video clips.
- Reverse play and speeds outside 1/2 to 2 have no sound in the monitors.

### 11.2 Sound line

The sound line is a volume curve drawn on a clip.

1. Clip menu, Audio, "Edit Sound Line" ("Sound Line Editor...", Ctrl+D).
2. Double click on the line to make a point (shown as a small black dot).
3. Drag a point up for louder, down for quieter. The line bends through the points.
4. "Delete Point" removes one point; "Delete All Points" returns to a flat line.
5. "Close Sound Line Editor" ends the editing.

The help advises editing the sound line before adding transitions between the clips.

### 11.3 Volume control

- Clip menu, Audio, "Volume Control..." (Ctrl+W).
- Sliders named Master, Left and Right in the interface text; Mute buttons for one channel or for everything.
- The help says this control sets the volume "for the whole audio track", as opposed to the sound line which sets it at chosen moments.
- The range of the sliders is not stated in the help.

### 11.4 Audio fades

"Fade..." in the clip menu. Type the fade-in and fade-out lengths as seconds, frames or time code. Default fades work as for video (section 8.3).

### 11.5 Normalization

Purpose: raise the level of a recording that is too quiet, as far as possible without clipping.

How the help describes it:

1. The whole audio track of the file is decoded and the largest sample value is found.
2. The unused headroom is worked out in decibel (dB).
3. If it is less than 0.5 dB, the track counts as already full and nothing is done ("No need for sound normalization").
4. Otherwise the whole track is multiplied by one factor so that the largest sample reaches full scale (16-bit).

The window "Audio Sound Normalization" (Alt+N):

| Control | Meaning |
|---|---|
| Scan | Starts decoding the whole audio track. |
| Increase (ini: "Change (dB)" / "Adjustment (dB)") | Shows how many dB can be gained. |
| "Apply the modification" (ini: "Apply the normalization") | If off, nothing is changed, and the compressed sound is copied as it is when there is no other sound change. |
| "Close the window at completion" | Closes the window when the scan ends. |

The encode map in the Export window shows that normalization makes the audio re-encode.

### 11.6 Audio peaks

- A curve drawn on the clip that shows loudness over time. It helps to find silence or loud spots.
- Clip menu, Audio, "View Audio Peaks". For video and audio clips.
- The first time, the whole sound of the file is scanned, which can take time for a long file. After that, peaks for any clip of the same file appear at once. The data is kept in cache files (the interface text has "Delete audio peak data cache files").
- For stereo, two curves can be shown: left on top, right below.
- "Audio Peaks Display" (Alt+P): Combined, Both Channels, Left Channel, Right Channel.

### 11.7 Channel controls

For a clip (clip menu, Audio) and in the monitors:

| Control | Result |
|---|---|
| Default | Both channels unchanged. |
| Mute | Silence. |
| Mute Left / Mute Right | One channel silent. |
| Duplicate Left / Duplicate Right | One channel is copied to both sides. |
| Combine Left / Combine Right | Both channels mixed into one side; the other side silent. |
| Swap Channels | Left and right exchanged. |

For a whole audio track (track menu): "Mute", "Output to Left Channel", "Output to Right Channel".

Example from the FAQ: to build a stereo sound track from two different recordings, put one on each audio track, use Duplicate Left on the first and Duplicate Right on the second, then send the first track to the left channel and the second to the right channel, and mute the sound of the video clip.

### 11.8 AC-3 limits

- MPEG Video Wizard DVD contains an AC-3 encoder for 2 channels and for 5.1 channels. Any sound can be encoded to AC-3.
- The older product without "DVD" has no AC-3 encoder. There, AC-3 sound can only be copied, cut, and replaced by silence; any change of volume, fade or mix forces another audio format. The FAQ workaround for that product: copy the video clip to an audio track, mute the video clip, and delete the unwanted part on the audio track. The result may have audible breaks.
- AC-3 can be placed only in MPEG-2 Program and MPEG-2 Transport files. Linear PCM only in MPEG-2 Program files. Choosing AC-3 or Linear PCM can change the file format on the General page by itself.
- The channel choice "AC-3 5.1" exists only when the format is AC-3.
- The interface text has a check box "Preserve AC-3 audio". Where it is shown and what it does is not stated in the help.
- How sound with fewer channels is turned into 5.1 is not stated in the help.

### 11.9 Replacing or removing sound (from the FAQ)

- Replace the sound of a film: put the film on the video track, put the new sound on an audio track, mute the video clip, export with the "Custom" template and set the audio encoder. The picture is not re-encoded.
- Remove part of the sound: copy the video clip to the first audio track, mute the video clip, mark the unwanted stretch, split the audio clip at both ends, then mute, fade or sound-line-edit the middle piece. Music can go on the second audio track.

---

## 12. Export to MPEG

### 12.1 How smart rendering works, as told to the user

- Every time MPEG video is compressed again, the picture gets a little worse, and it takes a long time. So the program avoids it wherever it can.
- Parts of the project that are unchanged source video are written by "stream copy": the compressed data is copied as it is. This is about as fast as copying a file.
- Parts that were changed are "re-encoded": decoded, changed, and compressed again. Only these parts.
- This is done separately for video and for audio.

What gets re-encoded (collected from all places in the help):

| Cause | Video | Audio |
|---|---|---|
| Fade-in or fade-out | Only for the length of the fade | Only for the length of the fade |
| Transition | Only for the length of the transition | Only for the length of the transition |
| Still image, title, title or image over video | For the length of that clip | |
| Image filter, reverse, speed change | Not stated in the help. (They change the picture, so re-encoding is to be expected, but the help does not say it.) | |
| A cut that is not at the start of a GOP (frame-accurate cut) | The help does not describe this in detail. It says the cut is frame accurate and that the option "GOP Trim" keeps the original packets except at the two ends. | |
| Volume change, sound line, normalization, channel change, mixing with an audio track | | The changed stretch (or the whole track, see option below) |
| Source clip does not match the export settings (other format, picture size, frame rate; other audio format) | The clip is re-encoded. This is implied by the help ("Automatic" exists to pick settings that avoid it; the FAQ changes only the audio encoder to convert AC-3). It is not spelled out. | Same |
| GOP longer than DVD allows, with "GOP size compliance for DVD recording" on | Only the oversize GOPs: they are broken into smaller ones, and one frame per break is re-encoded as an I-frame | |
| Sources that the program cannot decode itself (AVI and others through external decoders) | Implied: the help says trim saving and export "with full stream copy" exist only for MPEG files with an internal codec, and describes converting non-MPEG files to MPEG-2. | Not stated |
| "Re-encode the whole video" checked | Everything | |

Options that shift the border between copy and re-encode:

- "Re-encode the whole audio if any part needs re-encoding": avoids a possible click where a re-encoded piece meets a copied piece (noticeable on a steady tone). Default is off.
- "No re-encoding for bit rate change over VBR files": if only the peak bit rate setting is lower than that of the source and nothing else differs, copy anyway.
- "Preserve Field Order": keep the original field order for NTSC film material with repeated fields. Should stay on.
- "Automatically save multiple audio streams for the video track": the unselected extra audio streams of the video clips (for example other languages) are copied into the output too. The help says the editing operations applied to the video clips are not applied to these streams; the existing audio is only copied.

Joining files: each MPEG file has its own time stamps, which may start at any value. When clips are joined, the program writes new continuous time stamps and keeps the jumps that were inside each source (see section 19).

### 12.2 Starting an export

- Press the Export button in the Timeline toolbox (E). A save dialog asks for the file name and the template ("Save as type"). A "Detail" button there shows the encode map before you decide.
- Or open the Export window from the toolbar and load a project file (.wbp) into it.
- Or choose "Export..." on a project in the Project Manager.

With the template "Automatic" the export starts at once. With any other template the Export window waits for "Start" on its Monitor page.

During export: Pause / Resume, Abort (with the question whether to delete the partial file), and a Preview check box that shows the picture being written. A short sound can be played at the end (option). The window shows estimated output size and free disk space, and warns if the disk may be too small.

Save range: "All" (the whole Timeline) or "WorkArea" (only between Mark in and Mark out). Start and End are shown as times.

### 12.3 Templates

The list starts with eight entries:

| Template | Meaning |
|---|---|
| Automatic | The program picks the output settings that need the least re-encoding, and starts at once. |
| Custom | Same choice of settings as Automatic, but it does not start by itself, so you can change video and audio settings first. |
| VCD NTSC | Video CD for the NTSC TV system. |
| VCD PAL | Video CD for the PAL TV system. |
| DVD NTSC | Default DVD format for NTSC. |
| DVD PAL | Default DVD format for PAL. |
| AVI | Hands the job to the AVI Exporter. |
| MP4 | Hands the job to the MP4 Export window. |

The exact numbers inside the VCD and DVD templates (picture size, bit rates) are not stated in the help.

Own templates ("Recorder Template Manager", opened with the Template button on the Monitor page):

- "Add new template": give a "Template Name" and a "File Name Extension", choose video and audio values, press Apply, then OK.
- Other buttons: "Delete selected template", "Delete all custom templates", "Apply change to selected Item", "Move up selected item", "Move down selected item"; a template can be renamed.
- Own templates then appear in the "Save as type" list of the save dialog.
- "Use it for next export." (ini) is a check box; not explained in the help.

### 12.4 File formats (General page)

| File Format | Meaning |
|---|---|
| MPEG-1 Audio | Sound only. The real type follows the audio format chosen. |
| MPEG-1 Video | Picture only, MPEG-1. |
| MPEG-2 Video | Picture only, MPEG-2. |
| MPEG-1 System | Picture and sound together, MPEG-1. |
| VCD (MPEG-1 System) | Restricted MPEG-1 for Video CD. |
| MPEG-2 Program | Picture and sound together, MPEG-2; the DVD form. |
| SVCD (MPEG-2 Program) | Restricted MPEG-2 for Super Video CD. |
| MPEG-2 Transport | Broadcast form of MPEG-2. |

The interface text also shows a "Type" choice with "Separate" and "Multiplexed", and separate file names for video and audio. This suggests that video and audio can be written as two separate files in one export; the help does not describe it.

MPEG-2 Transport extras:

- Default is variable bit rate (VBR), which gives the smallest file.
- A small text button under "File Format" (showing "VBR") opens "MPEG-2 TS Expert Settings" / "MPEG-2 TS Bit Rate Settings". There you can switch to "Constant Bit Rate (CBR)".
- For CBR the window shows a minimum bit rate (an estimate from the source). You may type a higher value; the file is then filled with padding packets and gets larger.
- "Use CBR as default for TS export." (ini).
- The interface text also has "Program Number", "PID" and "PMT" fields for transport streams. Not explained in the help.

### 12.5 Video settings

| Setting | Meaning | Choices and ranges |
|---|---|---|
| Reference | The clip on the Timeline whose values are taken as the starting point for all video. | Any video clip on the Timeline. |
| Format | The video compression standard. | "One of the two MPEG video encoder standards" (MPEG-1, MPEG-2). |
| Resolution | Width and Height of the picture in pixels. | Typed. Allowed range not stated in the help. |
| Frame Rate | Frames per second. | List not stated in the help. |
| Bit Rate | In kilobits per second. For variable bit rate this is the peak rate. The help's rule of thumb: the average of a VBR file is about 60% to 75% of its peak. | Typed. The interface text shows that out-of-range values are reset to a limit; the limits are not stated in the help. Labels: "Constant Bit Rate (CBR)", "Variable Bit Rate (Peak)". |

Lock control: next to video format, audio format and audio channels there is a lock icon. A locked value stays fixed when the "Automatic" template chooses everything else. Example in the help: lock video format to MPEG-2; a project that is mostly MPEG-1 is then still exported as MPEG-2. All locks are released when a template is picked from the list.

Expert window (button "Expert"):

| Setting | Meaning | Choices |
|---|---|---|
| Algorithm | Trade-off between speed and compression quality of the motion search. Leave the default except for tests. | The interface text has the words "Smart Fast", "Maximum Speed", "Maximum Quality"; the help does not confirm that these are the choices here. |
| Horizontal Distance | Motion search distance in pixels, sideways. | Range not stated. |
| Vertical Distance | Motion search distance in pixels, up and down. | Range not stated. |
| Temporal Noise Reduction | Reduces random noise of the recording device so it compresses better. | Not stated. |
| Scene-Change Detection | Starts a new GOP at a scene change. | On / off. |
| Inverse Telecine (ini) | Not explained in the help. | Not stated. |
| Closed GOP | B-frames refer only to frames of their own GOP. | On / off. |
| GOP Size: N | Distance in frames between two I-frames. | Range not stated. |
| GOP Size: M | The help text says "the frame distance between two consecutive B images". | Range not stated. |
| PAR | Pixel aspect ratio flag. This is how to change a file between 4:3 and 16:9 display (FAQ 6). | List not stated in the help. |
| Resizing | "Automatic" or "No resizing". With "No resizing" a smaller output size crops the picture and a larger one adds black borders, instead of scaling. Only used when the size differs from the source, and only for the current export. | Two choices. |
| Field Order | For interlaced MPEG-2: which field comes first. Disabled for most video with repeated fields. | "Field A - Top field first", "Field B - Bottom field first", "No Change". |
| Re-encode the whole video | Forces full re-encoding. | Check box. |
| Test Encoder | Opens a small window: "Test MainConcept MPEG-2 video encoder" and "Disable MainConcept MPEG-2 video encoder." For rare cases where the built-in encoder refuses the chosen values or gives garbled output (reported only for PAL DVD video, 720 x 576 at 25 frames per second). | |

### 12.6 Audio settings

| Setting | Meaning | Choices |
|---|---|---|
| Reference | The clip on the Timeline whose values are the starting point for all audio. | Any clip with sound on the Timeline. |
| Format | The audio compression. | "One of the five audio encoder formats". The five are not listed in the help. The sources name: MPEG-1 audio Layer II (the built-in MPEG encoder), AC-3, Linear PCM; the interface text has a "Layer" field and file types .mpa, .mp3, .ac3, .wav. |
| Channels | Mono, Stereo, and "AC-3 5.1" (only when Format is AC-3). | |
| Sample Rate | Shown in the interface text. | List not stated in the help. The FAQ example uses 44.1 kHz. |
| Bit Rate | Must be picked from a list; free values are not possible. | List not stated in the help. The FAQ example uses 192 kbps. |
| Audio Volume / "Adjustment (dB)" (ini) | Not explained in the help. | |

The lock control works as for video (audio format, audio channels).

Option "Use CRC error protection": all exported MPEG-1 audio frames carry a CRC check code. The DVD standard asks for it; most players ignore it.

### 12.7 Encode map

- Opened with "Detail" in the save dialog or on the Monitor page of the Export window, before or during export. Window title in the interface text: "Export MPEG Detail Information" / "Project Encode Map".
- Two coloured strips over the length of the project, one for video and one for audio.
- Red = re-encode. Blue = stream copy.
- Percent figures for both. Example in the help: a project of 75.74 seconds with three fades, two transitions and a 5 second title has about 13 seconds of re-encoding, shown as 17.20% re-encoding and 82.80% stream copy.
- It also shows the chosen video and audio output values as text lines (format, size, frame rate, bit rate; channels, sample rate).
- It reflects sound normalization.

### 12.8 Converting files (FAQ examples)

- AC-3 to MPEG audio: put the file on the video track, export with "Custom", change the audio encoder on the Audio page, Start. The video is copied.
- Change the aspect ratio flag: export with "Custom", Video page, Expert, choose another PAR.
- Non-MPEG files to MPEG-2: drop the files on the batch list and set the encoder values (12.9).

### 12.9 Batch export

The batch list is opened with the Batch switch at the bottom of the Export window. Columns (ini): Project, Output, Format, Save Range, Output(MB).

| Button | What it does |
|---|---|
| Add ("Add Current Project") | Adds the present export job to the list. |
| Apply | Writes the changes made in the Export window back to the list item. Only enabled when the loaded job is that list item. |
| Start | Starts the selected job. |
| Start All | Starts all selected jobs. |
| Save | Saves the list as a text file. |
| Load | Loads a saved list. |
| Open ("Import") | Opens project files and adds them as jobs. |
| Delete | Removes the selected job. |
| Delete All | Empties the list. |
| Up / Down | Moves the selected job. |

Context menu of the list:

| Item | What it does |
|---|---|
| Apply (Ctrl+V) | Applies the present export settings to the selected job. |
| Apply to All (Ctrl+P) | Applies the present settings (General, Video, Audio, as far as they fit) to the selected jobs. |
| Select All (Ctrl+A) | Selects all jobs. |
| Change output file | New output name for one job. |
| Change output directory | New output folder for one or several jobs. |

Other facts:

- Double click a row to load that job into the Export window.
- Projects can be dropped on the list from the Project Manager or from the file browser. The output name is chosen automatically.
- Media files, clip icons, bookmarks and Timeline clips can also be dropped on the list. This is the way to convert a set of non-MPEG files to MPEG-2. Holding Ctrl while dropping gives the output files the same names as the input files.
- CBR for transport streams can be set for the whole list with "Apply to All".
- At the end a summary is shown: total jobs, succeeded, and errors per project.

### 12.10 Export through other encoders

- The installation includes a driver for the "VFAPI" interface. With it, another MPEG encoder program that supports VFAPI can open a .wbp project as if it were a video file and encode it to formats this program does not offer.
- Added in March 2005. The help gives the example of TMPGEnc, where the reader "MPEG Video Wizard Project Reader 1.0 Beta" may have to be switched on in the settings first.

### 12.11 AVI export

See section 15.9.

---

## 13. MPEG-4 export

### 13.1 Steps

1. Press Export on the Timeline (or open "MP4 Exporter" from the Tools menu, or "Export MP4..." on a project).
2. In the save dialog choose "MP4" as type.
3. In the MP4 Export window choose the output format, set the Video page, set the Audio page.
4. Press Start.

### 13.2 Output formats (device presets)

| Name in the help | Name in the interface text | Meaning |
|---|---|---|
| Apple iPod | MP4 for Apple iPod | For import into iTunes and play on an iPod. |
| Sony PSP | MP4 for Sony PSP | For the PlayStation Portable. |
| MPEG-4 | MP4 Normal | Standard MPEG-4 without device-specific formatting. |
| Quicktime MOV | MOV Files | MPEG-4 with QuickTime formatting (*.mov). |

PSP details from the help:

- File names must be M4V*****.MP4 (Xvid video; goes in folder MP_ROOT\100MNV01) or MAQ*****.MP4 (H264 video; goes in folder MP_ROOT\100ANV01), where each * is a digit.
- A thumbnail file (.THM) is written with the film and is used as its icon.
- The interface text warns when the file name may not be recognised by the PSP, and asks to make sure the PSP can play 480x272 MP4.

The exact picture sizes and bit rates of the iPod and PSP presets are not stated in the help.

### 13.3 Settings

| Page | Setting | Choices |
|---|---|---|
| General | Project File / Input Project | A .wbp file, or "Current Project". |
| General | Output File | Name and place. |
| General | Output Format | The four formats above. |
| General | Range | "All" or "Work area". |
| General | Output disk free space | Information. |
| Video | Video Codec | The help names Xvid and H.264 (H264) as the video codecs. The list itself is not shown. |
| Video | Resolution | Width and Height. List not stated in the help. |
| Video | Frame Rate | List not stated in the help. |
| Video | Bit Rate(Kbps) | Range not stated in the help. |
| Audio | Audio Codec | The help's reference section describes AAC. The list itself is not shown. |
| Audio | Channels | Mono, Stereo. |
| Audio | Sample Rate | List not stated in the help. |
| Audio | Bit Rate(Kbps) | List not stated in the help. |
| Bottom | Preview | Shows the picture during export. |
| Bottom | "Shutdown on completion" | Turns the computer off at the end (with a "Shutdown Counter"). |
| Bottom | Start, Pause / Resume, Abort, "Default", Help | |

The help describes MPEG-4 export as a conversion with a time-consuming encoding process. It does not mention stream copy for MP4. A project without video cannot be exported to MP4 (message in the interface text).

### 13.4 MP4 batch

Opened with a switch at the bottom of the MP4 Export window ("Show batch list" / "Hide batch list"). Columns (ini): project, output, Format, State.

| Button | What it does |
|---|---|
| Add | Adds the present job to the list. |
| Edit | Loads the selected job into the settings pages (double click does the same). |
| Apply | Writes the changed settings back to the job. |
| Start All | Starts all selected jobs. |
| Stop | Stops the batch. |
| Pause | Pauses the batch. |
| Open | Opens project files, or loads a saved batch list (*.m4l). |
| Save | Saves the list as a text file. |
| Delete | Removes the selected job. |
| Delete All | Empties the list. |

Context menu (ini): "Change output file name...", "Change output folder...", "Apply to all", "Apply to checked items", "Select All".

---

## 14. DVD maker

### 14.1 What it does

The DVD Maker turns MPEG video files or editor projects into a DVD video file system: a "VIDEO_TS" folder that can be burned to a disc and played in a normal DVD player. It can add menus. Like the editor, it avoids re-encoding video wherever possible.

Work order: 1. add video, 2. add a menu, 3. export.

It is opened from the DVD button on the toolbar, or from the DVD export button of the Timeline (Shift+D), which brings the present timeline project along.

### 14.2 Window parts

| Part | What it is |
|---|---|
| DVD Project Manager (left) | Tabs named in the interface text: "DVD Tree", "Template", "MyTemplate", "Preview" (and "Project"). The DVD Tree shows the video tree and the menu tree. |
| Menu layout and preview window (right) | Shows the menu page being designed, or plays video for chapter setting and preview. |
| Menu design control box (bottom) | Changes with the selection: background controls for a page, text controls for a text item, image controls for an image button. |
| File buttons | New (Ctrl+N), Open (Ctrl+O), Save (Ctrl+S), Save As, Undo (Ctrl+Z), Redo (Ctrl+Y). |
| Lower right buttons | "Encoder" (encoder settings), "Export", "Burn". |

### 14.3 DVD project files

- A DVD project is saved as a .wbd text file. It holds the titles and chapters and the complete menu design (page names, layouts, background settings, text attributes, thumbnail choices and more). It does not hold the video.
- New: clears the trees. Then drop an editor project file or video clips onto the window. An empty window shows "Add video to start a new DVD project."
- Open: a .wbd file, or a .wbp editor project. A .wbd can also be dropped on the window.
- If any video or audio clip of the project is missing, the project does not open. (The interface text also shows a message offering to find the missing files.)
- Save and Save As work as in the editor. The help advises saving often.
- Option: reload the last DVD project at start.

### 14.4 Video tree, titles

The video tree lists "video titles" and, under each, its chapters. A video title is one complete film in DVD terms.

Three kinds of title:

1. one video file;
2. one editor project (.wbp);
3. a set of video clips.

Adding video:

| Way | Result |
|---|---|
| Drop video files from the file browser on the window | One title; each file becomes one chapter. |
| Same, with Alt held while dropping | One title per file. |
| Drop .wbp files or project icons | One title per project. |
| Right click the video tree icon, "Add Title..." | File dialog. Check "multiple titles with one title per clip" for one title per file; otherwise "single title". |
| Right click a title, "Add video..." | Adds clips to that title. Not possible for a title made from a .wbp project. |

Why titles matter: each title has its own encoder settings. So one DVD can hold, for example, an NTSC film and a PAL film, or a standard DVD recording and an HDTV recording, each as its own title and each copied without re-encoding.

Title context menu:

| Item | What it does |
|---|---|
| Add video... | Adds video clips to the title. |
| Edit label (F2) | Renames the title. |
| Delete (Del) | Removes the title. |
| Create menu pages... | Opens the template list and builds menu pages for this title. |
| Add equal length chapters... | Sets chapters at equal distance. |
| Delete all chapters | Removes all chapters except the first. |
| Load chapter list... | Reads chapter positions from a file. |
| Save chapter list... | Writes the chapters to a text file. |
| First play | Makes this title play first when the disc is inserted. |
| End Action... | What the player does after the title (see 14.9). |
| Encoder settings... | Opens the encoder settings for this title. |
| Clip Information..., Trim Video..., Sort by name, "Set the maximum number of chapters..." (ini) | Not explained in the help. |

Limits: at most 99 titles per DVD (interface text). At most 99 chapters per title.

### 14.5 Chapters

A chapter is a marked frame in the exported video.

| Way to set chapters | Details |
|---|---|
| From Timeline markers | When an editor project is sent to the DVD Maker, its markers become the chapters. Markers that are too many or too close are ignored (message in the interface text). |
| Equal length | "Add equal length chapters...": choose "Number of chapters" or "Chapter length" (minutes). Replaces all earlier chapters. Scope: "Apply to the selected clip.", "Apply to the selected title.", "Apply to all video titles." |
| By hand | Select the video tree or a chapter; the right window becomes a player. Controls: play/stop, add or clear a chapter marker, jump to the nearest chapter, time code, length, mute, volume. The slider, the mouse wheel and the arrow keys find the frame. Keys from the interface text: Add Chapter (M), Delete Chapter (Ctrl+M), Previous Chapter (PageUp), Next Chapter (PageDown). |
| From a file | "Load chapters list...": *.ifo, *.chf, *.chp, *.txt. |

Chapter text file: one chapter per line, as time code (00:01:02:03) or as a frame number, or a mix; lines in rising order; at most 99.

The first chapter of a clip cannot be deleted. There is a minimum chapter length (an option, "The minimum chapter length", in seconds; the value is not stated in the help).

### 14.6 First play

- "First play" on a title makes the player show that title before anything else when the disc is inserted.
- If no title is set as first play, the menu is shown first.
- Combine with an End Action so that, after the first-play title, the player goes where you want, for example to the main menu. With the end action "continue play" the player runs through the whole video tree and then returns to the menu.

### 14.7 Menu tree and menu pages

- The menu tree lists the menu pages and, under each page, its buttons.
- Pages are independent. The only connection between pages is a button on one page that links to another.
- On a DVD player only the first page in the tree is shown at the start. Other pages must be reachable through buttons, otherwise they cannot be reached.
- On each page the button at the top of the page's list is the one selected when the page appears. Drag another button to the top to change this, or use "Set as the first selected button".

Menu tree context menu (right click a page in the tree; right click the top icon for "Template..."):

| Item | Shortcut (ini) | What it does |
|---|---|---|
| Template... | | Opens the menu template list and builds a whole menu. |
| Add a menu page (append) | | Adds an empty page at the end, in the style of the page made last. |
| Delete all pages (ini) | | Removes all pages. |
| Page style... | | Changes the page to another page template. |
| Cut, Copy, Paste | Ctrl+X, Ctrl+C, Ctrl+V | Clipboard for whole pages. |
| Delete | Del | Removes the page. |
| Edit label | F2 | Renames the page. |
| Hide all buttons / Show all buttons | | Hidden buttons stay in the project but are not exported. |
| Move up, Move down | Shift+Up, Shift+Down | Changes the page order. |
| Background image... (ini: "Background display...") | | Chooses a picture file as page background. |
| Background music... | | Chooses a sound file as page music. |
| Copy page settings, Paste page settings..., Paste to all pages (ini) | | Copy the design of one page to others. The paste dialog lets you choose what to copy: "Background image and color", "Title text", "The position and size of buttons", "The properties of button text", "Other text and images", "Background music". Not explained in the help. |

Context menu of the menu layout window (right click on the page):

| Item | What it does |
|---|---|
| (page label, for example "Page 1") | Only shows the page name. |
| Insert a button... | Adds a button through the button properties dialog. |
| Insert a picture... | Adds a picture file to the page. |
| Insert a text | Adds a free text field (not linked to a chapter). |
| Insert a title text, Insert a label (ini) | Not explained in the help. |
| Hide all buttons | As above. |
| Select all (Ctrl+A) | Selects all items on the page. |
| Save to MyTemplate... | Saves the page design to the user's template list. |
| Save to MyTemplate and set as default... | Same, and makes it the default template. |
| Page style... | Chooses another page template. |
| Set button highlight style... | Opens the highlight settings (14.10). |
| Undo, Redo (ini) | Ctrl+Z, Ctrl+Y. |

### 14.8 Menu templates and page templates

Pre-defined menu templates:

| Template | What it builds |
|---|---|
| No Menu | A DVD without menu. |
| Text | Text buttons only. |
| Image Chapter | Picture and text for each chapter. |
| Image | Picture buttons only. |
| None Chapter Button | One Play button on each page. |
| Main plus Chapter Menu | A main menu plus chapter menus. |
| Movie Index | A main menu plus one sub menu page per film clip. |

The help example: the "Text" template on a project with two titles of four chapters each gives three pages: one main page and one chapter page per title.

Context menu of a pre-defined template:

| Item | What it does |
|---|---|
| Apply Selected Template | Applies it to the project (double click does the same). |
| Set Default Template ("Set as Default") | Makes it the default. |
| Property | Shows its values, such as the number of chapters per menu page. |

The template dialogs in the interface text also have: "Chapters per page", "Only Chapter menu", "Only Title menu", "Title menu and Chapter menu", "Create all buttons in the template page", "Button style", "Start a new project", "Update current title", "Replace VTS", "Apply to all templates", and the option "Select menu after adding video to a new DVD project." These are not explained in the help.

Standard button labels created by templates (ini): "Play all", "Next", "Previous", "Main Menu", "Chapter Menu", "Title Menu", "Play Movie", "Play the Title", "Play Title n", "Chapter n", "Page n".

User-defined templates (MyTemplate list), context menu:

| Item | What it does |
|---|---|
| Import from a wbd file... | Makes a template from the design in a DVD project file. |
| Delete | Removes the selected templates. |
| Select All | Selects all. |
| Load list | Replaces the list by a saved one (*.mlt). |
| Save list | Saves the list to a file, so designs can be reused and shared. |
| Clear list | Empties the list. |
| Apply selected template, Set as Default, Property | As for pre-defined templates. |

Page templates: "Add a new page" gives an empty page; "Page style..." then gives it one of the page styles (for example "Image").

Option "Save the menu editing state when switching template": when you go back to a template used before, your earlier changes are still there.

### 14.9 Menu buttons

Limits: at most 36 buttons per menu page. In 16:9 mode the limit is 18; the program offers to raise it to 36 with a warning that the disc may not work in every player (interface text).

Adding a button:

1. Right click on the page, "Insert a button...".
2. In the dialog ("Menu button properties"): set the link, choose an end action and its play sequence, choose the button type (text or image). The defaults can be kept.
3. Other ways: copy and paste buttons between pages; "Create menu pages..." on a title; apply a menu or page template; drop a picture file or a Project Manager icon on the page and then give it a link.

Button context menu:

| Item | What it does |
|---|---|
| Link to: | Chooses what the button starts: a chapter of a title, a title, or a menu page. |
| End action... | Chooses what happens after play started from this button. |
| Hide | Hides the button; it is then not exported. |
| Switch to text button / Switch to image button | Changes the button type. |
| Highlight style... | Changes how this button looks when selected in a player. |
| Edit label (F2) | Changes the button text. |
| Stretch image | Shows the picture without black bars. |
| Set as the first selected button | Makes it the button selected when the page appears. |
| Cut, Copy, Delete | Clipboard and removal. |
| Layout control | Sub-menu with the layout tools below, plus Bring forward, Bring to front, Send backward, Send to back. |
| Properties... | Button properties dialog with a list of all buttons of the page, so several can be changed at once. |

Text buttons and free text: when a text item is selected, the control box offers font, font size, Bold, Italic, Underline and Text Color.

Image buttons: the control box offers two sources for the picture:

- "Video Frame" (default): a frame from inside the chapter, chosen with a slider or the player. A restore button goes back to the previous frame.
- "External Image": a picture file, chosen with "Browse".
- "Frame Image": a decorative frame around the picture, chosen from a list ("Frame Image-1" and so on) or loaded from a file. Own frame files must be 32-bit PNG or TGA; the see-through inner area is marked with the fixed colour R=1, G=3, B=5.
- Resize a button by dragging its edge or corner.

Motion buttons (moving thumbnails):

- Start from an image-based menu. Select the page (no button selected) and check "Motion Menu". All buttons of the page then play their chapter's video, starting at the chosen frame, for the chosen length (example: 10 seconds).
- If the chapter is too short for that length, the video wraps around to the start of the chapter.
- If the page also has music and the lengths differ, the page lasts as long as the longer one and the shorter one repeats. Example: 10 seconds of video and 30 seconds of music gives a 30 second page with the video played three times.
- The interface text has "Menu Duration", "Use motion menu time", "Enable menu timeout (n seconds)", "Motion menu mark in", "Motion menu mark out". Not explained in the help.

End action ("return to menu") for a button that links to a chapter:

- Without an end action the player keeps playing all following chapters to the end of the DVD. This is the default "None (Continue play)".
- In the End Action window choose, on the left, the menu page to return to, and, on the right, the last chapter of the "play sequence". The sequence is a run of consecutive chapters of the same title, starting at the linked chapter. If only the linked chapter is chosen, the player returns to the menu at the end of that chapter.
- The end action applies only when play was started with this button.
- "Loop": instead of returning to a menu, the player plays the chosen sequence again and again until the viewer does something. With First Play this gives a short clip that loops as soon as the disc is inserted.

Layout tools (opened with a toolbox button; also in the button context menu):

| Tool | Shortcut (ini) | What it does |
|---|---|---|
| Align Left | Ctrl+Left | Lines up selected objects with the left edge of the object selected last. |
| Align Vertical Center | Ctrl+E | Lines them up with its vertical centre. |
| Align Right | Ctrl+Right | Lines them up with its right edge. |
| Align Top | Ctrl+Up | Lines them up with its top edge. |
| Align Horizontal Center | Ctrl+H | Lines them up with its horizontal centre. |
| Align Bottom | Ctrl+Down | Lines them up with its bottom edge. |
| Space Down | Alt+Down | Equal vertical gaps between the objects. |
| Space Across | Alt+Right | Equal horizontal gaps between the objects. |
| Vertical Centering ("Center Vertical") | Shift+F9 | Moves the objects to the vertical centre of the screen. |
| Horizontal Centering ("Center Horizontal") | Ctrl+F9 | Moves them to the horizontal centre of the screen. |
| Make same width / height / size | | Gives all selected objects the width, height or size of the object that has the focus. Ctrl + arrow keys change which object has the focus (as the help states it). |
| Show safe TV area | | Shows the area that most TV sets display; it is about 20 pixels smaller on each side. |
| Show Grid | | Shows a grid to help with placing. |

### 14.10 Background, music, highlight

Background of a page:

- A default picture; each pre-defined template has its own. A drop-down list lets you pick another of the built-in pictures.
- An own picture, with "Browse". If the file is changed in another program, F5 reloads it.
- A plain colour: drop-down list, "Fill Colors...".
- A video file as moving background, with "Browse". If the video has sound, that sound becomes the page music. "Trim background video..." (scissor button) opens a dialog to choose the part to use.
- Stretch choices in the interface text: "Stretch background image", "Stretch", "Maintain aspect ratio", "Stretch and maintain aspect ratio".

Background music:

- "Browse audio file" adds a sound file. "Remove background music" removes it. "Trim background music..." chooses the part (ini).
- "Use embedded audio as the background music" and "Apply to all menu pages" (ini).
- Music is limited to 10 minutes; longer files are cut (message in the interface text).

Highlight:

- A DVD uses two highlight colours on a menu: the "Select" colour for the button the viewer is on, and the "Active" colour shown briefly when the button is pressed.
- "Set button highlight style..." opens a window with a style list, the two colours, and a transparency scale for the highlight.
- The colour applies to a whole page. The style can be set per button.
- Style names in the interface text: "Under Line", "Rectangle", "Block", "Mask". The help does not list them.

Subtitles: the interface text has a window "Subtitle Text Display Color Settings" / "Customize subtitle color palette" with Text, Outline, Background, Alpha and a sample text. The help does not describe it. The help says only that the language of each subtitle stream can be set in the encoder settings.

### 14.11 Preview

The Preview tab plays the project like a DVD player, to check the menus before export.

| Control | What it does |
|---|---|
| Navigation control | Arrow pad as on a DVD remote control: selects a page and a chapter. |
| Play / pause | Starts or pauses play. |
| Stop | Stops play. |
| Previous chapter, Next chapter | Jump to the chapter before or after. |
| Back | Returns to the last menu page. |
| Menu | Returns to the menu. |
| "Preserve playback position" | Keeps the play position when you switch between Preview and the editing pages. |
| "Select Audio", "Display Subtitle" (ini) | Not explained in the help. |

Option: "Stop play after jump chapter when previewing".

### 14.12 Encoder settings

Opened with the Encoder button or "Encoder settings..." on a title. A list at the upper left chooses the title; each title has its own values.

The "Automatic" button sets everything for the least video re-encoding. The help says to use it unless there is a reason not to.

| Group | Setting | Meaning |
|---|---|---|
| Video | Frame Rate | Frames per second. |
| Video | Image Size | Width and height in pixels. |
| Video | Bit Rate (Kbps) | Peak rate for variable bit rate. |
| Video | Pel Aspect Ratio | Pixel shape flag (4:3 or 16:9 display). |
| Subtitle | ID | The subtitle streams found in the source file. |
| Subtitle | Language | Language label for the subtitle stream. |
| Audio | Enable Multi-Audio | On by default. All extra audio streams of the source are copied too, without applying edits to them. |
| Audio | ID | Chooses the audio stream. |
| Audio | Format | "One of the three audio encoder formats". The three are not listed; the same page mentions AC-3 and Linear PCM. |
| Audio | Channels | Channel setting. |
| Audio | Bit Rate (Kbps) | From a list. |
| Audio | Language | Language label for the audio stream. |

The window shows an encode map per title (red = re-encode, blue = stream copy). Value lists and ranges are not stated in the help.

### 14.13 Export

- The Export button opens "Export DVD". Choose the output folder with the browse button; make sure the disk has room. Press Start.
- The window shows (ini): Output folder, Disk free space, Required disk space, Elapsed time, Remaining time; buttons Start, Pause / Resume, Abort; check boxes "Start DVD Burning after export" and "Create AUDIO_TS folder".
- The result is a "VIDEO_TS" folder with the DVD video (.VOB) files and information files, and an empty "AUDIO_TS" folder.
- Depending on size and on how much must be re-encoded, export takes from a few minutes to several hours.
- The help recommends checking the result in a software DVD player before burning.
- If the video does not match the DVD standard, a warning is shown. Standard picture sizes listed in the help: 720 x 480, 704 x 480, 352 x 480, 352 x 240 for NTSC; 720 x 576, 704 x 576, 352 x 576, 352 x 288 for PAL.
- With the option "Allow export with nonstandard DVD format" the video is exported without re-encoding even when its picture size or bit rate is outside the standard (for example 480 x 480, 480 x 576, or HDTV sizes). Most players will not play HDTV sizes.

### 14.14 Burning and ISO

- "Burn" in the DVD Maker, or "DVD Burning Tool" in the Tools menu (section 15.10).
- Any other burning program can be used too: choose the "DVD-Video" disc format and give it the VIDEO_TS folder.
- The same tool can write an ISO image file instead of a disc.

### 14.15 Fitting a film on a disc

The program has no function to shrink a DVD to a given size. The help recommends exporting with automatic settings and then using the separate freeware "DVD Shrink" to reduce the folder to the disc size (works well for reductions up to about 25 to 35%).

---

## 15. Tools

Common to most tool windows: an input file field, an output file field, estimated size, free disk space, and the buttons Start (or Save / Convert / Demux / Scan), Pause / Resume, Abort, Close, Help. On abort the tool asks whether to delete the partial output file.

### 15.1 MPEG Multiplexer

Purpose: join one MPEG video stream and MPEG audio stream(s) into one MPEG file with picture and sound.

| Option | Meaning |
|---|---|
| Input File | The video and audio files to join. |
| MPEG Format | "MPEG-1 System Stream", "MPEG-1 System Stream Video CD", "MPEG-2 Program Stream", "MPEG-2 Program Stream SVCD", "MPEG-2 Transport Stream". |
| VBR | On by default for variable bit rate video: gives the smallest file. Off: the output is constant bit rate and is padded up to the peak video rate, which can make it much larger than the inputs. |
| Minimize Size (under "Advanced") | Reduces the file by 1.2% to 1.5%. The result is not compatible with the DVD file format and may be refused by DVD authoring programs. |
| Audio Offset (sec), Offset Range (sec) ("AV-Sync" button, window "MPEG Audio/Video Synchronization") | A delay for the sound. A positive value makes the sound later; a negative value makes the picture later. Used to fix lip-sync. |
| SelectPID / SavePID | For transport streams: "Video Elementary Stream", "Audio Elementary Stream", "Program Map Table" numbers. Not explained in the help. |
| Output File | Target file. |
| Buttons | Save, Pause / Resume, Abort, Reset, Close, Help. |

### 15.2 MPEG DeMultiplexer

Purpose: split an MPEG file with picture and sound into separate video-only and audio-only files ("elementary streams").

| Option | Meaning |
|---|---|
| Input File | Shows File Name, Size, Format and the streams found ("ES"). |
| Output File | One line per stream, for example "Video (00)", "Audio (00)". |
| "Create a new project on the Timeline with the output files" | After splitting, puts the files on the Timeline as a new project. |
| Buttons | Demux / Save, More, Pause / Resume, Abort, Close, Help. |

Second use in the help: repair a file whose sound and picture are out of step. Split it with the check box on, slide the audio clip or the video clip on the Timeline until they match, and export a new file.

Warning from the FAQ: after splitting, the two files lose the timing information that kept them together, so their lengths can differ. If possible keep picture and sound in one file.

### 15.3 MPEG Format Converter

Purpose: change the container format of an MPEG file. Only the packing changes. Compressed picture and sound are not touched. The same can be done by splitting and joining with the two tools above.

| Option | Meaning |
|---|---|
| Input | An MPEG file with picture and sound. |
| Output Format | "MPEG-1 System Stream", "MPEG-1 System Stream Video CD", "MPEG-2 Program Stream", "MPEG-2 Transport Stream". |
| SelectPID ("MPEG-2 Transport Stream:Select PID") | Stream numbers for transport streams. |
| Information | Estimated Size, Disk Space. |
| Buttons | Convert, Pause / Resume, Abort, Close, Help. |

### 15.4 MPEG GOP Fixer

Purpose: find and repair three kinds of errors in an MPEG file.

| Error | Explanation | Repair |
|---|---|---|
| GOP time code error | Each GOP (group of pictures) has a header with a time code. The editor uses these to jump around in the file. They can be wrong or broken. | The tool works out the right values from the whole video and rewrites only those few bits. |
| Video and audio PTS error | PTS (presentation time stamps) tell a player when to show each picture and play each sound. Wrong values make picture and sound drift apart. | The tool works out the right values and rewrites only the wrong numbers. |
| DVD GOP size violation | DVD allows at most 18 frames per GOP for NTSC and 15 for PAL. | Oversize GOPs are broken into smaller ones (this re-encodes a few frames). Correct GOPs are copied unchanged. |

Four modes (texts from the interface file):

1. "Scan GOP time code, video and audio PTS, and GOP size errors (Read-ONLY)"
2. "Fix GOP time code and PTS errors (Read + Write)". The messages in the interface text suggest that this corrects the numbers inside the input file itself: the tool asks before removing a read-only flag from it. The help does not say so outright.
3. "Fix GOP size errors for DVD GOP size compliance (Read + Encode + Write)". The window has an Output field for the resized file.
4. "All above: Scan ==> Fix ==> GOP resize"

Other controls: Input, Output, "Test Options" (not explained in the help), a batch list (Show/Hide Batch List, Add To Batch List, Apply, Import, Start Selected One, Start All, Stop, Save Batch List, Load Batch List (*.wgl), Delete Selected Items, Delete All Items, move up, move down), and a result line with the number of errors found and fixed per kind. Input file types in its dialog: mpg, mpeg, vob, dat, mpv, wme.

### 15.5 MPEG MBS Scanner

Purpose: handle multi-segment files (see section 5.5).

| Control | Meaning |
|---|---|
| Input | The MPEG file. |
| Scan, Pause / Resume, Stop | Run the scan. |
| List of Segment Files | One row per segment found, with Start and Length. |
| MBS Information / MBS File Info | Per segment: byte positions, resolution, frame rate, bit rate, sample rate, channels. |
| "Changes found" | Which kind of change starts the segment: Time base, Video Encoder, Audio Encoder. |
| Add to Project Manager, Add to Timeline | Send the segment files on. |
| Settings ("MBS Scan Settings") | "Add segment files to the Clips of the Project manager"; "Add segment files to the Timeline"; "Use the default file path to store all segment files"; "Start the scanning process automatically." |
| Next, Prev | Step through segments. |

### 15.6 DVD Reader

Purpose: open a DVD folder and pick a video title to edit. It cannot open copy-protected DVDs.

| Control | Meaning |
|---|---|
| Input / browse | Choose the DVD folder. |
| Title list | Titles with Duration and Size. |
| Chapter list | Chapters of the selected title, with check boxes. The check boxes matter only for the bookmark list of the Input Monitor. |
| Save As... | Saves the selected title as an .mbs file. |
| Open in Input Monitor | Loads the title into the Input Monitor. |
| Add to Timeline | Puts the title on the video track (default action in the Settings). |
| Add to Project Manager | Adds the title to the video clip list (also a default in the Settings). |
| Settings... | "Hide video titles shorter than" a minimum length (useful for discs with dozens of tiny titles); "Hide duplicated titles"; "Use the default file path to store all segment files:"; "Add segment files to the Clips of the Project Manager"; "Add segment files to the Timeline"; "Do not use this automatically". |
| Extract VOB file..., "Save all selected titles to MBS files..." (ini) | Not explained in the help. |

Before a title is loaded, the tool writes an .mbs file for it into the default folder. So the title is edited as one continuous stream even though the DVD stores it as several VOB files. The option "Open DVD Reader Tool automatically" (ini) exists; when it applies is not stated in the help.

### 15.7 Editor Project Package

Purpose: move a project to another computer.

- Pack: choose a project file (.wbp), or drop a project icon or .wbp file on the window. Press Start. All media used by the project and the project file are written into one package file (.wpk). You are not asked to locate the media.
- Unpack: switch to Unpack, choose the package file and a target folder ("Unpack To"), press Unpack. One folder is created with all video, audio, image and title clips and the project file. The unpacked project is added to the Project Manager.
- Buttons: Start / Pack, Unpack, Pause / Resume, Stop, Close, Help. The tool checks free disk space and asks before overwriting.

### 15.8 MP4 Exporter

See section 13.

### 15.9 AVI Exporter

Purpose: save a project as an AVI file. Opened from the Tools menu, or by choosing "AVI (*.avi)" as type in the Timeline's export dialog.

| Control | Meaning |
|---|---|
| Input Project | A .wbp file, or "Current Project" when opened from the Timeline. |
| Output File | Name and place of the AVI file. |
| Frame Rate | Click the value to change it. |
| Resolution | Click the value to change it (Width, Height). "Zoom Interpolation": "Nearest Neighbor", "Bi-Linear", "Bi-Cubic" (ini). |
| Video Encoder | List of all AVI video encoders installed in Windows. Many have their own limits. |
| Audio Encoder | List of all audio encoders installed in Windows. |
| Setup | Opens the settings of the chosen encoder. |
| Preview | Shows pictures during encoding; turning it off is a little faster. |
| Export WorkArea | Exports only the work area. |
| Start | Starts; press again to pause or resume. |
| Stop | Aborts; asks whether to keep or delete the partial file. |
| "Shutdown on finish" (ini) | Turns the computer off at the end. |

Limit: AVI files above a certain size cannot be written; the file is cut off (message in the interface text; the size is filled in at run time and is not given in the text files).

### 15.10 DVD Burning Tool

Purpose: burn a DVD video folder (from the DVD Maker or any valid "VIDEO_TS" folder) to a disc, or write it to an ISO image file.

| Control | Meaning |
|---|---|
| DVD Source, "Browse..." | The DVD video folder. The list also has "Browse for DVD image file..." (ini). |
| Burn To | The burner drive, or "Write to ISO image file...". |
| DVD Label | Optional disc name. |
| Burn Speed (ini) | Not explained in the help. |
| Required Space, Available Space | Size needed and capacity of the inserted disc. |
| Disc Info... | Shows Disc Type, Capacity, Recording Speed. |
| Eject DVD when done | Ejects the disc at the end. |
| Burn Engine... (ini) | Choice of "PixByte FoxBurner", "Nero Burning 6.0 API", "Womble embedded burn engine". Not explained in the help. |
| Burn, Abort, Close | Aborting makes the disc or image unreadable (warning in the interface text). |

Behaviour: if the disc is not empty, the tool asks before overwriting it. Rewritable discs can be erased or formatted (status texts "Erasing DVD...", "Formatting DVD+RW..."). An ISO file cannot be "burned" to another ISO file.

### 15.11 DirectShow Filter Setup

Only in the interface text. A dialog with a list of entries of the types "Splitter Filter", "Audio Decoder Filter", "Video Decoder Filter", a file path, filter information, and the buttons Add, Del, Default. It lets the user decide which external Windows decoders are used for which file. Not explained in the help.

### 15.12 Check for Updates

Connects to the maker's server, shows whether a newer version exists and the list of changes, downloads the update files, and installs them at the next start. Can run automatically at every start (option).

---

## 16. Options

Opened with Tools > Options... or F10. Pages: General, Timeline, Monitor, Preview, AV-Sync, KeyMap, Export, DVD.

### 16.1 General

| Setting | Meaning |
|---|---|
| Display file name extension on large icons | The Project Manager shows the file ending on each icon. |
| Open the Title Editor when double click a Title clip | On (default): double click opens the title for editing. Off: it plays in the Input Monitor. |
| Use only the title bar to move the window | On (default): windows move only by their title bar. Off: also by dragging any unused area. |
| Stop the tool tips | Turns the small help labels off. |
| Play a short sound at the completion of an export job | Sound signal when an export ends. |
| Start MBS file scanning automatically | Opens and starts the MBS Scanner when a multi-segment file is loaded. |
| Check the Web for software updates automatically | Looks for updates at every start, in the background. |
| Maximum number of files listed in the Input menu | Length of the "Recently Loaded Files" list. |
| Language (need restart): | Interface language. The program restarts itself after a second or two. |
| Default Media Files Folder: PROJECT, VIDEO, AUDIO, IMAGE, TITLE (ini) | A default folder per kind of file. Not explained in the help. |

### 16.2 Timeline

| Setting | Meaning |
|---|---|
| Reload the last project at start | Opens the last project at every start. |
| Display images in the Input monitor when stretching clips | Shows the edge frames in the Input Monitor while a clip edge is dragged. If off, hold Space while dragging to get the same. |
| No video clips on the title (2nd) track | The title track refuses video clips; a video clip with sound is treated there as an audio clip. |
| Image length: | Default length of image clips. With "Fill gap" checked, an image dropped into a gap takes the length of the gap. |
| Title length: | Default length of title clips (5 seconds at first). |
| Transition length: | Starting length of new transitions. |
| Step size: | The five step sizes of the Step control ("Step I" to "Step IIIII"). |

Default values other than the title length are not stated in the help.

### 16.3 Monitor

| Setting | Meaning |
|---|---|
| Start playing when a new clip is opened in the Input monitor | Auto-play. |
| Full screen mode when the monitor window is maximized | Maximising the window gives full screen. |
| Maintain the segment marks in the Input Monitor | Marks are not reset when another clip is loaded. |
| Continue play when the monitor is closed | Play goes on when the window is closed or minimised. |
| Save the Input Monitor state at exit, and restore it at next start | Remembers the loaded file and state. |
| Image display colors in the Input Monitor | Colour depth of the display. 24 bit (true colour) uses more processor power. |
| Snapshot Image file name | "Use consecutive integer" or "Use time code"; plus a name base (default "Snapshot"; ini: "Use fixed file name prefix"). |
| Background color of the video display window (ini) | "Dark grey" or "Black". |
| De-Interlace field display order (ini) | "Top field first" or "Bottom field first". |
| Search distance for blank fades (ini) | "Minimum distance", "Maximum distance". |

The last three appear in the interface text of the options but are not described in the help; on which page they sit is not confirmed.

### 16.4 Preview

| Setting | Meaning |
|---|---|
| Automatically hide the player control when monitor is in full screen mode | The control bar disappears after a few seconds without mouse movement. |
| Suggested Image Size for Display (group, ini) | How large the decoder makes the picture for preview: |
| - Automatic - switch the decoded image size to fit the size of monitor window | The program picks the size that looks good and costs least. |
| - Full - original coded picture size | Always full size. |
| - Half - decimated by 2 in both dimensions | Always half size. |
| - Quarter - reduced to 1/4 in both dimensions | Always quarter size. |
| Hardware Video Overlay Acceleration (group) | Which monitor may use the fast hardware display: |
| - Automatic control | Used whenever possible, Input Monitor first. |
| - Input Monitor Only | Only the Input Monitor. |
| - Output Monitor Only | Only the Output Monitor. |
| - Disable Overlay | Not used at all; also turns "Use YV12 Pixel Format" off. |
| - RGB Only | Plain display everywhere: slower but with the fewest hardware problems, and needed for screen captures and for comparing the two monitors. |
| Use YV12 Pixel Format | A special hardware display mode with better colour and speed on some hardware. |

### 16.5 AV-Sync

Background: some recordings have jumps in their time stamps (see section 19). For jumps in the audio time stamps the help describes three choices:

| Setting in the help | Meaning |
|---|---|
| Repeat previous audio frame | The last sound frame is repeated to fill the gap. |
| Insert silent audio frames | Silence is inserted to fill the gap. |
| Continuous play ignoring audio PTS jumps | The sound is played straight through; the time stamps are ignored. |

The interface text of version 5.0.1.112 words this page differently: "Handling audio PTS jumps are now all automatic", "Discard all PTS jumps", "Insert the last sound frame repeatedly", "Insert silent sound to fill the gap", "Set a limit to the insertion length (second):". So the page seems to have changed after the help was written.

### 16.6 KeyMap

Sets how far the arrow keys move in the monitors, alone and together with Ctrl and Shift. Fields from the interface text:

- "Input Monitor Video Seek Distance": Shift+Left/Right, Ctrl+Left/Right.
- "Output Monitor Video Seek Distance": Shift+Left/Right, Ctrl+Left/Right.
- "Both Monitor Video Seek Distance": Up/Down, Shift+Up/Down, Ctrl+Up/Down, Ctrl+Shift+Left/Right, Ctrl+Shift+Up/Down.
- For the Input Monitor the special values "P-only" and "I-only" exist (jump to the next P-frame or I-frame).

The default values are not stated in the help, apart from the defaults in the shortcut list (5% for Up/Down, 10% for Page Up/Page Down). Other shortcuts cannot be changed here.

### 16.7 Export

| Setting | Meaning |
|---|---|
| GOP Trim | Trim saving cuts at GOP boundaries instead of exact frames (section 5.2). |
| GOP size compliance for DVD recording | All exported files get GOPs no longer than DVD allows. Oversize GOPs are partly re-encoded. |
| Use CRC error protection | All exported MPEG-1 audio frames carry a CRC code. |
| Re-encode the whole audio if any part needs re-encoding | Avoids a possible click between copied and re-encoded sound. |
| Automatically save multiple audio streams for the video track | On by default. Extra audio streams of the video clips are copied to the output. |
| Preserve Field Order | On by default. Keeps the field order of film-based NTSC video. |
| No re-encoding for bit rate change over VBR files | Copies the video when only the peak bit rate setting was lowered. |
| Trim file name | "One of the four methods" for automatic trim file names. The interface text has: "Use consecutive integer", "Use time code", "Use starting and ending time code", "Use starting and length time code", "Use fixed file name prefix". Which four are on this page is not confirmed. |
| Trim Output Path (ini) | Default folder for trim files. |
| Video encoder / Audio encoder (ini labels) | Group titles on this page. |

### 16.8 DVD

| Setting | Meaning |
|---|---|
| Reload last project at start | The DVD Maker opens the last DVD project at start. |
| Stop play after jump chapter when previewing | Preview stops after a chapter jump. |
| Save the menu editing state when switching template | Keeps your design per template. |
| Allow export with nonstandard DVD format | Exports video outside the DVD standard without re-encoding (section 14.13). |
| Remove DVD menu prohibit option | Clears the flag that makes a player ignore buttons that have no meaning at that moment (for example fast forward in a menu). On by default. |
| No GOP size compliance modification to avoid video re-encoding | Leaves oversize GOPs as they are. Saves re-encoding and file size, but the player must accept it. |
| Limit video VOB's maximum instant bit rate (Kbit/s): | Keeps the momentary video bit rate under a limit so hardware players do not stall. Allowed values 6,000 to 9,800; default 9,800. The limit is lowered automatically when the audio needs more room (example: with uncompressed PCM sound at 1,536 Kbit/s the limit becomes about 8,544, because the DVD total is 10,080). Video that exceeds the limit is reduced; the help says this is rare and hardly visible. |
| The minimum chapter length (ini) | In seconds. Not explained in the help. |
| Open DVD Reader Tool automatically (ini) | Not explained in the help. |

---

## 17. Keyboard shortcuts

The tables give the keys as the help lists them. Where the interface text shows another key for the same command, it is noted.

### 17.1 Monitors

| Key | Action |
|---|---|
| F1 | Help |
| Ctrl + O | Open |
| Ctrl + X | Close |
| Ctrl + S | Trim |
| Ctrl + T | Trim Manager |
| Ctrl + E | Add to Clips |
| G | Add to Timeline |
| I | Set Mark In |
| O | Set Mark Out |
| X | Trim Cut |
| N | Trim Left |
| M | Trim Right |
| Del | Cut single frame |
| D / Space | Forward Play / Pause |
| A / Space | Reverse Play / Pause |
| S | Toggle between normal, P-only and I-only speed |
| Ctrl + 1 (or 1) | Normal speed, forward |
| Shift + 1 | Normal speed, reverse |
| Ctrl + 2 (or 2) | P-only fast speed, forward |
| Shift + 2 | P-only fast speed, reverse |
| Ctrl + 3 (or 3) | I-only fast speed, forward |
| Shift + 3 | I-only fast speed, reverse |
| Ctrl + 4 (or 4) | 1/5 of normal speed, forward |
| Shift + 4 | 1/5 of normal speed, reverse |
| Ctrl + 5 (or 5) | 1/2 of normal speed, forward |
| Shift + 5 | 1/2 of normal speed, reverse |
| Ctrl + 6 (or 6) | 2 times normal speed, forward |
| Shift + 6 | 2 times normal speed, reverse |
| Ctrl + 7 (or 7) | 4 times normal speed, forward |
| Shift + 7 | 4 times normal speed, reverse |
| Ctrl + 8 (or 8) | 8 times normal speed, forward |
| Shift + 8 | 8 times normal speed, reverse |
| Ctrl + 9 (or 9) | 16 times normal speed, forward |
| Shift + 9 | 16 times normal speed, reverse |
| Right Arrow, or mouse wheel down | Step Forward |
| Left Arrow, or mouse wheel up | Step Backward |
| Shift + Right Arrow (or wheel down) | Next P-frame |
| Shift + Left Arrow (or wheel up) | Previous P-frame |
| Ctrl + Right Arrow (or wheel down) | Next I-frame |
| Ctrl + Left Arrow (or wheel up) | Previous I-frame |
| Down Arrow | Jump Forward a predefined amount (5%) |
| Up Arrow | Jump Backward a predefined amount (5%) |
| Page Down | Jump Forward a predefined amount (10%) |
| Page Up | Jump Backward a predefined amount (10%) |
| Home | Jump to Home |
| End | Jump to End |
| [ | Jump to Mark In (the interface text shows { ) |
| ] | Jump to Mark Out (the interface text shows } ) |
| C | Clear Mark |
| Alt + T | Subtitle: Display |
| Alt + W | Subtitle: Swap the two subtitles vertically |
| Alt + Enter | Zoom Full Screen |
| Alt + 4 | Layout Size |
| Alt + 1 | Zoom 50% |
| Alt + 2 | Zoom 100% |
| Alt + 3 | Zoom 200% |
| Alt + 5 | Zoom 25% |
| Alt + L | Looping |
| Alt + S | Play Segment |
| Alt + O | Original Image Size |
| Alt + I | Deinterlace Image |
| Alt + F (ini only) | Field Display Mode (Top Field First) |
| Shift + Alt + F (ini only) | Field Display Mode (Bottom Field First) |
| Ctrl + M | Audio Mute |
| Ctrl + I | Audio Default |
| Ctrl + L | Audio Mute Left |
| Ctrl + R | Audio Mute Right |
| Ctrl + Y | Audio Duplicate Left (see note) |
| Ctrl + U | Audio Duplicate Right |
| Ctrl + J | Audio Combine Left |
| Ctrl + K | Audio Combine Right |
| Ctrl + H | Audio Shift |
| Ctrl + F | Find Next Blank Fade |
| F2 | Bookmark Add |
| F3 | Bookmark Browser |
| F4 | Save Image As |
| F5 | Snapshot |
| Ctrl + Z | Undo |
| Ctrl + Y | Redo (see note) |
| Ctrl + P | Properties |
| Alt + F4 (ini only) | Exit |
| F10 | Options (Monitor page) |

Notes:

- The help writes the speed keys as "[Ctrl +] 1 (shift + 1)" and adds that Ctrl+1, Ctrl+2 and so on "were the only available keyboard shortcuts for forward speed control in early versions". So the plain number keys seem to work for forward speed as well. The Tips mention only Ctrl+1 to Ctrl+9 and Shift+1 to Shift+9.
- The help lists Ctrl + Y twice: for "Audio Duplicate Left" and for "Redo". Which one really applies is not stated.
- The mouse wheel is listed for frame, P-frame and I-frame steps; the help does not say whether Shift and Ctrl must be held with the wheel.

Audio Shift window:

| Key | Action |
|---|---|
| Mouse wheel | Change the shift by 10 |
| Left / Right Arrow | Change the shift by 100 |
| Up / Down Arrow | Change the shift by 200 |
| Delete | Clear the shift |
| Home / End | Jump to the two ends of the range |

Bookmark window (interface text only):

| Key | Action |
|---|---|
| Ctrl + O | Load bookmark list... |
| Ctrl + S | Save bookmark list... |
| Del | Delete |
| Ctrl + X | Delete All |
| Ctrl + A | Select All |
| Ctrl + E | Enable All |
| Ctrl + C | Check/Clear Selected |
| Ctrl + R | Merge Unchecked Bookmarks |
| Ctrl + Q | Merge Checked Bookmarks |
| Ctrl + D | Cut Unchecked Bookmark Segments |
| Ctrl + W | Save Checked Bookmark Segments... |
| T | Add Checked Bookmark Segments to Timeline |
| S | Stop Player / Start Player |
| D | Jump and Play Forward |
| A | Jump and Play Reverse |
| I | Set Mark In |
| O | Set Mark Out |
| G | Add Marked Segment to Timeline |
| X | Cut Mark Segment |
| Z | Cut One Bookmark |

### 17.2 Timeline

| Key | Action |
|---|---|
| F1 | Help |
| Ctrl + N | New |
| Ctrl + O | Open |
| Ctrl + S | Save |
| Ctrl + Shift + S | Save As |
| E | Export |
| Shift + D | DVD Export |
| Ctrl + X | Cut |
| Ctrl + C | Copy |
| Ctrl + V | Paste |
| Ctrl + Q | Split |
| Del | Delete |
| Shift + Del (ini only) | Shifted Delete |
| Alt + D | Disable / Enable Clips |
| Alt + L | Lock / Unlock Clips |
| Ctrl + Z | Undo |
| Ctrl + Shift + E | Redo (the button tip in the interface text says Ctrl+Y) |
| Shift + L | Trim Left |
| Shift + R | Trim Right |
| Ctrl + Shift + L | Delete Left |
| Ctrl + Shift + R | Delete Right |
| Spacebar | Play / Pause |
| D / Space | Play Forward / Pause |
| A / Space | Play Reverse / Pause |
| Alt + R | Set / Clear Video Reverse |
| Alt + I | Deinterlace Image |
| Alt + V (ini only) | Turn Off video / Turn On Video |
| + | Zoom In (interface text: Numpad +) |
| - | Zoom Out (interface text: Numpad -) |
| Numpad * | Best Fit (Timeline Scale). A tip adds that the "8" key also works. |
| W (ini only) | Best Fit Workarea |
| F (ini only) | Best Fit Workarea to Selected Clips |
| T (ini only) | Trim Clip Outside Workarea |
| Ctrl + Numpad + | Max Zoom In |
| Ctrl + Numpad - | Max Zoom Out |
| BackSpace | Previous Scale |
| Tab | Jump to Next Clip Edge |
| Shift + Tab | Jump to Previous Clip Edge |
| Insert | Change Step Size |
| Left | Step Forward (as printed in the help; see note) |
| Right | Step Backward (as printed in the help; see note) |
| Down Arrow Key / Page Down | Scroll Timeline to Left |
| Up Arrow Key / Page Up | Scroll Timeline to Right |
| I | Set Mark In |
| O | Set Mark Out |
| [ | Jump to Mark In |
| ] | Jump to Mark Out |
| Home | Jump to Home |
| End | Jump to End |
| Ctrl + click | Set Mark In at the clicked place |
| Shift + click | Set Mark Out at the clicked place |
| M | Set / Clear Marker |
| Alt + M | Clear all marker |
| N | Add markers at the beginning for all video clips |
| Ctrl + Tab | Jump to Next Marker |
| Ctrl + Shift + Tab | Jump to Previous Marker |
| Ctrl + W | Audio Volume Control |
| Ctrl + M | Audio Mute |
| Ctrl + I | Audio Default |
| Ctrl + L | Audio Mute Left |
| Ctrl + R | Audio Mute Right |
| Ctrl + Y | Audio Duplicate Left |
| Ctrl + U | Audio Duplicate Right |
| Ctrl + J | Audio Combine Left |
| Ctrl + K | Audio Combine Right (the interface text uses Ctrl+K for View/Hide Audio Peaks) |
| Ctrl + D | Audio Edit Sound Volume (Sound Line Editor) |
| Ctrl + P | View / Hide Audio Peaks (the interface text uses Ctrl+P for Properties) |
| Alt + P | Audio Peaks Display control |
| Alt + N | Normalize... |
| Alt + F | Fade... |
| Alt + A | Add Default Fades |
| Ctrl + F | Location & Duration... (the interface text uses Ctrl+F for Filter...) |
| Ctrl + B | Begin & End... |
| Ctrl + E | Add to Clips |
| Ctrl + T (ini only) | Edit Title |
| Ctrl + G (ini only) | Fill Gap |
| Ctrl + A | Select All |
| Space + mouse click | Select Next All: the clicked clip and all later clips on the same track |
| Ctrl + drop of a .wbp | Add the project as a clip instead of opening it |
| Ctrl + drag of a video clip to an audio track | Copy its sound there |
| Space + drag between two selected clips | Two-clip trim with both edge frames shown |
| Numpad 1~7 | Preview forward |
| Ctrl + Numpad 1~7 | Preview backward |
| F10 | Options (Timeline page) |

Note: the help prints "Step Forward = Left" and "Step Backward = Right". This looks like a mix-up in the help but is given here as printed.

Export window:

| Key | Action |
|---|---|
| Ctrl + X | Reset the export window (unload the project) |
| Ctrl + V | Batch list: Apply |
| Ctrl + P | Batch list: Apply to All |
| Ctrl + A | Batch list: Select All |

Title Editor (interface text):

| Key | Action |
|---|---|
| W | Bring forward |
| A | Bring to front |
| S | Send backward |
| D | Send to back |
| Ctrl + A | Select All |

DVD Maker (interface text, plus F5 and Alt from the help):

| Key | Action |
|---|---|
| Ctrl + N / Ctrl + O / Ctrl + S | New / Open / Save |
| Ctrl + Z / Ctrl + Y | Undo / Redo |
| Ctrl + X / Ctrl + C / Ctrl + V | Cut / Copy / Paste |
| Del | Delete |
| F2 | Edit label |
| Ctrl + A | Select All |
| Shift + Up / Shift + Down | Move page up / down |
| M | Add Chapter |
| Ctrl + M | Delete Chapter |
| PageUp / PageDown | Previous Chapter / Next Chapter |
| I / O | Mark in / Mark out (motion menu, trimming) |
| Ctrl + Left / Right / Up / Down | Align left / right / top / bottom |
| Ctrl + E | Align vertical center |
| Ctrl + H | Align Center horizontal |
| Alt + Down | Space Down |
| Alt + Right | Space Across |
| Ctrl + F9 | Center horizontal |
| Shift + F9 | Center vertical |
| F5 | Reload a background picture changed outside the program |
| Alt while dropping files | One title per file |

Program-wide:

| Key | Action |
|---|---|
| F1 | Help for the window in focus |
| F10 | Options, at the page for the window in focus |
| F8 (ini only) | Reset Layout |
| Ctrl + F8 (ini only) | Project Manager: Open folder |

### 17.3 ShuttlePro mapping

The help has a page "ShuttlePro Mapping". It does not contain a mapping table. It says only that owners of the ShuttlePro editing controller can download a reference map file for "ShuttlePro 2.0", named shuttlepro_keymap_for_mvw.zip, from the maker's web site. The content of that file is not in the sources, so the mapping itself is not stated in the help.

---

## 18. Layout handling

- A layout is the arrangement of the component windows on the screen.
- The Component Layout menu offers ready-made layouts and the user's own layouts (section 3.3).
- In a ready-made layout (except "Resizable") the windows are "bound": they act as one block, and the toolbar buttons for those windows are disabled.
- "Unbind Windows" frees them. Then each window can be moved, hidden and shown by itself with its toolbar button.
- "Bind Windows" glues the present arrangement together again.
- Own layout: unbind, arrange the windows you want, bind, "Save User Layout...", type a name, press Add. The interface text shows a question "Overwrite the saved layout?" when the name exists.
- A window that has ended up outside the screen is brought back with "Clear All" from the toolbar's context menu (or from the program's entry in the system task bar). This also resets all options, so save the timeline project and DVD project first.
- "Reset Taskbar" puts the toolbar back to the upper right corner.
- Monitors have their own size commands (layout size, 25% to 200%, full screen).
- The Timeline's "A" toggle hides or shows its time code box and toolbox.
- Option "Use only the title bar to move the window".

---

## 19. Limits and known behaviours

### 19.1 Time stamp jumps (PTS jumps)

- A PTS is the time stamp that tells a player when to show a picture or play a piece of sound.
- Many hardware and software recorders drop video frames when they cannot keep up. They then let the video time stamps jump ahead while the sound stays continuous.
- Video jumps are handled by repeating the previous picture for the missing ones. A viewer may not notice.
- Audio jumps are harder. Often the jump is a data error and the sound is in fact continuous; then it should be ignored. Sometimes sound frames were really dropped; then the gap should be filled with sound of the same length to keep picture and sound together. The AV-Sync options choose how (section 16.5).
- Time stamps may start at any value in a file. Each file is treated as its own time base. When files are joined, the output gets new continuous time stamps, and the jumps that were inside each source are kept.

### 19.2 VRO files, DVD recorder files, multi-segment files

- The editor assumes that an MPEG file is one continuous stream. A file with several time bases is really several files packed into one, and is not handled well.
- This is typical for .vro and DVD-R/W (.rec) files from DVD video recorders, because each recording, possibly with different quality settings, is written into the same file. Camcorders with built-in MPEG recording do the same. Recorders also add private data that only that hardware understands.
- When such a file is loaded, the editor does a quick scan to see whether it is continuous. If the quick scan fails, the first sign is a total length much shorter than the real film.
- Cure: the MBS Scanner (sections 5.5 and 15.5).
- Advice in the help: record a programme in one go and edit on the computer, not on the recorder, because editing on the recorder creates more segments.

### 19.3 DVD and VOB files

- A .vob file is an MPEG file with extra DVD data (chapter positions and more). When it is edited, that data is no longer valid and is dropped. Caption text stored as "user data" is kept.
- So there is no VOB format for saving. To get a playable DVD again, the result must go through DVD authoring (the DVD Maker).
- A DVD stores one film in pieces of 1 GB. If the pieces are loaded as separate clips one after the other, up to one GOP of picture (about half a second) and up to two sound frames (about 50 to 60 milliseconds) can be lost at each join, and picture and sound can drift apart. Load the film as one stream instead: with the DVD Reader, or with an .mbs file that lists the pieces.
- A VOB copied straight from a disc can also contain several time bases; use the MBS Scanner.
- Copy-protected DVDs cannot be opened.
- MPEG files saved by the editor are accepted unchanged by most DVD authoring programs, according to the help.

### 19.4 Time code display

- The time code is shown as hours:minutes:seconds:frames.
- Sometimes the last separator is a semicolon, as in 0:36:21;15. This is "drop frame" time code, used for 29.97 frames per second video. Drop frame counting skips the frame numbers :00 and :01 at the start of every minute, except every tenth minute, so that the displayed time follows the real clock. With a colon, as in 0:36:19:08, the count is "non drop frame".
- Because of this, two files with the same number of frames can show different end time codes, and a frame number can seem to be missing or repeated when stepping.
- Which display is used depends on the file. The Timeline ruler menu has "Drop Frame Time Code" (interface text). The help does not explain exactly when each form is chosen.
- The Length display of the monitors shows hours, minutes and seconds only.

### 19.5 The two monitors can show different colours

- The fast hardware display (YUV overlay) can be used by only one window at a time. The monitor that has it looks better; the other one shows converted colours.
- The exported file matches the source, not the weaker-looking monitor.
- The first monitor to ask gets the overlay, unless the Preview options say otherwise.
- With some graphics hardware the "YV12" mode gives a black picture; then choose "RGB Only".
- Use "RGB Only" to compare picture quality between the two monitors or to capture the screen.

### 19.6 What cannot be done with AC-3

See section 11.8. In short: the DVD edition can encode AC-3, so there is no editing limit there. The non-DVD edition can only copy, cut and silence AC-3; any sound change removes the AC-3 choice from the export and leaves two-channel formats.

### 19.7 Other limits and behaviours

| Topic | Fact |
|---|---|
| Video tracks | One video track only. |
| Clips per track | 512. |
| Trim saving | Only for MPEG files the program decodes itself. |
| GOP Trim | Fast and robust but not frame accurate; always includes both marked frames. |
| AVI input | Needs an external decoder; no native codec. DV only Type-2. Motion JPEG without sound. |
| MP3 | Variable bit rate MP3 is not supported. |
| Other formats (wmv, asf, rm, mov, mp4 and so on) | Opened through external decoders or the internal MP4 decoder. Messages in the interface text suggest installing extra decoder packs when a file does not open. |
| Demuxed files | Lose their common timing; lengths can differ. |
| Missing media | A project stores only file names. Moved, renamed or deleted files show a red cross or red X. "Find the File..." repairs the link. A DVD project with missing files does not open. |
| Removing from lists | Removing an item from the Project Manager never deletes the file. |
| Titles on TV | Keep text away from the outer 10 to 14% of the picture. DVD menus: keep about 20 pixels free on every side. |
| Title shadows | Only for graphics, and for text entered as a graphic. |
| Grouped clips | Cannot take transitions. |
| Fast speeds | No sound in reverse, below 1/2 or above 2 times, or in P-only and I-only play. |
| Subtitle list | Can be empty until the first subtitle has been reached. |
| Nested projects | Can make playback very slow. |
| Re-encoded PAL DVD video | In rare cases comes out garbled; the "Disable MainConcept MPEG-2 video encoder" box is the workaround. |
| Constant bit rate | Adds padding; files can become much larger. |
| GOP resizing for DVD | Makes the file slightly larger because extra I-frames are added. |
| DVD chapters | At most 99 per title; a minimum length applies. |
| DVD titles | At most 99. |
| DVD menu buttons | At most 36 per page (18 in 16:9 mode). |
| DVD menu music | At most 10 minutes. |
| DVD button frames | Only 32-bit PNG or TGA with the fixed mask colour. |
| DVD bit rate | Total 10,080 Kbit/s, video at most 9,800 Kbit/s. |
| Hidden menu buttons | Not exported. |
| Menu pages without a link to them | Cannot be reached on a player. |
| AVI output | Has a maximum file size; larger output is cut off. |
| PSP output | Needs the special file names and folders. |
| Fitting a DVD to a disc | No built-in function; an outside program is recommended. |
| Subtitle editing | Not part of this program. The help points to a separate product, "Womble EasySub DVD Subtitle Editor". |
| Help vs. program | The help is for 5.0.1.111 and in places describes older behaviour (for example the AV-Sync page and some shortcuts). |

---

## 20. Not relevant on a Mac today

Listed only; the owner decides.

Licence and vendor matters:

- Licence key entry (the program calls the key "PSN"), the evaluation period, the "Buy Now..." and "Enter License Key..." menu entries, "Upgrade...", the "Lite"/"Demo" version limits.
- Automatic and manual update from the Womble web server.
- Links to the maker's web site, e-mail support, user-supplied language files.
- The advertisement page for "Womble EasySub DVD Subtitle Editor".
- The FAQ entry comparing the program with MPEG2VCR, and the one comparing the DVD and non-DVD editions.

Windows technology:

- "Video for Windows" (VFW) codecs for reading and writing AVI.
- "DirectShow" filters and the "DirectShow Filter Setup" tool; advice to install "ffdshow" or RealMedia decoder packs.
- The VFAPI driver that lets other Windows encoders (TMPGEnc) open .wbp projects.
- Hardware "YUV overlay", "YV12 pixel format", "RGB Only" and DirectDraw display settings.
- "Image display colors" (colour depth of the display), 8-bit displays.
- Windows Explorer drag and drop wording, the Windows task bar, administrator rights for installing updates and for burning.
- The "Magic Cube" form of the toolbar and the "Use only the title bar to move the window" option.
- "Shutdown on finish" / "Shutdown on completion".
- System requirements (Windows 2000 and later, 500 MHz processor and so on).
- The HTML Help system and context help with F1 in its Windows form.

Devices and formats of that time:

- Apple iPod and Sony PSP presets, the PSP file name and folder rules, the .THM thumbnail, syncing with iTunes.
- Xvid as MPEG-4 video codec.
- VCD and SVCD formats and templates.
- RealMedia (.rm, .rmvb, .ra), Windows Media (.wmv, .asf, .wma), .wmf and .ico pictures.
- BeyondTV .chapters.xml and ReplayTV .evt files.
- VRO and .rec files from DVD recorders; camcorders with built-in MPEG recorders.
- The ShuttlePro controller key map.
- DVD burning engines: Nero Burning ROM API, PixByte FoxBurner; burning to physical DVD discs in general; DVD+RW formatting and erasing.
- Outside tools named in the help: DVD Decrypter, DVD SmartRipper, DVD Shrink, WinDVD, PowerDVD, TMPGEnc.
- The MainConcept MPEG-2 encoder and the "Test Encoder" workaround; the Dolby AC-3 licence remarks.
- NTSC and PAL as television systems, the "safe TV area", overscan margins, interlace and field order settings (these still matter for old recordings and DVDs, but not for modern screens).
- Interface languages supplied as .ini files.

---

## Appendix: points where the sources are unclear, contradictory or silent

1. Output Monitor menu: the help says only "the same but fewer entries"; the list is not given.
2. Exact order of items in the Tools, Layout and Help menus, and of the toolbar buttons, is not given.
3. Ready-made layouts (Maximum, Minimum, Output, Input, TwoTimeline, Export, Resizable): names only; content not described.
4. Shortcut conflicts: Ctrl+Y (Redo and Audio Duplicate Left in the monitors); Timeline Redo (Ctrl+Shift+E in the help, Ctrl+Y on the button tip); Ctrl+P (View/Hide Audio Peaks in the help, Properties in the interface text); Ctrl+K (Audio Combine Right in the help, audio peaks in the interface text); Ctrl+F (Location & Duration in the help, Filter... in the interface text); Timeline Left/Right arrows printed the wrong way round; [ ] against { }.
5. A tip names "Properties (Ctrl+Z)"; the help and interface text say Ctrl+P.
6. Bookmark menu: the help heads one entry "Save Unchecked Bookmark Segments" but describes saving the checked ones; the interface text says "Save Checked Bookmark Segments...".
7. Two-subtitle placement: the help sentence for a first text near the top also says "above"; "below" seems meant.
8. Zoom sub-menu: the help lists "50%" twice and leaves out Full Screen, which the shortcut list has.
9. Export video: frame rate list, picture size limits, bit rate limits, GOP ranges, search distances, PAR list and the choices of "Algorithm" are not given. The meaning of GOP value M is worded oddly in the help.
10. Export audio: the "five audio encoder formats" and the DVD Maker's "three audio encoder formats" are not listed; sample rate and bit rate lists are not given.
11. Contents of the VCD NTSC/PAL and DVD NTSC/PAL templates are not given.
12. MP4 export: codec lists, picture sizes, bit rates and the real values of the iPod and PSP presets are not given.
13. What exactly is re-encoded at a frame-accurate cut inside a GOP is not described; nor is it said in plain words that filters, speed change and reverse cause re-encoding.
14. Many items exist only in the interface text without explanation: "Fill Gap", "Fast Preview", "Turn Off video", "Inverse Telecine", "Preserve AC-3 audio", "Key Frame", "Cut One Bookmark", "Trim Clip...", "Convert Clip Format", "Open folder", "I-Frame Only Editing", "Separate / Multiplexed", transport stream "Program Number / PID / PMT", "Burn Engine...", "Burn Speed", "Extract VOB file...", .wcl chapter lists, the DVD subtitle colour window, DVD menu timeout and duration, page-settings copy and paste, "Magic Cube", "DirectShow Filter Setup".
15. AV-Sync page: the help and the interface text describe different sets of choices.
16. "Trim file name": the help says four methods; the interface text holds five candidate strings.
17. Filter settings: the interface text lists setting names but not which filter each belongs to; value ranges are not given.
18. Transition settings: style lists exist in the interface text, but which list belongs to which transition is not stated. Four transition names are in the interface text but not in the help list, and "Disport" / "Distort" differ.
19. ShuttlePro mapping: only a download link; no table.
20. Audio Shift: unit ("millisecond") only from the interface text; range not given.
21. Maximum clips per project, maximum AVI size, minimum DVD chapter length, undo depth: numbers not given.
22. The Trim Manager has no help page of its own; its description is pieced together from mentions and interface text.
23. The Tools chapter of the help lists "MP4 Exporter" but has no page for it; the MPEG-4 chapter covers it.
24. Snapshot: the help says 24-bit bitmap; the interface text has an "Image Format" setting whose choices are not given.
25. Preview forward/backward with Numpad 1~7: the speed for each number is not given.
