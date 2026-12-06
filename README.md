# xmlUI v1.0
Completely customizable DOM-based UI for the Figura actionwheel.

# Installation

- 0: **THIS SCRIPT USES `xml.lua` AS A DEPENDENCY!!** Please install first before using this script. https://github.com/NotAModerator/figxml/blob/main/xml.lua
- 1: Download `xmlUI.lua` from this repository, and add it to your main avatar's folder.
- 2: In your main script, add `local xmlUI = require("xmlUI")`. (Recommended to include at the beginning of your script.)
- 3: From here, you can program in your own element types and structuring with relative ease; further explained in documentation
- 4: Once programmed, use your actionwheel key to enable the UI.
- 5: Enjoy!

> [!NOTE]
> This script is **advanced** and not designed with Figura beginners in mind. This only provides the tools necessary to build UI elements and does not define presets.

# Documentation

## api.addElementType(name, vars, init, render, input)
- `name`: Name of the element type.
- `vars`: Table containing variables that the element should use.
- `init`: Function that runs once the element is created.
  - `part`: ModelPart that the element is tied to.
  - `vars`: Table that's defined from `addElementType`.
  - `actions`: Table containing all registered actions. (See `addAction`)
- `render`: Function that runs every frame the UI is active. Can return a boolean.
  - `pos`: Absolute position of the element in respect to the `GUI` ParentType.
  - `action`: Action value from `events.mouse_press`.
  - `coords`: Coordinates of the mouse.
  - `scroll`: Scroll value from `events.mouse_scroll`.
  - `part`: ModelPart the element is tied to.
  - `parent`: The immediate parent of the element.
  - `children`: All immediate children of the element.
  - `vars`: Table that's defined from `addElementType`.
  - `delta`: Delta value from `events.render`.
- `input`: Function that only runs if `render` returns true, and has the uppermost input priority. Example usecase is filtering which scrollable elements should scroll.
  - `pos`: Absolute position of the element in respect to the `GUI` ParentType.
  - `action`: Action value from `events.mouse_press`.
  - `coords`: Coordinates of the mouse.
  - `scroll`: Scroll value from `events.mouse_scroll`.
  - `vars`: Table that's defined from `addElementType`.
  - `delta`: Delta value from `events.render`.

## api.addAction(name, func)
- `name`: Name of the action.
- `func`: Function of the action. Can be indexed and called from `render` and `input` in `addElementType`.
  - `...`: Any varargs.

## api.renderXML(xml)
- `xml`: XML file the script should read from.

> [!NOTE]
> - Each element's `vars` table includes an `attr` table that stores the attributes of that element; `key="value"` in XML.
> - Attributes are fully customizable, meaning you do not need to work within the constraints of predefined attributes.
> - The ordering of elements is based on which ones come first in the XML document.
> - Input priority is based on the highest-ordered element that the mouse is hovering over. This is based on what `render` returns.

# Example

Example of what this script can do (Not including element definitions):
```xml
<body>
	<div name="Cosmetic">
		<radio name="Outfits" onclick="setOutfit">
			<option name="Main" value="main.png"/>
			<option name="Tim" value="tim.png"/>
			<option name="Den e" value="deni.png"/>
		</radio>
		<slider name="Model Scale" min="0" max="12" value="1" onclick="scale"/>
	</div>
	<div name="Fun">
		<radio name="Sounds" onclick="playSound">
			<option name="whatsapp" value="whatsapp.ogg"/>
			<option name="pizza tower taunt" value="sfx_taunt.ogg"/>
			<option name="lario" value="lario-pizza-tower.ogg"/>
			<option name="usb disconnect" value="disconnect.ogg"/>
			<option name="sans" value="sans-voice.ogg"/>
			<option name="WEGA!!!!" value="hl2-stalker-scream.ogg"/>
		</radio>
		<button name="Toggle TTS" onclick="setTTS"/>
	</div>
	<div name="Utility/Debug"></div>
</body>
```
<img width="933" height="390" alt="image" src="https://github.com/user-attachments/assets/3bf6e945-529f-4304-a90e-0645150936c4" />
