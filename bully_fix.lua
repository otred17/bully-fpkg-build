-- Bully (SLUS-21269) Ghosting / Blur Removal Fix
apiRequest(1.0)
local eeObj = getEEObject()
local patcher = function()
    eeObj.WriteMem32(0x003DAD48, 0x10000003)
end
emuObj.AddVsyncHook(patcher)
