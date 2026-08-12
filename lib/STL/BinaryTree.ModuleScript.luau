local BinaryTree = {
    Values = {
        __newindex = function(k, t)
            if type(t) == "table" then
                return k
            else
                return t
            end
        end
    }
}
BinaryTree.__index = BinaryTree

export type BinaryTreeDS = typeof(BinaryTree)

const function typeCheck(input: any): boolean
    if type(input) ~= "number" then
        return false
    else
        return true
    end 
end

function BinaryTree.new(): BinaryTreeDS
    local self = setmetatable({}, BinaryTree)
    return self
end

return BinaryTree