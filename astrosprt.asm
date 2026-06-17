DrawRockL0S0:
  ld bc,$0906
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $06
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $09
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 3 = $20
  inc l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 11 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 12 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 15 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $40
  inc l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 21 = $10
  inc l
  ld de,$0708
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 22 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 23 = $07
  call NextColumn	; col 1
  ld de,$18FF
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $FF
  ld a,l
  sub $12		; skip 18 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $18
  dec l
  ld de,$4224
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 4 = $24
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $42
  dec l
  ld de,$6081
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $81
  dec l
  dec l
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $60
  inc l
  ld de,$0890
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $90
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $02
  inc l
  ld bc,$0401
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 5 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 6 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 7 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 8 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 9 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 10 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 11 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 12 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 13 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 15 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 16 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 17 = $01
  inc l
  ld bc,$1803
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 18 = $03
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 19 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 20 = $18
  inc l
  ld de,$C020
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $C0
  ret
DrawRockL0S1:
  ld bc,$0403
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $04
  inc l
  ld de,$1008
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 3 = $10
  inc l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 11 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 12 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 15 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $20
  inc l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 21 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 22 = $04
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 23 = $03
  call NextColumn	; col 1
  ld de,$0CFF
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $FF
  ld a,l
  sub $12		; skip 18 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $0C
  dec l
  ld de,$2112
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 4 = $12
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $21
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $80
  dec l
  call NextColumn	; col 2
  ld de,$4830
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $30
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $48
  inc l
  ld de,$0284
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $84
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $02
  inc l
  ld bc,$0C01
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 4 = $01
  inc l
  inc l
  inc l
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 8 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 9 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 11 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 13 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 14 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 15 = $01
  inc l
  inc l
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 18 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 19 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 20 = $0C
  inc l
  ld de,$6010
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $60
  inc l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $80
  call NextColumn	; col 3
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $80
  ld a,l
  sub $09		; skip 9 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $80
  ret
DrawRockL0S2:
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 3 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 11 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 12 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 15 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 21 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 22 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 23 = $01
  call NextColumn	; col 1
  ld de,$06FF
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $FF
  ld a,l
  sub $12		; skip 18 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $06
  dec l
  ld de,$1009
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 4 = $09
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $40
  dec l
  ld de,$1880
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $80
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $18
  inc l
  ld de,$4224
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $24
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $42
  inc l
  ld de,$0681
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $81
  ld a,l
  add a,$07		; skip 7 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 10 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 11 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 12 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 13 = $01
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 19 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $06
  inc l
  ld de,$3008
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $30
  inc l
  ld de,$40C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $C0
  call NextColumn	; col 3
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $40
  dec l
  ld bc,$0080
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $80
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $80
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 9 = $80
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 8 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 5 = $40
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 4 = $80
  ret
DrawRockL0S3:
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 1 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 2 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 3 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 4 = $08
  inc l
  ld bc,$0410
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 5 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 7 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 8 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 9 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 14 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 15 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 16 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 17 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 18 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 19 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 20 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $01
  inc l
  call NextColumn	; col 1
  ld de,$03FF
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $FF
  ld a,l
  sub $12		; skip 18 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $03
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $04
  dec l
  ld de,$2008
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 2 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $20
  dec l
  ld de,$0CC0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $C0
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $0C
  inc l
  ld de,$2112
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $12
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $21
  inc l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $80
  ld a,l
  add a,$10		; skip 16 rows
  ld l,a
  ld de,$1803
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 20 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 21 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $18
  inc l
  ld de,$80E0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $E0
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $80
  dec l
  ld de,$2060
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $60
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 14 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 12 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 11 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $40
  dec l
  ld bc,$8020
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 7 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 6 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $40
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $80
  ret
DrawRockL0S4:
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 2 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 3 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 11 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 12 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 15 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 20 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 21 = $01
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$807F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $7F
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $80
  ld a,l
  sub $11		; skip 17 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 5 = $01
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $02
  dec l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $08
  dec l
  ld de,$6090
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $90
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $60
  call NextColumn	; col 2
  ld de,$0906
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $06
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $09
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $20
  inc l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 5 = $80
  ld a,l
  add a,$0F		; skip 15 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 20 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 21 = $02
  inc l
  ld de,$F00C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $0C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $F0
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $40
  dec l
  ld de,$1030
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 14 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 12 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 11 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $20
  dec l
  ld bc,$4010
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 7 = $10
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 6 = $10
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $10
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $20
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 2 = $80
  ret
DrawRockL0S5:
  inc l
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 3 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 4 = $02
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 5 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 6 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 10 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 11 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 12 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 13 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 19 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 20 = $01
  inc l
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$403F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $3F
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $40
  dec l
  ld de,$0280
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $80
  ld a,l
  sub $11		; skip 17 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 4 = $01
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 3 = $02
  dec l
  ld de,$4884
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $84
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $48
  dec l
  ld de,$0330
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $30
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $03
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $20
  inc l
  ld de,$06C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 5 = $C0
  ld a,l
  add a,$10		; skip 16 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 21 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $06
  inc l
  ld bc,$20F8
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 23 = $F8
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $C0
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 19 = $20
  dec l
  ld de,$0818
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $08
  dec l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $10
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 14 = $10
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 13 = $20
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 12 = $20
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 11 = $20
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 10 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $10
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 5 = $08
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $10
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 2 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 1 = $80
  ret
DrawRockL0S6:
  inc l
  inc l
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 4 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 5 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 6 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 16 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 17 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 18 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 19 = $01
  inc l
  inc l
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$201F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $1F
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 20 = $80
  ld a,l
  sub $11		; skip 17 rows
  ld l,a
  ld de,$4281
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $81
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $42
  dec l
  ld de,$1824
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $24
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $18
  call NextColumn	; col 2
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 0 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 1 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $08
  inc l
  ld de,$6090
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $90
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 5 = $60
  ld a,l
  add a,$11		; skip 17 rows
  ld l,a
  ld de,$FC03
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $03
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $FC
  call NextColumn	; col 3
  dec l
  dec l
  ld de,$6080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $60
  dec l
  ld de,$0C10
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 19 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 18 = $0C
  dec l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $04
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $08
  dec l
  ld bc,$0410
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 13 = $10
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 12 = $10
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 11 = $10
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 10 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 9 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $08
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 7 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 6 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 5 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 3 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 2 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 1 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 0 = $80
  ret
DrawRockL0S7:
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld bc,$0F01
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 5 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 7 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 8 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 9 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 14 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 15 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 16 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 17 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 18 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  call NextColumn	; col 1
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 23 = $0F
  dec l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 19 = $80
  ld a,l
  sub $0F		; skip 15 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 4 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $40
  dec l
  ld de,$1221
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $21
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $12
  dec l
  ld de,$020C
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $0C
  call NextColumn	; col 2
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 1 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $02
  inc l
  ld de,$4884
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $84
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $48
  inc l
  ld de,$FE30
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 5 = $30
  ld a,l
  add a,$11		; skip 17 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 22 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $FE
  call NextColumn	; col 3
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 22 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 21 = $40
  dec l
  ld de,$0830
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $08
  dec l
  ld de,$0206
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $06
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $02
  dec l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $04
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 14 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 12 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 11 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $08
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $04
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $04
  dec l
  ld bc,$0802
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 7 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 6 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $02
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $08
  dec l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 2 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 1 = $20
  dec l
  ld de,$00C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 0 = $C0
  ret
DrawRockL1S0:
  ld bc,$0807
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $07
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 3 = $20
  inc l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $40
  inc l
  ld bc,$8020
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $20
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $20
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $20
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $40
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 16 = $80
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 17 = $80
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 18 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $40
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 20 = $20
  inc l
  ld de,$0910
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $09
  inc l
  ld de,$0106
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $06
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $01
  dec l
  ld de,$F00E
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $0E
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $F0
  ld a,l
  sub $13		; skip 19 rows
  ld l,a
  ld de,$C33C
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $3C
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $C3
  dec l
  call NextColumn	; col 2
  ld de,$10E0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $E0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 5 = $01
  inc l
  ld de,$0C03
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 6 = $03
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 7 = $0C
  inc l
  ld de,$1030
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 8 = $30
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 9 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 13 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 15 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 16 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 17 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 18 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 19 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $08
  inc l
  ld de,$E010
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 22 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $E0
  ret
DrawRockL1S1:
  ld bc,$0403
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $04
  inc l
  ld de,$1008
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 3 = $10
  inc l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $20
  inc l
  ld bc,$4010
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $10
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 16 = $40
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 17 = $40
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 18 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $20
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 20 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $04
  inc l
  ld de,$8703
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $03
  call NextColumn	; col 1
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $87
  dec l
  ld de,$1E78
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $78
  ld a,l
  sub $13		; skip 19 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $1E
  dec l
  ld de,$8061
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $61
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $80
  call NextColumn	; col 2
  ld de,$8870
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $70
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $88
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $02
  inc l
  ld de,$0601
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $01
  inc l
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 6 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 7 = $06
  inc l
  ld de,$0818
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 8 = $18
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 9 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $02
  inc l
  ld bc,$0401
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 13 = $01
  inc l
  inc l
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 16 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 17 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 18 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 19 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 20 = $04
  inc l
  ld de,$1008
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $10
  inc l
  ld de,$80F0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $F0
  call NextColumn	; col 3
  ld a,l
  sub $08		; skip 8 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $80
  ld a,l
  sub $08		; skip 8 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 5 = $80
  ret
DrawRockL1S2:
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 3 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $10
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $10
  inc l
  ld bc,$2008
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $08
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $08
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $08
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $10
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 16 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 17 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 18 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 20 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $02
  inc l
  ld de,$8001
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $01
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $80
  dec l
  ld de,$3C43
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $43
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $3C
  ld a,l
  sub $13		; skip 19 rows
  ld l,a
  ld de,$300F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $0F
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $30
  dec l
  ld de,$38C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $C0
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $38
  inc l
  ld de,$02C4
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $C4
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $02
  inc l
  ld de,$0301
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $01
  inc l
  inc l
  inc l
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 7 = $03
  inc l
  ld de,$040C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 8 = $0C
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 9 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $01
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 18 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 19 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 20 = $02
  inc l
  ld de,$8804
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $88
  inc l
  ld de,$8078
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $78
  call NextColumn	; col 3
  ld a,l
  sub $06		; skip 6 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $80
  dec l
  ld bc,$C040
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $40
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $80
  ld a,l
  sub $07		; skip 7 rows
  ld l,a
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 6 = $C0
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $80
  ret
DrawRockL1S3:
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 1 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 2 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 3 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 4 = $08
  inc l
  ld bc,$0410
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 5 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 7 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 15 = $08
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 16 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 17 = $10
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 18 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 19 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 20 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $01
  inc l
  call NextColumn	; col 1
  ld de,$21C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $21
  dec l
  ld de,$071E
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $1E
  ld a,l
  sub $13		; skip 19 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $07
  dec l
  ld de,$E018
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $E0
  call NextColumn	; col 2
  ld de,$621C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $1C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $62
  inc l
  ld de,$0181
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $81
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 7 = $01
  inc l
  ld de,$0206
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 8 = $06
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 9 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $02
  inc l
  ld bc,$C401
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 11 = $01
  ld a,l
  add a,$08		; skip 8 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 19 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 20 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 22 = $C4
  inc l
  ld de,$803C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $3C
  call NextColumn	; col 3
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 18 = $80
  dec l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 13 = $40
  dec l
  ld de,$6080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 12 = $80
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $60
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $80
  ret
DrawRockL1S4:
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 2 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 3 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 20 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 21 = $01
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$9060
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $60
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $90
  dec l
  ld de,$030F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $0F
  ld a,l
  sub $13		; skip 19 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $03
  dec l
  ld de,$708C
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $8C
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $70
  call NextColumn	; col 2
  ld de,$310E
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $0E
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $31
  inc l
  ld de,$03C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $C0
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 8 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 9 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 10 = $01
  ld a,l
  add a,$0B		; skip 11 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 21 = $01
  inc l
  ld de,$1EE2
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $E2
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $1E
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 19 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 18 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $10
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 13 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 12 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 11 = $80
  dec l
  dec l
  dec l
  dec l
  ld de,$30C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $30
  dec l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $80
  ret
DrawRockL1S5:
  inc l
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 3 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 4 = $02
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 5 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 6 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 19 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 20 = $01
  inc l
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$4830
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $48
  dec l
  ld de,$8187
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $87
  ld a,l
  sub $13		; skip 19 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $81
  dec l
  ld de,$3846
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $46
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $38
  call NextColumn	; col 2
  ld de,$1807
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $07
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $18
  inc l
  ld de,$80E0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $E0
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 8 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 9 = $01
  ld a,l
  add a,$0C		; skip 12 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $80
  inc l
  ld de,$0F71
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $71
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $0F
  call NextColumn	; col 3
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $10
  dec l
  ld bc,$2008
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $10
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 12 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 11 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $80
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $80
  dec l
  ld de,$1860
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $60
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $18
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $08
  dec l
  ld de,$4010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $10
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 1 = $80
  ret
DrawRockL1S6:
  inc l
  inc l
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 4 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 5 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 6 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 8 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 9 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 14 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 15 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 16 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 17 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 18 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 19 = $01
  inc l
  inc l
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$2418
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $24
  dec l
  ld de,$8043
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $43
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 20 = $80
  ld a,l
  sub $07		; skip 7 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 13 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 12 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 11 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 10 = $80
  ld a,l
  sub $07		; skip 7 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $80
  dec l
  ld de,$2340
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $23
  dec l
  ld de,$031C
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $1C
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $03
  inc l
  ld de,$F00C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $0C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $F0
  ld a,l
  add a,$13		; skip 19 rows
  ld l,a
  ld de,$38C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $C0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $38
  inc l
  ld de,$8007
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $07
  call NextColumn	; col 3
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 23 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 22 = $80
  dec l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $20
  dec l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $08
  dec l
  ld bc,$1004
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $08
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 12 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 11 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $40
  dec l
  ld de,$C080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $C0
  dec l
  ld de,$0C30
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $0C
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $04
  dec l
  ld de,$2008
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $08
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 1 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 0 = $80
  ret
DrawRockL1S7:
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld bc,$0C01
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 5 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 7 = $01
  ld a,l
  add a,$09		; skip 9 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 16 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 17 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 18 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  call NextColumn	; col 1
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 23 = $0C
  dec l
  ld de,$2112
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $12
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $21
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 19 = $80
  dec l
  dec l
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 15 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 14 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 13 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 12 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 11 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 10 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 9 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 8 = $80
  dec l
  dec l
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 4 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $40
  dec l
  ld de,$1120
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $11
  dec l
  ld de,$860E
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $0E
  call NextColumn	; col 2
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 0 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $86
  inc l
  ld de,$E078
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $78
  ld a,l
  add a,$13		; skip 19 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $E0
  inc l
  ld de,$031C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $1C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $03
  call NextColumn	; col 3
  ld de,$40C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 23 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 22 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $10
  dec l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $04
  dec l
  ld bc,$0802
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 12 = $08
  dec l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 11 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $20
  dec l
  ld de,$6040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $60
  dec l
  ld de,$0618
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $06
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 5 = $02
  dec l
  ld de,$1004
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 3 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $10
  dec l
  ld de,$C020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 1 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 0 = $C0
  ret
DrawRockL2S0:
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 1 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 2 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 3 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 4 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 5 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $20
  inc l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $80
  inc l
  ld de,$30C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $C0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $30
  inc l
  ld bc,$C00C
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $0C
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $0C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $30
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $C0
  inc l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $40
  inc l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 19 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 20 = $10
  inc l
  ld de,$0609
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $09
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $06
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 23 = $06
  call NextColumn	; col 1
  ld de,$101F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $1F
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $10
  dec l
  ld de,$5090
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $90
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $90
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 18 = $50
  dec l
  ld de,$1030
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 17 = $30
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 16 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 15 = $10
  ld a,l
  sub $0F		; skip 15 rows
  ld l,a
  ld de,$E0FF
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $FF
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $E0
  inc l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 5 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 6 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 7 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 8 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 9 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 11 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 13 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 15 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 16 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 17 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 18 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 19 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $20
  inc l
  ld de,$00E0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $E0
  ret
DrawRockL2S1:
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 2 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 3 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 4 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 5 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 6 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $20
  inc l
  ld de,$6040
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $60
  inc l
  ld de,$0618
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 10 = $18
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 11 = $06
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 12 = $06
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 13 = $18
  inc l
  ld de,$4060
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $60
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 15 = $40
  inc l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 21 = $04
  inc l
  ld de,$0F03
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 22 = $03
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $03
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $0F
  dec l
  ld de,$8808
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $88
  dec l
  ld de,$2848
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $48
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $48
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 18 = $28
  dec l
  ld de,$0818
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 17 = $18
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 16 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 15 = $08
  ld a,l
  sub $0E		; skip 14 rows
  ld l,a
  ld de,$7F80
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $7F
  call NextColumn	; col 2
  ld de,$10F0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $F0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 5 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 6 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 7 = $01
  ld a,l
  add a,$09		; skip 9 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 16 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 17 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 18 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 19 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $08
  inc l
  ld de,$F010
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $F0
  call NextColumn	; col 3
  ld a,l
  sub $08		; skip 8 rows
  ld l,a
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 14 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 13 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 12 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 11 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 10 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $80
  ret
DrawRockL2S2:
  inc l
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 3 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 4 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 5 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $08
  inc l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $20
  inc l
  ld de,$0C30
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $30
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $0C
  inc l
  ld bc,$3003
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $03
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $03
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $0C
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $30
  inc l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 19 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 20 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 23 = $01
  call NextColumn	; col 1
  ld de,$8487
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $87
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $84
  dec l
  ld de,$2444
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $44
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 20 = $24
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 19 = $24
  dec l
  ld de,$0C14
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 18 = $14
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 17 = $0C
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 16 = $0C
  dec l
  ld de,$8004
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 15 = $04
  ld a,l
  sub $0D		; skip 13 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $80
  dec l
  ld de,$3F40
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $3F
  call NextColumn	; col 2
  ld de,$08F8
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $F8
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $02
  inc l
  ld bc,$0401
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 5 = $01
  ld a,l
  add a,$0D		; skip 13 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 18 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 19 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 21 = $04
  inc l
  ld de,$F808
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $F8
  call NextColumn	; col 3
  ld a,l
  sub $06		; skip 6 rows
  ld l,a
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 12 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 11 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 9 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $80
  ret
DrawRockL2S3:
  inc l
  inc l
  inc l
  inc l
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 4 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 5 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 6 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 7 = $08
  inc l
  ld de,$1810
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $18
  inc l
  ld de,$1806
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 10 = $06
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 13 = $06
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $18
  inc l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $08
  inc l
  ld de,$0104
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 19 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 20 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 21 = $01
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$C2C3
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $C3
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $C2
  dec l
  ld de,$1222
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $22
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 20 = $12
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 19 = $12
  dec l
  ld de,$060A
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 18 = $0A
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 17 = $06
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 16 = $06
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 15 = $02
  dec l
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 12 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 11 = $80
  ld a,l
  sub $08		; skip 8 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $40
  dec l
  ld de,$1F20
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $1F
  call NextColumn	; col 2
  ld de,$04FC
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FC
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 2 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 3 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 4 = $01
  ld a,l
  add a,$0F		; skip 15 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 19 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 20 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 21 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $FC
  call NextColumn	; col 3
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $40
  dec l
  ld bc,$8020
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 13 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 12 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 11 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 10 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 9 = $20
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 8 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $40
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 5 = $80
  ret
DrawRockL2S4:
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 5 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 6 = $02
  inc l
  ld de,$0804
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 8 = $08
  inc l
  ld de,$030C
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $0C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 10 = $03
  inc l
  inc l
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 13 = $03
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $0C
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 18 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 19 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 20 = $01
  inc l
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$9161
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $61
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $61
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $91
  dec l
  ld de,$0509
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $09
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $09
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 18 = $05
  dec l
  ld de,$C003
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 17 = $03
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 16 = $03
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 15 = $01
  dec l
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 12 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 11 = $C0
  ld a,l
  sub $07		; skip 7 rows
  ld l,a
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 4 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $10
  dec l
  ld de,$FE0F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $0F
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FE
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 1 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 2 = $01
  ld a,l
  add a,$13		; skip 19 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 21 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 22 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $FE
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 19 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 18 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 13 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 12 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 11 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 9 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $10
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 3 = $80
  ret
DrawRockL2S5:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $02
  inc l
  ld de,$0604
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 9 = $06
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $01
  inc l
  inc l
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 14 = $06
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 16 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 17 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 18 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  call NextColumn	; col 1
  ld de,$4830
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $30
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $48
  dec l
  ld de,$0184
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $84
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $84
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 18 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 17 = $01
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 16 = $01
  dec l
  dec l
  dec l
  ld de,$6080
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 13 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 12 = $60
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 11 = $60
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 10 = $80
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 5 = $80
  dec l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 4 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $20
  dec l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $08
  dec l
  ld de,$FF07
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $07
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FF
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 1 = $01
  ld a,l
  add a,$0E		; skip 14 rows
  ld l,a
  ld de,$8180
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 15 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 16 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 17 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 18 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 19 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 20 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $81
  inc l
  ld bc,$40FF
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 23 = $FF
  call NextColumn	; col 3
  dec l
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $80
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 20 = $40
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 19 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $10
  dec l
  ld bc,$2008
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 13 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 12 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 11 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 10 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 9 = $08
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 8 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $10
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 5 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $80
  ret
DrawRockL2S6:
  ld a,l
  add a,$07		; skip 7 rows
  ld l,a
  ld bc,$0201
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 7 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $02
  inc l
  ld de,$0203
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $03
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 16 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 17 = $01
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  call NextColumn	; col 1
  ld de,$2418
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $18
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $24
  dec l
  ld de,$8142
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $42
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $42
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 18 = $81
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld de,$30C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 13 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 12 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 11 = $30
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 10 = $C0
  dec l
  dec l
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 4 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $10
  dec l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $04
  dec l
  ld de,$FF03
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $03
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FF
  ld a,l
  add a,$0F		; skip 15 rows
  ld l,a
  ld de,$C040
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 15 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 16 = $C0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 17 = $C0
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 18 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 19 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 20 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $40
  inc l
  ld de,$807F
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $7F
  call NextColumn	; col 3
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 23 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 22 = $80
  dec l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $20
  dec l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $08
  dec l
  ld bc,$1004
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 13 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 12 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 11 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 10 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 9 = $04
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 8 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $08
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 5 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 1 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 0 = $80
  ret
DrawRockL2S7:
  ld a,l
  add a,$08		; skip 8 rows
  ld l,a
  ld bc,$0C01
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 8 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 9 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 14 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 15 = $01
  ld a,l
  add a,$08		; skip 8 rows
  ld l,a
  call NextColumn	; col 1
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 23 = $0C
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 22 = $0C
  dec l
  ld de,$2112
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $12
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 20 = $21
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 19 = $21
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 18 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 17 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 16 = $80
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 14 = $80
  dec l
  ld de,$1860
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 13 = $60
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 12 = $18
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 11 = $18
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 10 = $60
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 9 = $80
  dec l
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 7 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 6 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 5 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 4 = $10
  dec l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $04
  dec l
  ld de,$FF02
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 0 = $01
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FF
  ld a,l
  add a,$0F		; skip 15 rows
  ld l,a
  ld de,$6020
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 15 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 16 = $60
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 17 = $60
  inc l
  ld bc,$3FA0
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 18 = $A0
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 19 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 20 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $20
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 23 = $3F
  call NextColumn	; col 3
  ld de,$40C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 23 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 22 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $10
  dec l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $04
  dec l
  ld bc,$0802
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 15 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 14 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 13 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 12 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 11 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 10 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 9 = $02
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 8 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 5 = $08
  dec l
  ld de,$2010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $10
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $20
  dec l
  ld de,$C040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 1 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 0 = $C0
  ret
DrawRockL3S0:
  ld bc,$0203
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 1 = $02
  inc l
  ld de,$FF01
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 2 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 3 = $01
  inc l
  inc l
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 6 = $FF
  inc l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 10 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 11 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 12 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 13 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $80
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $80
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $40
  inc l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 19 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 20 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $04
  inc l
  ld de,$8007
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $07
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $80
  dec l
  ld de,$0F70
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $70
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $0F
  ld a,l
  sub $09		; skip 9 rows
  ld l,a
  ld de,$8001
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 12 = $01
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 11 = $01
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 6 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 4 = $80
  dec l
  dec l
  dec l
  dec l
  ld de,$C0FF
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $FF
  call NextColumn	; col 2
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $C0
  inc l
  ld de,$1820
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $18
  inc l
  ld de,$0104
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $04
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 5 = $03
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 6 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 7 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 8 = $01
  inc l
  ld de,$3807
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 9 = $07
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $38
  inc l
  ld de,$80C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $C0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $80
  inc l
  ld de,$3040
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 13 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $30
  inc l
  ld de,$0608
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 15 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 16 = $06
  inc l
  ld de,$0401
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 17 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 18 = $01
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 2 row 19 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $04
  inc l
  ld de,$9008
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $90
  inc l
  ld de,$0060
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $60
  ret
DrawRockL3S1:
  ld bc,$7F01
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 0 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 1 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 6 = $7F
  inc l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 7 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 8 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 9 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 10 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 11 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 12 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 13 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 14 = $40
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 15 = $40
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 16 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 17 = $20
  inc l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 18 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 19 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 20 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 21 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 22 = $02
  inc l
  ld de,$C003
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $03
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $C0
  dec l
  ld de,$0738
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $38
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $07
  ld a,l
  sub $0F		; skip 15 rows
  ld l,a
  ld de,$40C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 5 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 4 = $40
  dec l
  ld de,$FF80
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $80
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $FF
  call NextColumn	; col 2
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $80
  inc l
  ld de,$1060
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $60
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $10
  inc l
  ld de,$020C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $0C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 4 = $02
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 5 = $01
  inc l
  inc l
  inc l
  inc l
  ld de,$1C03
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 9 = $03
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $1C
  inc l
  ld de,$C0E0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $E0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $C0
  inc l
  ld de,$1820
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 13 = $20
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $18
  inc l
  ld de,$0304
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 15 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 16 = $03
  inc l
  inc l
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 19 = $01
  inc l
  ld de,$8402
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 20 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $84
  inc l
  ld de,$3048
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $48
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $30
  call NextColumn	; col 3
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $80
  ld a,l
  sub $08		; skip 8 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $80
  ret
DrawRockL3S2:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$203F
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $3F
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $20
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $20
  inc l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $10
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 21 = $02
  inc l
  ld de,$E001
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 22 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 23 = $01
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $E0
  dec l
  ld de,$031C
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $1C
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $03
  ld a,l
  sub $0F		; skip 15 rows
  ld l,a
  ld de,$40E0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $E0
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 5 = $20
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $40
  dec l
  ld de,$FF80
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $FF
  call NextColumn	; col 2
  ld de,$30C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $C0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $30
  inc l
  ld de,$0608
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $06
  inc l
  ld de,$0E01
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 4 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 9 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $0E
  inc l
  ld de,$6070
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $70
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $60
  inc l
  ld de,$0C10
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 13 = $10
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $0C
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 15 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 16 = $01
  inc l
  inc l
  inc l
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 20 = $01
  inc l
  ld de,$24C2
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $C2
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $24
  inc l
  ld de,$8018
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $18
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $80
  dec l
  ld bc,$C040
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 18 = $40
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 17 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $80
  ld a,l
  sub $07		; skip 7 rows
  ld l,a
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 9 = $C0
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 8 = $40
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 7 = $40
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 3 row 6 = $40
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 3 row 5 = $C0
  ret
DrawRockL3S3:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$101F
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $1F
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $10
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $10
  inc l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $08
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 21 = $01
  inc l
  inc l
  call NextColumn	; col 1
  ld de,$8EF0
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $F0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $8E
  dec l
  ld bc,$1001
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 21 = $01
  ld a,l
  sub $0F		; skip 15 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $F0
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 5 = $10
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $40
  dec l
  ld de,$E07F
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $7F
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $E0
  inc l
  ld de,$0418
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 1 = $18
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 2 = $04
  inc l
  ld de,$0703
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 3 = $03
  ld a,l
  add a,$07		; skip 7 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 10 = $07
  inc l
  ld de,$3038
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $38
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 12 = $30
  inc l
  ld de,$0608
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 13 = $08
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 14 = $06
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 15 = $01
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld de,$12E1
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $E1
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $12
  inc l
  ld de,$800C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $0C
  call NextColumn	; col 3
  dec l
  dec l
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $80
  dec l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 19 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 18 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $20
  dec l
  ld de,$E0C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $C0
  ld a,l
  sub $07		; skip 7 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 9 = $E0
  dec l
  ld de,$6020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 5 = $60
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $80
  ret
DrawRockL3S4:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$080F
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $0F
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $08
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $08
  inc l
  ld de,$0204
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $04
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $04
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $02
  inc l
  ld de,$7801
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 19 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 20 = $01
  inc l
  inc l
  inc l
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $78
  dec l
  ld de,$8047
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $47
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $80
  ld a,l
  sub $0F		; skip 15 rows
  ld l,a
  ld de,$10F8
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $F8
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 5 = $08
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $10
  dec l
  ld de,$3F20
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $3F
  call NextColumn	; col 2
  ld de,$0CF0
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $F0
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $0C
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 3 = $01
  ld a,l
  add a,$07		; skip 7 rows
  ld l,a
  ld de,$1C03
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 10 = $03
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 11 = $1C
  inc l
  ld de,$0418
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 12 = $18
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 13 = $04
  inc l
  ld de,$F003
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 14 = $03
  ld a,l
  add a,$07		; skip 7 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $F0
  inc l
  ld de,$0609
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $09
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $06
  call NextColumn	; col 3
  dec l
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 21 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 20 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 19 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 18 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 17 = $10
  dec l
  ld de,$8060
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 16 = $60
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 15 = $80
  ld a,l
  sub $05		; skip 5 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $80
  dec l
  ld de,$1070
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $70
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $10
  dec l
  ld de,$4030
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $80
  ret
DrawRockL3S5:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$0407
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $07
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $04
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $04
  inc l
  ld de,$0102
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $02
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $02
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 0 row 18 = $01
  ld a,l
  add a,$05		; skip 5 rows
  ld l,a
  call NextColumn	; col 1
  ld de,$233C
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 23 = $3C
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 22 = $23
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 21 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 20 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 19 = $80
  ld a,l
  sub $0D		; skip 13 rows
  ld l,a
  ld de,$08FC
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $FC
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 5 = $04
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $08
  dec l
  ld de,$1F10
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $1F
  call NextColumn	; col 2
  ld de,$06F8
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $F8
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 1 = $06
  inc l
  ld de,$0E01
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 2 = $01
  ld a,l
  add a,$08		; skip 8 rows
  ld l,a
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 10 = $01
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 11 = $0E
  inc l
  ld de,$020C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 12 = $0C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 13 = $02
  inc l
  ld de,$7801
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 14 = $01
  ld a,l
  add a,$07		; skip 7 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $78
  inc l
  ld de,$0384
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $84
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 23 = $03
  call NextColumn	; col 3
  dec l
  ld de,$4080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 22 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 21 = $40
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $10
  dec l
  ld de,$3008
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $08
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $30
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $80
  dec l
  dec l
  dec l
  dec l
  ld de,$38C0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 10 = $C0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 9 = $38
  dec l
  ld de,$1808
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $08
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $08
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 5 = $18
  dec l
  ld de,$C020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 3 = $C0
  ret
DrawRockL3S6:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$0203
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $03
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 7 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 8 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 9 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 10 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 11 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 12 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 13 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 14 = $02
  inc l
  ld a,b
  xor (hl)
  ld (hl),a		; col 0 row 15 = $02
  inc l
  ld de,$1E01
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 16 = $01
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 0 row 17 = $01
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  call NextColumn	; col 1
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 23 = $1E
  dec l
  ld de,$2011
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $11
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $20
  dec l
  ld de,$8040
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $40
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 18 = $80
  ld a,l
  sub $0C		; skip 12 rows
  ld l,a
  ld de,$04FE
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 6 = $FE
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 5 = $02
  dec l
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 4 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 3 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 2 = $04
  dec l
  ld de,$0F08
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 1 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 0 = $0F
  call NextColumn	; col 2
  ld de,$07FC
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FC
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 1 = $03
  ld a,l
  add a,$0A		; skip 10 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 11 = $07
  inc l
  ld de,$0106
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 12 = $06
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 13 = $01
  ld a,l
  add a,$08		; skip 8 rows
  ld l,a
  ld de,$C23C
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 21 = $3C
  inc l
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 22 = $C2
  inc l
  ld de,$8001
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 23 = $01
  call NextColumn	; col 3
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 23 = $80
  dec l
  ld de,$2040
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 22 = $40
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 21 = $20
  dec l
  ld de,$0810
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $08
  dec l
  ld de,$1804
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $04
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $18
  dec l
  ld de,$C020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $C0
  dec l
  dec l
  dec l
  dec l
  ld de,$1CE0
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 10 = $E0
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 9 = $1C
  dec l
  ld de,$0C04
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 8 = $04
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 7 = $04
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 6 = $04
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 5 = $0C
  dec l
  ld de,$6010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 4 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 3 = $60
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 2 = $80
  ret
DrawRockL3S7:
  ld a,l
  add a,$06		; skip 6 rows
  ld l,a
  ld bc,$0F01
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 6 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 7 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 8 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 9 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 10 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 11 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 12 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 13 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 14 = $01
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 0 row 15 = $01
  ld a,l
  add a,$08		; skip 8 rows
  ld l,a
  call NextColumn	; col 1
  ld a,b
  xor (hl)
  ld (hl),a		; col 1 row 23 = $0F
  dec l
  ld de,$1008
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 22 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 21 = $10
  dec l
  ld de,$4020
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 20 = $20
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 19 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 18 = $40
  dec l
  ld de,$FF80
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 17 = $80
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 16 = $80
  ld a,l
  sub $0A		; skip 10 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 6 = $FF
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 5 = $01
  dec l
  ld a,c
  xor (hl)
  ld (hl),a		; col 1 row 4 = $01
  dec l
  ld de,$0402
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 3 = $02
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 2 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 1 row 1 = $04
  dec l
  ld de,$FE07
  ld a,e
  xor (hl)
  ld (hl),a		; col 1 row 0 = $07
  call NextColumn	; col 2
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 0 = $FE
  inc l
  ld a,c
  xor (hl)
  ld (hl),a		; col 2 row 1 = $01
  ld a,l
  add a,$0A		; skip 10 rows
  ld l,a
  ld de,$1E03
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 11 = $03
  inc l
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 12 = $03
  ld a,l
  add a,$09		; skip 9 rows
  ld l,a
  ld a,d
  xor (hl)
  ld (hl),a		; col 2 row 21 = $1E
  inc l
  ld de,$C0E1
  ld a,e
  xor (hl)
  ld (hl),a		; col 2 row 22 = $E1
  inc l
  call NextColumn	; col 3
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 23 = $C0
  dec l
  ld de,$1020
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 22 = $20
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 21 = $10
  dec l
  ld de,$0408
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 20 = $08
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 19 = $04
  dec l
  ld de,$0C02
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 18 = $02
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 17 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 16 = $0C
  dec l
  ld de,$6010
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 15 = $10
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 14 = $60
  dec l
  ld de,$7080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 13 = $80
  dec l
  dec l
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 11 = $80
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 10 = $70
  dec l
  ld de,$020E
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 9 = $0E
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 8 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 7 = $02
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 6 = $02
  dec l
  ld de,$0806
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 5 = $06
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 4 = $08
  dec l
  ld de,$4030
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 3 = $30
  dec l
  ld a,d
  xor (hl)
  ld (hl),a		; col 3 row 2 = $40
  dec l
  ld de,$0080
  ld a,e
  xor (hl)
  ld (hl),a		; col 3 row 1 = $80
  ret
