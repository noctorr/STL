local Queue = {
    Values = {}
}
Queue.__index = Queue

export type QueueDS = typeof(Queue)

function Queue.new(FirstValue: any?): QueueDS
    if FirstValue == nil then
        return setmetatable({}, Queue)
    else
        local self = setmetatable({}, Queue)
        self.Values[1] = FirstValue
        return self
    end
end

function Queue:push(Value: any): ()
    if Value == nil then
        warn("Cannot insert a nil value into the Queue.")
        return
    else
        table.insert(self.Values, Value)
    end
end

function Queue:pop(): ()
    if #(self.Values) ~= 0 then
        table.remove(self.Values, 1)
    else
        warn("Queue is empty, cannot pop any values.")
    end
end

function Queue:front(): any?
    if #(self.Values) ~= 0 then
        return self.Values[1]
    else
        warn("Queue is empty, cannot show the front value.")
        return nil
    end
end

function Queue:back(): any?
    const size = #(self.Values)
    if size ~= 0 then
        return self.Values[size]
    else
        warn("Queue is empty, cannot show the back value.")
        return nil
    end
end

function Queue:empty(): boolean
    if #(self.Values) == 0 then
        return true
    else
        return false
    end
end

function Queue:size(): number
    return #(self.Values)
end

function Queue:swap(otherQueue: QueueDS): ()
    if otherQueue:empty() or self:empty() then
        warn("One of the queue's are empty, cannot swap.")
        return 
    end
    const l1 = self:size()
    const o1 = otherQueue:size()
    const size = if l1 > o1 then o1 else l1
    for i=1, size do
        const temp = self.Values[i]
        const otherTemp = otherQueue.Values[i]
        self.Values[i] = otherTemp
        otherQueue.Values[i] = temp
    end
end

return Queue