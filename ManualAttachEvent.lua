--[[
Manual Attach Event for Multiplayer Support
Part of Manual Attach Mod for Farming Simulator 25
]]--

ManualAttachEvent = {}
local ManualAttachEvent_mt = Class(ManualAttachEvent, Event)

InitEventClass(ManualAttachEvent, "ManualAttachEvent")

function ManualAttachEvent.emptyNew()
    local self = Event.new(ManualAttachEvent_mt)
    return self
end

function ManualAttachEvent.new(vehicle, implement, jointDescIndex)
    local self = ManualAttachEvent.emptyNew()
    self.vehicle = vehicle
    self.implement = implement
    self.jointDescIndex = jointDescIndex
    return self
end

function ManualAttachEvent:readStream(streamId, connection)
    self.vehicle = NetworkUtil.readNodeObject(streamId)
    self.implement = NetworkUtil.readNodeObject(streamId)
    self.jointDescIndex = streamReadUIntN(streamId, 8)
    self:run(connection)
end

function ManualAttachEvent:writeStream(streamId, connection)
    NetworkUtil.writeNodeObject(streamId, self.vehicle)
    NetworkUtil.writeNodeObject(streamId, self.implement)
    streamWriteUIntN(streamId, self.jointDescIndex, 8)
end

function ManualAttachEvent:run(connection)
    if not connection:getIsServer() then
        -- Server receives event from client
        if self.vehicle ~= nil and self.implement ~= nil then
            local inputJointDescIndex = self.implement:getActiveInputAttacherJointDescIndex()
            if inputJointDescIndex ~= nil then
                -- Check if attachment is possible
                local canAttach, message = ManualAttach:canAttach(self.vehicle, self.implement, self.jointDescIndex)
                if canAttach then
                    -- Perform attachment on server
                    self.vehicle:attachImplement(self.implement, inputJointDescIndex, self.jointDescIndex)
                end
            end
        end
    else
        -- Client receives event from server
        if self.vehicle ~= nil and self.implement ~= nil then
            local inputJointDescIndex = self.implement:getActiveInputAttacherJointDescIndex()
            if inputJointDescIndex ~= nil then
                -- Update attachment state on client
                self.vehicle:attachImplement(self.implement, inputJointDescIndex, self.jointDescIndex, false, true)
            end
        end
    end
end

function ManualAttachEvent.sendEvent(vehicle, implement, jointDescIndex)
    if g_server ~= nil then
        -- Server sends to all clients
        g_server:broadcastEvent(ManualAttachEvent.new(vehicle, implement, jointDescIndex), nil, nil, vehicle)
    else
        -- Client sends to server
        g_client:getServerConnection():sendEvent(ManualAttachEvent.new(vehicle, implement, jointDescIndex))
    end
end
