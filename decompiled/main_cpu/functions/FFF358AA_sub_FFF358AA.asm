; ============================================================================
; Function: sub_FFF358AA
; Address:  0xFFF358AA - 0xFFF35924 (size=122 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35935 (sub_FFF35924) [Code_Near_Call]
; ============================================================================

sub_FFF358AA:
  ; XREF IN: 0xFFF35935(Code_Near_Call)
  FFF358AA  7EA6              push.l  r6
  FFF358AC  FB62A5160100      mov.l   #byte_116A5, r6  ; XREF OUT: 0x000116A5:byte_116A5
  FFF358B2  5862              movu.b  [r6], r2
  FFF358B4  FB32A6160100      mov.l   #byte_116A6, r3  ; XREF OUT: 0x000116A6:byte_116A6
  FFF358BA  4432              cmp     [r3], r2
  FFF358BC  2065              beq.b   loc_FFF35921  ; XREF OUT: 0xFFF35921:loc_FFF35921
  FFF358BE  755232            cmp     #32h, r2 ; '2'
  FFF358C1  2904              blt.b   loc_FFF358C5  ; XREF OUT: 0xFFF358C5:loc_FFF358C5
  FFF358C3  6602              mov.l   #0, r2
loc_FFF358C5:
  ; XREF IN: 0xFFF358C1(Code_Near_Jump)
  FFF358C5  EF25              mov.l   r2, r5
  FFF358C7  751550            mul     #50h, r5 ; 'P'
  FFF358CA  FB123E690000      mov.l   #byte_693E, r1  ; XREF OUT: 0x0000693E:byte_693E
  FFF358D0  6C15              shll    #1, r5
  FFF358D2  6603              mov.l   #0, r3
  FFF358D4  4B51              add     r5, r1
  FFF358D6  EF34              mov.l   r3, r4
  FFF358D8  754F50            mov.l   #50h, r15 ; 'P'
loc_FFF358DB:
  ; XREF IN: 0xFFF358ED(Code_Near_Jump)
  FFF358DB  5C15              movu.w  [r1], r5
  FFF358DD  DF55              mov.w   r5, r5
  FFF358DF  4735              cmp     r3, r5
  FFF358E1  2B05              ble.b   loc_FFF358E6  ; XREF OUT: 0xFFF358E6:loc_FFF358E6
  FFF358E3  EF53              mov.l   r5, r3
  FFF358E5  0C                bra.s   loc_FFF358E9  ; XREF OUT: 0xFFF358E9:loc_FFF358E9
loc_FFF358E6:
  ; XREF IN: 0xFFF358E1(Code_Near_Jump)
  FFF358E6  FC1754            min     r5, r4
loc_FFF358E9:
  ; XREF IN: 0xFFF358E5(Code_Near_Jump)
  FFF358E9  6221              add     #2, r1
  FFF358EB  601F              sub     #1, r15
  FFF358ED  21EE              bne.b   loc_FFF358DB  ; XREF OUT: 0xFFF358DB:loc_FFF358DB
  FFF358EF  76040080          cmp     #-8000h, r4
  FFF358F3  1D                bne.s   loc_FFF358F8  ; XREF OUT: 0xFFF358F8:loc_FFF358F8
  FFF358F4  FB4A0180          mov.l   #-7FFFh, r4
loc_FFF358F8:
  ; XREF IN: 0xFFF358F3(Code_Near_Jump)
  FFF358F8  7E14              neg     r4
  FFF358FA  5F44              movu.w  r4, r4
  FFF358FC  5F33              movu.w  r3, r3
  FFF358FE  FC1334            max     r3, r4
  FFF35901  FB323A340000      mov.l   #byte_343A, r3  ; XREF OUT: 0x0000343A:byte_343A
  FFF35907  5C35              movu.w  [r3], r5
  FFF35909  5F44              movu.w  r4, r4
  FFF3590B  6212              add     #1, r2
  FFF3590D  FC1345            max     r4, r5
  FFF35910  C362              mov.b   r2, [r6]
  FFF35912  5B22              movu.b  r2, r2
  FFF35914  D335              mov.w   r5, [r3]
  FFF35916  755232            cmp     #32h, r2 ; '2'
  FFF35919  2908              blt.b   loc_FFF35921  ; XREF OUT: 0xFFF35921:loc_FFF35921
  FFF3591B  F86400            mov.b   #0, [r6]
  FFF3591E  3F6601            rtsd    #4, r6-r6
loc_FFF35921:
  ; XREF IN: 0xFFF358BC(Code_Near_Jump), 0xFFF35919(Code_Near_Jump)
  FFF35921  3F6601            rtsd    #4, r6-r6
