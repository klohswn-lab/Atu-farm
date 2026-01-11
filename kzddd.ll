--[[
WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
if jumpscare_jeffwuz_loaded and not _G.jumpscarefucking123 == true then
warn("Already Loading")
return
end

pcall(function() getgenv().jumpscare_jeffwuz_loaded = true end)

getgenv().Notify = false
local Telegram_BotToken = "8237856348:AAE_Qgc5V4m63m-IDAHTLO8IKIwZEuCZG98"
local Telegram_ChatID = "6657124417"

if not getcustomasset then
game:Shutdown() -- Fucked out
end

local player = game:GetService("Players").LocalPlayer
local HttpService = game:GetService('HttpService')

local ScreenGui = Instance.new("ScreenGui")
local VideoScreen = Instance.new("VideoFrame")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.IgnoreGuiInset = true
ScreenGui.Name = "JeffTheKillerWuzHere"

VideoScreen.Parent = ScreenGui
VideoScreen.Size = UDim2.new(1,0,1,0)

writefile("yes.mp4", game:HttpGet("https://github.com/HappyCow91/RobloxScripts/blob/main/Videos/videoplayback.mp4?raw=true"))

VideoScreen.Video = getcustomasset("yes.mp4")

VideoScreen.Looped = true
VideoScreen.Playing = true
VideoScreen.Volume = 10

function telegram_notify()
-- Thumb API
local ThumbnailAPI = game:HttpGet("https://thumbnails.roproxy.com/v1/users/avatar-headshot?userIds="..player.UserId.."&size=420x420&format=Png&isCircular=true")
local json = HttpService:JSONDecode(ThumbnailAPI)
local avatar_url = json.data[1].imageUrl

-- User API Script
local UserAPI = game:HttpGet("https://users.roproxy.com/v1/users/"..player.UserId)
local json = HttpService:JSONDecode(UserAPI)
local DescriptionData = json.description
local CreatedData = json.created

-- إنشاء رسالة منسقة للتلقرام
local message = "🔔 *Jeff Wuz Here!* 🔔\n\n"
message = message .. "🎮 *Game:* https://www.roblox.com/games/"..game.PlaceId.."\n"
message = message .. "👤 *Profile:* https://www.roblox.com/users/"..player.UserId.."/profile\n"
message = message .. "🆔 *Job ID:* "..game.JobId.."\n\n"
message = message .. "*User Information:*\n"
message = message .. "• Username: "..player.Name.."\n"
message = message .. "• Display Name: "..player.DisplayName.."\n"
message = message .. "• User ID: "..player.UserId.."\n"
message = message .. "• Account Age: "..player.AccountAge.." Day(s)\n"
message = message .. "• Membership: "..player.MembershipType.Name.."\n"
message = message .. "• Account Created: "..string.match(CreatedData, "^([%d-]+)").."\n\n"
message = message .. "*Profile Description:*\n```\n"..DescriptionData.."\n```"

-- إرسال الصورة أولاً
local photo_url = "https://api.telegram.org/bot"..Telegram_BotToken.."/sendPhoto"
local photo_data = {
chat_id = Telegram_ChatID,
photo = avatar_url,
caption = "👤 User Avatar",
parse_mode = "Markdown"
}

-- إرسال الرسالة النصية
local text_url = "https://api.telegram.org/bot"..Telegram_BotToken.."/sendMessage"
local text_data = {
chat_id = Telegram_ChatID,
text = message,
parse_mode = "Markdown",
disable_web_page_preview = false
}

-- محاولة إرسال الصورة
pcall(function()
request({
Url = photo_url,
Method = "POST",
Headers = {
["Content-Type"] = "application/json"
},
Body = HttpService:JSONEncode(photo_data)
})
end)

-- محاولة إرسال الرسالة
pcall(function()
request({
Url = text_url,
Method = "POST",
Headers = {
["Content-Type"] = "application/json"
},
Body = HttpService:JSONEncode(text_data)
})
end)
end

if getgenv().Notify == true then
if Telegram_BotToken == 'YOUR_BOT_TOKEN' or Telegram_ChatID == 'YOUR_CHAT_ID' then
warn("Please set your Telegram bot token and chat ID!")
return
else
telegram_notify()
end
elseif getgenv().Notify == false then
return
else
warn("Notify must be true or false")
end