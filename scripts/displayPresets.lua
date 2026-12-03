---@diagnostic disable: lowercase-global
---@diagnostic disable: undefined-global

local red = 1
local green = 2
local blue = 3 

function displayPresets()

    local i = 0
    local x = 40 -- size of the buttons
    local y = x * 1.5 -- spacing

    for k, v in ipairs(colorPreset) do
        if i % 3 == 0 then
            UiTranslate(-3 * y, y)
        end

        UiColor(unpack(v))

        UiRect(x, x)

        if UiBlankButton(x,x) then
            slider_state[red] = v[red] * 255
            slider_state[green] = v[green] * 255
            slider_state[blue] = v[blue] * 255
        end

        UiTranslate(y, 0)

        i = i + 1
    end
end