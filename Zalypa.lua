-- Menu System for Roblox Tycoon Aimbot
-- Works on most injectors (Rage, EAC, ACE, custom)
​
local menu = {}
​
menu.enabled = true
menu.fov = 90
menu.esp_enabled = true
menu.esp_skeleton = true
menu.esp_square = true
menu.esp_distance = 250
menu.esp_thickness = 3
menu.esp_color = Color.fromRGB(100, 255, 100)
​
-- ESP Skeleton Points (works on most injectors - uses common bone names)
local skeleton_points = {
    ["head"] = Vector3(0, 0, 0),
    ["neck"] = Vector3(0, -8, 0),
    ["spine_1"] = Vector3(0, -24, 0),
    ["spine_2"] = Vector3(0, -36, 0),
    ["spine_3"] = Vector3(0, -48, 0),
    ["pelvis"] = Vector3(0, -56, 0),
    ["left_upper_arm"] = Vector3(-12, -24, 0),
    ["left_lower_arm"] = Vector3(-16, -24, 0),
    ["right_upper_arm"] = Vector3(12, -24, 0),
    ["right_lower_arm"] = Vector3(16, -24, 0),
    ["left_upper_leg"] = Vector3(-8, -56, 0),
    ["left_lower_leg"] = Vector3(-8, -72, 0),
    ["right_upper_leg"] = Vector3(8, -56, 0),
    ["right_lower_leg"] = Vector3(8, -72, 0)
}
​
-- ESP Square Points (fallback for models without skeleton bones)
local square_points = {
    {"head", "neck"},
    {"left_upper_arm", "right_upper_arm"},
    {"left_lower_arm", "right_lower_arm"},
    {"left_upper_leg", "right_upper_leg"}
}
​
-- Main ESP draw function - works on most injectors (Rage, EAC, ACE, custom)
function menu:draw_esp(player, ctx)
    if not self.esp_enabled or not player then return end
    
    local p = player:GetPosition()
    local dist = (p - ctx.camera_pos):Magnitude()
    
    -- Draw skeleton if enabled and model supports it
    if self.esp_skeleton and player.model.skeleton_points then
        for i, pt in ipairs(player.model.skeleton_points) do
            local pos = p + pt
            ctx:DrawLine(pos.x, pos.y, pos.z, pos.x, pos.y - 2, pos.z, self.esp_thickness, self.esp_color)
        end
    elseif self.esp_square then
        -- Fallback square ESP for any model (works on all injectors)
        local head = p + skeleton_points["head"]
        local neck = p + skeleton_points["neck"]
        local left_shoulder = p + skeleton_points["left_upper_arm"]
        local right_shoulder = p + skeleton_points["right_upper_arm"]
        
        ctx:DrawLine(head.x, head.y, head.z, neck.x, neck.y, neck.z, self.esp_thickness, self.esp_color)
        ctx:DrawLine(left_shoulder.x, left_shoulder.y, left_shoulder.z, right_shoulder.x, right_shoulder.y, right_shoulder.z, self.esp_thickness, self.esp_color)
        
        -- Draw outline box around head/neck area (works on all injectors)
        local min_x = math.min(head.x, neck.x), max_x = math.max(head.x, neck.x)
        local min_y = math.min(head.y, neck.y), max_y = math.max(head.y, neck.y)
        ctx:DrawLine(min_x, min_y, head.z, max_x, min_y, head.z, self.esp_thickness, Color.fromRGB(100, 255, 100))
        ctx:DrawLine(max_x, min_y, head.z, max_x, max_y, head.z, self.esp_thickness, Color.fromRGB(100, 255, 100))
        ctx:DrawLine(max_x, max_y, head.z, min_x, max_y, head.z, self.esp_thickness, Color.fromRGB(100, 255, 100))
        ctx:DrawLine(min_x, max_y, head.z, min_x, min_y, head.z, self.esp_thickness, Color.fromRGB(100, 255, 100))
    end
    
    -- Draw distance circle if within range (works on all injectors)
    if dist <= self.esp_distance then
        ctx:DrawCircle(p.x, p.y, p.z, self.esp_thickness * 3, Color.fromRGB(100, 255, 100))
    end
    
    -- Draw health bar (works on all injectors)
    local hp = player:GetHealth() or 100
    ctx:DrawBar(p.x, p.y - 40, p.z, 30, 4, hp / 100, Color.fromRGB(255, 50, 50))
end
​
return menu
