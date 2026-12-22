; Copyright Micro Gold 1983, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction e.g. Print_HighScore_Loop.

> $4000 @rom
> $4000 @start
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#MAZE(id)(name)#PUSHS #POKES$65E7,$id #SIM(start=$7924,stop=$6B97,sp=$8000)#SCR$02($name)#POPS)
> $4000 @set-handle-unsupported-macros=1
b $4000 Loading Screen
D $4000 #UDGTABLE { =h Run Baby Run Loading Screen. } { #SCR$02(loading) } UDGTABLE#
@ $4000 org=$4000
@ $4000 label=Loading
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

b $5CCB BASIC Program
@ $5CCB label=BASIC_Program
D $5CCB Loads the game from tape, asks for a speed, and keeps the scores for two
. drivers.
N $5CCB Protect the machine code from BASIC.
  $5CCB,$11,$08 #HTML(<code>10 CLEAR 25500</code>)
N $5CDC Load the title screen and the machine code.
  $5CDC,$21,$08 #HTML(<code>180 BORDER 6: INK 0: PAPER 6: CLS</code>)
  $5CFD,$2C,$08 #HTML(<code>190 POKE 23659,0: PRINT AT 21,0</code>)
  $5D29,$1C,$08 #HTML(<code>200 LOAD ""SCREEN$ : PRINT AT 21,0</code>)
  $5D45,$09,$08 #HTML(<code>220 LOAD ""CODE</code>)
N $5D4E Play the opening tune, using #R$72A7 and
. #R$7292. The first driver goes first.
  $5D4E,$2F,$08 #HTML(<code>320 PRINT FLASH 1;AT 0,9;"STOP THE TAPE"</code>)
  $5D7D,$0F,$08 #HTML(<code>330 LET a=1</code>)
  $5D8C,$36,$08 #HTML(<code>340 FOR n=0 TO 2: RANDOMIZE USR 29351: RANDOMIZE USR
. 29330: NEXT n</code>)
  $5DC2,$0F,$08 #HTML(<code>370 GO TO 560</code>)
N $5DD1 Play the game, by calling #R$7914. It comes back here when
. the game is over, or if the player quits.
  $5DD1,$12,$08 #HTML(<code>380 RANDOMIZE USR 30996</code>)
  $5DE3,$1C,$08 #HTML(<code>390 FOR n=0 TO 250: NEXT n</code>)
N $5DFF Show the scores for both drivers. Writing to #SKOOLKID$5C6B(DF_SZ) lets
. the bottom two lines of the screen be used as well.
  $5DFF,$4B,$08 #HTML(<code>400 BORDER 6: PAPER 6: INK 0: POKE 23659,2: CLS :
. POKE 23659,0</code>)
  $5E4A,$3B,$08 #HTML(<code>420 PRINT "RUN BABY RUN","RUN BABY RUN",,,"DRIVER
. 1","DRIVER 2"</code>)
  $5E85,$47,$08 #HTML(<code>430 FOR n=0 TO 14 STEP 2: PRINT AT
. n+4,0;"SCORE","SCORE": NEXT n</code>)
  $5ECC,$27,$08 #HTML(<code>440 PRINT AT 21,0;"Press any key"</code>)
N $5EF3 Read the points from #R$65ED and multiply them by the speed
. bonus, which is worked out in line 600.
  $5EF3,$59,$08 #HTML(<code>445 LET sc=INT ((PEEK 26093+256*PEEK 26094)*sp): LET
. x=INT (sc/256): LET y=sc-x*256</code>)
N $5F4C Work out whose turn it was, and change over to the other driver for next
. time.
  $5F4C,$48,$08 #HTML(<code>450 IF a=1 THEN LET a=2: PRINT FLASH 1;AT
. 4,0;"SCORE": GO TO 510</code>)
  $5F94,$33,$08 #HTML(<code>460 LET a=1: PRINT FLASH 1;AT 4,16;"SCORE"</code>)
N $5FC7 Move the second driver's scores down in #R$7F6D, and
. add the new one at the top.
  $5FC7,$39,$08 #HTML(<code>470 FOR n=32636 TO 32621 STEP -1: POKE n+2,PEEK n:
. NEXT n</code>)
  $6000,$22,$08 #HTML(<code>480 POKE 32621,y: POKE 32622,x</code>)
  $6022,$0F,$08 #HTML(<code>490 GO TO 530</code>)
N $6031 Move the first driver's scores down in #R$7F59, and
. add the new one at the top.
  $6031,$39,$08 #HTML(<code>510 FOR n=32616 TO 32601 STEP -1: POKE n+2,PEEK n:
. NEXT n</code>)
  $606A,$22,$08 #HTML(<code>520 POKE 32601,y: POKE 32602,x</code>)
N $608C Print the eight latest scores for each driver, and wait for a key.
  $608C,$A3,$08 #HTML(<code>530 FOR n=0 TO 14 STEP 2: PRINT AT n+4,23;PEEK
. (32621+n)+256*PEEK (32622+n);AT n+4,7;PEEK (32601+n)+256*PEEK (32602+n): NEXT
. n</code>)
  $612F,$0D,$08 #HTML(<code>550 PAUSE 0</code>)
N $613C Ask for the speed. The key press is read from #SKOOLKID$5C08(LAST_K).
  $613C,$30,$08 #HTML(<code>560 POKE 23659,2: CLS : POKE 23659,0</code>)
  $616C,$2D,$08 #HTML(<code>570 PRINT AT 10,6;"SELECT SPEED 1 to 8"</code>)
  $6199,$54,$08 #HTML(<code>580 POKE 23560,0: PAUSE 0: LET s=PEEK 23560: IF
. s&lt;=48 OR s&gt;=57 THEN GO TO 580</code>)
N $61ED Change the delay for each of the five mazes, in the instructions at
. #R$795B(#N$795B), #R$7974(#N$7974), #R$798D(#N$798D), #R$79A6(#N$79A6) and
. #R$79BF(#N$79BF). A higher speed gives a shorter delay.
  $61ED,$7C,$08 #HTML(<code>590 POKE 31069,69-s: POKE 31094,66-s: POKE
. 31119,65-s: POKE 31144,67-s: POKE 31169,68-s</code>)
N $6269 Work out the speed bonus. This goes from 1.1 at the slowest speed to 1.8
. at the fastest.
  $6269,$2B,$08 #HTML(<code>600 LET sp=s-48: LET sp=1+sp/10</code>)
  $6294,$0F,$08 #HTML(<code>610 GO TO 380</code>)

i $62A3

c $639D Play Tone
@ $639D label=Play_Tone
D $639D Plays a tone. This is a copy of the start of #SKOOLKID$03B5(BEEPER),
. without the instruction that disables interrupts, so that key presses are
. still noticed. It only handles the first half cycle, and the ROM's own routine
. does the rest.
R $639D DE Number of cycles to play, less one
R $639D HL Pitch, where a higher value is a lower note
N $639D Work out how far into the ROM's timing loop to jump, from the bottom two
. bits of the pitch.
  $639D,$01 Keep a copy of the low byte of the pitch in #REGa.
  $639E,$04 Divide the low byte of the pitch by four.
  $63A2,$01 Flip the bits of the copy, so that a bigger remainder gives a longer
. delay.
  $63A3,$02,b$01 Keep only bits 0-1.
  $63A5,$09 Point #REGix at #SKOOLKID$03B5,$03D1(BE-IX+3), plus the remainder.
N $63AE The border shouldn't change colour while the tone plays.
  $63AE,$03 Fetch the border colour from #SKOOLKID$5C48(BORDCR).
  $63B1,$02,b$01 Keep only bits 3-5, which hold the colour.
  $63B3,$03 Move the colour down to bits 0-2.
  $63B6,$02,b$01 Set bit 3, to keep the MIC output off.
  $63B8,$03 Fine tune the length of the half cycle.
  $63BB,$02 Allow for the loops below testing for zero after counting down.
N $63BD Wait for half a cycle.
@ $63BD label=Play_Tone_Delay
  $63BD,$03 Decrease the low byte of the delay by one, and jump back to #R$63BD
. until it's zero.
  $63C0,$02 Reset the low byte of the delay to #N$3F.
  $63C2,$04 Jump to #SKOOLKID$03B5,$03D6(BE-H&amp;L-LP) if there's any more of
. the high byte of the delay left.
N $63C6 The delay is over, so move the speaker for the next half of the cycle.
  $63C6,$02,b$01 Flip bit 4, which is the speaker.
  $63C8,$02 Send #REGa to the speaker and the border.
  $63CA,$01 Reset the high byte of the delay.
  $63CB,$01 Keep a copy of the speaker state in #REGc.
  $63CC,$04 Jump to #R$63D9 if the speaker has just been switched on.
N $63D0 The first half cycle always switches the speaker on, so this is never
. reached.
  $63D0,$04 Jump to #R$63DD if there are no more cycles to play.
  $63D4,$01 Restore the speaker state to #REGa.
  $63D5,$01 Reset the low byte of the delay.
  $63D6,$01 Decrease the cycle counter by one.
  $63D7,$02 Jump into the ROM's timing loop for the next half cycle.
N $63D9 The speaker is on, so carry on with the second half of this cycle.
@ $63D9 label=Play_Tone_SecondHalf
  $63D9,$02 Reset the low byte of the delay, plus one to balance the timing.
  $63DB,$02 Jump into the ROM's timing loop, which finishes the tone and
. returns.
N $63DD This would be the end of the tone, but it's never reached.
@ $63DD label=Play_Tone_Return
  $63DD,$01 Return.

u $63DE
S $63DE,$22
  $6400,$01

c $6401 Park Gun Car
@ $6401 label=Park_GunCar
D $6401 Takes the gun car off the player's trail, and parks it at the entrance
. to the maze. It waits there until the chase cars have all been wrecked.
  $6401,$03 Point #REGhl at the front position of the gun car, at #R$662B.
  $6404,$03 Load the front position of the gun car into #REGbc.
  $6407,$04 Load the rear position of the gun car into #REGde.
  $640B,$03 Stash the variable pointer, and the rear and front positions on the
. stack.
N $640E Rub out the front of the car.
  $640E,$02 Copy the front position to #REGhl (using the stack).
  $6410,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $6412 label=Park_GunCar_ClearFront_Loop
  $6412,$03 Clear a pixel row, and move down one row.
  $6415,$03 Decrease the row counter by one, and jump back to #R$6412 until the
. cell is clear.
  $6418,$01 Restore the front position from the stack.
  $6419,$03 Call #R$7563.
  $641C,$07 Set the cell to the road colour, from *#R$65E8.
N $6423 Rub out the rear of the car.
  $6423,$02 Copy the rear position from the stack into #REGhl.
  $6425,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $6427 label=Park_GunCar_ClearRear_Loop
  $6427,$03 Clear a pixel row, and move down one row.
  $642A,$03 Decrease the row counter by one, and jump back to #R$6427 until the
. cell is clear.
  $642D,$01 Restore the rear position from the stack.
  $642E,$03 Call #R$7563.
  $6431,$07 Set the cell to the road colour, from *#R$65E8.
N $6438 Move the car to the entrance, facing up.
  $6438,$01 Restore the variable pointer from the stack.
  $6439,$05 Write #N$50E1 (screen buffer) to *#R$662D.
  $643E,$06 Write #N$50C1 (screen buffer) to *#R$662B.
N $6444 Draw the front of the car.
  $6444,$08 Copy the front position from *#R$662B to #REGhl.
  $644C,$01 Stash the front position on the stack.
  $644D,$03 Call #R$7563.
  $6450,$07 Set the cell to the gun car's colour, from *#R$65EB.
  $6457,$01 Restore the front position from the stack.
  $6458,$03 Point #REGhl at the front of the car facing up, at #R$6594.
  $645B,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $645D label=Park_GunCar_DrawFront_Loop
  $645D,$04 Copy a byte to the screen, and move down one pixel row.
  $6461,$03 Decrease the row counter by one, and jump back to #R$645D until the
. cell is drawn.
N $6464 Draw the rear of the car.
  $6464,$08 Copy the rear position from *#R$662D to #REGhl.
  $646C,$01 Stash the rear position on the stack.
  $646D,$03 Call #R$7563.
  $6470,$07 Set the cell to the gun car's colour, from *#R$65EB.
  $6477,$01 Restore the rear position from the stack.
  $6478,$03 Point #REGhl at the rear of the car facing up, at #R$659E.
  $647B,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $647D label=Park_GunCar_DrawRear_Loop
  $647D,$04 Copy a byte to the screen, and move down one pixel row.
  $6481,$03 Decrease the row counter by one, and jump back to #R$647D until the
. cell is drawn.
N $6484 The car is parked, so it no longer follows the player.
  $6484,$04 Decrease *#R$65FB by one, from #N$01 to #N$00.
  $6488,$01 Return.

u $6489
S $6489,$3F
  $64C8,$01

c $64C9 Fire Gun
@ $64C9 label=Fire_Gun
D $64C9 Fires the gun car's gun straight up the screen. The shot blows holes in
. up to four pieces of wall. It ends the maze if it hits the front of the
. player's car.
  $64C9,$05 Write #N$04 to *#R$663F.
N $64CE Start a shot in the cell above the gun car. This is repeated after every
. hit on a wall, and the next shot goes through the hole.
@ $64CE label=Fire_Gun_NextShot
  $64CE,$08 Copy the front position of the gun car from *#R$662B to #REGhl.
  $64D6,$06 Move up one character row.
  $64DC,$08 Write the position of the shot to *#R$663A.
N $64E4 See whether the shot has hit the player.
@ $64E4 label=Fire_Gun_Loop
  $64E4,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $64EC,$05 Jump to #R$64FA if the shot isn't in the same place.
  $64F1,$03 Call #R$7292.
  $64F4,$05 Write #N$01 to *#R$6638.
  $64F9,$01 Return.
N $64FA The shot has missed the player, so show it for a moment.
@ $64FA label=Fire_Gun_Draw
  $64FA,$08 Copy the position of the shot from *#R$663A to #REGhl.
  $6502,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $6504 label=Fire_Gun_Draw_Loop
  $6504,$03 Draw a vertical bar in the middle of the cell, and move down one
. row.
  $6507,$03 Decrease the row counter by one, and jump back to #R$6504 until the
. shot is drawn.
N $650A Two short clicks make the sound of the shot.
N $650A #HTML(#AUDIO0(shot.wav)(#INCLUDE(Shot)))
  $650A,$02 Set a counter for #N$02 clicks.
  $650C,$03 Set the pitch to #N($0078,$04,$04).
@ $650F label=Fire_Gun_Sound_Loop
  $650F,$02 Stash the pitch and the click counter on the stack.
  $6511,$03 Set the length to a single cycle.
  $6514,$03 Call #R$639D.
  $6517,$02 Restore the click counter and the pitch from the stack.
  $6519,$04 Raise the note by taking #N$04 off the pitch.
  $651D,$03 Decrease the click counter by one, and jump back to #R$650F until
. both clicks have played.
N $6520 Rub out the shot, and anything else in the same cell.
  $6520,$08 Copy the position of the shot from *#R$663A to #REGhl.
  $6528,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $652A label=Fire_Gun_Clear_Loop
  $652A,$03 Clear a pixel row, and move down one row.
  $652D,$03 Decrease the row counter by one, and jump back to #R$652A until the
. cell is clear.
N $6530 See whether that was a piece of wall.
  $6530,$08 Copy the position of the shot from *#R$663A to #REGhl.
  $6538,$03 Call #R$7563.
  $653B,$09 Jump to #R$655B if the cell isn't the wall colour in *#R$65E9.
  $6544,$07 Turn the wall into road, using the colour in *#R$65E8.
  $654B,$04 Decrease *#R$663F by one.
  $654F,$07 Return if four pieces of wall have been hit.
  $6556,$02 No operation.
  $6558,$03 Jump to #R$64CE.
N $655B There was no wall here, so move the shot up to the next character row.
@ $655B label=Fire_Gun_MoveUp
  $655B,$06 Load the position of the shot from *#R$663A into #REGbc.
  $6561,$05 Jump to #R$656C if the shot isn't in the top row of a third of the
. screen.
  $6566,$02 Set a counter for the #N$07 pixel rows to step over.
@ $6568 label=Fire_Gun_PreviousThird_Loop
  $6568,$04 Move back one pixel row, and jump back to #R$6568 until the position
. is in the third above.
N $656C Moving up a row takes #N$20 off the position. If this crosses into the
. third above, then it also takes off the last of the eight pixel rows.
@ $656C label=Fire_Gun_StorePosition
  $656C,$02 Copy the position of the shot to #REGhl (using the stack).
  $656E,$06 Move up one character row.
  $6574,$08 Write the new position of the shot to *#R$663A.
N $657C Keep going until the shot gets near the top of the screen.
  $657C,$08 Jump to #R$6585 if the shot is still below #N$4020 (screen buffer).
  $6584,$01 Return.
N $6585 The shot hasn't reached the top yet.
@ $6585 label=Fire_Gun_Continue
  $6585,$03 Jump to #R$64E4.

u $6588
  $6588,$09

g $6591 Player Direction
@ $6591 label=Player_Direction
D $6591 The direction in which the player's car is facing.
. #TABLE(default,centre,centre)
. { =h Value | =h Direction }
. { #N$01 | Up }
. { #N$02 | Right }
. { #N$03 | Down }
. { #N$04 | Left }
. TABLE#
  $6591,$01

b $6592 Graphics: Car Facing Up
@ $6592 label=Graphics_CarFacingUp
D $6592 The two halves of a car facing up. Every car in the game uses this
. picture. The screen address before each half is set by #R$6AA5, which uses
. them to draw the player.
N $6592 #UDGARRAY1,$45,$04($6594;$659E)(car-facing-up)
W $6592,$02 Screen address for the front of the car.
@ $6594 label=CarFacingUp_Front
  $6594,$08 Front: #UDG(#PC,$45)
@ $659C label=CarFacingUp_RearPosition
W $659C,$02 Screen address for the rear of the car.
@ $659E label=CarFacingUp_Rear
  $659E,$08 Rear: #UDG(#PC,$45)

b $65A6 Graphics: Car Facing Right
@ $65A6 label=Graphics_CarFacingRight
D $65A6 The two halves of a car facing right. Every car in the game uses this
. picture. The screen address before each half is set by #R$6AA5, but nothing
. reads it.
N $65A6 #UDGARRAY2,$45,$04($65B2;$65A8)(car-facing-right)
W $65A6,$02 Screen address for the front of the car.
@ $65A8 label=CarFacingRight_Front
  $65A8,$08 Front: #UDG(#PC,$45)
@ $65B0 label=CarFacingRight_RearPosition
W $65B0,$02 Screen address for the rear of the car.
@ $65B2 label=CarFacingRight_Rear
  $65B2,$08 Rear: #UDG(#PC,$45)

b $65BA Graphics: Car Facing Down
@ $65BA label=Graphics_CarFacingDown
D $65BA The two halves of a car facing down. Every car in the game uses this
. picture. The screen address before each half is set by #R$6AA5, but nothing
. reads it.
N $65BA #UDGARRAY1,$45,$04($65C6;$65BC)(car-facing-down)
W $65BA,$02 Screen address for the front of the car.
@ $65BC label=CarFacingDown_Front
  $65BC,$08 Front: #UDG(#PC,$45)
@ $65C4 label=CarFacingDown_RearPosition
W $65C4,$02 Screen address for the rear of the car.
@ $65C6 label=CarFacingDown_Rear
  $65C6,$08 Rear: #UDG(#PC,$45)

b $65CE Graphics: Car Facing Left
@ $65CE label=Graphics_CarFacingLeft
D $65CE The two halves of a car facing left. Every car in the game uses this
. picture. The screen address before each half is set by #R$6AA5, but nothing
. reads it.
N $65CE #UDGARRAY2,$45,$04($65D0;$65DA)(car-facing-left)
W $65CE,$02 Screen address for the front of the car.
@ $65D0 label=CarFacingLeft_Front
  $65D0,$08 Front: #UDG(#PC,$45)
@ $65D8 label=CarFacingLeft_RearPosition
W $65D8,$02 Screen address for the rear of the car.
@ $65DA label=CarFacingLeft_Rear
  $65DA,$08 Rear: #UDG(#PC,$45)

u $65E2
  $65E2,$05

g $65E7 Current Maze
@ $65E7 label=Current_Maze
D $65E7 The number of the current maze, from #N$01 to #N$05.
  $65E7,$01

g $65E8 Road Colour
@ $65E8 label=Road_Colour
D $65E8 The colour of the bottom two rows, and of any road which a car has been
. along.
  $65E8,$01 #COLOUR(#PEEK(#PC))

g $65E9 Wall Colour
@ $65E9 label=Wall_Colour
D $65E9 The colour of the walls. The game recognises a wall by its colour.
  $65E9,$01 #COLOUR(#PEEK(#PC))

g $65EA Chase Car Colour
@ $65EA label=ChaseCar_Colour
D $65EA The colour of the six chase cars.
  $65EA,$01 #COLOUR(#PEEK(#PC))

g $65EB Gun Car Colour
@ $65EB label=GunCar_Colour
D $65EB The colour of the gun car.
  $65EB,$01 #COLOUR(#PEEK(#PC))

g $65EC Game Delay
@ $65EC label=Game_Delay
D $65EC The number of engine ticks to play on every turn. A lower number makes a
. faster game.
  $65EC,$01

g $65ED Score
@ $65ED label=Score
D $65ED The score for this game. The BASIC program reads this when the game
. ends, and multiplies it by a bonus for the chosen speed.
W $65ED,$02

g $65EF Crash Counter
@ $65EF label=Crash_Counter
D $65EF Starts at #N$03 and goes up by one with every crash, or whenever the
. player goes home too early. The game is over when it reaches #N$08.
  $65EF,$01

g $65F0 Turn Counter
@ $65F0 label=Turn_Counter
D $65F0 The number of turns since the start of the maze. This decides when each
. car sets off, and whether the player has stayed out long enough to go home.
W $65F0,$02

u $65F2
  $65F2,$02

g $65F4 Warning Triangle Counter
@ $65F4 label=WarningTriangle_Counter
D $65F4 Counts from #N$01 to #N($05), so that the warning triangles on the
. wrecks flicker.
  $65F4,$01

g $65F5 Car States
@ $65F5 label=ChaseCar_First_State
D $65F5 What each of the seven pursuing cars is doing.
. #TABLE(default,centre,centre)
. { =h Value | =h State }
. { #N$00 | Parked }
. { #N$01 | Following the player }
. { #N$02 | Wrecked (or firing, for the gun car) }
. TABLE#
  $65F5,$01 The first chase car.
@ $65F6 label=ChaseCar_Second_State
  $65F6,$01 The second chase car.
@ $65F7 label=ChaseCar_Third_State
  $65F7,$01 The third chase car.
@ $65F8 label=ChaseCar_Fourth_State
  $65F8,$01 The fourth chase car.
@ $65F9 label=ChaseCar_Fifth_State
  $65F9,$01 The fifth chase car.
@ $65FA label=ChaseCar_Sixth_State
  $65FA,$01 The sixth chase car.
@ $65FB label=GunCar_State
  $65FB,$01 The gun car.

u $65FC
  $65FC,$04

g $6600 Car Distances
@ $6600 label=ChaseCar_First_Distance
D $6600 How many moves each of the chase cars is behind the player. These all go
. down by one whenever the player brakes or is held up by a wall.
  $6600,$01 The first chase car.
@ $6601 label=ChaseCar_Second_Distance
  $6601,$01 The second chase car.
@ $6602 label=ChaseCar_Third_Distance
  $6602,$01 The third chase car.
@ $6603 label=ChaseCar_Fourth_Distance
  $6603,$01 The fourth chase car.
@ $6604 label=ChaseCar_Fifth_Distance
  $6604,$01 The fifth chase car.
@ $6605 label=ChaseCar_Sixth_Distance
  $6605,$01 The sixth chase car (the gun car is three moves further back).

u $6606
  $6606,$09

g $660F Car Positions
@ $660F label=Player_FrontPosition
D $660F The screen addresses of the front and the rear of every car.
W $660F,$02 Front of the player.
@ $6611 label=Player_RearPosition
W $6611,$02 Rear of the player.
@ $6613 label=ChaseCar_First_FrontPosition
W $6613,$02 Front of the first chase car.
@ $6615 label=ChaseCar_First_RearPosition
W $6615,$02 Rear of the first chase car.
@ $6617 label=ChaseCar_Second_FrontPosition
W $6617,$02 Front of the second chase car.
@ $6619 label=ChaseCar_Second_RearPosition
W $6619,$02 Rear of the second chase car.
@ $661B label=ChaseCar_Third_FrontPosition
W $661B,$02 Front of the third chase car.
@ $661D label=ChaseCar_Third_RearPosition
W $661D,$02 Rear of the third chase car.
@ $661F label=ChaseCar_Fourth_FrontPosition
W $661F,$02 Front of the fourth chase car.
@ $6621 label=ChaseCar_Fourth_RearPosition
W $6621,$02 Rear of the fourth chase car.
@ $6623 label=ChaseCar_Fifth_FrontPosition
W $6623,$02 Front of the fifth chase car.
@ $6625 label=ChaseCar_Fifth_RearPosition
W $6625,$02 Rear of the fifth chase car.
@ $6627 label=ChaseCar_Sixth_FrontPosition
W $6627,$02 Front of the sixth chase car.
@ $6629 label=ChaseCar_Sixth_RearPosition
W $6629,$02 Rear of the sixth chase car.
@ $662B label=GunCar_FrontPosition
W $662B,$02 Front of the gun car.
@ $662D label=GunCar_RearPosition
W $662D,$02 Rear of the gun car.

u $662F
  $662F,$09

g $6638 Player Shot Flag
@ $6638 label=PlayerShot_Flag
D $6638 Set to #N$01 when the gun car shoots the player.
  $6638,$01

u $6639
  $6639,$01

g $663A Shot Position
@ $663A label=Shot_Position
D $663A The screen address of the gun car's shot.
W $663A,$02

u $663C
  $663C,$03

g $663F Shot Wall Counter
@ $663F label=ShotWall_Counter
D $663F The number of pieces of wall which can still be hit in this burst of
. fire.
  $663F,$01

u $6640
  $6640,$03

g $6643 Patrol Offset
@ $6643 label=Patrol_Offset
D $6643 How far the gun car is along the bottom row, as an offset into #R$6979.
. Unlike most addresses the high byte comes first.
  $6643,$01 High byte, which is always #N$00.
@ $6644 label=Patrol_Offset_LowByte
  $6644,$01 Low byte.

g $6645 Patrol Direction
@ $6645 label=Patrol_Direction
D $6645 Set to #N$00 when the gun car is moving right, or #N$01 when it is
. moving left.
  $6645,$01

u $6646
  $6646,$08

g $664E Blank Tile
@ $664E label=Blank_Tile
D $664E An empty cell. This is drawn in place of the warning triangle, to make
. it flicker.
  $664E,$08 #UDG(#PC)

u $6656
  $6656,$03

g $6659 Player Trail
@ $6659 label=Player_Trail
D $6659 Where the player has been over the last #N$A0 moves, with the latest
. first. The other cars follow the same trail, from a set number of moves
. behind. Each move takes up five bytes.
. #TABLE(default,centre,centre)
. { =h Offset | =h Contents }
. { #N$00 | Front position }
. { #N$02 | Rear position }
. { #N$04 | Direction }
. TABLE#
W $6659,$02 The front of the car on the latest move.
@ $665B label=Player_Trail_Rear
W $665B,$02 The rear of the car on the latest move.
@ $665D label=Player_Trail_Direction
  $665D,$01 The direction of the car on the latest move.
@ $665E label=Player_Trail_Previous
  $665E,$031B,$05 The earlier moves.

b $6979 Starting Trail
@ $6979 label=Starting_Trail
D $6979 The trail at the start of each maze, in the same format as #R$6659. It
. runs along the bottom row and up to the entrance, so that the parked cars know
. how to get there. The gun car also goes along this on patrol.
  $6979,$9B,$05

u $6A14
  $6A14,$05

b $6A19 Starting Positions
@ $6A19 label=Starting_Positions
D $6A19 The front and rear positions of all eight cars at the start of each
. maze. This is copied to #R$660F.
W $6A19,$20,$02

u $6A39
  $6A39,$02

b $6A3B Starting Distances
@ $6A3B label=Starting_Distances
D $6A3B How many moves each chase car is behind the player at the start of each
. maze. This is copied to #R$6600.
  $6A3B,$06

c $6A41 Draw Walls
@ $6A41 label=Draw_Walls
D $6A41 Fills in the pattern on every piece of wall. The colours have already
. been set, by #R$7EF4.
  $6A41,$02 Set a counter for #N$16 character rows.
  $6A43,$03 Point #REGhl at #N$4000 (screen buffer).
@ $6A46 label=Draw_Walls_Row_Loop
  $6A46,$02 Stash the row counter and the screen address on the stack.
  $6A48,$02 Set a counter for #N$20 character columns.
@ $6A4A label=Draw_Walls_Column_Loop
  $6A4A,$02 Stash the column counter and the screen address on the stack.
N $6A4C Look up the colour of this cell.
  $6A4C,$01 Copy the high byte of the screen address to #REGa.
  $6A4D,$02,b$01 Keep only bits 3-4, which hold the third of the screen.
  $6A4F,$09 Turn this into the high byte of the attribute address.
  $6A58,$01 Fetch the colour of the cell.
N $6A59 The wall colour is the one which was used to draw the maze.
  $6A59,$06 Jump to #R$6A6D if this isn't the same as the wall colour at
. #R$7EFE(#N$7EFF).
N $6A5F This is a wall, so draw the tile.
  $6A5F,$02 Copy the screen address to #REGde, and leave it on the stack.
N $6A61 The low byte of this address is changed for each maze.
@ $6A61 label=Draw_Walls_TileAddress
  $6A61,$03 Point #REGhl at the wall tile for this maze, in #R$6CD4.
  $6A64,$02 Set a counter for the #N$08 pixel rows of the tile.
@ $6A66 label=Draw_Walls_Tile_Loop
  $6A66,$04 Copy a byte to the screen, and move down one pixel row.
  $6A6A,$03 Decrease the row counter by one, and jump back to #R$6A66 until the
. tile is drawn.
N $6A6D The cell is done, whether it was wall or road, so move on to the next
. one.
@ $6A6D label=Draw_Walls_NextColumn
  $6A6D,$02 Restore the screen address from the stack, and move right by one
. cell.
  $6A6F,$01 Restore the column counter from the stack.
  $6A70,$03 Decrease the column counter by one, and jump back to #R$6A4A until
. the row is finished.
N $6A73 Move down to the next character row.
  $6A73,$01 Restore the screen address of the start of the row from the stack.
  $6A74,$04 Move down one character row.
  $6A78,$05 Jump to #R$6A81 unless this has gone into the next third of the
. screen.
  $6A7D,$04 Step over the other pixel rows, to get to the start of the next
. third.
N $6A81 The screen address is ready for the next row, so see if there are any
. left.
@ $6A81 label=Draw_Walls_NextRow
  $6A81,$01 Restore the row counter from the stack.
  $6A82,$03 Decrease the row counter by one, and jump back to #R$6A46 until all
. of the rows are finished.
  $6A85,$03 Jump to #R$7F1D.

u $6A88
S $6A88,$1D

c $6AA5 Initialise Maze
@ $6AA5 label=Initialise_Maze
D $6AA5 Resets everything for the start of a maze, and draws the cars on the
. bottom two rows.
  $6AA5,$06 Write #N$01 to *#R$6591, so that the player is facing up.
N $6AAB Set the screen address in each of the car pictures.
  $6AAB,$01 Point #REGhl at the address in front of the first picture.
  $6AAC,$06 Write #N$50C1 (screen buffer) to *#R$6592.
  $6AB2,$03 Set the distance to the same address in the next picture.
  $6AB5,$04 Write the same address to *#R$65A6.
  $6AB9,$04 Write the same address to *#R$65BA.
  $6ABD,$04 Write the same address to *#R$65CE.
  $6AC1,$09 Write #N$50E1 (screen buffer) to *#R$659C.
  $6ACA,$04 Write the same address to *#R$65B0.
  $6ACE,$04 Write the same address to *#R$65C4.
  $6AD2,$04 Write the same address to *#R$65D8.
N $6AD6 Put the turn counter, the car states, the distances and the positions
. back to how they should be at the start of a maze.
  $6AD6,$08 Write #N($0000,$04,$04) to *#R$65F0.
  $6ADE,$03 Point #REGhl at the seven car states, at #R$65F5.
  $6AE1,$02 Set a counter for #N$07 cars.
@ $6AE3 label=Initialise_Maze_States_Loop
  $6AE3,$03 Write #N$00 to the car state, and move on to the next one.
  $6AE6,$03 Decrease the car counter by one, and jump back to #R$6AE3 until
. they're all parked.
  $6AE9,$0D Copy the six distances from #R$6A3B to #R$6600.
  $6AF6,$01 No operation.
  $6AF7,$0D Clear #R$660F, and everything up to the end of #R$6659.
N $6B04 Colour the bottom two rows.
  $6B04,$03 Point #REGhl at #R$65E8.
  $6B07,$03 Point #REGde at #N$5AC0 (attribute buffer).
  $6B0A,$02 Set a counter for #N$40 cells.
@ $6B0C label=Initialise_Maze_Colour_Loop
  $6B0C,$03 Write the road colour to the cell, and move on to the next one.
  $6B0F,$03 Decrease the cell counter by one, and jump back to #R$6B0C until
. both rows are coloured.
N $6B12 Draw the player's car.
  $6B12,$06 Load the front position from *#R$6592 into #REGde.
  $6B18,$02 Set a counter for the #N$08 pixel rows of the cell.
  $6B1A,$01 Point #REGhl at the front of the car facing up.
@ $6B1B label=Initialise_Maze_DrawFront_Loop
  $6B1B,$04 Copy a byte to the screen, and move down one pixel row.
  $6B1F,$03 Decrease the row counter by one, and jump back to #R$6B1B until the
. cell is drawn.
  $6B22,$03 Load the rear position from *#R$659C into #REGde.
  $6B25,$02 Set a counter for the #N$08 pixel rows of the cell.
  $6B27,$01 Point #REGhl at the rear of the car facing up.
@ $6B28 label=Initialise_Maze_DrawRear_Loop
  $6B28,$04 Copy a byte to the screen, and move down one pixel row.
  $6B2C,$03 Decrease the row counter by one, and jump back to #R$6B28 until the
. cell is drawn.
N $6B2F Draw the seven parked cars. #REGc starts high enough that copying the
. tiles never changes the car counter in #REGb.
  $6B2F,$03 Set a counter for #N$07 cars in #REGb.
  $6B32,$03 Point #REGde one pixel row above the first parked car.
@ $6B35 label=Initialise_Maze_ParkedCars_Loop
  $6B35,$01 Stash the screen address on the stack.
  $6B36,$02 Set a counter for the #N$08 pixel rows of the cell.
  $6B38,$03 Point #REGhl at the front of the car facing left, at #R$65D0.
@ $6B3B label=Initialise_Maze_ParkedFront_Loop
  $6B3B,$04 Move down one pixel row, and copy a byte to the screen.
  $6B3F,$03 Decrease the row counter by one, and jump back to #R$6B3B until the
. cell is drawn.
  $6B42,$03 Move the screen address right by one cell.
  $6B45,$02 Step over the screen address, to the rear of the car facing left.
  $6B47,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $6B49 label=Initialise_Maze_ParkedRear_Loop
  $6B49,$04 Move down one pixel row, and copy a byte to the screen.
  $6B4D,$03 Decrease the row counter by one, and jump back to #R$6B49 until the
. cell is drawn.
  $6B50,$03 Move the screen address right by two cells, leaving a gap between
. the cars.
  $6B53,$02 Decrease the car counter by one, and jump back to #R$6B35 until all
. of the cars are drawn.
N $6B55 These positions are replaced below, along with all the others.
  $6B55,$0A Copy the front position of the player from *#R$6592 to *#R$660F.
  $6B5F,$07 Copy the rear position of the player from *#R$659C to *#R$6611.
N $6B66 Colour the parked cars.
  $6B66,$04 Fetch the chase car colour from *#R$65EA.
  $6B6A,$03 Point #REGhl at #N$5AEC (attribute buffer).
  $6B6D,$02 Set a counter for #N$06 cars.
@ $6B6F label=Initialise_Maze_ColourCars_Loop
  $6B6F,$05 Colour both halves of the car, and move on to the next one.
  $6B74,$03 Decrease the car counter by one, and jump back to #R$6B6F until the
. chase cars are coloured.
  $6B77,$04 Fetch the gun car colour from *#R$65EB.
  $6B7B,$06 Write this to #N$5AFE (attribute buffer) and the cell after it.
N $6B81 Set up the starting trail and positions.
  $6B81,$0B Copy #R$6979 to #R$6659.
  $6B8C,$0B Copy #R$6A19 to #R$660F.
N $6B97 Fill the rest of the trail with copies of the last move, so that the
. cars which are further back wait in the corner.
  $6B97,$02 Set a counter for #N$32 moves.
  $6B99,$03 Point #REGde at the end of the starting trail, in #R$665E(#N$66F4).
@ $6B9C label=Initialise_Maze_Trail_Loop
  $6B9C,$08 Copy the last move of the starting trail, from #R$6979(#N$6A0F).
  $6BA4,$03 Decrease the move counter by one, and jump back to #R$6B9C until
. they're all copied.
  $6BA7,$02 Set a counter for another #N$4B moves.
@ $6BA9 label=Initialise_Maze_MoreTrail_Loop
  $6BA9,$08 Copy the last move of the starting trail, from #R$6979(#N$6A0F).
  $6BB1,$03 Decrease the move counter by one, and jump back to #R$6BA9 until
. they're all copied.
N $6BB4 Buzz to let the player know that the maze is ready.
N $6BB4 #HTML(#AUDIO0(maze-ready.wav)(#INCLUDE(MazeReady)))
  $6BB4,$02 Set a counter for #N$28 notes.
  $6BB6,$03 Set the pitch to #N($0064,$04,$04).
@ $6BB9 label=Initialise_Maze_Sound_Loop
  $6BB9,$03 Set the length of the note to #N$04 cycles.
  $6BBC,$02 Stash the pitch and the note counter on the stack.
  $6BBE,$03 Call #SKOOLKID$03B5(BEEPER).
  $6BC1,$02 Restore the note counter and the pitch from the stack.
  $6BC3,$02 No operation.
  $6BC5,$03 Decrease the note counter by one, and jump back to #R$6BB9 until
. they've all played.
  $6BC8,$03 Jump to #R$6BD1.

u $6BCB
S $6BCB,$06

c $6BD1 Wait For Start
@ $6BD1 label=Wait_ForStart
D $6BD1 Waits for the player to press a key before the maze begins.
  $6BD1,$05 Clear the last key press, in *#SKOOLKID$5C08(LAST_K).
@ $6BD6 label=Wait_ForStart_Loop
  $6BD6,$05 Jump back to #R$6BD6 until a key is pressed.
  $6BDB,$03 No operation.
  $6BDE,$02 Clear the key press, so that it doesn't count as a move.
E $6BD1 Continue on to #R$6BE0.

c $6BE0 Handle Controls
@ $6BE0 label=Handle_Controls
D $6BE0 The start of each turn. The car never stops by itself, so the only
. controls are the two turns and the brake.
. #TABLE(default,centre,centre)
. { =h Key | =h Action }
. { "n" or "z" | Turn left }
. { "m" | Turn right }
. { "x" | Brake }
. { "q" | Quit }
. TABLE#
  $6BE0,$06 Fetch the number of engine ticks from *#R$65EC.
  $6BE6,$03 Call #R$7055.
  $6BE9,$04 Fetch the last key press, from *#SKOOLKID$5C08(LAST_K).
  $6BED,$05 Jump to #R$6CFD if nothing has been pressed.
  $6BF2,$04 Jump to #R$6BF9 unless "q" was pressed.
  $6BF6,$01 Return.
N $6BF7 These two bytes are never used.
B $6BF7,$02
N $6BF9 See whether the player is braking.
@ $6BF9 label=Handle_Controls_TestBrake
  $6BF9,$04 Jump to #R$6C08 unless "x" was pressed.
N $6BFD The player's car misses a turn, and the others catch up by one move.
  $6BFD,$03 Call #R$7531.
  $6C00,$05 Clear the last key press, in *#SKOOLKID$5C08(LAST_K).
  $6C05,$03 Jump to #R$6D2A.
N $6C08 See whether the player is turning left.
@ $6C08 label=Handle_Controls_TestLeft
  $6C08,$04 Jump to #R$6C10 if "n" was pressed.
  $6C0C,$04 Jump to #R$6C64 unless "z" was pressed.
N $6C10 Look at the cell to the left of the player, depending on which way the
. car is facing.
@ $6C10 label=Turn_Left
  $6C10,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $6C18,$03 Call #R$7563.
  $6C1B,$01 Stash the attribute address on the stack.
  $6C1C,$04 Fetch the direction from *#R$6591.
  $6C20,$04 Jump to #R$6C28 unless the car is facing up.
  $6C24,$02 Restore the attribute address from the stack, and move left by one
. cell.
  $6C26,$02 Jump to #R$6C42.
N $6C28 The car isn't facing up, so try the next direction.
@ $6C28 label=Turn_Left_TestRight
  $6C28,$04 Jump to #R$6C35 unless the car is facing right.
  $6C2C,$07 Restore the attribute address from the stack, and move up by one
. row.
  $6C33,$02 Jump to #R$6C42.
N $6C35 The car isn't facing right either.
@ $6C35 label=Turn_Left_TestDown
  $6C35,$04 Jump to #R$6C3D unless the car is facing down.
  $6C39,$02 Restore the attribute address from the stack, and move right by one
. cell.
  $6C3B,$02 Jump to #R$6C42.
N $6C3D The only direction left is left.
@ $6C3D label=Turn_Left_FacingLeft
  $6C3D,$05 Restore the attribute address from the stack, and move down by one
. row.
N $6C42 Turning into a wall lets the other cars catch up.
@ $6C42 label=Turn_Left_TestWall
  $6C42,$08 Jump to #R$6C50 if the cell isn't the wall colour in *#R$65E9.
  $6C4A,$03 Call #R$7531.
  $6C4D,$03 No operation.
N $6C50 The car turns even if there's a wall in the way.
@ $6C50 label=Turn_Left_ChangeDirection
  $6C50,$04 Decrease *#R$6591 by one.
  $6C54,$05 Jump to #R$6C5C unless the direction has gone past #N$01.
  $6C59,$03 Write #N$04 to *#R$6591, to go from up to left.
N $6C5C The new direction is stored, so forget the key press to stop the car
. turning again on the next turn.
@ $6C5C label=Turn_Left_ClearKey
  $6C5C,$05 Clear the last key press, in *#SKOOLKID$5C08(LAST_K).
  $6C61,$03 Jump to #R$6CFD.
N $6C64 See whether the player is turning right.
@ $6C64 label=Handle_Controls_TestRight
  $6C64,$04 Jump to #R$6CB4 unless "m" was pressed.
N $6C68 Look at the cell to the right of the player, depending on which way the
. car is facing.
  $6C68,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $6C70,$03 Call #R$7563.
  $6C73,$01 Stash the attribute address on the stack.
  $6C74,$04 Fetch the direction from *#R$6591.
  $6C78,$04 Jump to #R$6C80 unless the car is facing up.
  $6C7C,$02 Restore the attribute address from the stack, and move right by one
. cell.
  $6C7E,$02 Jump to #R$6C9A.
N $6C80 The car isn't facing up, so try the next direction.
@ $6C80 label=Turn_Right_TestRight
  $6C80,$04 Jump to #R$6C8B unless the car is facing right.
  $6C84,$05 Restore the attribute address from the stack, and move down by one
. row.
  $6C89,$02 Jump to #R$6C9A.
N $6C8B The car isn't facing right either.
@ $6C8B label=Turn_Right_TestDown
  $6C8B,$04 Jump to #R$6C93 unless the car is facing down.
  $6C8F,$02 Restore the attribute address from the stack, and move left by one
. cell.
  $6C91,$02 Jump to #R$6C9A.
N $6C93 The only direction left is left.
@ $6C93 label=Turn_Right_FacingLeft
  $6C93,$07 Restore the attribute address from the stack, and move up by one
. row.
N $6C9A Turning into a wall lets the other cars catch up.
@ $6C9A label=Turn_Right_TestWall
  $6C9A,$08 Jump to #R$6CA8 if the cell isn't the wall colour in *#R$65E9.
  $6CA2,$03 Call #R$7531.
  $6CA5,$03 No operation.
N $6CA8 The car turns even if there's a wall in the way.
@ $6CA8 label=Turn_Right_ChangeDirection
  $6CA8,$04 Increase *#R$6591 by one.
  $6CAC,$05 Jump to #R$6CB4 unless the direction has gone past #N$04.
  $6CB1,$03 Write #N$01 to *#R$6591, to go from left to up.
N $6CB4 Any other key is ignored.
@ $6CB4 label=Handle_Controls_ClearKey
  $6CB4,$05 Clear the last key press, in *#SKOOLKID$5C08(LAST_K).
  $6CB9,$03 Jump to #R$6CFD.

u $6CBC
S $6CBC,$18

b $6CD4 Graphics: Wall Tiles
@ $6CD4 label=Graphics_WallTiles
D $6CD4 The wall pattern for each of the five mazes.
  $6CD4,$08 #R$7E2C: #UDG(#PC,$56)
  $6CDC,$08 #R$7D64: #UDG(#PC,$38)
  $6CE4,$08 #R$7C9C: #UDG(#PC,$4D)
  $6CEC,$08 #R$7BD4: #UDG(#PC,$06)
  $6CF4,$08 #R$7B0C: #UDG(#PC,$3B)

u $6CFC
  $6CFC,$01

c $6CFD Move Player
@ $6CFD label=Move_Player
D $6CFD Moves the player's car forward by one cell, in the direction it's
. facing.
  $6CFD,$03 Call #R$757B.
  $6D00,$08 Copy the direction from *#R$6591 to *#R$665D.
  $6D08,$07 Call #R$7595 if the car is facing up.
  $6D0F,$09 Call #R$7635 if the car is facing right.
  $6D18,$09 Call #R$76C1 if the car is facing down.
  $6D21,$09 Call #R$7761 if the car is facing left.
E $6CFD Continue on to #R$6D2A.

c $6D2A Move Other Cars
@ $6D2A label=Move_OtherCars
D $6D2A Counts the turns, and starts the chase cars and the gun car at set
. times. Every car which has started then moves along the player's trail.
. #TABLE(default,centre,centre)
. { =h Turn | =h Event }
. { #N$08 | The first chase car starts }
. { #N$1B | The second chase car starts }
. { #N$2A | The third chase car starts }
. { #N$4D | The fourth chase car starts }
. { #N$64 | The fifth chase car starts }
. { #N$81 | The sixth chase car and the gun car start }
. { #N$A0 | The gun car parks at the entrance }
. TABLE#
  $6D2A,$0A Increase the turn counter at *#R$65F0 by one, and keep a copy in
. #REGbc.
N $6D34 See whether it's time for the next car to start.
  $6D34,$08 Jump to #R$6D41 unless this is turn #N$08.
  $6D3C,$05 Write #N$01 to *#R$65F5, to start the first chase car.
N $6D41 The second chase car sets off #N$13 turns after the first.
@ $6D41 label=Start_ChaseCar_Second
  $6D41,$08 Jump to #R$6D4E unless this is turn #N$1B.
  $6D49,$05 Write #N$01 to *#R$65F6, to start the second chase car.
N $6D4E The third chase car sets off #N$0F turns after the second.
@ $6D4E label=Start_ChaseCar_Third
  $6D4E,$08 Jump to #R$6D5B unless this is turn #N$2A.
  $6D56,$05 Write #N$01 to *#R$65F7, to start the third chase car.
N $6D5B There's a longer gap of #N$23 turns before the fourth chase car.
@ $6D5B label=Start_ChaseCar_Fourth
  $6D5B,$08 Jump to #R$6D68 unless this is turn #N$4D.
  $6D63,$05 Write #N$01 to *#R$65F8, to start the fourth chase car.
N $6D68 The fifth chase car sets off #N$17 turns after the fourth.
@ $6D68 label=Start_ChaseCar_Fifth
  $6D68,$08 Jump to #R$6D75 unless this is turn #N$64.
  $6D70,$05 Write #N$01 to *#R$65F9, to start the fifth chase car.
N $6D75 The sixth chase car sets off #N$1D turns after the fifth.
@ $6D75 label=Start_ChaseCar_Sixth
  $6D75,$08 Jump to #R$6D82 unless this is turn #N$81.
  $6D7D,$05 Write #N$01 to *#R$65FA, to start the sixth chase car.
N $6D82 The gun car sets off on the same turn as the sixth chase car.
@ $6D82 label=Start_GunCar
  $6D82,$08 Jump to #R$6D8F unless this is turn #N$81.
  $6D8A,$05 Write #N$01 to *#R$65FB, to start the gun car.
N $6D8F The gun car only follows the player for a short time, so see if it's
. time to send it back to the entrance.
@ $6D8F label=Test_ParkGunCar
  $6D8F,$08 Jump to #R$6D9C unless this is turn #N$A0.
  $6D97,$03 Call #R$6401.
  $6D9A,$02 No operation.
N $6D9C Move the cars which are following the player.
@ $6D9C label=Move_FollowingCars
  $6D9C,$09 Call #R$77E3 if the first chase car is following the player.
  $6DA5,$09 Call #R$783F if the second chase car is following the player.
  $6DAE,$09 Call #R$74CD if the third chase car is following the player.
  $6DB7,$09 Call #R$7469 if the fourth chase car is following the player.
  $6DC0,$09 Call #R$7405 if the fifth chase car is following the player.
  $6DC9,$09 Call #R$73A1 if the sixth chase car is following the player.
  $6DD2,$09 Call #R$7328 if the gun car is following the player.
  $6DDB,$03 Jump to #R$6E8D.

c $6DDE Redraw Cars
@ $6DDE label=Redraw_Cars
D $6DDE Draws the player and every car which is following. This comes after all
. of the cars have moved, because clearing the old position of one car can rub
. out part of another.
N $6DDE The player's car is drawn without setting any colours, so the end of
. #R$78A8 is changed for a moment to make it return early.
  $6DDE,$05 Write #N$C9 (an early return) to *#R$78FD(#N$78FE).
  $6DE3,$05 Write #N$E1 to *#R$78FD, to take the front position off the stack
. first.
  $6DE8,$04 Fetch the direction of the player from *#R$665D.
  $6DEC,$03 Point #REGhl at the position of the player, at #R$660F.
  $6DEF,$03 Call #R$78A8.
N $6DF2 Put back the call to #R$755E.
  $6DF2,$05 Write #N$5E to *#R$78FD(#N$78FE).
  $6DF7,$05 Write #N$CD to *#R$78FD.
N $6DFC Redraw the cars which are following the player.
  $6DFC,$09 Call #R$781B if the first chase car is following the player.
  $6E05,$09 Call #R$7877 if the second chase car is following the player.
  $6E0E,$09 Call #R$7505 if the third chase car is following the player.
  $6E17,$09 Call #R$74A1 if the fourth chase car is following the player.
  $6E20,$09 Call #R$743D if the fifth chase car is following the player.
  $6E29,$09 Call #R$73D9 if the sixth chase car is following the player.
  $6E32,$08 Jump to #R$6E45 unless the gun car is following the player.
N $6E3A The gun car has its own colour, so change where #R$78A8 gets the colour
. from.
  $6E3A,$04 Change the first colour address at #R$7902(#N$7903) to #R$65EB.
  $6E3E,$04 Change the second colour address at #R$790D(#N$790E) to #R$65EB.
  $6E42,$03 Call #R$7368.
N $6E45 All of the cars are back on the screen, so go and finish the turn.
@ $6E45 label=Redraw_Cars_Finish
  $6E45,$03 Jump to #R$7052.

u $6E48 Unused: Older Maze Check
@ $6E48 label=Unused_MazeCheck
D $6E48 Nothing calls this. It's a shorter version of the check at #R$7093,
. which moves on to #R$7924 as soon as the player gets home.
C $6E48,$08 Jump to #R$6E53 if the player has reached the bottom two rows.
C $6E50,$03 Jump to #R$6BE0.
N $6E53 The player has reached the bottom two rows, so they're home.
@ $6E53 label=Unused_MazeCheck_Home
C $6E53,$03 Jump to #R$7924.
N $6E56 These bytes are never used.
S $6E56,$37

c $6E8D Check Player Collision
@ $6E8D label=Check_PlayerCollision
D $6E8D Compares both halves of the player's car with every other car. The list
. at #R$660F holds sixteen positions, and each half is compared with the #N$0F
. positions after it.
  $6E8D,$03 Point #REGhl at the player's position, at #R$660F.
  $6E90,$02 Set a counter for #N$02 halves of the car.
@ $6E92 label=Check_PlayerCollision_Loop
  $6E92,$01 Stash the half counter on the stack.
  $6E93,$03 Load this position into #REGbc.
  $6E96,$01 Stash the list pointer on the stack.
  $6E97,$02 Set a counter for #N$0F other positions.
@ $6E99 label=Check_PlayerCollision_Compare_Loop
  $6E99,$04 Load the next position from the list into #REGde.
  $6E9D,$01 Stash the list pointer on the stack.
  $6E9E,$07 Jump to #R$6EB5 if the two positions are different.
N $6EA5 The player has hit something.
  $6EA5,$03 Discard the two list pointers and the half counter from the stack.
  $6EA8,$03 Call #R$7292.
  $6EAB,$03 Call #R$71DF.
  $6EAE,$03 Jump to #R$71CD.
N $6EB1 These bytes are never used.
S $6EB1,$04
N $6EB5 There's no collision here, so try the next position.
@ $6EB5 label=Check_PlayerCollision_Next
  $6EB5,$01 Restore the list pointer from the stack.
  $6EB6,$03 Decrease the position counter by one, and jump back to #R$6E99 until
. they've all been compared.
  $6EB9,$02 Restore the pointer to this half of the car from the stack, and move
. on to the other half.
  $6EBB,$01 Restore the half counter from the stack.
  $6EBC,$03 Decrease the half counter by one, and jump back to #R$6E92 until
. both halves have been checked.
E $6E8D Continue on to #R$6EBF.

c $6EBF Check Chase Car Collisions
@ $6EBF label=Check_ChaseCarCollisions
D $6EBF Compares both halves of the first five chase cars with the cars after
. them in the list at #R$660F. When two cars collide, only the earlier one is
. wrecked.
N $6EBF Check the first chase car.
  $6EBF,$03 Point #REGhl at the position of this car, at #R$6613.
  $6EC2,$02 Set a counter for #N$02 halves of the car.
@ $6EC4 label=Check_ChaseCarCollisions_First_Loop
  $6EC4,$01 Stash the half counter on the stack.
  $6EC5,$03 Load this position into #REGbc.
  $6EC8,$01 Stash the list pointer on the stack.
  $6EC9,$02 Set a counter for #N$0D other positions.
@ $6ECB label=Check_ChaseCarCollisions_First_Compare_Loop
  $6ECB,$04 Load the next position from the list into #REGde.
  $6ECF,$01 Stash the list pointer on the stack.
  $6ED0,$07 Jump to #R$6EE7 if the two positions are different.
N $6ED7 This car has hit another one.
  $6ED7,$03 Discard the two list pointers and the half counter from the stack.
  $6EDA,$03 Point #REGhl at the state of this car, at #R$65F5.
  $6EDD,$03 Call #R$7275.
  $6EE0,$02 Jump to #R$6EEF, which carries on because the zero flag is always
. set.
N $6EE2 These bytes are never used.
S $6EE2,$05
N $6EE7 There's no collision here, so try the next position.
@ $6EE7 label=Check_ChaseCarCollisions_First_Next
  $6EE7,$01 Restore the list pointer from the stack.
  $6EE8,$03 Decrease the position counter by one, and jump back to #R$6ECB until
. they've all been compared.
  $6EEB,$02 Restore the pointer to this half of the car from the stack, and move
. on to the other half.
  $6EED,$01 Restore the half counter from the stack.
  $6EEE,$01 Decrease the half counter by one.
N $6EEF Both paths meet here. A car which has just been wrecked always arrives
. with the zero flag set, so its other half isn't checked.
@ $6EEF label=Check_ChaseCarCollisions_First_Finish
  $6EEF,$02 Jump back to #R$6EC4 until both halves have been checked.
N $6EF1 Check the second chase car.
@ $6EF1 label=Check_ChaseCarCollisions_Second
  $6EF1,$03 Point #REGhl at the position of this car, at #R$6617.
  $6EF4,$02 Set a counter for #N$02 halves of the car.
@ $6EF6 label=Check_ChaseCarCollisions_Second_Loop
  $6EF6,$01 Stash the half counter on the stack.
  $6EF7,$03 Load this position into #REGbc.
  $6EFA,$01 Stash the list pointer on the stack.
  $6EFB,$02 Set a counter for #N$0B other positions.
@ $6EFD label=Check_ChaseCarCollisions_Second_Compare_Loop
  $6EFD,$04 Load the next position from the list into #REGde.
  $6F01,$01 Stash the list pointer on the stack.
  $6F02,$07 Jump to #R$6F19 if the two positions are different.
N $6F09 This car has hit another one.
  $6F09,$03 Discard the two list pointers and the half counter from the stack.
  $6F0C,$03 Point #REGhl at the state of this car, at #R$65F6.
  $6F0F,$03 Call #R$7275.
  $6F12,$02 Jump to #R$6F21, which carries on because the zero flag is always
. set.
N $6F14 These bytes are never used.
S $6F14,$05
N $6F19 There's no collision here, so try the next position.
@ $6F19 label=Check_ChaseCarCollisions_Second_Next
  $6F19,$01 Restore the list pointer from the stack.
  $6F1A,$03 Decrease the position counter by one, and jump back to #R$6EFD until
. they've all been compared.
  $6F1D,$02 Restore the pointer to this half of the car from the stack, and move
. on to the other half.
  $6F1F,$01 Restore the half counter from the stack.
  $6F20,$01 Decrease the half counter by one.
N $6F21 Both paths meet here. A car which has just been wrecked always arrives
. with the zero flag set, so its other half isn't checked.
@ $6F21 label=Check_ChaseCarCollisions_Second_Finish
  $6F21,$02 Jump back to #R$6EF6 until both halves have been checked.
N $6F23 Check the third chase car.
@ $6F23 label=Check_ChaseCarCollisions_Third
  $6F23,$03 Point #REGhl at the position of this car, at #R$661B.
  $6F26,$02 Set a counter for #N$02 halves of the car.
@ $6F28 label=Check_ChaseCarCollisions_Third_Loop
  $6F28,$01 Stash the half counter on the stack.
  $6F29,$03 Load this position into #REGbc.
  $6F2C,$01 Stash the list pointer on the stack.
  $6F2D,$02 Set a counter for #N$09 other positions.
@ $6F2F label=Check_ChaseCarCollisions_Third_Compare_Loop
  $6F2F,$04 Load the next position from the list into #REGde.
  $6F33,$01 Stash the list pointer on the stack.
  $6F34,$07 Jump to #R$6F4B if the two positions are different.
N $6F3B This car has hit another one.
  $6F3B,$03 Discard the two list pointers and the half counter from the stack.
  $6F3E,$03 Point #REGhl at the state of this car, at #R$65F7.
  $6F41,$03 Call #R$7275.
  $6F44,$02 Jump to #R$6F53, which carries on because the zero flag is always
. set.
N $6F46 These bytes are never used.
S $6F46,$05
N $6F4B There's no collision here, so try the next position.
@ $6F4B label=Check_ChaseCarCollisions_Third_Next
  $6F4B,$01 Restore the list pointer from the stack.
  $6F4C,$03 Decrease the position counter by one, and jump back to #R$6F2F until
. they've all been compared.
  $6F4F,$02 Restore the pointer to this half of the car from the stack, and move
. on to the other half.
  $6F51,$01 Restore the half counter from the stack.
  $6F52,$01 Decrease the half counter by one.
N $6F53 Both paths meet here. A car which has just been wrecked always arrives
. with the zero flag set, so its other half isn't checked.
@ $6F53 label=Check_ChaseCarCollisions_Third_Finish
  $6F53,$02 Jump back to #R$6F28 until both halves have been checked.
N $6F55 Check the fourth chase car.
@ $6F55 label=Check_ChaseCarCollisions_Fourth
  $6F55,$03 Point #REGhl at the position of this car, at #R$661F.
  $6F58,$02 Set a counter for #N$02 halves of the car.
@ $6F5A label=Check_ChaseCarCollisions_Fourth_Loop
  $6F5A,$01 Stash the half counter on the stack.
  $6F5B,$03 Load this position into #REGbc.
  $6F5E,$01 Stash the list pointer on the stack.
  $6F5F,$02 Set a counter for #N$07 other positions.
@ $6F61 label=Check_ChaseCarCollisions_Fourth_Compare_Loop
  $6F61,$04 Load the next position from the list into #REGde.
  $6F65,$01 Stash the list pointer on the stack.
  $6F66,$07 Jump to #R$6F7D if the two positions are different.
N $6F6D This car has hit another one.
  $6F6D,$03 Discard the two list pointers and the half counter from the stack.
  $6F70,$03 Point #REGhl at the state of this car, at #R$65F8.
  $6F73,$03 Call #R$7275.
  $6F76,$02 Jump to #R$6F85, which carries on because the zero flag is always
. set.
N $6F78 These bytes are never used.
S $6F78,$05
N $6F7D There's no collision here, so try the next position.
@ $6F7D label=Check_ChaseCarCollisions_Fourth_Next
  $6F7D,$01 Restore the list pointer from the stack.
  $6F7E,$03 Decrease the position counter by one, and jump back to #R$6F61 until
. they've all been compared.
  $6F81,$02 Restore the pointer to this half of the car from the stack, and move
. on to the other half.
  $6F83,$01 Restore the half counter from the stack.
  $6F84,$01 Decrease the half counter by one.
N $6F85 Both paths meet here. A car which has just been wrecked always arrives
. with the zero flag set, so its other half isn't checked.
@ $6F85 label=Check_ChaseCarCollisions_Fourth_Finish
  $6F85,$02 Jump back to #R$6F5A until both halves have been checked.
N $6F87 Check the fifth chase car.
@ $6F87 label=Check_ChaseCarCollisions_Fifth
  $6F87,$03 Point #REGhl at the position of this car, at #R$6623.
  $6F8A,$02 Set a counter for #N$02 halves of the car.
@ $6F8C label=Check_ChaseCarCollisions_Fifth_Loop
  $6F8C,$01 Stash the half counter on the stack.
  $6F8D,$03 Load this position into #REGbc.
  $6F90,$01 Stash the list pointer on the stack.
  $6F91,$02 Set a counter for #N$05 other positions.
@ $6F93 label=Check_ChaseCarCollisions_Fifth_Compare_Loop
  $6F93,$04 Load the next position from the list into #REGde.
  $6F97,$01 Stash the list pointer on the stack.
  $6F98,$07 Jump to #R$6FAF if the two positions are different.
N $6F9F This car has hit another one.
  $6F9F,$03 Discard the two list pointers and the half counter from the stack.
  $6FA2,$03 Point #REGhl at the state of this car, at #R$65F9.
  $6FA5,$03 Call #R$7275.
  $6FA8,$02 Jump to #R$6FB7, which carries on because the zero flag is always
. set.
N $6FAA These bytes are never used.
S $6FAA,$05
N $6FAF There's no collision here, so try the next position.
@ $6FAF label=Check_ChaseCarCollisions_Fifth_Next
  $6FAF,$01 Restore the list pointer from the stack.
  $6FB0,$03 Decrease the position counter by one, and jump back to #R$6F93 until
. they've all been compared.
  $6FB3,$02 Restore the pointer to this half of the car from the stack, and move
. on to the other half.
  $6FB5,$01 Restore the half counter from the stack.
  $6FB6,$01 Decrease the half counter by one.
N $6FB7 Both paths meet here. A car which has just been wrecked always arrives
. with the zero flag set, so its other half isn't checked.
@ $6FB7 label=Check_ChaseCarCollisions_Fifth_Finish
  $6FB7,$02 Jump back to #R$6F8C until both halves have been checked.
E $6EBF Continue on to #R$6FB9.

c $6FB9 Draw Wrecks
@ $6FB9 label=Draw_Wrecks
D $6FB9 Draws a flickering warning triangle over both halves of each wrecked
. chase car.
  $6FB9,$08 Jump to #R$6FD7 unless the first chase car is wrecked.
  $6FC1,$01 Stash the state pointer on the stack.
  $6FC2,$06 Load the front position from *#R$6613 into #REGde.
  $6FC8,$03 Call #R$72D9.
  $6FCB,$06 Load the rear position from *#R$6615 into #REGde.
  $6FD1,$03 Call #R$72D9.
  $6FD4,$01 Restore the state pointer from the stack.
  $6FD5,$02 No operation.
N $6FD7 The second chase car is next.
@ $6FD7 label=Draw_Wrecks_SecondCar
  $6FD7,$08 Jump to #R$6FF5 unless the second chase car is wrecked.
  $6FDF,$01 Stash the state pointer on the stack.
  $6FE0,$06 Load the front position from *#R$6617 into #REGde.
  $6FE6,$03 Call #R$72D9.
  $6FE9,$06 Load the rear position from *#R$6619 into #REGde.
  $6FEF,$03 Call #R$72D9.
  $6FF2,$01 Restore the state pointer from the stack.
  $6FF3,$02 No operation.
N $6FF5 The third chase car is next.
@ $6FF5 label=Draw_Wrecks_ThirdCar
  $6FF5,$08 Jump to #R$7013 unless the third chase car is wrecked.
  $6FFD,$01 Stash the state pointer on the stack.
  $6FFE,$06 Load the front position from *#R$661B into #REGde.
  $7004,$03 Call #R$72D9.
  $7007,$06 Load the rear position from *#R$661D into #REGde.
  $700D,$03 Call #R$72D9.
  $7010,$01 Restore the state pointer from the stack.
  $7011,$02 No operation.
N $7013 The fourth chase car is next.
@ $7013 label=Draw_Wrecks_FourthCar
  $7013,$08 Jump to #R$7031 unless the fourth chase car is wrecked.
  $701B,$01 Stash the state pointer on the stack.
  $701C,$06 Load the front position from *#R$661F into #REGde.
  $7022,$03 Call #R$72D9.
  $7025,$06 Load the rear position from *#R$6621 into #REGde.
  $702B,$03 Call #R$72D9.
  $702E,$01 Restore the state pointer from the stack.
  $702F,$02 No operation.
N $7031 The fifth chase car is next. The sixth one isn't checked here, as
. #R$7211 draws its triangles.
@ $7031 label=Draw_Wrecks_FifthCar
  $7031,$08 Jump to #R$704F unless the fifth chase car is wrecked.
  $7039,$01 Stash the state pointer on the stack.
  $703A,$06 Load the front position from *#R$6623 into #REGde.
  $7040,$03 Call #R$72D9.
  $7043,$06 Load the rear position from *#R$6625 into #REGde.
  $7049,$03 Call #R$72D9.
  $704C,$01 Restore the state pointer from the stack.
  $704D,$02 No operation.
N $704F All of the wrecks are drawn, so carry on with the cars which are still
. moving.
@ $704F label=Draw_Wrecks_Finish
  $704F,$03 Jump to #R$6DDE.
N $7052 The cars have all been redrawn, and #R$6E45 jumps here to finish off the
. turn.
@ $7052 label=Finish_Turn
  $7052,$03 Jump to #R$7093.

c $7055 Play Engine Sound
@ $7055 label=Play_EngineSound
D $7055 Makes the ticking sound of the engine. This is also what sets the speed
. of the game. The pause after each tick gets a little shorter on every turn,
. until the player next crashes.
R $7055 A Number of ticks
N $7055 #HTML(#AUDIO0(engine.wav)(#INCLUDE(Engine)))
  $7055,$03 Set the pitch to #N$0C78.
@ $7058 label=Play_EngineSound_Loop
  $7058,$02 Stash the pitch and the tick counter on the stack.
  $705A,$03 Set the length to a single cycle.
  $705D,$03 Call #R$639D.
N $7060 The length of this pause is changed below, and reset by #R$7286.
@ $7060 label=Engine_Pause
  $7060,$03 Set the length of the pause.
@ $7063 label=Play_EngineSound_Pause_Loop
  $7063,$05 Decrease the length by one, and jump back to #R$7063 until the pause
. is over.
  $7068,$02 Restore the tick counter and the pitch from the stack.
  $706A,$01 No operation.
  $706B,$03 Decrease the tick counter by one, and jump back to #R$7058 until all
. of the ticks have played.
N $706E Make the game slightly faster for the next turn.
  $706E,$06 Load the length of the pause from #R$7060(#N$7061) into #REGbc.
  $7074,$01 Decrease the length by one.
  $7075,$04 Jump to #R$707A if there's any pause left.
  $7079,$01 Put the length back to #N($0001,$04,$04), as it can't get any
. shorter.
N $707A The new length can't be zero here, as that would make the loop at
. #R$7063 count through all #N$10000 values.
@ $707A label=Play_EngineSound_StorePause
  $707A,$03 Write the new length of the pause to #R$7060(#N$7061).
  $707D,$01 Return.

u $707E
S $707E,$15

c $7093 Check Maze End
@ $7093 label=Check_MazeEnd
D $7093 The player finishes a maze by going back to the bottom two rows, after
. staying out for more than #N$C8 turns. There's a bonus of #N$64 points for
. doing this.
  $7093,$03 Call #R$7211.
  $7096,$06 Load the front position of the player from *#R$660F into #REGbc.
  $709C,$08 Jump to #R$70CD if the player isn't in the bottom two rows.
N $70A4 The player is home, so see whether it's too early.
  $70A4,$06 Load the turn counter from *#R$65F0 into #REGbc.
  $70AA,$08 Jump to #R$70C6 if there have been #N$C8 turns or fewer.
N $70B2 The player stayed out for long enough, so the maze is complete and
. there's a bonus.
  $70B2,$06 Load the score from *#R$65ED into #REGbc.
  $70B8,$01 Stash the score pointer on the stack.
  $70B9,$06 Add #N$64 points to the score.
  $70BF,$01 Restore the score pointer from the stack.
  $70C0,$03 Write the new score to *#R$65ED.
  $70C3,$03 Jump to #R$7924.
N $70C6 Going home too early counts as a crash.
@ $70C6 label=Check_MazeEnd_TooEarly
  $70C6,$04 Increase *#R$65EF by one.
  $70CA,$03 Jump to #R$71CD.
N $70CD The player is still out in the maze.
@ $70CD label=Check_MazeEnd_TestGunCar
  $70CD,$08 Jump to #R$70D8 if the gun car is firing.
  $70D5,$03 Jump to #R$6BE0.
E $7093 Continue on to #R$70D8 if the gun car is firing.

c $70D8 Move Gun Car
@ $70D8 label=Move_GunCar
D $70D8 Once the chase cars have all been wrecked, the gun car drives up and
. down the bottom row and fires at the player on every turn.
  $70D8,$06 Load the front position of the gun car from *#R$662B into #REGbc.
  $70DE,$04 Load the rear position of the gun car from *#R$662D into #REGde.
  $70E2,$03 Stash the variable pointer, and the rear and front positions on the
. stack.
N $70E5 Rub out the front of the car.
  $70E5,$02 Copy the front position to #REGhl (using the stack).
  $70E7,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $70E9 label=Move_GunCar_ClearFront_Loop
  $70E9,$03 Clear a pixel row, and move down one row.
  $70EC,$03 Decrease the row counter by one, and jump back to #R$70E9 until the
. cell is clear.
  $70EF,$01 Restore the front position from the stack.
  $70F0,$03 Call #R$7563.
  $70F3,$07 Set the cell to the road colour, from *#R$65E8.
N $70FA Rub out the rear of the car.
  $70FA,$02 Copy the rear position from the stack into #REGhl.
  $70FC,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $70FE label=Move_GunCar_ClearRear_Loop
  $70FE,$03 Clear a pixel row, and move down one row.
  $7101,$03 Decrease the row counter by one, and jump back to #R$70FE until the
. cell is clear.
  $7104,$01 Restore the rear position from the stack.
  $7105,$03 Call #R$7563.
  $7108,$07 Set the cell to the road colour, from *#R$65E8.
N $710F Turn round at each end of the row.
  $710F,$08 Jump to #R$711A unless *#R$6644 is #N($96), which is the right-hand
. end.
  $7117,$03 Write #N$01 to *#R$6645, to start moving left.
N $711A The car can also turn round at the other end.
@ $711A label=Move_GunCar_TestLeftEnd
  $711A,$04 Jump to #R$7121 unless *#R$6644 is #N($05), which is the left-hand
. end.
  $711E,$03 Write #N$00 to *#R$6645, to start moving right.
N $7121 The direction is settled, so move the car along by one entry.
@ $7121 label=Move_GunCar_TestDirection
  $7121,$08 Jump to #R$7141 if *#R$6645 shows that the car is moving left.
N $7129 The car is moving right, which is backwards along the starting trail.
  $7129,$06 Add #N$05 to *#R$6644, to move on by one entry.
  $712F,$03 Load the offset from *#R$6643 into #REGbc.
  $7132,$04 Point #REGhl at the last byte of the rear position in this entry of
. #R$6979.
  $7136,$01 Restore the variable pointer from the stack.
  $7137,$08 Copy the positions from the trail to *#R$662B and *#R$662D.
  $713F,$02 Jump to #R$7157.
N $7141 The car is moving left.
@ $7141 label=Move_GunCar_Left
  $7141,$06 Take #N$05 away from *#R$6644, to move back by one entry.
  $7147,$03 Load the offset from *#R$6643 into #REGbc.
  $714A,$04 Point #REGhl at the last byte of the rear position in this entry of
. #R$6979.
  $714E,$01 Restore the variable pointer from the stack.
  $714F,$08 Copy the positions from the trail to *#R$662B and *#R$662D.
N $7157 Draw the front of the car. It always faces left, whichever way it's
. going.
@ $7157 label=Move_GunCar_Draw
  $7157,$08 Copy the front position from *#R$662B to #REGhl.
  $715F,$01 Stash the front position on the stack.
  $7160,$03 Call #R$7563.
  $7163,$07 Set the cell to the gun car's colour, from *#R$65EB.
  $716A,$01 Restore the front position from the stack.
  $716B,$03 Point #REGhl at the front of the car facing left, at #R$65D0.
  $716E,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7170 label=Move_GunCar_DrawFront_Loop
  $7170,$04 Copy a byte to the screen, and move down one pixel row.
  $7174,$03 Decrease the row counter by one, and jump back to #R$7170 until the
. cell is drawn.
N $7177 Draw the rear of the car.
  $7177,$08 Copy the rear position from *#R$662D to #REGhl.
  $717F,$01 Stash the rear position on the stack.
  $7180,$03 Call #R$7563.
  $7183,$07 Set the cell to the gun car's colour, from *#R$65EB.
  $718A,$01 Restore the rear position from the stack.
  $718B,$03 Point #REGhl at the rear of the car facing left, at #R$65DA.
  $718E,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7190 label=Move_GunCar_DrawRear_Loop
  $7190,$04 Copy a byte to the screen, and move down one pixel row.
  $7194,$03 Decrease the row counter by one, and jump back to #R$7190 until the
. cell is drawn.
N $7197 Now fire the gun. Being shot ends the maze, but it doesn't add anything
. to #R$65EF.
  $7197,$03 Call #R$64C9.
  $719A,$08 Jump to #R$71A5 unless *#R$6638 shows that the player was shot.
  $71A2,$03 Jump to #R$71CD.
N $71A5 The shot missed, so carry on with the next turn.
@ $71A5 label=Move_GunCar_Missed
  $71A5,$03 Jump to #R$6BE0.

u $71A8
S $71A8,$05

c $71AD Add Wreck Score
@ $71AD label=Add_WreckScore
D $71AD Adds #N$1E points to the score, for one wrecked chase car.
  $71AD,$06 Load the score from *#R$65ED into #REGbc.
  $71B3,$01 Stash the score pointer on the stack.
  $71B4,$06 Add #N$1E points to the score.
  $71BA,$01 Restore the score pointer from the stack.
  $71BB,$03 Write the new score to *#R$65ED.
  $71BE,$01 Return.

u $71BF
S $71BF,$06

c $71C5 Count Crash
@ $71C5 label=Count_Crash
D $71C5 Adds one to the number of crashes.
  $71C5,$04 Increase *#R$65EF by one.
  $71C9,$01 Return.

u $71CA
S $71CA,$03

c $71CD Check Game Over
@ $71CD label=Check_GameOver
D $71CD Ends the game after the fifth crash, by returning to the BASIC program.
. Otherwise the player moves on to the next maze, even though this one wasn't
. finished.
  $71CD,$07 Return if *#R$65EF is #N$08.
  $71D4,$03 Jump to #R$7924.

u $71D7
S $71D7,$08

c $71DF Score Wrecks
@ $71DF label=Score_Wrecks
D $71DF Adds up the points for the wrecked chase cars when the player crashes.
. Only the first four chase cars are counted. This isn't used when the player
. gets home or is shot, so the wrecks are worth nothing then.
  $71DF,$08 Jump to #R$71EC unless *#R$65F5 shows that the first chase car is
. wrecked.
  $71E7,$01 Stash the state pointer on the stack.
  $71E8,$03 Call #R$71AD.
  $71EB,$01 Restore the state pointer from the stack.
N $71EC See if the second chase car adds to the score.
@ $71EC label=Score_Wrecks_SecondCar
  $71EC,$06 Jump to #R$71F7 unless *#R$65F6 shows that the second chase car is
. wrecked.
  $71F2,$01 Stash the state pointer on the stack.
  $71F3,$03 Call #R$71AD.
  $71F6,$01 Restore the state pointer from the stack.
N $71F7 See if the third chase car adds to the score.
@ $71F7 label=Score_Wrecks_ThirdCar
  $71F7,$06 Jump to #R$7202 unless *#R$65F7 shows that the third chase car is
. wrecked.
  $71FD,$01 Stash the state pointer on the stack.
  $71FE,$03 Call #R$71AD.
  $7201,$01 Restore the state pointer from the stack.
N $7202 See if the fourth chase car adds to the score. This is the last one to
. be counted.
@ $7202 label=Score_Wrecks_FourthCar
  $7202,$06 Jump to #R$720D unless *#R$65F8 shows that the fourth chase car is
. wrecked.
  $7208,$01 Stash the state pointer on the stack.
  $7209,$03 Call #R$71AD.
  $720C,$01 Restore the state pointer from the stack.
N $720D All four cars have been counted.
@ $720D label=Score_Wrecks_Finish
  $720D,$03 Call #R$71C5.
  $7210,$01 Return.

c $7211 Check All Wrecked
@ $7211 label=Check_AllWrecked
D $7211 Once the first five chase cars have been wrecked, this wrecks the sixth
. one too. It also sets the gun car off on its patrol, with a bonus of #N$C8
. points.
  $7211,$07 Return unless the first chase car is wrecked.
  $7218,$05 Return unless the second chase car is wrecked.
  $721D,$05 Return unless the third chase car is wrecked.
  $7222,$05 Return unless the fourth chase car is wrecked.
  $7227,$05 Return unless the fifth chase car is wrecked.
N $722C All five are wrecked, so draw a warning triangle over the sixth one as
. well.
  $722C,$06 Load the front position of the sixth chase car from *#R$6627 into
. #REGde.
  $7232,$03 Call #R$72D9.
  $7235,$06 Load the rear position of the sixth chase car from *#R$6629 into
. #REGde.
  $723B,$03 Call #R$72D9.
  $723E,$05 Write #N$02 to *#R$65FA.
N $7243 The rest only happens once, and only if the gun car isn't following the
. player.
  $7243,$07 Return unless *#R$65FB is #N$00.
  $724A,$02 Write #N$02 to *#R$65FB, so that the gun car starts firing.
  $724C,$0F Play the siren five times, by calling #R$72A7.
  $725B,$07 Load the score from *#R$65ED into #REGbc, and stash the score
. pointer on the stack.
  $7262,$06 Add #N$C8 points to the score.
  $7268,$01 Restore the score pointer from the stack.
  $7269,$03 Write the new score to *#R$65ED.
  $726C,$01 Return.

u $726D
S $726D,$08

c $7275 Wreck Chase Car
@ $7275 label=Wreck_ChaseCar
D $7275 Marks a chase car as wrecked, and plays the siren if this has only just
. happened.
R $7275 HL Pointer to the state of the chase car
  $7275,$05 Jump to #R$727F if the car is already wrecked.
  $727A,$02 Write #N$02 to the car state.
  $727C,$03 Call #R$72A7.
N $727F A car which was already wrecked comes straight here, so the siren only
. plays once for each wreck.
@ $727F label=Wreck_ChaseCar_Return
  $727F,$01 Return.

u $7280
S $7280,$06

c $7286 Reset Engine Pause
@ $7286 label=Reset_EnginePause
D $7286 Slows the game back down after a crash, by resetting the length of the
. pause between the engine ticks.
  $7286,$08 Write #N$0300 to #R$7060(#N$7061).
  $728E,$02 Set a counter for #N$FA notes.
  $7290,$02 Jump to #R$7294.

c $7292 Play Crash Sound
@ $7292 label=Play_CrashSound
D $7292 Plays a long run of falling notes, for when the player crashes or is
. shot. The BASIC program also calls this, as part of the opening tune.
N $7292 #HTML(#AUDIO0(crash.wav)(#INCLUDE(Crash)))
  $7292,$02 Jump to #R$7286.
N $7294 The engine pause has been reset, and the note counter is now set.
@ $7294 label=Play_CrashSound_Start
  $7294,$03 Set the pitch to #N($0064,$04,$04).
@ $7297 label=Play_CrashSound_Loop
  $7297,$03 Set the length of the note to #N$04 cycles.
  $729A,$02 Stash the pitch and the note counter on the stack.
  $729C,$03 Call #R$639D.
  $729F,$02 Restore the note counter and the pitch from the stack.
  $72A1,$02 Lower the note, by adding #N$02 to the pitch.
  $72A3,$03 Decrease the note counter by one, and jump back to #R$7297 until
. they've all played.
  $72A6,$01 Return.

c $72A7 Play Siren
@ $72A7 label=Play_Siren
D $72A7 Plays a siren which rises and falls twice. The BASIC program also calls
. this, as part of the opening tune.
N $72A7 #HTML(#AUDIO0(siren.wav)(#INCLUDE(Siren)))
  $72A7,$02 Set a counter for #N$02 repeats.
@ $72A9 label=Play_Siren_Loop
  $72A9,$01 Stash the repeat counter on the stack.
N $72AA The first half of the siren rises.
  $72AA,$02 Set a counter for #N$64 notes.
  $72AC,$03 Set the pitch to #N($0078,$04,$04).
@ $72AF label=Play_Siren_Rising_Loop
  $72AF,$02 Stash the pitch and the note counter on the stack.
  $72B1,$03 Set the length of the note to #N$02 cycles.
  $72B4,$03 Call #R$639D.
  $72B7,$02 Restore the note counter and the pitch from the stack.
  $72B9,$01 Raise the note, by taking one off the pitch.
  $72BA,$03 Decrease the note counter by one, and jump back to #R$72AF until
. they've all played.
N $72BD The second half falls.
  $72BD,$02 Set a counter for #N$64 notes.
  $72BF,$03 Set the pitch to #N($0078,$04,$04).
@ $72C2 label=Play_Siren_Falling_Loop
  $72C2,$02 Stash the pitch and the note counter on the stack.
  $72C4,$03 Set the length of the note to #N$02 cycles.
  $72C7,$03 Call #R$639D.
  $72CA,$02 Restore the note counter and the pitch from the stack.
  $72CC,$01 Lower the note, by adding one to the pitch.
  $72CD,$03 Decrease the note counter by one, and jump back to #R$72C2 until
. they've all played.
  $72D0,$01 Restore the repeat counter from the stack.
  $72D1,$03 Decrease the repeat counter by one, and jump back to #R$72A9 until
. both have played.
  $72D4,$01 Return.

u $72D5
S $72D5,$04

c $72D9 Draw Warning Triangle
@ $72D9 label=Draw_WarningTriangle
D $72D9 Draws a warning triangle over one half of a wrecked car. It's left blank
. on one call out of every five, which makes it flicker.
R $72D9 DE Screen address of the cell
  $72D9,$04 Increase *#R$65F4 by one.
  $72DD,$05 Jump to #R$72E4 unless the counter has reached #N$06.
  $72E2,$02 Write #N$01 to *#R$65F4, to start again.
N $72E4 The counter is now between #N$01 and #N($05), and one of those values
. leaves the cell blank.
@ $72E4 label=Draw_WarningTriangle_TestBlank
  $72E4,$05 Jump to #R$7313 if the counter is #N$02.
N $72E9 The triangle uses the road colour with #N$02 taken away, which gives it
. an INK of #INK$03.
  $72E9,$03 Stash the screen address on the stack, and copy it to #REGhl.
  $72EC,$03 Call #R$7563.
  $72EF,$01 Stash the attribute address on the stack.
  $72F0,$07 Take #N$02 away from the road colour, in *#R$65E8.
  $72F7,$02 Restore the attribute address from the stack, and write the colour
. to the cell.
N $72F9 Draw the triangle one pixel row at a time.
  $72F9,$01 Restore the screen address from the stack.
  $72FA,$0C Draw the top half of the triangle.
  $7306,$0B Draw the bottom half of the triangle.
  $7311,$02 Jump to #R$731F.
N $7313 Leave the cell blank this time.
@ $7313 label=Draw_WarningTriangle_Blank
  $7313,$03 Point #REGhl at #R$664E.
  $7316,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7318 label=Draw_WarningTriangle_Blank_Loop
  $7318,$04 Copy a byte to the screen, and move down one pixel row.
  $731C,$03 Decrease the row counter by one, and jump back to #R$7318 until the
. cell is blank.
N $731F The cell now holds either the triangle or nothing at all.
@ $731F label=Draw_WarningTriangle_Return
  $731F,$01 Return.

u $7320
S $7320,$08

c $7328 Move Following Gun Car
@ $7328 label=Move_FollowingGunCar
D $7328 Moves the gun car along the player's trail, three moves behind the sixth
. chase car. This only happens between turns #N$81 and #N$A0.
N $7328 The gun car has its own colour, so change where #R$78A8 gets the colour
. from.
  $7328,$04 Change the first colour address at #R$7902(#N$7903) to #R$65EB.
  $732C,$04 Change the second colour address at #R$790D(#N$790E) to #R$65EB.
N $7330 Rub out the front of the car.
  $7330,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7332,$08 Copy the front position from *#R$662B to #REGhl.
  $733A,$01 Stash the front position on the stack.
@ $733B label=Move_FollowingGunCar_ClearFront_Loop
  $733B,$03 Clear a pixel row, and move down one row.
  $733E,$03 Decrease the row counter by one, and jump back to #R$733B until the
. cell is clear.
  $7341,$01 Restore the front position from the stack.
  $7342,$03 Call #R$7563.
  $7345,$02 Copy the attribute address to #REGde (using the stack).
  $7347,$05 Set the cell to the road colour, from *#R$65E8.
N $734C Rub out the rear of the car.
  $734C,$02 Set a counter for the #N$08 pixel rows of the cell.
  $734E,$08 Copy the rear position from *#R$662D to #REGhl.
  $7356,$01 Stash the rear position on the stack.
@ $7357 label=Move_FollowingGunCar_ClearRear_Loop
  $7357,$03 Clear a pixel row, and move down one row.
  $735A,$03 Decrease the row counter by one, and jump back to #R$7357 until the
. cell is clear.
  $735D,$01 Restore the rear position from the stack.
  $735E,$03 Call #R$7563.
  $7361,$02 Copy the attribute address to #REGde (using the stack).
  $7363,$05 Set the cell to the road colour, from *#R$65E8.
N $7368 Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $7368 label=Redraw_FollowingGunCar
  $7368,$07 Load the distance from *#R$6605 into #REGbc.
  $736F,$03 Add #N($03), as the gun car is further back.
  $7372,$02 Copy the distance to #REGhl (using the stack).
  $7374,$02 Set a counter to add it another #N$04 times.
@ $7376 label=Redraw_FollowingGunCar_Multiply_Loop
  $7376,$01 Add the distance again.
  $7377,$03 Decrease the counter by one, and jump back to #R$7376 until it's
. been multiplied by five.
  $737A,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $7380,$01 Fetch the direction of the car.
  $7381,$09 Copy both of the positions from the trail to *#R$662B and *#R$662D.
  $738A,$01 Point #REGhl at the positions in the trail.
  $738B,$03 Call #R$78A8.
N $738E Put the colour back for the chase cars.
  $738E,$04 Change the first colour address at #R$7902(#N$7903) back to #R$65EA.
  $7392,$04 Change the second colour address at #R$790D(#N$790E) back to
. #R$65EA.
  $7396,$01 Return.

u $7397
S $7397,$0A

c $73A1 Move Sixth Chase Car
@ $73A1 label=Move_ChaseCar_Sixth
D $73A1 Moves the sixth chase car along the player's trail.
N $73A1 Rub out the front of the car.
  $73A1,$02 Set a counter for the #N$08 pixel rows of the cell.
  $73A3,$08 Copy the front position from *#R$6627 to #REGhl.
  $73AB,$01 Stash the front position on the stack.
@ $73AC label=Move_ChaseCar_Sixth_ClearFront_Loop
  $73AC,$03 Clear a pixel row, and move down one row.
  $73AF,$03 Decrease the row counter by one, and jump back to #R$73AC until the
. cell is clear.
  $73B2,$01 Restore the front position from the stack.
  $73B3,$03 Call #R$7563.
  $73B6,$02 Copy the attribute address to #REGde (using the stack).
  $73B8,$05 Set the cell to the road colour, from *#R$65E8.
N $73BD Rub out the rear of the car.
  $73BD,$02 Set a counter for the #N$08 pixel rows of the cell.
  $73BF,$08 Copy the rear position from *#R$6629 to #REGhl.
  $73C7,$01 Stash the rear position on the stack.
@ $73C8 label=Move_ChaseCar_Sixth_ClearRear_Loop
  $73C8,$03 Clear a pixel row, and move down one row.
  $73CB,$03 Decrease the row counter by one, and jump back to #R$73C8 until the
. cell is clear.
  $73CE,$01 Restore the rear position from the stack.
  $73CF,$03 Call #R$7563.
  $73D2,$02 Copy the attribute address to #REGde (using the stack).
  $73D4,$05 Set the cell to the road colour, from *#R$65E8.
N $73D9 Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $73D9 label=Redraw_ChaseCar_Sixth
  $73D9,$07 Load the distance from *#R$6605 into #REGbc.
  $73E0,$02 Copy the distance to #REGhl (using the stack).
  $73E2,$02 Set a counter to add it another #N$04 times.
@ $73E4 label=Redraw_ChaseCar_Sixth_Multiply_Loop
  $73E4,$01 Add the distance again.
  $73E5,$03 Decrease the counter by one, and jump back to #R$73E4 until it's
. been multiplied by five.
  $73E8,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $73EE,$01 Fetch the direction of the car.
  $73EF,$09 Copy both of the positions from the trail to *#R$6627 and *#R$6629.
  $73F8,$01 Point #REGhl at the positions in the trail.
  $73F9,$03 Call #R$78A8.
  $73FC,$01 Return.

u $73FD
S $73FD,$08

c $7405 Move Fifth Chase Car
@ $7405 label=Move_ChaseCar_Fifth
D $7405 Moves the fifth chase car along the player's trail.
N $7405 Rub out the front of the car.
  $7405,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7407,$08 Copy the front position from *#R$6623 to #REGhl.
  $740F,$01 Stash the front position on the stack.
@ $7410 label=Move_ChaseCar_Fifth_ClearFront_Loop
  $7410,$03 Clear a pixel row, and move down one row.
  $7413,$03 Decrease the row counter by one, and jump back to #R$7410 until the
. cell is clear.
  $7416,$01 Restore the front position from the stack.
  $7417,$03 Call #R$7563.
  $741A,$02 Copy the attribute address to #REGde (using the stack).
  $741C,$05 Set the cell to the road colour, from *#R$65E8.
N $7421 Rub out the rear of the car.
  $7421,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7423,$08 Copy the rear position from *#R$6625 to #REGhl.
  $742B,$01 Stash the rear position on the stack.
@ $742C label=Move_ChaseCar_Fifth_ClearRear_Loop
  $742C,$03 Clear a pixel row, and move down one row.
  $742F,$03 Decrease the row counter by one, and jump back to #R$742C until the
. cell is clear.
  $7432,$01 Restore the rear position from the stack.
  $7433,$03 Call #R$7563.
  $7436,$02 Copy the attribute address to #REGde (using the stack).
  $7438,$05 Set the cell to the road colour, from *#R$65E8.
N $743D Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $743D label=Redraw_ChaseCar_Fifth
  $743D,$07 Load the distance from *#R$6604 into #REGbc.
  $7444,$02 Copy the distance to #REGhl (using the stack).
  $7446,$02 Set a counter to add it another #N$04 times.
@ $7448 label=Redraw_ChaseCar_Fifth_Multiply_Loop
  $7448,$01 Add the distance again.
  $7449,$03 Decrease the counter by one, and jump back to #R$7448 until it's
. been multiplied by five.
  $744C,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $7452,$01 Fetch the direction of the car.
  $7453,$09 Copy both of the positions from the trail to *#R$6623 and *#R$6625.
  $745C,$01 Point #REGhl at the positions in the trail.
  $745D,$03 Call #R$78A8.
  $7460,$01 Return.

u $7461
S $7461,$08

c $7469 Move Fourth Chase Car
@ $7469 label=Move_ChaseCar_Fourth
D $7469 Moves the fourth chase car along the player's trail.
N $7469 Rub out the front of the car.
  $7469,$02 Set a counter for the #N$08 pixel rows of the cell.
  $746B,$08 Copy the front position from *#R$661F to #REGhl.
  $7473,$01 Stash the front position on the stack.
@ $7474 label=Move_ChaseCar_Fourth_ClearFront_Loop
  $7474,$03 Clear a pixel row, and move down one row.
  $7477,$03 Decrease the row counter by one, and jump back to #R$7474 until the
. cell is clear.
  $747A,$01 Restore the front position from the stack.
  $747B,$03 Call #R$7563.
  $747E,$02 Copy the attribute address to #REGde (using the stack).
  $7480,$05 Set the cell to the road colour, from *#R$65E8.
N $7485 Rub out the rear of the car.
  $7485,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7487,$08 Copy the rear position from *#R$6621 to #REGhl.
  $748F,$01 Stash the rear position on the stack.
@ $7490 label=Move_ChaseCar_Fourth_ClearRear_Loop
  $7490,$03 Clear a pixel row, and move down one row.
  $7493,$03 Decrease the row counter by one, and jump back to #R$7490 until the
. cell is clear.
  $7496,$01 Restore the rear position from the stack.
  $7497,$03 Call #R$7563.
  $749A,$02 Copy the attribute address to #REGde (using the stack).
  $749C,$05 Set the cell to the road colour, from *#R$65E8.
N $74A1 Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $74A1 label=Redraw_ChaseCar_Fourth
  $74A1,$07 Load the distance from *#R$6603 into #REGbc.
  $74A8,$02 Copy the distance to #REGhl (using the stack).
  $74AA,$02 Set a counter to add it another #N$04 times.
@ $74AC label=Redraw_ChaseCar_Fourth_Multiply_Loop
  $74AC,$01 Add the distance again.
  $74AD,$03 Decrease the counter by one, and jump back to #R$74AC until it's
. been multiplied by five.
  $74B0,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $74B6,$01 Fetch the direction of the car.
  $74B7,$09 Copy both of the positions from the trail to *#R$661F and *#R$6621.
  $74C0,$01 Point #REGhl at the positions in the trail.
  $74C1,$03 Call #R$78A8.
  $74C4,$01 Return.

u $74C5
S $74C5,$08

c $74CD Move Third Chase Car
@ $74CD label=Move_ChaseCar_Third
D $74CD Moves the third chase car along the player's trail.
N $74CD Rub out the front of the car.
  $74CD,$02 Set a counter for the #N$08 pixel rows of the cell.
  $74CF,$08 Copy the front position from *#R$661B to #REGhl.
  $74D7,$01 Stash the front position on the stack.
@ $74D8 label=Move_ChaseCar_Third_ClearFront_Loop
  $74D8,$03 Clear a pixel row, and move down one row.
  $74DB,$03 Decrease the row counter by one, and jump back to #R$74D8 until the
. cell is clear.
  $74DE,$01 Restore the front position from the stack.
  $74DF,$03 Call #R$7563.
  $74E2,$02 Copy the attribute address to #REGde (using the stack).
  $74E4,$05 Set the cell to the road colour, from *#R$65E8.
N $74E9 Rub out the rear of the car.
  $74E9,$02 Set a counter for the #N$08 pixel rows of the cell.
  $74EB,$08 Copy the rear position from *#R$661D to #REGhl.
  $74F3,$01 Stash the rear position on the stack.
@ $74F4 label=Move_ChaseCar_Third_ClearRear_Loop
  $74F4,$03 Clear a pixel row, and move down one row.
  $74F7,$03 Decrease the row counter by one, and jump back to #R$74F4 until the
. cell is clear.
  $74FA,$01 Restore the rear position from the stack.
  $74FB,$03 Call #R$7563.
  $74FE,$02 Copy the attribute address to #REGde (using the stack).
  $7500,$05 Set the cell to the road colour, from *#R$65E8.
N $7505 Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $7505 label=Redraw_ChaseCar_Third
  $7505,$07 Load the distance from *#R$6602 into #REGbc.
  $750C,$02 Copy the distance to #REGhl (using the stack).
  $750E,$02 Set a counter to add it another #N$04 times.
@ $7510 label=Redraw_ChaseCar_Third_Multiply_Loop
  $7510,$01 Add the distance again.
  $7511,$03 Decrease the counter by one, and jump back to #R$7510 until it's
. been multiplied by five.
  $7514,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $751A,$01 Fetch the direction of the car.
  $751B,$09 Copy both of the positions from the trail to *#R$661B and *#R$661D.
  $7524,$01 Point #REGhl at the positions in the trail.
  $7525,$03 Call #R$78A8.
  $7528,$01 Return.

u $7529
S $7529,$08

c $7531 Reduce Car Distances
@ $7531 label=Reduce_CarDistances
D $7531 Brings all of the chase cars one move closer to the player.
  $7531,$03 Point #REGhl at the distances, at #R$6600.
  $7534,$02 Set a counter for #N$06 cars.
@ $7536 label=Reduce_CarDistances_Loop
  $7536,$06 Decrease the distance by one.
  $753C,$01 Move on to the next distance.
  $753D,$03 Decrease the car counter by one, and jump back to #R$7536 until
. they've all been changed.
  $7540,$01 Return.

u $7541
S $7541,$08

c $7549 Remove Trail Move
@ $7549 label=Remove_TrailMove
D $7549 Takes the latest move off the trail, because a wall stopped the player
. from making it. This undoes the work of #R$757B.
  $7549,$0B Move the whole of the trail at #R$6659 back by one entry.
  $7554,$01 Return.

u $7555
S $7555,$09

c $755E Convert Drawn Position
@ $755E label=Convert_DrawnPosition
D $755E An alternative way into the routine below, with a very short delay. Only
. #R$78A8 uses this.
  $755E,$05 No operation.
E $755E Continue on to #R$7563.

c $7563 Convert To Attribute Address
@ $7563 label=Convert_ToAttributeAddress
D $7563 Finds the attribute address for a cell on the screen.
R $7563 HL Screen address of the top of the cell
R $7563 O:HL Attribute address of the cell
  $7563,$01 Copy the high byte of the screen address to #REGa.
  $7564,$02,b$01 Keep only bits 3-4, which hold the third of the screen.
  $7566,$06 Move these down to bits 0-1.
  $756C,$03 Add the high byte of the start of the attribute buffer.
  $756F,$01 Return.

u $7570
S $7570,$0B

c $757B Add Trail Move
@ $757B label=Add_TrailMove
D $757B Makes room at the start of the trail for the next move, and drops the
. oldest one from the end.
  $757B,$0B Move the whole of the trail at #R$6659 on by one entry.
  $7586,$01 Return.

u $7587
S $7587,$0E

c $7595 Move Player Up
@ $7595 label=Move_Player_Up
D $7595 Moves the player's car up by one cell. If there's a wall in the way then
. the car stays where it is, and the chase cars catch up.
  $7595,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $759D,$03 Call #R$7563.
  $75A0,$06 Move up by one cell.
  $75A6,$07 Jump to #R$75B6 if the cell isn't the wall colour in *#R$65E9.
N $75AD The car has hit a wall.
  $75AD,$03 Call #R$7531.
  $75B0,$03 Call #R$7549.
  $75B3,$01 No operation.
  $75B4,$02 Jump to #R$762F.
N $75B6 The road is clear, so rub out the front of the car.
@ $75B6 label=Move_Player_Up_RoadClear
  $75B6,$03 Point #REGhl at the front position of the player, at #R$660F.
  $75B9,$02 Set a counter for the #N$08 pixel rows of the cell.
  $75BB,$05 Copy the position to #REGhl.
@ $75C0 label=Move_Player_Up_ClearFront_Loop
  $75C0,$03 Clear a pixel row, and move down one row.
  $75C3,$03 Decrease the row counter by one, and jump back to #R$75C0 until the
. cell is clear.
N $75C6 Rub out the rear of the car.
  $75C6,$03 Point #REGhl at the rear position of the player, at #R$6611.
  $75C9,$02 Set a counter for the #N$08 pixel rows of the cell.
  $75CB,$05 Copy the position to #REGhl.
@ $75D0 label=Move_Player_Up_ClearRear_Loop
  $75D0,$03 Clear a pixel row, and move down one row.
  $75D3,$03 Decrease the row counter by one, and jump back to #R$75D0 until the
. cell is clear.
N $75D6 The rear of the car moves to where the front was.
  $75D6,$0A Copy *#R$660F to *#R$6611.
  $75E0,$0A Copy the previous front position from *#R$665E to *#R$665B.
N $75EA Move the front of the car up.
  $75EA,$06 Load the front position from *#R$660F into #REGbc.
  $75F0,$05 Jump to #R$75FB if the car isn't in the top row of a third of the
. screen.
  $75F5,$02 Set a counter for the #N$07 pixel rows to step over.
@ $75F7 label=Move_Player_Up_PreviousThird_Loop
  $75F7,$04 Move back one pixel row, and jump back to #R$75F7 until the position
. is in the third above.
N $75FB Moving up a row takes #N$20 off the position. If this crosses into the
. third above, then it also takes off the last of the eight pixel rows.
@ $75FB label=Move_Player_Up_NextRow
  $75FB,$02 Copy the position to #REGhl (using the stack).
  $75FD,$06 Move up one character row.
  $7603,$02 Copy the new position to #REGde (using the stack).
  $7605,$06 Write the new front position to *#R$660F.
  $760B,$06 Write the new front position to *#R$6659 as well.
N $7611 Draw the front of the car.
  $7611,$03 Point #REGhl at the front of the car facing up, at #R$6594.
  $7614,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7616 label=Move_Player_Up_DrawFront_Loop
  $7616,$04 Copy a byte to the screen, and move down one pixel row.
  $761A,$03 Decrease the row counter by one, and jump back to #R$7616 until the
. cell is drawn.
N $761D Draw the rear of the car.
  $761D,$06 Load the rear position from *#R$6611 into #REGde.
  $7623,$03 Point #REGhl at the rear of the car facing up, at #R$659E.
  $7626,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7628 label=Move_Player_Up_DrawRear_Loop
  $7628,$04 Copy a byte to the screen, and move down one pixel row.
  $762C,$03 Decrease the row counter by one, and jump back to #R$7628 until the
. cell is drawn.
N $762F The car has either moved up, or been stopped by a wall.
@ $762F label=Move_Player_Up_Return
  $762F,$01 Return.

u $7630
S $7630,$05

c $7635 Move Player Right
@ $7635 label=Move_Player_Right
D $7635 Moves the player's car right by one cell. If there's a wall in the way
. then the car stays where it is, and the chase cars catch up.
  $7635,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $763D,$03 Call #R$7563.
  $7640,$01 Move right by one cell.
  $7641,$07 Jump to #R$7651 if the cell isn't the wall colour in *#R$65E9.
N $7648 The car has hit a wall.
  $7648,$03 Call #R$7531.
  $764B,$03 Call #R$7549.
  $764E,$01 No operation.
  $764F,$02 Jump to #R$76B6.
N $7651 The road is clear, so rub out the front of the car.
@ $7651 label=Move_Player_Right_RoadClear
  $7651,$03 Point #REGhl at the front position of the player, at #R$660F.
  $7654,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7656,$05 Copy the position to #REGhl.
@ $765B label=Move_Player_Right_ClearFront_Loop
  $765B,$03 Clear a pixel row, and move down one row.
  $765E,$03 Decrease the row counter by one, and jump back to #R$765B until the
. cell is clear.
N $7661 Rub out the rear of the car.
  $7661,$03 Point #REGhl at the rear position of the player, at #R$6611.
  $7664,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7666,$05 Copy the position to #REGhl.
@ $766B label=Move_Player_Right_ClearRear_Loop
  $766B,$03 Clear a pixel row, and move down one row.
  $766E,$03 Decrease the row counter by one, and jump back to #R$766B until the
. cell is clear.
N $7671 The rear of the car moves to where the front was.
  $7671,$0A Copy *#R$660F to *#R$6611.
  $767B,$0A Copy the previous front position from *#R$665E to *#R$665B.
N $7685 Move the front of the car right.
  $7685,$06 Load the front position from *#R$660F into #REGde.
  $768B,$01 Move right by one cell.
  $768C,$06 Write the new front position to *#R$660F.
  $7692,$06 Write the new front position to *#R$6659 as well.
N $7698 Draw the front of the car.
  $7698,$03 Point #REGhl at the front of the car facing right, at #R$65A8.
  $769B,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $769D label=Move_Player_Right_DrawFront_Loop
  $769D,$04 Copy a byte to the screen, and move down one pixel row.
  $76A1,$03 Decrease the row counter by one, and jump back to #R$769D until the
. cell is drawn.
N $76A4 Draw the rear of the car.
  $76A4,$06 Load the rear position from *#R$6611 into #REGde.
  $76AA,$03 Point #REGhl at the rear of the car facing right, at #R$65B2.
  $76AD,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $76AF label=Move_Player_Right_DrawRear_Loop
  $76AF,$04 Copy a byte to the screen, and move down one pixel row.
  $76B3,$03 Decrease the row counter by one, and jump back to #R$76AF until the
. cell is drawn.
N $76B6 The car has either moved right, or been stopped by a wall.
@ $76B6 label=Move_Player_Right_Return
  $76B6,$01 Return.

u $76B7
S $76B7,$0A

c $76C1 Move Player Down
@ $76C1 label=Move_Player_Down
D $76C1 Moves the player's car down by one cell. If there's a wall in the way
. then the car stays where it is, and the chase cars catch up.
  $76C1,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $76C9,$03 Call #R$7563.
  $76CC,$06 Move down by one cell.
  $76D2,$07 Jump to #R$76E2 if the cell isn't the wall colour in *#R$65E9.
N $76D9 The car has hit a wall.
  $76D9,$03 Call #R$7531.
  $76DC,$03 Call #R$7549.
  $76DF,$01 No operation.
  $76E0,$02 Jump to #R$775B.
N $76E2 The road is clear, so rub out the front of the car.
@ $76E2 label=Move_Player_Down_RoadClear
  $76E2,$03 Point #REGhl at the front position of the player, at #R$660F.
  $76E5,$02 Set a counter for the #N$08 pixel rows of the cell.
  $76E7,$05 Copy the position to #REGhl.
@ $76EC label=Move_Player_Down_ClearFront_Loop
  $76EC,$03 Clear a pixel row, and move down one row.
  $76EF,$03 Decrease the row counter by one, and jump back to #R$76EC until the
. cell is clear.
N $76F2 Rub out the rear of the car.
  $76F2,$03 Point #REGhl at the rear position of the player, at #R$6611.
  $76F5,$02 Set a counter for the #N$08 pixel rows of the cell.
  $76F7,$05 Copy the position to #REGhl.
@ $76FC label=Move_Player_Down_ClearRear_Loop
  $76FC,$03 Clear a pixel row, and move down one row.
  $76FF,$03 Decrease the row counter by one, and jump back to #R$76FC until the
. cell is clear.
N $7702 The rear of the car moves to where the front was.
  $7702,$0A Copy *#R$660F to *#R$6611.
  $770C,$0A Copy the previous front position from *#R$665E to *#R$665B.
N $7716 Move the front of the car down.
  $7716,$06 Load the front position from *#R$660F into #REGbc.
  $771C,$05 Jump to #R$7727 if the car isn't in the bottom row of a third of the
. screen.
  $7721,$02 Set a counter for the #N$07 pixel rows to step over.
@ $7723 label=Move_Player_Down_NextThird_Loop
  $7723,$04 Move on one pixel row, and jump back to #R$7723 until the position
. is in the third below.
N $7727 Moving down a row adds #N$20 to the position. If this crosses into the
. third below, then it also adds the last of the eight pixel rows.
@ $7727 label=Move_Player_Down_NextRow
  $7727,$02 Copy the position to #REGhl (using the stack).
  $7729,$06 Move down one character row.
  $772F,$02 Copy the new position to #REGde (using the stack).
  $7731,$06 Write the new front position to *#R$660F.
  $7737,$06 Write the new front position to *#R$6659 as well.
N $773D Draw the front of the car.
  $773D,$03 Point #REGhl at the front of the car facing down, at #R$65BC.
  $7740,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7742 label=Move_Player_Down_DrawFront_Loop
  $7742,$04 Copy a byte to the screen, and move down one pixel row.
  $7746,$03 Decrease the row counter by one, and jump back to #R$7742 until the
. cell is drawn.
N $7749 Draw the rear of the car.
  $7749,$06 Load the rear position from *#R$6611 into #REGde.
  $774F,$03 Point #REGhl at the rear of the car facing down, at #R$65C6.
  $7752,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $7754 label=Move_Player_Down_DrawRear_Loop
  $7754,$04 Copy a byte to the screen, and move down one pixel row.
  $7758,$03 Decrease the row counter by one, and jump back to #R$7754 until the
. cell is drawn.
N $775B The car has either moved down, or been stopped by a wall.
@ $775B label=Move_Player_Down_Return
  $775B,$01 Return.

u $775C
S $775C,$05

c $7761 Move Player Left
@ $7761 label=Move_Player_Left
D $7761 Moves the player's car left by one cell. If there's a wall in the way
. then the car stays where it is, and the chase cars catch up.
  $7761,$08 Copy the front position of the player from *#R$660F to #REGhl.
  $7769,$03 Call #R$7563.
  $776C,$01 Move left by one cell.
  $776D,$07 Jump to #R$777D if the cell isn't the wall colour in *#R$65E9.
N $7774 The car has hit a wall.
  $7774,$03 Call #R$7531.
  $7777,$03 Call #R$7549.
  $777A,$01 No operation.
  $777B,$02 Jump to #R$77E2.
N $777D The road is clear, so rub out the front of the car.
@ $777D label=Move_Player_Left_RoadClear
  $777D,$03 Point #REGhl at the front position of the player, at #R$660F.
  $7780,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7782,$05 Copy the position to #REGhl.
@ $7787 label=Move_Player_Left_ClearFront_Loop
  $7787,$03 Clear a pixel row, and move down one row.
  $778A,$03 Decrease the row counter by one, and jump back to #R$7787 until the
. cell is clear.
N $778D Rub out the rear of the car.
  $778D,$03 Point #REGhl at the rear position of the player, at #R$6611.
  $7790,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7792,$05 Copy the position to #REGhl.
@ $7797 label=Move_Player_Left_ClearRear_Loop
  $7797,$03 Clear a pixel row, and move down one row.
  $779A,$03 Decrease the row counter by one, and jump back to #R$7797 until the
. cell is clear.
N $779D The rear of the car moves to where the front was.
  $779D,$0A Copy *#R$660F to *#R$6611.
  $77A7,$0A Copy the previous front position from *#R$665E to *#R$665B.
N $77B1 Move the front of the car left.
  $77B1,$06 Load the front position from *#R$660F into #REGde.
  $77B7,$01 Move left by one cell.
  $77B8,$06 Write the new front position to *#R$660F.
  $77BE,$06 Write the new front position to *#R$6659 as well.
N $77C4 Draw the front of the car.
  $77C4,$03 Point #REGhl at the front of the car facing left, at #R$65D0.
  $77C7,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $77C9 label=Move_Player_Left_DrawFront_Loop
  $77C9,$04 Copy a byte to the screen, and move down one pixel row.
  $77CD,$03 Decrease the row counter by one, and jump back to #R$77C9 until the
. cell is drawn.
N $77D0 Draw the rear of the car.
  $77D0,$06 Load the rear position from *#R$6611 into #REGde.
  $77D6,$03 Point #REGhl at the rear of the car facing left, at #R$65DA.
  $77D9,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $77DB label=Move_Player_Left_DrawRear_Loop
  $77DB,$04 Copy a byte to the screen, and move down one pixel row.
  $77DF,$03 Decrease the row counter by one, and jump back to #R$77DB until the
. cell is drawn.
N $77E2 The car has either moved left, or been stopped by a wall.
@ $77E2 label=Move_Player_Left_Return
  $77E2,$01 Return.

c $77E3 Move First Chase Car
@ $77E3 label=Move_ChaseCar_First
D $77E3 Moves the first chase car along the player's trail.
N $77E3 Rub out the front of the car.
  $77E3,$02 Set a counter for the #N$08 pixel rows of the cell.
  $77E5,$08 Copy the front position from *#R$6613 to #REGhl.
  $77ED,$01 Stash the front position on the stack.
@ $77EE label=Move_ChaseCar_First_ClearFront_Loop
  $77EE,$03 Clear a pixel row, and move down one row.
  $77F1,$03 Decrease the row counter by one, and jump back to #R$77EE until the
. cell is clear.
  $77F4,$01 Restore the front position from the stack.
  $77F5,$03 Call #R$7563.
  $77F8,$02 Copy the attribute address to #REGde (using the stack).
  $77FA,$05 Set the cell to the road colour, from *#R$65E8.
N $77FF Rub out the rear of the car.
  $77FF,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7801,$08 Copy the rear position from *#R$6615 to #REGhl.
  $7809,$01 Stash the rear position on the stack.
@ $780A label=Move_ChaseCar_First_ClearRear_Loop
  $780A,$03 Clear a pixel row, and move down one row.
  $780D,$03 Decrease the row counter by one, and jump back to #R$780A until the
. cell is clear.
  $7810,$01 Restore the rear position from the stack.
  $7811,$03 Call #R$7563.
  $7814,$02 Copy the attribute address to #REGde (using the stack).
  $7816,$05 Set the cell to the road colour, from *#R$65E8.
N $781B Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $781B label=Redraw_ChaseCar_First
  $781B,$07 Load the distance from *#R$6600 into #REGbc.
  $7822,$02 Copy the distance to #REGhl (using the stack).
  $7824,$02 Set a counter to add it another #N$04 times.
@ $7826 label=Redraw_ChaseCar_First_Multiply_Loop
  $7826,$01 Add the distance again.
  $7827,$03 Decrease the counter by one, and jump back to #R$7826 until it's
. been multiplied by five.
  $782A,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $7830,$01 Fetch the direction of the car.
  $7831,$09 Copy both of the positions from the trail to *#R$6613 and *#R$6615.
  $783A,$01 Point #REGhl at the positions in the trail.
  $783B,$03 Call #R$78A8.
  $783E,$01 Return.

c $783F Move Second Chase Car
@ $783F label=Move_ChaseCar_Second
D $783F Moves the second chase car along the player's trail.
N $783F Rub out the front of the car.
  $783F,$02 Set a counter for the #N$08 pixel rows of the cell.
  $7841,$08 Copy the front position from *#R$6617 to #REGhl.
  $7849,$01 Stash the front position on the stack.
@ $784A label=Move_ChaseCar_Second_ClearFront_Loop
  $784A,$03 Clear a pixel row, and move down one row.
  $784D,$03 Decrease the row counter by one, and jump back to #R$784A until the
. cell is clear.
  $7850,$01 Restore the front position from the stack.
  $7851,$03 Call #R$7563.
  $7854,$02 Copy the attribute address to #REGde (using the stack).
  $7856,$05 Set the cell to the road colour, from *#R$65E8.
N $785B Rub out the rear of the car.
  $785B,$02 Set a counter for the #N$08 pixel rows of the cell.
  $785D,$08 Copy the rear position from *#R$6619 to #REGhl.
  $7865,$01 Stash the rear position on the stack.
@ $7866 label=Move_ChaseCar_Second_ClearRear_Loop
  $7866,$03 Clear a pixel row, and move down one row.
  $7869,$03 Decrease the row counter by one, and jump back to #R$7866 until the
. cell is clear.
  $786C,$01 Restore the rear position from the stack.
  $786D,$03 Call #R$7563.
  $7870,$02 Copy the attribute address to #REGde (using the stack).
  $7872,$05 Set the cell to the road colour, from *#R$65E8.
N $7877 Find the place in the trail. Each move takes up five bytes, so multiply
. the distance by five.
@ $7877 label=Redraw_ChaseCar_Second
  $7877,$07 Load the distance from *#R$6601 into #REGbc.
  $787E,$02 Copy the distance to #REGhl (using the stack).
  $7880,$02 Set a counter to add it another #N$04 times.
@ $7882 label=Redraw_ChaseCar_Second_Multiply_Loop
  $7882,$01 Add the distance again.
  $7883,$03 Decrease the counter by one, and jump back to #R$7882 until it's
. been multiplied by five.
  $7886,$06 Point #REGhl at the direction for this move, in the trail at
. #R$665D.
  $788C,$01 Fetch the direction of the car.
  $788D,$09 Copy both of the positions from the trail to *#R$6617 and *#R$6619.
  $7896,$01 Point #REGhl at the positions in the trail.
  $7897,$03 Call #R$78A8.
  $789A,$01 Return.

u $789B
S $789B,$0D

c $78A8 Draw Car
@ $78A8 label=Draw_Car
D $78A8 Draws both halves of a car and colours them in. #R$6DDE changes the end
. of this routine to draw the player without any colour. The colour comes from
. #R$65EA, or from #R$65EB when the caller has changed the two addresses.
R $78A8 A Direction of the car
R $78A8 HL Pointer to the front position and the rear position
  $78A8,$01 Stash the position pointer on the stack.
  $78A9,$04 Jump to #R$78B5 unless the car is facing up.
  $78AD,$04 Stash the address of the rear picture, #R$659E, on the stack.
  $78B1,$04 Stash the address of the front picture, #R$6594, on the stack.
N $78B5 The direction is still in #REGa, so try the next one. Only one of these
. four tests can match.
@ $78B5 label=Draw_Car_TestRight
  $78B5,$04 Jump to #R$78C1 unless the car is facing right.
  $78B9,$04 Stash the address of the rear picture, #R$65B2, on the stack.
  $78BD,$04 Stash the address of the front picture, #R$65A8, on the stack.
N $78C1 See if the car is facing down.
@ $78C1 label=Draw_Car_TestDown
  $78C1,$04 Jump to #R$78CD unless the car is facing down.
  $78C5,$04 Stash the address of the rear picture, #R$65C6, on the stack.
  $78C9,$04 Stash the address of the front picture, #R$65BC, on the stack.
N $78CD Left is the only direction which hasn't been tried.
@ $78CD label=Draw_Car_TestLeft
  $78CD,$04 Jump to #R$78D9 unless the car is facing left.
  $78D1,$04 Stash the address of the rear picture, #R$65DA, on the stack.
  $78D5,$04 Stash the address of the front picture, #R$65D0, on the stack.
N $78D9 Draw the front of the car.
@ $78D9 label=Draw_Car_Front
  $78D9,$03 Load the front position into #REGde.
  $78DC,$01 Restore the address of the front picture from the stack.
  $78DD,$01 Stash the front position on the stack.
  $78DE,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $78E0 label=Draw_Car_Front_Loop
  $78E0,$04 Copy a byte to the screen, and move down one pixel row.
  $78E4,$03 Decrease the row counter by one, and jump back to #R$78E0 until the
. cell is drawn.
N $78E7 Draw the rear of the car.
  $78E7,$03 Restore the front position, the address of the rear picture and the
. position pointer from the stack.
  $78EA,$01 Stash the front position on the stack.
  $78EB,$05 Load the rear position into #REGde.
  $78F0,$01 Stash the rear position on the stack.
  $78F1,$02 Copy the address of the rear picture to #REGhl (using the stack).
  $78F3,$02 Set a counter for the #N$08 pixel rows of the cell.
@ $78F5 label=Draw_Car_Rear_Loop
  $78F5,$04 Copy a byte to the screen, and move down one pixel row.
  $78F9,$03 Decrease the row counter by one, and jump back to #R$78F5 until the
. cell is drawn.
N $78FC Colour both halves of the car.
  $78FC,$01 Restore the rear position from the stack.
@ $78FD label=Draw_Car_Colour
  $78FD,$03 Call #R$755E.
  $7900,$02 Copy the attribute address to #REGde (using the stack).
@ $7902 label=Draw_Car_RearColour
  $7902,$05 Colour the rear of the car, using *#R$65EA.
  $7907,$01 Restore the front position from the stack.
  $7908,$03 Call #R$7563.
  $790B,$02 Copy the attribute address to #REGde (using the stack).
@ $790D label=Draw_Car_FrontColour
  $790D,$05 Colour the front of the car, using *#R$65EA.
  $7912,$01 Return.

u $7913
  $7913,$01

c $7914 Start Game
@ $7914 label=Start_Game
D $7914 The BASIC program calls this to start a new game.
  $7914,$05 Write #N$00 to *#R$65E7.
  $7919,$08 Write #N($0000,$04,$04) to *#R$65ED.
  $7921,$03 Write #N$03 to *#R$65EF.
E $7914 Continue on to #R$7924.

c $7924 Start Next Maze
@ $7924 label=Start_NextMaze
D $7924 Moves on to the next maze. The first maze comes round again after the
. fifth.
  $7924,$0D Clear all #N$1800 bytes of #N$4000 (screen buffer).
  $7931,$04 Increase *#R$65E7 by one.
  $7935,$05 Jump to #R$793C unless this has gone past the last maze.
  $793A,$02 Write #N$01 to *#R$65E7, to go back to the first maze.
N $793C The maze number is now between #N$01 and #N($05), so go and set up the
. right one. The first maze has no test of its own, and is set up below.
@ $793C label=Start_NextMaze_Choose
  $793C,$01 Fetch the maze number.
  $793D,$04 Jump to #R$7966 if this is maze #N$02.
  $7941,$04 Jump to #R$797F if this is maze #N$03.
  $7945,$04 Jump to #R$7998 if this is maze #N$04.
  $7949,$04 Jump to #R$79B1 if this is maze #N$05.
N $794D Set the colours and the speed for Bolton Gas Works. The BASIC program
. changes the delay here, to suit the speed which the player chose.
@ $794D label=Colours_BoltonGasWorks
  $794D,$05 Write #COLOUR$45 to *#R$65E8.
  $7952,$03 Write #COLOUR$56 to *#R$65E9.
  $7955,$03 Write #COLOUR$47 to *#R$65EA.
  $7958,$03 Write #COLOUR$46 to *#R$65EB.
  $795B,$03 Write #N$11 to *#R$65EC.
  $795E,$05 Write #COLOUR$05 to *#SKOOLKID$5C48(BORDCR).
  $7963,$03 Jump to #R$79E0.
N $7966 Set the colours and the speed for Huddersfield Foundry. The BASIC
. program changes the delay here, to suit the speed which the player chose.
@ $7966 label=Colours_HuddersfieldFoundry
  $7966,$05 Write #COLOUR$4D to *#R$65E8.
  $796B,$03 Write #COLOUR$38 to *#R$65E9.
  $796E,$03 Write #COLOUR$4F to *#R$65EA.
  $7971,$03 Write #COLOUR$4E to *#R$65EB.
  $7974,$03 Write #N$0E to *#R$65EC.
  $7977,$05 Write #COLOUR$0D to *#SKOOLKID$5C48(BORDCR).
  $797C,$03 Jump to #R$7A1C.
N $797F Set the colours and the speed for Royal Albert Dock. The BASIC program
. changes the delay here, to suit the speed which the player chose.
@ $797F label=Colours_RoyalAlbertDock
  $797F,$05 Write #COLOUR$45 to *#R$65E8.
  $7984,$03 Write #COLOUR$4D to *#R$65E9.
  $7987,$03 Write #COLOUR$47 to *#R$65EA.
  $798A,$03 Write #COLOUR$46 to *#R$65EB.
  $798D,$03 Write #N$0C to *#R$65EC.
  $7990,$05 Write #COLOUR$05 to *#SKOOLKID$5C48(BORDCR).
  $7995,$03 Jump to #R$7A58.
N $7998 Set the colours and the speed for Grantham Scrap Yard. The BASIC program
. changes the delay here, to suit the speed which the player chose.
@ $7998 label=Colours_GranthamScrapYard
  $7998,$05 Write #COLOUR$4D to *#R$65E8.
  $799D,$03 Write #COLOUR$06 to *#R$65E9.
  $79A0,$03 Write #COLOUR$4F to *#R$65EA.
  $79A3,$03 Write #COLOUR$4E to *#R$65EB.
  $79A6,$03 Write #N$0F to *#R$65EC.
  $79A9,$05 Write #COLOUR$0D to *#SKOOLKID$5C48(BORDCR).
  $79AE,$03 Jump to #R$7A94.
N $79B1 Set the colours and the speed for Oxford Brewery. The BASIC program
. changes the delay here, to suit the speed which the player chose.
@ $79B1 label=Colours_OxfordBrewery
  $79B1,$05 Write #COLOUR$45 to *#R$65E8.
  $79B6,$03 Write #COLOUR$3B to *#R$65E9.
  $79B9,$03 Write #COLOUR$47 to *#R$65EA.
  $79BC,$03 Write #COLOUR$46 to *#R$65EB.
  $79BF,$03 Write #N$10 to *#R$65EC.
  $79C2,$05 Write #COLOUR$05 to *#SKOOLKID$5C48(BORDCR).
  $79C7,$03 Jump to #R$7AD0.

u $79CA
S $79CA,$16

c $79E0 Prepare Bolton Gas Works
@ $79E0 label=Prepare_BoltonGasWorks
D $79E0 Changes the drawing routines so that they draw this maze.
  $79E0,$0A Change the map address at #R$7EF7(#N$7EF8) to #R$7E2C.
  $79EA,$06 Change the wall colour at #R$7EFE(#N$7EFF) to #COLOUR$56.
  $79F0,$06 Change the road colour at #R$7F12(#N$7F13) to #COLOUR$05.
  $79F6,$0A Change the position of the name at #R$7F1F(#N$7F20) to #N$4006
. (screen buffer).
  $7A00,$0A Change the name address at #R$7F22(#N$7F23) to #R$7EC5.
  $7A0A,$06 Change the length of the name at #R$7F1D(#N$7F1E) to #N$10
. characters.
  $7A10,$05 Change the wall tile at #R$6A61(#N$6A62) to the one in #R$6CD4 for
. this maze.
  $7A15,$03 Jump to #R$7EF4.

u $7A18
S $7A18,$04

c $7A1C Prepare Huddersfield Foundry
@ $7A1C label=Prepare_HuddersfieldFoundry
D $7A1C Changes the drawing routines so that they draw this maze.
  $7A1C,$0A Change the map address at #R$7EF7(#N$7EF8) to #R$7D64.
  $7A26,$06 Change the wall colour at #R$7EFE(#N$7EFF) to #COLOUR$38.
  $7A2C,$06 Change the road colour at #R$7F12(#N$7F13) to #COLOUR$0D.
  $7A32,$0A Change the position of the name at #R$7F1F(#N$7F20) to #N$48C3
. (screen buffer).
  $7A3C,$0A Change the name address at #R$7F22(#N$7F23) to #R$7DEB.
  $7A46,$06 Change the length of the name at #R$7F1D(#N$7F1E) to #N$14
. characters.
  $7A4C,$05 Change the wall tile at #R$6A61(#N$6A62) to the one in #R$6CD4 for
. this maze.
  $7A51,$03 Jump to #R$7EF4.

u $7A54
S $7A54,$04

c $7A58 Prepare Royal Albert Dock
@ $7A58 label=Prepare_RoyalAlbertDock
D $7A58 Changes the drawing routines so that they draw this maze.
  $7A58,$0A Change the map address at #R$7EF7(#N$7EF8) to #R$7C9C.
  $7A62,$06 Change the wall colour at #R$7EFE(#N$7EFF) to #COLOUR$4D.
  $7A68,$06 Change the road colour at #R$7F12(#N$7F13) to #COLOUR$05.
  $7A6E,$0A Change the position of the name at #R$7F1F(#N$7F20) to #N$482B
. (screen buffer).
  $7A78,$0A Change the name address at #R$7F22(#N$7F23) to #R$7D27.
  $7A82,$06 Change the length of the name at #R$7F1D(#N$7F1E) to #N$11
. characters.
  $7A88,$05 Change the wall tile at #R$6A61(#N$6A62) to the one in #R$6CD4 for
. this maze.
  $7A8D,$03 Jump to #R$7EF4.

u $7A90
S $7A90,$04

c $7A94 Prepare Grantham Scrap Yard
@ $7A94 label=Prepare_GranthamScrapYard
D $7A94 Changes the drawing routines so that they draw this maze.
  $7A94,$0A Change the map address at #R$7EF7(#N$7EF8) to #R$7BD4.
  $7A9E,$06 Change the wall colour at #R$7EFE(#N$7EFF) to #COLOUR$06.
  $7AA4,$06 Change the road colour at #R$7F12(#N$7F13) to #COLOUR$0D.
  $7AAA,$0A Change the position of the name at #R$7F1F(#N$7F20) to #N$508A
. (screen buffer).
  $7AB4,$0A Change the name address at #R$7F22(#N$7F23) to #R$7C6F.
  $7ABE,$06 Change the length of the name at #R$7F1D(#N$7F1E) to #N$13
. characters.
  $7AC4,$05 Change the wall tile at #R$6A61(#N$6A62) to the one in #R$6CD4 for
. this maze.
  $7AC9,$03 Jump to #R$7EF4.

u $7ACC
S $7ACC,$04

c $7AD0 Prepare Oxford Brewery
@ $7AD0 label=Prepare_OxfordBrewery
D $7AD0 Changes the drawing routines so that they draw this maze.
  $7AD0,$0A Change the map address at #R$7EF7(#N$7EF8) to #R$7B0C.
  $7ADA,$06 Change the wall colour at #R$7EFE(#N$7EFF) to #COLOUR$3B.
  $7AE0,$06 Change the road colour at #R$7F12(#N$7F13) to #COLOUR$05.
  $7AE6,$0A Change the position of the name at #R$7F1F(#N$7F20) to #N$4063
. (screen buffer).
  $7AF0,$0A Change the name address at #R$7F22(#N$7F23) to #R$7BA5.
  $7AFA,$06 Change the length of the name at #R$7F1D(#N$7F1E) to #N$0E
. characters.
  $7B00,$05 Change the wall tile at #R$6A61(#N$6A62) to the one in #R$6CD4 for
. this maze.
  $7B05,$03 Jump to #R$7EF4.

u $7B08
S $7B08,$04

b $7B0C Maze: Oxford Brewery
@ $7B0C label=Maze_OxfordBrewery
D $7B0C The layout of Oxford Brewery. It's a list of cell counts, which go
. across the screen from the top left. The first count is a run of wall, the
. second is a run of road, and so on until all #N$16 rows are filled.
N $7B0C #UDGTABLE { #MAZE$04(oxford-brewery) } UDGTABLE#
  $7B0C,$99,$02

b $7BA5 Maze Name: Oxford Brewery
@ $7BA5 label=MazeName_OxfordBrewery
D $7BA5 The name which is shown on the walls of Oxford Brewery. Each character
. is the address of its picture in the #SKOOLKID$3D00(character set), with the
. high byte first.
  $7BA5,$02 "#CHR((#PEEK(#PC)*$0100+#PEEK(#PC+$01)-$3C00)/$08)"
L $7BA5,$02,$0E

u $7BC1
S $7BC1,$13

b $7BD4 Maze: Grantham Scrap Yard
@ $7BD4 label=Maze_GranthamScrapYard
D $7BD4 The layout of Grantham Scrap Yard. It's a list of cell counts, which go
. across the screen from the top left. The first count is a run of wall, the
. second is a run of road, and so on until all #N$16 rows are filled.
N $7BD4 #UDGTABLE { #MAZE$03(grantham-scrap-yard) } UDGTABLE#
  $7BD4,$9B,$02

b $7C6F Maze Name: Grantham Scrap Yard
@ $7C6F label=MazeName_GranthamScrapYard
D $7C6F The name which is shown on the walls of Grantham Scrap Yard. Each
. character is the address of its picture in the #SKOOLKID$3D00(character set),
. with the high byte first.
  $7C6F,$02 "#CHR((#PEEK(#PC)*$0100+#PEEK(#PC+$01)-$3C00)/$08)"
L $7C6F,$02,$13

u $7C95
S $7C95,$07

b $7C9C Maze: Royal Albert Dock
@ $7C9C label=Maze_RoyalAlbertDock
D $7C9C The layout of Royal Albert Dock. It's a list of cell counts, which go
. across the screen from the top left. The first count is a run of wall, the
. second is a run of road, and so on until all #N$16 rows are filled.
N $7C9C #UDGTABLE { #MAZE$02(royal-albert-dock) } UDGTABLE#
  $7C9C,$8B,$02

b $7D27 Maze Name: Royal Albert Dock
@ $7D27 label=MazeName_RoyalAlbertDock
D $7D27 The name which is shown on the walls of Royal Albert Dock. Each
. character is the address of its picture in the #SKOOLKID$3D00(character set),
. with the high byte first.
  $7D27,$02 "#CHR((#PEEK(#PC)*$0100+#PEEK(#PC+$01)-$3C00)/$08)"
L $7D27,$02,$11

u $7D49
S $7D49,$1B

b $7D64 Maze: Huddersfield Foundry
@ $7D64 label=Maze_HuddersfieldFoundry
D $7D64 The layout of Huddersfield Foundry. It's a list of cell counts, which go
. across the screen from the top left. The first count is a run of wall, the
. second is a run of road, and so on until all #N$16 rows are filled.
N $7D64 #UDGTABLE { #MAZE$01(huddersfield-foundry) } UDGTABLE#
  $7D64,$87,$02

b $7DEB Maze Name: Huddersfield Foundry
@ $7DEB label=MazeName_HuddersfieldFoundry
D $7DEB The name which is shown on the walls of Huddersfield Foundry. Each
. character is the address of its picture in the #SKOOLKID$3D00(character set),
. with the high byte first.
  $7DEB,$02 "#CHR((#PEEK(#PC)*$0100+#PEEK(#PC+$01)-$3C00)/$08)"
L $7DEB,$02,$14

u $7E13
S $7E13,$19

b $7E2C Maze: Bolton Gas Works
@ $7E2C label=Maze_BoltonGasWorks
D $7E2C The layout of Bolton Gas Works. It's a list of cell counts, which go
. across the screen from the top left. The first count is a run of wall, the
. second is a run of road, and so on until all #N$16 rows are filled.
N $7E2C #UDGTABLE { #MAZE$00(bolton-gas-works) } UDGTABLE#
  $7E2C,$99,$02

b $7EC5 Maze Name: Bolton Gas Works
@ $7EC5 label=MazeName_BoltonGasWorks
D $7EC5 The name which is shown on the walls of Bolton Gas Works. Each character
. is the address of its picture in the #SKOOLKID$3D00(character set), with the
. high byte first.
  $7EC5,$02 "#CHR((#PEEK(#PC)*$0100+#PEEK(#PC+$01)-$3C00)/$08)"
L $7EC5,$02,$10

u $7EE5
S $7EE5,$05

c $7EEA Finish Maze Colours
@ $7EEA label=Finish_MazeColours
D $7EEA The maze colours are complete, so carry on with the walls.
  $7EEA,$03 Jump to #R$6A41.

u $7EED
S $7EED,$07

c $7EF4 Draw Maze Colours
@ $7EF4 label=Draw_MazeColours
D $7EF4 Reads the layout of a maze, and sets the colour of every cell in the top
. #N$16 rows. The map address and both of the colours are changed for each maze.
  $7EF4,$03 Point #REGbc at #N$5800 (attribute buffer).
@ $7EF7 label=Draw_MazeColours_MapAddress
  $7EF7,$03 Point #REGhl at the layout of the maze.
N $7EFA Every pass of this loop draws a run of wall and then a run of road.
@ $7EFA label=Draw_MazeColours_Loop
  $7EFA,$01 Fetch the number of cells in this run of wall.
  $7EFB,$01 Stash the map pointer on the stack.
@ $7EFC label=Draw_MazeColours_Wall_Loop
  $7EFC,$02 Copy the attribute address to #REGhl (using the stack).
@ $7EFE label=Draw_MazeColours_WallColour
  $7EFE,$03 Write the wall colour to the cell.
  $7F01,$01 Move on to the next cell.
N $7F02 Every maze ends with a run of wall, so this is the only place that looks
. for the end. The map pointer is still on the stack here.
  $7F02,$07 Jump to #R$7EEA if this is the end of the maze.
  $7F09,$03 Decrease the cell counter by one, and jump back to #R$7EFC until
. this run is finished.
  $7F0C,$02 Restore the map pointer from the stack, and move on to the next
. count.
N $7F0E The next count is for the road which comes after this wall.
  $7F0E,$01 Fetch the number of cells in this run of road.
  $7F0F,$01 Stash the map pointer on the stack.
@ $7F10 label=Draw_MazeColours_Road_Loop
  $7F10,$02 Copy the attribute address to #REGhl (using the stack).
@ $7F12 label=Draw_MazeColours_RoadColour
  $7F12,$03 Write the road colour to the cell.
  $7F15,$01 Move on to the next cell.
  $7F16,$03 Decrease the cell counter by one, and jump back to #R$7F10 until
. this run is finished.
  $7F19,$02 Restore the map pointer from the stack, and move on to the next
. count.
  $7F1B,$02 Jump to #R$7EFA.

c $7F1D Print Maze Name
@ $7F1D label=Print_MazeName
D $7F1D Prints the name of the maze on one of its walls. The length, the
. position and the address of the name are changed for each maze.
  $7F1D,$02 Set a counter for the number of characters.
@ $7F1F label=Print_MazeName_Position
  $7F1F,$03 Point #REGde at the position of the name on the screen.
@ $7F22 label=Print_MazeName_Address
  $7F22,$03 Point #REGhl at the name of the maze.
@ $7F25 label=Print_MazeName_Loop
  $7F25,$01 Stash the screen address on the stack.
N $7F26 The high byte of the character address comes first.
  $7F26,$01 Load the high byte of the character address into #REGb.
  $7F27,$02 Move on to the low byte, and stash the name pointer on the stack.
  $7F29,$03 Load the low byte into #REGc, and copy the address to #REGhl (using
. the stack).
N $7F2C Both addresses are ready, so draw the character. Its rows are copied one
. at a time, without a loop.
  $7F2C,$10 Copy the top four pixel rows to the screen.
  $7F3C,$0E Copy the bottom four pixel rows to the screen.
  $7F4A,$02 Restore the name pointer from the stack, and move on to the next
. character.
  $7F4C,$02 Restore the screen address from the stack, and move right by one
. cell.
  $7F4E,$03 Decrease the character counter by one, and jump back to #R$7F25
. until the name is finished.
N $7F51 #R$7EF4 left the map pointer on the stack.
  $7F51,$01 Discard the map pointer from the stack.
  $7F52,$03 Jump to #R$6AA5.

u $7F55
  $7F55,$04

g $7F59 Driver One Scores
@ $7F59 label=DriverOne_Scores
D $7F59 The latest scores for the first driver, with the newest first. Only the
. BASIC program uses these. It shows eight of them, and the ninth is left over
. from moving the others down.
W $7F59,$12,$02

u $7F6B
S $7F6B,$02

g $7F6D Driver Two Scores
@ $7F6D label=DriverTwo_Scores
D $7F6D The latest scores for the second driver, in the same format as
. #R$7F59.
W $7F6D,$12,$02

u $7F7F
S $7F7F,$7F99
  $FF18,$E8,$08
