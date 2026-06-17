;----------------------------------------------------------------------------

	INCLUDE "aster0.inc"

DemoModeRocks		EQU	11	; Number of rocks on Demo mode
ShipsPerGame		EQU	3
BulletTimerVal		EQU	24	; Bullet lifespan, gameloop cycles
WaveTimerVal		EQU	60	; Time before new wave, gameloop cycles
ShipHitTimerVal		EQU	50	; Time for ship explosion, gameloop cycles
GameOverTimerVal	EQU	120	; Time after Game Over sign to return to demo mode

; Screen size: 384 x 256
; Internal coordinate system: (0,0) at left-top corner
; Internal-to-screen conversion formula:
;   X' = X / 8
;   Y' = Y / 8
;MaximumX	  EQU	3071	; Max X value
;MaximumY	  EQU	2047	; Max Y value
CenterX		  EQU	1536	; MaximumX / 2, for ship centering
CenterY		  EQU	1024	; MaximumY / 2, for ship centering

SCREEN EQU $9000	; Game screen start address

;----------------------------------------------------------------------------

	ORG	ASTERCOD0_END
; Start point after loading
    REPT 512
      nop
    ENDR
  ;di
  ;ld SP,$9000

;   ld B,16
;   ld HL,$9810		; screen address
; .loop:
;   push BC
;   push HL		; screen address
;   ex DE,HL
;   ld A,B
; ; Calculate sprite address, A = 0..16
;   add a,a
;   ld l,a
;   ld h,0
;   ld bc,TableMul384
;   add hl,bc
;   ld a,(hl)		; lo byte
;   inc hl
;   ld h,(hl)		; hi byte
;   ld l,a
;   ld bc,Ship00S0	; base sprite address
;   add hl,bc		; now HL = base sprite address for the ship direction
;   ex DE,HL
;   push DE
;   call DrawSprite24x16
;   pop DE
;   ld HL,384*17
;   add HL,DE
;   ex DE,HL
;   pop HL		; screen address
;   push HL
;   ld BC,$0020		; lower
;   add HL,BC
;   call DrawSprite24x16R
;   pop HL
;   ld DE,$0200
;   add HL,DE
; ;
;   pop BC
;   dec B
;   jp nz,.loop
; ;
;   ld DE,RockM0S0
;   ld HL,$9860
;   call DrawSprite24x16
;   ld DE,RockM1S0
;   ld HL,$9B60
;   call DrawSprite24x16
;   ld DE,RockM2S0
;   ld HL,$9E60
;   call DrawSprite24x16
;   ld DE,RockM3S0
;   ld HL,$A160
;   call DrawSprite24x16
; ;
;   ld HL,$9880
;   call DrawRockL0S0
;   ld HL,$9C80
;   call DrawRockL1S0
;   ld HL,$A080
;   call DrawRockL2S0
;   ld HL,$A480
;   call DrawRockL3S0
;

;   ld A,1
;   ld (ShipStatus),a
;   ;call CenterShip
;   call DrawObjects
;   ld B,12
; .loop:
;   push BC
; ;
;   xor A
;   ld (ShipScrAddr),A
;   ld (ShipScrAddr+1),A
; ;
;   ld HL,$8FF0
; .loop1:
;   dec L
;   jp nz,.loop1
;   dec H
;   jp nz,.loop1
; ;
;   ld HL,(ShipXPos)
;   ld DE,12
;   add HL,DE
;   ld (ShipXPos),HL
;   ld HL,(ShipYPos)
; ;   ld DE,13
; ;   add HL,DE
; ;   ld (ShipYPos),HL
;   call DrawObjects
; ;
;   pop BC
;   dec B
;   jp nz,.loop
; ;
; .inf: jp .inf

RestartDemo:
  call ClearScreen
  call InitGameVars 	; Init vars and reset all objects
  call InitWaveVars	; Create wave for the demo mode
; Adjust rocks sizes for demo mode
  ld A,3		; 3 = L-size rock
  ld (AstObjects+11*3+1),A
  ld (AstObjects+11*4+1),A
  ld (AstObjects+11*5+1),A
  ld (AstObjects+11*6+1),A
  dec A			; 2 = S-size rock
  ld (AstObjects+11*7+1),A
  ld (AstObjects+11*8+1),A
  ld (AstObjects+11*9+1),A
  ld (AstObjects+11*10+1),A
  xor a
  ld (NumPlayers),a	; select demo mode
  ;call WaitKeyUp
;   ld A,1 ;DEBUG
;   ld (ShipStatus),a
;
  ld hl,SAPressToStart
  call DrawAString
  ld hl,SATitle1
  call DrawAString
  ld hl,SATitle2
  call DrawAString
;
DemoLoop:
  call DrawObjects
  call UpdateObjects

  call ReadKeyboard
  call ProcessKeyboard
;
;   ld HL,$FFF0
; .loop1:
;   dec L
;   jp nz,.loop1
;   dec H
;   jp nz,.loop1
;
  jp DemoLoop


;----------------------------------------------------------------------------

FireSw		EQU $0100	; Fire button status
ThrustSw	EQU $0101	; Thrust button status
HyprSpcSw	EQU $0102	; Hyper button status
NumPlayers	EQU $0103	; 0 = Not playing, 1 = In the Game
PlayerScore	EQU $0104	; Player score as two BCD bytes
PlayerShips	EQU $0106	; Current number of player ships
IndicatorsFlag	EQU $0107	; Flag indicating we have to redraw indicators - Score/Ships
ShipXAccel	EQU $0108
ShipYAccel	EQU $0109
WaveNumber	EQU $010A
CurAsteroids	EQU $010B	; Current number of asteroids
WaveTimer	EQU $010C	; Timer used before new wave

ShipDir:		db	8	; Ship direction 0..31; 0 = W, 8 = N, 16 = E, 24 = S
ShipBulletSR:		db	0	; Counter to limit ship fire rate
ScrTimer:		db	0	; Countdown timer for saucer spawn
ScrTmrReload:		db	0	; Reload value for saucer timer
ShipHitTimer:		db	0	; Timer used on ship hit
GameOverTimer:		db	0	; Timer for timeout after the Game Over sign

; Object record format:
; + 0:      Status byte: 0 = Not active
; + 1:      Type 0..7 / Subtype
; + 2-3:    X position
; + 4-5:    Y position
; + 6:      X speed
; + 7:      Y speed
; + 8-9:    Screen address for rendered object, or 0 if not rendered yet
; + 10:     Shift 0..7 for rendered object, or $FF if not rendered yet
MaxObjects EQU 38	; Total 38 object records
ObjectSize = 11
Objects:
; Ship object record
ShipStatus:		db	0	; 0=No Ship Or In Hyperspace, 1=Alive, $A0-FF=Ship Exploding
			db	0	; Type = Ship
ShipXPos:		dw	CenterX
ShipYPos:		dw	CenterY
ShipXSpeed:		db	0
ShipYSpeed:		db	0
ShipScrAddr:		dw	0
ShipShift:		db	$FF
; Soucer object record
ScrStatus:		db	0
			db	1	; Type = Soucer
ScrXPos:		dw	0
ScrYPos:		dw	0
SaucerXSpeed:		db	0
SaucerYSpeed:		db	0
			db	0,0,$FF
; Asteroid objects, 26 records
MaxAsteroids = 26
AstObjects:
  REPT MaxAsteroids
			db	0, 4, 0,0,0,0, 0,0, 0,0,$FF
  ENDR
; Ship bullet objects, 4 records
ShipShotObjects:	db	0, 5, 0,0,0,0, 0,0, 0,0,$FF
			db	0, 5, 0,0,0,0, 0,0, 0,0,$FF
			db	0, 5, 0,0,0,0, 0,0, 0,0,$FF
			db	0, 5, 0,0,0,0, 0,0, 0,0,$FF
; Soucer bullet objects, 2 records
ScrShotObjects:		db	0, 5, 0,0,0,0, 0,0, 0,0,$FF
			db	0, 5, 0,0,0,0, 0,0, 0,0,$FF
; Ship debris objects, 4 records
ShipDebrisObjects:	db	0, $87, 0,0,0,0, -3,-2, 0,0,$FF	; goes SW
			db	0, $87, 0,0,0,0, 2,3,   0,0,$FF	; goes NE
			db	0, $07, 0,0,0,0, 3,-1,  0,0,$FF	; goes SE
			db	0, $07, 0,0,0,0, -3,3,  0,0,$FF	; goes NW
; End of the Objects array
;
; X,Y shifts from object's sprite left-top corner to the object center
DrawObjsXYShift:
  db	8, 8		; 0 - ship
  db	8, 7		; 1 - sauser
  db	4, 4		; 2 - S-size rock
  db	8, 8		; 3 - M-size rock
  db	12, 16		; 4 - L-size rock
  db	0, 0		; 5 - ship or sauser bullets
  db	8, 8		; 6 - shrapnel
  db	4, 4		; 7 - debris
;
; Object's hit radius table to use in collision detection
ObjectsHitRadius:
  db	64		; 0 - ship
  db	36		; 1 - sauser
  db	102		; 2 - S-size rock
  db	144		; 3 - M-size rock
  db	216		; 4 - L-size rock
  db	0		; 5 - ship or sauser bullets
  db	0		; 6 - shrapnel
  db	0		; 7 - debris

;----------------------------------------------------------------------------

SATitle1:	dw $9AD0
		DEFM "ORIGINAL GAME 1979 ATARI INC",0
SATitle2:	dw $9AE0
		DEFM "SPECIALIST DEMO NZEEMIN 2026",0
SAPressToStart:	dw $9E10
		DEFM "PRESS FIRE TO START",0
SAWaveSign:	dw $9E20
		DEFM "WAVE ",0
SAWaveSpace:	dw $9E20
		DEFM "      ",0
SAGameOver:	dw $9B40
		DEFM "GAME OVER",0

;----------------------------------------------------------------------------

; Initialize game variables AND reset all objects
InitGameVars:
  xor a
  ld (WaveNumber),a
  ld (ShipStatus),a
  ld (PlayerScore),a
  ld (PlayerScore+1),a
  ld (CurAsteroids),a
  ld a,ShipsPerGame
  ld (PlayerShips),a
  ld (IndicatorsFlag),a		; need to redraw the indicators
;
; Deactivate all objects
ResetAllObjects:
  ld hl,Objects
  ld b,MaxObjects
  ld de,ObjectSize
  xor a
ResetAllObjects_0:
  ld (hl),a		; set Status to inactive
  add hl,de
  dec b
  jp nz,ResetAllObjects_0
  ld (CurAsteroids),a	; reset the rocks counter
  ret

DrawObjects:
  ld b,MaxObjects	; number of objects
  ld hl,Objects
DrawObjects_1:
  ld a,(hl)		; get status byte
  or a			; empty object?
  jp z,DrawObjects_next	; yes => skip it
  push bc
  inc HL
  push hl		; store object address + 1
; get object type
  ld A,(HL)		; get type
  ld (DrawObjects_otype1+1),A ; set type in DrawOneObject procedure
  ld (DrawOneObject_1A+1),A ; set type in DrawOneObject procedure
; check if we need to un-draw rendered object
  ld DE,8
  add HL,DE		; HL points to rendered screen address
  ld A,$FF
  ld (DrawObjects_undraw1+1),A ; set "don't undraw" mark
  ld A,(HL)		; get high byte of screen address
  or A			; rendered?
  jp z,.skipundraw
; prepare to un-draw the rendered object
  ld D,A
  dec HL
  ld E,(HL)		; DE = screen address
  inc HL
  inc HL
  ld A,(HL)		; A = shift
  ld (DrawObjects_undraw1+1),A ; set shift
  ex DE,HL
  ld (DrawObjects_undraw2+1),HL ; set screen address
.skipundraw:
; draw the object
  pop HL		; restore object address + 1
  push HL
DrawObjects_otype1:
  ld A,$00		; !!MUT-ARG!! object type
  call DrawOneObject
; Un-draw the rendered object
DrawObjects_undraw1:
  ld A,$00		; !!MUT-ARG!! shift, of $FF = don't un-draw
  inc A
  jp z,DrawObjects_undraw3
  dec A
DrawObjects_undraw2:
  ld DE,$0000		; !!MUT-ARG!! screen address
  pop HL		; restore object address + 1
  push HL
  call DrawOneObject2	; un-draw the object on previous location
DrawObjects_undraw3:
; finishing the iteration
  pop hl		; restore object address + 1
  pop bc
  dec HL		; back to object address
DrawObjects_next:
  ld de,ObjectSize	; record size
  add hl,de		; next object record
  dec b
  jp nz,DrawObjects_1	; continue the loop by objects
  ret

; Un-draw one object
; HL = object address + 1, DE = screen address, A = shift
DrawOneObject2:
  push HL		; store object address + 1
  jp DrawOneObject_1

; Draw one object:
;  - calculate screen address and shift
;  - store screen address and shift in the object record
;  - calculate draw procedure address and call it
; HL = object address + 1, A = object type
DrawOneObject:
  push HL		; store object address + 1
  inc hl		; now HL = object address + 2, points to the object X
  call CalcScreenAddr
; now HL = screen address, A = shift
  ex de,hl		; now DE = screen address
; store the screen address and shift, to un-draw on the next round
  pop HL		; restore object address + 1
  push HL
  ld BC,7
  add HL,BC		; HL = object address + 8, points to rendered address
  ld (HL),E
  inc HL
  ld (HL),D		; rendered address stored
  inc HL
  ld (HL),A		; shift stored
DrawOneObject_1:
; DE = screen address, A = shift
  ld (DrawOneObject_2+1),A  ; store the shift
; calculate draw procedure address
DrawOneObject_1A:
  ld A,$00		; !!MUT-ARG!! object type
  and 7			; 0..7
  add a,a
  ld c,a
  ld b,0
  ld hl,DrawProcTable
  add hl,bc
  ld a,(hl)
  inc hl
  ld h,(hl)
  ld l,a		; now HL = draw procedure address
; call the draw procedure
  ld (DrawOneObject_3+1),hl  ; prepare the call parameter
DrawOneObject_2:
  ld a,$00		; shift 0..7
  pop hl		; restore record address + 1
  dec HL		; back to object address
DrawOneObject_3:
  jp $0000		; call the draw procedure; HL = object address, DE = screen address, A = shift 0..7

DrawProcTable:
  dw DrawShipProc	; 0 - ship
  dw DrawSauserProc	; 1 - sauser
  dw DrawRockSProc	; 2 - S-size rock
  dw DrawRockMProc	; 3 - M-size rock
  dw DrawRockLProc	; 4 - L-size rock
  dw DrawBulletProc	; 5 - ship or sauser bullets
  dw DrawShrapnelProc	; 6 - shrapnel
  dw DrawDebrisProc	; 7 - debris

; For all draw procedures registers are:
; HL = object address, DE = screen address, A = shift 0..7

DrawShipProc:
  push af		; save A = shoft 0..7
  ld a,(ShipDir)	; get ship direction
  and $1F		; 0..31
  cp 16			; 0..15 or 16..31 ?
  ld hl,DrawSprite24x16	; draw sprite up-to-down
  jp c,DrawShipProc_2	; ShipDir = 0..15 => jump
; ShipDir = 16..31
  ld c,a
  ld a,32
  sub c			; A = 16..1
  ld hl,DrawSprite24x16R	; draw sprite down-to-up
DrawShipProc_2:
  ld (DrawShipProc_4+1),hl  ; put draw sprite call address
; Calculate sprite address, A = 0..16
  add a,a
  ld l,a
  ld h,0
  ld bc,TableMul384
  add hl,bc
  ld a,(hl)		; lo byte
  inc hl
  ld h,(hl)		; hi byte
  ld l,a
  ld bc,Ship00S0	; base sprite address
  add hl,bc		; now HL = base sprite address for the ship direction
; Chech the Thrust status, adjust the sprite if needed
  ld a,(ThrustSw)	; get Thrust button status
  or a
  jp z,DrawShipProc_3
  ld bc,384*17		; shift from Ship sprite to Ship+Fire sprite
  add hl,bc
DrawShipProc_3:
  pop af		; restore shift A = 0..7
  call Multiply48Base	; calculate sprite address based on shift A = 0..7
  ex de,hl		; now HL = screen address, DE = sprite address
DrawShipProc_4:
  call DrawSprite24x16
  ret

DrawSauserProc:
;TODO
  ret

DrawRockSProc:
  push af		; save shift
  inc hl		; now HL = object record + 1, at Type
  ld a,(hl)		; get type/subtype
  and $C0		; bits 6-7 = subtype
  ld l,a
  ld h,0
  add hl,hl		; subtype 0..3 * 128
  ld bc,RockS0S0	; base sprite address
  add hl,bc
  pop af		; restore shift
  call Multiply16Base	; calculate sprite address based on shift A = 0..7
  ex de,hl		; now HL = screen address, DE = sprite address
  call DrawSprite16x8
  ret

DrawRockMProc:
  push af		; save shift
  inc hl		; now HL = object record + 1, at Type
  ld a,(hl)		; get type/subtype
  rla
  rla
  and 3			; subtype 0..3
  add a,a
  ld l,a
  ld h,0
  ld bc,TableMul384
  add hl,bc
  ld a,(hl)		; lo byte
  inc hl
  ld h,(hl)		; hi byte
  ld l,a
  ld bc,RockM1S0	; base sprite address
  add hl,bc
  pop af
  call Multiply48Base	; calculate sprite address based on shift A = 0..7
  ex de,hl		; now HL = screen address, DE = sprite address
  call DrawSprite24x16
  ret

DrawRockLProc:
  add a,a
  ld c,a		; save shift * 2
  inc hl		; now HL = object record + 1, at Type
  ld a,(hl)		; get type/subtype
  rra
  rra			; subtype bits 6..7 -> bits 4..5
  and $30
  or c			; now A = draw procedure number * 2
  ld hl,DrawRockLAddrs	; table address
  add a,l
  ld l,a
  jp nc,DrawRockLProc_1
  inc h
DrawRockLProc_1:	; now HL = address in the table
  ld c,(hl)		; get lo
  inc hl
  ld b,(hl)		; get hi; now BC = sprite drawing code address
  ex de,hl		; now HL = screen address
  push bc		; store the sprite drawing code address to call
  ret			; jumping to the sprite drawing code
DrawRockLAddrs:
  dw	DrawRockL0S0, DrawRockL0S1, DrawRockL0S2, DrawRockL0S3
  dw	DrawRockL0S4, DrawRockL0S5, DrawRockL0S6, DrawRockL0S7
  dw	DrawRockL1S0, DrawRockL1S1, DrawRockL1S2, DrawRockL1S3
  dw	DrawRockL1S4, DrawRockL1S5, DrawRockL1S6, DrawRockL1S7
  dw	DrawRockL2S0, DrawRockL2S1, DrawRockL2S2, DrawRockL2S3
  dw	DrawRockL2S4, DrawRockL2S5, DrawRockL2S6, DrawRockL2S7
  dw	DrawRockL3S0, DrawRockL3S1, DrawRockL3S2, DrawRockL3S3
  dw	DrawRockL3S4, DrawRockL3S5, DrawRockL3S6, DrawRockL3S7

DrawShrapnelProc:
  ld hl,ShrapnelS0	; base sprite address - smaller sprite
  call Multiply24Base	; calculate sprite address based on shift A = 0..7
  ex de,hl		; now HL = screen address, DE = sprite address
  call DrawSprite24x16EvenRows
  ret

DrawBulletProc:
  and 7
  ld c,a		; shift 0..7
  ld b,0
  ld hl,ShotSprite	; base sprite address
  add hl,bc
  ld a,(hl)		; bullet sprite byte
  ex de,hl		; now HL = screen address
  xor (hl)
  ld (hl),a
  ret

DrawDebrisProc:
  ld c,a		; save shift
  inc hl		; now HL = object record + 1, at Type
  ld a,(hl)
  ld hl,Debris1S0	; base sprite address
  rla			; check bit 7
  jp nc,DrawDebrisProc_1
  ld hl,Debris2S0	; base sprite address
DrawDebrisProc_1:
  ld a,c
  call Multiply16Base	; calculate sprite address based on shift A = 0..7
  ex de,hl		; now HL = screen address, DE = sprite address
  call DrawSprite16x8
;TODO: use reflections
  ret

; Multiply A by 16; A = 0..7, HL = base address
; Result: HL = base address + A * 16
Multiply16Base:
  and 7
  add a,a
  add a,a
  add a,a
  add a,a
  ld c,a
  ld b,0
  add hl,bc
  ret

; Multiply A by 24; A = 0..7, HL = base address
; Result: HL = base address + A * 24
Multiply24Base:
  push hl		; store base address
  and 7
  add a,a
  ld c,a
  ld b,0
  ld hl,TableMul24
  add hl,bc		; now HL = address in the table
  ld c,(hl)		; get lo
  inc hl
  ld b,(hl)		; get hi; now HL = A * 48
  pop hl		; restore base address
  add hl,bc
  ret

; Multiply A by 48; A = 0..7, HL = base address
; Result: HL = base address + A * 48
Multiply48Base:
  push hl		; store base address
  and 7
  add a,a
  ld c,a
  ld b,0
  ld hl,TableMul48
  add hl,bc		; now HL = address in the table
  ld c,(hl)		; get lo
  inc hl
  ld b,(hl)		; get hi; now HL = A * 48
  pop hl		; restore base address
  add hl,bc
  ret

TableMul24:
	dw	0, 24, 24*2, 24*3, 24*4, 24*5, 24*6, 24*7
TableMul48:
	dw	0, 48, 48*2, 48*3, 48*4, 48*5, 48*6, 48*7
TableMul384:
	dw	384*0,  384*1,  384*2,  384*3,  384*4,  384*5,  384*6,  384*7
	dw	384*8,  384*9,  384*10, 384*11, 384*12, 384*13, 384*14, 384*15
	dw	384*16, 384*17, 384*18, 384*19, 384*20, 384*21, 384*22, 384*23
	dw	384*24, 384*25, 384*26, 384*27, 384*28, 384*29, 384*30, 384*31

; Calculate screen address and shift from the object coordinates
;   A = object type
;   HL = object address + 2, points to X pos word, next one is Y pos word
; Returns:
;   HL = screen address
;   A = shift 0..7
CalcScreenAddr:
; calculate address for X,Y-shifts for the object
  and 7			; object type 0..7
  add a,a
  ld de,DrawObjsXYShift	; table address
  add a,e
  ld e,a
  jp nc,CalcScreenAddr_1
  inc d
CalcScreenAddr_1:	; now DE = address for X,Y-shifts
  push de		; save the address
; get X position
  ld e,(hl)		; get X lo
  inc hl		; now HL = object record + 3, at X hi
  ld d,(hl)		; get X hi
  inc HL
  ld (CalcScreenAddr_CalcY+1),HL ; save HL = object record + 4
; divide X by 8
  or A
  ld a,D
  rra			; 1 hi
  ld D,a
  ld a,E
  rra			; 1 lo
  or A
  ld E,a
  ld a,D
  rra			; 2 hi
  ld D,a
  ld a,E
  rra			; 2 lo
  or A
  ld E,a
  ld a,D
  rra			; 3 hi
  ld D,a
  ld a,E
  rra			; 3 lo, now DA = 0..383 screen X pos
; sub X-shift
  pop HL		; restore address for X,Y-shifts
  sub (hl)
  jp nc,.skipshc
  dec D
  jp p,.skipshc
  inc D
  inc D			; +256
  add A,128		; +128 = 384-256
.skipshc:
  ld E,A		; now DE = 0..383 screen X pos, minus X-shift
  inc hl
  ld b,(hl)		; get Y-shift for later use
  push af		; save A for the shift
; divide DE by 8 -> A
  ld A,D
  rra			; 4 hi -> CY
  ld A,E
  rra			; 4 lo
  or A
  rra
  or A
  rra			; now A = column, but maybe out of 0..47 range
;  jp p,.colposit
;  add a,48
;.colposit:
  cp 48
  jp c,.colnoover
  sub 48
.colnoover:
  push af		; save A = 0..47 screen column
CalcScreenAddr_CalcY:
; get Y position
  ld HL,$0000		; !!MUT-ARG!! now HL = object record + 4, at Y lo
  ld e,(hl)		; get Y lo
  inc hl		; now HL = object record + 5, at Y hi
  ld a,(hl)		; get Y hi; we don't need HL value anymore
; divide Y position by 8
  rra			; 1 hi
  ld d,a
  ld a,e
  rra			; 1 lo
  ld e,a
  ld a,d
  rra			; 2 hi
  ld d,a
  ld a,e
  rra			; 2 lo
  ld e,a
  ld a,d
  rra			; 3 hi
  ld d,a
  ld a,e
  rra			; 3 lo, now A = 0..255 screen Y pos
  ;sub B
  add a,b		; now A = 0..255 screen Y pos, plus Y-shift
; prepare results and return
  ld l,a
  pop af		; restore A screen column
  add $90		; + screen start address, high byte
  ld h,a
  pop af		; restore A shift
  and 7			; keep 0..7 shift value
  ret

; Update all objetcs
UpdateObjects:
  ld b,MaxObjects	; number of objects
  ld hl,Objects
UpdateObjects_1:
  ld a,(hl)		; get status byte
  or a			; empty object?
  jp z,UpdateObjects_next	; yes => skip it
  push bc
  push hl		; store object address
  inc hl		; now HL = object address + 1, at Type
; check the object type
  ld a,(hl)		; get type
  and 7			; 0..7
  cp 5			; 5..7 ? these object types use Status as lifespan timer
  jp c,UpdateObjects_2
  dec hl		; go back to Status
  dec (hl)		; decrement the Status
  inc hl
UpdateObjects_2:
  inc hl
  inc hl
  inc hl
  inc hl
  inc hl		; now HL = object address + 6, at X speed
; update X
  ld a,(hl)		; get X speed
  or a
  jp z,UpdateObjects_skipX  ; zero SpeedX => skip
  ld b,0		; B will be hi byte for speed - sign extension
  jp p,UpdateObjects_X1	; skip if positive
  ld b,$FF		; sign extension
UpdateObjects_X1:
  ld c,a		; now BC = SpeedX
  push hl		; store HL = object address + 6
  dec hl
  dec hl
  dec hl		; now HL = object address + 3, at X hi
  ld d,(hl)
  dec hl		; now HL = object address + 2, at X lo
  ld e,(hl)		; now DE = X position
  ex de,hl		; now HL = X position, DE = object address + 2
  add hl,bc		; X = X + SpeedX
; for negative, add #0C00 to wrap into positive
  ld a,h
  or a
  jp p,UpdateObjects_XP
  ld bc,#0C00
  add hl,bc
  jp UpdateObjects_XS
UpdateObjects_XP:	; new X is positive number
; check for upper bound, wrap on $0C00 = 3072
  ld a,h
  cp $0C		; check hi byte
  jp c,UpdateObjects_XS	; less than $0C00, no need to wrap => skip
; wrap by X
  sub $0C		; subtract hi
  ld h,a
UpdateObjects_XS:	; save new X
  ex de,hl		; now DE = new X position, HL = object address + 2, at X lo
  ld (hl),e		; save X lo
  inc hl		; now HL = object address + 3, at X hi
  ld (hl),d		; save X hi
  pop hl		; restore HL = object address + 6
UpdateObjects_skipX:
; update Y
  inc hl		; now HL = object address + 7, at Y speed
  ld a,(hl)		; get Y speed
  or a
  jp z,UpdateObjects_skipY
  ld b,0		; B will be hi byte for speed - sign extension
  jp p,UpdateObjects_Y1	; skip if positive
  ld b,$FF		; sign extension
UpdateObjects_Y1:
  ld c,a		; now BC = SpeedY
  dec hl
  dec hl		; now HL = object address + 5, at Y hi
  ld d,(hl)
  dec hl		; now HL = object address + 4, at Y lo
  ld e,(hl)		; now DE = Y position
  ex de,hl		; now HL = Y position, DE = object address + 4
  add hl,bc		; Y = Y + SpeedY
; check for upper bound, wrap
  ld a,h
  and $07		; max Y is $07FF = 2047
  ld h,a
UpdateObjects_YS:	; save new Y
  ex de,hl		; now DE = new Y position, HL = object address + 4, at Y lo
  ld (hl),e		; save Y lo
  inc hl		; now HL = object address + 5, at Y hi
  ld (hl),d		; save Y hi
; finishing the iteration
UpdateObjects_skipY:
  pop hl		; restore object address
  pop bc
UpdateObjects_next:
  dec b
  ret z
  ld de,ObjectSize	; object record size
  add hl,de		; next object record
  jp UpdateObjects_1	; continue the loop

; Saucer Reset
SaucerReset:
  ld a,(ScrTmrReload)
  ld (ScrTimer),a	; Reset saucer timer
  xor a
  ld (ScrStatus),a	; Clear other saucer variables
  ld (SaucerXSpeed),a
  ld (SaucerYSpeed),a
  ret

; Initialize Asteroids for the new wave
InitWaveVars:
  ld a,(WaveNumber)
  or a			; wave 0 = demo
  jp nz,InitWaveVars_0
  ld a,DemoModeRocks-1	; number of rocks on demo minus 1
InitWaveVars_0:
; Calculate number of rocks: L1 = 2, L2 = 3, L3 = 4 etc.
  inc a
  ld b,a		; number of rocks to create
  ld de,AstObjects
InitWaveVars_1:
  push bc
  ld hl,CurAsteroids
  inc (hl)		; adding one more now
  ld a,1		; 1 = active
  ld (de),a		; set asteroid state to Active
  inc de		; now DE = object record + 1
; set type
  call Random16		; get HL = random number
  ex de,hl		; now HL = object record + 1, DE = random number
  ld a,d
  and $C0		; bits 6-7 for random rock subtype
  or 4			; type 4 - L-size rock
  ld (hl),a		; set asteroid type
  inc hl		; now HL = object record + 2, at X lo
; set X position
  ld a,d
  or a
  jp m,InitWaveVars_2	; < 0 => jump
; DE >= 0, X = (random and $03FF) => X = 0..1023
  or $03
  ld d,a
  jp InitWaveVars_3
InitWaveVars_2:		; DE < 0
; DE < 0, X = $0AAA + (random or $FC00) => X = 2730..1707
  or $FC
  ld d,a
  push hl
  ld hl,$0AAA
  add hl,de
  ex de,hl
  pop hl
InitWaveVars_3:
  ld (hl),e		; set asteroid X lo
  inc hl
  ld (hl),d		; set asteroid X hi
  inc hl
  ex de,hl		; now DE = object record + 4
; set Y position
  call Random16		; get HL = random number
  ex de,hl		; now HL = object record + 4, DE = random number
  ld (hl),e		; set asteroid Y lo
  inc hl
  ld a,d
  and 7			; $0000..$07FF
  ld (hl),a		; set asteroid Y hi
  inc hl		; now HL = object record + 6, at X speed
; set X,Y velocity
  call SetRandomSpeed
  inc hl
  xor A
  ld (HL),A		; zero rendered screen address low
  inc hl
  ld (HL),A		; zero rendered screen address high
  inc hl
  inc hl
  ex de,hl
; continue the loop
  pop bc
  dec b
  jp nz,InitWaveVars_1
  ret

; Center Ship on the screen
CenterShip:
  ld hl,CenterX
  ld (ShipXPos),hl
  ld hl,CenterY
  ld (ShipYPos),hl
  xor a
  ld hl,ShipXAccel
  ld (hl),a
  inc hl
  ld (hl),a
  ret

; Split the asteroid, only for M/L-sized rocks
;   HL = asteroid object record
;WARN! The procedure should NOT change HL and BC
BreakAsteroid:
  push bc
  push hl
; Get the rock type
  inc hl		; now HL = object record + 1, at Type
  ld a,(hl)		; get object type
  and 7			; 0..7
; Check for small rock
  cp 2			; small rock?
  jp z,BreakAsteroid_Sm	; yes => jump
;TODO: random-generate the rock sub-type
  ld a,(hl)		; get object type with sub-type
  dec a			; change the rock type: L -> M -> S
  ld (hl),a		; set the reduced Type
; Change the rock direction
  push hl		; save HL = object record + 1, at Type
; Create the second rock
  call GetFreeAstSlot
  pop de		; restore DE = object record + 1, at Type
  jp nz,BreakAsteroid_NS ; no slots available
  ld (hl),1		; set Status to activate the new object
  inc hl
; Copy over to the new rock - the Type, and X, Y position
  ld a,(de)		; get Type
  ld (hl),a		; set Type
  inc de
  inc hl
  ld a,(de)		; get X lo
  ld (hl),a		; set X lo
  inc de
  inc hl
  ld a,(de)		; get X hi
  ld (hl),a		; set X hi
  inc de
  inc hl
  ld a,(de)		; get Y lo
  ld (hl),a		; set Y lo
  inc de
  inc hl
  ld a,(de)		; get Y hi
  ld (hl),a		; set Y hi
  inc de		; now DE = object record + 6, at X speed
  inc hl		; now HL = object record + 6, at X speed
; Set new directions for the two rocks
  call SetRandomSpeed
  ex de,hl		; now HL = new rock + 6, DE = old rock + 7, at Y speed
  call SetRandomSpeed
; Update number of asteroids
  ld hl,CurAsteroids
  inc (hl)		; one added
  jp BreakAsteroid_fin
BreakAsteroid_NS:	; no slot for second asteroid
  ex de,hl		; now HL = object record + 1
  inc hl
  inc hl
  inc hl
  inc hl
  inc hl		; now HL = object record + 6, at X speed
  call SetRandomSpeed
  jp BreakAsteroid_fin
; For a small rock, convert to shrapnel, set timer in Status
BreakAsteroid_Sm:
  ld a,6		; type = shrapnel
  ld (hl),a		; set Type
  dec hl		; now HL = object record + 0, at Status
  ld a,8		; timer value
  ld (hl),a		; set Status as a timer
  ld hl,CurAsteroids
  dec (hl)		; one less
BreakAsteroid_fin:
  pop hl
  pop bc
  ret

; Set X,Y velocity to random values
;   HL = object record + 6, at X speed
SetRandomSpeed:
  push de
  ex de,hl		; now DE = object record + 6
  call Random16		; get HL = random number
  ex de,hl		; now HL = object record + 6, DE = random number
  ld a,e
  and $8F		; keep the sign bit and lower nibble
  jp p,SetRandomSpeed_1	; jump if positive
  or $F0		; extend the sign for negative number
  sub 2			; -2..-17
  jp SetRandomSpeed_2
SetRandomSpeed_1:
  add a,2		; 2..17
SetRandomSpeed_2:
  ld (hl),a		; set X velocity
  inc hl
  ld a,d
  and $8F		; keep the sign bit and lower nibble
  jp p,SetRandomSpeed_3	; jump if positive
  or $F0		; extend the sign for negative number
  sub 2			; -2..-17
  jp SetRandomSpeed_4
SetRandomSpeed_3:
  add a,2		; 2..17
SetRandomSpeed_4:
  ld (hl),a		; set Y velocity
  pop de
  ret

; Find a free asteroid slot
; Returns: Z=1 - slot found, HL = object record address;
;          Z=0 - no empty slots
GetFreeAstSlot:
  ld hl,AstObjects	; address to start from
  ld de,ObjectSize	; object record size
  ld b,MaxAsteroids	; number of asteroid object slots
GetFreeAstSlot_1:
  ld a,(hl)
  or a
  ret z			; found the empty slot; Z=1
  add hl,de		; next object record
  dec b
  jp nz,GetFreeAstSlot_1
  or a			; set Z=0
  ret


;----------------------------------------------------------------------------

INPUTB:	DEFB $00	; Input bits: 0000TRLF
; Game controls
;   7   6   5   4   3   2   1   0
;                   Th  Lt  Rt  Fr
; Read Input, store to INPUTB and return in A
ReadKeyboard:
	ld  a, $91	; Программируем ППИ КР580ВВ55А
	ld  ($ff03),a	; Порты A и C - на ввод, порт B - на вывод
;
	ld  a,$fb
	ld  ($ff01),a	; Отправляем 0 в строку матрицы с нужными клавишами
	ld  a,($ff02)	; Встречаем 0 слева: R/L Home Up Dn
	cpl
	and $01		; Up
	rla
	rla		; bit 3 = Up
	ld  b,a
	ld  a,($ff00)	; Встречаем 0 в справа: Tab AR2 Sp Lt ПВ Rt ПС ВК
	cpl
	ld  c,a
	rra
	rra		; A = Tab AR2 Sp Lt ПВ Rt
	and $04		; Left
	or B
	ld b,a
	ld a,c
	rra		; A = Tab AR2 Sp Lt ПВ Rt ПС
	and $02		; Right
	or B
	ld b,a
	ld a,c
	and $A1		; check Tab / Sp / VK
	jp z,.aaa
	ld A,$01	; Fire
.aaa:	or B
	LD (INPUTB),A	; store input bits
	RET

; In: A = INPUTB
; masks: 8 = THRUST, 4 = RIGHT, 2 = LEFT, 1 = FIRE
ProcessKeyboard:
  ld c,a
  and 1			; bit 0 - if Fire pressed
  ld (FireSw),a		; save the fire key status
  ld a,c
  rra
  rra			; bit 1 - if Left pressed
  jp nc,ProcessKeyboard_1
  ld c,a
  ld a,(ShipDir)
  dec a			; rotate left
  and $1F
  ld (ShipDir),a
  ld a,c
ProcessKeyboard_1:
  rra			; bit 2 - if Right pressed
  jp nc,ProcessKeyboard_2
  ld c,a
  ld a,(ShipDir)
  inc a			; rotate right
  and $1F
  ld (ShipDir),a
  ld a,c
ProcessKeyboard_2:
  ld c,a
  and 1			; bit 3 - if Thrust pressed
  ld (ThrustSw),a
;  ld a,c
;  and 2			; bit 4 - if Hyper pressed
;  ld (HyprSpcSw),a
;  ld a,c
;  and 4			; bit 5 - if Enter/Esc pressed
;;TODO
  ret

;----------------------------------------------------------------------------

TextAddr:  DW  SCREEN  ; Address on the screen to draw next char

; Draw string prefixed with address on the screen
;   HL = string addr, prefixed with screen addr
DrawAString:
  ld e,(hl)		; get addr lo
  inc hl
  ld d,(hl)		; get addr hi
  inc hl
  ex de,hl
  ld (TextAddr),hl	; set the screen addr
  ex de,hl
; Draw string on screen using Font
;   HL = string addr
DrawString:
  ld a,(hl)
  inc hl
  or a
  ret z
  push hl
  call DrawChar
  pop hl
  jp DrawString

; Draw character on the screen using Font
;   A = character to show
DrawChar:
  push hl
  push bc
;NOTE: Drawing a space char as a regular char to erase the place
; Calculate the symbol address
  cp $41
  jp c,DrawChar_2
  sub 7		; so 'A' comes right after '9'
DrawChar_2:
  sub $20       ; font starts from ' '
  ld e,a        ; calculating the symbol address
  ld l,a        ;
  ld h,$00      ;
  ld d,h        ;
  add hl,hl     ; now hl = a * 2
  add hl,hl     ; now hl = a * 4
  add hl,de     ; now hl = a * 5
  add hl,hl     ; now hl = a * 10
  ld de,Font
  add hl,de     ; now hl = addr of the symbol
  ex de,hl      ; now de=symbol addr
DrawChar_3:
  ld hl,(TextAddr)
  REPT 9
    ld a,(de)	; 0
    inc de
    ld (hl),a     ; put on the screen
    inc l		; one line lower
  ENDR
    ld a,(de)	; 9
    ld (hl),a     ; put on the screen
DrawChar_next:
  ld hl,TextAddr+1   ; address of upper byte
  inc (hl)     ; increase column value
  pop bc
  pop hl
  ret

; Clear the whole screen
ClearScreen:
	ld hl,$9000
	ld bc,$3000
	xor a
.l10:	ld (hl),a
	inc hl
	dec c
	jp nz,.l10
	dec b
	jp nz,.l10
	ret

;Inputs:
;   (seed1) contains a 16-bit seed value
;   (seed2) contains a NON-ZERO 16-bit seed value
;Outputs:
;   HL is the result
;   BC is the result of the LCG, so not that great of quality
;   DE is preserved
;Destroys:
;   AF
;cycle: 4,294,901,760 (almost 4.3 billion)
; https://wikiti.brandonw.net/index.php?title=Z80_Routines:Math:Random#Combined_LFSR.2FLCG.2C_16-bit_seeds
Random16:
    ld hl,(Random16_seed1)
    ld b,h
    ld c,l
    add hl,hl
    add hl,hl
    inc l
    add hl,bc
    ld (Random16_seed1),hl
    ld hl,(Random16_seed2)
    add hl,hl
    sbc a,a
    and %00101101
    xor l
    ld l,a
    ld (Random16_seed2),hl
    add hl,bc
    ret
Random16_seed1: dw 12345
Random16_seed2: dw 54321

; Get random number in A
GetRandNum:
  push bc
  call Random16
  pop bc
  ld a,h
  xor l
  ret

; Draw sprite 16x8 by XOR - small rocks, ship debris
;   HL = address on the screen
;   DE = sprite address
DrawSprite16x8:
  ld c,2		; 2 columns
DrawSprite16x8_1:
  REPT 8
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc de
    dec l
  ENDR
  dec c
  ret z			; was last column => return
; back to the top row
  ld a,l
  add a,8
  ld l,a		; restore row L
; next column
  call NextColumn
; continue the loop by columns
  jp DrawSprite16x8_1

; Draw sprite 24x16 by XOR, only even rows, so the stored sprite is 24x8
;   HL = address on the screen
;   DE = sprite address
DrawSprite24x16EvenRows:
  ld c,3		; 3 columns
DrawSprite24x16EvenRows_1:
  REPT 8
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc de
    dec l
    dec l
  ENDR
  dec c
  ret z			; was last column => return
; back to the top row
  ld a,l
  add a,16
  ld l,a		; restore row L
; next column
  call NextColumn
  jp DrawSprite24x16EvenRows_1

; Draw sprite 24x16 by XOR
;   HL = address on the screen
;   DE = sprite address
DrawSprite24x16:
  ld c,3		; 3 columns
DrawSprite24x16_1:
  REPT 16
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc de
    inc l	; line down
  ENDR
  dec c
  ret z			; was last column => return
; back to the top row
  ld a,l
  sub 16
  ld l,a		; restore row L
; next column
  call NextColumn
  jp DrawSprite24x16_1

; Draw ship sprite 24x16 by XOR reflected vertically
;   HL = address on the screen
;   DE = sprite address
DrawSprite24x16R:
  ld a,l
  add a,15		; 15 lines lower
  ld l,a
  ld c,3		; 3 columns
DrawSprite24x16R_1:
  REPT 16
    ld a,(de)
    xor (hl)
    ld (hl),a
    inc de
    dec l	; line up
  ENDR
  dec c
  ret z			; was last column => return
; back to the bottom row
  ld a,l
  add a,16
  ld l,a		; restore row L
; next column
  call NextColumn
; continue the loop by columns
  jp DrawSprite24x16R_1

; Go to the next screen column, to draw next column of the sprite
;   HL = address on the screen
NextColumn:
  ld a,h
  inc a
  cp $C0
  jp nc,.nc
  ld h,a
  ret
.nc:
  ld h,$90
  ret

;----------------------------------------------------------------------------

	.INCLUDE "astrofont.asm"

AstroSpriteBeg:
	.INCLUDE "astrosprs.asm"
ShotSprite:	db	$80,$40,$20,$10,$08,$04,$02,$01
AstroSpriteMid:
	.INCLUDE "astrosprt.asm"
AstroSpriteEnd:

;----------------------------------------------------------------------------
Aster1End:
	DISPLAY "Top address: ", /A, Aster1End
	OUTEND
	END