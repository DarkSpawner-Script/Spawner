local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZuriScriptsUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

-- Outline Frame (slightly bigger than MainFrame)
local Outline = Instance.new("Frame")
Outline.Name = "Outline"
Outline.Size = UDim2.new(0, 356, 0, 146) -- 6px bigger width and height
Outline.AnchorPoint = Vector2.new(0.5, 0.5)
Outline.Position = UDim2.new(0.5, 0, 0.5, 0)
Outline.BackgroundColor3 = Color3.fromRGB(105, 35, 160) -- dark purple
Outline.BorderSizePixel = 0
Outline.ClipsDescendants = true
Outline.ZIndex = 0
Outline.Parent = ScreenGui

local OutlineCorner = Instance.new("UICorner")
OutlineCorner.CornerRadius = UDim.new(0, 16)
OutlineCorner.Parent = Outline

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 140)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(135, 60, 190) -- vivid purple
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.ZIndex = 1
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = MainFrame

-- Top row container
local TopRow = Instance.new("Frame")
TopRow.Name = "TopRow"
TopRow.Size = UDim2.new(1, -20, 0, 40)
TopRow.Position = UDim2.new(0, 10, 0, 10)
TopRow.BackgroundTransparency = 1
TopRow.Parent = MainFrame

-- Circular Image
local Image = Instance.new("ImageLabel")
Image.Name = "LogoImage"
Image.Size = UDim2.new(0, 36, 0, 36)
Image.Position = UDim2.new(0, 0, 0, 2)
Image.BackgroundTransparency = 1
Image.Image = "rbxassetid://71932691083123"
Image.ScaleType = Enum.ScaleType.Fit
Image.AnchorPoint = Vector2.new(0, 0)
Image.Parent = TopRow

local ImageCorner = Instance.new("UICorner")
ImageCorner.CornerRadius = UDim.new(1, 0)
ImageCorner.Parent = Image

-- Title Text
local TitleText = Instance.new("TextLabel")
TitleText.Name = "TitleText"
TitleText.Size = UDim2.new(1, -46, 1, 0)
TitleText.Position = UDim2.new(0, 46, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Youtube: ZuriScripts"
TitleText.TextColor3 = Color3.fromRGB(220, 180, 255) -- light purple
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 22
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TopRow

-- Loading bar background
local LoadingBarBackground = Instance.new("Frame")
LoadingBarBackground.Name = "LoadingBarBackground"
LoadingBarBackground.Size = UDim2.new(1, -20, 0, 20)
LoadingBarBackground.Position = UDim2.new(0, 10, 0, 60)
LoadingBarBackground.BackgroundColor3 = Color3.fromRGB(115, 65, 175) -- medium purple
LoadingBarBackground.BorderSizePixel = 0
LoadingBarBackground.ClipsDescendants = true
LoadingBarBackground.AnchorPoint = Vector2.new(0, 0)
LoadingBarBackground.Parent = MainFrame

local LBCorner = Instance.new("UICorner")
LBCorner.CornerRadius = UDim.new(0, 10)
LBCorner.Parent = LoadingBarBackground

-- Loading bar fill
local LoadingBarFill = Instance.new("Frame")
LoadingBarFill.Name = "LoadingBarFill"
LoadingBarFill.Size = UDim2.new(0, 0, 1, 0)
LoadingBarFill.Position = UDim2.new(0, 0, 0, 0)
LoadingBarFill.BackgroundColor3 = Color3.fromRGB(190, 140, 255) -- bright purple
LoadingBarFill.BorderSizePixel = 0
LoadingBarFill.Parent = LoadingBarBackground

local LFillCorner = Instance.new("UICorner")
LFillCorner.CornerRadius = UDim.new(0, 10)
LFillCorner.Parent = LoadingBarFill

-- Powered By Text
local PoweredByText = Instance.new("TextLabel")
PoweredByText.Name = "PoweredByText"
PoweredByText.Size = UDim2.new(1, -20, 0, 30)
PoweredByText.Position = UDim2.new(0, 10, 0, 95)
PoweredByText.BackgroundTransparency = 1
PoweredByText.Text = "Powered By: LootLabs"
PoweredByText.TextColor3 = Color3.fromRGB(220, 180, 255)
PoweredByText.Font = Enum.Font.GothamMedium
PoweredByText.TextSize = 18
PoweredByText.TextXAlignment = Enum.TextXAlignment.Center
PoweredByText.Parent = MainFrame

-- Function to animate loading bar and fade whole UI + outline together
local function animateLoadingBar(duration)
    local startTime = tick()

    local connection
    connection = RunService.Heartbeat:Connect(function()
        local elapsed = tick() - startTime
        local progress = math.clamp(elapsed / duration, 0, 1)
        LoadingBarFill.Size = UDim2.new(progress, 0, 1, 0)

        if progress >= 1 then
            connection:Disconnect()

            local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad)

            local tweens = {}

            -- Fade main frame background
            table.insert(tweens, TweenService:Create(MainFrame, tweenInfo, {BackgroundTransparency = 1}))

            -- Fade outline background
            table.insert(tweens, TweenService:Create(Outline, tweenInfo, {BackgroundTransparency = 1}))

            -- Fade image
            table.insert(tweens, TweenService:Create(Image, tweenInfo, {ImageTransparency = 1}))

            -- Fade text
            table.insert(tweens, TweenService:Create(TitleText, tweenInfo, {TextTransparency = 1}))
            table.insert(tweens, TweenService:Create(PoweredByText, tweenInfo, {TextTransparency = 1}))

            -- Fade loading bars
            table.insert(tweens, TweenService:Create(LoadingBarFill, tweenInfo, {BackgroundTransparency = 1}))
            table.insert(tweens, TweenService:Create(LoadingBarBackground, tweenInfo, {BackgroundTransparency = 1}))

            -- Play all tweens simultaneously
            for _, tween in ipairs(tweens) do
                tween:Play()
            end

            -- Wait for main frame fade to finish
            tweens[1].Completed:Wait()

            ScreenGui:Destroy()
        end
    end)
end

animateLoadingBar(5)

return(function(...)local p={"\066\051\088\118\065\051\052\061","\055\081\121\109\110\069\061\061","\086\051\098\071\065\051\070\061";"\097\119\097\071\105\051\089\099\105\052\061\061","\065\057\114\061";"\079\100\061\061","\112\087\089\083\065\082\074\121\115\122\061\061";"\066\051\052\109\086\075\089\098\088\082\103\057\077\049\074\054\120\106\069\061";"\120\112\097\090\120\114\053\082\070\049\110\053\070\075\097\050\070\070\075\061","\110\119\087\118\086\051\088\117","\086\047\110\073\073\047\118\119\066\070\074\108\047\067\077\085\097\109\075\061","\086\119\087\090\065\047\102\054\065\120\086\117\088\109\097\098\065\122\061\061";"\097\112\088\121\066\082\103\118\065\047\070\061","\066\119\097\109\065\047\097\109\055\112\074\118\055\082\043\121";"\086\119\097\057\088\120\074\121\074\049\097\105\073\097\075\061";"\115\097\098\088\110\054\088\074\066\098\083\055\097\082\097\121\073\122\061\061","\066\082\098\050\110\051\089\102";"\065\121\118\098\105\114\098\113\086\049\118\050\055\120\098\107\115\114\113\061";"\073\106\074\109\066\114\086\121\086\122\061\061";"\110\082\043\099\065\054\113\061";"\110\119\098\102\110\069\061\061";"\055\119\089\050\055\119\098\109";"\086\051\089\049\086\106\053\083\065\082\066\061";"\055\097\074\053\110\120\078\090\047\081\083\112\105\114\074\113\120\070\100\061";"\065\047\098\109\105\122\061\061","\055\119\118\118\066\100\061\061";"\103\073\118\114\103\099\102\113\110\103\051\056\119\065\043\085\056\110\115\102\082\068\112\115\098\105\100\100\056\068\106\111\078\050\110\073\115\110\079\077\055\085\070\061","\120\067\088\076\097\082\110\120\086\070\103\105\066\049\118\120","\110\054\088\087\055\100\061\061","\086\051\089\050\086\047\087\071\110\112\113\061","\086\047\103\052\055\047\088\108","\097\051\098\102\066\051\097\048\113\114\074\121\086\051\097\067\086\051\097\075\113\069\061\061","\079\071\100\121\110\107\117\083\079\100\061\061","\088\081\053\079\066\082\089\088\065\121\110\121\047\075\110\049","\074\117\084\080\111\113\111\113\082\085\080\107\083\069\080\056\049\103\090\057\102\119\090\074\075\117\097\109\057\082\116\121\113\099\082\089\069\054\079\085\070\048\117\061","\112\087\089\090\110\047\085\061";"\074\057\074\118\120\114\121\050\105\121\078\077\086\087\053\105\074\049\114\061";"\066\082\097\102\065\054\110\121","\070\106\053\099\115\106\075\061","\112\087\089\081\055\052\061\061","\080\048\075\112\052\105\048\081\119\057\106\048\052\122\109\049\074\120\115\083\048\043\052\114\101\080\065\098\050\076\069\061";"\047\051\087\120\110\067\074\070\069\067\100\061";"\065\057\113\061";"\065\051\097\050","\069\082\118\055\047\114\086\050\073\082\043\098\086\120\097\114";"\066\054\074\048\105\047\103\081","\115\097\078\074\070\119\110\098\115\082\121\057\120\121\083\083\077\075\068\061","\110\112\053\048\065\054\113\061";"\066\057\086\085\110\070\089\077\120\054\083\067\047\047\110\043\074\100\061\061";"","\122\071\081\105\057\070\043\121\113\090\120\100\056\072\066\090\078\102\097\047\050\087\118\067\074\100\088\069\106\116\047\069\102\052\061\061","\112\087\089\102\110\112\074\118\086\051\098\071\065\051\070\061";"\065\051\089\118\110\106\088\109\066\082\121\050\110\052\061\061"}local function Y(Y)return p[Y-(298991-268200)]end for Y,r in ipairs({{-1013375+1013376,-905735-(-905788)};{564146-564145;-820281+820327};{462173-462126;-600254-(-600307)}})do while r[-85154-(-85155)]<r[-7070-(-7072)]do p[r[159525+-159524]],p[r[-774774-(-774776)]],r[474031+-474030],r[-800951-(-800953)]=p[r[-914236+914238]],p[r[417646-417645]],r[719862+-719861]+(-660403-(-660404)),r[-833464-(-833466)]-(-721077-(-721078))end end do local Y=math.floor local r=string.sub local w=string.char local a=string.len local z=table.insert local Z=table.concat local P=p local O=type local m={V=674578-674549,q=-260256-(-260264),R=688411-688373,F=-873831-(-873851);["\052"]=-561649+561697;r=-743671+743675,N=-320745-(-320746),d=31905+-31873;T=-881649-(-881659),["\055"]=-691869-(-691893);M=498491-498479,s=677139-677109,Y=-512880+512941,["\051"]=700604-700598,b=-865083+865088;v=60355-60322,h=215655+-215596;n=-708573-(-708598),z=720310-720310,H=440077-440046;g=-789688+789745;j=-824883-(-824890),["\049"]=-506621-(-506672);I=-745573-(-745591),p=-296402-(-296425);W=197467-197414,t=-598901-(-598963),i=755383+-755357,c=-51443-(-51490);E=-550641+550657;["\053"]=-619827+619836;L=-550577+550619,["\057"]=-862136-(-862139);o=-794873+794931,A=531467-531440,Z=-362687-(-362731);X=-310058+310071,K=133540+-133504;["\056"]=-923581+923644;e=75313-75298;["\047"]=-324778+324800;y=-488010-(-488047);l=-757388-(-757431);u=-337794-(-337834);["\043"]=-433069+433118,x=535492-535473;P=-522469-(-522480);m=-688053+688105;G=312042+-312008;D=19933-19873;w=820143-820089,U=-706870+706926,["\050"]=128338-128292,C=439278+-439243;k=-781816+781818,O=749431+-749417;Q=579250+-579211;["\048"]=1012401-1012351,a=133625-133604,["\054"]=195869-195814,B=-28705+28733;f=-901839-(-901884);S=447895-447854,J=386988+-386971}for p=-694198+694199,#P,656628+-656627 do local i=P[p]if O(i)=="\115\116\114\105\110\103"then local O=a(i)local J={}local T=-922428-(-922429)local H=-913084-(-913084)local K=927357-927357 while T<=O do local p=r(i,T,T)local a=m[p]if a then H=H+a*(-268776-(-268840))^((187942+-187939)-K)K=K+(109219+-109218)if K==-65058+65062 then K=-892284+892284 local p=Y(H/(-891324+956860))local r=Y((H%(-231463+296999))/(926909-926653))local a=H%(652212-651956)z(J,w(p,r,a))H=825978+-825978 end elseif p=="\061"then z(J,w(Y(H/(-530866-(-596402)))))if T>=O or r(i,T+(-674100-(-674101)),T+(-270759-(-270760)))~="\061"then z(J,w(Y((H%(401514-335978))/(-789880-(-790136)))))end break end T=T+(-292137+292138)end P[p]=Z(J)end end end return(function(p,w,a,z,Z,P,O,y,D,m,j,J,C,i,H,r,K,T,B,c)C,m,J,D,K,r,c,B,y,j,i,T,H=function(p,Y)local w=H(Y)local a=function(a,z)return r(p,{a,z},Y,w)end return a end,{},function()T=T+(289962-289961)i[T]=-100130-(-100131)return T end,function(p,Y)local w=H(Y)local a=function(a,z,Z)return r(p,{a,z;Z},Y,w)end return a end,function(p)local Y,r=972543-972542,p[-113827-(-113828)]while r do i[r],Y=i[r]-(-958589-(-958590)),(874235+-874234)+Y if i[r]==105507-105507 then i[r],m[r]=nil,nil end r=p[Y]end end,function(r,a,z,Z)local E,O,I,u,M,V,o,A,t,S,e,U,n,f,q,L,X,h,j,x,s,i,g,Q,R,W,b,v,T,H,d,N,G,K while r do if r<596402+7991778 then if r<4293754-(-671285)then if r<-980542+4254459 then if r<877627+1605491 then if r<1983828-994559 then if r<-467870-(-1047808)then if r<1127935-652916 then H=Y(-390325-(-421165))T=p[H]H=Y(-39713+70535)r=p[Y(-39521+70317)]i=T[H]H=m[z[466543-466542]]T={i(H)}O={w(T)}else r=14294869-967614 T=m[z[-925309+925312]]H=-672974-(-673141)i=T*H T=-803576-(-803833)O=i%T m[z[167272-167269]]=O end else s=Y(29817-(-992))n=O O=p[s]s=Y(159717+-128916)Q=Y(-137060+167900)r=O[s]u=Y(-421878-(-452718))s=J()m[s]=r O=p[u]u=Y(545030-514224)r=O[u]d=r u=r X=p[Q]g=X r=X and 257192+10889388 or-43361+12759269 end else if r<-950141+2295671 then v=820921+-820821 o=Y(-215503-(-246312))f=J()m[f]=x O=p[o]q=72737-72482 o=Y(135140+-104339)r=O[o]S=-806328-(-806329)o=-650036+650037 O=r(o,v)N=Y(261694-230887)M=-442798+452798 o=J()v=-924285-(-924285)m[o]=O r=m[s]V=-585266-(-585266)O=r(v,q)v=J()q=199270+-199269 m[v]=O r=m[s]W=m[o]O=r(q,W)L=559281+-559279 q=J()m[q]=O O=m[s]W=O(S,L)O=415789+-415788 r=W==O L=Y(842868-812025)W=J()O=Y(242248-211431)m[W]=r G=p[N]b=m[s]A={b(V,M)}N=G(w(A))G=Y(923133+-892290)I=N..G r=Y(-568754+599567)r=t[r]S=L..I r=r(t,O,S)L=Y(994164-963326)S=J()m[S]=r I=y(3360198-(-472239),{s;f;d;H,T,R,W;S,o,q;v;g})O=p[L]L={O(I)}r={w(L)}L=r r=m[W]r=r and 4439527-142180 or-1041344+16764320 else i=Y(710613-679797)O=Y(-250617-(-281449))r=p[O]O=r(i)O={}r=p[Y(-167269+198077)]end end else if r<-950269+3769373 then if r<3383849-593202 then r=-371756+3210370 U=-192998+192998 R=#E t=R==U else r=m[z[-665140-(-665141)]]T=a[623157-623155]i=a[-612338-(-612339)]H=r r=H[T]r=r and-426541+12426139 or 14822948-(-411053)end else if r<184806+2903814 then R=432941+-432940 v=-699189-(-699190)U=#E t=K(R,U)R=n(E,t)U=m[Q]o=R-v r=660916+5460231 t=nil f=s(o)U[R]=f R=nil else G=r A=-9311-(-9312)b=L[A]A=false N=b==A r=N and 22625+7639177 or-475823+3957529 I=N end end end else if r<4459346-591346 then if r<2619881-(-1042688)then if r<4298420-768248 then if r<3339175-(-77922)then O={T}r=p[Y(693381-662581)]else r=G r=-348011+6457381 O=I end else O=Y(143951-113124)i=Y(635956+-605114)r=p[O]O=p[i]i=Y(-573298+604140)p[i]=r i=Y(-954324-(-985151))p[i]=O i=m[z[-850297-(-850298)]]r=170917+10163094 T=i()end else if r<-56290+3821708 then r=c(12451933-858875,{K})h={r()}r=p[Y(-93731+124549)]O={w(h)}else T=m[z[-359915+359916]]j=-114340+114342 K=-379756+379757 H=T(K,j)T=-967165-(-967166)i=H==T r=i and-998463+13801926 or 15799491-224487 O=i end end else if r<-874299+5220915 then if r<3608779-(-551153)then H=-752663-(-752695)T=m[z[63394+-63391]]X=-929200-(-929213)i=T%H K=m[z[-353707+353711]]g=384876+-384874 s=m[z[745145-745143]]t=m[z[392815-392812]]E=t-i t=-1011519+1011551 Q=E/t d=X-Q u=g^d n=s/u j=K(n)g=783544-783288 K=4294347917-(-619379)H=j%K u=-17633+17634 j=-329898+329900 K=j^i T=H/K K=m[z[307882+-307878]]s=T%u u=-873851+4295841147 n=s*u j=K(n)s=750583+-685047 K=m[z[-362535-(-362539)]]n=K(T)H=j+n j=231463+-165927 K=H%j n=H-K j=n/s T=nil X=-425261-(-425517)s=-893372+893628 n=K%s H=nil u=K-n s=u/g g=-921021+921277 i=nil u=j%g r=710902-249576 d=j-u K=nil g=d/X j=nil d={n,s,u,g}s=nil u=nil g=nil m[z[879484-879483]]=d n=nil else I=m[T]O=I r=I and 4230113-1030016 or 103907+6005463 end else if r<5117938-267624 then H=12304279-(-339435)T=Y(-569330+600156)O=864635-(-849594)i=T^H r=O-i O=Y(996095+-965283)i=r r=O/i O={r}r=p[Y(-148481-(-179302))]else m[z[-365798-(-365803)]]=O i=nil r=-23265+11747911 end end end end else if r<535601+5574611 then if r<5245074-(-454382)then if r<5954272-518512 then if r<637748+4567712 then if r<5051114-(-136804)then i=m[z[688182-688181]]O=#i i=-735543-(-735543)r=O==i r=r and-921341+6841266 or 181413-(-279913)else r=-291881+11677573 end else O={}r=true m[z[649332+-649331]]=r r=p[Y(139374-108579)]end else if r<5390040-(-283689)then r=79330+535600 n=m[j]O=n else g=276648-276393 r=m[z[-821689+821690]]u=1026944-1026944 T=H s=r(u,g)i[T]=s T=nil r=11419452-(-956478)end end else if r<266344+5651869 then if r<-872251+6676327 then O=Y(425645+-394831)r=p[O]i=m[z[-892088-(-892092)]]K=Y(-428311-(-459118))H=p[K]u=Y(-296180-(-327018))g=D(100003+4303331,{})s=p[u]u={s(g)}s=-736245-(-736247)n={w(u)}j=n[s]K=H(j)H=Y(475663-444846)T=i(K,H)i={T()}O=r(w(i))i=O T=m[z[-977022+977027]]O=T r=T and 21729+7058935 or-454702+5328067 else r=p[Y(-994687+1025489)]O={}end else if r<-175013+6150181 then H=-585345-(-585458)T=m[z[-927677+927679]]i=T*H T=573682+34643189120277 O=i+T i=35184372195235-106403 r=O%i m[z[-742007+742009]]=r T=224167+-224166 i=m[z[884606-884603]]r=-836858+1393931 O=i~=T else m[T]=O r=10233817-912572 end end end else if r<6572056-(-912060)then if r<-554865+7725081 then if r<6074453-(-938877)then if r<-903932+7485017 then U=-4128+4128 R=#E t=R==U r=t and 12793063-(-31393)or 243496+2595118 else U=Y(-51170+81997)r=p[U]U=Y(738551+-707709)p[U]=r r=11058545-(-247784)end else r=4046875-(-826490)H=m[z[-498345-(-498351)]]T=H==i O=T end else if r<8336894-950013 then m[T]=I A=m[q]V=309930+-309929 b=A+V N=L[b]G=X+N N=-910524-(-910780)r=G%N X=r b=m[v]r=-577586+9898831 N=Q+b b=-874107+874363 G=N%b Q=G else E=Y(-783608+814446)g=J()m[g]=O e=Y(-144676+175483)d=-449515-(-449518)r=m[s]X=-687157+687222 O=r(d,X)d=J()m[d]=O r=-333482-(-333482)O=p[E]X=r r=-1038656-(-1038656)Q=r t=C(16609884-52322,{})E={O(t)}r={w(E)}E=r O=-778424+778426 r=E[O]t=r O=Y(-195814+226628)r=p[O]R=m[H]h=p[e]e=h(t)h=Y(-958046-(-988863))x=R(e,h)R={x()}O=r(w(R))R=J()m[R]=O O=943421+-943420 x=m[d]h=x x=-322793-(-322794)e=x r=422317+10927534 x=-774008+774008 U=e<x x=O-e end end else if r<353195+7369805 then if r<8558211-867131 then A=-621043+621045 r=-137444+3619150 b=L[A]A=m[S]N=b==A I=N else h=X==Q r=8835566-248040 x=h end else if r<133732+7667072 then e=845755-845754 r=m[s]U=-836602+836608 h=r(e,U)r=Y(49356-18529)U=Y(844580-813753)p[r]=h e=p[U]U=-655540+655542 r=e>U r=r and 9092661-(-840442)or 6107994-(-770936)else m[T]=x r=m[T]r=r and 10090069-732983 or 14820133-243048 end end end end end else if r<11655202-(-57698)then if r<10892086-420589 then if r<-781240+10130966 then if r<1015551+8221578 then if r<820601+8382796 then if r<8631300-(-288105)then r=true H=Y(-372396+403226)i=a T=J()m[T]=r O=p[H]s=Y(-870011+900849)j=J()H=Y(595772-564978)r=O[H]H=J()K=J()m[H]=r r=y(1996381-129060,{})m[K]=r r=false u=c(5393732-112803,{j})m[j]=r n=p[s]s=n(u)O=s r=s and-894524+6532328 or 473839+141091 else r=true r=r and 4945718-(-243048)or 3639695-(-38625)end else d=Y(745493-714678)r=365611+7061688 g=p[d]O=g end else if r<129380+9192274 then L=nil o=B(o)r=-454766+11804617 f=B(f)S=B(S)q=B(q)v=B(v)W=B(W)else h=m[T]r=h and 7304574-(-406893)or-378412+8965938 x=h end end else if r<9341452-(-466798)then if r<9650676-243560 then r=-989119+16276882 else e=Y(-325802+356632)h=p[e]r=-133604+15797698 e=Y(-840890+871729)u=d x=h[e]h=x(i,u)x=m[z[-946167-(-946173)]]e=x()R=h+e e=-905467-(-905468)t=R+n u=nil R=114276+-114020 E=t%R n=E R=H[T]h=n+e x=K[h]t=R..x H[T]=t end else if r<9700570-(-334122)then f=Y(-280297+311139)e=Y(772686-741879)r=p[e]U=p[f]e=r(U)r=Y(889404+-858577)p[r]=e r=-944509+12250838 else r=true r=r and 954046+2657712 or 10645477-(-939901)end end end else if r<10739269-(-609715)then if r<-513392+11702953 then if r<478511+10567166 then if r<540145+10139079 then T=-774648+774649 H=m[z[-690869+690878]]r={}i=r K=H r=12076689-(-299241)H=-707126+707127 j=H H=-223335+223335 n=j<H H=T-j else s=nil n=nil r=483055+2880887 K=nil end else E=Y(-285746-(-316586))Q=p[E]r=599923+12115985 E=Y(34913+-4098)X=Q[E]g=X end else if r<-351147+11682254 then r=-442350+11828042 else r=m[z[-293279-(-293289)]]T=m[z[456366+-456355]]i[r]=T r=m[z[665921-665909]]T={r(i)}O={w(T)}r=p[Y(362907-332074)]end end else if r<11866229-334570 then if r<23393+11329963 then f=not U x=x+e O=x<=h O=f and O f=x>=h f=U and f O=f or O f=519407-(-599859)r=O and f O=8548261-(-781176)r=r or O else r=true r=r and-947389+8724906 or 5225919-(-678645)end else if r<-452718+12040797 then r=p[Y(526328-495535)]O={}else r=-985727+11319738 end end end end else if r<14311657-524080 then if r<12608596-(-212391)then if r<13411529-763000 then if r<12378197-169765 then if r<12314019-419117 then r=m[z[573810+-573803]]r=r and-217639+14293973 or 99939+10568419 else r=4283747-919805 end else H=H+j T=H<=K s=not n T=s and T s=H>=K s=n and s T=s or T s=5899540-206950 r=T and s T=12391066-1043776 r=r or T end else if r<13542516-818233 then O=g r=d r=g and-358827+7786126 or-858363+10095125 else r=O and 821049+4890485 or 10785705-(-938941)end end else if r<12677517-(-333290)then if r<11853842-(-1045696)then t={}o=Y(-898799-(-929597))R=J()m[R]=t X=nil L=Y(-545073+575909)U=C(-1014591+6202333,{R;g;d,j})f=J()t=J()m[t]=U u=nil E=nil U={}K=nil m[f]=U U=p[o]N=nil v={}S=m[f]s=nil n=nil W=Y(233895+-203051)s=-529328+1548383492434 q={[W]=S,[L]=N}o=U(v,q)U=y(817337+1978268,{f;R,Q;g,d,t})u=823802+29158348249113 d=B(d)j=B(j)H=o T=U f=B(f)t=B(t)R=B(R)Q=B(Q)n=Y(540131-509296)g=B(g)E=Y(505456+-474633)j=T(n,s)R=Y(-795473-(-826298))O={}K=H[j]j=Y(-908656-(-939453))g=668533+23304129323346 p[j]=K s=Y(-589042+619853)n=T(s,u)j=H[n]n=Y(-308138+338979)p[n]=j u=Y(951456-920637)s=T(u,g)n=H[s]U=10592+9698332113384 u=Y(404077+-373240)s=Y(-644430-(-675253))d=Y(-807609+838414)p[s]=n s=p[u]g=p[d]Q=p[E]t=T(R,U)E=H[t]X=Q..E H=nil Q=Y(968702+-937899)T=nil Q=g[Q]d={Q(g,X)}u=s(w(d))s=u()r=p[Y(779768+-748937)]else N=-525871-(-525872)G=L[N]r=7582407-205286 I=G end else if r<12806271-(-548145)then T=m[z[818617+-818614]]H=-20448-(-20449)i=T~=H r=i and 4817779-938237 or 1274695-717622 else t=R v=t E[t]=v r=607411+15927622 t=nil end end end else if r<189798+15388942 then if r<522480+14723788 then if r<-1026368+15651649 then if r<14854467-353899 then H=365995-365995 i=Y(359898-329066)r=p[i]T=m[z[467638-467630]]i=r(T,H)r=11521344-852986 else r=true r=3490570-(-187750)end else r={}m[z[308204-308202]]=r j=35184373089023-1000191 O=m[z[-286694-(-286697)]]K=O s=-336938+337193 O=T%j m[z[297129+-297125]]=O n=T%s s=-283559-(-283561)j=n+s d=974206+-974205 m[z[432045+-432040]]=j X=d u=Y(-716022+746852)s=p[u]u=Y(-41505+72333)n=s[u]s=n(i)u=166501+-166500 n=Y(154853+-124019)H[T]=n n=-752447-(-752503)r=-659444+16323538 g=s d=196454+-196454 Q=X<d d=u-X end else if r<15448122-6880 then R=B(R)Q=nil s=B(s)H=B(H)r=16802145-267112 H=nil X=nil E=nil j=B(j)t=nil u=nil u=Y(-477295+508135)T=B(T)Q=J()d=B(d)R=-865403-(-865659)T=nil K=B(K)g=B(g)t=160678-160677 n=nil d=J()g=Y(-184102+214932)U=R n=Y(126460-95651)j=p[n]n=Y(-1004031+1034835)K=j[n]j=J()m[j]=K s=Y(-945213+976022)n=p[s]s=Y(-260376-(-291177))K=n[s]X={}s=p[u]u=Y(790814-759992)n=s[u]u=p[g]g=Y(-332970+363780)R=-189349-(-189350)s=u[g]u=61986+-61986 g=J()f=R m[g]=u u=-717236-(-717238)m[d]=u u={}m[Q]=X X=-204326+204326 E={}R=-779576-(-779576)o=f<R R=t-f else T=m[z[514930-514928]]r=1024832+11778631 H=m[z[260907-260904]]i=T==H O=i end end else if r<16625102-791545 then if r<653684+15055975 then E=not Q d=d+X u=d<=g u=E and u E=d>=g E=Q and E u=E or u E=9832908-259240 r=u and E u=583794+10248409 r=r or u else G=m[T]I=G r=G and 6624+12905386 or 1011263+6365858 end else if r<-593522+17145048 then R=R+f t=R<=U v=not o t=v and t v=R>=U v=o and v t=v or t v=667253+13019437 r=t and v t=63586+2724339 r=r or t else O=7869457-779576 H=-857147+9478979 T=Y(359538-328746)i=T^H r=O-i i=r O=Y(-7314-(-38113))r=O/i O={r}r=p[Y(-69686-(-100515))]end end end end end end end r=#Z return w(O)end,function(p,Y)local w=H(Y)local a=function(a,z,Z,P,O)return r(p,{a,z,Z;P;O},Y,w)end return a end,function(p)i[p]=i[p]-(342060-342059)if i[p]==622195+-622195 then i[p],m[p]=nil,nil end end,function(p,Y)local w=H(Y)local a=function(a,z,Z,P)return r(p,{a;z;Z,P},Y,w)end return a end,function(p,Y)local w=H(Y)local a=function(...)return r(p,{...},Y,w)end return a end,{},616627+-616627,function(p)for Y=-433964-(-433965),#p,-958462+958463 do i[p[Y]]=i[p[Y]]+(-586482+586483)end if a then local r=a(true)local w=Z(r)w[Y(227879+-197035)],w[Y(427309+-396485)],w[Y(713526+-682706)]=p,K,function()return-112355+-3109632 end return r else return z({},{[Y(-580402+611226)]=K;[Y(933240-902396)]=p,[Y(-590095-(-620915))]=function()return-3938841-(-716854)end})end end return(j(8572582-(-40033),{}))(w(O))end)(getfenv and getfenv()or _ENV,unpack or table[Y(-877917-(-908732))],newproxy,setmetatable,getmetatable,select,{...})end)(...)
