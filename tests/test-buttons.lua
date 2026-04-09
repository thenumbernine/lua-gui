#!/usr/bin/env luajit
local cmdline = require 'ext.cmdline'(...)
local gl = require 'gl.setup'(cmdline.gl)
local App = require 'sdl.mouse'.apply(require 'gl.app'):subclass()
local GUI = require 'gui'

App.viewDist = 2
function App:initGL()
	self.gui = GUI{
		mouse = self.mouse,	-- orbit behavior makes a mouse
		drawImmediateMode = false,
	}

	self.text = require 'gui.widget.text'{
		gui = self.gui,
		text = 'testing',
		parent = self.gui.root,
		pos = {1,1},
	}

	self.button = require 'gui.widget'{
		gui = self.gui,
		text = 'clickme',
		parent = self.gui.root,
		pos = {1,2},
		size = {10,1},	-- TODO at the moment size is necessary for click region
		-- TODO make size determined by text size for text widgets ...
		onClick = function(menu, e, x, y)
			if self.mouse.leftClick then
				-- TODO implement this when you have a mouse that works, and deskpace to use it, and aren't surrounded by so much noise that you can't think
				print'got click'
			end
		end,
	}

	self.vx = .001
	self.vy = .001
end

function App:update()
	App.super.update(self)
	gl.glClear(gl.GL_COLOR_BUFFER_BIT)
	self.gui:update()
end

return App():run()
