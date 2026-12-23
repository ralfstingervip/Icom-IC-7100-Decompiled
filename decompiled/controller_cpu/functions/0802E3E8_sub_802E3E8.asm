; ============================================================================
; Function: sub_802E3E8
; Address:  0x0802E3E8 - 0x0802E482 (size=154 bytes, chunks=1)
; Callers (4):
;   <- 0x0802F2C6 (sub_802F270) [Code_Near_Call]
;   <- 0x0802F2DA (sub_802F270) [Code_Near_Call]
;   <- 0x0803B25E (sub_803B1EC) [Code_Near_Call]
;   <- 0x0805825A (sub_8058200) [Code_Near_Call]
; Callees (1):
;   -> 0x0802EB02 (sub_802EAD4) [Code_Near_Jump]
; ============================================================================

sub_802E3E8:
  ; XREF IN: 0x0802F2C6(Code_Near_Call), 0x0802F2DA(Code_Near_Call), 0x0803B25E(Code_Near_Call), 0x0805825A(Code_Near_Call)
  0802E3E8  18B4              PUSH    {R3,R4}
  0802E3EA  1124              MOVS    R4, #0x11
  0802E3EC  2B28              CMP     R0, #0x2B ; '+'
  0802E3EE  39D0              BEQ     loc_802E464  ; XREF OUT: 0x0802E464:loc_802E464
  0802E3F0  2D28              CMP     R0, #0x2D ; '-'
  0802E3F2  39D0              BEQ     loc_802E468  ; XREF OUT: 0x0802E468:loc_802E468
  0802E3F4  2E28              CMP     R0, #0x2E ; '.'
  0802E3F6  33D0              BEQ     loc_802E460  ; XREF OUT: 0x0802E460:loc_802E460
  0802E3F8  3028              CMP     R0, #0x30 ; '0'
  0802E3FA  1DD0              BEQ     loc_802E438  ; XREF OUT: 0x0802E438:loc_802E438
  0802E3FC  3128              CMP     R0, #0x31 ; '1'
  0802E3FE  1DD0              BEQ     loc_802E43C  ; XREF OUT: 0x0802E43C:loc_802E43C
  0802E400  3228              CMP     R0, #0x32 ; '2'
  0802E402  1DD0              BEQ     loc_802E440  ; XREF OUT: 0x0802E440:loc_802E440
  0802E404  3328              CMP     R0, #0x33 ; '3'
  0802E406  1DD0              BEQ     loc_802E444  ; XREF OUT: 0x0802E444:loc_802E444
  0802E408  3428              CMP     R0, #0x34 ; '4'
  0802E40A  1DD0              BEQ     loc_802E448  ; XREF OUT: 0x0802E448:loc_802E448
  0802E40C  3528              CMP     R0, #0x35 ; '5'
  0802E40E  1DD0              BEQ     loc_802E44C  ; XREF OUT: 0x0802E44C:loc_802E44C
  0802E410  3628              CMP     R0, #0x36 ; '6'
  0802E412  1DD0              BEQ     loc_802E450  ; XREF OUT: 0x0802E450:loc_802E450
  0802E414  3728              CMP     R0, #0x37 ; '7'
  0802E416  1DD0              BEQ     loc_802E454  ; XREF OUT: 0x0802E454:loc_802E454
  0802E418  3828              CMP     R0, #0x38 ; '8'
  0802E41A  1DD0              BEQ     loc_802E458  ; XREF OUT: 0x0802E458:loc_802E458
  0802E41C  3928              CMP     R0, #0x39 ; '9'
  0802E41E  1DD0              BEQ     loc_802E45C  ; XREF OUT: 0x0802E45C:loc_802E45C
  0802E420  4128              CMP     R0, #0x41 ; 'A'
  0802E422  23D0              BEQ     loc_802E46C  ; XREF OUT: 0x0802E46C:loc_802E46C
  0802E424  4228              CMP     R0, #0x42 ; 'B'
  0802E426  23D0              BEQ     loc_802E470  ; XREF OUT: 0x0802E470:loc_802E470
  0802E428  4328              CMP     R0, #0x43 ; 'C'
  0802E42A  23D0              BEQ     loc_802E474  ; XREF OUT: 0x0802E474:loc_802E474
  0802E42C  4D28              CMP     R0, #0x4D ; 'M'
  0802E42E  23D0              BEQ     loc_802E478  ; XREF OUT: 0x0802E478:loc_802E478
  0802E430  6B28              CMP     R0, #0x6B ; 'k'
  0802E432  08BF              IT EQ
  0802E434  1224              MOVEQ   R4, #0x12
  0802E436  20E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E438:
  ; XREF IN: 0x0802E3FA(Code_Near_Jump)
  0802E438  0024              MOVS    R4, #0
  0802E43A  1EE0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E43C:
  ; XREF IN: 0x0802E3FE(Code_Near_Jump)
  0802E43C  0124              MOVS    R4, #1
  0802E43E  1CE0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E440:
  ; XREF IN: 0x0802E402(Code_Near_Jump)
  0802E440  0224              MOVS    R4, #2
  0802E442  1AE0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E444:
  ; XREF IN: 0x0802E406(Code_Near_Jump)
  0802E444  0324              MOVS    R4, #3
  0802E446  18E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E448:
  ; XREF IN: 0x0802E40A(Code_Near_Jump)
  0802E448  0424              MOVS    R4, #4
  0802E44A  16E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E44C:
  ; XREF IN: 0x0802E40E(Code_Near_Jump)
  0802E44C  0524              MOVS    R4, #5
  0802E44E  14E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E450:
  ; XREF IN: 0x0802E412(Code_Near_Jump)
  0802E450  0624              MOVS    R4, #6
  0802E452  12E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E454:
  ; XREF IN: 0x0802E416(Code_Near_Jump)
  0802E454  0724              MOVS    R4, #7
  0802E456  10E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E458:
  ; XREF IN: 0x0802E41A(Code_Near_Jump)
  0802E458  0824              MOVS    R4, #8
  0802E45A  0EE0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E45C:
  ; XREF IN: 0x0802E41E(Code_Near_Jump)
  0802E45C  0924              MOVS    R4, #9
  0802E45E  0CE0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E460:
  ; XREF IN: 0x0802E3F6(Code_Near_Jump)
  0802E460  0A24              MOVS    R4, #0xA
  0802E462  0AE0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E464:
  ; XREF IN: 0x0802E3EE(Code_Near_Jump)
  0802E464  0B24              MOVS    R4, #0xB
  0802E466  08E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E468:
  ; XREF IN: 0x0802E3F2(Code_Near_Jump)
  0802E468  0C24              MOVS    R4, #0xC
  0802E46A  06E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E46C:
  ; XREF IN: 0x0802E422(Code_Near_Jump)
  0802E46C  0D24              MOVS    R4, #0xD
  0802E46E  04E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E470:
  ; XREF IN: 0x0802E426(Code_Near_Jump)
  0802E470  0E24              MOVS    R4, #0xE
  0802E472  02E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E474:
  ; XREF IN: 0x0802E42A(Code_Near_Jump)
  0802E474  0F24              MOVS    R4, #0xF
  0802E476  00E0              B       loc_802E47A  ; XREF OUT: 0x0802E47A:loc_802E47A
loc_802E478:
  ; XREF IN: 0x0802E42E(Code_Near_Jump)
  0802E478  1324              MOVS    R4, #0x13
loc_802E47A:
  ; XREF IN: 0x0802E436(Code_Near_Jump), 0x0802E43A(Code_Near_Jump), 0x0802E43E(Code_Near_Jump), 0x0802E442(Code_Near_Jump), 0x0802E446(Code_Near_Jump), 0x0802E44A(Code_Near_Jump), 0x0802E44E(Code_Near_Jump), 0x0802E452(Code_Near_Jump), ... (+9)
  0802E47A  0023              MOVS    R3, #0
  0802E47C  0FF20400          ADR.W   R0, unk_802E484  ; XREF OUT: 0x0802E484:unk_802E484
  0802E480  3FE3              B       loc_802EB02  ; XREF OUT: 0x0802EB02:loc_802EB02
