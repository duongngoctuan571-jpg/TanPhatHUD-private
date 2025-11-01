-- TanPhatHUD — Compact Safe (watermark + compact) 
local __SIG="Heheboy_TanPhatHUD_v1|author:TuấnNgọc" -- watermark/signature
local a=game:GetService"Players"local b=game:GetService"RunService"local c=game:GetService"TweenService"local d=game:GetService"UserInputService"
local pl=a.LocalPlayer;local cam=workspace.CurrentCamera;repeat task.wait()until pl.Character and pl.Character:FindFirstChild"Humanoid"
local ch=pl.Character;local h=ch:WaitForChild"Humanoid";local hrp=ch:WaitForChild"HumanoidRootPart"
local function __showSig()if type(__SIG)=="string" and __SIG~="" then pcall(function()print("TanPhatHUD loaded — "..__SIG)end)end end __showSig()
-- GUI
local G=Instance.new("ScreenGui",pl:WaitForChild("PlayerGui"))G.Name="TanPhatHUD"G.ResetOnSpawn=false
local Tbtn=Instance.new("ImageButton",G)Tbtn.Size=UDim2.new(0,70,0,70)Tbtn.Position=UDim2.new(1,-85,1,-100)Tbtn.BackgroundTransparency=1
Tbtn.Image="rbxassetid://3926305904"Tbtn.ImageRectOffset=Vector2.new(84,204)Tbtn.ImageRectSize=Vector2.new(36,36)Tbtn.ImageColor3=Color3.fromRGB(0,255,255)
do local dr,di,ds,sp local function up(i)local dd=i.Position-ds;Tbtn.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dd.X,sp.Y.Scale,sp.Y.Offset+dd.Y)end
 Tbtn.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true;ds=i.Position;sp=Tbtn.Position;i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then dr=false end end)end end)
 Tbtn.InputChanged:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end end)
 d.InputChanged:Connect(function(i)if i==di and dr then up(i)end end)end
local F=Instance.new("Frame",G)F.Size=UDim2.new(0,240,0,210)F.Position=UDim2.new(0.5,-120,0.7,0)F.BackgroundColor3=Color3.fromRGB(15,15,15)F.BorderSizePixel=0;F.Visible=false
Instance.new("UICorner",F).CornerRadius=UDim.new(0,12)local UStroke=Instance.new("UIStroke",F)UStroke.Color=Color3.fromRGB(0,255,255)UStroke.Thickness=2;UStroke.Transparency=0.3
local Title=Instance.new("TextLabel",F)Title.Text="🚀 TanPhatHUD"Title.Font=Enum.Font.GothamBold;Title.TextSize=18;Title.TextColor3=Color3.fromRGB(0,255,255);Title.BackgroundTransparency=1;Title.Size=UDim2.new(1,0,0,25)
do local dr,di,ds,sp local function up(i)local dd=i.Position-ds;F.Position=UDim2.new(sp.X.Scale,sp.X.Offset+dd.X,sp.Y.Scale,sp.Y.Offset+dd.Y)end
 F.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true;ds=i.Position;sp=F.Position;i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then dr=false end end)end end)
 F.InputChanged:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end end)
 d.InputChanged:Connect(function(i)if i==di and dr then up(i)end end)end
local function mk(t,y)local b=Instance.new("TextButton",F)b.Size=UDim2.new(0.9,0,0,40)b.Position=UDim2.new(0.05,0,0,y)b.BackgroundColor3=Color3.fromRGB(60,60,60)b.Text=t;b.Font=Enum.Font.GothamBold;b.TextSize=18;b.TextColor3=Color3.fromRGB(255,255,255)Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)return b end
local FlyBtn=mk("✈️ Fly: OFF",30)local InvisBtn=mk("👻 Invisible: OFF",75)local SpeedBtn=mk("💨 Speed: OFF",120)local NoClipBtn=mk("🚪 NoClip: OFF",165)
-- Fly
local flying=false;local BV,BG=nil,nil;local spd,MS,ACC=0,90,80;local K={}
d.InputBegan:Connect(function(i,gp)if not gp and i.KeyCode then K[i.KeyCode]=true end end)d.InputEnded:Connect(function(i)if i.KeyCode then K[i.KeyCode]=false end end)
local function startFly()if flying then return end;flying=true;h.PlatformStand=true;spd=0;BV=Instance.new("BodyVelocity")BV.MaxForce=Vector3.new(1e5,1e5,1e5)BV.P=1250;BV.Velocity=Vector3.zero;BV.Parent=hrp;BG=Instance.new("BodyGyro")BG.MaxTorque=Vector3.new(1e5,1e5,1e5)BG.P=8000;BG.Parent=hrp;c:Create(F,TweenInfo.new(0.0001),{BackgroundColor3=Color3.fromRGB(15,15,15)}):Play();c:Create(FlyBtn,TweenInfo.new(0.3),{BackgroundColor3=Color3.fromRGB(0,200,255)}):Play();FlyBtn.Text="✈️ Fly: ON"
 b:BindToRenderStep("FL",Enum.RenderPriority.Input.Value,function(dt)if not flying then return end;local mv=Vector3.zero;if d.TouchEnabled then mv=h.MoveDirection else if K[Enum.KeyCode.W]then mv=mv+cam.CFrame.LookVector end;if K[Enum.KeyCode.S]then mv=mv-cam.CFrame.LookVector end;if K[Enum.KeyCode.A]then mv=mv-cam.CFrame.RightVector end;if K[Enum.KeyCode.D]then mv=mv+cam.CFrame.RightVector end;if K[Enum.KeyCode.Space]then mv=mv+Vector3.new(0,1,0)end;if K[Enum.KeyCode.LeftShift]then mv=mv-Vector3.new(0,1,0)end end;if mv.Magnitude>0 then mv=mv.Unit;spd=math.clamp(spd+ACC*dt,25,MS)else spd=math.clamp(spd-ACC*dt*2,0,MS)end;BV.Velocity=mv*spd;BG.CFrame=CFrame.new(hrp.Position,hrp.Position+cam.CFrame.LookVector)end)end
local function stopFly()flying=false;h.PlatformStand=false;b:UnbindFromRenderStep("FL")if BV then BV:Destroy()end;if BG then BG:Destroy()end;c:Create(FlyBtn,TweenInfo.new(0.3),{BackgroundColor3=Color3.fromRGB(60,60,60)}):Play();FlyBtn.Text="✈️ Fly: OFF"end
FlyBtn.MouseButton1Click:Connect(function()if flying then stopFly()else startFly()end end)
-- Invisible
local inv=false;InvisBtn.MouseButton1Click:Connect(function()inv=not inv;for _,v in pairs(ch:GetDescendants())do if v:IsA("BasePart")and v.Name~="HumanoidRootPart"then v.LocalTransparencyModifier=inv and 1 or 0 elseif v:IsA("Decal")then v.Transparency=inv and 1 or 0 end end;c:Create(InvisBtn,TweenInfo.new(0.3),{BackgroundColor3=inv and Color3.fromRGB(0,200,255)or Color3.fromRGB(60,60,60)}):Play();InvisBtn.Text=inv and"👻 Invisible: ON"or"👻 Invisible: OFF"end)
-- Speed
local boost=false;local N,B=16,90;SpeedBtn.MouseButton1Click:Connect(function()boost=not boost;h.WalkSpeed=boost and B or N;c:Create(SpeedBtn,TweenInfo.new(0.3),{BackgroundColor3=boost and Color3.fromRGB(0,200,255)or Color3.fromRGB(60,60,60)}):Play();SpeedBtn.Text=boost and"💨 Speed: ON"or"💨 Speed: OFF"end)
-- NoClip
local nc=false;NoClipBtn.MouseButton1Click:Connect(function()nc=not nc;c:Create(NoClipBtn,TweenInfo.new(0.3),{BackgroundColor3=nc and Color3.fromRGB(0,200,255)or Color3.fromRGB(60,60,60)}):Play();NoClipBtn.Text=nc and"🚪 NoClip: ON"or"🚪 NoClip: OFF"if not nc then for _,v in pairs(ch:GetChildren())do if v:IsA("BasePart")then v.CanCollide=true end end end end)
b.Stepped:Connect(function()if nc then for _,v in pairs(ch:GetChildren())do if v:IsA("BasePart")then v.CanCollide=false end end end end)
-- Toggle UI
local vis=false;Tbtn.MouseButton1Click:Connect(function()vis=not vis;if vis then F.Visible=true;c:Create(F,TweenInfo.new(0.4),{Position=UDim2.new(0.5,-120,0.7,0)}):Play();Tbtn.ImageColor3=Color3.fromRGB(255,80,80)else c:Create(F,TweenInfo.new(0.4),{Position=UDim2.new(0.5,-120,1.2,0)}):Play();task.wait(0.4);F.Visible=false;Tbtn.ImageColor3=Color3.fromRGB(0,255,255)end end)
