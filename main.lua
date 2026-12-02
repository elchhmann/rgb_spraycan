---@diagnostic disable : undefined-global
---@diagnostic disable : lowercase-global
---@diagnostic disable : exp-in-action

#version 2

#include "scripts/round.lua"
#include "scripts/displayPresets.lua"
#include "scripts/colorPresets.lua"

local MENU_WIDTH = 400
local MENU_HEIGHT = 600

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
    slider_red, slider_red_value = DEFAULT_R * 255, DEFAULT_R
    slider_green, slider_green_value = DEFAULT_G * 255, DEFAULT_G
    slider_blue, slider_blue_value = DEFAULT_B * 255, DEFAULT_B
    slider_radius, slider_radius_value = DEFAULT_RADIUS * 255, DEFAULT_RADIUS
    slider_dither, slider_dither_value = DEFAULT_D * 255, DEFAULT_D
    slider_a, slider_a_value = DEFAULT_A * 255, DEFAULT_A
    slider_dist, slider_dist_value = 25.5, DEFAULT_DIST
end

function client.tick(dt)
    local tool = GetString("game.player.tool")
    -- DebugPrint(tool)

    -- DebugPrint(slider_dist)
    -- DebugPrint(slider_dist/5)

    if tool == "rgb_spraycan" then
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
            if raycast then
                ServerCall("server.mark", hitPosition, radius, r, g, b, a, d)
            end
        end

        if InputPressed("rmb") then
            menu = not menu
        end

        -- DebugPrint(menu)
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

                            UiPush() -- Slider: red
                                local slider_red_x_axis = 255

                                UiTranslate(0, 30)

                                UiRect(slider_red_x_axis, 2)

                                UiTranslate(-slider_red_x_axis/2, 0)

                                slider_red = UiSlider("media/slider.png", "x", slider_red, 0, slider_red_x_axis)
                                slider_red_value = slider_red / slider_red_x_axis

                                UiTranslate(-25, 0)
                                UiText("R")
                                UiTranslate(slider_red_x_axis + 50, 0)
                                UiText(round(slider_red_value, 2))
                            UiPop()

                            UiTranslate(0, 30)

                            UiPush() -- Slider: green
                                local slider_green_x_axis = 255

                                UiTranslate(0, 30)

                                UiRect(slider_green_x_axis, 2)

                                UiTranslate(-slider_green_x_axis/2, 0)

                                slider_green = UiSlider("media/slider.png", "x", slider_green, 0, slider_green_x_axis)
                                slider_green_value = slider_green / slider_green_x_axis

                                UiTranslate(-25, 0)
                                UiText("G")
                                UiTranslate(slider_green_x_axis + 50, 0)
                                UiText(round(slider_green_value, 2))
                            UiPop()

                            UiTranslate(0, 30)

                            UiPush() -- Slider: blue
                                local slider_blue_x_axis = 255

                                UiTranslate(0, 30)

                                UiRect(slider_blue_x_axis, 2)

                                UiTranslate(-slider_blue_x_axis/2, 0)

                                slider_blue = UiSlider("media/slider.png", "x", slider_blue, 0, slider_blue_x_axis)
                                slider_blue_value = slider_blue / slider_blue_x_axis

                                UiTranslate(-25, 0)
                                UiText("B")
                                UiTranslate(slider_blue_x_axis + 50, 0)
                                UiText(round(slider_blue_value, 2))
                            UiPop()

                            UiPush() -- Color preview

                                UiTranslate(0, 100)
                                UiColor(slider_red_value, slider_green_value, slider_blue_value)

                                UiRect(300, 80)
                            UiPop()

                        UiPop()

                        UiPush()
                            UiTranslate(0, 270)
                            UiText("Presets")

                            UiPush()
                                UiTranslate(125, -15)
                                displayPresets()
                            UiPop()

                            UiTranslate(0, 200)

                            UiText("Radius: ")
                            
                            UiPush() -- Slider: radius
                                local slider_radius_x_axis = 255

                                UiTranslate(0, 20)

                                UiRect(slider_radius_x_axis, 2)

                                UiTranslate(-slider_radius_x_axis/2, 0)

                                slider_radius = UiSlider("media/slider.png", "x", slider_radius, 0, slider_radius_x_axis)
                                slider_radius_value = slider_radius / slider_radius_x_axis

                                UiTranslate(slider_radius_x_axis + 50, 0)
                                UiText(round(slider_radius_value, 2))
                            UiPop()

                            UiTranslate(0, 40)

                            UiText("Dither: ")

                            UiPush() -- Slider: dither
                                local slider_dither_x_axis = 255

                                UiTranslate(0, 20)

                                UiRect(slider_dither_x_axis, 2)

                                UiTranslate(-slider_dither_x_axis/2, 0)

                                slider_dither = UiSlider("media/slider.png", "x", slider_dither, 0, slider_dither_x_axis)
                                slider_dither_value = slider_dither / slider_dither_x_axis

                                UiTranslate(slider_dither_x_axis + 50, 0)
                                UiText(round(slider_dither_value, 2))
                            UiPop()

                            UiTranslate(0, 40)

                            UiText("Alpha: ")

                            UiPush() -- Slider: a
                                local slider_a_x_axis = 255

                                UiTranslate(0, 20)

                                UiRect(slider_a_x_axis, 2)

                                UiTranslate(-slider_a_x_axis/2, 0)

                                slider_a = UiSlider("media/slider.png", "x", slider_a, 0, slider_a_x_axis)
                                slider_a_value = slider_a / slider_a_x_axis

                                UiTranslate(slider_a_x_axis + 50, 0)
                                UiText(round(slider_a_value, 2))
                            UiPop()

                            UiTranslate(0, 40)

                            UiText("Distance: ")

                            UiPush() -- Slider: a
                                local slider_dist_x_axis = 255

                                UiTranslate(0, 20)

                                UiRect(slider_dist_x_axis, 2)

                                UiTranslate(-slider_dist_x_axis/2, 0)

                                slider_dist = UiSlider("media/slider.png", "x", slider_dist, 0, slider_dist_x_axis)
                                slider_dist_value = slider_dist / slider_dist_x_axis * 50

                                UiTranslate(slider_dist_x_axis + 50, 0)
                                UiText(round(slider_dist_value, 2))
                            UiPop()

                        UiPop()
                    UiPop()
                UiPop()
            UiPop()
        UiPop()
    end
end

function server.init()
    RegisterTool("rgb_spraycan", "RGB Spraycan")
    SetBool("game.tool.rgb_spraycan.enabled", true, "/vox/lasergun.vox")
end

function server.tick(dt)

end

function server.mark(spot, radius, r, g, b, a, dither)
    PaintRGBA(spot, radius, r, g, b, a, dither)
end