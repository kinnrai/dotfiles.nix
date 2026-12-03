local M = {}
local defaultWidth = 0.7
local defaultHeight = 0.7

-- Width and height are fractions of the screen's usable area.
-- Duration is in seconds and defaults to hs.window.animationDuration.
function M.center(id, width, height, duration)
    local window
    if id == nil then
        window = hs.window.focusedWindow()
    else
        window = hs.window.get(id)
    end
    if not window then return end

    if width == nil then width = defaultWidth end
    if height == nil then height = defaultHeight end
    assert(
        type(width) == "number" and width > 0 and width <= 1
            and type(height) == "number" and height > 0 and height <= 1,
        "width and height must be numbers in (0, 1]"
    )

    local x = (1 - width) / 2
    local y = (1 - height) / 2

    window:moveToUnit({ x, y, width, height }, duration)
end

return M
