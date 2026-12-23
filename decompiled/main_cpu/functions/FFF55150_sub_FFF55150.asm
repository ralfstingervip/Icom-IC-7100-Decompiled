; ============================================================================
; Function: sub_FFF55150
; Address:  0xFFF55150 - 0xFFF5521C (size=204 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CF76 (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF4B773 (sub_FFF4B706) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF55D2C (sub_FFF55D2C) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
;   -> 0xFFF55D71 (sub_FFF55D71) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF55150:
  ; XREF IN: 0xFFF2CF76(Code_Near_Call), 0xFFF4B773(Code_Near_Call)
  FFF55150  6E6B              pushm   r6-r11
  FFF55152  EF49              mov.l   r4, r9
  FFF55154  EF37              mov.l   r3, r7
  FFF55156  EF2B              mov.l   r2, r11
  FFF55158  5B16              movu.b  r1, r6
  FFF5515A  590824            movu.b  arg_8[sp], r8
  FFF5515D  39CF0B            bsr.w   sub_FFF55D2C  ; XREF OUT: 0xFFF55D2C:sub_FFF55D2C
  FFF55160  661A              mov.l   #1, r10
  FFF55162  6101              cmp     #0, r1
  FFF55164  2114              bne.b   loc_FFF55178  ; XREF OUT: 0xFFF55178:loc_FFF55178
  FFF55166  6106              cmp     #0, r6
  FFF55168  3AAF00            beq.w   loc_FFF55217  ; XREF OUT: 0xFFF55217:loc_FFF55217
  FFF5516B  6603              mov.l   #0, r3
  FFF5516D  6612              mov.l   #1, r2
  FFF5516F  6631              mov.l   #3, r1
  FFF55171  053DBEFB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF55175  38A200            bra.w   loc_FFF55217  ; XREF OUT: 0xFFF55217:loc_FFF55217
loc_FFF55178:
  ; XREF IN: 0xFFF55164(Code_Near_Jump)
  FFF55178  660A              mov.l   #0, r10
  FFF5517A  6106              cmp     #0, r6
  FFF5517C  3A9B00            beq.w   loc_FFF55217  ; XREF OUT: 0xFFF55217:loc_FFF55217
  FFF5517F  FB621AF20000      mov.l   #byte_F21A, r6  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55185  F86405            mov.b   #5, [r6]
  FFF55188  6108              cmp     #0, r8
  FFF5518A  201C              beq.b   loc_FFF551A6  ; XREF OUT: 0xFFF551A6:loc_FFF551A6
  FFF5518C  FB12EBF10000      mov.l   #byte_F1EB, r1  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF55192  EF72              mov.l   r7, r2
  FFF55194  059452FF          bsr.a   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF55198  FB12EFF10000      mov.l   #byte_F1EF, r1  ; XREF OUT: 0x0000F1EF:byte_F1EF
  FFF5519E  EF92              mov.l   r9, r2
  FFF551A0  05FF52FF          bsr.a   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF551A4  2E12              bra.b   loc_FFF551B6  ; XREF OUT: 0xFFF551B6:loc_FFF551B6
loc_FFF551A6:
  ; XREF IN: 0xFFF5518A(Code_Near_Jump)
  FFF551A6  FB42EBF10000      mov.l   #byte_F1EB, r4  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF551AC  E074              mov.l   [r7], [r4]
  FFF551AE  FB42EFF10000      mov.l   #byte_F1EF, r4  ; XREF OUT: 0x0000F1EF:byte_F1EF
  FFF551B4  E094              mov.l   [r9], [r4]
loc_FFF551B6:
  ; XREF IN: 0xFFF551A4(Code_Near_Jump)
  FFF551B6  A98A              mov.l   arg_0[sp], r2
  FFF551B8  FB12F3F10000      mov.l   #byte_F1F3, r1  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF551BE  6633              mov.l   #3, r3
  FFF551C0  7F8F              smovf
  FFF551C2  FB12F6F10000      mov.l   #byte_F1F6, r1  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF551C8  AA02              mov.l   arg_4[sp], r2
  FFF551CA  6633              mov.l   #3, r3
  FFF551CC  7F8F              smovf
  FFF551CE  FB12F9F10000      mov.l   #byte_F1F9, r1  ; XREF OUT: 0x0000F1F9:byte_F1F9
  FFF551D4  754310            mov.l   #10h, r3
  FFF551D7  EFB2              mov.l   r11, r2
  FFF551D9  7F8F              smovf
  FFF551DB  FB42EBF10000      mov.l   #byte_F1EB, r4  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF551E1  3CCE00            mov.b   #0, 1Eh[r4]
  FFF551E4  FB120AF20000      mov.l   #byte_F20A, r1  ; XREF OUT: 0x0000F20A:byte_F20A
  FFF551EA  754310            mov.l   #10h, r3
  FFF551ED  754220            mov.l   #20h, r2 ; ' '
  FFF551F0  7F88              sstr.b
  FFF551F2  FB1282F20000      mov.l   #byte_F282, r1  ; XREF OUT: 0x0000F282:byte_F282
  FFF551F8  39790B            bsr.w   sub_FFF55D71  ; XREF OUT: 0xFFF55D71:sub_FFF55D71
  FFF551FB  6601              mov.l   #0, r1
  FFF551FD  8069              mov.b   r1, 1[r6]
  FFF551FF  05716900          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF55203  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55209  F15766            bset    #7, 66h[r5].b
  FFF5520C  6011              sub     #1, r1
  FFF5520E  80E1              mov.b   r1, 2[r6]
  FFF55210  75417D            mov.l   #7Dh, r1 ; '}'
  FFF55213  05DA6EFE          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF55217:
  ; XREF IN: 0xFFF55168(Code_Near_Jump), 0xFFF55175(Code_Near_Jump), 0xFFF5517C(Code_Near_Jump)
  FFF55217  EFA1              mov.l   r10, r1
  FFF55219  3F6B06            rtsd    #18h, r6-r11
