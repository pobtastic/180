; Copyright Mastertronic 1986, 2026 ArcadeGeek LTD.
; NOTE: Disassembly is Work-In-Progress.
; Label naming is loosely based on Action_ActionName_SubAction
; e.g. Print_HighScore_Loop.

> $4000 @start
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#ANIMATE(delay,count=$50)(name=$a)#FRAMES#(($name-1,$delay;#FOR$02,$count||x|$name-x|;||))($name-animation))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#MUSIC(tune,frames)(name) #PUSHS #BANK0 #POKES$D420,$21;$D423,$E5;$D424,$CD;$D425,$F7;$D426,$CB;$D427,$E1;$D428,$01;$D429,$14;$D42A,$00;$D42B,$10;$D42C,$FE;$D42D,$0D;$D42E,$20;$D42F,$FB;$D430,$2B;$D431,$7C;$D432,$B5;$D433,$20;$D434,$EE#POKES($D421,$frames&$FF)#POKES($D422,$frames>>$08)#SIM(start=$CB1E,stop=$CB6A,a=$tune)#AUDIO(1,$D420,$D435,ay=1,ayres=7000)($name.wav)#POPS)
> $4000 @expand=#DEF(#PATTERN(addr,frames)(name) #PUSHS #POKES($D406,$addr&$FF)#POKES($D407,$addr>>$08)#POKES$CC21,$06;$D00A,$06;$D00B,$D4;$D00C,$0A;$D00D,$D4;$D00E,$0A;$D00F,$D4;$D40A,$0E;$D40B,$D4;$D40E,$FF;$D40F,$80;$D410,$87#MUSIC($00,$frames)($name)#POPS)
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK: #MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER: #MAP({paper})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,0:BLACK,1:BLUE,2:RED,3:MAGENTA,4:GREEN,5:CYAN,6:YELLOW,7:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#IMG()(path,alt) #HTML(<img alt="$alt" src="../#IF({vars[pub]}>2)(../)images/$path.png"/>))
> $4000 @set-handle-unsupported-macros=1

b $4000 Loading Screen
@ $4000 org=$4000
@ $4000 label=Loading
N $4000 #UDGTABLE { =h 180 Loading Screen } { #SCR$02(loading) } UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00

b $6000 Graphics: Dart Board
@ $6000 org=$6000
@ $6000 label=Graphics_DartBoard
D $6000 A copy of the dart board and scoreboard, without the hand. Anything
. which moves in front of the board is drawn over a copy of this, and then taken
. off again by copying it back. The darts which have landed are added here too.
N $6000 #PUSHS #UDGTABLE
. { =h Play Area }
. { #SIM(start=$A7A5,stop=$A7D0)#SCR$02(dart-board) }
. UDGTABLE# #POPS
. #PUSHS #SIM(start=$9195,stop=$919E)
  $6000,$1800,$20 Pixels.

g $7800 Buffer: Background
@ $7800 label=Buffer_Background
D $7800 The part of the dart board behind the hand or the dart. The graphic is
. added here, and then the finished result is copied to the screen.
  $7800,$40,$08
@ $7840 label=Buffer_BackgroundSecondRow
  $7840,$0240,$08

u $7A80
  $7A80,$80

g $7B00 Buffer: Moving Graphic
@ $7B00 label=Buffer_MovingGraphic
D $7B00 A copy of the hand or the dart (or its mask), while it's being moved
. into the right position.
  $7B00,$0187,$07
@ $7C87 label=Buffer_MovingGraphic_LastHandByte
  $7C87,$01
  $7C88,$38,$07

u $7CC0
  $7CC0,$40

b $7D00 Graphics: Hand
@ $7D00 label=Graphics_Hand
D $7D00 The hand which the player moves around the dart board, while it's
. holding a dart.
N $7D00 Frame one.
  $7D00,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($7D00-$7E56-$01-$38)(hand-1) }
. UDGTABLE#
N $7E88 Frame two.
@ $7E88 label=Graphics_Hand_FrameTwo
  $7E88,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($7E88-$7FDE-$01-$38)(hand-2) }
. UDGTABLE#
N $8010 Frame three.
@ $8010 label=Graphics_Hand_FrameThree
  $8010,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($8010-$8166-$01-$38)(hand-3) }
. UDGTABLE#
N $8198 Frame four.
@ $8198 label=Graphics_Hand_FrameFour
  $8198,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($8198-$82EE-$01-$38)(hand-4) }
. UDGTABLE#

b $8320 Graphics: Hand Mask
@ $8320 label=Graphics_HandMask
D $8320 The mask for each frame of #R$7D00.
N $8320 Mask one.
  $8320,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($8320-$8476-$01-$38)(hand-mask-1) }
. UDGTABLE#
N $84A8 Mask two.
@ $84A8 label=Graphics_HandMask_FrameTwo
  $84A8,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($84A8-$85FE-$01-$38)(hand-mask-2) }
. UDGTABLE#
N $8630 Mask three.
@ $8630 label=Graphics_HandMask_FrameThree
  $8630,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($8630-$8786-$01-$38)(hand-mask-3) }
. UDGTABLE#
N $87B8 Mask four.
@ $87B8 label=Graphics_HandMask_FrameFour
  $87B8,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($87B8-$890E-$01-$38)(hand-mask-4) }
. UDGTABLE#

b $8940 Graphics: Hand (No Dart)
@ $8940 label=Graphics_HandNoDart
D $8940 The hand after it has let go of the dart, and its mask.
N $8940 The hand.
  $8940,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($8940-$8A96-$01-$38)(hand-no-dart) }
. UDGTABLE#
N $8AC8 The mask.
@ $8AC8 label=Graphics_HandNoDart_Mask
  $8AC8,$188,$07 #UDGTABLE(default,centre)
. { #UDGARRAY$07,$70,$04,$07($8AC8-$8C1E-$01-$38)(hand-mask-no-dart) }
. UDGTABLE#

b $8C50 Graphics: Thrown Dart
@ $8C50 label=Graphics_ThrownDart
D $8C50 The dart as it flies towards the board, and its mask. There are three
. frames of each.
  $8C50,$30,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$70,$04,$03($8C50-$8C6A-$01-$18)(thrown-dart-1) }
. UDGTABLE#
  $8C80,$30,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$70,$04,$03($8C80-$8C9A-$01-$18)(thrown-dart-2) }
. UDGTABLE#
  $8CB0,$30,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$70,$04,$03($8CB0-$8CCA-$01-$18)(thrown-dart-3) }
. UDGTABLE#
N $8CE0 The masks.
@ $8CE0 label=Graphics_ThrownDart_Mask
  $8CE0,$30,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$70,$04,$03($8CE0-$8CFA-$01-$18)(mask-thrown-dart-1) }
. UDGTABLE#
  $8D10,$30,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$70,$04,$03($8D10-$8D2A-$01-$18)(mask-thrown-dart-2) }
. UDGTABLE#
  $8D40,$30,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$70,$04,$03($8D40-$8D5A-$01-$18)(mask-thrown-dart-3) }
. UDGTABLE#

u $8D70
B $8D70,$02

c $8D72 Game Entry Point Alias
@ $8D72 label=GameEntryPointAlias
  $8D72,$03 Jump to #R$9183.

b $8D75 Font
@ $8D75 label=Font
D $8D75 The first sixteen characters aren't used, and are all blank.
S $8D75,$80
  $8DF5,$08 #N((#PC-$8D75)/$08+$20): #UDG(#PC,attr=$47)
L $8DF5,$08,$2C

b $8F55 Graphics: Chalk Dot
@ $8F55 label=Graphics_ChalkDot
D $8F55 The dot which the digits on the scoreboard are drawn with. It's two
. bytes wide, to leave room for moving it right.
  $8F55,$08,$02 #UDGTABLE(default,centre)
. { #UDGARRAY$02,$47,$04,$02($8F55-$8F56-$01-$10){$00,$00,$40,$10}(dot) }
. UDGTABLE#
N $8F5D A copy of the dot, which has been moved into position.
@ $8F5D label=ChalkDot_Moved
  $8F5D,$08,$02

b $8F65 Chalk Strokes
@ $8F65 label=ChalkStrokes_Zero
D $8F65 How to write each digit on the scoreboard. The first byte is the number
. of dots, and it's followed by the X and Y position of each one.
  $8F65,$01 The number of dots in a "0".
  $8F66,$40,$10
@ $8FA6 label=ChalkStrokes_One
  $8FA6,$01 The number of dots in a "1".
  $8FA7,$1E,$10
@ $8FC5 label=ChalkStrokes_Two
  $8FC5,$01 The number of dots in a "2".
  $8FC6,$3A,$10
@ $9000 label=ChalkStrokes_Three
  $9000,$01 The number of dots in a "3".
  $9001,$3A,$10
@ $903B label=ChalkStrokes_Four
  $903B,$01 The number of dots in a "4".
  $903C,$2E,$10
@ $906A label=ChalkStrokes_Five
  $906A,$01 The number of dots in a "5".
  $906B,$3C,$10
@ $90A7 label=ChalkStrokes_Six
  $90A7,$01 The number of dots in a "6".
  $90A8,$30,$10
@ $90D8 label=ChalkStrokes_Seven
  $90D8,$01 The number of dots in a "7".
  $90D9,$28,$10
@ $9101 label=ChalkStrokes_Eight
  $9101,$01 The number of dots in a "8".
  $9102,$48,$10
@ $914A label=ChalkStrokes_Nine
  $914A,$01 The number of dots in a "9".
  $914B,$38,$10

c $9183 Game Entry Point
@ $9183 label=GameEntryPoint
  $9183,$07 Write #N$00 to; #LIST
. { *#R$99F5 }
. { *#R$99F6 }
. LIST#
  $918A,$01 Disable interrupts.
  $918B,$01 Switch to the shadow registers.
  $918C,$01 Stash #REGhl on the stack.
  $918D,$01 Switch back to the normal registers.
  $918E,$04 Write #REGsp to *#R$F827.
  $9192,$03 Call #R$95A9.
N $9195 Clear the screen buffer.
  $9195,$03 Call #R$964C.
B $9198,$01 #R$98CC.
B $9199,$01 #R$97D5(CLEAR SCREEN).
B $919A,$01
W $919B,$02
M $919A,$03 #R$98A8.
B $919D,$01 Terminator.
  $919E,$03 Jump to #R$933F.

c $91A1 Print Score
@ $91A1 label=Print_Score
  $91A1,$03 Call #R$964C.
B $91A4,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $91A7,$02 INK: #INK(#PEEK(#PC+$01)).
B $91A9,$02 PAPER: #INK(#PEEK(#PC+$01)).
@ $91AB label=Messaging_Score
T $91AB,$09 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$09)))(score)
B $91B4,$01 Terminator.
  $91B5,$01 Return.

c $91B6 Set Attribute Buffer INK: WHITE
@ $91B6 label=SetAttributeBuffer_WhiteInk
N $91B6 For administration pages.
  $91B6,$03 Point #REGhl at #N$5800 (attribute buffer).
  $91B9,$03 Point #REGde at #N$5801 (attribute buffer).
  $91BC,$03 Set the number of bytes left to colour in #REGbc.
  $91BF,$02 Write #COLOUR$47 to *#REGhl.
  $91C1,$01 Halt operation (suspend CPU until the next interrupt).
  $91C2,$02 Copy #COLOUR$47 to the rest of the attribute buffer.
  $91C4,$01 Return.

c $91C5 Print Key
@ $91C5 label=Print_Key
E $91C5 Continue on to #R$91DD.
  $91C5,$01 Stash #REGaf on the stack.
N $91C6 #HTML(#AUDIO0(tick.wav)(#INCLUDE(Tick)))
  $91C6,$03 Call #R$964C.
B $91C9,$01 #R$992A(TICK).
B $91CA,$01 Terminator.
  $91CB,$01 Restore #REGaf from the stack.
  $91CC,$04 Jump to #R$91F3 if #REGa is equal to #N$0D.
  $91D0,$04 Jump to #R$91FE if #REGa is equal to #N$20.
  $91D4,$05 Jump to #R$9209 if #REGa is #N$04 or higher.
  $91D9,$04 Jump to #R$91E9 if #REGa is equal to #N$01.

c $91DD Print "Symbol Shift"
@ $91DD label=Print_SymbolShift
  $91DD,$03 Call #R$964C.
T $91E0,$07 #FONT#($8D75,attr=$47,chars=0(#STR#(#PC),$0B($b==$FF)))(symbol)
B $91E7,$01 Terminator.
  $91E8,$01 Return.

c $91E9 Print "Caps Lock"
@ $91E9 label=Print_CapsLock
  $91E9,$03 Call #R$964C.
T $91EC,$05 #FONT#($8D75,attr=$47,chars=0(#STR#(#PC),$0B($b==$FF)))(caps-lock)
B $91F1,$01 Terminator.
  $91F2,$01 Return.

c $91F3 Print "Enter"
@ $91F3 label=Print_Enter
  $91F3,$03 Call #R$964C.
T $91F6,$06 #FONT#($8D75,attr=$47,chars=0(#STR#(#PC),$0B($b==$FF)))(enter)
B $91FC,$01 Terminator.
  $91FD,$01 Return.

c $91FE Print "Space"
@ $91FE label=Print_Space
  $91FE,$03 Call #R$964C.
T $9201,$06 #FONT#($8D75,attr=$47,chars=0(#STR#(#PC),$0B($b==$FF)))(space)
B $9207,$01 Terminator.
  $9208,$01 Return.

c $9209 Print " " (Space)
@ $9209 label=Print_ASCII_Space
  $9209,$03 Call #R$9736.
  $920C,$02 Load ASCII space character (#N$20).
  $920E,$03 Jump to #R$9736.

c $9211 Wait For Keypress
@ $9211 label=WaitForKeypress
D $9211 Holds everything up until the player presses a key. Nothing in the game
. calls this routine.
R $9211 O:A ASCII code of the key which was pressed
  $9211,$03 Call #R$965F.
  $9214,$03 Jump back to #R$9211 until a key is pressed.
  $9217,$01 Return.

c $9218 Messaging: Header/ Footer
@ $9218 label=Messaging_HeaderFooter
N $9218 #PUSHS #SIM(start=$9218,stop=$9252)
. #UDGTABLE(default)
.   { #SCR$01(header-footer) }
. UDGTABLE# #POPS
  $9218,$03 Call #R$964C.
B $921B,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $921E,$16 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$16)))(header-title)
B $9234,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9237,$01 #FONT#($8D75,attr=$47,chars=0(#STR#(#PC,$02,$01)))(copyright)
B $9238,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $923B,$16 #FONT#($8D75,attr=$47,chars=0(#STR#(#PC),$0B($b==$FF)))(publisher)
B $9251,$01 Terminator.
  $9252,$01 Return.

c $9253 Reveal Dartboard
@ $9253 label=RevealDartboard
R $9253 DE Dart pointer co-ordinates
N $9253 Creates a "zipper" transition effect that reveals the dartboard from
. the selected menu item expanding both upwards and downwards simultaneously.
N $9253 The zipper trails behind the dartboard pointer.
  $9253,$01 Move one position left to start the reveal.
  $9254,$04 Store this position to *#R$9AB9.
  $9258,$01 Move one position down.
  $9259,$04 Store this position to *#R$9ABB.
N $925D Process the upper half of the reveal.
@ $925D label=RevealDartboard_Loop
  $925D,$04 Fetch the upper position from *#R$9AB9.
  $9261,$05 Jump to #R$92A6 if #REGe becomes negative (if it's gone past the
. left edge).
  $9266,$01 Stash the upper position on the stack.
  $9267,$05 Jump to #R$927C if #REGd becomes negative (if it's gone past the
. top of the screen).
N $926C Set up the right-shifting mask for the upper reveal.
N $926C Self-modifying code.
@ $926C label=RevealDartboard_ModifyMaskForUpper
  $926C,$05 Set the mask value to #N$FF at *#R$92C6(#N$92C7).
@ $9271 label=RevealDartboard_ModifyToShiftRight
  $9271,$08 #HTML(Write <code>SRL #REGc</code> (#N$CB+#N$39) to *#R$92CD.)
  $9279,$03 Call #R$92A7.
@ $927C label=UpperReveal_Done
  $927C,$01 Restore the original upper position from the stack.
  $927D,$02 Move up one line and left one column for the next upper reveal
. position.
  $927F,$04 Store the updated upper position at *#R$9AB9.
N $9283 Process the lower half of the reveal.
  $9283,$04 Fetch the lower position from *#R$9ABB.
  $9287,$05 Jump to #R$92A6 if #REGd is greater than or equal to #N$18 (if it's
. gone past the bottom of the screen).
N $928C Set up the left-shifting mask for the lower reveal.
  $928C,$01 Stash the lower position on the stack.
N $928D Self-modifying code.
@ $928D label=RevealDartboard_ModifyMaskForLower
  $928D,$05 Set the mask value to #N$01 at *#R$92C6(#N$92C7).
@ $9292 label=RevealDartboard_ModifyToShiftLeft
  $9292,$08 #HTML(Write <code>SLL #REGc</code> (#N$CB+#N$31) to *#R$92CD.)
  $929A,$03 Call #R$92A7.
  $929D,$01 Restore the original lower position from the stack.
  $929E,$02 Move down one line and left one column for the next lower reveal
. position.
  $92A0,$04 Store the updated lower position at *#R$9ABB.
  $92A4,$02 Jump to #R$925D.
N $92A6 All finished for this frame, so return.
@ $92A6 label=RevealDartboard_Done
  $92A6,$01 Return.

c $92A7 Process Single Line Zipper Reveal
@ $92A7 label=ProcessRevealLine
R $92A7 DE Current reveal co-ordinates
N $92A7 Handles the pixel manipulation for one line of the reveal effect,
. including both straight copying of already-revealed areas and masked reveal
. of transition areas.
  $92A7,$01 Stash the reveal co-ordinate on the stack.
N $92A8 First handle the already-revealed portion.
  $92A8,$01 Move left one column for the check below.
N $92A9 Is the X coordinate within the screen boundaries?
  $92A9,$09 Jump to #R$92B5 if (#N$00 <= #REGe < #N$20).
  $92B2,$03 Call #R$92E2.
@ $92B5 label=ProcessRevealLine_Skip
  $92B5,$01 Restore the reveal co-ordinate from the stack.
  $92B6,$04 Return if X is past the right-hand edge of the screen.
  $92BA,$01 Stash the reveal co-ordinate on the stack.
N $92BB On return from #R$A8BD #REGhl will contain the dart board graphic
. destination (i.e. #R$6000 onwards).
  $92BB,$03 Call #R$A8BD.
N $92BE Set up the source and destination addresses.
  $92BE,$02 Copy the dart board graphic location from #REGhl into #REGde.
  $92C0,$04 Move the pointer from the copy of the dart board to the screen
. buffer.
N $92C4 Process #N$08 pixel rows with the reveal mask.
  $92C4,$02 Set a counter in #REGb for the number of pixels rows to process.
N $92C6 Mask value; altered to either- #N$01 at #R$928D, or #N$FF at #R$926C.
@ $92C6 label=Reveal_MaskValue
  $92C6,$02 Set the initial mask value.
@ $92C8 label=RevealDartboard_MaskLoop
  $92C8,$01 Get the dartboard graphic byte.
  $92C9,$01 Apply the reveal mask.
  $92CA,$01 Write the result to the screen.
  $92CB,$01 Move to the next screen line.
  $92CC,$01 Move to the next dartboard graphic line.
N $92CD Shift command. Altered to either of these.
N $92CD #HTML(<code>SLL C</code> at #R$9292.)
N $92CD #HTML(<code>SRL C</code> at #R$9271.)
@ $92CD label=Reveal_ShiftCommand
  $92CD,$02 Shift the mask value.
  $92CF,$02 Decrease the pixel row counter by one and loop back to #R$92C8
. until all #N$08 lines have been processed.
N $92D1 Work out which attribute byte to apply.
  $92D1,$01 Restore the original reveal co-ordinate from the stack.
  $92D2,$03 Is the co-ordinate in the menu or dartboard area?
N $92D5 Default with the dartboard attribute value.
  $92D5,$02 Set the attribute in #REGa to #COLOUR$70.
  $92D7,$02 Jump to #R$92DB if the X co-ordinate is greater than or equal to
. #N$08.
N $92D9 The X co-ordinate was less than #N$08 so use the menu attribute value.
  $92D9,$02 Set the attribute in #REGa to #COLOUR$00.
N $92DB Stash the attribute byte temporarily as #R$A862 needs the #REGa
. register.
@ $92DB label=RevealDartboard_SetAttribute
  $92DB,$01 Temporarily switch the attribute byte with the shadow #REGaf
. register.
N $92DC #R$A862 converts given co-ordinates into an attribute buffer location
. (into #REGhl).
  $92DC,$03 Call #R$A862.
  $92DF,$01 Restore the attribute byte back from the shadow #REGaf register.
  $92E0,$01 Write the colour attribute byte to the attribute buffer.
  $92E1,$01 Return.

c $92E2 Copy Reveal Line
@ $92E2 label=CopyRevealLine
R $92E2 DE Screen position
  $92E2,$01 Stash the screen position on the stack.
N $92E3 On return from #R$A8BD #REGhl will contain the dart board graphic
. destination (i.e. #R$6000 onwards).
  $92E3,$03 Call #R$A8BD.
N $92E6 Set up the source and destination addresses.
  $92E6,$02 Copy the dart board graphic location from #REGhl into #REGde.
  $92E8,$04 Move the pointer from the copy of the dart board to the screen
. buffer.
N $92EC Copy #N$08 pixel rows that make up one character cell of the dartboard.
  $92EC,$02 Set a counter in #REGb for the number of pixels rows to process.
@ $92EE label=CopyRevealLine_Loop
  $92EE,$02 Copy a byte of the dartboard graphic to the screen buffer.
  $92F0,$01 Move to the next screen line.
  $92F1,$01 Move to the next dartboard graphic line.
  $92F2,$02 Decrease counter by one and loop back to #R$92EE until counter is
. zero.
N $92F4 Work out which attribute byte to apply.
  $92F4,$01 Restore the screen position from the stack.
  $92F5,$03 Is the co-ordinate in the menu or dartboard area?
N $92F8 Default with the dartboard attribute value.
  $92F8,$02 Set the attribute in #REGa to #COLOUR$70.
  $92FA,$02 Jump to #R$92FE if the X co-ordinate is greater than or equal to
. #N$08.
N $92FC The X co-ordinate was less than #N$08 so use the menu attribute value.
  $92FC,$02 Set the attribute in #REGa to #COLOUR$47.
@ $92FE label=RevealLine_SetAttribute
  $92FE,$01 Temporarily switch the #REGaf register with the shadow #REGaf
. register.
N $92FF On return from #R$A862 #REGhl will contain the attribute buffer
. location.
  $92FF,$03 Call #R$A862.
  $9302,$01 Restore the #REGaf register from the shadow #REGaf register.
  $9303,$01 Write the colour attribute byte to *#REGhl.
  $9304,$01 Return.

c $9305 Main Menu: Print Dart Pointer
@ $9305 label=MainMenu_PrintDartPointer
D $9305 Draws the menu's dart pointer. When it's close to the right-hand edge of
. the screen only the part which still fits is drawn.
R $9305 DE The co-ordinates of the dart
  $9305,$04 Return if the dart is already off the right-hand edge of the screen.
  $9309,$01 Stash the dart co-ordinates on the stack.
N $930A On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $930A,$03 Call #R$A8AE.
  $930D,$01 Restore the dart co-ordinates from the stack.
N $930E Work out how many columns are left between the dart and the edge of the
. screen.
  $930E,$03 Subtract the dart column from the #N$20 columns in a row.
  $9311,$04 Jump to #R$9317 if there's room for the whole dart.
  $9315,$02 Jump to #R$9319 to draw only the columns which fit.
N $9317 The whole dart fits, so use its full width.
@ $9317 label=PrintDartPointer_FullWidth
  $9317,$02 Set the number of columns to draw to #N$06.
N $9319 The number of columns to draw is held in #REGa from here on.
@ $9319 label=PrintDartPointer_Draw
  $9319,$03 Point #REGde at #R$AF73.
  $931C,$02 Set a counter in #REGb for the #N$0B pixel lines of the dart.
@ $931E label=PrintDartPointer_LineLoop
  $931E,$02 Stash the line counter and the screen buffer pointer on the stack.
  $9320,$01 Swap the graphic and screen pointers, ready for the copy.
  $9321,$05 Copy the visible columns of this line to the screen buffer.
  $9326,$04 Jump to #R$9334 if the whole width was drawn.
N $932A Part of the line was cut off, so step over the graphic bytes which
. weren't drawn.
  $932A,$01 Stash the number of columns to draw on the stack.
  $932B,$07 Calculate how many bytes were skipped.
  $9332,$01 Restore the number of columns to draw from the stack.
  $9333,$01 Move the graphic pointer on to the start of the next line.
@ $9334 label=PrintDartPointer_NextLine
  $9334,$01 Swap the graphic and screen pointers back again.
  $9335,$01 Restore the screen buffer pointer from the stack.
  $9336,$01 Keep the number of columns to draw safe in the shadow #REGaf
. register.
  $9337,$03 Call #R$A8CC.
  $933A,$01 Get the number of columns to draw back again.
  $933B,$01 Restore the line counter from the stack.
  $933C,$02 Decrease the line counter by one and loop back to #R$931E until the
. whole dart has been drawn.
  $933E,$01 Return.

c $933F Main Menu
@ $933F label=MainMenu
N $933F #PUSHS #POKES$91C1,$00#SIM(start=$933F,stop=$93F4)
. #UDGTABLE(default)
.   { #SCR$02(main-menu) }
. UDGTABLE# #POPS
  $933F,$07 Write #N$00 to; #LIST
. { *#R$9B2B }
. { *#R$9AB7 }
. LIST#
N $9346 Play the main tune. This needs the AY sound chip from the 128K Spectrum,
. so nothing is heard on a 48K Spectrum.
N $9346 #HTML(#MUSIC($00,$0900)(main-tune))
  $9346,$03 Call #R$CB1E.
N $9349 Zero the displayed score.
  $9349,$03 Point #REGhl at #R$91AB(#N$91AE).
  $934C,$03 Point #REGde at #R$91AB(#N$91AF).
  $934F,$03 Set #REGbc to #N($0005,$04,$04).
  $9352,$02 Write "#CHR$30" to the first digit in #R$91AB.
  $9354,$02 Copy the zero to the next five digits.
N $9356 Print the menu options.
N $9356 #PUSHS #POKES$91C1,$00#SIM(start=$9356,stop=$93CB)
. #UDGTABLE(default)
.   { #SCR$02(main-menu-1) }
. UDGTABLE# #POPS
. Note; the bright white doesn't happen until later.
  $9356,$03 Call #R$964C.
B $9359,$01 #R$97D5(CLEAR SCREEN).
B $935A,$02 INK: #INK(#PEEK(#PC+$01)).
B $935C,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $935E,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9361,$0A #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0A)))(1-keyboard)
B $936B,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $936E,$13 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$13)))(2-kempston)
B $9381,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9384,$10 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$10)))(3-interface-two)
B $9394,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9397,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$12)))(4-cursor-joystick)
B $93A9,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $93AC,$0F #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0F)))(5-redefine-keys)
B $93BB,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $93BE,$0C #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0C)))(0-start-game)
B $93CA,$01 Terminator.
N $93CB Display the header and footer messaging.
N $93CB #PUSHS #POKES$91C1,$00#SIM(start=$9356,stop=$93CE)
. #UDGTABLE(default)
.   { #SCR$02(main-menu-2) }
. UDGTABLE# #POPS
  $93CB,$03 Call #R$9218.
N $93CE Set the bright white colouring.
N $93CE #PUSHS #POKES$91C1,$00#SIM(start=$9356,stop=$93D1)
. #UDGTABLE(default)
.   { #SCR$02(main-menu-3) }
. UDGTABLE# #POPS
  $93CE,$03 Call #R$91B6.
N $93D1 Now begin setting up the dart pointer.
  $93D1,$03 Set the initial position of the dart pointer to #REGhl (#N$0501).
  $93D4,$02 Set a counter in #REGb for the width of the dart pointer.
N $93D6 Clear the attributes of all possible positions of the dart pointer.
@ $93D6 label=ClearDartPointerAttributePositions
  $93D6,$02 Stash the dart width counter and dart co-ordinates on the stack.
  $93D8,$03 Call #R$94B8.
  $93DB,$01 Restore the dart co-ordinates from the stack.
  $93DC,$02 Move down two rows (the height of the dart pointer).
  $93DE,$01 Restore the dart width counter from the stack.
  $93DF,$02 Decrease the dart width counter by one and loop back to #R$93D6
. until the counter is zero.
N $93E1 Initialise the dart pointer.
  $93E1,$03 Set the initial position of the dart pointer to #REGde (#N$0500).
  $93E4,$02 Set a counter in #REGb for the width of the dart pointer.
@ $93E6 label=DrawDartPointer_Loop
  $93E6,$02 Stash the dart width counter and dart co-ordinates on the stack.
  $93E8,$03 Call #R$9305.
  $93EB,$02 Restore the dart co-ordinates and dart width counter from the stack.
  $93ED,$02 Move down two rows (the height of the dart pointer).
  $93EF,$02 Decrease the dart width counter by one and loop back to #R$93E6
. until the counter is zero.
@ $93F1 label=ColourDartPointerAttributes_Loop
  $93F1,$03 Call #R$944E.
  $93F4,$03 Call #R$965F.
  $93F7,$01 Stash the key on the stack.
  $93F8,$01 Restore the key from the stack.
  $93F9,$02 Jump to #R$93F1 if #REGd is equal to #N$04.
N $93FB Has the player hit "Start Game"?
  $93FB,$04 Jump to #R$9429 if "0" was not pressed (ASCII #N$30 is "0").
N $93FF A game was started...
N $93FF #HTML(#AUDIO0(menu.wav)(#INCLUDE(Menu)))
  $93FF,$03 Call #R$9942.
N $9402 Consolidate the selected configs.
  $9402,$06 Write *#R$99F6 to *#R$99F5.
N $9408 Then play an absolutely stunning reveal animation!
. #PUSHS #POKES$91C1,$00#SIM(start=$933F,stop=$93F4)
. #POKES$9412,$00 #SIM(start=$9402,stop=$9410)
. #FOR$00,$3E||x|
.   #SIM(start=$9410,stop=$9424)#SCR$02(*reveal-dartboard-x)
. ||
. #UDGTABLE { #ANIMATE$03,$3E(reveal-dartboard) }
. UDGTABLE# #POPS
N $9408 First calculate the co-ordinates of the selected menu item.
  $9408,$04 The menu items are spaced two rows apart, so double the value in
. #REGa and also they start five rows from the top of the screen so add that
. too and store the result in #REGd.
  $940C,$02 The dart graphic is indented by one column - store this in #REGe.
N $940E Initialise the animation counter.
  $940E,$02 Set a counter in #REGb of the number of loops to complete the
. animation (#N$3E).
N $9410 The main animation loop. Each iteration reveals one more column of the
. transition.
@ $9410 label=RevealDartboard_AnimationLoop
  $9410,$02 Stash the reveal loop counter and dart pointer co-ordinates on the
. stack.
N $9412 Synchronise with the screen refresh so the animation is smooth.
  $9412,$01 Halt operation (suspend CPU until the next interrupt).
  $9413,$03 Call #R$9305.
  $9416,$01 Restore the dart pointer co-ordinates from the stack into #REGhl.
  $9417,$01 But keep a copy on the stack for later.
  $9418,$01 Move the dart pointer right one position.
N $9419 Draw the dart pointer at the new position.
  $9419,$03 Call #R$9457.
N $941C Process one step of the reveal.
  $941C,$01 Restore the dart pointer co-ordinates from the stack into #REGde.
  $941D,$01 But keep a copy on the stack for later.
  $941E,$03 Call #R$9253.
  $9421,$01 Restore the dart pointer co-ordinates from the stack.
  $9422,$01 Move the dart pointer right one position.
  $9423,$01 Restore the reveal loop counter from the stack.
  $9424,$02 Decrease the reveal loop counter by one and loop back to #R$9410
. until the dartboard is fully revealed.
N $9426 The reveal animation is now complete!
  $9426,$03 Jump to #R$94E6.
N $9429 It wasn't "Start Game", so check for one of the other options.
@ $9429 label=MainMenu_Next
  $9429,$05 Jump to #R$93F1 if the key is "#CHR$36" or higher.
  $942E,$05 Jump to #R$93F1 if the key is lower than "#CHR$30".
  $9433,$02 Convert the key to a menu option, starting from #N$00.
  $9435,$01 Stash the menu option on the stack.
  $9436,$03 Call #R$94AF.
N $9439 #HTML(#AUDIO0(menu.wav)(#INCLUDE(Menu)))
  $9439,$03 Call #R$9942.
  $943C,$01 Restore the menu option from the stack.
  $943D,$03 Write the menu option to *#R$99F6.
  $9440,$05 Jump to #R$93F1 unless the option is #N($04), which is for
. redefining the keys.
  $9445,$03 Call #R$94F8.
  $9448,$03 Call #R$94D3.
  $944B,$03 Jump to #R$933F.

c $944E Main Menu: Colour Dart Pointer
@ $944E label=MainMenu_ColourDartPointer
N $944E #PUSHS #SIM(start=$9195,stop=$919E)#SIM(start=$93D1,stop=$94AE)
. #UDGTABLE(default)
. { #SCR$04{$04,$A0,$C0,$2C}(dart-pointer-colour) }
. UDGTABLE# #POPS
  $944E,$03 Fetch *#R$99F6 and store it in #REGa.
  $9451,$01 Double the value as the entries have spacing between them.
  $9452,$02 Add #N($05), as the entries start five rows from the top of the
. screen.
  $9454,$01 Store the result in #REGh as the Y co-ordinate.
  $9455,$02 Store #N$01 in #REGl as the X co-ordinate.
@ $9457 label=PrintDartPointer
  $9457,$04 Return if this is past the right-hand edge of the screen.
  $945B,$01 Stash the dart attribute co-ordinates on the stack.
N $945C First colour the flight.
N $945C Convert the co-ordinates to an actual attribute buffer memory location.
  $945C,$03 Call #R$A862.
  $945F,$02 Set the flight colour of #COLOUR$45 in #REGb.
  $9461,$03 Set one row length of #N($0020,$04,$04) in #REGde.
  $9464,$01 Write #COLOUR$45 to the attribute buffer pointer.
  $9465,$01 Move down one row.
  $9466,$01 Write #COLOUR$45 to the attribute buffer pointer.
  $9467,$01 Restore the dart attribute co-ordinates from the stack.
  $9468,$01 Move right one character block.
  $9469,$04 Return if this is past the right-hand edge of the screen.
  $946D,$01 Stash the dart attribute co-ordinates on the stack.
N $946E Now the shaft.
N $946E Again, convert the co-ordinates to an actual attribute buffer memory
. location.
  $946E,$03 Call #R$A862.
  $9471,$02 Set the shaft colour of #COLOUR$45 in #REGb.
  $9473,$03 Set one row length of #N($0020,$04,$04) in #REGde.
  $9476,$01 Write #COLOUR$45 to the attribute buffer pointer.
  $9477,$01 Move down one row.
  $9478,$01 Write #COLOUR$45 to the attribute buffer pointer.
  $9479,$01 Restore the dart attribute co-ordinates from the stack.
  $947A,$01 Move right one character block.
  $947B,$04 Return if this is past the right-hand edge of the screen.
  $947F,$01 Stash the dart attribute co-ordinates on the stack.
N $9480 Move onto the barrel.
N $9480 Convert the co-ordinates to an actual attribute buffer memory
. location.
  $9480,$03 Call #R$A862.
  $9483,$02 Set the barrel colour of #COLOUR$46 in #REGb.
  $9485,$03 Set one row length of #N($0020,$04,$04) in #REGde.
  $9488,$01 Write #COLOUR$46 to the attribute buffer pointer.
  $9489,$01 Move down one row.
  $948A,$01 Write #COLOUR$46 to the attribute buffer pointer.
  $948B,$01 Restore the dart attribute co-ordinates from the stack.
  $948C,$01 Move right one character block.
  $948D,$04 Return if this is past the right-hand edge of the screen.
  $9491,$01 Stash the dart attribute co-ordinates on the stack.
N $9492 Continue on with the barrel.
N $9492 Convert the co-ordinates to an actual attribute buffer memory
. location.
  $9492,$03 Call #R$A862.
  $9495,$02 Set the barrel colour of #COLOUR$46 in #REGb.
  $9497,$03 Set one row length of #N($0020,$04,$04) in #REGde.
  $949A,$01 Write #COLOUR$46 to the attribute buffer pointer.
  $949B,$01 Move down one row.
  $949C,$01 Write #COLOUR$46 to the attribute buffer pointer.
  $949D,$01 Restore the dart attribute co-ordinates from the stack.
  $949E,$01 Move right one character block.
  $949F,$04 Return if this is past the right-hand edge of the screen.
N $94A3 Lastly, colour the point.
N $94A3 Convert the co-ordinates to an actual attribute buffer memory
. location.
  $94A3,$03 Call #R$A862.
  $94A6,$02 Set the barrel colour of #COLOUR$47 in #REGb.
  $94A8,$03 Set one row length of #N($0020,$04,$04) in #REGde.
  $94AB,$01 Write #COLOUR$47 to the attribute buffer pointer.
  $94AC,$01 Move down one row.
  $94AD,$01 Write #COLOUR$47 to the attribute buffer pointer.
  $94AE,$01 Return.

c $94AF Clear Current Dart Pointer Attributes
@ $94AF label=ClearCurrentDartPointerAttributes
E $94AF Continue on to #R$94B8.
  $94AF,$03 Fetch *#R$99F6 and store it in #REGa.
  $94B2,$01 Double the value as the entries have spacing between them.
  $94B3,$02 Add #N($05), as the entries start five rows from the top of the
. screen.
  $94B5,$01 Store the result in #REGh as the Y co-ordinate.
  $94B6,$02 Store #N$01 in #REGl as the X co-ordinate.

c $94B8 Clear Dart Pointer Attributes
@ $94B8 label=ClearDartPointerAttributes
R $94B8 HL The co-ordinates of the dart
  $94B8,$03 Call #R$A862.
  $94BB,$0A Write #COLOUR$00 to #N$04 character blocks in this attribute row.
N $94C5 Move down one row, and back #N$04 character blocks (the width of the
. dart graphic).
  $94C5,$04 Move the attribute buffer pointer on by #N($001C,$04,$04) bytes.
  $94C9,$09 Write #COLOUR$00 to #N$04 character blocks in this attribute row.
  $94D2,$01 Return.

c $94D3 Press Any Key To Continue
@ $94D3 label=Debounce_CheckKeys
D $94D3 Waits until the player lets go of the keys, then carries on after a
. short time, or straight away if a key is pressed.
N $94D3 Read from the keyboard. This returns #N$00 when no keys are being
. pressed.
  $94D3,$03 Call #R$965F.
  $94D6,$03 Jump back to #R$94D3 if any keys are still being pressed.
N $94D9 After the frame delay, return regardless of key presses.
  $94D9,$02 Set a timeout counter in #REGb of #N$32.
@ $94DB label=Debounce_Loop
  $94DB,$01 Halt operation (suspend CPU until the next interrupt).
  $94DC,$01 Reset the flags.
  $94DD,$02 Read from the keyboard port.
N $94DF Mask off the unused bits.
  $94DF,$02,b$01 Set bits 5-7.
N $94E1 If no keys are being pressed, #REGa will become #N$00.
  $94E1,$01 Increment the value by one.
  $94E2,$01 Return if any key has been pressed.
  $94E3,$02 Decrease the timeout counter by one and loop back to #R$94DB until
. the timeout counter is zero.
  $94E5,$01 Return.

c $94E6 Initialise Dartboard Menu
@ $94E6 label=Initialise_DartboardMenu
R $94E6 O:F The zero flag is set when no keys are being pressed
  $94E6,$03 Call #R$9D33.
  $94E9,$03 Read the whole of the keyboard at once.
  $94EC,$02,b$01 Set bits 5-7.
  $94EE,$01 Increment the value by one, which gives zero when no keys are being
. pressed.
  $94EF,$01 Return.

c $94F0 Back To BASIC
@ $94F0 label=BackToBasic
  $94F0,$02 Set a counter in #REGb of #N$32.
@ $94F2 label=BackToBasic_Loop
  $94F2,$01 Halt operation (suspend CPU until the next interrupt).
  $94F3,$02 Decrease halt counter by one and loop back to #R$94F2 until the
. counter is zero.
  $94F5,$03 Jump to #SKOOLKID$0000(START).

c $94F8 Messaging: Redefine Keys
@ $94F8 label=Messaging_RedefineKeys
N $94F8 #PUSHS #SIM(start=$94F8,stop=$953A)
. #UDGTABLE(default)
.   { #SCR$02(redefine-keys) }
. UDGTABLE# #POPS
  $94F8,$04 Write #N$00 to *#R$99F6.
  $94FC,$03 Call #R$964C.
B $94FF,$01 #R$97D5(CLEAR SCREEN).
B $9500,$02 INK: #INK(#PEEK(#PC+$01)).
B $9502,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $9504,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9507,$0D #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0D)))(redefine-keys)
B $9514,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9517,$02 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$02)))(up)
B $9519,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $951C,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(down)
B $9520,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9523,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(left)
B $9527,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $952A,$05 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$05)))(right)
B $952F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $9532,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(fire)
B $9536,$01 Terminator.
  $9537,$03 Call #R$9218.
  $953A,$03 Call #R$91B6.
N $953D Clear down the existing user-defined key data.
  $953D,$03 Point #REGhl at #R$9A60.
  $9540,$03 Point #REGde at #R$9A60+#N$01.
  $9543,$03 Set #REGbc to #N($000E,$04,$04).
  $9546,$02 Write #N$00 to *#REGhl.
  $9548,$02 Copy it to the rest of the key data.
N $954A Get the user-input for filling the control bytes.
N $954A Oddly, start with "UP" even though "FIRE" is first with how the bytes
. are stored.
  $954A,$04 Point #REGix at #R$9A63.
  $954E,$03 Call #R$964C.
B $9551,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $9554,$01 Terminator.
  $9555,$03 Call #R$9569 for "UP".
  $9558,$03 Call #R$9569 for "DOWN".
  $955B,$03 Call #R$9569 for "LEFT".
  $955E,$03 Call #R$9569 for "RIGHT".
N $9561 Cycle back and collect the input for "FIRE".
  $9561,$04 Point #REGix at #R$9A60.
  $9565,$03 Call #R$9569 for "FIRE".
  $9568,$01 Return.

c $9569 Redefine Key
@ $9569 label=RedefineKey
R $9569 IX Pointer to the key data to fill in
R $9569 O:IX Pointer to the next key data
N $9569 Make sure that the last key has been let go of first.
  $9569,$03 Call #R$9688.
  $956C,$03 Jump back to #R$9569 until no keys are being pressed.
N $956F Now wait for the new key.
@ $956F label=RedefineKey_WaitForKey
  $956F,$03 Call #R$9688.
  $9572,$03 Jump back to #R$956F until a key is pressed.
N $9575 Codes lower than #N$04 are the shift keys, which are allowed by
. themselves but not along with another key.
  $9575,$05 Jump to #R$9580 if the key is a shift key by itself.
  $957A,$06 Jump back to #R$9569 if a shift key is being held down as well.
N $9580 The same key can't be used twice, so check it against all of the keys
. which are already set.
@ $9580 label=RedefineKey_CheckDuplicates
  $9580,$03 Point #REGhl at the first ASCII code in the key data (#R$9A59).
  $9583,$02 Set a counter in #REGb for the #N$08 keys to check.
  $9585,$01 Copy the new key into #REGa.
@ $9586 label=RedefineKey_DuplicateLoop
  $9586,$03 Jump back to #R$9569 if the new key is already in use.
  $9589,$03 Move on to the ASCII code of the next key.
  $958C,$02 Decrease the key counter by one and loop back to #R$9586 until all
. of the keys have been checked.
N $958E The key is fine to use, so store it.
  $958E,$09 Write the port number, bit mask and ASCII code to the key data.
  $9597,$06 Move #REGix on to the next key data.
  $959D,$03 Call #R$91C5.
N $95A0 Move the print position ready for the next key.
  $95A0,$05 Write #N$12 to *#R$F818.
  $95A5,$03 Move *#R$F819 down two rows.
  $95A8,$01 Return.

c $95A9 Initialise Game
@ $95A9 label=InitialiseGame
  $95A9,$01 Disable interrupts.
  $95AA,$04 Point #REGiy at #R$F800.
  $95AE,$04 Reset bit 7 of *#REGiy+#N$25.
  $95B2,$03 Call #R$95D2.
  $95B5,$03 Call #R$9635.
  $95B8,$01 Enable interrupts.
  $95B9,$04 Write #N$00 to *#R$F815.
  $95BD,$01 Return.

c $95BE Return To BASIC
@ $95BE label=ReturnToBasic
D $95BE Puts back everything which the game changed when it started, then
. returns to whatever called it. The only way in is the unused jump at #R$9958.
  $95BE,$04 Write #N$00 to *#R$F815.
  $95C2,$01 Disable interrupts.
  $95C3,$04 Restore the stack pointer from *#R$F827.
N $95C7 #REGhl' was stashed on the stack by #R$9183, as BASIC needs it to be
. left unchanged.
  $95C7,$01 Switch to the shadow registers.
  $95C8,$01 Restore #REGhl' from the stack.
  $95C9,$01 Switch back to the normal registers.
  $95CA,$04 Point #REGiy back at the system variables (#SKOOLKID$5C3A(ERR_NR)).
  $95CE,$02 Set interrupt mode #N$01.
  $95D0,$01 Enable interrupts.
  $95D1,$01 Return.

c $95D2 Create Interrupt Byte Jump Table
@ $95D2 label=CreateInterruptByteJumpTable
  $95D2,$03 Point #REGhl at #R$FE00.
  $95D5,$03 Set #REGi to #N$FE.
  $95D8,$01 Set #REGa to #N$FD.
N $95D9 Write #N$FD from #R$FE00 for #N$100 bytes. All will become clear soon...
@ $95D9 label=CreateInterruptByteJumpTable_Loop
  $95D9,$01 Write the byte to the table.
  $95DA,$01 Move on to the next byte of the table.
  $95DB,$02 Jump back to #R$95D9 until all #N$0100 bytes have been written.
  $95DD,$01 Point #REGhl at #R$FE00(#N$FF00).
  $95DE,$01 Write one more byte, as the table needs #N$0101 of them.
N $95DF #HTML(Write <code>JP #R$95ED</code> to *#R$FDFD.)
  $95DF,$05 #HTML(Write <code>JP</code> (#N$C3) to *#R$FDFD.)
  $95E4,$06 Write #R$95ED to *#R$FDFD(#N$FDFE).
  $95EA,$02 Set interrupt mode #N$02.
  $95EC,$01 Return.

c $95ED Interrupt Routine
@ $95ED label=InterruptRoutine
D $95ED Plays the music, counts down the "Around The Clock" timer and reads the
. controls. This is called on every frame.
  $95ED,$06 Stash #REGaf, #REGbc, #REGde, #REGhl and #REGix on the stack.
  $95F3,$03 Call #R$CBF7.
  $95F6,$06 Jump to #R$9626 if the "Around The Clock" timer isn't running.
  $95FC,$04 Decrease *#R$9AB5 by one.
  $9600,$02 Jump to #R$9626 if a second hasn't passed yet.
  $9602,$02 Write #N$32 to *#R$9AB5 for the next second.
N $9604 Handle the units digit of #R$A38C.
  $9604,$03 Point #REGhl at #R$A38C(#N$A38D) (2nd digit of #R$A38C).
  $9607,$01 Decrease *#REGhl by one.
N $9608 Has #R$A38C(#N$A38D) just ticked down from a "0"?
  $9608,$05 Jump to #R$9623 if *#REGhl is not equal to #N$2F ("#CHR$30" minus
. one).
N $960D Replace the unit digit with a "9".
  $960D,$02 Write "#CHR$39" to *#REGhl.
N $960F Handle the tens digit of #R$A38C.
  $960F,$03 Point #REGhl at #R$A38C.
  $9612,$01 Decrease *#REGhl by one.
N $9613 Has #R$A38C just ticked down from a "0"?
  $9613,$05 Jump to #R$9623 if *#REGl is not equal to #N$2F ("#CHR$30" minus
. one).
N $9618 This signifies that the time is now up!
  $9618,$05 Write #N$01 to *#R$9B2A.
  $961D,$04 Write #N$00 to *#R$9B2B.
  $9621,$02 Jump to #R$9626.
N $9623 Print the "Around The Clock" timer.
@ $9623 label=InterruptDrivenTimer
  $9623,$03 Call #R$A380.
@ $9626 label=GetControls
  $9626,$03 Call #R$99F7.
  $9629,$03 Write the control byte to *#R$F821.
  $962C,$06 Restore #REGix, #REGhl, #REGde, #REGbc and #REGaf from the stack.
  $9632,$01 Enable interrupts.
  $9633,$02 Return from the interrupt routine.

c $9635 Create Screen Address Table
@ $9635 label=CreateScreenAddressTable
D $9635 Fills #R$F900 with the screen buffer address of every other pixel line,
. #N$80 of them in all. Nothing in the game reads the table.
  $9635,$02 Set a counter in #REGb for the number of addresses to write.
  $9637,$03 Point #REGde at #N$4000 (screen buffer).
  $963A,$03 Point #REGhl at #R$F900.
@ $963D label=CreateScreenAddressTable_Loop
  $963D,$04 Write the screen buffer address to the table.
  $9641,$01 Swap the table and screen buffer pointers.
  $9642,$03 Call #R$A8CC.
  $9645,$03 Call #R$A8CC.
  $9648,$01 Swap the table and screen buffer pointers back again.
  $9649,$02 Decrease the address counter by one and loop back to #R$963D until
. the table is complete.
  $964B,$01 Return.

c $964C Print String
@ $964C label=PrintString_Loop
  $964C,$01 Swap #REGhl with the return address on the stack, which points to
. the string.
  $964D,$01 Get character from string.
  $964E,$01 Increment the string pointer by one.
  $964F,$01 Update the return address on the stack.
  $9650,$03 Return if the terminator has been reached.
  $9653,$03 Call #R$9736.
  $9656,$02 Jump back to #R$964C.

c $9658 Pause
@ $9658 label=Pause
D $9658 Waits for the given number of frames. Nothing in the game calls this
. routine.
R $9658 BC Number of frames to wait
  $9658,$01 Halt operation (suspend CPU until the next interrupt).
  $9659,$01 Decrease the frame counter by one.
  $965A,$04 Jump back to #R$9658 until the frame counter is zero.
  $965E,$01 Return.

c $965F Get Key
@ $965F label=GetKey
D $965F Reads the keyboard, and handles the auto-repeat when a key is held down.
R $965F O:A ASCII code of the key, or #N$00 when nothing is pressed
R $965F O:F The zero flag is set when nothing is pressed
  $965F,$01 Halt operation (suspend CPU until the next interrupt).
  $9660,$03 Call #R$9688.
  $9663,$01 Return if no keys are being pressed.
  $9664,$05 Jump to #R$967C if this is the same key as last time (*#R$F865).
  $9669,$03 Jump to #R$966F as the key code is never zero here.
N $966C This is never reached, as the test above always jumps.
  $966C,$03 Write the key to *#R$F865.
@ $966F label=GetKey_NewKey
  $966F,$04 Jump back to #R$965F if only a shift key is being pressed.
  $9673,$03 Write the key to *#R$F865.
  $9676,$04 Write #N$0F to *#REGiy+#N$66 to set the delay before the key
. repeats.
  $967A,$01 Reset the zero flag to show that a key was pressed.
  $967B,$01 Return.
N $967C The same key is still being held down, so wait for the repeat delay.
@ $967C label=GetKey_Repeat
  $967C,$03 Decrease the repeat delay at *#REGiy+#N$66 by one.
  $967F,$03 Jump back to #R$965F until the delay runs out.
  $9682,$04 Write #N$01 to *#REGiy+#N$66 so that the key repeats quickly from
. now on.
  $9686,$01 Reset the zero flag to show that a key was pressed.
  $9687,$01 Return.

c $9688 Scan Keyboard
@ $9688 label=ScanKeyboard
D $9688 Reads all eight rows of the keyboard into the buffer at #R$F800 and
. finds the first key which is being pressed.
R $9688 O:A ASCII code of the key, or a shift state when only shift keys are pressed
R $9688 O:D Bit mask of the key within its row
R $9688 O:E Port number of the keyboard row
R $9688 O:F The zero flag is set when nothing but shift keys are pressed
  $9688,$02 Stash #REGbc and #REGhl on the stack.
  $968A,$03 Point #REGhl at #R$F800.
  $968D,$02 Set the port number of the first keyboard row in #REGe.
@ $968F label=ScanKeyboard_RowLoop
  $968F,$03 Read this row from the keyboard.
  $9692,$02,b$01 Ignore the unused bits by setting bits 5-7.
  $9694,$01 Flip the bits, so that a set bit now means that the key is pressed.
  $9695,$01 Write the row to the keyboard buffer.
  $9696,$01 Move on to the next byte of the buffer.
  $9697,$02 Move on to the next keyboard row.
  $9699,$02 Jump back to #R$968F until all eight rows have been read.
N $969B Take the two shift keys out of the buffer, and record them separately in
. #R$F864.
  $969B,$04 Write #N$00 to *#REGiy+#N$64 to clear the shift state.
  $969F,$07 Jump to #R$96B0 if CAPS SHIFT isn't being pressed.
  $96A6,$04 Set bit 0 of the shift state for CAPS SHIFT.
  $96AA,$02 Remove CAPS SHIFT from the keyboard buffer.
  $96AC,$04 Set the port number and bit mask for CAPS SHIFT.
@ $96B0 label=ScanKeyboard_SymbolShift
  $96B0,$07 Jump to #R$96C1 if SYMBOL SHIFT isn't being pressed.
  $96B7,$04 Set bit 1 of the shift state for SYMBOL SHIFT.
  $96BB,$02 Remove SYMBOL SHIFT from the keyboard buffer.
  $96BD,$04 Set the port number and bit mask for SYMBOL SHIFT.
N $96C1 Now look through the buffer for any other key.
@ $96C1 label=ScanKeyboard_FindKey
  $96C1,$02 Stash #REGix on the stack.
  $96C3,$04 Point #REGix at #R$F800.
  $96C7,$03 Point #REGhl at the byte before #R$970E.
  $96CA,$02 Set the port number of the first keyboard row in #REGb.
@ $96CC label=ScanKeyboard_FindKey_Loop
  $96CC,$06 Jump to #R$96F0 if a key in this row is being pressed.
  $96D2,$02 Move on to the next row in the buffer.
  $96D4,$07 Move on to the next five letters in the key table.
@ $96DB label=ScanKeyboard_NextRow
  $96DB,$02 Move the port number on to the next row.
  $96DD,$02 Jump back to #R$96CC until all eight rows have been checked.
N $96DF No other key is being pressed, so return the shift state by itself.
  $96DF,$03 Load *#R$F864 into #REGa.
  $96E2,$01 Set the zero flag.
  $96E3,$04 Restore #REGix, #REGhl and #REGbc from the stack.
  $96E7,$01 Return.

u $96E8
  $96E8,$08

c $96F0 Decode Key
@ $96F0 label=DecodeKey
D $96F0 Turns the position of a key in the keyboard buffer into its ASCII code.
R $96F0 A Row of the keyboard buffer
R $96F0 B Port number of the row
R $96F0 HL Pointer to the byte before the row's letters
R $96F0 O:A ASCII code of the key
R $96F0 O:D Bit mask of the row
R $96F0 O:E Port number of the row
  $96F0,$02 Return the row and port number in #REGde.
@ $96F2 label=DecodeKey_Loop
  $96F2,$02 Move the next key in the row into the carry flag.
  $96F4,$01 Move on to the letter for that key.
  $96F5,$02 Jump back to #R$96F2 until the key which is being pressed is found.
N $96F7 The code allows for two more tables, for keys pressed along with a shift
. key. They aren't in the game, so a shifted key picks up a byte from the code
. after #R$970E instead.
  $96F7,$03 Set the length of a key table in #REGbc.
  $96FA,$07 Jump to #R$9707 if neither shift key, or both of them, are being
. pressed.
  $9701,$01 Move on to the CAPS SHIFT table.
  $9702,$04 Jump to #R$9707 if it's CAPS SHIFT which is being pressed.
  $9706,$01 Move on to the SYMBOL SHIFT table.
@ $9707 label=DecodeKey_GetLetter
  $9707,$01 Fetch the ASCII code of the key.
  $9708,$01 Set the flags from the ASCII code.
  $9709,$04 Restore #REGix, #REGhl and #REGbc from the stack.
  $970D,$01 Return.

b $970E Table: Keyboard Letters
@ $970E label=Table_KeyboardLetters
D $970E The ASCII code of each key, in rows of five starting from the outside
. edge of the keyboard. The shift keys are #N$00.
  $970E,$28,$05

c $9736 Print Character
@ $9736 label=PrintCharacter
R $9736 A Character to print
  $9736,$02 Stash the string pointer and the character to print on the stack.
N $9738 Check the buffer status.
  $9738,$06 Jump to #R$9754 if *#R$F815 is empty.
N $973E Buffer handling.
  $973E,$01 Load the character to print (from the stack).
  $973F,$01 Keep a copy of the character to print on the stack.
  $9740,$03 Fetch *#R$F80A into #REGhl.
  $9743,$01 Write the character to print into the buffer.
  $9744,$01 Increment the character printing buffer pointer by one.
  $9745,$03 Update the *#R$F80A.
N $9748 Update the buffer counter.
  $9748,$03 Fetch *#R$F815 into #REGa.
  $974B,$01 Decrease the buffer counter by one.
  $974C,$03 Update the *#R$F815.
  $974F,$02 Jump to #R$9776 if the buffer is now empty.
  $9751,$02 Restore the character to print and the string pointer from the
. stack.
  $9753,$01 Return.

c $9754 Controller: Character Printing
@ $9754 label=Controller_CharacterPrinting
  $9754,$01 Load the character to print (from the stack).
  $9755,$01 Keep a copy of the character to print on the stack.
  $9756,$05 Jump to #R$978B if the character is a "normal" ASCII character
. (#N$20 or higher).
N $975B Else this is a control character.
  $975B,$03 Write the control code to *#R$F814.
  $975E,$03 Point #REGhl at #R$9965.
  $9761,$02 Add #REGa to #REGl.
  $9763,$02 Jump to #R$9766 if there's no carry.
  $9765,$01 Handle the carry.
@ $9766 label=CharacterPrinting_NoCarry
  $9766,$04 Write *#REGhl to *#R$F815.
  $976A,$03 Jump to #R$9776 if #REGa is zero.
N $976D Reset the buffer pointer.
  $976D,$06 Write #R$F80C to *#R$F80A.
  $9773,$02 Restore #REGaf and #REGhl from the stack.
  $9775,$01 Return.

c $9776 Handler: Control Code
@ $9776 label=Handler_ControlCode
  $9776,$03 Retrieve *#R$F814 and store it in #REGa.
  $9779,$01 Multiply it by #N$02.
  $977A,$03 Point #REGhl at #R$9985.
  $977D,$02 Calculate the offset.
  $977F,$02 Jump to #R$9782 if there's no carry.
  $9781,$01 Handle the carry.
@ $9782 label=ControlCode_NoCarry
  $9782,$04 Get the referenced address from the jump table.
  $9786,$01 Stash the handler address on the stack.
  $9787,$03 Point #REGhl at #R$F818.
  $978A,$01 Return.

c $978B Handler: ASCII Character
@ $978B label=Handler_ASCIICharacter
D $978B Prints a character at the current print position and moves the position
. right by one.
R $978B A Character to print
  $978B,$02 Stash #REGbc and #REGde on the stack.
N $978D Find the character in the font.
  $978D,$02 Subtract #N$20 as the font starts from the ASCII space character.
  $978F,$06 Multiply it by #N$08 to create an offset in #REGhl.
  $9795,$05 Add the font address from *#R$F81A.
  $979A,$01 Stash the character's font address on the stack.
N $979B Find the screen address of the print position.
  $979B,$04 Load twice the print row (*#R$F819) into #REGa.
  $979F,$07 Point #REGhl at the entry for this row in #R$99C5.
  $97A6,$01 Handle the carry.
@ $97A7 label=ASCIICharacter_NoCarry
  $97A7,$03 Fetch the screen buffer address of the row.
  $97AA,$06 Add the print column from *#R$F818.
  $97B0,$02 Copy the screen buffer address to #REGde (using the stack).
  $97B2,$01 Restore the character's font address from the stack.
  $97B3,$01 Stash the screen buffer address on the stack.
  $97B4,$02 Set a counter in #REGb for the #N$08 pixel lines of the character.
@ $97B6 label=ASCIICharacter_Loop
  $97B6,$02 Copy a line of the character to the screen buffer.
  $97B8,$01 Move down one pixel line on the screen.
  $97B9,$01 Move on to the next line of the character.
  $97BA,$02 Decrease the line counter by one and loop back to #R$97B6 until the
. character has been drawn.
N $97BC Colour the character in.
  $97BC,$01 Restore the screen buffer address from the stack.
  $97BD,$04 Move the bits which select a third of the screen down to bits 0-1.
  $97C1,$02,b$01 Keep only bits 0-1.
  $97C3,$03 Add the high byte of the attribute buffer address from
. *#REGiy+#N$1D.
  $97C6,$01 Complete the attribute buffer address in #REGhl.
  $97C7,$04 Write the attribute from *#R$F81E to the attribute buffer.
  $97CB,$02 Write the attribute to the next column too.
  $97CD,$02 Restore #REGde and #REGbc from the stack.
  $97CF,$03 Point #REGhl at #R$F818.
  $97D2,$03 Jump to #R$9818.

c $97D5 Control Code #N$00: Clear Screen
@ $97D5 label=ControlCode_ClearScreen
D $97D5 Copies the attribute byte held by *#R$F81E to the address held by
. *#R$F81C #N$02FF times.
.
. The routine then copies #N$00 to the address held by *#R$F82B, #N$17FF times.
  $97D5,$02 Stash #REGbc and #REGde on the stack.
N $97D7 Start with the attribute byte copy to *#R$F81C, #N$02FF times.
  $97D7,$03 Fetch *#R$F81C into #REGhl.
  $97DA,$03 Fetch *#R$F81E into #REGa.
  $97DD,$03 Set #REGbc to #N$02FF.
  $97E0,$03 Call #R$97F0.
N $97E3 Next copy #N$00 to *#R$F82B, #N$17FF times.
  $97E3,$03 Fetch *#R$F82B into #REGhl.
  $97E6,$01 Set #REGa to #N$00.
  $97E7,$03 Set #REGbc to #N$17FF.
  $97EA,$03 Call #R$97F0.
  $97ED,$03 Jump to #R$9960.

c $97F0 Helper: Copier
@ $97F0 label=Helper_Copier
R $97F0 HL Target address
R $97F0 BC Count of times to copy
R $97F0 A Value to copy
  $97F0,$02 Copy #REGhl into #REGde.
  $97F2,$01 Point #REGde at the byte after it.
  $97F3,$01 Write the first byte.
  $97F4,$02 Copy #REGa the number of times set in #REGbc.
  $97F6,$01 Return.

c $97F7 Control Code #N$0D: New Line
@ $97F7 label=ControlCode_NewLine
E $97F7 Continue on to #R$97FB.
R $97F7 HL Pointer to the print column
  $97F7,$04 Set the print column to the left margin held by *#R$F817.

c $97FB Control Code #N$0A: Cursor Down
@ $97FB label=ControlCode_CursorDown
R $97FB HL Pointer to the print column
  $97FB,$01 Move on to the print row.
  $97FC,$01 Move the print position down one row.
  $97FD,$06 Jump to #R$995D if it's still on the screen.
  $9803,$01 It has gone off the bottom, so move it back up again.
  $9804,$03 Jump to #R$995D.

c $9807 Control Code #N$0B: Cursor Up
@ $9807 label=ControlCode_CursorUp
R $9807 HL Pointer to the print column
  $9807,$01 Move on to the print row.
  $9808,$01 Move the print position up one row.
  $9809,$03 Jump to #R$995D if it's still on the screen.
  $980C,$01 It has gone off the top, so move it back down again.
  $980D,$03 Jump to #R$995D.

c $9810 Control Code #N$08: Cursor Left
@ $9810 label=ControlCode_CursorLeft
R $9810 HL Pointer to the print column
  $9810,$01 Move the print position left one column.
  $9811,$03 Jump to #R$995D if it's still on the screen.
  $9814,$01 It has gone off the left-hand edge, so move it back again.
  $9815,$03 Jump to #R$995D.

c $9818 Control Code #N$09: Cursor Right
@ $9818 label=ControlCode_CursorRight
D $9818 Also used to move along after each character is printed.
R $9818 HL Pointer to the print column
  $9818,$01 Move the print position right one column.
  $9819,$06 Jump to #R$995D if it's still on the screen.
  $981F,$02 Jump to #R$97F7 to start a new line.

c $9821 Control Code #N$12: Set Bright Bit
@ $9821 label=ControlCode_SetBrightBit
  $9821,$03 Set a pointer to #R$F81E in #REGhl.
  $9824,$01 Fetch the current print attribute colour and store it in #REGa.
  $9825,$02,b$01 Mask off the current BRIGHT bit.
  $9827,$01 Write the value back to *#R$F81E.
  $9828,$03 Fetch the new BRIGHT value from *#R$F80C.
  $982B,$05 Jump to #R$9957 if the new BRIGHT value is invalid (#N$02 or
. higher), valid values are either #N$00 or #N$01.
  $9830,$02 Shift the value into bit 6 so it applies for BRIGHT.
  $9832,$01 Set the new BRIGHT value with the current print attribute colour
. held by *#REGhl.
  $9833,$01 Write the updated value back to *#R$F81E.
  $9834,$03 Jump to #R$995D.

c $9837 Control Code #N$10: Set Ink Colour
@ $9837 label=ControlCode_SetInkColour
  $9837,$03 Set a pointer to #R$F81E in #REGhl.
  $983A,$01 Fetch the current print attribute colour and store it in #REGa.
  $983B,$02,b$01 Mask off the current INK bits.
  $983D,$01 Write the value back to *#R$F81E.
  $983E,$03 Fetch the new INK colour from *#R$F80C.
  $9841,$05 Jump to #R$9957 if the new INK colour is invalid (#N$08 or higher),
. valid ink values are between #N$00-#N$07.
  $9846,$01 Set the new INK value with the current print attribute colour held
. by *#REGhl.
  $9847,$01 Write the updated value back to *#R$F81E.
  $9848,$03 Jump to #R$995D.

c $984B Control Code #N$11: Set Paper Colour
@ $984B label=ControlCode_SetPaperColour
  $984B,$03 Set a pointer to #R$F81E in #REGhl.
  $984E,$01 Fetch the current print attribute colour and store it in #REGa.
  $984F,$02,b$01 Mask off the current PAPER bits.
  $9851,$01 Write the value back to *#R$F81E.
  $9852,$03 Fetch the new PAPER colour from *#R$F80C.
  $9855,$05 Jump to #R$9957 if the new PAPER colour is invalid (#N$08 or
. higher), valid ink values are between #N$00-#N$07.
  $985A,$03 Shift the colour value into bits 3-5 so it applies for PAPER.
  $985D,$01 Set the new PAPER value with the current print attribute colour
. held by *#REGhl.
  $985E,$01 Write the updated value back to *#R$F81E.
  $985F,$03 Jump to #R$995D.

c $9862 Control Code #N$16: Print At
@ $9862 label=ControlCode_PrintAt
R $9862 HL Pointer to the print column
  $9862,$08 Jump to #R$9957 if the new column (*#R$F80D) is off the screen.
  $986A,$01 Set the print column.
  $986B,$01 Move on to the print row.
  $986C,$08 Jump to #R$9957 if the new row (*#R$F80C) is too large. Row #N$18 is
. let through, even though the last row on the screen is #N$17.
  $9874,$01 Set the print row.
  $9875,$03 Jump to #R$995D.

c $9878 Control Code #N$03: Repeater
@ $9878 label=ControlCode_Repeater
  $9878,$03 Fetch the repeat counter and the character from *#R$F80C.
@ $987B label=Repeater_Loop
  $987B,$01 Load the character to repeat into #REGa.
  $987C,$03 Call #R$9736.
  $987F,$01 Decrease the repeat counter by one.
  $9880,$02 Jump back to #R$987B until the repeat counter is zero.
  $9882,$03 Jump to #R$995D.

c $9885 Control Code #N$13: Set Left Margin
@ $9885 label=ControlCode_SetLeftMargin
  $9885,$08 Jump to #R$9957 if the new margin (*#R$F80C) is off the screen.
  $988D,$03 Write the new margin to *#R$F817.
  $9890,$03 Jump to #R$995D.

c $9893 Control Code #N$14: Set Column
@ $9893 label=ControlCode_SetColumn
R $9893 HL Pointer to the print column
  $9893,$08 Jump to #R$9957 if the new column (*#R$F80C) is off the screen.
  $989B,$01 Set the print column.
  $989C,$03 Jump to #R$995D.

c $989F Control Code #N$19: Set Screen Address
@ $989F label=ControlCode_SetScreenAddress
  $989F,$06 Write the new screen buffer address (*#R$F80C) to *#R$F82B.
  $98A5,$03 Jump to #R$995D.

c $98A8 Control Code #N$1A: Set Font
@ $98A8 label=ControlCode_SetFont
  $98A8,$06 Write the new font address (*#R$F80C) to *#R$F81A.
  $98AE,$03 Jump to #R$995D.

c $98B1 Control Code #N$0C: Delete Character
@ $98B1 label=ControlCode_DeleteCharacter
  $98B1,$01 Stash #REGbc on the stack.
  $98B2,$04 Keep a copy of *#R$F816 in #REGb.
  $98B6,$02 Write #N$00 to *#R$F816 while the character is being deleted.
  $98B8,$03 Call #R$964C.
N $98BB Move back over the last character, print a blank one over it, then move
. back again.
B $98BB,$01 Cursor left.
T $98BC,$01 This character is blank in the game's font.
B $98BD,$01 Cursor left.
B $98BE,$01 Terminator.
  $98BF,$01 Restore the original value of *#R$F816.
  $98C0,$03 Jump to #R$9961.

c $98C3 Control Code #N$18: Set Print Flag
@ $98C3 label=ControlCode_SetPrintFlag
  $98C3,$06 Write the new value (*#R$F80C) to *#R$F816.
  $98C9,$03 Jump to #R$995D.

c $98CC Control Code #N$01: Initialise Printing
@ $98CC label=ControlCode_InitialisePrinting
D $98CC Puts all of the print settings back to their starting values.
  $98CC,$0A Set INK to #INK$07.
  $98D6,$05 Print the control code for PAPER.
  $98DB,$03 Set the border to #INK$00.
  $98DE,$03 Write #N$00 to *#R$F817.
  $98E1,$03 Set PAPER to #INK$00.
  $98E4,$06 Write #N($0000,$04,$04) to *#R$F818 to move the print position to
. the top left.
  $98EA,$04 Write #N$00 to *#R$F816.
  $98EE,$06 Write #N$4000 (screen buffer) to *#R$F82B.
  $98F4,$06 Write #R$8D75 to *#R$F81A.
  $98FA,$06 Write #N$5800 (attribute buffer) to *#R$F81C.
  $9900,$03 Jump to #R$995D.

c $9903 Control Code #N$02: Blank Screen
@ $9903 label=ControlCode_BlankScreen
N $9903 Preserve the current registers.
  $9903,$02 Stash #REGde and #REGbc on the stack.
N $9905 First blank the attribute buffer.
  $9905,$03 Point #REGhl at #N$5800 (attribute buffer).
  $9908,$03 Point #REGde at #N$5801 (attribute buffer).
  $990B,$03 Set #REGbc to #N$02FF.
  $990E,$01 Halt operation (suspend CPU until the next interrupt).
  $990F,$02 Write #COLOUR$00 to *#REGhl.
  $9911,$02 Copy the #N$00 to the rest of the attribute buffer.
N $9913 Next blank the screen buffer.
  $9913,$02 Set a counter in #REGb of #N($C0), as there are #N$18 rows of #N$08
. pixel lines.
  $9915,$03 Point #REGhl at #N$4000 (screen buffer).
@ $9918 label=BlankPixelLine_Loop
  $9918,$01 Save the row start in #REGc.
  $9919,$02 Set a counter in #REGa of #N$20 for the number of bytes in a row.
@ $991B label=BlankByte_Loop
  $991B,$02 Write #N$00 to *#REGhl.
  $991D,$01 Move to the next byte in this line.
  $991E,$01 Decrease the byte counter by one.
  $991F,$02 Jump back to #R$991B until the byte clearing is done for this pixel
. row.
  $9921,$01 Back to the start of the line.
  $9922,$03 Call #R$A8CC.
  $9925,$02 Decrease counter by one and loop back to #R$9918 until counter is
. zero.
  $9927,$03 Jump to #R$995B.

c $992A Control Code #N$07: Tick
@ $992A label=ControlCode_Tick
N $992A #HTML(#AUDIO0(tick.wav)(#INCLUDE(Tick)))
  $992A,$01 Stash #REGbc on the stack.
  $992B,$02 Set initial speaker state in #REGc to OFF.
  $992D,$02 Set the repeat loop counter in #REGb to #N$14.
@ $992F label=ControlCode_Tick_OuterLoop
  $992F,$03 Set the delay loop in #REGhl to #N($0014,$04,$04).
@ $9932 label=ControlCode_Tick_DelayLoop
  $9932,$01 Decrease the delay loop by one.
  $9933,$04 Jump back to #R$9932 until the delay loop is zero.
  $9937,$01 Load the current speaker state into #REGa.
  $9938,$02,b$01 Flip the speaker bit.
  $993A,$01 Store the result back to #REGc.
M $9937,$04 Flip the current speaker state.
  $993B,$02 Send it to the speaker.
  $993D,$02 Decrease the repeat loop counter by one and loop back to #R$992F
. until the repeat loop counter is zero.
  $993F,$03 Jump to #R$9961.

c $9942 Sound: Menu Tick
@ $9942 label=Sound_MenuTick
N $9942 #HTML(#AUDIO0(menu.wav)(#INCLUDE(Menu)))
  $9942,$02 Set initial speaker state in #REGc to OFF.
  $9944,$02 Set the repeat loop counter in #REGb to #N$3C.
@ $9946 label=MenuTick_OuterLoop
  $9946,$03 Set the delay loop in #REGhl to #N($000A,$04,$04).
@ $9949 label=MenuTick_DelayLoop
  $9949,$01 Decrease the delay loop by one.
  $994A,$04 Jump back to #R$9949 until the delay loop is zero.
  $994E,$01 Load the current speaker state into #REGa.
  $994F,$02,b$01 Flip the speaker bit.
  $9951,$01 Store the result back to #REGc.
M $994E,$04 Flip the current speaker state.
  $9952,$02 Send it to the speaker.
  $9954,$02 Decrease the repeat loop counter by one and loop back to #R$9946
. until the repeat loop counter is zero.
  $9956,$01 Return.

c $9957 Helper: Return
@ $9957 label=Helper_Return
D $9957 Provides a method of a control code being routed to just do nothing.
  $9957,$01 Return.

u $9958
C $9958,$03 Jump to #R$95BE.

c $995B Control Code: Return
@ $995B label=ControlCode_ReturnRestoringAll
  $995B,$02 Restore #REGbc and #REGde from the stack.
@ $995D label=ControlCode_Return
  $995D,$02 Restore #REGaf and #REGhl from the stack.
  $995F,$01 Return.
N $9960 This is the way out for the routines which pushed the registers in the
. opposite order.
@ $9960 label=ControlCode_ReturnRestoringDE
  $9960,$01 Restore #REGde from the stack.
@ $9961 label=ControlCode_ReturnRestoringBC
  $9961,$03 Restore #REGbc, #REGaf and #REGhl from the stack.
  $9964,$01 Return.

g $9965 Table: Control Code Parameters
@ $9965 label=Table_ControlCodeParameters
D $9965 How many bytes of parameters follow each control code.
B $9965,$20,$08

g $9985 Jump Table: Control Codes
@ $9985 label=JumpTable_ControlCodes
D $9985 The address of the routine for each control code.
W $9985,$02 #N((#PC-$9985)/$02): #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
L $9985,$02,$20

g $99C5 Table: Screen Row Addresses
@ $99C5 label=Table_ScreenRowAddresses
D $99C5 The screen buffer address of the start of each character row.
W $99C5,$30,$02

g $99F5 Control Type
@ $99F5 label=ControlType
D $99F5 #TABLE(default,centre) { =h Byte | =h Meaning }
. { #N$00 | 1 Keyboard }
. { #N$01 | 2 Kempston Joystick }
. { #N$02 | 3 Interface Two }
. { #N$03 | 4 Cursor Joystick }
. TABLE#
B $99F5,$01

g $99F6 Dart Pointer Position
@ $99F6 label=DartPointer_Position
D $99F6 Holds the number of the menu selection the dart points at in the main
. menu.
. #TABLE(default,centre) { =h Byte | =h Meaning }
. { #N$00 | 1 Keyboard }
. { #N$01 | 2 Kempston Joystick }
. { #N$02 | 3 Interface Two }
. { #N$03 | 4 Cursor Joystick }
. TABLE#
B $99F6,$01

c $99F7 Interrupt Driven Controls
@ $99F7 label=InterruptDrivenControls
R $99F7 O:A Control byte
  $99F7,$02 Set the control byte in #REGc to #N$00.
  $99F9,$04 Stash #R$9A6F on the stack, so that the user-defined keys are always
. read last.
  $99FD,$03 Fetch the control type from *#R$99F5.
  $9A00,$01 Decrease it by one, as the keyboard has no routine of its own.
  $9A01,$01 Return to #R$9A6F if the player is using the keyboard.
N $9A02 Jump to the routine for the chosen joystick.
  $9A02,$08 Point #REGhl at the routine's entry in #R$9A10.
  $9A0A,$01 Handle the carry.
@ $9A0B label=InterruptDrivenControls_NoCarry
  $9A0B,$04 Fetch the address of the routine.
  $9A0F,$01 Jump to the control method routine.

g $9A10 Jump Table: Control Methods
@ $9A10 label=JumpTable_ControlMethods
D $9A10 The address of the routine for each joystick.
W $9A10,$02
L $9A10,$02,$03

c $9A16 Control Method: Kempston Joystick
@ $9A16 label=ControlMethod_Kempston
R $9A16 O:C Control byte
  $9A16,$01 Set #REGa to #N$00.
  $9A17,$02 Read the Kempston joystick port (#N$1F).
  $9A19,$02,b$01 Keep only bits 0-4.
  $9A1B,$01 Store the result in #REGc.
  $9A1C,$01 Return.

c $9A1D Control Method: Interface Two
@ $9A1D label=ControlMethod_InterfaceTwo
R $9A1D O:HL Pointer to Key Map
  $9A1D,$01 Restore the address of #R$9A6F from the stack, as it's called
. directly instead.
  $9A1E,$03 Call #R$9A6F.
  $9A21,$02,b$01 Keep only bits 5-7.
  $9A23,$01 Store the result in #REGc.
  $9A24,$03 Point #REGhl at #R$9A2B.
  $9A27,$02 Set a marker bit in #REGb so that five keys are read.
  $9A29,$02 Jump to #R$9A74.

g $9A2B Key Map: Interface Two
@ $9A2B label=KeyMap_InterfaceTwo
D $9A2B The port number, bit mask and ASCII code for each control.
N $9A2B #MAP((#PC-$9A2B)/$03)(Fire,1:Up,2:Down,3:Left,4:Right).
B $9A2B,$01
B $9A2C,b$01
M $9A2B,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$EF | 0 | 9 | 8 | 7 | 6 }
. TABLE#
B $9A2D,$01 "#CHR(#PEEK(#PC))".
L $9A2B,$03,$05

c $9A3A Control Method: Cursor Joystick
@ $9A3A label=ControlMethod_Cursor
R $9A3A O:HL Pointer to Key Map
  $9A3A,$01 Restore the address of #R$9A6F from the stack, as it's called
. directly instead.
  $9A3B,$03 Call #R$9A6F.
  $9A3E,$02,b$01 Keep only bits 5-7.
  $9A40,$01 Store the result in #REGc.
  $9A41,$03 Point #REGhl at #R$9A48.
  $9A44,$02 Set a marker bit in #REGb so that five keys are read.
  $9A46,$02 Jump to #R$9A74.

g $9A48 Key Map: Cursor Joystick
@ $9A48 label=KeyMap_Cursor
D $9A48 The port number, bit mask and ASCII code for each control.
N $9A48 #MAP((#PC-$9A48)/$03)(Fire,1:Up,2:Down,3:Left,4:Right).
B $9A48,$01
B $9A49,b$01
M $9A48,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. #IF(#PEEK(#PC)==$EF)(
. { #N$EF | 0 | 9 | 8 | 7 | 6 },
. { #N$F7 | 1 | 2 | 3 | 4 | 5 })
. TABLE#
B $9A4A,$01 "#CHR(#PEEK(#PC))".
L $9A48,$03,$05

g $9A57 Fixed Keys
@ $9A57 label=FixedKeys
D $9A57 Three keys which are always read before the user-defined ones and can't
. be redefined.
B $9A57,$02 CAPS SHIFT.
B $9A59,$01
B $9A5A,$02 SPACE.
B $9A5C,$01
B $9A5D,$02 No keyboard row is selected here.
B $9A5F,$01

g $9A60 User-Defined Keys
@ $9A60 label=UserDefinedKeys_Fire
D $9A60 The port number, bit mask and ASCII code for each of the keys which the
. player can change.
B $9A60,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$7F | SPACE | FULL-STOP | M | N | B }
. TABLE#
B $9A62,$01 "#CHR(#PEEK(#PC))".
@ $9A63 label=UserDefinedKeys_Up
B $9A63,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FB | Q | W | E | R | T }
. TABLE#
B $9A65,$01 "#CHR(#PEEK(#PC))".
@ $9A66 label=UserDefinedKeys_Down
B $9A66,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FD | A | S | D | F | G }
. TABLE#
B $9A68,$01 "#CHR(#PEEK(#PC))".
@ $9A69 label=UserDefinedKeys_Left
B $9A69,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$DF | P | O | I | U | Y }
. TABLE#
B $9A6B,$01 "#CHR(#PEEK(#PC))".
@ $9A6C label=UserDefinedKeys_Right
B $9A6C,$02 #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$DF | P | O | I | U | Y }
. TABLE#
B $9A6E,$01 "#CHR(#PEEK(#PC))".

c $9A6F Controls
@ $9A6F label=Controls
D $9A6F Reads a list of keys and builds a control byte with one bit for each.
. The last five are fire (bit 4), up, down, left and right (bit 0).
R $9A6F C Control bits to merge into the result
R $9A6F O:A Control byte
R $9A6F O:C Control byte
  $9A6F,$02 Set a marker bit in #REGb so that eight keys are read.
  $9A71,$03 Point #REGhl at #R$9A57.
@ $9A74 label=Controls_Loop
  $9A74,$04 Read the keyboard row for this key.
  $9A78,$01 Is the key being pressed?
  $9A79,$02 Move on to the next key.
  $9A7B,$02 Jump to #R$9A7E if the key isn't being pressed.
  $9A7D,$01 Set the carry flag to show that the key is being pressed.
@ $9A7E label=Controls_StoreBit
  $9A7E,$02 Rotate the result for this key into the control byte.
  $9A80,$02 Jump back to #R$9A74 until the marker bit has been pushed out.
  $9A82,$03 Merge the control bits passed in #REGc into the control byte.
  $9A85,$01 Return.

c $9A86 Add To Score
@ $9A86 label=AddToScore
D $9A86 Adds to one digit of the score at #R$91AB and carries into the digits
. before it. Nothing in the game calls this routine.
R $9A86 B Digit to add to
R $9A86 C Amount to add
  $9A86,$08 Point #REGhl at the digit to change.
  $9A8E,$01 Handle the carry.
@ $9A8F label=AddToScore_NoCarry
  $9A8F,$02 Add the amount to the digit.
  $9A91,$04 Jump to #R$9A99 if the digit has gone past "9".
  $9A95,$01 Write the digit back to the score.
  $9A96,$03 Jump to #R$91A1.
N $9A99 Bring the digit back into range and carry one into the digit to its
. left.
@ $9A99 label=AddToScore_Carry
  $9A99,$02 Subtract ten from the digit.
  $9A9B,$01 Write the digit back to the score.
  $9A9C,$01 Move on to the digit to the left.
  $9A9D,$02 Set the amount to add to #N$01.
  $9A9F,$05 Jump to #R$91A1 if there are no digits left to carry into.
  $9AA4,$02 Jump back to #R$9A86.

g $9AA6 Player Leg Counts
@ $9AA6 label=Leg_1UP
D $9AA6 How many legs each player has won. In a single player game the second
. count belongs to the computer opponent.
B $9AA6,$01
@ $9AA7 label=Leg_2UP
B $9AA7,$01

g $9AA8 Bust Flag
@ $9AA8 label=BustFlag
D $9AA8 Set when the player goes bust, which stops the "180" speech from being
. played.
B $9AA8,$01

g $9AA9 Darts Thrown Counter
@ $9AA9 label=DartsThrown_Counter
D $9AA9 How many darts the player has thrown in this leg. It's used to work out
. the player's rating at the end of the game.
B $9AA9,$01

g $9AAA Dog In Pub Flag
@ $9AAA label=DogInPub_Flag
D $9AAA Set when the dog appears in the pub scene, so that it leaves again once
. the opponent has finished throwing.
B $9AAA,$01

g $9AAB Current Opponent Portrait
@ $9AAB label=CurrentOpponent_Portrait
D $9AAB Pointer to the opponent's portrait graphic.
W $9AAB,$02

g $9AAD Turn Total
@ $9AAD label=Turn_Total
D $9AAD The player's score so far from this turn's three darts. The "180" speech
. is played when it reaches #N$B4.
B $9AAD,$01

g $9AAE Current Opponent Pub Scene
@ $9AAE label=CurrentOpponent_PubScene
D $9AAE Pointer to the graphic of the opponent in the pub.
W $9AAE,$02

g $9AB0 Player Current Total
@ $9AB0 label=2UP_Total
D $9AB0 Player totals when playing a two player game.
.
. #R$9B1F is used for single player games instead.
W $9AB0,$02
@ $9AB2 label=1UP_Total
W $9AB2,$02

g $9AB4 Tournament Round
@ $9AB4 label=Tournament_Round
D $9AB4 Which round of the tournament is being played.
. #TABLE(default,centre,centre)
. { =h Byte | =h Round }
. { #N$01 | The Final }
. { #N$02 | Semi Finals }
. { #N$04 | Quarter Finals }
. TABLE#
B $9AB4,$01

g $9AB5 Timer Frame Counter
@ $9AB5 label=Timer_FrameCounter
D $9AB5 Counts down the #N$32 frames which make up each second of the "Around
. The Clock" timer.
B $9AB5,$01

g $9AB6 Hand Direction
@ $9AB6 label=Hand_Direction
D $9AB6 The hand never stops moving, and always travels diagonally.
. #TABLE(default,centre,centre,centre)
. { =h Byte | =h Key | =h Direction }
. { #N$00 | Right | Up and right }
. { #N$01 | Left | Down and left }
. { #N$02 | Down | Down and right }
. { #N$03 | Up | Up and left }
. TABLE#
B $9AB6,$01

g $9AB7 Two Player Flag
@ $9AB7 label=TwoPlayer_Flag
D $9AB7 #TABLE(default,centre,centre)
. { =h Byte | =h Game }
. { #N$00 | Single Player }
. { #N$01 | Two Player }
. TABLE#
B $9AB7,$01

g $9AB8 Active Player
@ $9AB8 label=ActivePlayer
D $9AB8 #TABLE(default,centre,centre)
. { =h Byte | =h Player }
. { #N$00 | Player One }
. { #N$01 | Player Two }
. TABLE#
B $9AB8,$01

g $9AB9 Zipper Reveal Positions
@ $9AB9 label=ZipperPosition_Upper
D $9AB9 Used by the routine at #R$9253.
W $9AB9,$02
@ $9ABB label=ZipperPosition_Lower
W $9ABB,$02

g $9ABD Board Quadrant Pointer
@ $9ABD label=BoardQuadrant_Pointer
D $9ABD Pointer to the list of numbers for the quarter of the board which the
. dart landed in.
W $9ABD,$02

u $9ABF
  $9ABF,$04

g $9AC3 Floating Hand Co-ordinates
@ $9AC3 label=FloatingHand_Column
D $9AC3 The character column and row of the hand.
B $9AC3,$01
@ $9AC4 label=FloatingHand_Row
B $9AC4,$01

g $9AC5 Dart Co-ordinates
@ $9AC5 label=Dart_Column
D $9AC5 The character column and row of the dart which is being thrown.
B $9AC5,$01
@ $9AC6 label=Dart_Row
B $9AC6,$01

g $9AC7 Floating Hand Frame Number
@ $9AC7 label=FloatingHand_FrameNumber
D $9AC7 Which of the six entries in #R$9AC8 is being shown.
B $9AC7,$01

g $9AC8 Table: Floating Hand Graphics
@ $9AC8 label=Table_FloatingHandGraphics
D $9AC8 Pointers to the graphic and mask for each step of the hand animation.
N $9AC8 Frame #N($01+(#PC-$9AC8)/$04):
W $9AC8,$02
W $9ACA,$02
L $9AC8,$04,$06

g $9AE0 Table: Board Angles
@ $9AE0 label=Table_BoardAngles
D $9AE0 The slope (height divided by width, multiplied by #N$0100) at the edge
. of each number in a quarter of the dart board, from the steepest to the
. shallowest.
W $9AE0,$0C,$02

g $9AEC Table: Board Quadrants
@ $9AEC label=Table_BoardQuadrant_TopRight
D $9AEC The numbers in each quarter of the dart board, starting from the
. vertical and moving towards the horizontal.
B $9AEC,$06 Top right.
@ $9AF2 label=Table_BoardQuadrant_TopLeft
B $9AF2,$06 Top left.
@ $9AF8 label=Table_BoardQuadrant_BottomLeft
B $9AF8,$06 Bottom left.
@ $9AFE label=Table_BoardQuadrant_BottomRight
B $9AFE,$06 Bottom right.

g $9B04 Double Hit Flag
@ $9B04 label=DoubleHit_Flag
D $9B04 Set when a dart lands in a double. A leg can only be won with a double
. or the bullseye.
B $9B04,$01

g $9B05 Bullseye Hit Flag
@ $9B05 label=BullseyeHit_Flag
D $9B05 Set when a dart lands in the bullseye.
B $9B05,$01

g $9B06 Leg Won Flag
@ $9B06 label=LegWon_Flag
D $9B06 Set when the player finishes the leg.
B $9B06,$01

g $9B07 Table: Hand Animation Delays
@ $9B07 label=Table_HandAnimationDelays
D $9B07 How long to wait between animation frames, for each of the hand's eight
. fine horizontal positions. Moving the hand further to the right takes more
. time to draw, so the delay is shorter.
B $9B07,$08

g $9B0F Dart Number
@ $9B0F label=Dart_Number
D $9B0F How many of the three darts have been thrown in this turn.
B $9B0F,$01

g $9B10 Floating Hand Fine Position
@ $9B10 label=FloatingHand_FineX
D $9B10 How many pixels to move the hand right and down from its character
. position.
B $9B10,$01
@ $9B11 label=FloatingHand_FineY
B $9B11,$01

g $9B12 Dart Fine Y Position
@ $9B12 label=Dart_FineY
D $9B12 How many pixels to move the dart down from its character position.
B $9B12,$01

g $9B13 Floating Hand Graphic Data
@ $9B13 label=FloatingHand_GraphicData
D $9B13 Pointer to the hand graphic which is being shown.
W $9B13,$02

g $9B15 Floating Hand Mask Data
@ $9B15 label=FloatingHand_MaskData
D $9B15 Pointer to the mask for the hand graphic.
W $9B15,$02

g $9B17 Dart Graphic Data
@ $9B17 label=Dart_GraphicData
D $9B17 Pointer to the dart graphic which is being shown.
W $9B17,$02

g $9B19 Dart Mask Data
@ $9B19 label=Dart_MaskData
D $9B19 Pointer to the mask for the dart graphic.
W $9B19,$02

g $9B1B Dart Flight Delay
@ $9B1B label=Dart_FlightDelay
D $9B1B How long to wait before the dart moves again. This changes during the
. flight, to slow the dart down on its way up and speed it up on its way down.
W $9B1B,$02

g $9B1D Dart Flight Delay Step
@ $9B1D label=Dart_FlightDelayStep
D $9B1D How much #R$9B1B changes by each time the dart moves.
W $9B1D,$02

g $9B1F Total
@ $9B1F label=Total
D $9B1F Total (when playing a single player game).
W $9B1F,$02

g $9B21 Quarter Finals Opponent Data
@ $9B21 label=QuarterFinals_OpponentData
D $9B21 Pointer to the opponent's entry in #R$B46F.
W $9B21,$02

g $9B23 Semi Finals Opponent Data
@ $9B23 label=SemiFinals_OpponentData
D $9B23 Pointer to the opponent's entry in #R$B46F.
W $9B23,$02

g $9B25 Hand Animation Counter
@ $9B25 label=HandAnimation_Counter
D $9B25 Counts down to the next frame of the hand animation.
B $9B25,$01

g $9B26 Hand Speed
@ $9B26 label=HandSpeed_Horizontal
D $9B26 How many pixels the hand moves each time, horizontally and vertically.
B $9B26,$01
@ $9B27 label=HandSpeed_Vertical
B $9B27,$01

g $9B28 Dart Board Offset
@ $9B28 label=DartBoardOffset_X
D $9B28 How far the dart landed from the centre of the board, in pixels.
B $9B28,$01 Positive when it's to the right of the centre.
@ $9B29 label=DartBoardOffset_Y
B $9B29,$01 Positive when it's above the centre.

g $9B2A Time Up Flag
@ $9B2A label=TimeUp_Flag
D $9B2A Set when the "Around The Clock" timer runs out.
B $9B2A,$01

g $9B2B Timer Running Flag
@ $9B2B label=TimerRunning_Flag
D $9B2B Set while the "Around The Clock" timer is counting down.
B $9B2B,$01

g $9B2C Around The Clock Flag
@ $9B2C label=AroundTheClock_Flag
D $9B2C Set while the player is playing "Around The Clock".
B $9B2C,$01

g $9B2D Around The Clock Target
@ $9B2D label=AroundTheClock_Target
D $9B2D The number which the player has to hit next. This starts from twenty and
. works down to one.
B $9B2D,$01

g $9B2E Number Hit
@ $9B2E label=NumberHit
D $9B2E The number which the dart landed in, before it's doubled or trebled.
B $9B2E,$01

g $9B2F Opponent Total Backup
@ $9B2F label=OpponentTotal_Backup
D $9B2F The digits of the opponent's total from the start of the turn, which are
. put back if the opponent goes bust.
  $9B2F,$04

g $9B33 Player Total Backup
@ $9B33 label=PlayerTotal_Backup
D $9B33 The player's total from the start of the turn, which is put back if the
. player goes bust.
W $9B33,$02

g $9B35 Dart Graphics Buffer
@ $9B35 label=DartBuffer_FrameOne
D $9B35 A copy of #R$8C50 and its mask, which have been moved right to line up
. with the hand.
  $9B35,$30,$03
@ $9B65 label=DartBuffer_FrameTwo
  $9B65,$30,$03
@ $9B95 label=DartBuffer_FrameThree
  $9B95,$30,$03
@ $9BC5 label=DartBuffer_MaskOne
  $9BC5,$30,$03
@ $9BF5 label=DartBuffer_MaskTwo
  $9BF5,$30,$03
@ $9C25 label=DartBuffer_MaskThree
  $9C25,$30,$03

g $9C55 Dart One Board Backup
@ $9C55 label=DartOne_BoardBackup
D $9C55 The column and row where the first dart landed, followed by the part of
. the board which it covers up.
W $9C55,$02
B $9C57,$48,$03

g $9C9F Dart Two Board Backup
@ $9C9F label=DartTwo_BoardBackup
D $9C9F As #R$9C55, but for the second dart.
W $9C9F,$02
B $9CA1,$48,$03

g $9CE9 Dart Three Board Backup
@ $9CE9 label=DartThree_BoardBackup
D $9CE9 As #R$9C55, but for the third dart.
W $9CE9,$02
B $9CEB,$48,$03

c $9D33 Initialise New Game
@ $9D33 label=InitialiseNewGame
  $9D33,$03 Call #R$A7A5.
  $9D36,$03 Call #R$A835.
  $9D39,$03 Call #R$A851.
  $9D3C,$03 Call #R$A505.
  $9D3F,$03 Jump to #R$A8F8.

c $9D42 Play Turn
@ $9D42 label=PlayTurn
D $9D42 The main loop for the player's turn. The hand drifts around the board
. until the player presses fire, then the dart is thrown and scored.
  $9D42,$03 Call #R$CC62.
  $9D45,$06 Jump to #R$9D53 if the player isn't playing "Around The Clock".
N $9D4B "Around The Clock" is played with one dart at a time, so every dart is
. treated as the last of the three.
  $9D4B,$03 Call #R$A41E.
  $9D4E,$05 Write #N$02 to *#R$9B0F.
N $9D53 The loop comes back here each time the hand moves.
@ $9D53 label=PlayTurn_Loop
  $9D53,$03 Call #R$CC62.
  $9D56,$06 Jump to #R$9D6A if the player isn't playing "Around The Clock".
  $9D5C,$07 Jump to #R$AA0A if every number has been hit (*#R$9B2D is zero).
  $9D63,$07 Jump to #R$A9E5 if the time has run out.
@ $9D6A label=PlayTurn_AnimateHand
  $9D6A,$0A Write #N$00 to; #LIST { *#R$9B06 } { *#R$9B04 } { *#R$9B05 } LIST#
N $9D74 Is it time for the next frame of the hand animation?
  $9D74,$04 Decrease *#R$9B25 by one.
  $9D78,$03 Jump to #R$9DB3 if the hand doesn't need to change yet.
  $9D7B,$01 Stash the pointer to #R$9B25 on the stack.
  $9D7C,$0B Look up the delay for the hand's fine position (*#R$9B10) in
. #R$9B07.
  $9D87,$01 Restore the pointer to #R$9B25 from the stack.
  $9D88,$01 Write the delay to *#R$9B25.
N $9D89 Increment the floating hand frame number.
  $9D89,$03 Fetch *#R$9AC7 into #REGa.
  $9D8C,$01 Move on to the next frame.
  $9D8D,$03 Write the updated frame number back to *#R$9AC7.
N $9D90 Have we gone past the last frame?
  $9D90,$04 Jump to #R$9D98 if the frame number is not equal to #N$06.
N $9D94 The frame count has gone too high, so reset it.
  $9D94,$04 Reset *#R$9AC7 back to #N$00.
N $9D98 Convert the frame count to an offset in #REGde.
@ $9D98 label=CalculateHand_Offset
  $9D98,$03 Fetch *#R$9AC7 into #REGa.
  $9D9B,$03 Multiply #REGa by #N$04 and store the result in #REGe.
  $9D9E,$02 Set #REGd to #N$00.
N $9DA0 Now fetch the frame and mask pointers from the table at #R$9AC8.
  $9DA0,$04 Add the offset in #REGde to #R$9AC8.
  $9DA4,$03 Fetch the frame graphic data pointer and store it in #REGde.
  $9DA7,$04 Write #REGde to *#R$9B13.
  $9DAB,$04 Fetch the mask graphic data pointer and store it in #REGde.
  $9DAF,$04 Write #REGde to *#R$9B15.
N $9DB3 Has the player thrown the dart?
@ $9DB3 label=PlayTurn_CheckFire
  $9DB3,$08 Jump to #R$A2AD if fire isn't being pressed (bit 4 of *#R$F821).
  $9DBB,$04 Increment *#R$9AA9 by one.
N $9DBF Set up the flight of the dart.
  $9DBF,$06 Write #N($0001,$04,$04) to *#R$9B1B.
  $9DC5,$06 Write #N($0064,$04,$04) to *#R$9B1D.
  $9DCB,$08 Start the dart #N$10 pixels below the hand's fine position
. (*#R$9B11), and write this to *#R$9B12.
  $9DD3,$03 Fetch the hand co-ordinates from *#R$9AC3.
  $9DD6,$01 The dart is one column to the right of the hand.
  $9DD7,$04 And five rows above it.
  $9DDB,$03 Write the dart co-ordinates to *#R$9AC5.
  $9DDE,$07 Increment *#R$9B0F by one.
N $9DE5 The hand has let go of the dart, so show it empty.
  $9DE5,$06 Write #R$8940 to *#R$9B13.
  $9DEB,$06 Write #R$8AC8 to *#R$9B15.
N $9DF1 Line the dart up with the hand, by moving a copy of the graphic and its
. mask to the right.
  $9DF1,$0B Copy #N$0120 bytes of data from *#R$8C50 to *#R$9B35.
  $9DFC,$03 Point #REGhl at #R$9B35.
  $9DFF,$02 Set a counter in #REGb for the three dart frames.
N $9E01 Self-modifying code.
  $9E01,$05 #HTML(Write <code>AND A</code> (#N$A7) to *#R$A641, so that blank
. pixels are moved in from the left.)
@ $9E06 label=PlayTurn_ShiftDart_Loop
  $9E06,$02 Stash the frame counter and graphic pointer on the stack.
  $9E08,$03 Call #R$A639.
  $9E0B,$01 Restore the graphic pointer from the stack.
  $9E0C,$04 Move on to the next frame.
  $9E10,$01 Restore the frame counter from the stack.
  $9E11,$02 Decrease the frame counter by one and loop back to #R$9E06 until all
. of the frames have been moved.
  $9E13,$02 Set a counter in #REGb for the three dart masks.
N $9E15 Self-modifying code.
  $9E15,$05 #HTML(Write <code>SCF</code> (#N$37) to *#R$A641, as the mask needs
. set pixels to be moved in instead.)
@ $9E1A label=PlayTurn_ShiftMask_Loop
  $9E1A,$02 Stash the mask counter and mask pointer on the stack.
  $9E1C,$03 Call #R$A639.
  $9E1F,$01 Restore the mask pointer from the stack.
  $9E20,$04 Move on to the next mask.
  $9E24,$01 Restore the mask counter from the stack.
  $9E25,$02 Decrease the mask counter by one and loop back to #R$9E1A until all
. of the masks have been moved.
N $9E27 Draw the dart for the first time.
  $9E27,$06 Write #R$9B35 to *#R$9B17.
  $9E2D,$06 Write #R$9BC5 to *#R$9B19.
  $9E33,$04 Move the hand down one row.
  $9E37,$03 Call #R$A461.
  $9E3A,$03 Call #R$A491.
N $9E3D The dart rises, and slows down as it goes.
  $9E3D,$02 Set a counter in #REGb for the #N$10 pixels which the dart moves up.
@ $9E3F label=PlayTurn_DartRise_Loop
  $9E3F,$01 Stash the pixel counter on the stack.
  $9E40,$04 Fetch the delay from *#R$9B1B.
@ $9E44 label=PlayTurn_DartRise_Delay
  $9E44,$01 Decrease the delay by one.
  $9E45,$04 Jump back to #R$9E44 until the delay is zero.
  $9E49,$0B Add *#R$9B1D to the delay, so that the next move is slower.
  $9E54,$04 Move the dart up by one pixel.
  $9E58,$03 Call #R$A491.
  $9E5B,$01 Restore the pixel counter from the stack.
  $9E5C,$02 Decrease the pixel counter by one and loop back to #R$9E3F until the
. dart reaches the top of its flight.
N $9E5E Small pause.
  $9E5E,$03 Set a delay counter in #REGbc of #N$1770.
@ $9E61 label=SmallPause_Loop
  $9E61,$01 Decrease the delay counter by one.
  $9E62,$04 Jump back to #R$9E61 until the delay counter is zero.
N $9E66 The dart falls, and speeds up as it goes.
  $9E66,$02 Set a counter in #REGb for the #N$10 pixels which the dart moves
. down.
@ $9E68 label=PlayTurn_DartFall_Loop
  $9E68,$01 Stash the pixel counter on the stack.
  $9E69,$05 Jump to #R$9E7C if the dart is more than half of the way down.
  $9E6E,$06 Write #R$9B65 to *#R$9B17.
  $9E74,$06 Write #R$9BF5 to *#R$9B19.
  $9E7A,$02 Jump to #R$9E88.
N $9E7C The dart is close to the board, so use the last frame.
@ $9E7C label=PlayTurn_DartFall_LastFrame
  $9E7C,$06 Write #R$9B95 to *#R$9B17.
  $9E82,$06 Write #R$9C25 to *#R$9B19.
N $9E88 The dart frame has been chosen, so wait and then move the dart.
@ $9E88 label=PlayTurn_DartFall_Move
  $9E88,$04 Fetch the delay from *#R$9B1B.
@ $9E8C label=PlayTurn_DartFall_Delay
  $9E8C,$01 Decrease the delay by one.
  $9E8D,$04 Jump back to #R$9E8C until the delay is zero.
  $9E91,$0C Subtract *#R$9B1D from the delay, so that the next move is quicker.
  $9E9D,$04 Move the dart down by one pixel.
  $9EA1,$03 Call #R$A491.
  $9EA4,$01 Restore the pixel counter from the stack.
  $9EA5,$02 Decrease the pixel counter by one and loop back to #R$9E68 until the
. dart reaches the board.
N $9EA7 #HTML(#AUDIO0(opponent-dart.wav)(#INCLUDE(OpponentDart)))
  $9EA7,$03 Call #R$A8EA.
N $9EAA Find the backup buffer for this dart.
  $9EAA,$03 Point #REGhl at #R$9C55.
  $9EAD,$03 Set the length of a backup buffer in #REGde.
  $9EB0,$03 Fetch the number of this dart from *#R$9B0F.
  $9EB3,$01 Decrease it by one, so that the first dart is zero.
@ $9EB4 label=PlayTurn_FindBackup_Loop
  $9EB4,$02 Jump to #R$9EBA when the buffer has been found.
  $9EB6,$01 Move on to the next buffer.
  $9EB7,$01 Decrease the dart number by one.
  $9EB8,$02 Jump back to #R$9EB4.
N $9EBA Save the part of the board which the dart is about to cover up, so that
. the dart can be taken out later.
@ $9EBA label=PlayTurn_BackupBoard
  $9EBA,$04 Fetch the dart co-ordinates from *#R$9AC5.
  $9EBE,$01 The dart is drawn one column to the left of its co-ordinates.
  $9EBF,$04 Write the dart co-ordinates to the backup buffer.
  $9EC3,$02 Only the lower three rows of the dart's area need to be saved.
  $9EC5,$03 Call #R$A4AB.
N $9EC8 Stick the dart in the board.
  $9EC8,$02 Set a counter in #REGb for the five rows of the dart's area.
  $9ECA,$04 Fetch the dart co-ordinates from *#R$9AC5.
  $9ECE,$03 Point #REGhl at #R$7800.
  $9ED1,$03 Call #R$A774.
N $9ED4 Work out how far the dart is from the centre of the board, starting with
. the horizontal distance.
  $9ED4,$07 Convert the dart column (*#R$9AC5) to pixels.
  $9EDB,$04 Add the fine position from *#R$9B10.
  $9EDF,$05 Subtract the centre of the board (#N$A0), and correct for the
. position of the dart's point within the graphic.
  $9EE4,$03 Write the result to *#R$9B28.
  $9EE7,$03 Store the horizontal distance in #REGde.
N $9EEA Then do the same for the vertical distance.
  $9EEA,$09 Convert the row of the dart's point (three rows below *#R$9AC6) to
. pixels.
  $9EF3,$05 Add the fine position from *#R$9B11.
  $9EF8,$03 Turn the position upside down, so that it increases towards the top
. of the screen.
  $9EFB,$05 Subtract the centre of the board (#N$60), and correct for the
. position of the dart's point within the graphic.
  $9F00,$03 Write the result to *#R$9B29.
  $9F03,$03 Store the vertical distance, multiplied by #N($0100), in #REGhl.
N $9F06 Which quarter of the board did the dart land in?
  $9F06,$05 Jump to #R$9F18 if the dart is to the right of the centre.
  $9F0B,$03 Make the horizontal distance positive.
  $9F0E,$05 Jump to #R$9F27 if the dart is above the centre.
  $9F13,$03 Make the vertical distance positive.
  $9F16,$02 Jump to #R$9F2C.
N $9F18 The dart landed in the right half of the board.
@ $9F18 label=FindQuadrant_RightHalf
  $9F18,$05 Jump to #R$9F22 if the dart is above the centre.
  $9F1D,$03 Make the vertical distance positive.
  $9F20,$02 Jump to #R$9F31.
N $9F22 Use the numbers from the top right quarter.
@ $9F22 label=FindQuadrant_TopRight
  $9F22,$03 Point #REGbc at #R$9AEC.
  $9F25,$02 Jump to #R$9F34.
N $9F27 Use the numbers from the top left quarter.
@ $9F27 label=FindQuadrant_TopLeft
  $9F27,$03 Point #REGbc at #R$9AF2.
  $9F2A,$02 Jump to #R$9F34.
N $9F2C Use the numbers from the bottom left quarter.
@ $9F2C label=FindQuadrant_BottomLeft
  $9F2C,$03 Point #REGbc at #R$9AF8.
  $9F2F,$02 Jump to #R$9F34.
N $9F31 Use the numbers from the bottom right quarter.
@ $9F31 label=FindQuadrant_BottomRight
  $9F31,$03 Point #REGbc at #R$9AFE.
N $9F34 Now find the angle of the dart from the centre, by dividing the vertical
. distance by the horizontal distance.
@ $9F34 label=FindAngle
  $9F34,$04 Write the quarter pointer to *#R$9ABD.
  $9F38,$04 Jump to #R$9F41 if the dart isn't directly above or below the
. centre.
  $9F3C,$03 Use the steepest slope in the table (#N$0646), as it isn't possible
. to divide by zero.
  $9F3F,$02 Jump to #R$9F4A.
N $9F41 Divide by counting how many times the horizontal distance can be
. subtracted.
@ $9F41 label=FindAngle_Divide
  $9F41,$03 Set the result in #REGbc to #N($0000,$04,$04).
@ $9F44 label=FindAngle_Divide_Loop
  $9F44,$02 Subtract the horizontal distance from the vertical distance.
  $9F46,$01 Increment the result by one.
  $9F47,$02 Jump back to #R$9F44 until there's nothing left to subtract from.
  $9F49,$01 Take off the last subtraction, as it went too far.
N $9F4A Compare the slope with the edge of each number in the quarter.
@ $9F4A label=FindNumber
  $9F4A,$02 Copy the slope into #REGhl.
  $9F4C,$01 Start from the first number in #REGa.
  $9F4D,$03 Point #REGde at #R$9AE0.
@ $9F50 label=FindNumber_Loop
  $9F50,$06 Fetch the slope at the edge of this number into #REGbc.
  $9F56,$06 Jump to #R$9F5F if the dart is within this number.
  $9F5C,$01 Move on to the next number.
  $9F5D,$02 Jump back to #R$9F50.
N $9F5F The position in the list of numbers is now in #REGa.
@ $9F5F label=FindNumber_Found
  $9F5F,$08 Fetch the number from the list for this quarter (*#R$9ABD).
  $9F67,$03 Write the number to *#R$AF49 as the score for this dart.
  $9F6A,$03 Write the number to *#R$9B2E.
  $9F6D,$04 Write #N$00 to *#R$AF4A.
N $9F71 Next find how far the dart is from the centre, as this decides between a
. single, double and treble. The distances are squared and added together, so
. there's no need for a square root.
  $9F71,$03 Fetch the horizontal distance from *#R$9B28.
  $9F74,$04 Jump to #R$9F7A if it's already positive.
  $9F78,$02 Make the horizontal distance positive.
@ $9F7A label=FindDistance_SquareHorizontal
  $9F7A,$03 Copy the horizontal distance into #REGde.
  $9F7D,$03 Set the result in #REGhl to #N($0000,$04,$04).
@ $9F80 label=FindDistance_SquareHorizontal_Loop
  $9F80,$03 Jump to #R$9F87 once the distance has been multiplied by itself.
  $9F83,$01 Add the distance to the result.
  $9F84,$01 Decrease the multiplication counter by one.
  $9F85,$02 Jump back to #R$9F80.
N $9F87 The horizontal distance has been squared, so move on to the vertical
. distance.
@ $9F87 label=FindDistance_Vertical
  $9F87,$01 Stash the squared horizontal distance on the stack.
  $9F88,$03 Fetch the vertical distance from *#R$9B29.
  $9F8B,$04 Jump to #R$9F91 if it's already positive.
  $9F8F,$02 Make the vertical distance positive.
@ $9F91 label=FindDistance_SquareVertical
  $9F91,$03 Copy the vertical distance into #REGde.
  $9F94,$03 Set the result in #REGhl to #N($0000,$04,$04).
@ $9F97 label=FindDistance_SquareVertical_Loop
  $9F97,$03 Jump to #R$9F9E once the distance has been multiplied by itself.
  $9F9A,$01 Add the distance to the result.
  $9F9B,$01 Decrease the multiplication counter by one.
  $9F9C,$02 Jump back to #R$9F97.
N $9F9E Both distances have been squared, so add them together and check each
. ring from the centre outwards.
@ $9F9E label=CheckRings
  $9F9E,$01 Move the squared vertical distance into #REGde.
  $9F9F,$01 Restore the squared horizontal distance from the stack.
  $9FA0,$01 Add the two together.
  $9FA1,$09 Jump to #R$9FB9 if the dart missed the bullseye.
N $9FAA The dart landed in the bullseye.
  $9FAA,$02 Set the score to #N$32.
  $9FAC,$03 Write the score to *#R$AF49.
  $9FAF,$03 Write it to *#R$9B2E too.
  $9FB2,$05 Write #N$01 to *#R$9B05.
  $9FB7,$02 Jump to #R$A010.
N $9FB9 Check the ring around the bullseye.
@ $9FB9 label=CheckRings_OuterBull
  $9FB9,$09 Jump to #R$9FCC if the dart missed the outer bull.
  $9FC2,$02 Set the score to #N$19.
  $9FC4,$03 Write the score to *#R$AF49.
  $9FC7,$03 Write it to *#R$9B2E too.
  $9FCA,$02 Jump to #R$A010.
N $9FCC Check the treble ring.
@ $9FCC label=CheckRings_Treble
  $9FCC,$09 Jump to #R$A010 if the dart landed inside of the treble ring, as the
. score is just a single.
  $9FD5,$09 Jump to #R$9FE9 if the dart landed outside of the treble ring.
  $9FDE,$09 Multiply *#R$AF49 by three.
  $9FE7,$02 Jump to #R$A010.
N $9FE9 Check the double ring.
@ $9FE9 label=CheckRings_Double
  $9FE9,$09 Jump to #R$A010 if the dart landed inside of the double ring, as the
. score is just a single.
  $9FF2,$09 Jump to #R$A009 if the dart missed the scoring area.
  $9FFB,$07 Multiply *#R$AF49 by two.
  $A002,$05 Write #N$01 to *#R$9B04.
  $A007,$02 Jump to #R$A010.
N $A009 The dart landed outside of the double ring, so it doesn't score
. anything.
@ $A009 label=CheckRings_Missed
  $A009,$07 Write #N$00 to; #LIST { *#R$AF49 } { *#R$9B2E } LIST#
N $A010 The dart has been scored. What happens next depends on the game which is
. being played.
@ $A010 label=HandleDartScore
  $A010,$06 Jump to #R$A046 if the player isn't playing "Around The Clock".
N $A016 Only the number matters in "Around The Clock", so doubles and trebles
. count too.
  $A016,$03 Call #R$A434.
  $A019,$04 Fetch the number which was hit from *#R$9B2E.
  $A01D,$03 Fetch the target from *#R$9B2D.
  $A020,$04 Jump to #R$A0B9 if the dart missed the target.
  $A024,$04 Move on to the next target.
N $A028 Clear the old target from the screen.
  $A028,$03 Call #R$964C.
B $A02B,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A02E,$05 "#STR#(#PC,$04,$05)".
L $A02B,$08,$03
B $A043,$01 Terminator.
  $A044,$02 Jump to #R$A0B9.
N $A046 Take the score away from the player's total.
@ $A046 label=UpdateTotal
  $A046,$04 Fetch the score for this dart from *#R$AF49.
  $A04A,$0B Add it to *#R$9AAD too.
  $A055,$06 Jump to #R$A06B if this is a single player game.
  $A05B,$06 Jump to #R$A066 if player one is throwing.
  $A061,$03 Fetch *#R$9AB0.
  $A064,$02 Jump to #R$A06E.
N $A066 Player one is throwing.
@ $A066 label=UpdateTotal_PlayerOne
  $A066,$03 Fetch *#R$9AB2.
  $A069,$02 Jump to #R$A06E.
N $A06B This is a single player game.
@ $A06B label=UpdateTotal_SinglePlayer
  $A06B,$03 Fetch *#R$9B1F.
N $A06E The total is in #REGhl for all types of game from here.
@ $A06E label=UpdateTotal_Subtract
  $A06E,$02 Subtract the score from the total.
  $A070,$03 Jump to #R$A0D6 if the player scored too many.
  $A073,$03 Jump to #R$A08F if there's still some left to score.
N $A076 The total is exactly zero, but the player also needs to finish on a
. double or the bullseye.
  $A076,$07 Jump to #R$A087 if the dart landed in a double.
  $A07D,$07 Jump to #R$A087 if the dart landed in the bullseye.
  $A084,$03 Jump to #R$A0D6.
N $A087 The player has won the leg!
@ $A087 label=UpdateTotal_LegWon
  $A087,$05 Write #N$01 to *#R$9B06.
  $A08C,$03 Jump to #R$A103.
N $A08F It isn't possible to finish from a total of one, so that counts as going
. bust too.
@ $A08F label=UpdateTotal_Store
  $A08F,$06 Jump to #R$A0D6 if the total is now one.
  $A095,$06 Jump to #R$A0AB if this is a single player game.
  $A09B,$06 Jump to #R$A0A6 if player one is throwing.
  $A0A1,$03 Write the new total to *#R$9AB0.
  $A0A4,$02 Jump to #R$A0AE.
N $A0A6 Player one is throwing.
@ $A0A6 label=UpdateTotal_StorePlayerOne
  $A0A6,$03 Write the new total to *#R$9AB2.
  $A0A9,$02 Jump to #R$A0AE.
N $A0AB This is a single player game.
@ $A0AB label=UpdateTotal_StoreSinglePlayer
  $A0AB,$03 Write the new total to *#R$9B1F.
N $A0AE The total is up to date, so write the score for this dart on the
. scoreboard.
@ $A0AE label=PrintDartScore
  $A0AE,$03 Call #R$AE17.
  $A0B1,$08 Move the scoreboard position (*#R$AF5D) down two rows, ready for the
. next dart.
N $A0B9 Get ready for the next dart.
@ $A0B9 label=NextDart
  $A0B9,$03 Call #R$B77A.
  $A0BC,$06 Write #N$0810 to *#R$9AC3 to put the hand back at its starting
. position.
  $A0C2,$03 Call #R$A461.
  $A0C5,$07 Jump back to #R$9D42 if the player is playing "Around The Clock".
  $A0CC,$07 Jump to #R$A103 if all three darts have been thrown.
  $A0D3,$03 Jump to #R$A37A.

c $A0D6 Handler: Bust
@ $A0D6 label=Handler_Bust
D $A0D6 The player has scored more than was left, left a total of one, or hasn't
. finished on a double. The total goes back to what it was at the start of the
. turn.
  $A0D6,$03 Call #R$964C.
B $A0D9,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A0DC,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(bust)
B $A0E2,$01 Terminator.
  $A0E3,$04 Increment *#R$9AA8 by one.
  $A0E7,$03 Fetch the total from the start of the turn (*#R$9B33).
  $A0EA,$06 Jump to #R$A100 if this is a single player game.
  $A0F0,$06 Jump to #R$A0FB if player one is throwing.
N $A0F6 Put back player two's total.
  $A0F6,$03 Write the total to *#R$9AB0.
  $A0F9,$02 Jump to #R$A103.
N $A0FB Put back player one's total.
@ $A0FB label=Bust_Update1Up_Total
  $A0FB,$03 Write the total to *#R$9AB2.
  $A0FE,$02 Jump to #R$A103.
N $A100 Put back the total for a single player game.
@ $A100 label=Bust_UpdateSingleUp_Total
  $A100,$03 Write the total to *#R$9B1F.
N $A103 The turn is over, whether or not the player went bust.
@ $A103 label=TurnOver
  $A103,$06 Write #N$0810 to *#R$9AC3 to put the hand back at its starting
. position.
  $A109,$06 Jump to #R$A11F if this is a single player game.
  $A10F,$06 Jump to #R$A11A if player one was throwing.
  $A115,$03 Fetch *#R$9AB0.
  $A118,$02 Jump to #R$A122.
N $A11A Player one was throwing.
@ $A11A label=TurnOver_PlayerOne
  $A11A,$03 Fetch *#R$9AB2.
  $A11D,$02 Jump to #R$A122.
N $A11F This is a single player game.
@ $A11F label=TurnOver_SinglePlayer
  $A11F,$03 Fetch *#R$9B1F.
N $A122 Write the remaining total at the bottom of the scoreboard.
@ $A122 label=TurnOver_PrintTotal
  $A122,$03 Write the total to *#R$AF49.
  $A125,$06 Write #N$0C01 to *#R$AF5D.
  $A12B,$03 Call #R$AE17.
N $A12E Did the player score the maximum?
  $A12E,$07 Jump to #R$A13E if *#R$9AAD isn't #N$B4.
  $A135,$06 Jump to #R$A13E if the player went bust.
N $A13B ONE HUNDRED AND EIGHTY!
N $A13B #HTML(#AUDIO0(speech.wav)(#INCLUDE(Speech)))
  $A13B,$03 Call #R$CA7C.
@ $A13E label=TurnOver_Next
  $A13E,$07 Write #N$00 to; #LIST { *#R$9AAD } { *#R$9AA8 } LIST#
  $A145,$06 Jump to #R$A165 if the player has won the leg.
  $A14B,$03 Call #R$AE04.
  $A14E,$06 Jump to #R$A15C if this is a single player game.
  $A154,$03 Call #R$AAA8.
  $A157,$03 Call #R$A7F8.
  $A15A,$02 Jump to #R$A165.

c $A15C Messaging: You Win!
@ $A15C label=Messaging_YouWin
N $A15C The computer opponent takes a turn.
  $A15C,$03 Call #R$A7F8.
N $A15F Play the main tune while the opponent is throwing (128K Spectrum only).
N $A15F #HTML(#MUSIC($00,$0900)(main-tune))
  $A15F,$03 Call #R$CBC8.
  $A162,$03 Call #R$AB2E.
N $A165 Start again from the first dart.
@ $A165 label=StartNextTurn
  $A165,$04 Write #N$00 to *#R$9B0F.
  $A169,$07 Jump to #R$A272 if the leg hasn't been won yet.
  $A170,$03 Call #R$A7F8.
  $A173,$03 Set the co-ordinates in #REGhl to #N$0F/ #N$01.
  $A176,$03 Set the block dimensions in #REGbc to #N$08/ #N$06.
  $A179,$05 Call #R$B5A6 with #COLOUR$00.
  $A17E,$03 Call #R$964C.
B $A181,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A184,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(great)
B $A18A,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A18D,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(shot)
B $A193,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A196,$06 "#STR#(#PC,$04,$06)".
B $A19C,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A19F,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$05)))(you)
B $A1A5,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A1A8,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(win)
B $A1AE,$01 Terminator.
N $A1AF Play the winning tune (128K Spectrum only).
N $A1AF #HTML(#MUSIC($01,$0180)(winning-tune))
  $A1AF,$05 Call #R$CB1E with #REGa=#N$01.
  $A1B4,$06 Jump to #R$A1F5 if this is a single player game.
N $A1BA Show which player has won.
  $A1BA,$03 Call #R$964C.
B $A1BD,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A1C0,$01 "#STR#(#PC,$04,$01)".
B $A1C1,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A1C4,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(player)
B $A1CA,$01 Terminator.
  $A1CB,$06 Jump to #R$A1DE if player one was throwing.
  $A1D1,$03 Call #R$964C.
B $A1D4,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A1D7,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(two!)
B $A1DB,$01 Terminator.
  $A1DC,$02 Jump to #R$A1E9.
N $A1DE Player one has won.
@ $A1DE label=YouWin_PlayerOne
  $A1DE,$03 Call #R$964C.
B $A1E1,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A1E4,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(one!)
B $A1E8,$01 Terminator.
N $A1E9 Leave the message on the screen for a while, then go back to the main
. menu.
@ $A1E9 label=YouWin_ReturnToMenu
  $A1E9,$09 Call #R$AE04 three times.
  $A1F2,$03 Jump to #R$933F.
N $A1F5 In a single player game, move on to the next round of the tournament.
@ $A1F5 label=YouWin_SinglePlayer
  $A1F5,$03 Call #R$AE04.
  $A1F8,$03 Fetch the round from *#R$9AB4.
  $A1FB,$05 Jump to #R$AA5A if this was the quarter finals.
  $A200,$05 Jump to #R$AA7B if this was the semi finals.
N $A205 The player has won the final, and with it the whole tournament!
  $A205,$03 Call #R$964C.
B $A208,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $A20A,$02 INK: #INK(#PEEK(#PC+$01)).
B $A20C,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $A20E,$01 #R$97D5(CLEAR SCREEN).
B $A20F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A212,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$12)))(beat-jammy-jim)
B $A224,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A227,$0E #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0E)))(in-the-final)
B $A235,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A238,$13 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$13)))(should-take-up)
B $A24B,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A24E,$17 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$17)))(professionally)
B $A265,$01 Terminator.
  $A266,$09 Call #R$AE04 three times.
  $A26F,$03 Jump to #R$933F.

c $A272 Next Turn
@ $A272 label=NextTurn
D $A272 Draws the board again for the next turn, then moves the hand on each
. pass through the loop at #R$9D53.
  $A272,$07 Jump to #R$933F if the opponent has won.
  $A279,$03 Call #R$A7A5.
  $A27C,$03 Call #R$A3A4.
N $A27F Write the player's total at the top of the scoreboard.
  $A27F,$06 Write #N$0201 to *#R$AF5D.
  $A285,$06 Jump to #R$A29B if this is a single player game.
  $A28B,$06 Jump to #R$A296 if player one is throwing.
  $A291,$03 Fetch *#R$9AB0.
  $A294,$02 Jump to #R$A29E.
N $A296 Player one is throwing.
@ $A296 label=NextTurn_PlayerOne
  $A296,$03 Fetch *#R$9AB2.
  $A299,$02 Jump to #R$A29E.
N $A29B This is a single player game.
@ $A29B label=NextTurn_SinglePlayer
  $A29B,$03 Fetch *#R$9B1F.
N $A29E Keep a copy of the total in case the player goes bust.
@ $A29E label=NextTurn_PrintTotal
  $A29E,$06 Write the total to; #LIST { *#R$AF49 } { *#R$9B33 } LIST#
  $A2A4,$03 Call #R$AE17.
  $A2A7,$06 Write #N$0501 to *#R$AF5D.
N $A2AD Change the direction of the hand if the player is pressing a key. It
. keeps moving in the same direction otherwise.
@ $A2AD label=MoveHand
  $A2AD,$03 Point #REGhl at #R$9AB6.
  $A2B0,$03 Fetch the controls from *#R$F821.
  $A2B3,$04 Jump to #R$A2B9 if left isn't being pressed.
  $A2B7,$02 Set the direction to #N$01.
@ $A2B9 label=MoveHand_CheckRight
  $A2B9,$04 Jump to #R$A2BF if right isn't being pressed.
  $A2BD,$02 Set the direction to #N$00.
@ $A2BF label=MoveHand_CheckUp
  $A2BF,$04 Jump to #R$A2C5 if up isn't being pressed.
  $A2C3,$02 Set the direction to #N$03.
@ $A2C5 label=MoveHand_CheckDown
  $A2C5,$04 Jump to #R$A2CB if down isn't being pressed.
  $A2C9,$02 Set the direction to #N$02.
N $A2CB Directions #N$01 and #N$03 both move the hand to the left.
@ $A2CB label=MoveHand_Left
  $A2CB,$03 Fetch the direction from *#R$9AB6.
  $A2CE,$04 Jump to #R$A2D8 if it's #N$01.
  $A2D2,$04 Jump to #R$A2D8 if it's #N$03.
  $A2D6,$02 Jump to #R$A2F7.
N $A2D8 Move the hand to the left, unless it's already at the edge of the board.
@ $A2D8 label=MoveHand_Left_Move
  $A2D8,$07 Jump to #R$A2F7 if the hand is in column #N$08.
N $A2DF Self-modifying code.
  $A2DF,$06 Write *#R$9B26 to the subtraction at *#R$A2E8(#N$A2E9).
  $A2E5,$03 Fetch the fine position from *#R$9B10.
  $A2E8,$02 Subtract the hand speed.
  $A2EA,$04 Jump to #R$A2F4 if the hand is still in the same column.
  $A2EE,$04 Move the hand left by one column.
  $A2F2,$02 Bring the fine position back into range.
@ $A2F4 label=MoveHand_Left_Store
  $A2F4,$03 Write the new fine position to *#R$9B10.
N $A2F7 Directions #N$00 and #N$02 both move the hand to the right.
@ $A2F7 label=MoveHand_Right
  $A2F7,$03 Fetch the direction from *#R$9AB6.
  $A2FA,$04 Jump to #R$A304 if it's #N$00.
  $A2FE,$04 Jump to #R$A304 if it's #N$02.
  $A302,$02 Jump to #R$A323.
N $A304 Move the hand to the right, unless it's already at the edge of the
. board.
@ $A304 label=MoveHand_Right_Move
  $A304,$07 Jump to #R$A323 if the hand is in column #N$1D.
N $A30B Self-modifying code.
  $A30B,$06 Write *#R$9B26 to the addition at *#R$A314(#N$A315).
  $A311,$03 Fetch the fine position from *#R$9B10.
  $A314,$02 Add the hand speed.
  $A316,$04 Jump to #R$A320 if the hand is still in the same column.
  $A31A,$02 Bring the fine position back into range.
  $A31C,$04 Move the hand right by one column.
@ $A320 label=MoveHand_Right_Store
  $A320,$03 Write the new fine position to *#R$9B10.
N $A323 Directions #N$00 and #N$03 both move the hand up.
@ $A323 label=MoveHand_Up
  $A323,$03 Fetch the direction from *#R$9AB6.
  $A326,$04 Jump to #R$A330 if it's #N$00.
  $A32A,$04 Jump to #R$A330 if it's #N$03.
  $A32E,$02 Jump to #R$A34E.
N $A330 Move the hand up, unless it's already at the top of the screen.
@ $A330 label=MoveHand_Up_Move
  $A330,$06 Jump to #R$A34E if the hand is in row #N$00.
N $A336 Self-modifying code.
  $A336,$06 Write *#R$9B27 to the subtraction at *#R$A33F(#N$A340).
  $A33C,$03 Fetch the fine position from *#R$9B11.
  $A33F,$02 Subtract the hand speed.
  $A341,$04 Jump to #R$A34B if the hand is still in the same row.
  $A345,$04 Move the hand up by one row.
  $A349,$02 Bring the fine position back into range.
@ $A34B label=MoveHand_Up_Store
  $A34B,$03 Write the new fine position to *#R$9B11.
N $A34E Directions #N$01 and #N$02 both move the hand down.
@ $A34E label=MoveHand_Down
  $A34E,$03 Fetch the direction from *#R$9AB6.
  $A351,$04 Jump to #R$A35B if it's #N$01.
  $A355,$04 Jump to #R$A35B if it's #N$02.
  $A359,$02 Jump to #R$A37A.
N $A35B Move the hand down, unless it's already at the bottom of the screen.
@ $A35B label=MoveHand_Down_Move
  $A35B,$07 Jump to #R$A37A if the hand is in row #N$17.
N $A362 Self-modifying code.
  $A362,$06 Write *#R$9B27 to the addition at *#R$A36B(#N$A36C).
  $A368,$03 Fetch the fine position from *#R$9B11.
  $A36B,$02 Add the hand speed.
  $A36D,$04 Jump to #R$A377 if the hand is still in the same row.
  $A371,$02 Bring the fine position back into range.
  $A373,$04 Move the hand down by one row.
@ $A377 label=MoveHand_Down_Store
  $A377,$03 Write the new fine position to *#R$9B11.
N $A37A The hand is in its new position, so draw it and go around the loop
. again.
@ $A37A label=MoveHand_Draw
  $A37A,$03 Call #R$A461.
  $A37D,$03 Jump to #R$9D53.

c $A380 Messaging: Around The Clock Timer
@ $A380 label=Messaging_AroundTheClock_Timer
N $A380 Print the current timer value.
  $A380,$03 Call #R$964C.
B $A383,$02 INK: #INK(#PEEK(#PC+$01)).
B $A385,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $A387,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $A389,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $A38C label=AroundTheClock_Timer
T $A38C,$02 "#STR#(#PC,$04,$02)".
B $A38E,$01 Terminator.
N $A38F #HTML(#AUDIO0(menu.wav)(#INCLUDE(Menu)))
N $A38F Note; this is identical to #R$9942.
  $A38F,$02 Set initial speaker state in #REGc to OFF.
  $A391,$02 Set the repeat loop counter in #REGb to #N$3C.
@ $A393 label=AroundTheClock_Timer_OuterLoop
  $A393,$03 Set the delay loop in #REGhl to #N($000A,$04,$04).
@ $A396 label=AroundTheClock_Timer_DelayLoop
  $A396,$01 Decrease the delay loop by one.
  $A397,$04 Jump back to #R$A396 until the delay loop is zero.
  $A39B,$01 Load the current speaker state into #REGa.
  $A39C,$02,b$01 Flip the speaker bit.
  $A39E,$01 Store the result back to #REGc.
M $A39B,$04 Flip the current speaker state.
  $A39F,$02 Send it to the speaker.
  $A3A1,$02 Decrease the repeat loop counter by one and loop back to #R$A393
. until the repeat loop counter is zero.
  $A3A3,$01 Return.

c $A3A4 Draw Current Opponent
@ $A3A4 label=DrawCurrentOpponent
N $A3A4 Handles drawing the opponent image on the game screen.
. #PUSHS #POKES$9AAB,$84;$9AAC,$B9
. #SIM(start=$A7A5,stop=$A7D0)#SIM(start=$A3AD,stop=$A3C2)
. #UDGTABLE(default)
.   { #SCR$02(draw-current-opponent) }
. UDGTABLE# #POPS
  $A3A4,$06 Jump to #R$A3C3 if *#R$9AB7 is not zero.
  $A3AA,$03 Call #R$AC9D.
N $A3AD Set up the opponent image area block positioning and attributes.
  $A3AD,$03 Set the X/ Y co-ordinates in #REGhl (#N$01/ #N$01).
  $A3B0,$03 Set the height and width in #REGbc (#N$03/ #N$06).
  $A3B3,$02 The colour: #COLOUR$46.
  $A3B5,$03 Call #R$B5A6.
N $A3B8 Display the opponents image.
  $A3B8,$04 Load *#R$9AAB into #REGbc.
  $A3BC,$03 Set the X/ Y co-ordinates in #REGde (#N$0F/ #N$01).
  $A3BF,$03 Call #R$B742.
  $A3C2,$01 Return.

c $A3C3 Messaging: Print Player Current Total
@ $A3C3 label=Messaging_PrintPlayerCurrentTotal
D $A3C3 In a two player game this area shows the name and total of the player
. who is waiting for their turn.
  $A3C3,$03 Call #R$964C.
B $A3C6,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A3C9,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(player)
B $A3CF,$01 Terminator.
N $A3D0 Who is currently playing?
  $A3D0,$06 Jump to #R$A3F3 if player one is throwing.
N $A3D6 Player two is throwing, so show the total for player one.
  $A3D6,$03 Call #R$964C.
B $A3D9,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A3DC,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$03)))(one)
B $A3DF,$01 Terminator.
  $A3E0,$03 Fetch *#R$9AB2.
  $A3E3,$03 Point #REGde at #R$ACF6.
  $A3E6,$03 Call #R$AEF0.
  $A3E9,$06 Call #R$A410 with #REGhl pointing to #R$ACF6.
  $A3EF,$03 Call #R$AC9D.
  $A3F2,$01 Return.
N $A3F3 Player one is throwing, so show the total for player two.
@ $A3F3 label=PrintPlayerTwo_CurrentTotal
  $A3F3,$03 Call #R$964C.
B $A3F6,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A3F9,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$03)))(two)
B $A3FC,$01 Terminator.
  $A3FD,$03 Fetch *#R$9AB0.
  $A400,$03 Point #REGde at #R$ACF6.
  $A403,$03 Call #R$AEF0.
  $A406,$06 Call #R$A410 with #REGhl pointing to #R$ACF6.
  $A40C,$03 Call #R$AC9D.
  $A40F,$01 Return.
N $A410 Convert the total to a printable string.
@ $A410 label=ConvertCurrentTotal
  $A410,$02 Set a counter in #REGb for the three digits of the total.
@ $A412 label=ConvertCurrentTotal_Loop
  $A412,$05 Jump to #R$A41A if this digit is an ASCII space, as it's already
. printable.
  $A417,$03 Convert the digit to ASCII and write it back.
@ $A41A label=ConvertCurrentTotal_Next
  $A41A,$01 Move on to the next digit.
  $A41B,$02 Decrease the digit counter by one and loop back to #R$A412 until all
. three digits have been converted.
  $A41D,$01 Return.

c $A41E Print Around The Clock Target
@ $A41E label=Print_AroundTheClock_Target
  $A41E,$05 Return if there are no targets left (*#R$9B2D is zero).
  $A423,$03 Write the target to *#R$AF49.
  $A426,$04 Write #N$00 to *#R$AF4A.
  $A42A,$06 Write #N$0500 to *#R$AF5D.
  $A430,$03 Call #R$AE17.
  $A433,$01 Return.

c $A434 Remove Dart
@ $A434 label=RemoveDart
D $A434 Takes the last dart back out of the board after a short pause, for
. "Around The Clock". It has to be taken out of both the screen and the copy of
. the board at #R$6000.
  $A434,$03 Set a delay counter in #REGbc of #N$FFFF.
@ $A437 label=RemoveDart_Delay
  $A437,$01 Decrease the delay counter by one.
  $A438,$04 Jump back to #R$A437 until the delay counter is zero.
N $A43C Self-modifying code. Make #R$A4D4 draw to the screen.
  $A43C,$06 Write #R$A8AE to *#R$A4F1(#N$A4F2).
  $A442,$07 Fetch the dart co-ordinates from #R$9CE9.
  $A449,$02 Only the lower three rows of the dart's area were saved.
  $A44B,$03 Call #R$A4D4.
N $A44E Self-modifying code. Make #R$A4D4 draw to the copy of the board again.
  $A44E,$06 Write #R$A8BD to *#R$A4F1(#N$A4F2).
  $A454,$07 Fetch the dart co-ordinates from #R$9CE9.
  $A45B,$02 Only the lower three rows of the dart's area were saved.
  $A45D,$03 Call #R$A4D4.
  $A460,$01 Return.

c $A461 Handler: Floating Hand
@ $A461 label=Handler_FloatingHand
D $A461 Draws the hand at its current position. This is all done in a buffer
. first, to stop the hand from flickering.
  $A461,$03 Call #R$A50E.
N $A464 Cut the shape of the hand out of the background using its mask.
  $A464,$03 Fetch the mask pointer from *#R$9B15.
  $A467,$03 Call #R$A58F.
N $A46A Self-modifying code. The mask needs set pixels to be moved in at the
. edge.
  $A46A,$05 #HTML(Write <code>SCF</code> (#N$37) to *#R$A61D.)
  $A46F,$03 Call #R$A613.
  $A472,$03 Call #R$A5E1.
  $A475,$03 Call #R$A652.
N $A478 Now draw the hand into the space which has been left.
  $A478,$03 Fetch the graphic pointer from *#R$9B13.
  $A47B,$03 Call #R$A58F.
N $A47E Self-modifying code. The graphic needs blank pixels to be moved in at
. the edge.
  $A47E,$05 #HTML(Write <code>AND A</code> (#N$A7) to *#R$A61D.)
  $A483,$03 Call #R$A613.
  $A486,$03 Call #R$A5E1.
  $A489,$03 Call #R$A69C.
N $A48C Copy the finished hand to the screen just after the interrupt.
  $A48C,$01 Halt operation (suspend CPU until the next interrupt).
  $A48D,$03 Call #R$A6E6.
  $A490,$01 Return.

c $A491 Handler: Dart In Flight
@ $A491 label=Handler_DartInFlight
D $A491 Draws the dart at its current position, in the same way as #R$A461.
  $A491,$03 Call #R$A532.
N $A494 Cut the shape of the dart out of the background using its mask.
  $A494,$03 Fetch the mask pointer from *#R$9B19.
  $A497,$03 Call #R$A5B2.
  $A49A,$03 Call #R$A682.
N $A49D Now draw the dart into the space which has been left.
  $A49D,$03 Fetch the graphic pointer from *#R$9B17.
  $A4A0,$03 Call #R$A5B2.
  $A4A3,$03 Call #R$A6CC.
N $A4A6 Copy the finished dart to the screen just after the interrupt.
  $A4A6,$01 Halt operation (suspend CPU until the next interrupt).
  $A4A7,$03 Call #R$A73A.
  $A4AA,$01 Return.

c $A4AB Backup Board
@ $A4AB label=BackupBoard
D $A4AB Copies a block of the dart board, three columns wide and three rows
. high, to a backup buffer.
R $A4AB D Y position
R $A4AB E X position
R $A4AB HL Pointer to the backup buffer
  $A4AB,$02 Set a counter in #REGb for the three rows.
@ $A4AD label=BackupBoard_RowLoop
  $A4AD,$03 Stash the row counter, buffer pointer and co-ordinates on the stack.
  $A4B0,$03 Call #R$A4BE.
  $A4B3,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A4B5,$04 Move the buffer pointer on by one row (#N($0018,$04,$04) bytes).
  $A4B9,$01 Move down one row.
  $A4BA,$01 Restore the row counter from the stack.
  $A4BB,$02 Decrease the row counter by one and loop back to #R$A4AD until the
. whole block has been copied.
  $A4BD,$01 Return.
N $A4BE Copy a single row of the block.
@ $A4BE label=BackupBoard_Row
  $A4BE,$01 Stash the buffer pointer on the stack.
N $A4BF On return from #R$A8BD #REGhl will contain the address in the copy of
. the dart board.
  $A4BF,$03 Call #R$A8BD.
  $A4C2,$03 Get the buffer pointer back from the stack into #REGde.
  $A4C5,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A4C7 label=BackupBoard_LineLoop
  $A4C7,$02 Stash the line counter and the dart board pointer on the stack.
  $A4C9,$05 Copy three bytes from the dart board to the buffer.
  $A4CE,$01 Restore the dart board pointer from the stack.
  $A4CF,$01 Move down one pixel line.
  $A4D0,$01 Restore the line counter from the stack.
  $A4D1,$02 Decrease the line counter by one and loop back to #R$A4C7 until the
. row has been copied.
  $A4D3,$01 Return.

c $A4D4 Restore Board
@ $A4D4 label=RestoreBoard
D $A4D4 Copies a backup buffer back over the dart board to take a dart out of
. it. This is the opposite of #R$A4AB.
R $A4D4 D Y position
R $A4D4 E X position
R $A4D4 HL Pointer to the backup buffer
  $A4D4,$02 Set a counter in #REGb for the three rows.
@ $A4D6 label=RestoreBoard_RowLoop
  $A4D6,$03 Stash the row counter, buffer pointer and co-ordinates on the stack.
  $A4D9,$05 Jump to #R$A4E5 if this row is above the top of the screen. This
. never happens, as nothing is lower than #N$00.
  $A4DE,$04 Jump to #R$A4E5 if this row is below the bottom of the screen.
  $A4E2,$03 Call #R$A4F0.
@ $A4E5 label=RestoreBoard_NextRow
  $A4E5,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A4E7,$04 Move the buffer pointer on by one row.
  $A4EB,$01 Move down one row.
  $A4EC,$01 Restore the row counter from the stack.
  $A4ED,$02 Decrease the row counter by one and loop back to #R$A4D6 until the
. whole block has been copied.
  $A4EF,$01 Return.
N $A4F0 Copy a single row of the block.
@ $A4F0 label=RestoreBoard_Row
  $A4F0,$01 Stash the buffer pointer on the stack.
N $A4F1 Self-modifying code. #R$A434 changes this to #R$A8AE to draw straight to
. the screen.
  $A4F1,$03 Call #R$A8BD.
  $A4F4,$01 Move the destination to #REGde.
  $A4F5,$01 Restore the buffer pointer from the stack.
  $A4F6,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A4F8 label=RestoreBoard_LineLoop
  $A4F8,$02 Stash the line counter and destination on the stack.
  $A4FA,$05 Copy three bytes from the buffer to the destination.
  $A4FF,$01 Restore the destination from the stack.
  $A500,$01 Move down one pixel line.
  $A501,$01 Restore the line counter from the stack.
  $A502,$02 Decrease the line counter by one and loop back to #R$A4F8 until the
. row has been copied.
  $A504,$01 Return.

c $A505 Initialise Hand Speed
@ $A505 label=InitialiseHandSpeed
  $A505,$08 Write #N$02 to; #LIST { *#R$9B26 } { *#R$9B27 } LIST#
  $A50D,$01 Return.

c $A50E Copy Board Behind Hand
@ $A50E label=CopyBoardBehindHand
D $A50E Copies the part of the dart board which is behind the hand to #R$7800.
  $A50E,$04 Fetch the hand co-ordinates from *#R$9AC3.
  $A512,$01 Start from the row above the hand.
  $A513,$03 Point #REGhl at #R$7800.
  $A516,$02 Set a counter in #REGb for the #N$0A rows.
@ $A518 label=CopyBoardBehindHand_Loop
  $A518,$03 Stash the row counter, buffer pointer and co-ordinates on the stack.
  $A51B,$05 Jump to #R$A527 if this row is above the top of the screen. This
. never happens, as nothing is lower than #N$00.
  $A520,$04 Jump to #R$A527 if this row is below the bottom of the screen.
  $A524,$03 Call #R$A556.
@ $A527 label=CopyBoardBehindHand_NextRow
  $A527,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A529,$04 Move the buffer pointer on by one row.
  $A52D,$01 Move down one row.
  $A52E,$01 Restore the row counter from the stack.
  $A52F,$02 Decrease the row counter by one and loop back to #R$A518 until all
. of the rows have been copied.
  $A531,$01 Return.

c $A532 Copy Board Behind Dart
@ $A532 label=CopyBoardBehindDart
D $A532 Copies the part of the dart board which is behind the dart to #R$7800.
  $A532,$04 Fetch the dart co-ordinates from *#R$9AC5.
  $A536,$01 The dart is drawn one column to the left of its co-ordinates.
  $A537,$03 Point #REGhl at #R$7800.
  $A53A,$02 Set a counter in #REGb for the five rows.
@ $A53C label=CopyBoardBehindDart_Loop
  $A53C,$03 Stash the row counter, buffer pointer and co-ordinates on the stack.
  $A53F,$05 Jump to #R$A54B if this row is above the top of the screen. This
. never happens, as nothing is lower than #N$00.
  $A544,$04 Jump to #R$A54B if this row is off the screen. A dart above the top
. of the screen is caught here too, as its row wraps around to a large number.
  $A548,$03 Call #R$A578.
@ $A54B label=CopyBoardBehindDart_NextRow
  $A54B,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A54D,$04 Move the buffer pointer on by one row.
  $A551,$01 Move down one row.
  $A552,$01 Restore the row counter from the stack.
  $A553,$02 Decrease the row counter by one and loop back to #R$A53C until all
. of the rows have been copied.
  $A555,$01 Return.

c $A556 Copy Board Row For Hand
@ $A556 label=CopyBoardRow_Hand
R $A556 D Y position
R $A556 E X position
R $A556 HL Pointer to the buffer
  $A556,$01 Stash the buffer pointer on the stack.
N $A557 On return from #R$A8BD #REGhl will contain the address in the copy of
. the dart board.
  $A557,$03 Call #R$A8BD.
  $A55A,$01 Move the dart board pointer to #REGde.
  $A55B,$01 Restore the buffer pointer from the stack.
  $A55C,$01 Start from the column to the left of the hand.
  $A55D,$01 Swap the pointers so that the copy goes from the board to the
. buffer.
  $A55E,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A560 label=CopyBoardRow_Hand_Loop
  $A560,$02 Stash the line counter and dart board pointer on the stack.
  $A562,$10 Copy #N$08 bytes from the dart board to the buffer.
  $A572,$01 Restore the dart board pointer from the stack.
  $A573,$01 Move down one pixel line.
  $A574,$01 Restore the line counter from the stack.
  $A575,$02 Decrease the line counter by one and loop back to #R$A560 until the
. row has been copied.
  $A577,$01 Return.

c $A578 Copy Board Row For Dart
@ $A578 label=CopyBoardRow_Dart
R $A578 D Y position
R $A578 E X position
R $A578 HL Pointer to the buffer
  $A578,$01 Stash the buffer pointer on the stack.
N $A579 On return from #R$A8BD #REGhl will contain the address in the copy of
. the dart board.
  $A579,$03 Call #R$A8BD.
  $A57C,$03 Get the buffer pointer back from the stack into #REGde.
  $A57F,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A581 label=CopyBoardRow_Dart_Loop
  $A581,$02 Stash the line counter and dart board pointer on the stack.
  $A583,$06 Copy three bytes from the dart board to the buffer.
  $A589,$01 Restore the dart board pointer from the stack.
  $A58A,$01 Move down one pixel line.
  $A58B,$01 Restore the line counter from the stack.
  $A58C,$02 Decrease the line counter by one and loop back to #R$A581 until the
. row has been copied.
  $A58E,$01 Return.

c $A58F Copy Hand To Buffer
@ $A58F label=CopyHandToBuffer
D $A58F Copies a hand graphic or mask to #R$7B00, where it can be moved into
. position.
R $A58F HL Pointer to the graphic or mask
  $A58F,$03 Point #REGde at #R$7B00.
  $A592,$02 Set a counter in #REGa for the #N$38 pixel lines.
@ $A594 label=CopyHandToBuffer_Loop
  $A594,$0E Copy the seven bytes of this line to the buffer.
  $A5A2,$01 Decrease the line counter by one.
  $A5A3,$02 Jump back to #R$A594 until the whole hand has been copied.
N $A5A5 Fill the rest of the buffer with the last byte, which is blank for a
. graphic and solid for a mask.
  $A5A5,$03 Fetch the last byte which was copied.
  $A5A8,$02 Point #REGhl at the rest of the buffer.
  $A5AA,$03 Set the number of bytes left to fill in #REGbc.
  $A5AD,$01 Write the first byte.
  $A5AE,$01 Point #REGde at the byte after it.
  $A5AF,$02 Copy it to the rest of the buffer.
  $A5B1,$01 Return.

c $A5B2 Copy Dart To Buffer
@ $A5B2 label=CopyDartToBuffer
D $A5B2 Copies a dart graphic or mask to #R$7B00, at the height set by #R$9B12.
R $A5B2 HL Pointer to the graphic or mask
N $A5B2 Clear the buffer first. The top left pixel shows whether this is a mask,
. which needs a solid background, or a graphic.
  $A5B2,$02 Test the top left pixel of the graphic.
  $A5B4,$02 Set a solid background in #REGa.
  $A5B6,$01 Stash the graphic pointer on the stack.
  $A5B7,$02 Jump to #R$A5BA if this is a mask.
  $A5B9,$01 Set a blank background in #REGa.
@ $A5BA label=CopyDartToBuffer_Clear
  $A5BA,$03 Point #REGhl at #R$7B00.
  $A5BD,$03 Point #REGde at the byte after it.
  $A5C0,$01 Write the background to the first byte of the buffer.
  $A5C1,$05 Copy it to the rest of the buffer.
N $A5C6 Each pixel line is three bytes wide.
  $A5C6,$03 Point #REGde at #R$7B00.
  $A5C9,$09 Multiply *#R$9B12 by three to find the line where the dart starts.
  $A5D2,$01 Add it to the buffer address.
  $A5D3,$01 Move the buffer pointer to #REGde.
  $A5D4,$01 Restore the graphic pointer from the stack.
  $A5D5,$02 Set a counter in #REGa for the #N$10 pixel lines.
@ $A5D7 label=CopyDartToBuffer_Loop
  $A5D7,$06 Copy the three bytes of this line to the buffer.
  $A5DD,$01 Decrease the line counter by one.
  $A5DE,$02 Jump back to #R$A5D7 until the whole dart has been copied.
  $A5E0,$01 Return.

c $A5E1 Move Hand Down
@ $A5E1 label=MoveHandDown
D $A5E1 Moves the hand down within its buffer by the number of pixels in
. #R$9B11.
  $A5E1,$05 Return if the hand doesn't need to be moved.
  $A5E6,$05 Keep the first byte of the buffer in the shadow #REGaf register, to
. fill the gap at the top with.
  $A5EB,$03 Point #REGde at the last byte of the hand (#R$7C87).
  $A5EE,$01 Get the number of pixels back again.
  $A5EF,$02 Copy the pointer into #REGhl.
  $A5F1,$06 Multiply the number of pixels by seven, as each line is seven bytes
. wide.
  $A5F7,$03 Add it to the pointer to find where the last byte needs to go.
  $A5FA,$01 Swap the pointers, ready for the copy.
  $A5FB,$05 Move the hand down, starting from the last byte so that it doesn't
. overwrite itself.
N $A600 Fill in the gap which is left at the top.
  $A600,$04 Set a counter in #REGb for the number of lines in the gap.
  $A604,$01 Get the fill byte back again.
  $A605,$03 Point #REGhl at #R$7B00.
@ $A608 label=MoveHandDown_LineLoop
  $A608,$01 Stash the line counter on the stack.
  $A609,$02 Set a counter in #REGb for the seven bytes of this line.
@ $A60B label=MoveHandDown_ByteLoop
  $A60B,$01 Write the fill byte to the buffer.
  $A60C,$01 Move on to the next byte.
  $A60D,$02 Decrease the byte counter by one and loop back to #R$A60B until the
. line has been filled.
  $A60F,$01 Restore the line counter from the stack.
  $A610,$02 Decrease the line counter by one and loop back to #R$A608 until the
. gap has been filled.
  $A612,$01 Return.

c $A613 Move Hand Right
@ $A613 label=MoveHandRight
D $A613 Moves the hand right within its buffer by the number of pixels in
. #R$9B10.
  $A613,$05 Return if the hand doesn't need to be moved.
@ $A618 label=MoveHandRight_PixelLoop
  $A618,$03 Point #REGhl at #R$7B00.
  $A61B,$02 Set a counter in #REGb for the #N$40 pixel lines.
N $A61D Self-modifying code. #R$A461 changes this to set the carry flag when
. it's moving a mask.
@ $A61D label=MoveHandRight_LineLoop
  $A61D,$01 Reset the carry flag, so that a blank pixel is moved in at the left.
  $A61E,$15 Rotate the seven bytes of this line right by one pixel.
  $A633,$02 Decrease the line counter by one and loop back to #R$A61D until
. every line has been moved.
  $A635,$01 Decrease the pixel counter by one.
  $A636,$02 Jump back to #R$A618 until the hand has been moved all of the way.
  $A638,$01 Return.

c $A639 Move Dart Right
@ $A639 label=MoveDartRight
D $A639 Moves a dart graphic or mask right, to line it up with the hand.
R $A639 HL Pointer to the graphic or mask
  $A639,$05 Set the number of pixels to move in #REGa. The dart always starts
. three pixels to the right of *#R$9B10.
@ $A63E label=MoveDartRight_PixelLoop
  $A63E,$01 Stash the graphic pointer on the stack.
  $A63F,$02 Set a counter in #REGb for the #N$10 pixel lines.
N $A641 Self-modifying code. #R$9D42 changes this to set the carry flag when
. it's moving a mask.
@ $A641 label=MoveDartRight_LineLoop
  $A641,$01 Reset the carry flag, so that a blank pixel is moved in at the left.
  $A642,$09 Rotate the three bytes of this line right by one pixel.
  $A64B,$02 Decrease the line counter by one and loop back to #R$A641 until
. every line has been moved.
  $A64D,$01 Restore the graphic pointer from the stack.
  $A64E,$01 Decrease the pixel counter by one.
  $A64F,$02 Jump back to #R$A63E until the dart has been moved all of the way.
  $A651,$01 Return.

c $A652 Apply Hand Mask
@ $A652 label=ApplyHandMask
D $A652 Cuts the shape of the hand out of the board which is held in #R$7800.
  $A652,$03 Point #REGde at #R$7B00.
  $A655,$03 Point #REGhl at the second row of the board (#R$7840).
  $A658,$01 Skip the column to the left of the hand.
  $A659,$02 Set a counter in #REGb for the #N$40 pixel lines.
@ $A65B label=ApplyHandMask_Loop
  $A65B,$21 Mask the seven bytes of this line, keeping the board wherever the
. mask is set.
  $A67C,$03 Skip the spare column, and move on to the next line.
  $A67F,$02 Decrease the line counter by one and loop back to #R$A65B until the
. mask has been applied.
  $A681,$01 Return.

c $A682 Apply Dart Mask
@ $A682 label=ApplyDartMask
D $A682 Cuts the shape of the dart out of the board which is held in #R$7800.
  $A682,$03 Point #REGde at #R$7B00.
  $A685,$03 Point #REGhl at #R$7800.
  $A688,$02 Set a counter in #REGb for the #N$28 pixel lines.
@ $A68A label=ApplyDartMask_Loop
  $A68A,$0F Mask the three bytes of this line, keeping the board wherever the
. mask is set.
  $A699,$02 Decrease the line counter by one and loop back to #R$A68A until the
. mask has been applied.
  $A69B,$01 Return.

c $A69C Merge Hand Graphic
@ $A69C label=MergeHandGraphic
D $A69C Draws the hand into the space made by #R$A652.
  $A69C,$03 Point #REGde at #R$7B00.
  $A69F,$03 Point #REGhl at the second row of the board (#R$7840).
  $A6A2,$01 Skip the column to the left of the hand.
  $A6A3,$02 Set a counter in #REGb for the #N$40 pixel lines.
@ $A6A5 label=MergeHandGraphic_Loop
  $A6A5,$21 Merge the seven bytes of this line with the board.
  $A6C6,$03 Skip the spare column, and move on to the next line.
  $A6C9,$02 Decrease the line counter by one and loop back to #R$A6A5 until the
. hand has been drawn.
  $A6CB,$01 Return.

c $A6CC Merge Dart Graphic
@ $A6CC label=MergeDartGraphic
D $A6CC Draws the dart into the space made by #R$A682.
  $A6CC,$03 Point #REGde at #R$7B00.
  $A6CF,$03 Point #REGhl at #R$7800.
  $A6D2,$02 Set a counter in #REGb for the #N$28 pixel lines.
@ $A6D4 label=MergeDartGraphic_Loop
  $A6D4,$0F Merge the three bytes of this line with the board.
  $A6E3,$02 Decrease the line counter by one and loop back to #R$A6D4 until the
. dart has been drawn.
  $A6E5,$01 Return.

c $A6E6 Copy Floating Hand To Screen
@ $A6E6 label=CopyFloatingHandToScreen
  $A6E6,$04 Fetch the hand co-ordinates from *#R$9AC3.
  $A6EA,$01 Start from the row above the hand.
  $A6EB,$03 Point #REGhl at #R$7800.
  $A6EE,$02 Set a counter in #REGb of #N$0A for the height of the graphic.
@ $A6F0 label=CopyFloatingHandToScreen_Loop
  $A6F0,$03 Stash the height counter, buffer pointer and co-ordinates on the
. stack.
N $A6F3 Check if this line is within the screen boundaries.
  $A6F3,$09 Jump to #R$A709 if the row is lower than #N($00), or if it's #N$18
. or higher.
  $A6FC,$03 Compare the hand column with #N$19.
  $A6FF,$02 Set the full width of #N$08 columns in #REGa.
  $A701,$02 Jump to #R$A706 if the whole width fits on the screen.
  $A703,$03 Work out how many columns fit before the right-hand edge of the
. screen.
@ $A706 label=CopyFloatingHandToScreen_Draw
  $A706,$03 Call #R$A714.
@ $A709 label=CopyFloatingHandToScreen_NextRow
  $A709,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A70B,$04 Move the buffer pointer on by one row.
  $A70F,$01 Move down one row.
  $A710,$01 Restore the height counter from the stack.
  $A711,$02 Decrease the height counter by one and loop back to #R$A6F0 until
. the hand has been drawn.
  $A713,$01 Return.

c $A714 Draw Floating Hand
@ $A714 label=DrawFloatingHand
D $A714 Draws one row of the hand.
R $A714 A Number of columns to draw
R $A714 D Y position
R $A714 E X position
R $A714 HL Pointer to the buffer
  $A714,$01 Stash the buffer pointer on the stack.
  $A715,$01 Keep the number of columns safe in the shadow #REGaf register.
N $A716 On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $A716,$03 Call #R$A8AE.
  $A719,$01 Get the number of columns back again.
  $A71A,$01 Move the screen buffer pointer to #REGde.
  $A71B,$01 Restore the buffer pointer from the stack.
  $A71C,$01 Start from the column to the left of the hand.
  $A71D,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A71F label=DrawFloatingHand_Loop
  $A71F,$02 Stash the line counter and screen buffer pointer on the stack.
  $A721,$05 Copy this line to the screen.
  $A726,$04 Jump to #R$A734 if the full width was drawn.
N $A72A Part of the line was cut off, so step over the bytes which weren't
. drawn.
  $A72A,$01 Stash the number of columns on the stack.
  $A72B,$07 Calculate how many bytes were skipped.
  $A732,$01 Restore the number of columns from the stack.
  $A733,$01 Move the buffer pointer on to the start of the next line.
@ $A734 label=DrawFloatingHand_NextLine
  $A734,$01 Restore the screen buffer pointer from the stack.
  $A735,$01 Move down one pixel line.
  $A736,$01 Restore the line counter from the stack.
  $A737,$02 Decrease the line counter by one and loop back to #R$A71F until the
. row has been drawn.
  $A739,$01 Return.

c $A73A Copy Dart To Screen
@ $A73A label=CopyDartToScreen
  $A73A,$04 Fetch the dart co-ordinates from *#R$9AC5.
  $A73E,$03 Point #REGhl at #R$7800.
  $A741,$02 Set a counter in #REGb for the five rows.
@ $A743 label=CopyDartToScreen_Loop
  $A743,$03 Stash the row counter, buffer pointer and co-ordinates on the stack.
  $A746,$05 Jump to #R$A752 if this row is above the top of the screen. This
. never happens, as nothing is lower than #N$00.
  $A74B,$04 Jump to #R$A752 if this row is off the screen.
  $A74F,$03 Call #R$A75D.
@ $A752 label=CopyDartToScreen_NextRow
  $A752,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A754,$04 Move the buffer pointer on by one row.
  $A758,$01 Move down one row.
  $A759,$01 Restore the row counter from the stack.
  $A75A,$02 Decrease the row counter by one and loop back to #R$A743 until the
. dart has been drawn.
  $A75C,$01 Return.
N $A75D Draw a single row of the dart.
@ $A75D label=CopyDartToScreen_Row
  $A75D,$01 Stash the buffer pointer on the stack.
N $A75E On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $A75E,$03 Call #R$A8AE.
  $A761,$01 Move the screen buffer pointer to #REGde.
  $A762,$01 Restore the buffer pointer from the stack.
  $A763,$01 The dart is drawn one column to the left of its co-ordinates.
  $A764,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A766 label=CopyDartToScreen_LineLoop
  $A766,$02 Stash the line counter and screen buffer pointer on the stack.
  $A768,$06 Copy three bytes to the screen.
  $A76E,$01 Restore the screen buffer pointer from the stack.
  $A76F,$01 Move down one pixel line.
  $A770,$01 Restore the line counter from the stack.
  $A771,$02 Decrease the line counter by one and loop back to #R$A766 until the
. row has been drawn.
  $A773,$01 Return.

c $A774 Stick Dart In Board
@ $A774 label=StickDartInBoard
D $A774 Copies the finished dart to the copy of the board at #R$6000, so that it
. stays there when the hand moves over it.
R $A774 B Number of rows
R $A774 D Y position
R $A774 E X position
R $A774 HL Pointer to the buffer
  $A774,$03 Stash the row counter, buffer pointer and co-ordinates on the stack.
  $A777,$05 Jump to #R$A783 if this row is above the top of the screen. This
. never happens, as nothing is lower than #N$00.
  $A77C,$04 Jump to #R$A783 if this row is off the screen.
  $A780,$03 Call #R$A78E.
@ $A783 label=StickDartInBoard_NextRow
  $A783,$02 Restore the co-ordinates and buffer pointer from the stack.
  $A785,$04 Move the buffer pointer on by one row.
  $A789,$01 Move down one row.
  $A78A,$01 Restore the row counter from the stack.
  $A78B,$02 Decrease the row counter by one and loop back to #R$A774 until the
. whole dart has been copied.
  $A78D,$01 Return.
N $A78E Copy a single row of the dart.
@ $A78E label=StickDartInBoard_Row
  $A78E,$01 Stash the buffer pointer on the stack.
N $A78F On return from #R$A8BD #REGhl will contain the address in the copy of
. the dart board.
  $A78F,$03 Call #R$A8BD.
  $A792,$01 Move the dart board pointer to #REGde.
  $A793,$01 Restore the buffer pointer from the stack.
  $A794,$01 The dart is drawn one column to the left of its co-ordinates.
  $A795,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A797 label=StickDartInBoard_LineLoop
  $A797,$02 Stash the line counter and dart board pointer on the stack.
  $A799,$06 Copy three bytes to the dart board.
  $A79F,$01 Restore the dart board pointer from the stack.
  $A7A0,$01 Move down one pixel line.
  $A7A1,$01 Restore the line counter from the stack.
  $A7A2,$02 Decrease the line counter by one and loop back to #R$A797 until the
. row has been copied.
  $A7A4,$01 Return.

c $A7A5 Print Play Area
@ $A7A5 label=Print_PlayArea
  $A7A5,$0B Copy #N$1800 bytes of data from #R$6000 to #N$4000 (screen buffer).
N $A7B0 Colour the scoreboard and the dart board, one row at a time.
  $A7B0,$02 Set a counter in #REGb for the #N$18 rows.
  $A7B2,$03 Point #REGhl at #N$5800 (attribute buffer).
@ $A7B5 label=Print_PlayArea_Loop
  $A7B5,$02 Stash the row counter and attribute buffer pointer on the stack.
  $A7B7,$03 Set the width of the scoreboard in #REGbc.
  $A7BA,$03 Point #REGde at the next attribute byte.
  $A7BD,$02 Write #COLOUR$47 to the first byte of the scoreboard.
  $A7BF,$02 Copy it across the rest of the scoreboard.
  $A7C1,$03 Set the rest of the width of the dart board in #REGbc.
  $A7C4,$02 Write #COLOUR$70 to the first byte of the dart board.
  $A7C6,$02 Copy it across the rest of the dart board.
  $A7C8,$03 Set the length of a row in #REGde.
  $A7CB,$01 Restore the attribute buffer pointer from the stack.
  $A7CC,$01 Move down one row.
  $A7CD,$01 Restore the row counter from the stack.
  $A7CE,$02 Decrease the row counter by one and loop back to #R$A7B5 until the
. whole play area has been coloured in.
  $A7D0,$05 Return if this is a two player game, as legs are only counted in the
. tournament.
N $A7D5 Set the player's leg count.
  $A7D5,$08 Convert *#R$9AA6 to ASCII and write it to *#R$A7F1.
N $A7DD Set the opponent's leg count.
  $A7DD,$08 Convert *#R$9AA7 to ASCII and write it to *#R$A7F5.
  $A7E5,$03 Call #R$964C.
B $A7E8,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $A7EA,$02 INK: #INK(#PEEK(#PC+$01)).
B $A7EC,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $A7EE,$03,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $A7F1 label=Messaging_LegCount_1UP
T $A7F1,$01 "#STR#(#PC,$04,$01)".
B $A7F2,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $A7F5 label=Messaging_LegCount_2UP
T $A7F5,$01 "#STR#(#PC,$04,$01)".
B $A7F6,$01 Terminator.
  $A7F7,$01 Return.

c $A7F8 Remove All Darts
@ $A7F8 label=RemoveAllDarts
D $A7F8 Takes all three darts out of the copy of the board at #R$6000. The last
. dart comes out first, in case any of them overlap.
  $A7F8,$07 Fetch the co-ordinates of the third dart from #R$9CE9.
  $A7FF,$02 Only the lower three rows of the dart's area were saved.
  $A801,$03 Call #R$A4D4.
  $A804,$07 Fetch the co-ordinates of the second dart from #R$9C9F.
  $A80B,$02 Only the lower three rows of the dart's area were saved.
  $A80D,$03 Call #R$A4D4.
  $A810,$07 Fetch the co-ordinates of the first dart from #R$9C55.
  $A817,$02 Only the lower three rows of the dart's area were saved.
  $A819,$03 Call #R$A4D4.
N $A81C Move the darts off the screen, so that they're ignored if this is called
. again before they have been thrown.
  $A81C,$08 Write #N$32 to both co-ordinates of the first dart (#R$9C55).
  $A824,$08 Write #N$32 to both co-ordinates of the second dart (#R$9C9F).
  $A82C,$08 Write #N$32 to both co-ordinates of the third dart (#R$9CE9).
  $A834,$01 Return.

c $A835 Initialise Floating Hand
@ $A835 label=Initialise_FloatingHand
  $A835,$06 Write #N$0A/ #N$0A to *#R$9AC3.
  $A83B,$04 Write #N$00 to *#R$9B10.
  $A83F,$05 Write #N$02 to *#R$9B25.
  $A844,$06 Write #R$7D00 to *#R$9B13.
  $A84A,$06 Write #R$8320 to *#R$9B15.
  $A850,$01 Return.

c $A851 Initialise Dart
@ $A851 label=InitialiseDart
D $A851 The two pointers set here are always replaced before the dart is drawn.
. They point into the middle of the music data.
  $A851,$04 Write #N$00 to *#R$9B12.
  $A855,$06 Write #R$D2A0 to *#R$9B17.
  $A85B,$06 Write #R$D330 to *#R$9B19.
  $A861,$01 Return.

c $A862 Calculate Attribute Buffer
@ $A862 label=CalculateAttributeBuffer
R $A862 H Source Y position
R $A862 L Source X position
R $A862 O:HL Attribute buffer location
N $A862 Example inputs/ outputs:
. #TABLE(default,centre,centre,centre)
. { =h X Position | =h Y Position | =h Output }
. #FOR$00,$20,$08!!x!
.   #FOR$00,$10,$08(y,
.     { #Nx | #Ny | #SIM(start=$A862,stop=$A86E,hl=x+y*$20)#N({sim[HL]}) }
.   )
. !!
. TABLE#
  $A862,$01 Store the X position in #REGa for now.
  $A863,$01 Move the Y position into #REGl.
  $A864,$02 Set the high byte of #REGhl to #N$03.
  $A866,$02 Multiply #REGhl by #N$04.
N $A868 Small correction.
  $A868,$01 Decrease #REGh by one.
  $A869,$03 Multiply #REGhl by #N$08.
  $A86C,$02 Add the original X position for the low byte of the attribute
. buffer memory location.
  $A86E,$01 Return.

u $A86F
  $A86F,$02

g $A871 Random Number Seed
@ $A871 label=RandomNumber_Seed
D $A871 The seed starts off as the text "PETR", and changes each time a random
. number is picked.
T $A871,$02
@ $A873 label=RandomNumber_SeedUpper
T $A873,$02

c $A875 Get Random Number
@ $A875 label=GetRandomNumber
D $A875 Picks a random number which is lower than the limit in #REGe.
R $A875 E Limit
R $A875 O:A Random number, from #N$00 up to one less than the limit
  $A875,$02 Stash #REGhl and #REGbc on the stack.
  $A877,$01 Keep the limit in #REGc.
  $A878,$02 Set a counter in #REGb for the #N$08 new bits which are needed.
  $A87A,$07 Fetch the random number seed from *#R$A871 and *#R$A873.
@ $A881 label=GetRandomNumber_Loop
  $A881,$01 Copy the lowest byte of the seed into #REGa.
  $A882,$02,b$01 Keep only bits 3 and 6.
  $A884,$02 Combine the two bits into bit 6.
  $A886,$02 Move the result into the carry flag.
  $A888,$08 Shift the whole of the seed left, moving the new bit in at the end.
  $A890,$02 Decrease the bit counter by one and loop back to #R$A881 until there
. are eight new bits.
  $A892,$07 Write the new seed to *#R$A871 and *#R$A873.
  $A899,$01 Copy the new random byte into #REGa.
N $A89A Multiply the random byte by the limit. The high byte of the result is
. always lower than the limit.
  $A89A,$03 Copy the limit into #REGde.
  $A89D,$03 Set the result in #REGhl to #N($0000,$04,$04).
  $A8A0,$02 Set a counter in #REGb for the #N$08 bits of the random byte.
@ $A8A2 label=GetRandomNumber_Multiply_Loop
  $A8A2,$01 Double the result.
  $A8A3,$02 Move the next bit of the random byte into the carry flag.
  $A8A5,$02 Jump to #R$A8A8 if the bit isn't set.
  $A8A7,$01 Add the limit to the result.
@ $A8A8 label=GetRandomNumber_Multiply_Next
  $A8A8,$02 Decrease the bit counter by one and loop back to #R$A8A2 until all
. of the bits have been used.
  $A8AA,$01 Return the high byte of the result in #REGa.
  $A8AB,$02 Restore #REGbc and #REGhl from the stack.
  $A8AD,$01 Return.

c $A8AE Calculate Screen Buffer
@ $A8AE label=CalculateScreenBuffer
R $A8AE D Source Y position
R $A8AE E Source X position
R $A8AE O:HL Screen buffer location
M $A8AE,$03 Mask out the bottom 3 bits of the Y position.
  $A8AE,$02,b$01 Set a mask for bits 0-2 in #REGa.
  $A8B1,$03 Rotate the bits right three positions.
  $A8B4,$01 Combine with the X position.
  $A8B5,$01 Store the low byte of the screen buffer address.
M $A8B6,$03 Mask out bits 3-4 of the Y position.
  $A8B7,$02,b$01 Keep only bits 3-4.
  $A8B9,$02,b$01 Add the high byte of #N$4000 (screen buffer).
  $A8BB,$01 Store the high byte of the screen buffer address.
  $A8BC,$01 Return.

c $A8BD Calculate Dart Board Address
@ $A8BD label=CalculateDartBoardAddress
R $A8BD D Source Y position
R $A8BD E Source X position
R $A8BD O:HL Dart Board buffer location
M $A8BD,$03 Mask out the bottom 3 bits of the Y position.
  $A8BD,$02,b$01 Set a mask for bits 0-2 in #REGa.
  $A8C0,$03 Rotate the bits right three positions.
  $A8C3,$01 Combine with the X position.
  $A8C4,$01 Store the low byte of the dart board buffer address.
M $A8C5,$03 Mask out bits 3-4 of the Y position.
  $A8C6,$02,b$01 Keep only bits 3-4.
  $A8C8,$02,b$01 Add the dart board buffer memory base address (#N$6000).
  $A8CA,$01 Store the high byte of the dart board buffer address.
  $A8CB,$01 Return.

c $A8CC Next Screen Buffer Line
@ $A8CC label=NextScreenBufferLine
R $A8CC HL Current screen buffer location
R $A8CC O:HL Next line down in screen memory
N $A8CC Moves down one pixel line in screen buffer memory, handling all screen
. boundary calculations.
N $A8CC The ZX Spectrum screen buffer is divided into three sections, each
. containing #N$08 character rows of #N$08 pixels each.
  $A8CC,$01 Move down one pixel line.
  $A8CD,$01 Copy the high byte of the address into #REGa.
  $A8CE,$02,b$01 Keep only bits 0-2.
M $A8CD,$03 Check if we've reached a character boundary.
  $A8D0,$01 Return if this is not at a screen boundary.
  $A8D1,$04 Move down one character block line.
  $A8D5,$01 Return if we wrapped.
  $A8D6,$04 Move to the next third of the screen.
  $A8DA,$01 Return.

c $A8DB Previous Screen Buffer Line
@ $A8DB label=PreviousScreenBufferLine
D $A8DB Moves up one pixel line in the screen buffer. This is the opposite of
. #R$A8CC.
R $A8DB HL Current screen buffer location
R $A8DB O:HL Next line up in screen memory
  $A8DB,$01 Copy the high byte of the address into #REGa.
  $A8DC,$01 Move up one pixel line.
  $A8DD,$02,b$01 Keep only bits 0-2.
  $A8DF,$01 Return if this is still in the same character row.
  $A8E0,$04 Move up one character row.
  $A8E4,$01 Return if this has moved into the third of the screen above.
  $A8E5,$04 Otherwise, correct the high byte of the address.
  $A8E9,$01 Return.

c $A8EA Sounds: Opponent Dart
@ $A8EA label=Sounds_OpponentDart
N $A8EA #HTML(#AUDIO0(opponent-dart.wav)(#INCLUDE(OpponentDart)))
  $A8EA,$01 Set the initial speaker state in #REGa to OFF.
  $A8EB,$02 Set the initial delay in #REGc to #N$96.
@ $A8ED label=Sounds_OpponentDart_OuterLoop
  $A8ED,$01 Copy the delay into #REGb as a counter.
@ $A8EE label=Sounds_OpponentDart_DelayLoop
  $A8EE,$02 Decrease the delay loop counter by one and loop back to #R$A8EE
. until the counter is zero.
  $A8F0,$02,b$01 Flip the current speaker state.
  $A8F2,$02 Send it to the speaker.
  $A8F4,$01 Increase the delay by one, which makes the sound lower.
  $A8F5,$02 Jump back to #R$A8ED until the delay reaches #N$0100.
  $A8F7,$01 Return.

c $A8F8 Start Menu
@ $A8F8 label=StartMenu
N $A8F8 #PUSHS #SIM(start=$9D33,stop=$A95F)
. #UDGTABLE(default)
.   { #SCR$02(start-menu-1) }
. UDGTABLE# #POPS
  $A8F8,$0A Write #N$00 to; #LIST
. { *#R$9B2A }
. { *#R$9B2C }
. { *#R$9B2B }
. LIST#
  $A902,$06 Write #N$0501 to *#R$AF5D.
  $A908,$05 Write #N$14 to *#R$9B2D.
  $A90D,$06 Write #N$01F5 to *#R$9B1F.
  $A913,$03 Call #R$A9C2.
  $A916,$03 Call #R$964C.
B $A919,$02 INK: #INK(#PEEK(#PC+$01)).
B $A91B,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $A91D,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $A91F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A922,$01 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$01)))(1)
B $A923,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A926,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(tune)
B $A92A,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A92D,$02 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$02)))(up)
B $A92F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A932,$01 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$01)))(2)
B $A933,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A936,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(game)
B $A93A,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A93D,$02 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$02)))(on)
B $A93F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A942,$01 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$01)))(3)
B $A943,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A946,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$03)))(two)
B $A949,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A94C,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(player)
B $A952,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A955,$01 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$01)))(4)
B $A956,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A959,$05 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$05)))(oops)
B $A95E,$01 Terminator.
  $A95F,$03 Call #R$AE04.
@ $A962 label=StartMenu_InputLoop
  $A962,$03 Call #R$965F.
  $A965,$04 Jump to #R$A97A if the player has pressed "#CHR$31".
  $A969,$05 Jump to #R$AA3B if the player has pressed "#CHR$32".
  $A96E,$05 Jump to #R$AA9B if the player has pressed "#CHR$33".
  $A973,$05 Jump back to #R$933F if the player has pressed "#CHR$34".
  $A978,$02 Jump to #R$A962.

c $A97A SubGame: Around The Clock
@ $A97A label=AroundTheClock
N $A97A #PUSHS #SIM(start=$9D33,stop=$A95F)#SIM(start=$A97D,stop=$A9AA)
. #UDGTABLE(default)
.   { #SCR$02(around-the-clock) }
. UDGTABLE# #POPS
N $A97A #HTML(#AUDIO0(menu.wav)(#INCLUDE(Menu)))
  $A97A,$03 Call #R$9942.
  $A97D,$03 Call #R$A9C2.
  $A980,$03 Call #R$964C.
B $A983,$02 INK: #INK(#PEEK(#PC+$01)).
B $A985,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $A987,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $A989,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A98C,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(around)
B $A992,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A995,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(the)
B $A999,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A99C,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(clock)
B $A9A2,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A9A5,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(time)
B $A9A9,$01 Terminator.
N $A9AA Set the countdown timer.
  $A9AA,$08 Write "#CHR$39#CHR$39" to *#R$A38C.
  $A9B2,$05 Write #N$32 to *#R$9AB5.
  $A9B7,$08 Write #N$01 to; #LIST { *#R$9B2C } { *#R$9B2B } LIST#
  $A9BF,$03 Jump to #R$9D42.

c $A9C2 Clear Scoreboard
@ $A9C2 label=ClearScoreboard
  $A9C2,$03 Set the co-ordinates of the top left of the scoreboard in #REGde.
  $A9C5,$02 Set a counter in #REGb for the #N$16 rows.
@ $A9C7 label=ClearScoreboard_RowLoop
  $A9C7,$02 Stash the co-ordinates and row counter on the stack.
N $A9C9 On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $A9C9,$03 Call #R$A8AE.
  $A9CC,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $A9CE label=ClearScoreboard_LineLoop
  $A9CE,$02 Stash the line counter and screen buffer pointer on the stack.
  $A9D0,$03 Set the number of bytes to copy in #REGbc.
  $A9D3,$03 Point #REGde at the byte after the screen buffer pointer (using the
. stack).
  $A9D6,$04 Clear the six bytes of this line.
  $A9DA,$01 Restore the screen buffer pointer from the stack.
  $A9DB,$01 Move down one pixel line.
  $A9DC,$01 Restore the line counter from the stack.
  $A9DD,$02 Decrease the line counter by one and loop back to #R$A9CE until the
. row has been cleared.
  $A9DF,$02 Restore the row counter and co-ordinates from the stack.
  $A9E1,$01 Move down one row.
  $A9E2,$02 Decrease the row counter by one and loop back to #R$A9C7 until the
. whole scoreboard has been cleared.
  $A9E4,$01 Return.

c $A9E5 Messaging: Hard Luck
@ $A9E5 label=Messaging_HardLuck
D $A9E5 The time ran out before the player finished "Around The Clock".
  $A9E5,$03 Call #R$964C.
B $A9E8,$02 INK: #INK(#PEEK(#PC+$01)).
B $A9EA,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $A9EC,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $A9EE,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A9F1,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$03)))(up!)
B $A9F4,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A9F7,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$04)))(hard)
B $A9FB,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $A9FE,$05 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$05)))(luck)
B $AA03,$01 Terminator.
  $AA04,$03 Call #R$AE04.
  $AA07,$03 Jump to #R$A8F8.

c $AA0A Messaging: Good Arrows
@ $AA0A label=Messaging_GoodArrows
D $AA0A The player has beaten "Around The Clock", and goes straight on to the
. tournament.
  $AA0A,$07 Write #N$00 to; #LIST { *#R$9B2B } { *#R$9B2C } LIST#
  $AA11,$03 Call #R$964C.
B $AA14,$02 INK: #INK(#PEEK(#PC+$01)).
B $AA16,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $AA18,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $AA1A,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AA1D,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(good)
B $AA21,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AA24,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(arrows)
B $AA2A,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AA2D,$04 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$04)))(game)
B $AA31,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AA34,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$03)))(on!)
B $AA37,$01 Terminator.
  $AA38,$03 Call #R$AE04.
N $AA3B The entry point for a one-player game.
@ $AA3B label=Game_OnePlayer
  $AA3B,$05 Write #N$00 to *#R$9AA7.
  $AA40,$05 Write #N$00 to *#R$9AA6.
  $AA45,$03 Call #R$B517.
  $AA48,$03 Call #R$A7A5.
  $AA4B,$03 Call #R$B5BA.
  $AA4E,$09 Call #R$AE04 three times.
  $AA57,$03 Jump to #R$AADC.

c $AA5A Handler: Quarter Final
@ $AA5A label=Handler_QuarterFinal
D $AA5A The player has won a leg of the quarter finals. The first to win two
. legs goes through.
  $AA5A,$04 Increment *#R$9AA6 by one.
  $AA5E,$05 Jump to #R$AADC if the player hasn't won two legs yet.
  $AA63,$06 Write #N$00 to *#R$9AA6 and *#R$9AA7.
  $AA69,$03 Call #R$A7A5.
  $AA6C,$03 Call #R$B640.
  $AA6F,$09 Call #R$AE04 three times.
  $AA78,$03 Jump to #R$AADC.

c $AA7B Handler: Semi Final
@ $AA7B label=Handler_SemiFinal
D $AA7B The player has won a leg of the semi finals. The first to win two legs
. goes through.
  $AA7B,$04 Increment *#R$9AA6 by one.
  $AA7F,$05 Jump to #R$AADC if the player hasn't won two legs yet.
  $AA84,$06 Write #N$00 to *#R$9AA6 and *#R$9AA7.
  $AA8A,$03 Call #R$A7A5.
  $AA8D,$03 Call #R$B6C2.
  $AA90,$09 Call #R$AE04 three times.
  $AA99,$02 Jump to #R$AADC.

c $AA9B Two Player Game
@ $AA9B label=Game_TwoPlayer
  $AA9B,$08 Write #N$01 to; #LIST
. { *#R$9AB7 }
. { *#R$9AB8 }
. LIST#
  $AAA3,$03 Call #R$AAA8.
  $AAA6,$02 Jump to #R$AADC.

c $AAA8 Print Current Player ID
@ $AAA8 label=Print_CurrentPlayerID
  $AAA8,$03 Call #R$964C.
B $AAAB,$02 INK: #INK(#PEEK(#PC+$01)).
B $AAAD,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $AAAF,$01 #R$97D5(CLEAR SCREEN).
B $AAB0,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AAB3,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(player)
B $AAB9,$01 Terminator.
N $AABA Flip the current player ID.
  $AABA,$03 Fetch *#R$9AB8.
  $AABD,$02,b$01 Switch from one player to the other.
  $AABF,$03 Write the new player to *#R$9AB8.
  $AAC2,$02 Jump to #R$AAD0 if the current player is 1UP.
N $AAC4 Print "2" (For Player 2).
  $AAC4,$03 Call #R$964C.
B $AAC7,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AACA,$01 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$01)))(2)
B $AACB,$01 Terminator.
  $AACC,$03 Call #R$AE04.
  $AACF,$01 Return.
N $AAD0 Print "1" (For Player 1).
@ $AAD0 label=Print_PlayerOne_ID
  $AAD0,$03 Call #R$964C.
B $AAD3,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AAD6,$01 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$01)))(1)
B $AAD7,$01 Terminator.
  $AAD8,$03 Call #R$AE04.
  $AADB,$01 Return.

c $AADC Start Leg
@ $AADC label=StartLeg
N $AADC Set up the main tune, but keep it silent until the opponent throws.
  $AADC,$04 Call #R$CB1E with #REGa=#N$00.
  $AAE0,$03 Call #R$CC62.
  $AAE3,$03 Call #R$A7A5.
N $AAE6 See #POKE(1up_target_only_401,1UP Target Only 401).
  $AAE6,$0F Write #N$01F5 to; #LIST
. { *#R$B40A }
. { *#R$9B1F }
. { *#R$9AB0 }
. { *#R$9AB2 }
. LIST#
N $AAF5 Update the copy of the "current total".
  $AAF5,$0B Write "#CHR$35#CHR$30#CHR$31" to *#R$ACF6.
  $AB00,$03 Call #R$A3A4.
  $AB03,$0D Write #N$00 to; #LIST
. { *#R$B416 }
. { *#R$9B0F }
. { *#R$9AAD }
. { *#R$9AA9 }
. LIST#
N $AB10 Write the starting total at the top of the scoreboard.
  $AB10,$06 Write #N$0201 to *#R$AF5D.
  $AB16,$06 Write *#R$9B1F to *#R$AF49.
  $AB1C,$03 Call #R$AE17.
  $AB1F,$06 Write #N$0501 to *#R$AF5D.
  $AB25,$06 Write #N$01F5 to *#R$B40A.
  $AB2B,$03 Jump to #R$9D42.

c $AB2E Opponent's Turn
@ $AB2E label=OpponentTurn
D $AB2E Plays the opponent's whole turn in the pub scene. The opponent throws up
. to three darts, and #R$B7E1 shows each one being thrown. The turn ends early
. if the opponent wins or goes bust.
  $AB2E,$0B Copy #N$1B00 bytes of data from #R$DD00 to #N$4000 (screen buffer).
N $AB39 Draw the opponent standing in the pub.
  $AB39,$04 Fetch the opponent graphic pointer from *#R$9AAE.
  $AB3D,$04 Set the co-ordinates in #REGde to #N$06/ #N$16.
  $AB41,$03 Call #R$B761.
N $AB44 Self-modifying code. The dog graphic used here is five bytes wide, so
. #R$B8D6 needs to copy one more byte than usual.
  $AB44,$0A #HTML(Write <code>LDI</code> (#N($ED), then #N$A0) to *#R$B8EA.)
N $AB4E There's a one in ten chance of seeing the dog.
  $AB4E,$05 Call #R$A875 with #REGe=#N$0A.
  $AB53,$03 Jump to #R$AB64 unless the random number is zero.
  $AB56,$03 Point #REGhl at #N$48B0 (screen buffer).
  $AB59,$03 Point #REGde at #R$C8BC.
  $AB5C,$03 Call #R$B8D9.
  $AB5F,$05 Write #N$01 to *#R$9AAA.
N $AB64 Keep a copy of the opponent's total, in case of a bust.
@ $AB64 label=OpponentTurn_FirstDart
  $AB64,$0B Copy three bytes of data from #R$ACF6 to #R$9B2F.
  $AB6F,$03 Call #R$ACD9.
  $AB72,$03 Call #R$AE04.
  $AB75,$03 Call #R$AC52.
  $AB78,$03 Call #R$964C.
B $AB7B,$02 INK: #INK(#PEEK(#PC+$01)).
B $AB7D,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $AB7F,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $AB81,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AB84,$08 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$08)))(1st-dart)
B $AB8C,$01 Terminator.
  $AB8D,$03 Call #R$AC3D.
  $AB90,$03 Call #R$AFB5.
  $AB93,$03 Call #R$ACFB.
  $AB96,$03 Call #R$B7E1.
  $AB99,$03 Call #R$AD5C.
  $AB9C,$03 Call #R$AE04.
  $AB9F,$07 Jump to #R$B16B if the opponent has won.
  $ABA6,$07 Jump to #R$AD3B if the opponent has gone bust.
N $ABAD Now the second dart.
  $ABAD,$03 Call #R$AC52.
  $ABB0,$03 Call #R$AFB5.
  $ABB3,$03 Call #R$964C.
B $ABB6,$02 INK: #INK(#PEEK(#PC+$01)).
B $ABB8,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $ABBA,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $ABBC,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ABBF,$08 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$08)))(2nd-dart)
B $ABC7,$01 Terminator.
  $ABC8,$03 Call #R$AC3D.
  $ABCB,$03 Call #R$ACFB.
  $ABCE,$03 Call #R$B7E1.
  $ABD1,$03 Call #R$AD5C.
  $ABD4,$03 Call #R$AE04.
  $ABD7,$07 Jump to #R$B16B if the opponent has won.
  $ABDE,$07 Jump to #R$AD3B if the opponent has gone bust.
N $ABE5 And the third dart.
  $ABE5,$03 Call #R$AC52.
  $ABE8,$03 Call #R$AFB5.
  $ABEB,$03 Call #R$964C.
B $ABEE,$02 INK: #INK(#PEEK(#PC+$01)).
B $ABF0,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $ABF2,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $ABF4,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ABF7,$08 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$08)))(3rd-dart)
B $ABFF,$01 Terminator.
  $AC00,$03 Call #R$AC3D.
  $AC03,$03 Call #R$ACFB.
  $AC06,$03 Call #R$B7E1.
  $AC09,$03 Call #R$AD5C.
  $AC0C,$03 Call #R$AE04.
  $AC0F,$07 Jump to #R$B16B if the opponent has won.
  $AC16,$07 Jump to #R$AD3B if the opponent has gone bust.
N $AC1D The opponent has finished throwing.
@ $AC1D label=OpponentTurn_Finished
  $AC1D,$07 Call #R$B871 if the dog is in the pub.
  $AC24,$0B Copy three bytes of data from #R$ACF6 to #R$ACD4.
  $AC2F,$03 Call #R$AC52.
  $AC32,$03 Call #R$ACB9.
  $AC35,$03 Call #R$AE04.
  $AC38,$04 Write #N$00 to *#R$9AAA.
  $AC3C,$01 Return.

c $AC3D Messaging: Aiming At
@ $AC3D label=Messaging_AimingAt
  $AC3D,$03 Call #R$964C.
B $AC40,$02 INK: #INK(#PEEK(#PC+$01)).
B $AC42,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $AC44,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AC47,$09 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$09)))(aiming-at)
B $AC50,$01 Terminator.
  $AC51,$01 Return.

c $AC52 Clear Messaging Area
@ $AC52 label=ClearMessagingArea
  $AC52,$03 Call #R$964C.
B $AC55,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AC58,$20 "#STR#(#PC,$04,$20)".
B $AC78,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AC7B,$20 "#STR#(#PC,$04,$20)".
B $AC9B,$01 Terminator.
  $AC9C,$01 Return.

c $AC9D Flash Current Total
@ $AC9D label=FlashCurrentTotal
  $AC9D,$0B Copy #N($0003,$04,$04) bytes of data from *#R$ACF6 to *#R$ACB4.
  $ACA8,$03 Call #R$964C.
B $ACAB,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $ACAE,$02 INK: #INK(#PEEK(#PC+$01)).
B $ACB0,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $ACB2,$02 PAPER: #INK(#PEEK(#PC+$01)).
@ $ACB4 label=Messaging_FlashCurrentTotal
T $ACB4,$03 "#STR#(#PC,$04,$03)".
B $ACB7,$01 Terminator.
  $ACB8,$01 Return.

c $ACB9 Messaging: Final Total
@ $ACB9 label=Messaging_FinalTotal
  $ACB9,$03 Call #R$964C.
B $ACBC,$02 INK: #INK(#PEEK(#PC+$01)).
B $ACBE,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $ACC0,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $ACC2,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ACC5,$0C #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$0C)))(final-total)
B $ACD1,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $ACD4 label=FinalTotal
T $ACD4,$03 "#STR#(#PC,$04,$03)".
B $ACD7,$01 Terminator.
  $ACD8,$01 Return.

c $ACD9 Messaging: Current Total
@ $ACD9 label=Messaging_CurrentTotal
  $ACD9,$03 Call #R$964C.
B $ACDC,$02 INK: #INK(#PEEK(#PC+$01)).
B $ACDE,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $ACE0,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $ACE2,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ACE5,$0E #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$0E)))(current-total)
B $ACF3,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $ACF6 label=Current_Total
T $ACF6,$03 "#STR#(#PC,$04,$03)".
B $ACF9,$01 Terminator.
  $ACFA,$01 Return.

c $ACFB Print Opponent Target
@ $ACFB label=Print_OpponentTarget
D $ACFB Shows which part of the board the opponent is aiming at.
  $ACFB,$04 Fetch the type of target from the first character of #R$AD0E.
  $ACFF,$02 Replace it with a space, so that it isn't printed along with the
. number.
  $AD01,$04 Set the print co-ordinates for the type in #REGbc.
  $AD05,$03 Call #R$AD82.
  $AD08,$03 Call #R$964C.
B $AD0B,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $AD0E label=Messaging_OpponentTarget
T $AD0E,$03 "#STR#(#PC,$04,$03)".
B $AD11,$01 Terminator.
  $AD12,$01 Return.
N $AD13 This extra return is never reached.
  $AD13,$01 Return.
N $AD14 Nothing calls the rest of this routine. It would have printed what the
. opponent scored, and it also writes over a byte in the middle of the portrait
. at #R$C2B4.
@ $AD14 label=Print_OpponentScore_Unused
  $AD14,$04 Fetch the first character of #R$AD36.
  $AD18,$03 Write it to *#R$C2B4(#N$C350).
  $AD1B,$02 Replace the character with a space.
  $AD1D,$04 Set the print co-ordinates for the type in #REGbc.
  $AD21,$03 Call #R$AD82.
  $AD24,$03 Call #R$964C.
B $AD27,$02 INK: #INK(#PEEK(#PC+$01)).
B $AD29,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $AD2B,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $AD2D,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AD30,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$03)))(got)
B $AD33,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $AD36 label=Messaging_OpponentScore
T $AD36,$03 "#STR#(#PC,$04,$03)".
B $AD39,$01 Terminator.
  $AD3A,$01 Return.

c $AD3B Messaging: Bust
@ $AD3B label=Messaging_Bust
  $AD3B,$03 Call #R$AC52.
  $AD3E,$03 Call #R$964C.
B $AD41,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AD44,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$06)))(bust)
B $AD4A,$01 Terminator.
  $AD4B,$03 Call #R$AE04.
  $AD4E,$0B Copy #N($0003,$04,$04) bytes of data from *#R$9B2F to *#R$ACF6.
  $AD59,$03 Jump to #R$AC1D.

c $AD5C Report Opponent Score
@ $AD5C label=ReportOpponentScore
D $AD5C Shows which part of the board the opponent's dart landed in.
  $AD5C,$04 Fetch the type of score from the first character of #R$AD75.
  $AD60,$01 Stash it on the stack.
  $AD61,$02 Replace it with a space, so that it isn't printed along with the
. number.
  $AD63,$03 Call #R$964C.
B $AD66,$02 INK: #INK(#PEEK(#PC+$01)).
B $AD68,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $AD6A,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $AD6C,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $AD6F,$03 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$03)))(got)
B $AD72,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $AD75 label=Messaging_OpponentHit
T $AD75,$03 "#STR#(#PC,$04,$03)".
B $AD78,$01 Terminator.
  $AD79,$01 Restore the type of score from the stack.
  $AD7A,$04 Set the print co-ordinates for the type in #REGbc.
  $AD7E,$03 Call #R$AD82.
  $AD81,$01 Return.
N $AD82 Now report the "type" of scoring.
@ $AD82 label=ReportOpponentScore_Type
  $AD82,$04 Jump to #R$AD97 if it's "#CHR$53" for a single.
  $AD86,$04 Jump to #R$ADAD if it's "#CHR$44" for a double.
  $AD8A,$04 Jump to #R$ADC3 if it's "#CHR$54" for a treble.
  $AD8E,$04 Jump to #R$ADD9 if it's "#CHR$4D" for missing the board.
  $AD92,$04 Jump to #R$ADEE if it's "#CHR$42" for the bull.
  $AD96,$01 Return.
N $AD97 Report score is a "#STR#($ADA5,$04,$06)".
@ $AD97 label=Report_Single
  $AD97,$08 Write #REGbc to *#R$ADA2+#N$01/ #N$02 (co-ordinates).
  $AD9F,$03 Call #R$964C.
@ $ADA2 label=Report_Single_PrintAt
B $ADA2,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ADA5,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$06)))(single)
B $ADAB,$01 Terminator.
  $ADAC,$01 Return.
N $ADAD Report score is a "#STR#($ADBB,$04,$06)".
@ $ADAD label=Report_Double
  $ADAD,$08 Write #REGbc to *#R$ADB8+#N$01/ #N$02 (co-ordinates).
  $ADB5,$03 Call #R$964C.
@ $ADB8 label=Report_Double_PrintAt
B $ADB8,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ADBB,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$06)))(double)
B $ADC1,$01 Terminator.
  $ADC2,$01 Return.
N $ADC3 Report score is a "#STR#($ADD1,$04,$06)".
@ $ADC3 label=Report_Treble
  $ADC3,$08 Write #REGbc to *#R$ADCE+#N$01/ #N$02 (co-ordinates).
  $ADCB,$03 Call #R$964C.
@ $ADCE label=Report_Treble_PrintAt
B $ADCE,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ADD1,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$06)))(treble)
B $ADD7,$01 Terminator.
  $ADD8,$01 Return.
N $ADD9 Report score is a "#STR#($ADDF,$02,$0D)".
@ $ADD9 label=Report_MissedBoard
  $ADD9,$03 Call #R$964C.
@ $ADDC label=Report_MissedBoard_PrintAt
B $ADDC,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ADDF,$0D #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$0D)))(missed-board)
B $ADEC,$01 Terminator.
  $ADED,$01 Return.
N $ADEE Report score is a "#STR#($ADFC,$01,$06)".
@ $ADEE label=Report_Bullseye
  $ADEE,$08 Write #REGbc to *#R$ADF9+#N$01/ #N$02 (co-ordinates).
  $ADF6,$03 Call #R$964C.
@ $ADF9 label=Report_Bullseye_PrintAt
B $ADF9,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $ADFC,$06 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$06)))(bull)
B $AE02,$01 Terminator.
  $AE03,$01 Return.

c $AE04 Long Pause
@ $AE04 label=LongPause
  $AE04,$02 Set a repeat counter in #REGb for #N$03 loops.
@ $AE06 label=LongPause_RepeatLoop
  $AE06,$03 Set a delay counter in #REGhl to #N$FFFF.
. We count down from this value to zero three times.
@ $AE09 label=LongPause_DelayLoop
  $AE09,$01 Decrease the delay counter by one.
  $AE0A,$04 Jump back to #R$AE09 until the delay counter is zero.
  $AE0E,$06 Return if bit 4 of *#R$F821 is set.
  $AE14,$02 Decrease the repeat counter by one and loop back to #R$AE06 until
. the repeat counter is zero.
  $AE16,$01 Return.

c $AE17 Print Chalk Score
@ $AE17 label=Print_ChalkScore
D $AE17 Converts four numbers to digits, then writes the first of them on the
. scoreboard. The other three are always zero and never shown.
  $AE17,$03 Point #REGde at #R$AF51.
  $AE1A,$03 Point #REGhl at #R$AF49.
  $AE1D,$02 Set a counter in #REGb for the four numbers.
@ $AE1F label=Print_ChalkScore_Loop
  $AE1F,$01 Stash the number counter on the stack.
  $AE20,$02 Keep the number pointer in #REGbc.
  $AE22,$01 Stash the digits pointer on the stack.
  $AE23,$04 Fetch the number into #REGhl.
  $AE27,$01 Restore the digits pointer from the stack.
  $AE28,$03 Call #R$AEF0.
  $AE2B,$02 Get the number pointer back from #REGbc.
  $AE2D,$03 Move on to the digits for the next number.
  $AE30,$02 Move on to the next number.
  $AE32,$01 Restore the number counter from the stack.
  $AE33,$02 Decrease the number counter by one and loop back to #R$AE1F until
. all four numbers have been converted.
  $AE35,$03 Point #REGde at the digits for the first number.
  $AE38,$03 Call #R$AE3C.
  $AE3B,$01 Return.

c $AE3C Draw Chalk Digits
@ $AE3C label=Draw_ChalkDigits
D $AE3C Draws three digits at the scoreboard position held by #R$AF5D.
R $AE3C DE Pointer to the digits
  $AE3C,$03 Fetch the scoreboard position from *#R$AF5D.
  $AE3F,$02 Stash the position and #REGbc on the stack.
  $AE41,$02 Set a counter in #REGb for the three digits.
@ $AE43 label=Draw_ChalkDigits_Loop
  $AE43,$02 Stash the digit counter and digits pointer on the stack.
  $AE45,$05 Jump to #R$AE5B if this digit is a space.
  $AE4A,$08 Multiply the digit by two and add it to #R$AF5F.
  $AE52,$03 Fetch the address of the chalk strokes for this digit.
  $AE55,$03 Point #REGix at the chalk strokes (using the stack).
  $AE58,$03 Call #R$AE6E.
@ $AE5B label=Draw_ChalkDigits_Next
  $AE5B,$01 Restore the digits pointer from the stack.
  $AE5C,$01 Move on to the next digit.
  $AE5D,$08 Move the scoreboard position right by two columns.
  $AE65,$01 Restore the digit counter from the stack.
  $AE66,$02 Decrease the digit counter by one and loop back to #R$AE43 until all
. three digits have been drawn.
  $AE68,$02 Restore #REGbc and the original position from the stack.
  $AE6A,$03 Write the original position back to *#R$AF5D.
  $AE6D,$01 Return.

c $AE6E Draw Chalk Digit
@ $AE6E label=Draw_ChalkDigit
D $AE6E Draws a digit one dot at a time, with a short delay after each one, so
. that it looks as though it's being written in chalk.
R $AE6E IX Pointer to the chalk strokes
  $AE6E,$03 Stash #REGhl, #REGbc and #REGde on the stack.
  $AE71,$03 Set a counter in #REGb for the number of dots.
  $AE74,$02 Move on to the first dot.
@ $AE76 label=Draw_ChalkDigit_Loop
  $AE76,$01 Stash the dot counter on the stack.
  $AE77,$03 Call #R$AEA3.
  $AE7A,$03 Fetch the X position of the dot, in pixels.
  $AE7D,$03 Call #R$AEAF.
  $AE80,$04 Fetch the scoreboard position from *#R$AF5D.
N $AE84 On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $AE84,$03 Call #R$A8AE.
  $AE87,$03 Fetch the Y position of the dot, in pixels.
  $AE8A,$04 Move on to the next dot.
  $AE8E,$03 Call #R$AEC3.
  $AE91,$03 Call #R$AECC.
  $AE94,$03 Set a delay counter in #REGbc of #N$03E8.
@ $AE97 label=Draw_ChalkDigit_Delay
  $AE97,$01 Decrease the delay counter by one.
  $AE98,$04 Jump back to #R$AE97 until the delay counter is zero.
  $AE9C,$01 Restore the dot counter from the stack.
  $AE9D,$02 Decrease the dot counter by one and loop back to #R$AE76 until the
. whole digit has been drawn.
  $AE9F,$03 Restore #REGde, #REGbc and #REGhl from the stack.
  $AEA2,$01 Return.

c $AEA3 Copy Chalk Dot
@ $AEA3 label=Copy_ChalkDot
  $AEA3,$0B Copy #N($0008,$04,$04) bytes of data from #R$8F55 to #R$8F5D.
  $AEAE,$01 Return.

c $AEAF Move Chalk Dot Right
@ $AEAF label=MoveChalkDotRight
R $AEAF A Number of pixels to move the dot by
  $AEAF,$02 Return if the dot doesn't need to be moved.
@ $AEB1 label=MoveChalkDotRight_PixelLoop
  $AEB1,$03 Point #REGhl at #R$8F5D.
  $AEB4,$02 Set a counter in #REGb for the four pixel lines.
@ $AEB6 label=MoveChalkDotRight_LineLoop
  $AEB6,$01 Reset the carry flag, so that a blank pixel is moved in at the left.
  $AEB7,$06 Rotate both bytes of this line right by one pixel.
  $AEBD,$02 Decrease the line counter by one and loop back to #R$AEB6 until
. every line has been moved.
  $AEBF,$01 Decrease the pixel counter by one.
  $AEC0,$02 Jump back to #R$AEB1 until the dot has been moved all of the way.
  $AEC2,$01 Return.

c $AEC3 Move Screen Pointer Down
@ $AEC3 label=MoveScreenPointerDown
R $AEC3 A Number of pixel lines to move down by
R $AEC3 HL Screen buffer address
R $AEC3 O:HL New screen buffer address
  $AEC3,$02 Return if the pointer doesn't need to be moved.
  $AEC5,$01 Set a counter in #REGb for the number of lines.
@ $AEC6 label=MoveScreenPointerDown_Loop
  $AEC6,$03 Call #R$A8CC.
  $AEC9,$02 Decrease the line counter by one and loop back to #R$AEC6 until the
. pointer has been moved all of the way.
  $AECB,$01 Return.

c $AECC Draw Chalk Dot
@ $AECC label=Draw_ChalkDot
R $AECC HL Screen buffer address
  $AECC,$03 Point #REGde at #R$8F5D.
N $AECF Draw each of the four pixel lines.
  $AECF,$03 Call #R$AEE5.
  $AED2,$03 Call #R$A8CC.
  $AED5,$03 Call #R$AEE5.
  $AED8,$03 Call #R$A8CC.
  $AEDB,$03 Call #R$AEE5.
  $AEDE,$03 Call #R$A8CC.
  $AEE1,$03 Call #R$AEE5.
  $AEE4,$01 Return.

c $AEE5 Draw Chalk Dot Line
@ $AEE5 label=Draw_ChalkDotLine
R $AEE5 DE Pointer to the dot graphic
R $AEE5 HL Screen buffer address
  $AEE5,$03 Merge the first byte of the dot with the screen.
  $AEE8,$01 Move on to the next column.
  $AEE9,$01 Move on to the next byte of the dot.
  $AEEA,$03 Merge the second byte of the dot with the screen.
  $AEED,$01 Move back to the first column.
  $AEEE,$01 Move on to the next line of the dot.
  $AEEF,$01 Return.

c $AEF0 Convert Number To Digits
@ $AEF0 label=ConvertNumberToDigits
D $AEF0 Splits a number into three separate digits, with spaces in place of any
. leading zeros.
R $AEF0 DE Pointer to where the digits are written
R $AEF0 HL Number to convert
  $AEF0,$03 Stash #REGhl, #REGde and #REGbc on the stack.
N $AEF3 Count how many hundreds there are.
  $AEF3,$02 Write #N$00 to the hundreds digit.
  $AEF5,$03 Set #REGbc to one hundred.
@ $AEF8 label=ConvertNumber_Hundreds_Loop
  $AEF8,$06 Jump to #R$AF06 if there's less than one hundred left.
  $AEFE,$03 Subtract one hundred from the number.
  $AF01,$03 Increment the hundreds digit by one.
  $AF04,$02 Jump back to #R$AEF8.
N $AF06 The hundreds are done, so check for a leading zero.
@ $AF06 label=ConvertNumber_CheckHundreds
  $AF06,$03 Jump to #R$AF0B if the hundreds digit isn't zero.
  $AF09,$02 Swap the leading zero for a space.
@ $AF0B label=ConvertNumber_StoreHundreds
  $AF0B,$01 Write the hundreds digit.
N $AF0C Count how many tens there are.
  $AF0C,$01 Move on to the tens digit.
  $AF0D,$02 Write #N$00 to the tens digit.
  $AF0F,$03 Set #REGbc to ten.
@ $AF12 label=ConvertNumber_Tens_Loop
  $AF12,$06 Jump to #R$AF20 if there's less than ten left.
  $AF18,$03 Subtract ten from the number.
  $AF1B,$03 Increment the tens digit by one.
  $AF1E,$02 Jump back to #R$AF12.
N $AF20 The tens are done. A zero here is only a leading zero if the hundreds
. digit is a space.
@ $AF20 label=ConvertNumber_CheckTens
  $AF20,$02 Keep the tens digit in #REGb.
  $AF22,$02 Jump to #R$AF2F if the tens digit isn't zero.
  $AF24,$07 Jump to #R$AF2F if the hundreds digit isn't a space.
  $AF2B,$02 Swap the leading zero for a space.
  $AF2D,$02 Jump to #R$AF30.
N $AF2F The tens digit does need to be shown.
@ $AF2F label=ConvertNumber_KeepTens
  $AF2F,$01 Get the tens digit back from #REGb.
@ $AF30 label=ConvertNumber_StoreTens
  $AF30,$01 Write the tens digit.
N $AF31 Whatever is left is the units digit.
  $AF31,$01 Move on to the units digit.
  $AF32,$02 Write the units digit.
  $AF34,$03 Restore #REGbc, #REGde and #REGhl from the stack.
  $AF37,$01 Return.
N $AF38 Nothing calls this routine. It adds up the first three numbers and
. stores the result as the fourth.
@ $AF38 label=AddScores_Unused
  $AF38,$03 Fetch *#R$AF49.
  $AF3B,$04 Fetch *#R$AF4B.
  $AF3F,$04 Fetch *#R$AF4D.
  $AF43,$02 Add all three together.
  $AF45,$03 Write the result to *#R$AF4F.
  $AF48,$01 Return.

g $AF49 Chalk Score Numbers
@ $AF49 label=ChalkScore_Number
D $AF49 The number to write on the scoreboard, followed by three more which
. aren't used.
B $AF49,$02,$01
W $AF4B,$02
W $AF4D,$02
W $AF4F,$02

g $AF51 Chalk Score Digits
@ $AF51 label=ChalkScore_Digits
D $AF51 The digits of the four numbers from #R$AF49.
B $AF51,$0C,$03

g $AF5D Scoreboard Position
@ $AF5D label=Scoreboard_Position
D $AF5D The character column and row where the next number is written.
B $AF5D,$02,$01

g $AF5F Table: Chalk Strokes
@ $AF5F label=Table_ChalkStrokes
D $AF5F Pointers to the chalk strokes for each digit.
W $AF5F,$02 #N((#PC-$AF5F)/$02): #R(#PEEK(#PC)+#PEEK(#PC+$01)*$100).
L $AF5F,$02,$0A

b $AF73 Graphics: Dart Pointer
@ $AF73 label=Graphics_DartPointer
D $AF73 The dart which points at the current choice on the main menu.
  $AF73,$42,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($AF73-$AFAF-$01-$30){0,0,$C0,$2C}(dart-pointer) }
. UDGTABLE#

c $AFB5 Opponent Aims Dart
@ $AFB5 label=OpponentAimsDart
D $AFB5 Picks what the opponent aims at from the total which is left, then works
. out where the dart really lands. The better the opponent, the more often it
. lands in the right place.
  $AFB5,$04 Write #N$00 to *#R$B417.
  $AFB9,$03 Fetch the opponent's total from *#R$B40A.
  $AFBC,$09 Jump to #R$AFD6 if the total is lower than #N$6E.
N $AFC5 The total is still high, so aim for treble twenty.
  $AFC5,$02 Set the target to #N$14.
  $AFC7,$07 Point #REGix at the skill data for trebles from *#R$B431 (using the
. stack).
  $AFCE,$02 Set #REGc to aim for a treble.
  $AFD0,$03 Call #R$B29C.
  $AFD3,$03 Jump to #R$B0BA.
N $AFD6 The total is low enough to start thinking about how to finish.
@ $AFD6 label=AimDart_CheckFinish
  $AFD6,$06 Jump to #R$B068 if the total is lower than #N$32.
  $AFDC,$05 Write #N$FF to *#R$B416.
  $AFE1,$08 Jump to #R$B05C if the total is exactly the value of the bullseye
. (*#R$B41A).
  $AFE9,$02 Find how much would be left after hitting the bullseye.
  $AFEB,$04 Jump to #R$AFFE if this is #N$15 or higher.
N $AFEF Aim for the single which leaves exactly enough for the bullseye.
  $AFEF,$07 Point #REGix at the skill data for singles from *#R$B433 (using the
. stack).
  $AFF6,$02 Set #REGc to aim for a single.
  $AFF8,$03 Call #R$B29C.
  $AFFB,$03 Jump to #R$B0BA.
N $AFFE Could a double leave exactly enough for the bullseye?
@ $AFFE label=AimDart_CheckDouble
  $AFFE,$05 Jump to #R$B016 if there's too much for a double.
  $B003,$04 Jump to #R$B016 if it's an odd number.
  $B007,$02 Halve the number to find which double to aim for.
  $B009,$07 Point #REGix at the skill data for doubles from *#R$B437 (using the
. stack).
  $B010,$03 Call #R$B342.
  $B013,$03 Jump to #R$B0BA.
N $B016 Could a treble leave exactly enough for the bullseye?
@ $B016 label=AimDart_CheckTreble
  $B016,$01 Keep the number in #REGd.
  $B017,$02 Set the result of the division in #REGc to #N$00.
  $B019,$02 Take off the first three.
@ $B01B label=AimDart_DivideByThree_Loop
  $B01B,$01 Increment the result by one.
  $B01C,$02 Subtract three from the number.
  $B01E,$02 Jump to #R$B024 if it divides by three exactly.
  $B020,$02 Jump to #R$B035 if it doesn't.
  $B022,$02 Jump back to #R$B01B.
N $B024 The number divides by three, so aim for that treble.
@ $B024 label=AimDart_Treble
  $B024,$01 Count the last three which was taken off.
  $B025,$01 Set the target to the result of the division.
  $B026,$07 Point #REGix at the skill data for trebles from *#R$B431 (using the
. stack).
  $B02D,$02 Set #REGc to aim for a treble.
  $B02F,$03 Call #R$B29C.
  $B032,$03 Jump to #R$B0BA.
N $B035 There's no way to leave the bullseye with one dart, so just score as
. many as possible.
@ $B035 label=AimDart_ScoreHigh
  $B035,$01 Get the number back from #REGd.
  $B036,$04 Jump to #R$B04B if it's an odd number.
N $B03A It's an even number, so aim for treble twenty.
  $B03A,$02 Set the target to #N$14.
  $B03C,$07 Point #REGix at the skill data for trebles from *#R$B431 (using the
. stack).
  $B043,$02 Set #REGc to aim for a treble.
  $B045,$03 Call #R$B29C.
  $B048,$03 Jump to #R$B0BA.
N $B04B It's an odd number, so aim for treble nineteen to make the total even.
@ $B04B label=AimDart_TrebleNineteen
  $B04B,$02 Set the target to #N$13.
  $B04D,$07 Point #REGix at the skill data for trebles from *#R$B431 (using the
. stack).
  $B054,$02 Set #REGc to aim for a treble.
  $B056,$03 Call #R$B29C.
  $B059,$03 Jump to #R$B0BA.
N $B05C The bullseye would win the leg.
@ $B05C label=AimDart_Bullseye
  $B05C,$07 Point #REGix at the skill data for the bullseye from *#R$B439 (using
. the stack).
  $B063,$03 Call #R$B3B6.
  $B066,$02 Jump to #R$B0BA.
N $B068 The total is lower than fifty. The highest double is forty, so check
. which side of that it is.
@ $B068 label=AimDart_LowTotal
  $B068,$05 Jump to #R$B073 if the total is lower than #N$29.
  $B06D,$04 Jump to #R$B09A if the total is an even number.
  $B071,$02 Jump to #R$B079.
N $B073 An even total can be finished with a double straight away.
@ $B073 label=AimDart_CheckEven
  $B073,$04 Jump to #R$B0AA if the total is an even number.
  $B077,$02 Jump to #R$B08A.
N $B079 The total is odd and over forty, so aim for a single nineteen to make it
. even.
@ $B079 label=AimDart_SingleNineteen
  $B079,$02 Set the target to #N$13.
  $B07B,$07 Point #REGix at the skill data for singles from *#R$B433 (using the
. stack).
  $B082,$02 Set #REGc to aim for a single.
  $B084,$03 Call #R$B29C.
  $B087,$03 Jump to #R$B0BA.
N $B08A The total is odd and below forty, so aim for a single one to make it
. even.
@ $B08A label=AimDart_SingleOne
  $B08A,$02 Set the target to #N$01.
  $B08C,$07 Point #REGix at the skill data for singles from *#R$B433 (using the
. stack).
  $B093,$02 Set #REGc to aim for a single.
  $B095,$03 Call #R$B29C.
  $B098,$02 Jump to #R$B0BA.
N $B09A The total is even and over forty, so aim for a single twenty to bring it
. within reach of a double.
@ $B09A label=AimDart_SingleTwenty
  $B09A,$02 Set the target to #N$14.
  $B09C,$07 Point #REGix at the skill data for singles from *#R$B433 (using the
. stack).
  $B0A3,$02 Set #REGc to aim for a single.
  $B0A5,$03 Call #R$B29C.
  $B0A8,$02 Jump to #R$B0BA.
N $B0AA Aim for the double which wins the leg.
@ $B0AA label=AimDart_WinningDouble
  $B0AA,$03 Halve the total to find which double to aim for.
  $B0AD,$07 Point #REGix at the skill data for doubles from *#R$B437 (using the
. stack).
  $B0B4,$03 Call #R$B342.
  $B0B7,$03 Jump to #R$B0BA.
N $B0BA The dart has landed, so check whether the opponent has gone bust. This
. is only possible once *#R$B416 has been set.
@ $B0BA label=AimDart_CheckBust
  $B0BA,$07 Jump to #R$B0DC if the opponent's total is still too high to go
. bust.
  $B0C1,$05 Jump to #R$B0D1 if the new total has gone below zero.
  $B0C6,$04 Jump to #R$B0DC if there are two or more left.
  $B0CA,$07 Jump to #R$B0E0 if the dart was a winning one (bit 0 of *#R$B412 is
. set).
N $B0D1 The opponent has gone bust, so put back the last total which was saved.
@ $B0D1 label=AimDart_Bust
  $B0D1,$06 Write *#R$B40E to *#R$B40A.
  $B0D7,$05 Write #N$01 to *#R$B417.
@ $B0DC label=AimDart_NotWon
  $B0DC,$04 Write #N$00 to *#R$B412.
N $B0E0 Save the total after every third dart.
@ $B0E0 label=AimDart_CountDart
  $B0E0,$01 Stash the new total on the stack.
  $B0E1,$04 Fetch the dart number from *#R$B415 and increment it by one.
  $B0E5,$04 Jump to #R$B0ED if this isn't the third dart.
  $B0E9,$03 Write the new total to *#R$B40E.
  $B0EC,$01 Go back to the first dart.
@ $B0ED label=AimDart_StoreDartNumber
  $B0ED,$03 Write the dart number to *#R$B415.
  $B0F0,$01 Restore the new total from the stack.
N $B0F1 Convert everything which is shown on the screen to digits.
  $B0F1,$03 Point #REGde at #R$ACF6.
  $B0F4,$03 Write the new total to *#R$B40A.
  $B0F7,$03 Call #R$AEF0.
  $B0FA,$03 Point #REGde at #R$AD0E.
  $B0FD,$06 Fetch the number which was aimed at from *#R$B410.
  $B103,$03 Call #R$AEF0.
  $B106,$03 Point #REGde at #R$AD36.
  $B109,$06 Fetch the score from *#R$B40C.
  $B10F,$03 Call #R$AEF0.
  $B112,$03 Point #REGde at #R$AD75.
  $B115,$06 Fetch the number which was hit from *#R$B411.
  $B11B,$03 Call #R$AEF0.
N $B11E Convert the total to ASCII.
  $B11E,$02 Set a counter in #REGb for the three digits.
  $B120,$03 Point #REGhl at #R$ACF6.
@ $B123 label=AimDart_ConvertTotal_Loop
  $B123,$05 Jump to #R$B12B if this digit is a space.
  $B128,$03 Convert the digit to ASCII and write it back.
@ $B12B label=AimDart_ConvertTotal_Next
  $B12B,$01 Move on to the next digit.
  $B12C,$02 Decrease the digit counter by one and loop back to #R$B123 until all
. three digits have been converted.
N $B12E Convert the number which was aimed at to ASCII.
  $B12E,$02 Set a counter in #REGb for the three digits.
  $B130,$03 Point #REGhl at #R$AD0E.
@ $B133 label=AimDart_ConvertTarget_Loop
  $B133,$05 Jump to #R$B13B if this digit is a space.
  $B138,$03 Convert the digit to ASCII and write it back.
@ $B13B label=AimDart_ConvertTarget_Next
  $B13B,$01 Move on to the next digit.
  $B13C,$02 Decrease the digit counter by one and loop back to #R$B133 until all
. three digits have been converted.
N $B13E Convert the score to ASCII.
  $B13E,$02 Set a counter in #REGb for the three digits.
  $B140,$03 Point #REGhl at #R$AD36.
@ $B143 label=AimDart_ConvertScore_Loop
  $B143,$05 Jump to #R$B14B if this digit is a space.
  $B148,$03 Convert the digit to ASCII and write it back.
@ $B14B label=AimDart_ConvertScore_Next
  $B14B,$01 Move on to the next digit.
  $B14C,$02 Decrease the digit counter by one and loop back to #R$B143 until all
. three digits have been converted.
N $B14E Convert the number which was hit to ASCII.
  $B14E,$02 Set a counter in #REGb for the three digits.
  $B150,$03 Point #REGhl at #R$AD75.
@ $B153 label=AimDart_ConvertHit_Loop
  $B153,$05 Jump to #R$B15B if this digit is a space.
  $B158,$03 Convert the digit to ASCII and write it back.
@ $B15B label=AimDart_ConvertHit_Next
  $B15B,$01 Move on to the next digit.
  $B15C,$02 Decrease the digit counter by one and loop back to #R$B153 until all
. three digits have been converted.
N $B15E These numbers never have more than two digits, so the first character is
. always free to hold the type of score.
  $B15E,$06 Write *#R$B418 to *#R$AD0E.
  $B164,$06 Write *#R$B419 to *#R$AD75.
  $B16A,$01 Return.

c $B16B Handler: Opponent Wins
@ $B16B label=Handler_OpponentWins
  $B16B,$01 Drop the return address from the stack, as this doesn't go back to
. the opponent's turn.
  $B16C,$04 Write #N$00 to *#R$B412.
  $B170,$03 Call #R$AC52.
  $B173,$03 Call #R$964C.
B $B176,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
@ $B179 label=Messaging_OpponentName_Wins
T $B179,$16 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$16)))(wins)
B $B18F,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $B192,$10 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$10)))(hard-luck)
B $B1A2,$01 Terminator.
  $B1A3,$03 Call #R$AE04.
  $B1A6,$04 Increment *#R$9AA7 by one.
  $B1AA,$06 Jump to #R$AADC if the opponent hasn't won two legs yet.
  $B1B0,$02 Write #N$00 to *#R$9AA7.
N $B1B2 The player is out of the tournament, so show their rating. This depends
. on the round they reached, and how many darts they threw in the last leg.
  $B1B2,$03 Fetch the round from *#R$9AB4.
  $B1B5,$04 Jump to #R$B1C1 if this was the final.
  $B1B9,$04 Jump to #R$B1D2 if this was the semi finals.
  $B1BD,$04 Jump to #R$B1E3 if this was the quarter finals.
N $B1C1 Check if the players rating is "#STR$B278,$08($b==$5B)".
@ $B1C1 label=CheckRating_MegaPlayer
  $B1C1,$07 Jump to #R$B1CD if *#R$9AA9 is greater than or equal to #N$0D.
N $B1C8 Sets the rating: "#STR$B28A,$08($b==$5B)".
@ $B1C8 label=SetRating_AsRedHot
  $B1C8,$03 Point #REGhl at #R$B28A.
  $B1CB,$02 Jump to #R$B1F2.
N $B1CD Sets the rating: "#STR$B278,$08($b==$5B)".
@ $B1CD label=SetRating_AsAMegaPlayer
  $B1CD,$03 Point #REGhl at #R$B278.
  $B1D0,$02 Jump to #R$B1F2.
N $B1D2 Check if the players rating is "#STR$B254,$08($b==$5B)".
@ $B1D2 label=CheckRating_Amateur
  $B1D2,$07 Jump to #R$B1DE if *#R$9AA9 is greater than or equal to #N$0D.
N $B1D9 Sets the rating: "#STR$B266,$08($b==$5B)".
@ $B1D9 label=SetRating_AsANovice
  $B1D9,$03 Point #REGhl at #R$B266.
  $B1DC,$02 Jump to #R$B1F2.
N $B1DE Sets the rating: "#STR$B254,$08($b==$5B)".
@ $B1DE label=SetRating_AsAnAmateur
  $B1DE,$03 Point #REGhl at #R$B254.
  $B1E1,$02 Jump to #R$B1F2.
N $B1E3 Check if the players rating is "#STR$B230,$08($b==$5B)".
@ $B1E3 label=CheckRating_Wally
  $B1E3,$07 Jump to #R$B1EF if *#R$9AA9 is greater than or equal to #N$0D.
N $B1EA Sets the rating: "#STR$B242,$08($b==$5B)".
@ $B1EA label=SetRating_AsADipstick
  $B1EA,$03 Point #REGhl at #R$B242.
  $B1ED,$02 Jump to #R$B1F2.
N $B1EF Sets the rating: "#STR$B230,$08($b==$5B)".
@ $B1EF label=SetRating_AsAWally
  $B1EF,$03 Point #REGhl at #R$B230.
N $B1F2 Every rating ends up here, to be copied into the message.
@ $B1F2 label=CopyToRatingString
  $B1F2,$08 Copy #N($0012,$04,$04) bytes of data from the chosen rating to
. #R$B217.
N $B1FA Print the rating messaging.
  $B1FA,$03 Call #R$964C.
B $B1FD,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B200,$02 INK: #INK(#PEEK(#PC+$01)).
B $B202,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $B204,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $B206,$01 #R$97D5(CLEAR SCREEN).
T $B207,$0D #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0D)))(you-are-rated)
B $B214,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
N $B217 See #R$B230 for the ratings.
@ $B217 label=Messaging_Rating
T $B217,$12 "#STR#(#PC,$04,$12)".
B $B229,$01 Terminator.
  $B22A,$03 Call #R$AE04.
  $B22D,$03 Jump to #R$933F.

t $B230 Messaging: Ratings
@ $B230 label=Messaging_AsAWally
  $B230,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$02,$12)))(as-a-wally)
@ $B242 label=Messaging_AsADipstick
  $B242,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$02,$12)))(as-a-dipstick)
@ $B254 label=Messaging_AsAnAmateur
  $B254,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$02,$12)))(as-an-amateur)
@ $B266 label=Messaging_AsANovice
  $B266,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$02,$12)))(as-a-novice)
@ $B278 label=Messaging_AsAMegaPlayer
  $B278,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$02,$12)))(as-a-mega-player)
@ $B28A label=Messaging_AsRedHot
  $B28A,$12 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$02,$12)))(as-red-hot)

c $B29C Opponent Throws At Number
@ $B29C label=OpponentThrowsAtNumber
D $B29C Throws a dart at a single or treble. A random number from #N$00 to #N$C7
. is checked against the opponent's six skill values, in this order: single,
. treble, single of the number before it on the board, treble of the number
. before, single of the number after, and treble of the number after. If it's
. higher than all of them, the dart lands in the double.
R $B29C A Number to aim at
R $B29C C #N$FF for a treble, or #N$00 for a single
R $B29C HL Opponent's total
R $B29C IX Pointer to the skill data
R $B29C O:HL Opponent's new total
  $B29C,$01 Stash the total on the stack.
  $B29D,$01 Keep the target in #REGd.
  $B29E,$04 Jump to #R$B2AC if the opponent is aiming for a single.
  $B2A2,$03 Write the target to *#R$B410.
  $B2A5,$05 Write "#CHR$54" (for treble) to *#R$B418.
  $B2AA,$02 Jump to #R$B2B4.
N $B2AC The opponent is aiming for a single.
@ $B2AC label=ThrowAtNumber_AimSingle
  $B2AC,$03 Write the target to *#R$B410.
  $B2AF,$05 Write "#CHR$53" (for single) to *#R$B418.
N $B2B4 Throw the dart.
@ $B2B4 label=ThrowAtNumber_Throw
  $B2B4,$01 Get the target back from #REGd.
  $B2B5,$03 Call #R$B402.
  $B2B8,$06 Call #R$A875 with #REGde=#N($00C8,$04,$04).
N $B2BE Did it land in the single?
  $B2BE,$05 Jump to #R$B2CE if the random number isn't lower than the first
. skill value.
  $B2C3,$05 Write "#CHR$53" (for single) to *#R$B419.
  $B2C8,$04 Write the number to *#R$B411.
  $B2CC,$02 Jump to #R$B337.
N $B2CE Did it land in the treble?
@ $B2CE label=ThrowAtNumber_CheckTreble
  $B2CE,$05 Jump to #R$B2E1 if the random number isn't lower than the second
. skill value.
  $B2D3,$05 Write "#CHR$54" (for treble) to *#R$B419.
  $B2D8,$04 Write the number to *#R$B411.
  $B2DC,$03 Multiply the number by three.
  $B2DF,$02 Jump to #R$B337.
N $B2E1 Did it land in the single of the number before?
@ $B2E1 label=ThrowAtNumber_CheckPreviousSingle
  $B2E1,$05 Jump to #R$B2F2 if the random number isn't lower than the third
. skill value.
  $B2E6,$05 Write "#CHR$53" (for single) to *#R$B419.
  $B2EB,$01 Move back to the number before the target.
  $B2EC,$04 Write the number to *#R$B411.
  $B2F0,$02 Jump to #R$B337.
N $B2F2 Did it land in the treble of the number before?
@ $B2F2 label=ThrowAtNumber_CheckPreviousTreble
  $B2F2,$05 Jump to #R$B306 if the random number isn't lower than the fourth
. skill value.
  $B2F7,$05 Write "#CHR$54" (for treble) to *#R$B419.
  $B2FC,$01 Move back to the number before the target.
  $B2FD,$04 Write the number to *#R$B411.
  $B301,$03 Multiply the number by three.
  $B304,$02 Jump to #R$B337.
N $B306 Did it land in the single of the number after?
@ $B306 label=ThrowAtNumber_CheckNextSingle
  $B306,$05 Jump to #R$B317 if the random number isn't lower than the fifth
. skill value.
  $B30B,$05 Write "#CHR$53" (for single) to *#R$B419.
  $B310,$01 Move on to the number after the target.
  $B311,$04 Write the number to *#R$B411.
  $B315,$02 Jump to #R$B337.
N $B317 Did it land in the treble of the number after?
@ $B317 label=ThrowAtNumber_CheckNextTreble
  $B317,$05 Jump to #R$B32B if the random number isn't lower than the last skill
. value.
  $B31C,$05 Write "#CHR$54" (for treble) to *#R$B419.
  $B321,$01 Move on to the number after the target.
  $B322,$04 Write the number to *#R$B411.
  $B326,$03 Multiply the number by three.
  $B329,$02 Jump to #R$B337.
N $B32B The only thing left is the double.
@ $B32B label=ThrowAtNumber_Double
  $B32B,$02 Keep the number in #REGd.
  $B32D,$05 Write "#CHR$44" (for double) to *#R$B419.
  $B332,$04 Write the number to *#R$B411.
  $B336,$01 Multiply the number by two.
N $B337 The score for the dart is in #REGa, so take it away from the total.
@ $B337 label=ThrowAtNumber_Subtract
  $B337,$01 Restore the total from the stack.
  $B338,$06 Subtract the score from the total.
  $B33E,$03 Write the score to *#R$B40C.
  $B341,$01 Return.

c $B342 Opponent Throws At Double
@ $B342 label=OpponentThrowsAtDouble
D $B342 Throws a dart at a double. The first two of the four skill values are
. meant to decide whether it lands on the right number, and the last two decide
. whether it lands in the double, the single, or misses the board.
R $B342 A Number to aim at
R $B342 HL Opponent's total
R $B342 IX Pointer to the skill data
R $B342 O:HL Opponent's new total
  $B342,$01 Stash the total on the stack.
  $B343,$03 Write the target to *#R$B410.
  $B346,$01 Keep the target in #REGd.
  $B347,$05 Write "#CHR$44" (for double) to *#R$B418.
  $B34C,$01 Get the target back from #REGd.
  $B34D,$03 Call #R$B402.
N $B350 The routine at #R$B402 returns with the target still in #REGa, so it's
. the target, and not a random number, which is checked here. The skill values
. are all higher than twenty, so the dart always lands on the right number.
  $B350,$05 Jump to #R$B36C if it isn't lower than the first skill value.
  $B355,$04 Write the number to *#R$B411.
  $B359,$03 Call #R$B38E.
  $B35C,$01 Keep the score in #REGd.
  $B35D,$07 Jump to #R$B369 if the dart didn't land in the double.
  $B364,$05 Write #N$FF to *#R$B412, as this might be the winning dart.
@ $B369 label=ThrowAtDouble_GetScore
  $B369,$01 Get the score back from #REGd.
  $B36A,$02 Jump to #R$B383.
N $B36C Did it land on the number before?
@ $B36C label=ThrowAtDouble_CheckPrevious
  $B36C,$05 Jump to #R$B37B if it isn't lower than the second skill value.
  $B371,$01 Move back to the number before the target.
  $B372,$04 Write the number to *#R$B411.
  $B376,$03 Call #R$B38E.
  $B379,$02 Jump to #R$B383.
N $B37B It landed on the number after.
@ $B37B label=ThrowAtDouble_Next
  $B37B,$01 Move on to the number after the target.
  $B37C,$04 Write the number to *#R$B411.
  $B380,$03 Call #R$B38E.
N $B383 The score for the dart is in #REGa, so take it away from the total.
@ $B383 label=ThrowAtDouble_Subtract
  $B383,$01 Restore the total from the stack.
  $B384,$03 Write the score to *#R$B40C.
  $B387,$06 Subtract the score from the total.
  $B38D,$01 Return.
N $B38E Decide how close to the double the dart landed.
@ $B38E label=ThrowAtDouble_PickRing
  $B38E,$01 Keep the number in #REGb.
  $B38F,$05 Call #R$A875 with #REGe=#N$C8.
  $B394,$05 Jump to #R$B3A2 if the random number isn't lower than the third
. skill value.
  $B399,$05 Write "#CHR$44" (for double) to *#R$B419.
  $B39E,$02 Multiply the number by two.
  $B3A0,$02 Jump to #R$B3B5.
N $B3A2 It missed the double, but did it land in the single?
@ $B3A2 label=ThrowAtDouble_CheckSingle
  $B3A2,$05 Jump to #R$B3AF if the random number isn't lower than the last skill
. value.
  $B3A7,$05 Write "#CHR$53" (for single) to *#R$B419.
  $B3AC,$01 Set the score to the number.
  $B3AD,$02 Jump to #R$B3B5.
N $B3AF It missed the scoring area completely.
@ $B3AF label=ThrowAtDouble_Missed
  $B3AF,$05 Write "#CHR$4D" (for missed board) to *#R$B419.
  $B3B4,$01 Set the score to #N$00.
@ $B3B5 label=ThrowAtDouble_Return
  $B3B5,$01 Return.

c $B3B6 Opponent Throws At Bullseye
@ $B3B6 label=OpponentThrowsAtBullseye
D $B3B6 Throws a dart at the bullseye. If it misses both the bullseye and the
. outer bull, it lands in the single of a random number.
R $B3B6 HL Opponent's total
R $B3B6 IX Pointer to the skill data
R $B3B6 O:HL Opponent's new total
  $B3B6,$01 Stash the total on the stack.
  $B3B7,$04 Write the target to *#R$B410.
  $B3BB,$05 Write "#CHR$42" (for bull) to *#R$B418.
  $B3C0,$01 This has no effect, as #REGa is replaced by the random number.
  $B3C1,$06 Call #R$A875 with #REGde=#N($00C8,$04,$04).
  $B3C7,$05 Jump to #R$B3DA if the random number isn't lower than the first
. skill value.
  $B3CC,$05 Write "#CHR$42" (for bull) to *#R$B419.
  $B3D1,$05 Write #N$FF to *#R$B412, as this is the winning dart.
  $B3D6,$02 Set the score to #N$32.
  $B3D8,$02 Jump to #R$B3F4.
N $B3DA It missed the bullseye, but did it land in the outer bull?
@ $B3DA label=ThrowAtBullseye_CheckOuter
  $B3DA,$05 Jump to #R$B3E8 if the random number isn't lower than the second
. skill value.
  $B3DF,$05 Write "#CHR$42" (for bull) to *#R$B419.
  $B3E4,$02 Set the score to #N$19.
  $B3E6,$02 Jump to #R$B3F4.
N $B3E8 It missed both of them, so pick any number from one to nineteen.
@ $B3E8 label=ThrowAtBullseye_Missed
  $B3E8,$03 Set the limit for the random number in #REGde.
  $B3EB,$05 Write "#CHR$53" (for single) to *#R$B419.
  $B3F0,$03 Call #R$A875.
  $B3F3,$01 Add one, as the random number starts from #N$00.
N $B3F4 The score for the dart is in #REGa, so take it away from the total.
@ $B3F4 label=ThrowAtBullseye_Subtract
  $B3F4,$03 Write the score to *#R$B40C.
  $B3F7,$03 Write the score to *#R$B411.
  $B3FA,$01 Restore the total from the stack.
  $B3FB,$06 Subtract the score from the total.
  $B401,$01 Return.

c $B402 Find Number On Board
@ $B402 label=FindNumberOnBoard
R $B402 A Number to find
R $B402 O:HL Pointer to the number within the board
  $B402,$03 Point #REGhl at #R$B41C.
@ $B405 label=FindNumberOnBoard_Loop
  $B405,$02 Return if this is the right number.
  $B407,$01 Move on to the next number.
  $B408,$02 Jump back to #R$B405.

g $B40A Opponent Current Total
@ $B40A label=Opponent_CurrentTotal
D $B40A How many the opponent has left to score.
W $B40A,$02

g $B40C Opponent Dart Score
@ $B40C label=Opponent_DartScore
D $B40C The score for the opponent's last dart.
B $B40C,$01

u $B40D
  $B40D,$01

g $B40E Opponent Saved Total
@ $B40E label=Opponent_SavedTotal
D $B40E The opponent's total after the last set of three darts, which is put
. back after going bust.
W $B40E,$02

g $B410 Opponent Aimed Number
@ $B410 label=Opponent_AimedNumber
D $B410 The number which the opponent is aiming at.
B $B410,$01

g $B411 Opponent Hit Number
@ $B411 label=Opponent_HitNumber
D $B411 The number which the opponent's dart landed in.
B $B411,$01

g $B412 Opponent Won Flag
@ $B412 label=OpponentWon_Flag
D $B412 Set when the opponent finishes the leg.
B $B412,$01

u $B413
  $B413,$02

g $B415 Opponent Dart Number
@ $B415 label=Opponent_DartNumber
D $B415 How many of the opponent's three darts have been thrown.
B $B415,$01

g $B416 Opponent Finishing Flag
@ $B416 label=OpponentFinishing_Flag
D $B416 Set once the opponent's total is low enough for going bust to be
. possible.
B $B416,$01

g $B417 Opponent Bust Flag
@ $B417 label=OpponentBust_Flag
D $B417 Set when the opponent goes bust.
B $B417,$01

g $B418 Opponent Aimed Type
@ $B418 label=Opponent_AimedType
D $B418 #TABLE(default,centre,centre) { =h Byte | =h Meaning }
. { "#CHR$42" | Bull }
. { "#CHR$44" | Double }
. { "#CHR$53" | Single }
. { "#CHR$54" | Treble }
. TABLE#
B $B418,$01

g $B419 Opponent Hit Type
@ $B419 label=Opponent_HitType
D $B419 As #R$B418, with "#CHR$4D" as well for missing the board.
B $B419,$01

g $B41A Bullseye Value
@ $B41A label=Bullseye_Value
D $B41A The score for hitting the bullseye.
B $B41A,$01

g $B41B Table: Dart Board Numbers
@ $B41B label=Table_DartBoardNumbers
D $B41B The numbers in clockwise order around the dart board. There's an extra
. number at each end, so that the numbers on either side of a target can always
. be found.
B $B41B,$01
@ $B41C label=DartBoardNumbers_Twenty
B $B41C,$14
B $B430,$01

g $B431 Skill Data Pointers
@ $B431 label=SkillData_Trebles
D $B431 Pointers to the current opponent's skill data in #R$CAA3. These are set
. by #R$CAEB.
W $B431,$02 Aiming for a treble.
@ $B433 label=SkillData_Singles
W $B433,$02 Aiming for a single.
@ $B435 label=SkillData_Unused
W $B435,$02 This is set, but never used.
@ $B437 label=SkillData_Doubles
W $B437,$02 Aiming for a double.
@ $B439 label=SkillData_Bullseye
W $B439,$02 Aiming for the bullseye.

u $B43B Unused Skill Data
D $B43B Two more sets of skill data, in the same layout as #R$CAA3. The pointers
. at #R$B431 start off pointing to the first set, but are always changed before
. they're used.
B $B43B,$06
B $B441,$06
B $B447,$06
B $B44D,$04
B $B451,$02
B $B453,$06
B $B459,$06
B $B45F,$06
B $B465,$04
B $B469,$02
W $B46B,$04,$02

b $B46F Table: Opponent Data
@ $B46F label=Table_Opponent_JammyJim
@ $B484 label=Table_Opponent_BeerBellyBill
@ $B499 label=Table_Opponent_DelBoyDesmond
@ $B4AE label=Table_Opponent_MegaMick
@ $B4C3 label=Table_Opponent_DeviousDave
@ $B4D8 label=Table_Opponent_SureShotSidney
@ $B4ED label=Table_Opponent_LimpWristLarry
@ $B502 label=Table_Opponent_TacticalTel
N $B46F "#STR(#PC,$04,$10)".
T $B46F,$10
  $B47F,$01
W $B480,$02
W $B482,$02
L $B46F,$15,$08

c $B517 Initialise Opponent
@ $B517 label=InitialiseOpponent
D $B517 Picks two different opponents at random, for the quarter finals and the
. semi finals.
N $B517 There are seven opponents to pick from here, but the random number only
. goes from #N$00 to #N$05. This means that the last one in the table, Tactical
. Tel, never appears in the game.
  $B517,$05 Call #R$A875 with #REGe=#N$06.
  $B51C,$03 Point #REGhl at the first opponent after Jammy Jim, who only plays
. in the final.
  $B51F,$03 Set the length of the opponent data in #REGde
. (#N($0015,$04,$04) bytes).
  $B522,$01 Keep the opponent ID in #REGc.
  $B523,$02 Set a counter in #REGb of the opponent ID.
  $B525,$02 Jump to #R$B52A if the opponent counter is zero.
@ $B527 label=FindOpponentData_Loop
  $B527,$01 Move #REGhl to the next opponent data block.
  $B528,$02 Decrease the opponent counter by one and loop back to #R$B527 until
. the counter is zero.
N $B52A #REGhl now points to the opponent data block.
@ $B52A label=FoundOpponentData
  $B52A,$03 Write the opponent data pointer to *#R$9B21.
N $B52D Pick a different opponent for the semi finals.
@ $B52D label=PickSecondOpponent
  $B52D,$01 Stash the first opponent ID on the stack.
  $B52E,$05 Call #R$A875 with #REGe=#N$06.
  $B533,$01 Restore the first opponent ID from the stack.
  $B534,$03 Jump back to #R$B52D if the same opponent was picked again.
  $B537,$03 Point #REGhl at the first opponent after Jammy Jim.
  $B53A,$03 Set the length of the opponent data in #REGde
. (#N($0015,$04,$04) bytes).
  $B53D,$02 Set a counter in #REGb of the opponent ID.
  $B53F,$02 Jump to #R$B544 if the opponent counter is zero.
@ $B541 label=FindSecondOpponentData_Loop
  $B541,$01 Move #REGhl to the next opponent data block.
  $B542,$02 Decrease the opponent counter by one and loop back to #R$B541 until
. the counter is zero.
@ $B544 label=FoundSecondOpponentData
  $B544,$03 Write the opponent data pointer to *#R$9B23.
  $B547,$01 Return.

c $B548 Print Match Card
@ $B548 label=Print_MatchCard
N $B548 #PUSHS #SIM(start=$9D33,stop=$A95F)#SIM(start=$B548,stop=$B5A5)
. #UDGTABLE(default)
.   { #SCR$02{$80,$00,$180,$180}(match-card) }
. UDGTABLE# #POPS
N $B548 This first section clears the area of the dart board where the card
. will appear.
. #PUSHS #SIM(start=$9D33,stop=$A95F)#SIM(start=$B548,stop=$B563)
. #UDGTABLE(default)
.   { #SCR$01(match-card-clear) }
. UDGTABLE#
  $B548,$03 Set the co-ordinates in #REGde to #N$04/ #N$0A.
N $B54B On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $B54B,$03 Call #R$A8AE.
  $B54E,$02 Set a counter in #REGb for the #N$80 pixel lines.
@ $B550 label=MatchCard_ClearLoop
  $B550,$02 Stash the line counter and screen buffer pointer on the stack.
  $B552,$03 Set the number of bytes to copy in #REGbc.
  $B555,$02 Point #REGde at the screen buffer pointer (using the stack).
  $B557,$02 Write #N$00 to *#REGhl.
  $B559,$01 Point #REGde at the byte after it.
  $B55A,$02 Clear the rest of this line.
  $B55C,$01 Restore the screen buffer pointer from the stack.
  $B55D,$03 Call #R$A8CC.
  $B560,$01 Restore the line counter from the stack.
  $B561,$02 Decrease the line counter by one and loop back to #R$B550 until the
. area has been cleared.
N $B563 Colour the card background:
. #SIM(start=$B563,stop=$B56E)
. #UDGTABLE(default)
.   { #SCR$01(match-card-1) }
. UDGTABLE#
  $B563,$03 Set the co-ordinates in #REGhl to #N$04/ #N$0A.
  $B566,$03 Set the block dimensions in #REGbc to #N$10/ #N$13.
  $B569,$05 Call #R$B5A6 with #COLOUR$60.
N $B56E Colour the opponent portrait background:
. #SIM(start=$B56E,stop=$B579)
. #UDGTABLE(default)
.   { #SCR$01(match-card-2) }
. UDGTABLE#
  $B56E,$03 Set the co-ordinates in #REGhl to #N$0A/ #N$10.
  $B571,$03 Set the block dimensions in #REGbc to #N$07/ #N$06.
  $B574,$05 Call #R$B5A6 with #COLOUR$47.
N $B579 Colour the card right-hand shadow:
. #SIM(start=$B579,stop=$B584)
. #UDGTABLE(default)
.   { #SCR$01(match-card-3) }
. UDGTABLE#
  $B579,$03 Set the co-ordinates in #REGhl to #N$05/ #N$1D.
  $B57C,$03 Set the block dimensions in #REGbc to #N$10/ #N$01.
  $B57F,$05 Call #R$B5A6 with #COLOUR$30.
N $B584 Colour the card bottom shadow:
. #SIM(start=$B584,stop=$B58F)
. #UDGTABLE(default)
.   { #SCR$01(match-card-4) }
. UDGTABLE#
  $B584,$03 Set the co-ordinates in #REGhl to #N$14/ #N$0B.
  $B587,$03 Set the block dimensions in #REGbc to #N$01/ #N$13.
  $B58A,$05 Call #R$B5A6 with #COLOUR$30.
N $B58F Colour the opponent portrait bottom shadow:
. #SIM(start=$B58F,stop=$B59A)
. #UDGTABLE(default)
.   { #SCR$01(match-card-5) }
. UDGTABLE#
  $B58F,$03 Set the co-ordinates in #REGhl to #N$11/ #N$11.
  $B592,$03 Set the block dimensions in #REGbc to #N$01/ #N$06.
  $B595,$05 Call #R$B5A6 with #COLOUR$20.
N $B59A Colour the opponent portrait right-hand shadow:
. #SIM(start=$B59A,stop=$B5A5)
. #UDGTABLE(default)
.   { #SCR$01(match-card-6) }
. UDGTABLE# #POPS
  $B59A,$03 Set the co-ordinates in #REGhl to #N$0B/ #N$16.
  $B59D,$03 Set the block dimensions in #REGbc to #N$07/ #N$01.
  $B5A0,$05 Call #R$B5A6 with #COLOUR$20.
  $B5A5,$01 Return.

c $B5A6 Fill Attribute Block
@ $B5A6 label=FillAttributeBlock
R $B5A6 A Attribute byte to copy
R $B5A6 B Height (number of rows)
R $B5A6 C Width (number of columns)
R $B5A6 H Y position
R $B5A6 L X position
  $B5A6,$04 Stash the height, width, X/ Y position, attribute byte and (again)
. height and width on the stack.
N $B5AA Convert the X/ Y co-ordinates to an attribute buffer location.
  $B5AA,$03 Call #R$A862.
  $B5AD,$02 Restore the height, width and attribute byte from the stack.
  $B5AF,$01 Copy the width into #REGb as a counter.
@ $B5B0 label=FillAttributeBlock_RowLoop
  $B5B0,$01 Write the attribute byte to the attribute buffer.
  $B5B1,$01 Move the attribute buffer pointer right one position.
  $B5B2,$02 Decrease the width counter by one and loop back to #R$B5B0 until
. this row has been coloured in.
  $B5B4,$01 Restore the original co-ordinates from the stack.
  $B5B5,$01 Move down one row.
  $B5B6,$01 Restore the height and width from the stack.
  $B5B7,$02 Decrease the height counter by one and loop back to #R$B5A6 until
. all rows have been coloured in.
  $B5B9,$01 Return.

c $B5BA Quarter Finals
@ $B5BA label=QuarterFinals
  $B5BA,$0B Copy #REGbc #N($0010,$04,$04) bytes of data from *#R$9B21 to
. *#R$B179.
  $B5C5,$0B Copy #REGbc #N($0010,$04,$04) bytes of data from *#R$9B21 to
. *#R$B605.
  $B5D0,$03 Call #R$B548.
  $B5D3,$03 Call #R$964C.
B $B5D6,$02 INK: #INK(#PEEK(#PC+$01)).
B $B5D8,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $B5DA,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $B5DC,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $B5DF,$0F #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$0F)))(quarter-finals)
B $B5EE,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B5F1,$02 INK: #INK(#PEEK(#PC+$01)).
T $B5F3,$0D #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$00,$0D)))(your-opponent)
B $B600,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B603,$02 INK: #INK(#PEEK(#PC+$01)).
@ $B605 label=QuarterFinals_OpponentName
T $B605,$10 "#STR#(#PC,$04,$10)".
B $B615,$01 Terminator.
  $B616,$03 Fetch *#R$9B21 into #REGhl.
  $B619,$04 Move the pointer by #N($0011,$04,$04) bytes...
  $B61D,$03 Load the opponents portrait graphic pointer into #REGbc.
  $B620,$04 Write #REGbc to *#R$9AAB.
  $B624,$04 Load the opponents pub scene graphic pointer into #REGbc.
  $B628,$04 Write #REGbc to *#R$9AAE.
N $B62C Draw the opponent portrait to the screen.
  $B62C,$04 Fetch *#R$9AAB into #REGbc.
  $B630,$03 Set the destination co-ordinates to: #N$0A/ #N$10.
  $B633,$03 Call #R$B742.
  $B636,$05 Write #N$04 to *#R$9AB4.
  $B63B,$01 Set the round to #N$00 for the quarter finals.
  $B63C,$03 Call #R$CAEB.
  $B63F,$01 Return.

c $B640 Semi Finals
@ $B640 label=SemiFinals
  $B640,$0B Copy #REGbc #N($0010,$04,$04) bytes of data from *#R$9B23 to
. *#R$B179.
  $B64B,$0B Copy #REGbc #N($0010,$04,$04) bytes of data from *#R$9B23 to
. *#R$B687.
  $B656,$03 Call #R$B548.
  $B659,$03 Call #R$964C.
B $B65C,$02 INK: #INK(#PEEK(#PC+$01)).
B $B65E,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $B660,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $B662,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $B665,$0B "#STR#(#PC,$04,$0B)".
B $B670,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B673,$02 INK: #INK(#PEEK(#PC+$01)).
T $B675,$0D "#STR#(#PC,$04,$0D)".
B $B682,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B685,$02 INK: #INK(#PEEK(#PC+$01)).
@ $B687 label=SemiFinals_OpponentName
T $B687,$10 "#STR#(#PC,$04,$10)".
B $B697,$01 Terminator.
  $B698,$03 Fetch *#R$9B23 into #REGhl.
  $B69B,$04 Move the pointer by #N($0011,$04,$04) bytes...
  $B69F,$03 Load the opponents portrait graphic pointer into #REGbc.
  $B6A2,$04 Write #REGbc to *#R$9AAB.
  $B6A6,$04 Load the opponents pub scene graphic pointer into #REGbc.
  $B6AA,$04 Write #REGbc to *#R$9AAE.
N $B6AE Draw the opponent portrait to the screen.
  $B6AE,$04 Fetch *#R$9AAB into #REGbc.
  $B6B2,$03 Set the destination co-ordinates to: #N$0A/ #N$10.
  $B6B5,$03 Call #R$B742.
  $B6B8,$05 Write #N$02 to *#R$9AB4.
  $B6BD,$01 Decrease #REGa by one, which leaves #N$01 for the semi finals.
  $B6BE,$03 Call #R$CAEB.
  $B6C1,$01 Return.

c $B6C2 The Final
@ $B6C2 label=TheFinal
  $B6C2,$0B Copy #N($0010,$04,$04) bytes of data from *#R$B46F to *#R$B179.
  $B6CD,$0B Copy #N($0010,$04,$04) bytes of data from *#R$B46F to *#R$B707.
  $B6D8,$03 Call #R$B548.
  $B6DB,$03 Call #R$964C.
B $B6DE,$02 INK: #INK(#PEEK(#PC+$01)).
B $B6E0,$02 PAPER: #INK(#PEEK(#PC+$01)).
B $B6E2,$02 BRIGHT: #MAP(#PEEK(#PC+$01))(?,0:OFF,1:ON).
B $B6E4,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
T $B6E7,$09 #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$09)))(the-final)
B $B6F0,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B6F3,$02 INK: #INK(#PEEK(#PC+$01)).
T $B6F5,$0D #FONT#($8D75,attr=$47,chars=0(#STR(#PC,$04,$0D)))(your-opponent)
B $B702,$03 PRINT AT: #N(#PEEK(#PC+$01)), #N(#PEEK(#PC+$02)).
B $B705,$02 INK: #INK(#PEEK(#PC+$01)).
@ $B707 label=TheFinal_OpponentName
T $B707,$10 "#STR#(#PC,$04,$10)".
B $B717,$01 Terminator.
N $B718 The finals are always with Jammy Jim.
  $B718,$03 Point #REGhl at #R$B46F.
  $B71B,$04 Move the pointer by #N($0011,$04,$04) bytes...
  $B71F,$03 Load the opponents portrait graphic pointer into #REGbc.
  $B722,$04 Write #REGbc to *#R$9AAB.
  $B726,$04 Load the opponents pub scene graphic pointer into #REGbc.
  $B72A,$04 Write #REGbc to *#R$9AAE.
N $B72E Draw the opponent portrait to the screen.
  $B72E,$04 Fetch *#R$9AAB into #REGbc.
  $B732,$03 Set the destination co-ordinates to: #N$0A/ #N$10.
  $B735,$03 Call #R$B742.
  $B738,$05 Write #N$01 to *#R$9AB4.
  $B73D,$01 Increment #REGa by one, which leaves #N$02 for the final.
  $B73E,$03 Call #R$CAEB.
  $B741,$01 Return.

c $B742 Draw Opponent Portrait
@ $B742 label=Draw_OpponentPortrait
R $B742 BC Pointer to the opponent graphic
R $B742 D Destination Y position
R $B742 E Destination X position
N $B742 On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $B742,$03 Call #R$A8AE.
  $B745,$02 Copy the opponent pointer to display into #REGde.
  $B747,$02 Set a counter in #REGb for the height of the opponent image.
@ $B749 label=Draw_OpponentPortrait_Loop
  $B749,$02 Stash the height counter and destination pointer on the stack.
  $B74B,$01 Swap the source and destination registers.
  $B74C,$0C Copy #N$06 bytes of data from the source address to the destination.
  $B758,$01 Swap the source and destination registers back again.
  $B759,$01 Restore the original screen position from the stack.
  $B75A,$03 Call #R$A8CC.
  $B75D,$01 Restore the height counter from the stack.
  $B75E,$02 Decrease the height counter by one and loop back to #R$B749 until
. the whole image has been displayed.
  $B760,$01 Return.

c $B761 Draw Opponent Pub Scene
@ $B761 label=Draw_OpponentPubScene
R $B761 BC Pointer to graphic data
R $B761 D Destination Y position
R $B761 E Destination X position
N $B761 On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $B761,$03 Call #R$A8AE.
  $B764,$02 Copy the opponent pointer to display into #REGde.
  $B766,$02 Set a counter in #REGb for the height of the opponent image.
@ $B768 label=Draw_OpponentPubScene_Loop
  $B768,$02 Stash the height counter and destination pointer on the stack.
  $B76A,$01 Swap the source and destination registers.
  $B76B,$06 Copy #N$06 bytes of data from the source address to the destination.
  $B771,$01 Swap the source and destination registers back again.
  $B772,$01 Restore the original screen position from the stack.
  $B773,$03 Call #R$A8CC.
  $B776,$01 Restore the height counter from the stack.
  $B777,$02 Decrease the height counter by one and loop back to #R$B768 until
. the whole image has been displayed.
  $B779,$01 Return.

c $B77A Copy Dart Board Over Hand
@ $B77A label=CopyDartBoardOverHand
D $B77A Takes the hand off the screen, by copying the dart board from behind it.
  $B77A,$04 Fetch the hand co-ordinates from *#R$9AC3.
  $B77E,$02 Set a counter in #REGb for the #N$08 rows.
@ $B780 label=CopyDartBoardOverHand_Loop
  $B780,$05 Jump to #R$B79C if this row is above the top of the screen. This
. never happens, as nothing is lower than #N$00.
  $B785,$04 Jump to #R$B79C if this row is below the bottom of the screen.
  $B789,$03 Stash the row counter and two copies of the co-ordinates on the
. stack.
  $B78C,$02 Keep the column in the shadow #REGaf register.
N $B78E On return from #R$A8AE #REGhl will contain the screen buffer
. destination.
  $B78E,$03 Call #R$A8AE.
  $B791,$01 Restore the co-ordinates from the stack.
  $B792,$01 Stash the screen buffer pointer on the stack.
  $B793,$03 Call #R$A8BD.
  $B796,$01 Restore the screen buffer pointer from the stack into #REGde.
  $B797,$03 Call #R$B7A0.
  $B79A,$02 Restore the co-ordinates and row counter from the stack.
@ $B79C label=CopyDartBoardOverHand_NextRow
  $B79C,$01 Move down one row.
  $B79D,$02 Decrease the row counter by one and loop back to #R$B780 until the
. hand has gone.
  $B79F,$01 Return.

c $B7A0 Copy Dart Board Row
@ $B7A0 label=CopyDartBoardRow
D $B7A0 Copies up to seven columns of the dart board to the screen, stopping
. early at the right-hand edge.
R $B7A0 A' Column to start from
R $B7A0 DE Screen buffer address
R $B7A0 HL Address in the copy of the dart board
  $B7A0,$02 Set a counter in #REGb for the #N$08 pixel lines.
@ $B7A2 label=CopyDartBoardRow_Loop
  $B7A2,$03 Fetch the column from the shadow #REGaf register into #REGc.
  $B7A5,$03 Stash the line counter, dart board pointer and screen buffer pointer
. on the stack.
  $B7A8,$01 Copy the column into #REGa.
  $B7A9,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7AD,$02 Copy the first column.
  $B7AF,$01 Move on to the next column.
  $B7B0,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7B4,$02 Copy the second column.
  $B7B6,$01 Move on to the next column.
  $B7B7,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7BB,$02 Copy the third column.
  $B7BD,$01 Move on to the next column.
  $B7BE,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7C2,$02 Copy the fourth column.
  $B7C4,$01 Move on to the next column.
  $B7C5,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7C9,$02 Copy the fifth column.
  $B7CB,$01 Move on to the next column.
  $B7CC,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7D0,$02 Copy the sixth column.
  $B7D2,$01 Move on to the next column.
  $B7D3,$04 Jump to #R$B7D9 if this is past the edge of the screen.
  $B7D7,$02 Copy the last column.
@ $B7D9 label=CopyDartBoardRow_NextLine
  $B7D9,$01 Restore the screen buffer pointer from the stack.
  $B7DA,$01 Move down one pixel line on the screen.
  $B7DB,$01 Restore the dart board pointer from the stack.
  $B7DC,$01 Move down one pixel line on the dart board.
  $B7DD,$01 Restore the line counter from the stack.
  $B7DE,$02 Decrease the line counter by one and loop back to #R$B7A2 until the
. row has been copied.
  $B7E0,$01 Return.

c $B7E1 Animation: Throwing Dart
@ $B7E1 label=Animation_ThrowingDart
N $B7E1 #PUSHS #SIM(start=$AB2E,stop=$AB39)
. #POKES$9AAE,$04;$9AAF,$C4 #SIM(start=$AB39,stop=$AB44)
. #POKES$B910,$00,$08
. #FOR$01,$0C||x|
.   #SIM(start=($B7ED+(((x-$01)&$03)*$06)),stop=($B7F3+(((x-$01)&$03)*$06)))
.   #SCR$02(*pub-throw-x)
. ||
. #SIM(start=$B808,stop=$B80E)#SCR$02(*pub-throw-13)
. #SIM(start=$B80E,stop=$B813)
. #FOR$0E,$1F||x|
.   #SIM(start=$B813,stop=$B952)#SCR$02(*pub-throw-x)
.   #SIM(start=$B953,stop=$B81B)
. ||
. #SIM(start=$B81D,stop=$B839)#SCR$02(*pub-throw-32)
. #UDGTABLE {
.   #FRAMES#((pub-throw-1,$10;#FOR$02,$0D||x|pub-throw-x|;||;
.     pub-throw-14,$02;#FOR$0F,$1F||x|pub-throw-x|;||;
.     pub-throw-32,$64))(pub-throw-animation)
. } UDGTABLE# #POPS
N $B7E1 There's a one in four chance of the bar maid serving a drink first.
  $B7E1,$05 Call #R$A875 with #REGe=#N$04.
  $B7E6,$04 Call #R$B83D if the random number is zero.
N $B7EA First show the playing "lining up" the shot...
  $B7EA,$02 Set a counter in #REGb for the number of times to loop the
. animation.
@ $B7EC label=Aiming_Loop
  $B7EC,$01 Stash the animation loop counter on the stack.
N $B7ED Frame #N$01.
  $B7ED,$03 Point #REGde at #R$C644.
  $B7F0,$03 Call #R$B910.
N $B7F3 Frame #N$02.
  $B7F3,$03 Point #REGde at #R$C68C.
  $B7F6,$03 Call #R$B910.
N $B7F9 Frame #N$03.
  $B7F9,$03 Point #REGde at #R$C6D4.
  $B7FC,$03 Call #R$B910.
N $B7FF Frame #N$02.
  $B7FF,$03 Point #REGde at #R$C68C.
  $B802,$03 Call #R$B910.
  $B805,$01 Restore the animation loop counter from the stack.
  $B806,$02 Decrease the animation loop counter by one and loop back to #R$B7EC
. until the counter is zero.
N $B808 Show the last frame (frame #N$01 again).
  $B808,$03 Point #REGde at #R$C644.
  $B80B,$03 Call #R$B910.
N $B80E Move the dart across the pub, from the opponent to the dart board.
  $B80E,$02 Set a counter in #REGb for the #N$12 columns which the dart crosses.
  $B810,$03 Point #REGhl at #N$40F2 (screen buffer).
@ $B813 label=ThrowingDart_FlightLoop
  $B813,$02 Stash the column counter and screen buffer pointer on the stack.
  $B815,$03 Call #R$B92F.
  $B818,$02 Restore the screen buffer pointer and column counter from the stack.
  $B81A,$01 Move left by one column.
  $B81B,$02 Decrease the column counter by one and loop back to #R$B813 until
. the dart reaches the board.
N $B81E Draw the dart one last time, and leave it sticking out of the board.
  $B81D,$01 Go back to the last column.
  $B81E,$02 Set a counter in #REGb of #N$03.
  $B820,$03 Point #REGde at #R$C71C.
@ $B823 label=ThrowingDart_StickLoop
  $B823,$03 Merge the left-hand byte of the dart with the screen.
  $B826,$01 Move on to the next byte of the dart.
  $B827,$01 Move right by one column.
  $B828,$03 Merge the right-hand byte of the dart with the screen.
  $B82B,$01 Move on to the next byte of the dart.
  $B82C,$01 Move down one pixel line.
  $B82D,$03 Merge the right-hand byte of the dart with the screen.
  $B830,$01 Move on to the next byte of the dart.
  $B831,$01 Move left by one column.
  $B832,$03 Merge the left-hand byte of the dart with the screen.
  $B835,$01 Move down one pixel line.
  $B836,$01 Move on to the next byte of the dart.
  $B837,$02 Decrease the counter by one and loop back to #R$B823 until the dart
. has been drawn.
N $B839 #HTML(#AUDIO0(opponent-dart.wav)(#INCLUDE(OpponentDart)))
  $B839,$03 Call #R$A8EA.
  $B83C,$01 Return.

c $B83D Animation: Bar Maid
@ $B83D label=Animation_BarMaid
N $B83D Plays through frames; #N$01#RAW(,) #N$02#RAW(,) #N$03#RAW(,)
. #N$03#RAW(,) #N$02#RAW(,) #N$01.
N $B83D #PUSHS #SIM(start=$AB2E,stop=$AB39)
. #FOR$B8F5,$B8F8||n|#POKESn,$00||#FOR$B974,$B976||n|#POKESn,$00||
. #FOR$00,$05||x|
.   #SIM(start=($B83D+(x*$06)),stop=($B843+(x*$06)))#SCR$02(*bar-maid-x)
. ||
. #SIM(start=$B861,stop=$B866)
. #FOR$06,$10||x|#SIM(start=$B866,stop=$B86E)#SCR$02(*bar-maid-x)||
. #UDGTABLE { #ANIMATE$10,$10(bar-maid) } UDGTABLE# #POPS
  $B83D,$06 Call #R$B8F5 with #REGde=#R$C724.
  $B843,$06 Call #R$B8F5 with #REGde=#R$C784.
  $B849,$06 Call #R$B8F5 with #REGde=#R$C7E4.
  $B84F,$06 Call #R$B8F5 with #REGde=#R$C7E4.
  $B855,$06 Call #R$B8F5 with #REGde=#R$C784.
  $B85B,$06 Call #R$B8F5 with #REGde=#R$C724.
  $B861,$02 Set a counter in #REGb for the number of times to move the pint
. graphic across the screen (#N$0A times).
  $B863,$03 Set the initial screen buffer location in #REGhl of where the pint
. will first appear.
@ $B866 label=Pint_Loop
  $B866,$02 Stash the movement counter and screen buffer pointer on the stack.
  $B868,$03 Call #R$B965.
  $B86B,$02 Restore the screen buffer pointer and movement counter from the
. stack.
  $B86D,$01 Move the pint graphic left by one character block.
  $B86E,$02 Decrease the movement counter by one and loop back to #R$B866 until
. the pint is at its destination position.
  $B870,$01 Return.

c $B871 Animation: Dog
@ $B871 label=Animation_Dog
D $B871 The dog walks across the pub, then does what dogs do against the bar.
N $B871 #PUSHS #SIM(start=$AB2E,stop=$AB39)
. #POKES$9AAE,$04;$9AAF,$C4 #SIM(start=$AB39,stop=$AB44)
. #POKES$B8D9,$00,$04;$B888,$00,$02;$B892,$00,$02
. #SIM(start=$B871,stop=$B880)
. #FOR$01,$0E||x|
.   #IF(x&$01)(#SIM(start=$B880,stop=$B888),#SIM(start=$B888,stop=$B892))
.   #SCR$02(*pub-dog-x)
.   #IF(x&$01)(,#SIM(start=$B892,stop=$B897))
. ||
. #SIM(start=$B899,stop=$B8B1)
. #FOR$0F,$14||x|
.   #SIM(start=($B8B1+((x-$0F)*$06)),stop=($B8B7+((x-$0F)*$06)))
.   #SCR$02(*pub-dog-x)
. ||
. #UDGTABLE {
.   #FRAMES#((pub-dog-1,$0C;#FOR$02,$0E||x|pub-dog-x|;||;
.     pub-dog-15,$08;#FOR$10,$14||x|pub-dog-x|;||))(pub-dog-animation)
. } UDGTABLE# #POPS
N $B871 Self-modifying code. The walking graphics are five bytes wide, so
. #R$B8D6 needs to copy one more byte than usual.
  $B871,$0A #HTML(Write <code>LDI</code> (#N($ED), then #N$A0) to *#R$B8EA.)
  $B87B,$02 Set a counter in #REGb for the seven steps.
  $B87D,$03 Point #REGhl at #N$48B0 (screen buffer).
@ $B880 label=Dog_WalkLoop
  $B880,$02 Stash the step counter and screen buffer pointer on the stack.
  $B882,$06 Call #R$B8D9 with #REGde=#R$C8BC.
  $B888,$02 Halt operation (suspend CPU until the next interrupt) twice.
  $B88A,$02 Fetch the screen buffer pointer, but leave a copy of it on the
. stack.
  $B88C,$06 Call #R$B8D9 with #REGde=#R$C844.
  $B892,$02 Halt operation (suspend CPU until the next interrupt) twice.
  $B894,$01 Restore the screen buffer pointer from the stack.
  $B895,$01 Move left by one column.
  $B896,$01 Restore the step counter from the stack.
  $B897,$02 Decrease the step counter by one and loop back to #R$B880 until the
. dog reaches the bar.
N $B899 The next graphics are only four bytes wide, so put back the background
. in the last column.
  $B899,$04 Move right by four columns.
  $B89D,$03 Point #REGde at #R$CA64.
  $B8A0,$02 Set a counter in #REGb for the #N$18 pixel lines.
@ $B8A2 label=Dog_RestoreBackground_Loop
  $B8A2,$02 Copy a byte of the background to the screen.
  $B8A4,$01 Move on to the next byte of the background.
  $B8A5,$03 Call #R$A8CC.
  $B8A8,$02 Decrease the line counter by one and loop back to #R$B8A2 until the
. column has been restored.
N $B8AA Self-modifying code.
  $B8AA,$07 Write #N$00 to; #LIST
. { *#R$B8EA }
. { *#R$B8EB }
. LIST#
M $B8AA,$07 #HTML(Writes <code>NOP NOP</code> to remove the extra
. <code>LDI</code> command.)
  $B8B1,$06 Call #R$B8D6 with #REGde=#R$C934.
  $B8B7,$06 Call #R$B8D6 with #REGde=#R$C994.
  $B8BD,$06 Call #R$B8D6 with #REGde=#R$C9F4.
  $B8C3,$06 Call #R$B8D6 with #REGde=#R$C9F4.
  $B8C9,$06 Call #R$B8D6 with #REGde=#R$C994.
  $B8CF,$06 Call #R$B8D6 with #REGde=#R$C934.
  $B8D5,$01 Return.

c $B8D6 Print Dog Frame
@ $B8D6 label=Print_Dog_Frame
  $B8D6,$03 Set the target screen buffer location in #REGhl.
N $B8D9 The walking dog is drawn from here, with its position already in
. #REGhl.
@ $B8D9 label=Print_Dog_Frame_AtPosition
  $B8D9,$04 Halt operation (suspend CPU until the next interrupt) four times.
  $B8DD,$02 Set a counter in #REGb of #N$18 for the height of the graphic.
@ $B8DF label=Print_Dog_Frame_Loop
  $B8DF,$02 Stash the height counter and screen buffer location on the stack.
  $B8E1,$01 Swap the source and destination registers.
  $B8E2,$08 Copy #N$04 bytes of data from the graphic to the screen buffer.
N $B8EA Self-modifying code. See; #R$AB2E and #R$B871.
  $B8EA,$01 No operation.
  $B8EB,$01 No operation.
  $B8EC,$01 Swap the source and destination registers.
  $B8ED,$01 Restore the screen buffer location from the stack.
  $B8EE,$03 Call #R$A8CC.
  $B8F1,$01 Restore the height counter from the stack.
  $B8F2,$02 Decrease the height counter by one and loop back to #R$B8DF until
. the frame has been displayed in full.
  $B8F4,$01 Return.

c $B8F5 Print Bar Maid Frame
@ $B8F5 label=Print_BarMaid_Frame
  $B8F5,$04 Halt operation (suspend CPU until the next interrupt) four times.
  $B8F9,$02 Set a counter in #REGb of #N$20 for the height of the graphic.
  $B8FB,$03 Set the target screen buffer location in #REGhl.
@ $B8FE label=Print_BarMaid_Frame_Loop
  $B8FE,$02 Stash the height counter and screen buffer location on the stack.
  $B900,$01 Swap the source and destination registers.
  $B901,$06 Copy #N$03 bytes of data from the graphic to the screen buffer.
  $B907,$01 Swap the source and destination registers.
  $B908,$01 Restore the screen buffer location from the stack.
  $B909,$03 Call #R$A8CC.
  $B90C,$01 Restore the height counter from the stack.
  $B90D,$02 Decrease the height counter by one and loop back to #R$B8FE until
. the frame has been displayed in full.
  $B90F,$01 Return.

c $B910 Print Throwing Dart Frame
@ $B910 label=Print_ThrowingDart_Frame
  $B910,$08 Halt operation (suspend CPU until the next interrupt) eight times.
  $B918,$02 Set a counter in #REGb of #N$18 for the height of the graphic.
  $B91A,$03 Set the target screen buffer location in #REGhl.
@ $B91D label=Print_ThrowingDart_Frame_Loop
  $B91D,$02 Stash the height counter and screen buffer location on the stack.
  $B91F,$01 Swap the source and destination registers.
  $B920,$06 Copy #N$03 bytes of data from the graphic to the screen buffer.
  $B926,$01 Swap the source and destination registers.
  $B927,$01 Restore the screen buffer location from the stack.
  $B928,$03 Call #R$A8CC.
  $B92B,$01 Restore the height counter from the stack.
  $B92C,$02 Decrease the height counter by one and loop back to #R$B91D until
. the frame has been displayed in full.
  $B92E,$01 Return.

c $B92F Print Dart Frame
@ $B92F label=Print_Dart_Frame
D $B92F Shows the dart for one frame, then puts back whatever was behind it.
R $B92F HL Screen buffer address
  $B92F,$02 Set a counter in #REGb for the two pairs of pixel lines.
  $B931,$03 Point #REGde at #R$C71C.
@ $B934 label=Print_Dart_Frame_DrawLoop
  $B934,$02 Stash the background byte on the stack.
  $B936,$03 Merge the left-hand byte of the dart with the screen.
  $B939,$01 Move on to the next byte of the dart.
  $B93A,$01 Move right by one column.
  $B93B,$02 Stash the background byte on the stack.
  $B93D,$03 Merge the right-hand byte of the dart with the screen.
  $B940,$01 Move down one pixel line.
  $B941,$01 Move on to the next byte of the dart.
  $B942,$02 Stash the background byte on the stack.
  $B944,$03 Merge the right-hand byte of the dart with the screen.
  $B947,$01 Move on to the next byte of the dart.
  $B948,$01 Move left by one column.
  $B949,$02 Stash the background byte on the stack.
  $B94B,$03 Merge the left-hand byte of the dart with the screen.
  $B94E,$01 Move on to the next byte of the dart.
  $B94F,$01 Move down one pixel line.
  $B950,$02 Decrease the counter by one and loop back to #R$B934 until the dart
. has been drawn.
  $B952,$01 Halt operation (suspend CPU until the next interrupt).
N $B953 Put the background back in the opposite order, as that's how it comes
. off the stack.
  $B953,$01 Move back up to the last line which was drawn.
  $B954,$02 Set a counter in #REGb for the two pairs of pixel lines.
@ $B956 label=Print_Dart_Frame_RestoreLoop
  $B956,$02 Restore the left-hand background byte from the stack.
  $B958,$01 Move right by one column.
  $B959,$02 Restore the right-hand background byte from the stack.
  $B95B,$01 Move up one pixel line.
  $B95C,$02 Restore the right-hand background byte from the stack.
  $B95E,$01 Move left by one column.
  $B95F,$02 Restore the left-hand background byte from the stack.
  $B961,$01 Move up one pixel line.
  $B962,$02 Decrease the counter by one and loop back to #R$B956 until the dart
. has been removed.
  $B964,$01 Return.

c $B965 Print Pint Frame
@ $B965 label=Print_Pint_Frame
R $B965 HL Screen buffer address for drawing
N $B965 Draws the pint glass to the screen at the location provided by #REGhl.
. #PUSHS #SIM(start=$AB2E,stop=$AB39)
. #SIM(start=$B965,stop=$B974,hl=$4810)
. #UDGTABLE { #SCR$02{$C0,$40,$80,$70}(pint-frame) } UDGTABLE# #POPS
  $B965,$02 Set a counter in #REGb for the height of the graphic (#N$10).
  $B967,$03 Point #REGde at #R$CA54.
@ $B96A label=Print_Pint_Frame_Loop
  $B96A,$02 Fetch the current byte in the screen buffer and stash it on the
. stack.
  $B96C,$02 Fetch a byte from the graphic pointer in *#REGde and write it to
. the screen buffer pointer held by *#REGhl.
  $B96E,$03 Call #R$A8CC.
  $B971,$01 Increment the graphic pointer by one.
  $B972,$02 Decrease the height counter by one and loop back to #R$B96A until
. the whole of the graphic has been drawn to the screen.
N $B974 Make sure the player sees the drawn pint before removing it.
  $B974,$03 Halt operation (suspend CPU until the next interrupt) three times.
N $B977 Next all the stashed bytes are returned to the screen, ready for the
. next frame of the animation.
  $B977,$03 Call #R$A8DB.
  $B97A,$02 Set a counter in #REGb for the height of the graphic (#N$10).
@ $B97C label=Restore_Background_Loop
  $B97C,$02 Restore the stashed byte from the stack and write it to the screen
. buffer pointer held by *#REGhl.
  $B97E,$03 Call #R$A8DB.
  $B981,$02 Decrease the height counter by one and loop back to #R$B97C until
. all the stashed bytes have been drawn back to the screen.
  $B983,$01 Return.

b $B984 Graphics: Jammy Jim
@ $B984 label=Graphics_JammyJim
  $B984,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($B984-$BACE-$01-$30)(jammy-jim) }
. UDGTABLE#

b $BAD4 Graphics: Beer Belly Bill
@ $BAD4 label=Graphics_BeerBellyBill
  $BAD4,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($BAD4-$BC1E-$01-$30)(beer-belly-bill) }
. UDGTABLE#

b $BC24 Graphics: Del Boy Desmond
@ $BC24 label=Graphics_DelBoyDesmond
  $BC24,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($BC24-$BD6E-$01-$30)(del-boy-desmond) }
. UDGTABLE#

b $BD74 Graphics: Mega Mick
@ $BD74 label=Graphics_MegaMick
  $BD74,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($BD74-$BEBE-$01-$30)(mega-mick) }
. UDGTABLE#

b $BEC4 Graphics: Devious Dave
@ $BEC4 label=Graphics_DeviousDave
  $BEC4,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($BEC4-$C00E-$01-$30)(devious-dave) }
. UDGTABLE#

b $C014 Graphics: Sure Shot Sidney
@ $C014 label=Graphics_SureShotSidney
  $C014,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($C014-$C15E-$01-$30)(sure-shot-sidney) }
. UDGTABLE#

b $C164 Graphics: Limp Wrist Larry
@ $C164 label=Graphics_LimpWristLarry
  $C164,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($C164-$C2AE-$01-$30)(limp-wrist-larry) }
. UDGTABLE#

b $C2B4 Graphics: Tactical Tel
@ $C2B4 label=Graphics_TacticalTel
  $C2B4,$150,$06 #UDGTABLE(default,centre)
. { #UDGARRAY$06,$47,$04,$06($C2B4-$C3FE-$01-$30)(tactical-tel) }
. UDGTABLE#

b $C404 Graphics: Jammy Jim (Pub Scene)
@ $C404 label=Graphics_JammyJim_Pub
  $C404,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C404-$C449-$01-$18)(pub-jammy-jim) }
. UDGTABLE#

b $C44C Graphics: Beer Belly Bill (Pub Scene)
@ $C44C label=Graphics_BeerBellyBill_Pub
  $C44C,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C44C-$C491-$01-$18)(pub-beer-belly-bill) }
. UDGTABLE#

b $C494 Graphics: Del Boy Desmond (Pub Scene)
@ $C494 label=Graphics_DelBoyDesmond_Pub
  $C494,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C494-$C4D9-$01-$18)(pub-del-boy-desmond) }
. UDGTABLE#

b $C4DC Graphics: Mega Mick (Pub Scene)
@ $C4DC label=Graphics_MegaMick_Pub
  $C4DC,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C4DC-$C521-$01-$18)(pub-mega-mick) }
. UDGTABLE#

b $C524 Graphics: Devious Dave (Pub Scene)
@ $C524 label=Graphics_DeviousDave_Pub
  $C524,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C524-$C569-$01-$18)(pub-devious-dave) }
. UDGTABLE#

b $C56C Graphics: Sure Shot Sidney (Pub Scene)
@ $C56C label=Graphics_SureShotSidney_Pub
  $C56C,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C56C-$C5B1-$01-$18)(pub-sure-shot-sidney) }
. UDGTABLE#

b $C5B4 Graphics: Limp Wrist Larry (Pub Scene)
@ $C5B4 label=Graphics_LimpWristLarry_Pub
  $C5B4,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C5B4-$C5F9-$01-$18)(pub-limp-wrist-larry) }
. UDGTABLE#

b $C5FC Graphics: Tactical Tel (Pub Scene)
@ $C5FC label=Graphics_TacticalTel_Pub
  $C5FC,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C5FC-$C641-$01-$18)(pub-tactical-tel) }
. UDGTABLE#

b $C644 Graphics: Throwing
@ $C644 label=Graphics_Throwing
D $C644 The opponent's arm, for each frame of #R$B7E1.
N $C644 Frame one.
  $C644,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C644-$C676-$01-$18)(throwing-1*) }
. UDGTABLE#
N $C68C Frame two.
@ $C68C label=Graphics_Throwing_FrameTwo
  $C68C,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C68C-$C6BE-$01-$18)(throwing-2*) }
. UDGTABLE#
N $C6D4 Frame three.
@ $C6D4 label=Graphics_Throwing_FrameThree
  $C6D4,$48,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C6D4-$C706-$01-$18)(throwing-3*) }
. UDGTABLE#

b $C71C Graphics: Dart
@ $C71C label=Graphics_Dart
D $C71C The dart which the opponent throws across the pub.
  $C71C,$08,$04 #UDGTABLE(default,centre)
. { #UDGARRAY$04,$47,$04,$04($C71C-$C720-$01-$20){$00,$00,$80,$08}(dart) }
. UDGTABLE#

b $C724 Graphics: Bar Maid
@ $C724 label=Graphics_BarMaid
D $C724 The bar maid serving a drink, for #R$B83D.
N $C724 Frame one.
  $C724,$60,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C724-$C76E-$01-$18)(bar-maid-1) }
. UDGTABLE#
N $C784 Frame two.
@ $C784 label=Graphics_BarMaid_FrameTwo
  $C784,$60,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C784-$C7CE-$01-$18)(bar-maid-2) }
. UDGTABLE#
N $C7E4 Frame three.
@ $C7E4 label=Graphics_BarMaid_FrameThree
  $C7E4,$60,$03 #UDGTABLE(default,centre)
. { #UDGARRAY$03,$47,$04,$03($C7E4-$C82E-$01-$18)(bar-maid-3) }
. UDGTABLE#

b $C844 Graphics: Dog
@ $C844 label=Graphics_Dog
D $C844 The dog walking across the pub, and then cocking its leg against the
. bar.
N $C844 Walking, frame one.
  $C844,$78,$05 #UDGTABLE(default,centre)
. { #UDGARRAY$05,$47,$04,$05($C844-$C898-$01-$28)(dog-1) }
. UDGTABLE#
N $C8BC Walking, frame two.
@ $C8BC label=Graphics_Dog_WalkingTwo
  $C8BC,$78,$05 #UDGTABLE(default,centre)
. { #UDGARRAY$05,$47,$04,$05($C8BC-$C910-$01-$28)(dog-2) }
. UDGTABLE#
N $C934 Cocking its leg, frame one.
@ $C934 label=Graphics_Dog_CockingLegOne
  $C934,$60,$04 #UDGTABLE(default,centre)
. { #UDGARRAY$04,$47,$04,$04($C934-$C977-$01-$20)(dog-3) }
. UDGTABLE#
N $C994 Cocking its leg, frame two.
@ $C994 label=Graphics_Dog_CockingLegTwo
  $C994,$60,$04 #UDGTABLE(default,centre)
. { #UDGARRAY$04,$47,$04,$04($C994-$C9D7-$01-$20)(dog-4) }
. UDGTABLE#
N $C9F4 Cocking its leg, frame three.
@ $C9F4 label=Graphics_Dog_CockingLegThree
  $C9F4,$60,$04 #UDGTABLE(default,centre)
. { #UDGARRAY$04,$47,$04,$04($C9F4-$CA37-$01-$20)(dog-5) }
. UDGTABLE#

b $CA54 Graphics: Pint
@ $CA54 label=Graphics_Pint
  $CA54,$10,$01 #UDGTABLE(default,centre)
. { #UDGARRAY$01,$47,$04,$01($CA54-$CA63-$01-$08)(pint) }
. UDGTABLE#

b $CA64 Graphics: Bar
@ $CA64 label=Graphics_Bar
  $CA64,$18,$01 #UDGTABLE(default,centre)
. { #UDGARRAY$01,$47,$04,$01($CA64-$CA7B-$01-$08)(bar) }
. UDGTABLE#

c $CA7C Sound: "180"
@ $CA7C label=Sound_180Speech
N $CA7C Plays 1-bit PCM speech for the "ONE HUNDRED AND EIGHTY!" announcement.
N $CA7C #HTML(#AUDIO0(speech.wav)(#INCLUDE(Speech)))
  $CA7C,$03 Set a pointer to the speech data in #REGhl to #R$D500.
  $CA7F,$03 Set the data length counter in #REGde to #N$0800 bytes.
@ $CA82 label=SpeechProcessByte
  $CA82,$02 Set a counter in #REGb for #N$08 bits per byte.
@ $CA84 label=SpeechProcessBit
  $CA84,$02 Rotate *#REGhl left one position to set the next bit to the carry
. flag.
N $CA86 Set the speaker bit ON or OFF based on if the currently processed bit
. is set or not.
  $CA86,$02,b$01 Set the speaker bit to ON.
  $CA88,$02 Jump to #R$CA8B if the carry bit is set.
  $CA8A,$01 Set the speaker bit to OFF.
N $CA8B Output the sample.
@ $CA8B label=SpeechOutputSample
  $CA8B,$02 Send #REGa to the speaker.
N $CA8D Introduce a tiny delay.
  $CA8D,$02 Set a delay counter in #REGc.
@ $CA8F label=SpeechDelay_Loop
  $CA8F,$01 Decrease the delay counter by one.
  $CA90,$02 Jump back to #R$CA8F until the delay counter is zero.
  $CA92,$02 Decrease the bit counter by one and jump to #R$CA9C until all
. bits in the current byte have been processed.
N $CA94 Finished with this byte, move onto the next.
  $CA94,$01 Move to the next byte of speech data.
  $CA95,$01 Decrease the data length counter by one.
  $CA96,$04 Jump back to #R$CA82 until all the bytes have been processed.
N $CA9A All done, re-enable the interrupts and return.
  $CA9A,$01 Enable interrupts.
  $CA9B,$01 Return.
N $CA9C Use up a little time, so that each bit takes about as long to play as
. the ones where a new byte is fetched.
@ $CA9C label=SpeechWasteCycles
  $CA9C,$05 Do nothing for a moment.
  $CAA1,$02 Jump to #R$CA84.

g $CAA3 Table: Skill Data
@ $CAA3 label=Table_SkillData_QuarterFinals
D $CAA3 How good the opponent is in each round of the tournament. A random
. number from #N$00 to #N$C7 is checked against each value in turn, and the
. first one which is higher decides where the dart lands.
B $CAA3,$06 Aiming for a treble.
B $CAA9,$06 Aiming for a single.
B $CAAF,$06 Unused.
B $CAB5,$04 Aiming for a double.
B $CAB9,$02 Aiming for the bullseye.
@ $CABB label=Table_SkillData_SemiFinals
B $CABB,$06 Aiming for a treble.
B $CAC1,$06 Aiming for a single.
B $CAC7,$06 Unused.
B $CACD,$04 Aiming for a double.
B $CAD1,$02 Aiming for the bullseye.
@ $CAD3 label=Table_SkillData_TheFinal
B $CAD3,$06 Aiming for a treble.
B $CAD9,$06 Aiming for a single.
B $CADF,$06 Unused.
B $CAE5,$04 Aiming for a double.
B $CAE9,$02 Aiming for the bullseye.

c $CAEB Set Opponent Skill
@ $CAEB label=SetOpponentSkill
D $CAEB Points #R$B431 at the skill data for this round.
R $CAEB A Round: #N$00 for the quarter finals, #N$01 for the semi finals or #N$02 for the final
  $CAEB,$03 Point #REGhl at #R$CAA3.
  $CAEE,$03 Set the length of each round's skill data in #REGde.
  $CAF1,$03 Jump to #R$CAF8 if this is the quarter finals.
  $CAF4,$01 Set a counter in #REGb for the number of rounds to skip.
@ $CAF5 label=SetOpponentSkill_FindRound_Loop
  $CAF5,$01 Move on to the next round's skill data.
  $CAF6,$02 Decrease the round counter by one and loop back to #R$CAF5 until the
. right one has been found.
@ $CAF8 label=SetOpponentSkill_WritePointers
  $CAF8,$03 Point #REGde at #R$B431.
  $CAFB,$02 Set a counter in #REGb for the first four pointers.
@ $CAFD label=SetOpponentSkill_WritePointers_Loop
  $CAFD,$01 Stash the pointer counter on the stack.
  $CAFE,$01 Swap the skill data and pointer addresses.
  $CAFF,$04 Write the skill data address and move on to the next pointer.
  $CB03,$01 Swap the skill data and pointer addresses back again.
  $CB04,$04 Move on to the next six skill values.
  $CB08,$01 Restore the pointer counter from the stack.
  $CB09,$02 Decrease the pointer counter by one and loop back to #R$CAFD until
. four pointers have been written.
N $CB0B The fourth set only has four values, so the last pointer needs to go
. back by two.
  $CB0B,$01 Swap the skill data and pointer addresses.
  $CB0C,$02 Move the skill data address back by two.
  $CB0E,$03 Write the skill data address to the last pointer.
  $CB11,$01 Return.

c $CB12 Music Jump Table
@ $CB12 label=Music_JumpTable
D $CB12 A way in to each of the music routines from outside. The game doesn't
. use it, and calls the routines directly.
  $CB12,$03 Jump to #R$CB1E.
N $CB15 Play the next frame of the music.
  $CB15,$03 Jump to #R$CBF7.
N $CB18 Silence the music.
  $CB18,$03 Jump to #R$CC62.
N $CB1B Carry on with the music after it was silenced.
  $CB1B,$03 Jump to #R$CBC8.

c $CB1E Start Music
@ $CB1E label=StartMusic
R $CB1E A Tune number: #N$00 for the main tune or #N$01 for the winning tune
  $CB1E,$01 Stash the tune number on the stack.
  $CB1F,$04 Write #N$00 to *#R$D009 to stop the interrupt from playing music
. while it's being set up.
  $CB23,$01 Restore the tune number from the stack.
  $CB24,$07 Multiply the tune number by #N$06 and store the result in #REGbc.
  $CB2B,$04 Add it to #R$D00A.
  $CB2F,$04 Point #REGix at #R$CB6B.
  $CB33,$02 Set the length of the data for each channel in #REGbc.
  $CB35,$02 Set a counter in #REGa for the three channels.
@ $CB37 label=StartMusic_ChannelLoop
  $CB37,$04 Fetch the address of the channel's pattern list into #REGde.
  $CB3B,$01 Stash the tune pointer on the stack.
  $CB3C,$04 Write #N$01 to *#REGix+#N$10 so that the first note is played
. straight away.
  $CB40,$03 Clear the channel's flags at *#REGix+#N$00.
  $CB43,$03 Turn off vibrato at *#REGix+#N$1D.
  $CB46,$06 Write the address of the pattern list to *#REGix+#N$03 and
. *#REGix+#N$04.
  $CB4C,$04 Fetch the address of the first pattern into #REGde.
  $CB50,$07 Write #N($0002,$04,$04) to *#REGix+#N$05 and *#REGix+#N$06 to move
. the position on to the second pattern.
  $CB57,$01 Restore the tune pointer from the stack.
  $CB58,$06 Write the address of the first pattern to *#REGix+#N$01 and
. *#REGix+#N$02.
  $CB5E,$02 Move on to the next channel.
  $CB60,$01 Decrease the channel counter by one.
  $CB61,$02 Jump back to #R$CB37 until all three channels have been set up.
  $CB63,$01 Set #REGa to #N$01.
  $CB64,$03 Write #N$01 to *#R$CC84.
  $CB67,$03 Write #N$01 to *#R$D009.
  $CB6A,$01 Return.

g $CB6B Music Channel Data
@ $CB6B label=Music_ChannelA
D $CB6B The state of each of the three music channels.
B $CB6B,$01 Flags.
W $CB6C,$02 Position in the current pattern.
B $CB6E,$01 Pattern list address.
B $CB6F,$01
W $CB70,$02 Position in the pattern list.
  $CB72,$17 Pitch slide, arpeggio, note, volume and vibrato state.
B $CB89,$01 Mask for this channel in the mixer.
@ $CB8A label=Music_ChannelB
B $CB8A,$01 Flags.
W $CB8B,$02 Position in the current pattern.
B $CB8D,$01 Pattern list address.
B $CB8E,$01
W $CB8F,$02 Position in the pattern list.
  $CB91,$17 Pitch slide, arpeggio, note, volume and vibrato state.
B $CBA8,$01 Mask for this channel in the mixer.
@ $CBA9 label=Music_ChannelC
B $CBA9,$01 Flags.
W $CBAA,$02 Position in the current pattern.
B $CBAC,$01 Pattern list address.
B $CBAD,$01
W $CBAE,$02 Position in the pattern list.
  $CBB0,$17 Pitch slide, arpeggio, note, volume and vibrato state.
B $CBC7,$01 Mask for this channel in the mixer.

c $CBC8 Resume Music
@ $CBC8 label=ResumeMusic
  $CBC8,$05 Write #N$01 to *#R$D009.
  $CBCD,$01 Return.

c $CBCE Change Tune
@ $CBCE label=ChangeTune
D $CBCE Changes the pattern lists without starting the music again, so the new
. tune only begins once the current patterns have finished. Nothing in the game
. calls this routine.
R $CBCE A Tune number
  $CBCE,$07 Multiply the tune number by #N$06 and store the result in #REGbc.
  $CBD5,$04 Add it to #R$D00A.
  $CBD9,$09 Write the pattern list address for the first channel to *#R$CB6E and
. *#R$CB6F.
  $CBE2,$01 Move on to the next channel.
  $CBE3,$09 Write the pattern list address for the second channel to *#R$CB8D
. and *#R$CB8E.
  $CBEC,$01 Move on to the next channel.
  $CBED,$09 Write the pattern list address for the third channel to *#R$CBAC and
. *#R$CBAD.
  $CBF6,$01 Return.

c $CBF7 Play Music
@ $CBF7 label=PlayMusic
D $CBF7 Plays the next frame of the music. This is called by the interrupt
. routine.
  $CBF7,$05 Return if there's no music playing.
N $CBFC Self-modifying code. #R$CD0A changes the value which is loaded here, and
. it's used for the noise pitch at #R$CC49.
  $CBFC,$05 Write #N$00 to *#R$CC49(#N$CC4A).
N $CC01 Is it time to move on to the next step of the music?
  $CC01,$04 Decrease *#R$CC84 by one.
  $CC05,$02 Jump to #R$CC22 if the notes don't need to change yet.
  $CC07,$01 Set #REGb to #N$00.
  $CC08,$07 Call #R$CD4A for the first channel.
  $CC0F,$07 Call #R$CD4A for the second channel.
  $CC16,$07 Call #R$CD4A for the third channel.
N $CC1D Self-modifying code. #R$CDC2 changes the value which is written here, to
. set the speed of the music.
  $CC1D,$05 Write #N$01 to *#R$CC84.
N $CC22 Work out the pitch and volume of each channel for this frame.
@ $CC22 label=PlayMusic_UpdateChannels
  $CC22,$07 Call #R$CDEC for the first channel.
  $CC29,$03 Write the pitch to *#R$CEFD.
  $CC2C,$03 Write the volume to *#R$CF05.
  $CC2F,$07 Call #R$CDEC for the second channel.
  $CC36,$03 Write the pitch to *#R$CEFF.
  $CC39,$03 Write the volume to *#R$CF06.
  $CC3C,$07 Call #R$CDEC for the third channel.
  $CC43,$03 Write the pitch to *#R$CF01.
  $CC46,$03 Write the volume to *#R$CF07.
  $CC49,$05 Write the noise pitch to *#R$CF03.
N $CC4E Send everything to the AY sound chip, from the last register to the
. first.
  $CC4E,$03 Point #REGhl at #R$CF0A.
  $CC51,$02 Set a counter in #REGa for the registers.
  $CC53,$02 Set the low byte of the AY port numbers in #REGc.
@ $CC55 label=PlayMusic_RegisterLoop
  $CC55,$04 Select the register.
  $CC59,$04 Send the value to the register, and move back to the one before it.
  $CC5D,$01 Decrease the register counter by one.
  $CC5E,$03 Jump back to #R$CC55 until all of the registers have been set.
  $CC61,$01 Return.

c $CC62 Silence Music
@ $CC62 label=SilenceMusic
  $CC62,$04 Write #N$00 to *#R$D009.
@ $CC66 label=SilenceMusic_ClearRegisters
  $CC66,$02 Set the low byte of the AY port numbers in #REGc (#N$FD).
  $CC68,$03 Start from register #N$0D in #REGd, with a value of #N$00 in #REGe.
  $CC6B,$01 This has no effect, as #REGa isn't used again.
@ $CC6C label=SilenceMusic_ClearRegisters_Loop
  $CC6C,$02 Select the register port.
  $CC6E,$02 Select register.
  $CC70,$02 Set the data port in #REGb (#N$BF).
  $CC72,$02 Write zero to the register.
  $CC74,$01 Move on to the next register.
  $CC75,$03 Jump back to #R$CC6C until all of the registers have been cleared.
N $CC78 Set mixer control.
  $CC78,$03 Set the mixer register number (#N$07) in #REGd and its value
. (#N($3F), everything off) in #REGe.
  $CC7B,$02 Set the select port in #REGb (#N$FF).
  $CC7D,$02 Select mixer register.
  $CC7F,$02 Set the data port in #REGb (#N$BF).
  $CC81,$02 Set mixer state.
  $CC83,$01 Return.

g $CC84 Music Step Counter
@ $CC84 label=Music_StepCounter
D $CC84 Counts down to the next step of the music.
B $CC84,$01

g $CC85 Table: Music Commands
@ $CC85 label=Table_MusicCommands
D $CC85 The distance from each byte to the routine for that command, for
. commands #N$80 to #N$8E.
B $CC85,$01 #N($80+(#PC-$CC85)): #R(#PC+#PEEK(#PC)).
L $CC85,$01,$0F

c $CC94 Music Command #N$8E: Stop
@ $CC94 label=MusicCommand_Stop
  $CC94,$04 Write #N$00 to *#R$D009.
  $CC98,$01 Drop the return address from the stack, as there's nothing more to
. play in this frame.
  $CC99,$03 Jump to #R$CC66.

c $CC9C Music Command #N$87: Next Pattern
@ $CC9C label=MusicCommand_NextPattern
  $CC9C,$06 Fetch the position in the pattern list from *#REGix+#N$05 and
. *#REGix+#N$06.
  $CCA2,$06 Fetch the address of the pattern list from *#REGix+#N$03 and
. *#REGix+#N$04.
  $CCA8,$01 Add the position to the address.
  $CCA9,$02 Move the position on to the next pattern.
  $CCAB,$04 Fetch the address of the pattern into #REGde.
  $CCAF,$03 Jump to #R$CCBE if this isn't the end of the list.
N $CCB2 This is the end of the list, so go back to the beginning.
  $CCB2,$06 Fetch the address of the pattern list again.
  $CCB8,$03 Set the position to the second pattern.
  $CCBB,$03 Fetch the address of the first pattern into #REGde.
@ $CCBE label=NextPattern_Store
  $CCBE,$06 Write the position to *#REGix+#N$05 and *#REGix+#N$06.
  $CCC4,$02 Set #REGb back to #N$00.
  $CCC6,$03 Jump to #R$CD58.

c $CCC9 Music Command #N$8B: Noise Only
@ $CCC9 label=MusicCommand_NoiseOnly
D $CCC9 Turns on the noise and turns off the tone for this channel. The AY sound
. chip treats a set bit in the mixer as off.
  $CCC9,$03 Fetch the channel's mixer mask from *#REGix+#N$1E.
  $CCCC,$01 Keep a copy of it in #REGc.
  $CCCD,$02,b$01 Keep only bits 0-2.
  $CCCF,$07 Write the combined bits to the mixer setting at *#R$CEE1(#N$CEE2).
  $CCD6,$03 Jump to #R$CD58.

c $CCD9 Music Command #N$8A: Tone Only
@ $CCD9 label=MusicCommand_ToneOnly
D $CCD9 Turns on the tone and turns off the noise for this channel. The AY sound
. chip treats a set bit in the mixer as off.
  $CCD9,$03 Fetch the channel's mixer mask from *#REGix+#N$1E.
  $CCDC,$01 Keep a copy of it in #REGc.
  $CCDD,$02,b$01 Keep only bits 3-5.
  $CCDF,$07 Write the combined bits to the mixer setting at *#R$CEE1(#N$CEE2).
  $CCE6,$03 Jump to #R$CD58.

c $CCE9 Music Command #N$8C: Tone And Noise
@ $CCE9 label=MusicCommand_ToneAndNoise
  $CCE9,$03 Point #REGhl at the mixer setting at #R$CEE1(#N$CEE2).
  $CCEC,$06 Clear both of the channel's bits, which turns on the tone and the
. noise.
  $CCF2,$02 Jump to #R$CD58.

c $CCF4 Music Command #N$84: Pitch Slide
@ $CCF4 label=MusicCommand_PitchSlide
R $CCF4 DE Pointer to the pattern data
  $CCF4,$02 Fetch the amount to change the pitch by.
  $CCF6,$06 Clear the total change at *#REGix+#N$07 and *#REGix+#N$08.
  $CCFC,$03 Write the amount to *#REGix+#N$0D.
  $CCFF,$04 Set bit 2 of the channel's flags to turn on the slide.
  $CD03,$05 Write the delay before it starts to *#REGix+#N$0E.
  $CD08,$02 Jump to #R$CD58.

c $CD0A Music Command #N$89: Noise Pitch
@ $CD0A label=MusicCommand_NoisePitch
R $CD0A DE Pointer to the pattern data
  $CD0A,$02 Fetch the noise pitch.
  $CD0C,$03 Write it to *#R$CBFC(#N$CBFD).
  $CD0F,$02 Jump to #R$CD58.

c $CD11 Music Command #N$88: Vibrato Settings
@ $CD11 label=MusicCommand_VibratoSettings
R $CD11 DE Pointer to the pattern data
  $CD11,$05 Write the vibrato speed to *#REGix+#N$1B.
  $CD16,$05 Write the vibrato depth to *#REGix+#N$1A.
  $CD1B,$03 Start the vibrato from its full depth.
  $CD1E,$02 Jump to #R$CD58.

c $CD20 Music Command #N$86: Glide Up
@ $CD20 label=MusicCommand_GlideUp
E $CD20 Continue on to #R$CD24.
  $CD20,$04 Set bit 7 of the channel's flags so that the note moves up.

c $CD24 Music Command #N$85: Glide Down
@ $CD24 label=MusicCommand_GlideDown
  $CD24,$04 Set bit 3 of the channel's flags to turn on the glide.
  $CD28,$02 Jump to #R$CD58.

c $CD2A Music Command #N$81: Vibrato Off
@ $CD2A label=MusicCommand_VibratoOff
  $CD2A,$03 Write #N$00 to *#REGix+#N$1D.
  $CD2D,$02 Jump to #R$CD58.

c $CD2F Music Command #N$82: Vibrato On
@ $CD2F label=MusicCommand_VibratoOn
  $CD2F,$04 Write #N$40 to *#REGix+#N$1D.
  $CD33,$02 Jump to #R$CD58.

c $CD35 Music Command #N$83: Slow Vibrato On
@ $CD35 label=MusicCommand_SlowVibratoOn
D $CD35 This only moves the pitch on every other frame.
  $CD35,$04 Write #N$C0 to *#REGix+#N$1D.
  $CD39,$02 Jump to #R$CD58.

c $CD3B Music Command #N$8D: Noise Effect
@ $CD3B label=MusicCommand_NoiseEffect
D $CD3B Swaps the tone for noise on every other frame of the next note.
  $CD3B,$04 Set bit 1 of the channel's flags.
  $CD3F,$02 Jump to #R$CD58.

c $CD41 Music Command #N$80: Rest
@ $CD41 label=MusicCommand_Rest
  $CD41,$03 Write #N$00 to *#REGix+#N$13 to silence the channel.
  $CD44,$04 Reset bit 5 of the channel's flags to turn off the volume envelope.
  $CD48,$02 Jump to #R$CD7B.

c $CD4A Update Music Pattern
@ $CD4A label=UpdateMusicPattern
D $CD4A Counts down the current note of a channel. When it finishes, commands
. are read from the pattern until the next note or rest.
R $CD4A B Always #N$00
R $CD4A IX Pointer to the channel data
  $CD4A,$03 Decrease the note length counter at *#REGix+#N$10 by one.
  $CD4D,$02 Jump to #R$CD88 if the note is still playing.
  $CD4F,$03 Clear the channel's flags.
  $CD52,$06 Fetch the position in the pattern from *#REGix+#N$01 and
. *#REGix+#N$02.
N $CD58 Most of the commands come back here when they've finished.
@ $CD58 label=UpdateMusicPattern_ReadNext
  $CD58,$02 Fetch the next byte from the pattern.
  $CD5A,$04 Jump to #R$CD99 if it's a command, as those are all #N$80 or higher.
N $CD5E Anything lower is a note.
  $CD5E,$03 Write the note to *#REGix+#N$12.
  $CD61,$06 Set the volume to its starting value.
  $CD67,$04 Set bit 5 of the channel's flags to turn on the volume envelope.
  $CD6B,$04 Set bit 6 of the channel's flags so that the volume rises first.
  $CD6F,$06 Write the attack rate to the rate counter at *#REGix+#N$16.
  $CD75,$06 Write the attack length to the length counter at *#REGix+#N$18.
@ $CD7B label=UpdateMusicPattern_StoreLength
  $CD7B,$06 Write the note length to the counter at *#REGix+#N$10.
  $CD81,$06 Write the position in the pattern to *#REGix+#N$01 and
. *#REGix+#N$02.
  $CD87,$01 Return.
N $CD88 The note is still playing, but it might need to glide up or down.
@ $CD88 label=UpdateMusicPattern_Glide
  $CD88,$06 Return if the glide isn't turned on.
  $CD8E,$03 Jump to #R$CD95 if the note is moving down.
  $CD91,$03 Move the note up by one.
  $CD94,$01 Return.
N $CD95 The note is moving down.
@ $CD95 label=UpdateMusicPattern_GlideDown
  $CD95,$03 Move the note down by one.
  $CD98,$01 Return.
N $CD99 Work out which type of command this is.
@ $CD99 label=UpdateMusicPattern_Command
  $CD99,$04 Jump to #R$CDE4 if the command is lower than #N$B8.
  $CD9D,$04 Jump to #R$CDC9 if the command is #N$E0 or higher.
  $CDA1,$04 Jump to #R$CDCF if the command is #N$D0 or higher.
  $CDA5,$04 Jump to #R$CDC2 if the command is lower than #N$C0.
N $CDA9 Commands #N$C0 to #N$CF set the arpeggio.
  $CDA9,$07 Find the arpeggio in #R$CFCB.
  $CDB0,$06 Write its address to *#REGix+#N$0B and *#REGix+#N$09.
  $CDB6,$06 Write the high byte to *#REGix+#N$0C and *#REGix+#N$0A.
  $CDBC,$04 Set bit 4 of the channel's flags to turn on the arpeggio.
  $CDC0,$02 Jump to #R$CD58.
N $CDC2 Commands #N$B8 to #N$BF set the speed of the music.
@ $CDC2 label=UpdateMusicPattern_SetSpeed
  $CDC2,$02 Convert the command to a speed from one to eight.
  $CDC4,$03 Write the speed to *#R$CC20(#N$CC21).
  $CDC7,$02 Jump to #R$CD58.
N $CDC9 Commands #N$E0 to #N$FF set the length of the notes which follow.
@ $CDC9 label=UpdateMusicPattern_SetLength
  $CDC9,$01 Add one, as the lengths start from one.
  $CDCA,$03 Write the length to *#REGix+#N$11.
  $CDCD,$02 Jump to #R$CD58.
N $CDCF Commands #N$D0 to #N$DF set the starting volume, and are followed by the
. rest of the volume envelope.
@ $CDCF label=UpdateMusicPattern_SetEnvelope
  $CDCF,$03 Write the starting volume to *#REGix+#N$19.
  $CDD2,$05 Write the attack rate to *#REGix+#N$14.
  $CDD7,$05 Write the decay rate to *#REGix+#N$15.
  $CDDC,$05 Write the attack length to *#REGix+#N$17.
  $CDE1,$03 Jump to #R$CD58.
N $CDE4 Everything else uses the command table.
@ $CDE4 label=UpdateMusicPattern_UseTable
  $CDE4,$05 Find the entry for the command in #R$CC85. The base address is #N$80
. bytes lower, as that's the first command.
  $CDE9,$02 Add the value to the address of the entry.
  $CDEB,$01 Jump to the routine for the command.

c $CDEC Update Music Channel
@ $CDEC label=UpdateMusicChannel
D $CDEC Works out the pitch and volume of a channel for this frame.
R $CDEC IX Pointer to the channel data
R $CDEC O:A Volume
R $CDEC O:HL Pitch
  $CDEC,$03 Fetch the channel's flags into #REGc.
  $CDEF,$04 Jump to #R$CE37 if the volume envelope has finished.
N $CDF3 The upper four bits of the rate are taken off on each frame. Once those
. run out, the lower four bits are how much the volume changes by.
  $CDF3,$05 Subtract #N$10 from the rate counter at *#REGix+#N$16.
  $CDF8,$02 Jump to #R$CE1F if it isn't time to change the volume yet.
  $CDFA,$04 Jump to #R$CE24 if the volume is falling.
  $CDFE,$03 Add the change to the volume.
  $CE01,$02 Jump to #R$CE04 if the volume isn't too high.
  $CE03,$01 Bring the volume back into range.
@ $CE04 label=UpdateMusicChannel_StoreVolume
  $CE04,$02 Correct for the #N$10 which was taken off the rate.
  $CE06,$03 Write the new volume to *#REGix+#N$13.
  $CE09,$05 Subtract #N$10 from the attack length at *#REGix+#N$18.
  $CE0E,$02 Jump to #R$CE1A if the volume is still rising.
  $CE10,$02 Reset bit 6 of the flags so that the volume starts to fall.
  $CE12,$06 Write the decay rate to the rate counter at *#REGix+#N$16.
  $CE18,$02 Jump to #R$CE37.
N $CE1A The volume is still rising.
@ $CE1A label=UpdateMusicChannel_StoreAttackLength
  $CE1A,$03 Write the attack length to *#REGix+#N$18.
  $CE1D,$02 Jump to #R$CE37.
N $CE1F It isn't time to change the volume yet.
@ $CE1F label=UpdateMusicChannel_StoreRate
  $CE1F,$03 Write the rate counter to *#REGix+#N$16.
  $CE22,$02 Jump to #R$CE37.
N $CE24 The volume is falling.
@ $CE24 label=UpdateMusicChannel_Decay
  $CE24,$03 Turn the change into a negative number.
  $CE27,$03 Add the change to the volume.
  $CE2A,$02 Jump to #R$CE2D if the volume is still above zero.
  $CE2C,$01 Set the volume to #N$00.
@ $CE2D label=UpdateMusicChannel_StoreDecay
  $CE2D,$03 Write the new volume to *#REGix+#N$13.
  $CE30,$03 Decrease the decay length at *#REGix+#N$18 by one.
  $CE33,$02 Jump to #R$CE37 if the volume is still falling.
  $CE35,$02 Reset bit 5 of the flags, as the volume envelope has finished.
N $CE37 The volume is done, so move on to the pitch.
@ $CE37 label=UpdateMusicChannel_Pitch
  $CE37,$03 Fetch the note from *#REGix+#N$12.
  $CE3A,$04 Jump to #R$CE59 if there's no arpeggio.
  $CE3E,$01 Keep the note in #REGb.
  $CE3F,$06 Fetch the position in the arpeggio from *#REGix+#N$0B and
. *#REGix+#N$0C.
  $CE45,$05 Jump to #R$CE51 if this isn't the end of the arpeggio.
  $CE4A,$07 Go back to the start of the arpeggio.
@ $CE51 label=UpdateMusicChannel_AddArpeggio
  $CE51,$07 Move on to the next step for the next frame.
  $CE58,$01 Add this step to the note.
@ $CE59 label=UpdateMusicChannel_GetPitch
  $CE59,$0B Fetch the pitch of the note from #R$CF0B into #REGde.
  $CE64,$07 Jump to #R$CEB3 if vibrato isn't turned on.
  $CE6B,$01 Keep twice the note in #REGh.
  $CE6C,$05 Set #REGb to twice the vibrato depth.
  $CE71,$02 Test whether this is the slow vibrato.
  $CE73,$03 Fetch the vibrato position from *#REGix+#N$1C.
  $CE76,$02 Jump to #R$CE7C if this is the normal vibrato, which moves on every
. frame.
  $CE78,$04 Jump to #R$CE9A if the slow vibrato doesn't move on this frame.
@ $CE7C label=UpdateMusicChannel_MoveVibrato
  $CE7C,$04 Jump to #R$CE8C if the vibrato is moving up.
  $CE80,$03 Subtract the vibrato speed from the position.
  $CE83,$02 Jump to #R$CE97 if it hasn't reached the bottom.
  $CE85,$04 Change the vibrato to move up from now on.
  $CE89,$01 Set the position to #N$00.
  $CE8A,$02 Jump to #R$CE97.
N $CE8C The vibrato is moving up.
@ $CE8C label=UpdateMusicChannel_VibratoUp
  $CE8C,$03 Add the vibrato speed to the position.
  $CE8F,$03 Jump to #R$CE97 if it hasn't reached the top.
  $CE92,$04 Change the vibrato to move down from now on.
  $CE96,$01 Set the position to the top.
@ $CE97 label=UpdateMusicChannel_StoreVibrato
  $CE97,$03 Write the new position to *#REGix+#N$1C.
N $CE9A The change needs to be larger for lower notes, to sound the same.
@ $CE9A label=UpdateMusicChannel_ApplyVibrato
  $CE9A,$01 Swap the pitch into #REGhl, and twice the note into #REGd.
  $CE9B,$03 Find how far the position is from the middle.
  $CE9E,$07 Store the result in #REGde, which can be negative.
@ $CEA5 label=UpdateMusicChannel_CheckOctave
  $CEA5,$04 Jump to #R$CEB1 if this is a high note.
@ $CEA9 label=UpdateMusicChannel_DoubleVibrato_Loop
  $CEA9,$04 Double the size of the change.
  $CEAD,$04 Jump back to #R$CEA9 for each octave that the note is lower by.
@ $CEB1 label=UpdateMusicChannel_AddVibrato
  $CEB1,$01 Add the change to the pitch.
  $CEB2,$01 Move the pitch back to #REGde.
@ $CEB3 label=UpdateMusicChannel_ToggleFrame
  $CEB3,$01 Copy the flags into #REGa.
  $CEB4,$02,b$01 Flip bit 0, which shows whether this is an odd or even frame.
  $CEB6,$03 Write the flags to *#REGix+#N$00.
  $CEB9,$04 Jump to #R$CEDE if there's no pitch slide.
  $CEBD,$03 Fetch the slide delay from *#REGix+#N$0E.
  $CEC0,$02 Decrease the delay by one and jump to #R$CEDB if the slide hasn't
. started yet.
  $CEC2,$08 Fetch the amount to change the pitch by into #REGbc, which can be
. negative.
@ $CECA label=UpdateMusicChannel_ApplySlide
  $CECA,$0D Add it to the total change at *#REGix+#N$07 and *#REGix+#N$08.
  $CED7,$02 Add the total change to the pitch.
  $CED9,$02 Jump to #R$CEDE.
N $CEDB The slide hasn't started yet.
@ $CEDB label=UpdateMusicChannel_StoreSlideDelay
  $CEDB,$03 Write the new delay to *#REGix+#N$0E.
N $CEDE Set up the mixer for this channel. On every other frame, a note with the
. noise effect plays noise in place of its tone.
@ $CEDE label=UpdateMusicChannel_Mixer
  $CEDE,$01 Flip the bits, so that the result is zero when both flags are set.
  $CEDF,$02,b$01 Keep only bits 0-1.
N $CEE1 Self-modifying code. The commands which turn the tone and noise on and
. off change the value which is loaded here.
@ $CEE1 label=UpdateMusicChannel_MixerSetting
  $CEE1,$02 Load the mixer setting into #REGa.
  $CEE3,$02 Jump to #R$CEEF unless both flags were set.
  $CEE5,$03 Fetch the noise pitch from #R$CBFC(#N$CBFD).
  $CEE8,$02,b$01 Flip bit 3.
  $CEEA,$03 Write it to *#R$CC49(#N$CC4A).
  $CEED,$02 Set #REGa to turn on the noise and turn off the tone.
@ $CEEF label=UpdateMusicChannel_StoreMixer
  $CEEF,$09 Change only this channel's bits in *#R$CF04, using the mask from
. *#REGix+#N$1E.
  $CEF8,$01 Move the pitch to #REGhl.
  $CEF9,$03 Fetch the volume from *#REGix+#N$13.
  $CEFC,$01 Return.

g $CEFD AY Register Buffer
@ $CEFD label=AYRegister_PitchA
D $CEFD The values which are sent to the AY sound chip on each frame.
W $CEFD,$02 Registers 0-1: Channel A pitch.
@ $CEFF label=AYRegister_PitchB
W $CEFF,$02 Registers 2-3: Channel B pitch.
@ $CF01 label=AYRegister_PitchC
W $CF01,$02 Registers 4-5: Channel C pitch.
@ $CF03 label=AYRegister_NoisePitch
B $CF03,$01 Register 6: Noise pitch.
@ $CF04 label=AYRegister_Mixer
B $CF04,$01 Register 7: Mixer.
@ $CF05 label=AYRegister_VolumeA
B $CF05,$01 Register 8: Channel A volume.
@ $CF06 label=AYRegister_VolumeB
B $CF06,$01 Register 9: Channel B volume.
@ $CF07 label=AYRegister_VolumeC
B $CF07,$01 Register 10: Channel C volume.
@ $CF08 label=AYRegister_EnvelopeLength
W $CF08,$02 Registers 11-12: Envelope length.
@ $CF0A label=AYRegister_EnvelopeShape
B $CF0A,$01 Register 13: Envelope shape.

g $CF0B Table: Music Notes
@ $CF0B label=Table_MusicNotes
D $CF0B The pitch of each of the #N$60 notes, in rows of one octave.
W $CF0B,$C0,$18

g $CFCB Table: Arpeggios
@ $CFCB label=Table_Arpeggios
D $CFCB The distance from each byte to the start of its arpeggio.
B $CFCB,$01 #N($C0+(#PC-$CFCB)): #R(#PC+#PEEK(#PC)).
L $CFCB,$01,$0D
N $CFD8 The arpeggios are lists of amounts to add to the note, and end with
. #N$87.
B $CFD8,$04
B $CFDC,$04
B $CFE0,$05
B $CFE5,$05
B $CFEA,$04
B $CFEE,$04
B $CFF2,$04
B $CFF6,$04
B $CFFA,$03
B $CFFD,$03
B $D000,$03
B $D003,$03
B $D006,$03

g $D009 Music Playing Flag
@ $D009 label=MusicPlaying_Flag
D $D009 Set while there's music playing.
B $D009,$01

g $D00A Table: Tunes
@ $D00A label=Table_Tunes
D $D00A The address of the pattern list for each of the three channels.
W $D00A,$06,$02 The main tune.
W $D010,$06,$02 The winning tune.

g $D016 Music Pattern Lists
@ $D016 label=PatternList_MainTune_ChannelA
D $D016 The order in which the patterns are played. Each list ends with
. #N($0000,$04,$04), and then starts again from the beginning.
W $D016,$1A,$02
@ $D030 label=PatternList_MainTune_ChannelB
W $D030,$1A,$02
@ $D04A label=PatternList_MainTune_ChannelC
W $D04A,$1A,$02
@ $D064 label=PatternList_WinningTune_ChannelA
W $D064,$04,$02
@ $D068 label=PatternList_WinningTune_ChannelB
W $D068,$04,$02
@ $D06C label=PatternList_WinningTune_ChannelC
W $D06C,$04,$02

b $D070 Music Patterns
@ $D070 label=Music_Patterns
D $D070 The notes and commands for each pattern. See #R$CD4A for how they're
. read. The music is only heard on a 128K Spectrum, as it needs the AY sound
. chip.
N $D070 Main tune, channel A.
N $D070 #HTML(#PATTERN($D070,$00C0)(pattern-01))
  $D070,$7A,$08
N $D0EA Main tune, channel A.
N $D0EA #HTML(#PATTERN($D0EA,$00C0)(pattern-02))
  $D0EA,$75,$08
N $D15F Main tune, channel A.
N $D15F #HTML(#PATTERN($D15F,$00C0)(pattern-03))
  $D15F,$61,$08
N $D1C0 Main tune, channel A.
N $D1C0 #HTML(#PATTERN($D1C0,$00C0)(pattern-04))
  $D1C0,$61,$08
N $D221 Main tune, channel B.
N $D221 #HTML(#PATTERN($D221,$00C0)(pattern-05))
  $D221,$35,$08
N $D256 Main tune, channel B.
N $D256 #HTML(#PATTERN($D256,$00C0)(pattern-06))
  $D256,$31,$08
N $D287 Main tune, channel B.
N $D287 #HTML(#PATTERN($D287,$00C0)(pattern-07))
  $D287,$19,$08
  $D2A0,$18,$08
N $D2B8 Main tune, channel B.
N $D2B8 #HTML(#PATTERN($D2B8,$00C0)(pattern-08))
  $D2B8,$31,$08
N $D2E9 Main tune, channel C.
N $D2E9 #HTML(#PATTERN($D2E9,$00C0)(pattern-09))
  $D2E9,$31,$08
N $D31A Main tune, channel C.
N $D31A #HTML(#PATTERN($D31A,$00C0)(pattern-10))
  $D31A,$16,$08
  $D330,$1B,$08
N $D34B Main tune, channel C.
N $D34B #HTML(#PATTERN($D34B,$00C0)(pattern-11))
  $D34B,$25,$08
N $D370 Main tune, channel C.
N $D370 #HTML(#PATTERN($D370,$00C0)(pattern-12))
  $D370,$25,$08
N $D395 Main tune, channel C. This pattern is just a rest, so it's silent.
  $D395,$08,$08
N $D39D Winning tune, channel A.
N $D39D #HTML(#PATTERN($D39D,$0180)(pattern-14))
  $D39D,$2A,$08
N $D3C7 Winning tune, channel B.
N $D3C7 #HTML(#PATTERN($D3C7,$0180)(pattern-15))
  $D3C7,$1F,$08
N $D3E6 Winning tune, channel C.
N $D3E6 #HTML(#PATTERN($D3E6,$0180)(pattern-16))
  $D3E6,$20,$08

u $D406
  $D406,$00FA,$10

b $D500 Speech Data
@ $D500 label=Data_Speech
D $D500 The 1-bit recording of "ONE HUNDRED AND EIGHTY!" played by #R$CA7C.
  $D500,$0800,$20

b $DD00 Graphics: Pub Scene
@ $DD00 label=Graphics_PubScene
D $DD00 The pub, which is shown while the opponent is throwing.
N $DD00 #UDGTABLE
. { =h Pub Scene }
. { #SCR$02,$00,$00,$20,$18,$DD00,$F500(pub-scene) }
. UDGTABLE#
  $DD00,$1800,$20 Pixels.
  $F500,$0300,$20 Attributes.

g $F800 Keyboard Buffer
@ $F800 label=Keyboard_Buffer
D $F800 One byte for each row of the keyboard, where a set bit means that the
. key is being pressed.
B $F800,$07,$01
@ $F807 label=Keyboard_Buffer_LastRow
B $F807,$01

u $F808
  $F808,$02

g $F80A Buffer Pointer
@ $F80A label=Buffer_Pointer
D $F80A Where to store the next parameter for a control code.
W $F80A,$02

g $F80C Print Variables
@ $F80C label=PrintVariable_First
D $F80C The parameters which followed the last control code.
B $F80C,$01
@ $F80D label=PrintVariable_Second
B $F80D,$01

u $F80E
  $F80E,$06

g $F814 Buffer Control Code
@ $F814 label=Buffer_ControlCode
D $F814 The control code which is waiting for its parameters.
B $F814,$01

g $F815 Buffer Counter
@ $F815 label=Buffer_Counter
D $F815 How many parameters the control code is still waiting for.
B $F815,$01

g $F816 Print Flag
@ $F816 label=Print_Flag
D $F816 Set by control code #N($18), but nothing checks it.
B $F816,$01

g $F817 Print Left Margin
@ $F817 label=Print_LeftMargin
D $F817 The column which each new line starts from.
B $F817,$01

g $F818 Print Position
@ $F818 label=Print_Column
D $F818 The character column and row where the next character is printed.
B $F818,$01
@ $F819 label=Print_Row
B $F819,$01

g $F81A Font Pointer
@ $F81A label=Font_Pointer
D $F81A Pointer to the font. The first character in it is the ASCII space
. (#N$20).
W $F81A,$02

g $F81C Print: Attribute Buffer Pointer
@ $F81C label=PrintAttributeBuffer_Pointer
D $F81C Pointer to the attribute buffer location of where the characters will
. be printed.
W $F81C,$02

g $F81E Print: Attribute Variable
@ $F81E label=Print_AttributeVariable
D $F81E Helper variable for printing routines.
.
. Holds an attribute value to copy for #R$97D5.
B $F81E,$01

u $F81F
W $F81F,$02

g $F821 Control Byte
@ $F821 label=ControlByte
D $F821 Which controls the player is pressing.
. #TABLE(default,centre,centre) { =h Bit | =h Control }
. { 0 | Right }
. { 1 | Left }
. { 2 | Down }
. { 3 | Up }
. { 4 | Fire }
. TABLE#
B $F821,$01

u $F822
  $F822,$05

g $F827 Initial Stack Pointer
@ $F827 label=Initial_StackPointer
D $F827 Holds the initial value of the stack pointer.
. This is set in #R$9183 and restored only at #R$95BE.
W $F827,$02

u $F829
  $F829,$02

g $F82B Print: Screen Buffer Pointer
@ $F82B label=PrintScreenBuffer_Pointer
D $F82B Pointer to the screen buffer location of where the characters will be
. printed.
W $F82B,$02

u $F82D
  $F82D,$37

g $F864 Shift Key State
@ $F864 label=ShiftKey_State
D $F864 Bit 0 is set when CAPS SHIFT is being pressed, and bit 1 for SYMBOL
. SHIFT.
B $F864,$01

g $F865 Last Key
@ $F865 label=LastKey
D $F865 The ASCII code of the last key to be pressed.
B $F865,$01

g $F866 Key Repeat Delay
@ $F866 label=KeyRepeat_Delay
D $F866 Counts down to when a key which is being held down repeats.
B $F866,$01

u $F867
  $F867,$99

g $F900 Table: Screen Addresses
@ $F900 label=Table_ScreenAddresses
D $F900 The screen buffer address of every other pixel line, created by #R$9635.
. Nothing reads this table.
W $F900,$0100,$08

u $FA00
  $FA00,$03FD,$10

c $FDFD Alias: Interrupt Jump Dispatcher
@ $FDFD label=AliasInterruptRedirect
D $FDFD All generated interrupts jump here and then are redirected to #R$95ED.
  $FDFD,$03 Jump to #R$95ED.

b $FE00 Interrupt Low-Order Byte Jump Table
@ $FE00 label=InterruptLowOrderByteJumpTable
D $FE00 Every byte is #N($FD), so that all interrupts jump to #R$FDFD whichever
. entry is used. See #R$95D2.
  $FE00,$0101,$10

u $FF01
  $FF01,$57,$10

u $FF58 User-Defined Graphics
D $FF58 The Spectrum's own user-defined graphics area, which the game never
. uses. The ROM fills it with copies of the letters A to U when the machine
. starts up. Most of it was saved to the tape along with the game, and only the
. last #N$3C bytes (from #R$FF58(#N$FFC4)) come from the Spectrum itself.
B $FF58,$08 #N((#PC-$FF58)/$08+$90) (#CHR((#PC-$FF58)/$08+$41)):
. #UDG(#PC,attr=$46)
L $FF58,$08,$15
