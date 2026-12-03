---@diagnostic disable : undefined-global
---@diagnostic disable : lowercase-global
---@diagnostic disable : exp-in-action

#version 2

#include "scripts/round.lua"
#include "scripts/displayPresets.lua"
#include "scripts/colorPresets.lua"
#include "scripts/slider.lua"

local MENU_WIDTH = 400
local MENU_HEIGHT = 600

local slider_image = "media/slider.png"

local menu = false

-- DEFAULTS

local DEFAULT_R = 1
local DEFAULT_G = 0.698
local DEFAULT_B = 0.098
local DEFAULT_RADIUS = 0.15
local DEFAULT_D = 1
local DEFAULT_A = 1
local DEFAULT_DIST = 5


function client.init()
    slider_state[1], slider_red_value = DEFAULT_R * 255, DEFAULT_R
    slider_state[2], slider_green_value = DEFAULT_G * 255, DEFAULT_G
    slider_state[3], slider_blue_value = DEFAULT_B * 255, DEFAULT_B
    slider_state[4], slider_radius_value = DEFAULT_RADIUS * 255 / 2, DEFAULT_RADIUS
    slider_state[5], slider_dither_value = DEFAULT_D * 255, DEFAULT_D
    slider_state[6], slider_a_value = DEFAULT_A * 255, DEFAULT_A
    slider_state[7], slider_dist_value = 25.5, DEFAULT_DIST

    sfx = LoadLoop("snd/tools/spray-loop.ogg")
end

function client.tick(dt)
    local tool = GetString("game.player.tool")
    -- DebugPrint(tool)

    -- DebugPrint(slider_dist)
    -- DebugPrint(slider_dist/5)

    if tool == "rgb_spraycan" then
        SetToolTransform(Transform(Vec(0.2, -0.2, -.5)))

        if InputDown("usetool") and not menu then
            local maxDist = slider_dist_value

            local origin = GetCameraTransform().pos -- Position of the camera
            local cameraDirection = TransformToParentVec(GetCameraTransform(), Vec(0, 0, -1)) -- Direction the camera is facing
            local raycast, dist = QueryRaycast(origin, cameraDirection, maxDist) -- Raycast from the camera
            local hitPosition = VecAdd(origin, VecScale(cameraDirection, dist)) -- Position where the raycast hits

            local radius = slider_radius_value
            local r = slider_red_value
            local g = slider_green_value
            local b = slider_blue_value
            local a = slider_a_value
            local d = slider_dither_value

            -- DebugPrint(slider_a_value)
            -- DebugPrint(d)

            if raycast then
                ServerCall("server.mark", hitPosition, radius, r, g, b, a, d)
                PlayLoop(sfx, origin)
            end

        end

        if InputPressed("rmb") then
            menu = not menu
        end
        

        -- DebugPrint(menu)
    else
        menu = false
    end
end

function client.draw(dt)
    if menu then
        UiPush() -- Slider: red
            UiMakeInteractive()

            UiTranslate(UiCenter(), UiMiddle())
            UiAlign("center middle")
            UiFont("bold.ttf", 24)
            UiAlign("center middle")

            -- DebugPrint(menu)

            UiPush() -- COLOR PICKER
                UiTranslate(-750, 0)

                UiPush()
                    UiColor(0, 0, 0, 0.6)
                    
                    UiRect(MENU_WIDTH, MENU_HEIGHT)

                    UiPush() -- Text
                        UiTranslate(0, -(MENU_HEIGHT/2 + 30))
                        UiColor(1, 1, 1, 1)
                        -- UiText("Configuration")

                        UiPush() 
                            UiTranslate(0, 50)
                            UiText("Custom color")

                            UiTranslate(0, 40)

                            UiPush() -- Sliders
                                slider_red_value = slider(0, 1, 255, true, "R", slider_image, 1)
                            UiPop()

                            UiTranslate(0, 40)

                            UiPush()
                                slider_green_value = slider(0, 1, 255, true, "G", slider_image, 2)
                            UiPop()

                            UiTranslate(0, 40)

                            UiPush()
                                slider_blue_value = slider(0, 1, 255, true, "B", slider_image, 3)
                            UiPop()

                            UiPush() -- Color preview
                                UiTranslate(0, 50)
                                UiColor(slider_red_value, slider_green_value, slider_blue_value)

                                UiRect(300, 50)
                            UiPop()

                        UiPop()

                        UiPush()
                            UiTranslate(0, 260)
                            UiText("Presets")

                            UiPush()
                                UiTranslate(125, -15)
                                displayPresets()
                            UiPop()

                            UiTranslate(0, 200)

                            UiText("Radius: ")

                            UiTranslate(0, 20)
                            
                            UiPush() -- Slider: radius
                                slider_radius_value = slider(0, 2, 255, true, _, slider_image, 4)
                            UiPop()

                            UiTranslate(0, 20)

                            UiText("Dither: ")

                            UiTranslate(0, 20)

                            UiPush() -- Slider: dither
                                slider_dither_value = slider(0, 1, 255, true, _, slider_image, 5)
                            UiPop()

                            UiTranslate(0, 20)

                            UiText("Alpha: ")

                            UiTranslate(0, 20)

                            UiPush() -- Slider: a
                                slider_a_value = slider(0, 1, 255, true, _, slider_image, 6)
                            UiPop()

                            UiTranslate(0, 20)

                            UiText("Distance: ")

                            UiTranslate(0, 20)

                            UiPush() -- Slider: dist
                                slider_dist_value = slider(0, 50, 255, true, _, slider_image, 7)
                            UiPop()
                        UiPop()
                    UiPop()
                UiPop()
            UiPop()
        UiPop()
    end
end

function server.init()
    RegisterTool("rgb_spraycan", "RGB Spraycan", "prefab/tool/spraycan.xml")
    -- SetBool("game.tool.rgb_spraycan.enabled", true)
end

function server.tick(dt)
    SetToolEnabled("rgb_spraycan", true)
end

function server.mark(spot, radius, r, g, b, a, dither)
    PaintRGBA(spot, radius, r, g, b, a, dither)
end