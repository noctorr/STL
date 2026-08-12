local Stack = {
    Values = {}
}
Stack.__index = Stack

export type StackDS = typeof(Stack)

function Stack.new(FirstValue: any): StackDS
    if FirstValue == nil then
        return setmetatable({}, Stack)
    else
        local self = setmetatable({}, Stack)
        self.Values[1] = FirstValue
        return self
    end
end

function Stack:push(Value: any): ()
    if Value == nil then
        warn("Cannot insert a nil value into the Queue.")
        return
    else
        table.insert(self.Values, Value)
    end
end

function Stack:pop(): ()
    const size = #(self.Values)
    if size ~= 0 then
        table.remove(self.Values, size)
    else
        warn("Queue is empty, cannot pop any values.")
    end
end

function Stack:front(): any?
    if #(self.Values) ~= 0 then
        return self.Values[1]
    else
        warn("Stack is empty, cannot show the front value.")
        return nil
    end
end

function Stack:back(): any?
    const size = #(self.Values)
    if size ~= 0 then
        return self.Values[size]
    else
        warn("Stack is empty, cannot show the back value.")
        return nil
    end
end

function Stack:empty(): boolean
    if #(self.Values) == 0 then
        return true
    else
        return false
    end
end

function Stack:size(): number
    return #(self.Values)
end

function Stack:swap(otherQueue: StackDS): ()
    if otherQueue:empty() or self:empty() then
        warn("One of the stack's are empty, cannot swap.")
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

return Stack