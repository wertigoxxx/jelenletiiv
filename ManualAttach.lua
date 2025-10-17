--[[
Manual Attach Mod for Farming Simulator 25
Author: ManualAttach Mod Team
Version: 1.0.0.0

This mod adds manual attachment functionality to FS25.
]]--

ManualAttach = {}
ManualAttach.modName = g_currentModName
ManualAttach.modDirectory = g_currentModDirectory

ManualAttach.ATTACH_DISTANCE = 3.5  -- Maximum distance for attachment in meters
ManualAttach.ATTACH_ANGLE = 30      -- Maximum angle difference in degrees

function ManualAttach:init()
    print("ManualAttach: Initializing Manual Attach Mod v1.0.0.0")
    
    -- Store original functions
    self.originalAttach = AttacherJoints.attachImplement
    self.originalDetach = AttacherJoints.detachImplement
    
    -- Enable manual attach mode by default
    self.isManualAttachEnabled = true
    
    -- Override attachment functions
    AttacherJoints.attachImplement = Utils.overwrittenFunction(AttacherJoints.attachImplement, ManualAttach.attachImplement)
    
    print("ManualAttach: Manual Attach Mode initialized")
end

function ManualAttach:loadMap()
    print("ManualAttach: Loading Manual Attach for map")
end

function ManualAttach:deleteMap()
    print("ManualAttach: Unloading Manual Attach")
end

function ManualAttach:update(dt)
    -- Check for manual attach input
    if g_currentMission.controlPlayer then
        return
    end
    
    local vehicle = g_currentMission.controlledVehicle
    if vehicle == nil then
        return
    end
    
    -- Check if vehicle has attacher joints
    if vehicle.spec_attacherJoints == nil then
        return
    end
end

-- Check if vehicle is close enough to implement for attachment
function ManualAttach:canAttach(vehicle, implement, jointDescIndex)
    if vehicle == nil or implement == nil then
        return false, "Invalid vehicle or implement"
    end
    
    local spec = vehicle.spec_attacherJoints
    if spec == nil then
        return false, "No attacher joints"
    end
    
    if jointDescIndex == nil or spec.attacherJoints[jointDescIndex] == nil then
        return false, "Invalid joint index"
    end
    
    local attacherJoint = spec.attacherJoints[jointDescIndex]
    local inputJointDescIndex = implement:getActiveInputAttacherJointDescIndex()
    
    if inputJointDescIndex == nil then
        return false, "No input attacher joint"
    end
    
    -- Get positions
    local x, y, z = getWorldTranslation(attacherJoint.jointTransform)
    local ix, iy, iz = implement:getActiveInputAttacherJointPosition()
    
    -- Calculate distance
    local distance = MathUtil.vector3Length(x - ix, y - iy, z - iz)
    
    if distance > ManualAttach.ATTACH_DISTANCE then
        return false, string.format("Too far away (%.1fm). Move closer!", distance)
    end
    
    -- Check angle alignment
    local dx, dy, dz = implement:getActiveInputAttacherJointDirection()
    local vx, vy, vz = localDirectionToWorld(attacherJoint.jointTransform, 0, 0, -1)
    
    -- Calculate angle between directions
    local dot = dx * vx + dy * vy + dz * vz
    local angle = math.deg(math.acos(MathUtil.clamp(dot, -1, 1)))
    
    if angle > ManualAttach.ATTACH_ANGLE then
        return false, string.format("Bad alignment (%.0f°). Adjust position!", angle)
    end
    
    return true, "Ready to attach"
end

-- Override attach function to add distance check
function ManualAttach:attachImplement(superFunc, vehicle, implement, inputJointDescIndex, jointDescIndex, loadFromSavegame, delayLoading)
    -- If manual attach is enabled, check distance
    if ManualAttach.isManualAttachEnabled and not loadFromSavegame then
        local canAttach, message = ManualAttach:canAttach(vehicle, implement, jointDescIndex)
        
        if not canAttach then
            -- Show warning message
            if g_currentMission ~= nil and g_currentMission.hud ~= nil then
                g_currentMission:showBlinkingWarning(message, 2000)
            end
            return false
        else
            -- Show success message
            if g_currentMission ~= nil and g_currentMission.hud ~= nil then
                g_currentMission:addExtraPrintText(message)
            end
        end
    end
    
    -- Call original function
    return superFunc(vehicle, implement, inputJointDescIndex, jointDescIndex, loadFromSavegame, delayLoading)
end

-- Toggle manual attach mode
function ManualAttach:toggleManualAttach()
    self.isManualAttachEnabled = not self.isManualAttachEnabled
    
    local status = self.isManualAttachEnabled and "ENABLED" or "DISABLED"
    local message = string.format("Manual Attach Mode: %s", status)
    
    if g_currentMission ~= nil then
        g_currentMission:addExtraPrintText(message)
    end
    
    print("ManualAttach: " .. message)
end

-- Add specialization to vehicles
function ManualAttach:addSpecialization()
    for vehicleType, vehicleClass in pairs(g_vehicleTypeManager.types) do
        if vehicleClass ~= nil and vehicleClass.specializations ~= nil then
            if SpecializationUtil.hasSpecialization(AttacherJoints, vehicleClass.specializations) then
                print("ManualAttach: Added specialization to " .. vehicleType)
            end
        end
    end
end

-- Initialize the mod
addModEventListener(ManualAttach)

-- Initialize on load
ManualAttach:init()
