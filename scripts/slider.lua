---@diagnostic disable : undefined-global
---@diagnostic disable : lowercase-global

slider_state = slider_state or {}

function slider(minValue, maxValue, size, showValue, label, image, id)
    UiRect(size, 2)

    UiTranslate(-size/2, 0)

    slider_state[id] = UiSlider(image, "x", slider_state[id] or 0, 0, size)

    local value = minValue + (slider_state[id] / size) * (maxValue - minValue)

    UiTranslate(-25, 0)
    UiText(label)

    if showValue then
        UiTranslate(size +  65, 0)
        UiText(round(value, 2))
    end

    return value
end