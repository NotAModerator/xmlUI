--xmlUI v1.0.0
local key, f3 = keybinds:fromVanilla("figura.config.action_wheel_button"), keybinds:newKeybind("f3", "key.keyboard.f3")
local gui = models:newPart("gui")
	:light(15)
	:setParentType("Gui")
	:visible(false)
	
local api, actions, elementTypes, elements = {}, {}, {}, {}

local function cloneTable(tbl)
	local _tbl = {}
	for k, v in pairs(tbl) do _tbl[k] = v end
	return _tbl
end
	
local function getChildElements(part)
	local tbl = {}
	for _, v in pairs(part:getChildren()) do 
		table.insert(tbl, elements[v:getName()]) 
	end
	table.sort(tbl, function(a, b) return a.idx < b.idx end)
	return tbl
end
	
local function getActualPos(part, pos)
	local parent, _pos = part:getParent(), pos or part:getPos()
	if parent then
		_pos = _pos:add(parent:getPos())
		getActualPos(parent, _pos)
	end
	return _pos
end

local function createElement(name, attr, _part, priority, idx)
	local uuid = client:intUUIDToString(client:generateUUID())
	local part = (_part or gui):newPart(uuid)
	local elem = elementTypes[name]
	if elem then
		elements[uuid] = {
			part = part,
			vars = cloneTable(elem.vars),
			render = elem.render,
			input = elem.input,
			priority = priority,
			idx = tonumber(idx)
		}
		elements[uuid].vars.attr = attr
		elem.init(part, elements[uuid].vars, actions)
		return part
	end
end

function api.addElementType(name, vars, init, render, input)
	elementTypes[name] = {
		vars = vars,
		init = init,
		render = render,
		input = input
	}
end

function api.addAction(id, func) actions[id] = func end

function api.renderXML(xml, parent, priority)
	local _parent, _priority = parent or gui, priority or 1
	for k, v in pairs(xml) do
		local part = createElement(v.name, v.attr, _parent, _priority, k:match("[%d]+$"))
		api.renderXML(v.chld, part, _priority + 1)
	end
	return elements
end

local toggled, scrollDelta, mouseAction = false, 0, 0
key:onPress(function() 
	if not f3:isPressed() then toggled = not toggled end
	gui:visible(toggled)
	host:setUnlockCursor(toggled)
	renderer:setRenderCrosshair(toggled)
	return not f3:isPressed()
end)

function events.mouse_scroll(delta)
	scrollDelta = toggled and delta
	return toggled
end

function events.mouse_press(_, action)
	mouseAction = toggled and action
	return toggled
end

function events.render(delta)
	if not toggled then return end
	local mousePos = client:getMousePos() / client:getGuiScale()
	local max, focused = 0
	for k, e in pairs(elements) do
		local parent = elements[e.part:getParent():getName()]
		local isFocused = e.render(getActualPos(e.part).xy * -1,
			mouseAction, 
			mousePos, 
			scrollDelta or 0,
			e.part,
			parent,
			getChildElements(e.part),
			e.vars,
			delta
		)
		if e.priority > max and isFocused then max, focused = e.priority, e end
	end
	if focused and focused.input then
		focused.input(getActualPos(focused.part).xy * -1,
			mouseAction, 
			mousePos, 
			scrollDelta or 0,
			focused.vars,
			delta
		)
	end
	if mouseAction and mouseAction < 1 then mouseAction = nil end
	scrollDelta = 0
end

return api