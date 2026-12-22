init = function()
  glitch=false
  menu=true
  px=-120
  py=0
  sane=10
  clock=0
  dish2=-55
  dish1=55
  pivot=0
  item=""
  rockx=80
  rocky=-55
  featherx=30
  feathery=-51
  ironbarx=-30
  ironbary=-51
  goldbarx=130
  goldbary=-51
  flame=1
  ghostx=300
  pills=1
  goldmult=1
win=true
hotbary=-120
end
unlock = function()
rocklock=0
featherlock=0
ironlock=0
goldlock=0
end
int = function()
   dish2=-55
  dish1=55
  pivot=0
  item=""
  rockx=80
  rocky=-55
  featherx=30
  feathery=-51
  ironbarx=-30
  ironbary=-51
  goldbarx=130
  goldbary=-51 end

update = function() 
 
  //clock
  if 1==1 then 
  if stop==0 then if clock==0  then stop=1 after 1  seconds do stop =0 clock=clock+1 end end end
 if clock==1 then gtime=gtime+1 end
 if gtime==30 then time=time+1  end
 if Stop==0 then if clock==0   then Stop=1 after 0.5 seconds do Stop =0 clock=clock+0.5 end end end
   if StP==0 then if clock==0   then StP=1 after 0.15 seconds do StP =0 clock=clock+0.15 end end end
  if StoP==0 then if clock==0   then StoP=1 after 0.05 seconds do StoP =0 clock=clock+0.05 end end end
  if STop==0 then if clock==0   then STop=1 after 0.25 seconds do STop =0 clock=clock+0.25 end end end
 if clock>0 then after 0.01 seconds do clock=0 end end
 end
 //clock
  //scale limits 
  if 1==1 then 
  if pivot>30 then pivot=30 end
  if pivot<-30  then pivot=-30 end
  end
  //scale limits 
  //
  //  item present detection
  if 1==1 then 
    if placed1==true and placed2==false  then  pivot=pivot-1 end
    if placed2==true and placed1==false then  pivot=pivot+1 end 
    if placed1==false and placed2==false then if pivot>0 then pivot=pivot-1 elsif pivot<0 then pivot=pivot+1 end end
     if placed1==true and placed2==true then 
       if item1w>item2w then pivot=pivot-1 end
       if item1w<item2w then pivot=pivot+1 end
       if item1w==item2w then if pivot>0 then pivot=pivot-1 elsif pivot<0 then pivot=pivot+1 end 
         end
         

     end
     end
  //  item present detection
  
  //

 // item weight detection
 if 1==1 then
 if featherlock==1 then feather1w=fvalue else feather1w=0 end
 if rocklock==1 then rock1w=ivalue-fvalue else rock1w=0 end
 if ironlock==1 then iron1w=ivalue else iron1w=0 end
 if goldlock==1 then gold1w=tp else gold1w=0  end
 item1w=feather1w+rock1w+iron1w+gold1w 
if featherlock==2 then feather2w=fvalue else feather2w=0 end
 if rocklock==2 then rock2w=ivalue-fvalue else rock2w=0  end
 if ironlock==2 then iron2w=ivalue else iron2w=0 end
 if goldlock==2 then gold2w=tp else  gold2w=0 end
 item2w=feather2w+rock2w+iron2w+gold2w 
end
// item weight detection
//
  // weight calculations
  if 1==1 then
  if item2>item1 then heavy2=true end
  if item2<item1 then heavy1=true end
  end
  // weight calculations
  //
  //fall
   if 1==1 then
     
     if rocky>-55 then  rocky=rocky-2 end 
     if ironbary>-50 then  ironbary=ironbary-2 end 
     if goldbary>-50 then  goldbary=goldbary-2 end 
     if  feathery>-50 then  feathery=feathery-2 end 
     end
  //fall
  //  
 // item selection
if 1==1 then
  if rocky <=mouse.y and rocky>=mouse.y-25 or rocky>=mouse.y  and rocky<=mouse.y+25 then 
  if rockx<=mouse.x and rockx>=mouse.x-25 or rockx>=mouse.x and rockx<=mouse.x+25  then 
 if mouse.press then after 0.1 seconds do if rockactive==false then rockactive=true  lastactive="rock" else rockactive=false end end end end end

 
  if ironbary <=mouse.y and ironbary>=mouse.y-25 or ironbary>=mouse.y  and ironbary<=mouse.y+25 then 
  if ironbarx<=mouse.x and ironbarx>=mouse.x-25 or ironbarx>=mouse.x and ironbarx<=mouse.x+25  then 
 if mouse.press then after 0.1 seconds do  if ironactive==false then ironactive=true  lastactive="iron" else ironactive=false end end end  end end
 
 
  if goldbary <=mouse.y and goldbary>=mouse.y-25 or goldbary>=mouse.y  and goldbary<=mouse.y+25 then 
  if goldbarx<=mouse.x and goldbarx>=mouse.x-25 or goldbarx>=mouse.x and goldbarx<=mouse.x+25  then 
 if mouse.press then after 0.1 seconds do   if goldactive==false then goldactive=true  lastactive="gold" else goldactive=false end end  end end end
 

  if feathery <=mouse.y and feathery>=mouse.y-25 or feathery>=mouse.y  and feathery<=mouse.y+25 then 
  if featherx<=mouse.x and featherx>=mouse.x-25 or featherx>=mouse.x and featherx<=mouse.x+25  then 
 if mouse.press then after 0.1 seconds do  if featheractive==false then featheractive=true  lastactive="feather" else featheractive=false end end end end end
  end
 // item selection
 
 
  // object to item
  if 1==1 then 
 if rockactive==true then rockx=itemx rocky=itemy end
 if ironactive==true then ironbarx=itemx ironbary=itemy end
 if goldactive==true then goldbarx=itemx goldbary=itemy end
 if featheractive==true then featherx=itemx feathery=itemy end end
  // object to item
  //
  // item to mouse
  if 1==1 then 
      
    itemx=mouse.x
    itemy=mouse.y 
    
  end 
   // item to mouse
//
// item lock
  if 1==1 then

if pivot+10 <=mouse.y and pivot+10>=mouse.y-25 or pivot+10>=mouse.y  and pivot+10<=mouse.y+25 then 
  if dish1<=mouse.x and dish1>=mouse.x-25 or dish1>=mouse.x and dish1<=mouse.x+25  then  
 if mouse.press then   if placed1== false then placed1= true 
  if featheractive==true  then featherlock=1 end 
   if rockactive==true  then rocklock=1 end 
    if ironactive==true  then ironlock=1 end 
     if goldactive==true  then goldlock=1 end 
  
   else placed1=false  
     if featherlock==1 then featherlock=0 end
    if rocklock==1 then rocklock=0 end 
    if ironlock==1 then ironlock=0 end
    if goldlock==1 then goldlock=0 end end end end end
  end
// item lock
//
//buttons

//shop buttons
if 1==1 then
  if shop==true then
//40, -80 
  if -80 <=mouse.y and -80>=mouse.y-25 or -80>=mouse.y  and -80<=mouse.y+25 then 
  if 40<=mouse.x and 40>=mouse.x-25 or 40>=mouse.x and 40<=mouse.x+25  then  
 if mouse.press then pillbuy=true   end end end  
 
   if -80 <=mouse.y and -80>=mouse.y-25 or -80>=mouse.y  and -80<=mouse.y+25 then 
  if -130<=mouse.x and -130>=mouse.x-25 or -130>=mouse.x and -130<=mouse.x+25  then  
 if mouse.press then crossbuy=true   end end end  
 
  
   if -80 <=mouse.y and -80>=mouse.y-25 or -80>=mouse.y  and -80<=mouse.y+25 then 
  if 190<=mouse.x and 190>=mouse.x-25 or 190>=mouse.x and 190<=mouse.x+25  then  
 if mouse.press then emfbuy=true   end end end  
   
  
  //-160 55
    if 55 <=mouse.y and 55>=mouse.y-25 or 55>=mouse.y  and 55<=mouse.y+25 then 
  if -160<=mouse.x and -160>=mouse.x-25 or -160>=mouse.x and -160<=mouse.x+25  then  
 if mouse.press then letterbuy=true   end end end  
  end end
//shop buttons
if 1==1 then
  
  if -63 <=mouse.y and -63>=mouse.y-25 or -63>=mouse.y  and -63<=mouse.y+25 then 
  if 149.5<=mouse.x and 149.5>=mouse.x-25 or 149.5>=mouse.x and 149.5<=mouse.x+25  then  
 if mouse.press then hotbar=false   end end end  
  
//149.5-95
if -95 <=mouse.y and -95>=mouse.y-25 or -95>=mouse.y  and -95<=mouse.y+25 then 
  if 149.5<=mouse.x and 149.5>=mouse.x-25 or 149.5>=mouse.x and 149.5<=mouse.x+25  then  
 if mouse.press then hotbar=true   end end end  
 
if -90 <=mouse.y and -90>=mouse.y-25 or -90>=mouse.y  and -90<=mouse.y+25 then 
  if -70<=mouse.x and -70>=mouse.x-25 or -70>=mouse.x and -70<=mouse.x+25  then  
 if mouse.press then int()   end end end 
 //-120 -90
 if -90 <=mouse.y and -90>=mouse.y-25 or -90>=mouse.y  and -90<=mouse.y+25 then 
  if -120<=mouse.x and -120>=mouse.x-25 or -120>=mouse.x and -120<=mouse.x+25  then  
 if mouse.press then shop=true   end end end 
 //-70,85,
  if 85 <=mouse.y and 85>=mouse.y-25 or 85>=mouse.y  and 85<=mouse.y+25 then 
  if -70<=mouse.x and -70>=mouse.x-25 or -70>=mouse.x and -70<=mouse.x+25  then  
 if mouse.press then shop=false  end end end 
 //-68.5 -58
 if -58 <=mouse.y and -58>=mouse.y-5 or -58>=mouse.y  and -58<=mouse.y+5 then 
  if -68.5<=mouse.x and -68.5>=mouse.x-5 or -68.5>=mouse.x and -68.5<=mouse.x+5  then  
 if mouse.press then digit1=digit1+1   end end end 
 //-68.5 -121
  if -58 <=mouse.y and -58>=mouse.y-5 or -58>=mouse.y  and -58<=mouse.y+5 then 
  if -121<=mouse.x and -121>=mouse.x-5 or -121>=mouse.x and -121<=mouse.x+5  then  
 if mouse.press then digit1=digit1-1  end end end 
  
   if -58 <=mouse.y and -58>=mouse.y-5 or -58>=mouse.y  and -58<=mouse.y+5 then 
  if -96<=mouse.x and -96>=mouse.x-5 or -96>=mouse.x and -96<=mouse.x+5  then  
 if mouse.press then Pprice=price pressed=true  end end end 
 if  pressed==true  then if Pprice==trueprice then win=true else wrong=true end end
   //0 -10
   if -10 <=mouse.y and -10>=mouse.y-25 or -10>=mouse.y  and -10<=mouse.y+25 then 
  if -0<=mouse.x and -0>=mouse.x-25 or -0>=mouse.x and -0<=mouse.x+25  then  
 if mouse.press and menu==true then menu=false  ghosty=0 ghostx=300  end end end
 //-160 70
    if 70 <=mouse.y and 70>=mouse.y-25 or 70>=mouse.y  and 70<=mouse.y+25 then 
  if -140<=mouse.x and -140>=mouse.x-25 or -140>=mouse.x and -140<=mouse.x+25  then  
 if mouse.press and menu==true then gogithub=true   end end end
 //160 70
    if 70 <=mouse.y and 70>=mouse.y-25 or 70>=mouse.y  and 70<=mouse.y+25 then 
  if 140<=mouse.x and 140>=mouse.x-25 or 140>=mouse.x and 140<=mouse.x+25  then  
 if mouse.press and menu==true then tutorial=true tutor=1  T1C=gtime  end end end
 //
 
 nd 
   //
end
//buttons
    
// item lock 2 
if 1==1 then 
  if -pivot+10 <=mouse.y and -pivot+10>=mouse.y-25 or -pivot+10>=mouse.y  and -pivot+10<=mouse.y+25 then 
  if dish2<=mouse.x and dish2>=mouse.x-25 or dish2>=mouse.x and dish2<=mouse.x+25  then 
 if mouse.press then  if placed2== false then placed2= true  
   if featheractive==true  then featherlock=2 end 
   if rockactive==true  then rocklock=2 end 
    if ironactive==true  then ironlock=2 end 
     if goldactive==true  then goldlock=2 end 
   else placed2=false 
    if featherlock==2 then featherlock=0 end
    if rocklock==2 then rocklock=0 end 
    if ironlock==2 then ironlock=0 end
    if goldlock==2 then goldlock=0 end end end end end

end
// item lock 2 
//
//counter
if 1==1 then 
if digit1>9 then digit1=0 digit2=digit2+1 end
if digit1<0 then digit1=9 digit2=digit2-1 end
if digit2<0 then digit2=9 digit3=digit3-1 end
if digit2>9 then digit2=0 digit3=digit3+1 end
price=digit1+(digit2*10) + (digit3*100)
end
//counter
//background animations
//flame
if 1==1 then 
 if flame==1 then after 0.37672 seconds do flame=2 end end
if flame==2 then  after 0.156 seconds do flame=1 end end
if flame==2  then  after 4  seconds do flame=3 end end
end
//flame
//lightning
if 1==1 then
  if lightningactive==false then lightning=0 end
if lightningactive==true then

if lightning==1 or lightning==3 then after 0.6 seconds do lightning=0 lightning=2 end end
if lightning==2 then  after 0.1 seconds do lightning=1 end end
if lightning==2  then  after 0.4  seconds do lightning=3 end end
end end
//lightning
//
// sky
if 1==1 then
if time==1 then window="window1"end
if time==2 then window="window2"end
if time==3 then window="window3"end
if time==4 then window="window4"end
if time==5 then window="window5"end
if time==6 then window="window6"end
end
// sky
//
//
//ghosts
if ghost>4 then ghost=1 end
//ghosts
//
//ghostdrift
if 1==1 then
if ghostx>110 then ghostx=ghostx-1 end
if clock==0.25 then 
drift=random.next(1) end

if drift>0 and drift< 0.25 then
  ghosty=ghosty+0.1
end
if drift>0.25 and drift< 0.5 then
  ghosty=ghosty-0.1
end
if drift>0.5 and drift< 0.75 then
  ghostx=ghostx+0.05
end
if drift>0.75 and drift< 1 then
  ghostx=ghostx-0.05
 end
if angry==true then 
  
if drift>0 and drift< 0.25 then
  ghosty=ghosty+0.1
end
if drift>0.25 and drift< 0.5 then
  ghosty=ghosty-0.1
end
if drift>0.5 and drift< 0.75 then
  ghostx=ghostx+0.2
end
if drift>0.75 and drift< 1 then
  ghostx=ghostx-0.2
end end
end
//ghostdrift
//
//clock2
if 1==1 then
 if clock<0 then after 0.001 seconds do clock=0 end end 
end end
//clock2

draw = function()
  //sprites 
  if 1==1 then 
     screen.setDrawRotation(0)
        screen.drawSprite("black",-0,10,1000)
   screen.drawSprite("background",-0,10,450)
     if sane==-1 then ggtime=gtime+10 sane=-2 end 
     if sane<0 and gtime>ggtime+3 then init()  end
     if sane<0 and gtime>ggtime then  screen.drawSprite("glitchedbackground",-0,10,450)  end
    screen.drawSprite(window,-0,10,450)
      if lightning==1 then  screen.drawSprite("lightning1",-0,10,450) end
             if lightning==2 then    screen.drawSprite("lightning2",-0,10,450) end
                if lightning==3 then   screen.drawSprite("lightning3",-0,10,450) end
        screen.drawSprite("frame",-0,10,450)
    
      screen.drawSprite("light",-138,66,80)
           if sane==-2 then lgtime=gtime+5 sane=-3 end
           if sane<0 and gtime>lgtime then   screen.drawSprite("lightglitch",-138,66,80) end
   if flame==1 then   screen.drawSprite("flame1",-138,66,80) end
     if flame==2 then   screen.drawSprite("flame2",-138,66,80) end
     if flame==3 then   screen.drawSprite("flame3",-138,66,80) end
     
     screen.drawText(fvalue,100,10,30, "rgba(200,150,80)") 
   screen.drawText(ivalue,100,-15,30, "rgba(200,150,80)") 
     if ghost== 1 and glitch==false then screen.drawSprite("ghosts/bowler",ghostx,ghosty,150) end

     if ghost==2  and glitch==false then  screen.drawSprite("ghosts/glasses",ghostx,ghosty,150) end

          if angry==true then  screen.drawSprite("ghosts/angry",ghostx,ghosty,150) end
                         if ghost==3 and glitch==false then  screen.drawSprite("ghosts/good",ghostx,ghosty,150) end
            if angry==true and ghost==3  and glitch==false  then  screen.drawSprite("ghosts/angrygood",ghostx,ghosty,150) end

     if ghost==4 and glitch==false and evilemf==false  then  screen.drawSprite("ghosts/evil",ghostx,ghosty,150) end
        if angry==true and ghost==4 and glitch==false  then  screen.drawSprite("ghosts/angryevil",ghostx,ghosty,150) end
   screen.drawSprite(item,itemx,itemy,55)
   screen.setDrawRotation(pivot)
  screen.drawSprite("beem",0,40,155)
     if sane==-4 then bgtime=gtime+2 sane=-5 end
           if sane<-4 and gtime>bgtime then      screen.drawSprite("glitchbeem",0,40,155) end

  screen.setDrawRotation(0)
     screen.drawSprite("shelf",-0,10,450)
  end
//  sprites 
if 1==1 then
  screen.drawSprite("pipe",-0,-0,170)   
  if sane==-5 then pgtime=gtime+1 sane=-6 end
           if sane<-5 and gtime>pgtime then screen.drawSprite("glitchpipe",0,0,170) end
   screen.drawSprite("price",-98,-35,120)
  if pressed==true then screen.drawSprite("pressed",-98,-35,120) end
   screen.drawText(digit1,-72.5,-32,30, "rgba(200,100,30)") 
   screen.drawText(digit2,-95,-32,30, "rgba(200,100,30)") 
   screen.drawText(digit3,-117,-32,30, "rgba(200,100,30)") 
      screen.drawText("-",-121.5,-57.5,10, "rgba(250,250,250)") 
            screen.drawText("+",-69,-57.5,10, "rgba(250,250,250)") 
                screen.drawText(goldmult,168,20,20, "rgba(200,150,30)") 
                 
            
        if sane==-3 then ptime=gtime+6 sane=-4 end
           if sane<-3 and gtime>ptime then    screen.drawSprite("priceglitch",-98,-35,120) end
 
   
  screen.drawSprite("chain",dish1,pivot+30,80)
  if sane==-6 then ctime=gtime+3 sane=-7 end
           if sane<-6 and gtime>ctime then screen.drawSprite("chain1glitch",dish1,pivot+30,80) end
  
    screen.drawSprite("chain2",dish2,-pivot+30,80)
    if sane==-7 then c2time=gtime+4 sane=-8 end
           if sane<-7 and gtime>c2time then  screen.drawSprite("chain2glitch",dish2,-pivot+30,80) end

  screen.drawSprite("dish1",dish1,pivot+10,80)  
  
  if sane==-8 then d1time=gtime+5 sane=-9 end
           if sane<-8 and gtime>d1time then  screen.drawSprite("dish1glitch",dish1,pivot+10,80)  end
 
    screen.drawSprite("dish2",dish2,-pivot+10,80)
    if sane==-9 then d2time=gtime+6 sane=-10 end
           if sane<-9 and gtime>d2time then    screen.drawSprite("dish2glitch",dish2,-pivot+10,80) end
    

  screen.drawSprite("feather",featherx,feathery,55)
    screen.drawSprite("rock",rockx,rocky,55)
  screen.drawSprite("ironbar",ironbarx,ironbary,55)
  screen.drawSprite("goldbar",goldbarx,goldbary,55)

  screen.drawSprite("reset",-70,-90,80)

    screen.drawSprite("shopbutton",-120,-90,80)
      screen.drawText("SHOP",-120,-90,12, "rgba(200,100,30)")
  screen.drawText("RESET",-70,-90,12, "rgba(200,100,30)") 
              if ghost== 1 and glitch==true then screen.drawSprite("ghosts/glitch",0,-0,300) end
              if ghost==3 and glitch==true then  screen.drawSprite("ghosts/goodglitch",0,-0,320) end
             if ghost==2 and glitch==true then  screen.drawSprite("ghosts/glassglitch",0,-0,320) end
             if ghost==4 and glitch==true then  screen.drawSprite("ghosts/evilglitch",0,-0,230) end
             if ggr==true and glitch==true then  screen.drawSprite("ghosts/glitchemf",0,-0,230) end
               if glitch1==true  then screen.drawSprite("ghosts/glitch1",ghosx,ghosty,230) end
            
end
if pprice==trueprice then san1=san1+1 end
if pprice>0 and pprice==trueprice==false then san2=san2+1 end
if san2>120 then san2=0 sane=sane-1 end

if fvalue>=ivalue then rd=random.next()*10 fvalue=rnd  rd=random.next()*10 after 0.1 seconds do ivalue=rnd  end end

if win==true then pressed=false 
  if ghost==4 then   screen.drawSprite("textbox",ghostx,ghosty+75,50)    screen.drawText("thx",ghostx,ghosty+75,15, "rgba(200,100,30)")  else
  screen.drawSprite("textbox",ghostx,ghosty+45,50)    screen.drawText("thx",ghostx,ghosty+45,15, "rgba(200,100,30)") end
  
  after 2 seconds do ghostx=ghostx+2 after 1 seconds do unlock()
 rd=random.next()*10 fvalue=rnd  rd=random.next()*10 after 0.1 seconds do ivalue=rnd  rd=random.next()*5 after 0.1 seconds do goldmult=rnd  price=0 digit1=0 digit2=0 ghost=ghost+1   ghostx=300 ghosty=0 win=false end end end end end

 if wrong==true then after 2 seconds do unlock() pressed=false angry=true  wrong=false   end end
  if wrong==true and  angry==true then pressed=false after 3 seconds do glitch=true after 2 seconds do glitch=false angry=false  ivalue=rnd  price=0 digit1=0 digit2=0 ghost=ghost+1   ghostx=300 ghosty=0  wrong=false sanity=sanity-3  end  end
  end
  if glitch==true then if clock==1 then sane=sane-1 end end
//  sprites 
//locked
if 1==1 then 
if featherlock==2 then featherx=dish2-3 feathery=-pivot+23 end
if featherlock==1 then featherx=dish1-3 feathery= pivot+23 end
//
if rocklock==2 then rockx=dish2-3 rocky=-pivot+23 end
if rocklock==1 then rockx=dish1-3 rocky= pivot+23 end
//
if ironlock==2 then ironbarx=dish2 ironbary=-pivot+23 end
if ironlock==1 then ironbarx=dish1-0.1 ironbary= pivot+23 end
//
if goldlock==2 then goldbarx=dish2 goldbary=-pivot+23 end
if goldlock==1 then goldbarx=dish1-0.1 goldbary= pivot+23 end
end
//locked
//
//rnd number generator
if 1==1 then
if rd>0 and rd<1 then rnd=10  end 
if rd>1 and rd<2 then rnd=1 end 
if rd>2 and rd<3 then rnd=2 end 
if rd>3 and rd<4 then rnd=3 end 
if rd>4 and rd<5 then rnd=4 end 
if rd>5 and rd<6 then rnd=5 end 
if rd>6 and rd<7 then rnd=6 end 
if rd>7 and rd<8 then rnd=7 end 
if rd>8 and rd<9 then rnd=8 end 
if rd>9 then rd=9 end  end
//rnd number generator
//
//para set
if 1==1 then
para=random.next()
parar=random.next()
parai=random.next()
parag=random.next()
end
//para set

if glitch==true then after 1 seconds do flame=0 end
//glitcheffects
if 1==1 then
if para>0.5 then featherx=featherx-drift*15   end
if para<0.5 then featherx=featherx+drift*15  end
  
if para>0.5 then feathery=feathery-drift*5   end
if para<0.5 then feathery=feathery+drift*5+7  end

if parar>0.5 then rockx=rockx-drift*15   end
if parar<0.5 then rockx=rockx+drift*15  end
  
if parar>0.5 then rocky=rocky-drift*5   end
if parar<0.5 then rocky=rocky+drift*5+3  end


if parar>0.5 then ironbarx=ironbarx-drift*8   end
if parar<0.5 then ironbarx=ironbarx+drift*8  end
  
if parai>0.5 then ironbary=rocky-drift*5   end
if parai<0.5 then ironbary=ironbary+drift*5+3  end

if parag>0.5 then goldbarx=goldbarx-drift*8   end
if parag<0.5 then goldbarx=goldbarx+drift*8  end
  
if parag>0.5 then goldbary=goldbary-drift*5   end
if parag<0.5 then goldbary=goldbary+drift*5+3  end

if para>0.5 then dish1=dish1-drift*1   end
if para<0.5 then dish1=dish1+drift*1  end

if para>0.5 then dish2=dish2-drift*1   end
if para<0.5 then dish2=dish2+drift*1  end
end
//glitcheffects
end
//
//sounds 
if 1==5 then
if time==3 or time==5 then audio.playMusic("creepychurchbells",0.10) end
if sane<=5 then audio.playMusic("whispers",0.1) end
if sane<=4 then audio.playMusic("whispers",0.2) end
if sane<=3 then audio.playMusic("whispers",0.4) end
if sane<=2 then audio.playMusic("whispers",0.6) end
if sane<=1 then audio.playMusic("whispers",0.8) end
if sane<0 then audio.playMusic("whispers",0.8) end
audio.playMusic("hbeatscreepyeffect2554551",0.20)
if glitch==true and clock==0.25 then audio.playSound("1",1)  end end



//sounds
//
//sanity effects
if 1==1 then
if sane<0 and clock==1 then if glitch==true then glitch=false else glitch=true end end

if sane<0 and clock==0.25 then ghost=ghost+1 end

if sane<1 then after 1 seconds do flame=0 end
  
if para>0.5 then featherx=featherx-drift*5   end
if para<0.5 then featherx=featherx+drift*5  end
  
if para>0.5 then feathery=feathery-drift*2   end
if para<0.5 then feathery=feathery+drift*2+3  end

if parar>0.5 then rockx=rockx-drift*5   end
if parar<0.5 then rockx=rockx+drift*5  end
  
if parar>0.5 then rocky=rocky-drift*2   end
if parar<0.5 then rocky=rocky+drift*2+3  end


if parar>0.5 then ironbarx=ironbarx-drift*1  end
if parar<0.5 then ironbarx=ironbarx+drift*1  end
  
if parai>0.5 then ironbary=ironbary-drift*5   end
if parai<0.5 then ironbary=ironbary+drift*5+3  end

if parag>0.5 then goldbarx=goldbarx-drift*1   end
if parag<0.5 then goldbarx=goldbarx+drift*1  end
  
if parag>0.5 then goldbary=goldbary-drift*5   end
if parag<0.5 then goldbary=goldbary+drift*5+3  end

if para>0.5 then dish1=dish1-drift*1   end
if para<0.5 then dish1=dish1+drift*1  end

if para>0.5 then dish2=dish2-drift*1   end
if para<0.5 then dish2=dish2+drift*1  end
end




if sane<2 then after 1 seconds do flame=0 end
  
if para>0.5 then featherx=featherx-drift*0.2   end
if para<0.5 then featherx=featherx+drift*0.2  end
  
if para>0.5 then feathery=feathery-drift*0.1   end
if para<0.5 then feathery=feathery+drift*0.1  end
if parar>0.5 then rockx=rockx-drift*0.2  end
if parar<0.5 then rockx=rockx+drift*0.2  end
  
if parar>0.5 then rocky=rocky-drift*0.1   end
if parar<0.5 then rocky=rocky+drift*0.1  end


if parar>0.5 then ironbarx=ironbarx-drift*0.1  end
if parar<0.5 then ironbarx=ironbarx+drift*0.1  end
  
if parai>0.5 then ironbary=ironbary-drift*0.1  end
if parai<0.5 then ironbary=ironbary+drift*0.1  end

if parag>0.5 then goldbarx=goldbarx-drift*0.5   end
if parag<0.5 then goldbarx=goldbarx+drift*0.5  end
  
if parag>0.5 then goldbary=goldbary-drift*0.1   end
if parag<0.5 then goldbary=goldbary+drift*1+0.1  end

if para>0.5 then dish1=dish1-drift*0.1   end
if para<0.5 then dish1=dish1+drift*0.1  end

if para>0.5 then dish2=dish2-drift*0.1   end
if para<0.5 then dish2=dish2+drift*0.1 end
end end
//sanity effects
//
//sanitybar
if 1==1 then  
if sane==10 then screen.drawSprite("sane1",140,87,100)
elsif sane==9 then screen.drawSprite("sane2",140,87,100)
elsif sane==8 then screen.drawSprite("sane3",140,87,100)
elsif sane==7 then screen.drawSprite("sane4",140,87,100)
elsif sane==6 then screen.drawSprite("sane5",140,87,100)
elsif sane==5 then screen.drawSprite("sane6",140,87,100)
elsif sane==4 then screen.drawSprite("sane7",140,87,100)
elsif sane==3 then screen.drawSprite("sane7",140,87,100)
elsif sane==2 then screen.drawSprite("sane8",140,87,100)
elsif sane==1 then screen.drawSprite("sane9",140,87,100)
elsif sane==0 then screen.drawSprite("sane10",140,87,100)
elsif sane<0 then screen.drawSprite("insane",140,87,100)
         end end
//sanitybar
//
//sanity
//
// menu
if 1==1 then
if menu==true then screen.drawSprite("menu",-0,10,450)
    screen.drawSprite("start",-0,-10,150) 
         screen.drawText("start game",0,-10,20, "rgba(20,20,20)") 
     screen.drawSprite("github",-140,70,150) 
       screen.drawText("Github ",-140,76,20, "rgba(250,250,250)") 
          screen.drawSprite("tutorial",140,70,150) 
               screen.drawText("Tutorial ",140,70,20, "rgba(20,20,20)") 
       screen.drawText("THE ",-0,50,20, "rgba(250,250,250)") 
        screen.drawText("GOLD SCALE",-0,30,30, "rgba(250,250,250)") 
  end 
  end  
//menu
//
//tutorial
//
//tutorial text
if 1==1 then
if tutor==0 then tutorial=false end
if tutor>0 then if ghosty>10 then ghosty=10 end end
if tutor==1 then screen.drawText("welcome to",-0,80,25, "rgba(250,250,250)")    end
if tutor==2 then screen.drawText("click here for",-140,50,15, "rgba(250,250,250)")  screen.drawText("source code",-140,35,20, "rgba(250,250,250)")   end
if tutor==3 and menu==true  then screen.drawText("click above to start",-0,-40,20, "rgba(250,250,250)") end
if tutor==4 then ghostx=105 screen.drawText("hey",105,50,20, "rgba(250,250,250)")  end
if tutor==5 then ghostx=105 screen.drawText("who are you",105,50,20, "rgba(250,250,250)") end
if tutor==6 and name==0 then   system.prompt("Enter your name",)  name=1 end
if tutor==7 then ghostx=105 screen.drawText("oh you are",105,50,20, "rgba(250,250,250)") screen.drawText("new",105,40,20, "rgba(250,250,250)") end
if tutor==8 then ghostx=105 screen.drawText("I will show",105,50,20, "rgba(250,250,250)") screen.drawText("you arround",105,40,20, "rgba(250,250,250)") end
if tutor==9 then screen.drawText("click the rock",105,50,20, "rgba(250,250,250)") screen.drawText("to pick up",105,40,20, "rgba(250,250,250)")   screen.drawText(" ↓",80,-35,20, "rgba(20,250,250)") end
if tutor==10 then screen.drawText("click again",105,50,20, "rgba(250,250,250)") screen.drawText("to drop",105,40,20, "rgba(250,250,250)") end
if tutor==11 then screen.drawText("place the rock",105,50,20, "rgba(250,250,250)") screen.drawText("on the scale",105,40,20, "rgba(250,250,250)")  screen.drawText(" ↓",53,20,20, "rgba(20,250,250)") end
if tutor==12 then screen.drawText("see the scale moved!",105,50,20, "rgba(250,250,250)")  end
if tutor==13 then screen.drawText("now click the",105,50,20, "rgba(250,250,250)") screen.drawText("ironbar",105,40,20, "rgba(250,250,250)")  screen.drawText(" ↓",-34,-35,20, "rgba(20,250,250)")  end
if tutor==14 then screen.drawText("place the iron",105,50,20, "rgba(250,250,250)") screen.drawText("on the left",105,40,20, "rgba(250,250,250)") screen.drawText(" ↓",-57,45,20, "rgba(20,250,250)")  end
if tutor==15 then screen.drawText("look the iron",105,50,20, "rgba(250,250,250)") screen.drawText("is heavier",105,40,20, "rgba(250,250,250)")  end
if tutor==16 then screen.drawText("now remove ",105,50,20, "rgba(250,250,250)") screen.drawText("the rock",105,40,20, "rgba(250,250,250)")  end
if tutor==17 then screen.drawText("now drop the rock ",105,50,20, "rgba(250,250,250)") screen.drawText("onto the feather",105,40,20, "rgba(250,250,250)")  end
if tutor==18 then screen.drawText("now pick them",105,50,20, "rgba(250,250,250)")  screen.drawText("both up",105,40,20, "rgba(250,250,250)")   end
if tutor==19 then screen.drawText("now place them",105,50,20, "rgba(250,250,250)")  screen.drawText("both on the right",105,40,20, "rgba(250,250,250)")   end
if tutor==20 then screen.drawText("look now they ",105,50,20, "rgba(250,250,250)")  screen.drawText("are equal",105,40,20, "rgba(250,250,250)")   end
if tutor==21 then screen.drawText("now look at the ",105,50,20, "rgba(250,250,250)")  screen.drawText("values behind me",105,40,20, "rgba(250,250,250)")   end
if tutor==22 then screen.drawText("using these values",105,50,20, "rgba(250,250,250)")  screen.drawText("and the scale",105,40,20, "rgba(250,250,250)")   end
if tutor==23 then screen.drawText("find the value",105,50,20, "rgba(250,250,250)")  screen.drawText("of the gold",105,40,20, "rgba(250,250,250)")   end
if tutor==24 then screen.drawText("then multiply weight",105,50,20, "rgba(250,250,250)")  screen.drawText("by price multiplier",105,40,20, "rgba(250,250,250)")   screen.drawText(" ↓",162,70,20, "rgba(20,250,250)")   end
if tutor==25 then screen.drawText("then enter price into",105,50,20, "rgba(250,250,250)")  screen.drawText("the price thingy",105,40,20, "rgba(250,250,250)")    screen.drawText(" ↓",-100,0,20, "rgba(20,250,250)")  end 
if tutor==26 then screen.drawText("then click the button ",105,50,20, "rgba(250,250,250)")  screen.drawText("below to enter",105,40,20, "rgba(250,250,250)")   end
if tutor==27 then screen.drawText("to unclump items",105,50,20, "rgba(250,250,250)")  screen.drawText("press reset button",105,40,20, "rgba(250,250,250)") screen.drawText(" ↓",-85,-70,20, "rgba(20,250,250)")   end
end
//tutorial text
//
//tutorial logic 
if 1==1 then
if tutorial==true then ghost=3  end
 
  if tutor==1 then if (T1C-gtime)<-2 then tutor=2 T2C=gtime end end
 if tutor==2 then if (T2C-gtime)<-1 then tutor=3 T3C=gtime end end
 if tutor==3 and menu==false and ghostx<120 then if (T3C-gtime)<-1 then tutor=4 T4C=gtime end end
  if tutor==4 then if (T4C-gtime)<-1 then tutor=5 T5C=gtime end end
 if tutor==5  then if (T5C-gtime)<-1  then tutor=6 T6C=gtime end end
  if tutor==6 and name==1then if (T6C-gtime)<-1 then tutor=7 T7C=gtime end end
    if tutor==7 then if (T7C-gtime)<-1 then tutor=8 T8C=gtime end end
     if tutor==8 then if (T8C-gtime)<-1 then tutor=9 T9C=gtime end end
   if tutor==9 and rockactive==true then if (T9C-gtime)<-1 then tutor=10 T10C=gtime end end
    if tutor==10 and rockactive==false then tutor=11 T11C=gtime  end
    if tutor==11 and rocklock==1 then tutor=12 T12C=gtime  end
  if tutor==12 then if (T12C-gtime)<-1 then tutor=13 T13C=gtime end end
  if tutor==13 and ironactive==true then tutor=14 T14C=gtime  end
    if tutor==14 and ironlock==0==false then tutor=15 T15C=gtime  end
      if tutor==15 then if (T15C-gtime)<-1 then tutor=16 T16C=gtime end end
   if tutor==16 and rocklock==0 then tutor=17 T15C=gtime  end
      if tutor==17 and clock==0.5 and rockactive==true==false then tutor=18 T1m5C=gtime  end
   if tutor==18 and rockactive==true and featheractive==true then tutor=19 T1m5C=gtime  end
   if tutor==19 and rocklock==0==false and featherlock==0==false then tutor=20 T20C=gtime  end
      if tutor==20 then if (T20C-gtime)<0 then tutor=21 T21C=gtime end end
      if  tutor==21 then if (T21C-gtime)<-1 then tutor=22 T22C=gtime end end
       if  tutor==22 then if (T22C-gtime)<-1 then tutor=23 T23C=gtime end end
        if  tutor==23 then if (T23C-gtime)<-1 then tutor=24 T24C=gtime end end
      if  tutor==24 then if (T24C-gtime)<-1 then tutor=25 T25C=gtime end end
        if  tutor==25 then if (T25C-gtime)<-1 then tutor=26 T26C=gtime end end
     if  tutor==26 then if (T26C-gtime)<-1 then unlock() tutor=27 T27C=gtime end end
          if  tutor==27 then if (T27C-gtime)<-1 then win=true tutor=0 T28C=gtime end end
   end
//tutorial logic 
//tutorial
// link 
if gogithub==true then
system.javascript(""" window.open("https://github.com/layerblayerplus-lgtm/scale", "_blank"); """) gogithub=false end
//gold price 
tp=((ivalue-fvalue) +ivalue)-fvalue 
trueprice=tp*goldmult
//gold price calcultor
//
// shop 
if shop==true then
   screen.drawSprite("shopback",-0,10,420)
      screen.drawSprite("pillbottle",5,-40,50)
   
         screen.drawSprite("cross",-165,-46,50)
       screen.drawSprite("emfsensor",158,-46,60)
       
   screen.drawSprite("shop",-0,10,420)
     screen.drawText("pills ",10,-80,20, "rgba(250,250,250)") 
         screen.drawText("+ 1 ",-10,-94,9, "rgba(250,200,150)") 
        screen.drawText("sanity ",10,-94,10, "rgba(250,200,150)") 
       screen.drawSprite("coin",20,-11,18)
         screen.drawText("2 x ",-0,-11,18, "rgba(250,250,250)")
         
       screen.drawText("EMF  ",165,-80,15, "rgba(250,250,250)") 
              screen.drawText(" sensor ",160,-90,15, "rgba(250,250,250)") 
                screen.drawSprite("coin",170,-11,18)
         screen.drawText("10 x ",150,-11,18, "rgba(250,250,250)")
    screen.drawText("crucifix",-165,-80,16, "rgba(250,250,250)") 
      screen.drawText(" blocks ghosts",-166,-90,10, "rgba(250,200,150)") 
        screen.drawSprite("coin",-150,-11,18)
         screen.drawText("5 x ",-170,-11,18, "rgba(250,250,250)")

         if letteremf1==true and letter==false then screen.drawSprite("letteremf",-160,68,60) 
      screen.drawText("14 x ",-168,38,15, "rgba(250,250,250)")
         screen.drawSprite("coin",-148,38,18) end
       
       
         if glassesemf1==true then
         screen.drawSprite("glasses",-85,50,70)   
               screen.drawText("17 x ",-94,38,15, "rgba(250,250,250)")
         screen.drawSprite("coin",-71,38,18) end
             screen.drawSprite("exitbutton",-70,85,80) 
                   screen.drawText("EXIT",-70,85,15, "rgba(200,100,30)")

//shop buy
if 1==1 then

   screen.drawSprite("buy2",-130,-80,25)
  screen.drawSprite("buy1",-130,-80,17)
  
     screen.drawSprite("buy2",40,-80,25)
  screen.drawSprite("buy1",40,-80,17)
  
   
     screen.drawSprite("buy2"190,-80,25)
  screen.drawSprite("buy1",190,-80,17)
 
end
//shop buy
//
//purchases
if 1==1 then 
if shop==true then
if pillbuy==true  then if coins>=2 then  coins=coins-2 pills=pills+1 end pillbuy=false end
if crossbuy==true  then if coins>=5 then rand=0  coins=coins-5 cross=true end crossbuy=false end
if emfbuy==true  then if coins>=10 then coins=coins-10 emf=true end emfbuy=false end
if letterbuy==true  then if coins>=14 then coins=coins-14 letter=true end letterbuy=false end
end
end
//purchases
end
// shop

//coins 
if 1==1 then 
if menu==false and shop==false then 
 if Pprice==trueprice and clock==1 then  coins=coins+1 ed end
  screen.drawSprite("coin",-188,-85,30)
  screen.drawText("X "+coins,-160,-85,20, "rgba(250,250,250)")  end
if menu==false and shop==true then 
 if Pprice==trueprice and clock==1 then  coins=coins+1 ed end
  screen.drawSprite("coin",-10,85,30)
  screen.drawText("X "+coins,20,85,20, "rgba(250,250,250)")  end

end
//coins
//
//hotbar 
if 1==1 then
//hotbarbuttons 
if 1==1 then
  if hotbary+8 <=mouse.y and hotbary+8>=mouse.y-15 or hotbary+8>=mouse.y  and hotbary+8<=mouse.y+15 then 
  if 117<=mouse.x and 117>=mouse.x-15 or 117>=mouse.x and 117<=mouse.x+15  then  
 if mouse.press then pilleat=true end end end  
 
   if hotbary+2 <=mouse.y and hotbary+2>=mouse.y-15 or hotbary+2>=mouse.y  and hotbary+2<=mouse.y+15 then 
  if 182<=mouse.x and 182>=mouse.x-15 or 182>=mouse.x and 182<=mouse.x+15  then  
 if mouse.press then emfactive=true   end end end  
end
//hotbarbuttons
screen.drawSprite("hotbar",150,hotbary,120)
if pills>1 then screen.drawSprite("pillbottle",117,hotbary+8,30)  end
if cross==true then screen.drawSprite("cross",150,hotbary+2,24)  end
if emf==true then screen.drawSprite("emfsensor",183,hotbary+2,24)  end
if hotbar==true and hotbary<-88 then hotbary=hotbary+1 end
if hotbar==false and hotbary>-120 then hotbary=hotbary-1 end
end
//hotbar

//upgrades
//emf
//
//emfbuttons
if 1==1 then
if emfactive==true then
 if ghosty <=mouse.y and ghosty>=mouse.y-15 or ghosty>=mouse.y  and ghosty<=mouse.y+15 then 
  if ghostx<=mouse.x and ghostx>=mouse.x-15 or  ghostx>=mouse.x and ghostx<=mouse.x+15  then  
 if mouse.press and ghost==1 then emfatk=true letteremf=1   end end end 

 if ghosty <=mouse.y and ghosty>=mouse.y-15 or ghosty>=mouse.y  and ghosty<=mouse.y+15 then 
  if ghostx<=mouse.x and ghostx>=mouse.x-15 or  ghostx>=mouse.x and ghostx<=mouse.x+15  then  
 if mouse.press and ghost==4 then emfatk4=true end   
 if mouse.press and ghost==3 then emfatk3=true end  
 if mouse.press and ghost==2 then emfatk2=true end end end 

 
 end end
//emfbuttons
//emfatk
if 1==1 then
if emfatk==true then  

  screen.drawSprite("emfb",0,10,450)  
  // emfletter text
  if letteremf==2 then
 screen.drawSprite("textbox",ghostx-3,ghosty+70,80)  
   screen.drawText("HELP",ghostx-3,ghosty+71,20, "rgba(20,20,250)") end
 
if letteremf==3 then screen.drawSprite("textbox",ghostx-3,ghosty+70,80)  
   screen.drawText("ME",ghostx-3,ghosty+71,20, "rgba(20,20,250)")  end
 
 if letteremf==4 then screen.drawSprite("textbox",ghostx-3,ghosty+70,90)  
   screen.drawText("catch",ghostx-3,ghosty+71,20, "rgba(20,20,250)")  end
 
 if letteremf==5 then screen.drawSprite("start",ghostx-3,ghosty+70,120)  
   screen.drawText("these items",ghostx-3,ghosty+71,20, "rgba(20,20,250)")  end
  if letteremf==6 then ghosty=ghosty+0.3 end
 
   if letteremf==1 then if (T1C-gtime)<-2 then letteremf=2 T2C=gtime end end
 if letteremf==2 then if (T2C-gtime)<-1 then letteremf=3 T3C=gtime end end
 if letteremf==3  then if (T3C-gtime)<-1 then letteremf=4 T4C=gtime end end
  if letteremf==4 then if (T4C-gtime)<-1 then letteremf=5 T5C=gtime end end
 if letteremf==5  then if (T5C-gtime)<-1  then letteremf=6 T6C=gtime end end

// emfletter text

   if panm>5 then panm=1 end
 if clock==0.25 then  panm=panm+1 end
 if keyboard.UP then py=py+1 end
  if keyboard.DOWN then py=py-1 end
  if keyboard.LEFT then px=px-1 end
   if keyboard.RIGHT then px=px+1 end
   
       
  
 if panm==1 and catch==false then  screen.drawSprite("emfp",px,py,50) end
 if panm==2 and catch==false then  screen.drawSprite("emfp1",px,py,50) end
 if panm==3 and catch==false then  screen.drawSprite("emfp2",px,py,50)end
 if panm==4 and catch==false then   screen.drawSprite("emfp3",px,py,50)end
 if panm>=5 and catch==false then   screen.drawSprite("emfp4",px,py,50)end
  end
end
//emfatk
//emfitems
if letter==true then end
//emfitems
//emfatk2


catch=false
if emfatk2==true then
      screen.drawSprite("emfb2",0,10,450)
      screen.drawSprite("placeholder",-170,0,80)
 
   if block==false and bk>0 and clock==0.15 then bk=bk-1 end
   
   
    if bk==1 then screen.drawSprite("emfpside1",px,py,50) end
  if bk==2 then screen.drawSprite("emfpside2",px,py,50) end
 
  if block==true then 
   if bk<2 and clock==0.15 then bk=bk+1 end
    

 
    end
  if glsatk==0 then block=false  end 

   if px<=glsatk and px>=glsatk or px>=glsatk and px<=glsatk then 
  if py<=(ghosty+20) and py>=(ghosty+20)-50 or py>=(ghosty+20) and py<=(ghosty+20)+50  then block=true  end end

  posneg=random.next()*100
  rndy=random.next()*100 
  
  
  
  if glsatk==0 and clock==0.15 then if posneg>50 then ghosty=rndy end if posneg<50 then ghosty=-rndy  end end
  if glsatk==0 and clock==0.15 then glsshoot=true  end
    if glsatk<-350 or bk==2  then glsshoot=false  end
  if elg>2 then elg=2 end
  if elg<1 then elg=0 end
 
    if glsshoot==true then glsatk=glsatk- 3 end
    if glsshoot==false then glsatk=0   end
    if glsshoot==false and clock==0.05 and elg>0 then elg=elg-1 end
    if glsshoot==true and clock==0.05 and elg<2  then elg=elg+1  end
    if elg==1 then screen.drawSprite("eyelessglasseshalf",ghostx,ghosty,160) end  
    if elg==2 then screen.drawSprite("eyelessglasses",ghostx,ghosty,160) end
screen.drawSprite("glassesatk",ghostx+glsatk,ghosty,160)   
   if panm>5 then panm=1 end
 if clock==0.15 then  panm=panm+1 end
 if keyboard.UP then py=py+1 end
  if keyboard.DOWN then py=py-1 end
  if keyboard.LEFT then px=px-1 end
   if keyboard.RIGHT then px=px+1 end
   
       
  
 if panm==1 and bk==0 then  screen.drawSprite("emfp",px,py,50) end
 if panm==2 and bk==0 then  screen.drawSprite("emfp1",px,py,50) end
 if panm==3 and bk==0 then  screen.drawSprite("emfp2",px,py,50)end
 if panm==4 and bk==0 then   screen.drawSprite("emfp3",px,py,50)end
 if panm>=5 and bk==0 then   screen.drawSprite("emfp4",px,py,50)end

  end
//emfatk2
//emfatk3
catch=false
if emfatk3==true then
  if clock==1 then 
    if disappear==false then disappear=true
      elsif disappear==true  then disappear=false end
    end
  if dp>=11 then
  posneg=random.next()*100
  randy=random.next()*100
  posneg2=random.next()*100
  randx=random.next()*200
  
  if posneg>50 then ghostx=randx end
  if posneg<50 then ghostx=-randx end
  
    
  if posneg2>50 then ghosty=-randy end
  if posneg2<50 then ghosty=randy end
  end
    screen.drawSprite("emfb3",0,10,450) 
  
  if disappear==true and dp<12 then dp=dp+1 end
  if disappear==false and dp>0 then dp=dp-1 end
 if dp==1   then  screen.drawSprite("ghostdp1",ghostx,ghosty,160) end
 if dp==2   then  screen.drawSprite("ghostdp2",ghostx,ghosty,160) end
 if dp==3   then  screen.drawSprite("ghostdp3",ghostx,ghosty,160)end
 if dp==4   then   screen.drawSprite("ghostdp4",ghostx,ghosty,160)end
 if dp==5   then   screen.drawSprite("ghostdp5",ghostx,ghosty,160)end
 if dp==6   then  screen.drawSprite("ghostdp6",ghostx,ghosty,160) end
 if dp==7   then  screen.drawSprite("ghostdp7",ghostx,ghosty,160) end
 if dp==8   then  screen.drawSprite("ghostdp8",ghostx,ghosty,160)end
 if dp==9   then   screen.drawSprite("ghostdp9",ghostx,ghosty,160)end
 if dp==10  then   screen.drawSprite("ghostdp10",ghostx,ghosty,160)end
 if dp==11  then   screen.drawSprite("ghostdp11",ghostx,ghosty,160)end

   if panm>5 then panm=1 end
 if clock==0.25 then  panm=panm+1 end
 if keyboard.UP then py=py+1 end
  if keyboard.DOWN then py=py-1 end
  if keyboard.LEFT then px=px-1 end
   if keyboard.RIGHT then px=px+1 end
   
       
  
 if panm==1 and catch==false then  screen.drawSprite("emfp",px,py,50) end
 if panm==2 and catch==false then  screen.drawSprite("emfp1",px,py,50) end
 if panm==3 and catch==false then  screen.drawSprite("emfp2",px,py,50)end
 if panm==4 and catch==false then   screen.drawSprite("emfp3",px,py,50)end
 if panm>=5 and catch==false then   screen.drawSprite("emfp4",px,py,50)end

  end
//emfatk3
//emfatk4
if emfatk4==true then 
  screen.drawSprite(glitchb2,0,-10,450) 
  screen.drawSprite(glitchb3,-20,10,450)  
  screen.drawSprite(glitchb2,0,10,450) 
  screen.drawSprite(glitchb2,40,30,450) 
  screen.drawSprite(glitchb1,0,10,450) 
  screen.drawSprite(glitchb1,0,-10,450) 
  screen.drawSprite(glitchb3,30,10,450)  
  screen.drawSprite(glitchb2,-10,10,450) 
  screen.drawSprite(glitchb1,0,10,450) end
//emfatk4
if emf==true then
  // ghost detection
  if 1==1 then
  if emfactive==true then
  if ghost==1 then screen.drawSprite("emfbowler",ghostx,ghosty,160) end 
  if elg==0 then if ghost==2 then screen.drawSprite("glassesemf",ghostx,ghosty,160) end end 
  if ghost==3 and dp==0 then screen.drawSprite("goodemf",ghostx,ghosty,160) end 
  if ghost==4 then evilemf=true end 
  end
  end
   // ghost detection 
  end
//emf
//
//upgrades 
if 1==1 then
if cross==true then glitch=false end
if cross==true and wrong==true and angry==true then rand=random.next() end
 if rand>0.85 then cross1=true cs=1 rand=0 end
if pilleat==true then pills1=true ps=1 pills=pills-1  opy=-45 wpy=-35 pilleat=false end
end
//upgrades
//ami 
if 1==1 then 
//crossami
print(cs)
if cross1==true then
  
if cs==1 and clock==1 then cs=2 end
if cs>=2 and cs<5 and clock==0.25 then cs=cs+1 end
if cs>=5 and cs<11 and clock==0.05 then cs=cs+1 end
if cs==11 and clock==1 then cs=0 cross=false end
  if cs==1 then screen.drawSprite("cross",0,0,100) end
   if cs==2 then screen.drawSprite("cross1",0,0,100) end
    if cs==3 then screen.drawSprite("cross2",0,0,100) end
     if cs==4 then screen.drawSprite("cross3",0,0,100) end
      if cs==5 then screen.drawSprite("cross4",0,0,100) end
       if cs==6 then screen.drawSprite("cross5",0,0,100) end
        if cs==7 then screen.drawSprite("cross6",0,0,200) end
         if cs==8 then screen.drawSprite("cross7",0,0,200) end
          if cs==9 then screen.drawSprite("cross8",0,0,200) end
           if cs==10 then screen.drawSprite("cross9",0,0,200) end
            if cs==11 then screen.drawSprite("cs10",0,0,400) end
  end
//crossami

//pills ami
if pills1==true then
  
if ps==1 and clock==1 then ps=2 end
if ps>=2 and ps<5 and clock==0.25 then ps=ps+1 end
if ps>=5 and ps<9 and clock==0.25 then ps=ps+1 end
if ps==11 and clock==1 then ps=0 cross=false end
  if ps==1 then screen.drawSprite("pillbottle",0,0,100) end
   if ps==2 then screen.drawSprite("pill1",0,0,100) end
    if ps==3 then screen.drawSprite("pill2",0,0,100) end
     if ps==4 then screen.drawSprite("pill3",0,0,100) end
      if ps==5 then screen.drawSprite("pill4",0,0,100) end
       if ps==6 then screen.drawSprite("pill5",0,0,100) end
        if ps==7 then screen.drawSprite("pill6",0,0,100) end
         if ps==8 then screen.drawSprite("pill7",0,0,100) end
          if ps==9 then screen.drawSprite("pill8",0,0,100) pillfall=true end


end

if pillfall==true then 
  if clock==0.05 then wpy=wpy-2 opy=opy-2 end 
  screen.drawSprite("whitepill",25,wpy,40)  screen.drawSprite("orangepill",35,opy,60)
  if wpy<-100 then pillfall=false sane=sane+1 ps=0 pills1=false end end 

//pills ami
end
// ami

if sane<-20 then sane=-20 end



if letteremf>=6 then emfd=true end

//catch detection
if 1==1 then
if clock==0.25 then catch=false end
//
if clock==0.25 then catch1=false end

if clock==0.25 and catched==true  then caught=caught+1 catched=false end

if clock==0.25 then emfd=false end
//catch detection
if 1==1 then

  if px <=x and px>=x-25 or px>=x  and px<=+25 then 
  if py<=y and py>=y-45 or py>=y and py<=y+45  then  
print ("catch") catch=true end end



  if px <=x and px>=x-15 or px>=x  and px<+15 then 
  if py<=y and py>=y-1 or py>=y and py<=y+1  then  
print ("catch") catched=true end end


  if px <=x and px>=x-25 or px>=x  and px<=+25 then 
  if py<=y and py>=y-35 or py>=y and py<=y+35  then  
print ("catch") catch1=true end end

if catched==true then y=-119 end

 if catch==true and catch1==false then screen.drawSprite("emfps",px,py,50)  end
 
 if catch1==true then screen.drawSprite("emfps2",px,py,50)  end
end 
end
//catch detection
//
// bowlerghost drop minigame
if emf==false then emfd=false end
 if emfd==true then

   screen.setDrawRotation(rr)

screen.drawSprite(asteriod,x,y,50)

   screen.setDrawRotation(0)



y=y-1
print(caught)
if caught==5 then asteriod="letteremf" end
if caught>5 then emf=false ghost1done=true emfatk=false caught=0 end
 
if clock==0.5 then
  rr=random.next()*360
end 

   if y<=-160  then
    after 1 seconds do
    y=225  neg_pos=random.next(1) end
    if neg_pos<0.5 then
      x=x=+random.next()*120
    else
       x=x=+random.next()*80*-1
    end end
  // random asteriod
  if y==24 then

    asteriod_odd=random.next()
      S=40 S=S*random.next()*2+10
      if asteriod_odd>0.8 then
      asteriod="phone"
      elsif asteriod_odd<0.3 then
      asteriod="phone" 
      elsif asteriod_odd>0.3 and asteriod_odd<0.6 then
      asteriod="clockemf"end
      if y==24 then
      asteriod_odd=random.next(2)
      S=40 S=S*random.next()*2+10
      if asteriod_odd>0.6 and asteriod_odd<0.8then
       asteriod="candle" end end
      
  // random asteriod
 
    
    
    
    
    
    
  end
  end
// bowlerghost drop minigame





if ghost1done==true then shop=true letteremf1=true win=true  emf=false  ghost1done=false end

//evilglitch
if evilemf==true then  
  
  screen.drawSprite("emf/texas",tsx,tsy,150+tss) 
  screen.drawSprite("emf/rightcorner",rcx,rcy,150+rcs) 
  screen.drawSprite("emf/middle",mex,mey,150+mes) 
    screen.drawSprite("emf/rightside",rsx,rsy,150+rss) 
    screen.drawSprite("emf/topmiddle",tmx,tmy,150+tms) 
  screen.drawSprite("emf/leftside",lsx,lsy,150+lss) 
  screen.drawSprite("emf/leftcorner",lcx,lcy,150+lcs) 
  screen.drawSprite("emf/bottom",bx,b1y,150+bxs) 
  
  
if tsx<ghostx  then tsx=tsx+0.9 + randg  end
if tsx>ghostx then tsx=tsx-0.2 - randg end

if tsy<ghosty   then tsy=tsy+0.7 + randg end
if tsy>ghosty then tsy=tsy-1  - randg end

 randg=random.next()*evilemftime

if rcx<ghostx  then rcx=rcx+0.8 + randg end
if rcx>ghostx then rcx=rcx-1.3  - randg end

if rcy<ghosty  then rcy=rcy+1 + randg end
if rcy>ghosty then rcy=rcy-0.7  - randg end


 randg=random.next()*evilemftime


if rsx<ghostx then rsx=rsx+1.5 + randg end
if rsx>ghostx then rsx=rsx-0.6 - randg end

if rsy<ghosty   then rsy=rsy+1 + randg end
if rsy>ghosty then rsy=rsy-1   - randg end


 randg=random.next()*evilemftime

if tmx<ghostx + randg then tmx=tmx+1.4 +randg end
if tmx>ghostx then tmx=tmx-0.5 - randg end

if tmy<ghosty + randg then tmy=tmy+1 + randg end
if tmy>ghosty then tmy=tmy-1  - randg end


 randg=random.next()*evilemftime

if mex<ghostx + randg then mex=mex+1.1 +randg end
if mex>ghostx then mex=mex-0.3 end

if mey<ghosty + randg then mey=mey+1 + randg end
if mey>ghosty then mey=mey-1 end


 randg=random.next()*evilemftime


if lsx<ghostx + randg then lsx=lsx+1.1 +randg  end
if lsx>ghostx then lsx=lsx-0.3 end

if lsy<ghosty + randg then lsy=lsy+1 +randg end
if lsy>ghosty then lsy=lsy-1 end

 randg=random.next()*evilemftime


if lcx<ghostx + randg then lcx=lcx+1.1 +randg end
if lcx>ghostx then lcx=lcx-0.3 end

if lcy<ghosty + randg then lcy=lcy+1 +randg end
if lcy>ghosty then lcy=lcy-1 end


 randg=random.next()*evilemftime

if bx<ghostx + randg then bx=bx+1.1 + randg end
if bx>ghostx then bx=bx-0.3 end

if b1y<ghosty + randg then b1y=b1y+1 end
if b1y>ghosty then b1y=b1y-1 end

ghostx=random.next()*0
end
//evilglitch

//evilbglitch
if 1==1 then
if rndg3>12 then glitchb3="glitchb1" end
if rndg3>0 and rndg3<3 then glitchb3="glitchb2" end
if rndg3>3 and rndg3<6 then glitchb3="glitchb3" end
if rndg3>6 and rndg3<9 then glitchb2="glitchb4" end
if rndg3>9 and rndg3<12 then glitchb2="glitchb5" end
rndg3=random.next(0)*15

if rndg2>12 then glitchb2="glitchb1" end
if rndg2>0 and rndg2<3 then glitchb2="glitchb2" end
if rndg2>3 and rndg2<6 then glitchb2="glitchb3" end
if rndg2>6 and rndg2<9 then glitchb2="glitchb4" end
if rndg2>9 and rndg2<12 then glitchb2="glitchb5" end
rndg2=random.next(0)*15

if rndg1>12 then glitchb1="glitchb1" end
if rndg1>0 and rndg1<3 then glitchb1="glitchb2" end
if rndg1>3 and rndg1<6 then glitchb1="glitchb3" end
if rndg1>6 and rndg1<9 then glitchb2="glitchb4" end
if rndg1>9 and rndg1<12 then glitchb2="glitchb5" end
rndg1=random.next(0)*15
end
//evilbglitch
//evilemf jumpscare
if evilemf==true then 
//if clock==1 then emt=emt+1 end
if clock==1 then evilemftime=evilemftime+evilemftime+1 end
if clock==0.05 then randg=random.next()*evilemftime  end
if clock==0.25 and evilemf==true then tss=tss+0.78 rcs=rcs-0.5 mes=mes+1.2 rss=rss+0.3 tms=tms+1.2  lss=lss+0.54 lcs+0.98 bxs+1.14
    end end
if evilemftime>100 then emfatk4=false evilemf=false evilemftime=0 glitch=true emfactive=false ggr=true end
if clock==0.25 and ggr==true then glitch=false ivalue=rnd  price=0 digit1=0 digit2=0 ghost=ghost+1   ghostx=300 ghosty=0  wrong=false sanity=sanity-3 emfactive=false ggr=false end
//evilemf jumpscare 
//
if letter==true  and shop==true then    screen.drawSprite("letterbreak",-0,10,420) end
//
//print
//print("X "+mouse.x)
//print("Y "+mouse.y)
//print
end
