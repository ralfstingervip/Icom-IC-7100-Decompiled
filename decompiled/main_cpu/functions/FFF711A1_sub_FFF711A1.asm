; ============================================================================
; Function: sub_FFF711A1
; Address:  0xFFF711A1 - 0xFFF71245 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF717A6 (sub_FFF71742) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF711A1:
  ; XREF IN: 0xFFF717A6(Code_Near_Call)
  FFF711A1  6E67              pushm   r6-r7
  FFF711A3  FB4E000008        mov.l   #SYSTEM_BASE, r4  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF711A8  A94D              mov.l   14h[r4], r5
  FFF711AA  7BF5              bclr    #1Fh, r5
  FFF711AC  A14D              mov.l   r5, 14h[r4]
  FFF711AE  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF711B3  3C5200            mov.b   #0, 2[r5]
  FFF711B6  F85480            mov.b   #-80h, [r5]
  FFF711B9  3C5672            mov.b   #72h, 6[r5] ; 'r'
  FFF711BC  F55504            btst    #5, 4[r5].b
  FFF711BF  11                beq.s   loc_FFF711C8  ; XREF OUT: 0xFFF711C8:loc_FFF711C8
  FFF711C0  F15D04            bclr    #5, 4[r5].b
loc_FFF711C3:
  ; XREF IN: 0xFFF711C6(Code_Near_Jump)
  FFF711C3  F55504            btst    #5, 4[r5].b
  FFF711C6  21FD              bne.b   loc_FFF711C3  ; XREF OUT: 0xFFF711C3:loc_FFF711C3
loc_FFF711C8:
  ; XREF IN: 0xFFF711BF(Code_Near_Jump)
  FFF711C8  F55404            btst    #4, 4[r5].b
  FFF711CB  11                beq.s   loc_FFF711D4  ; XREF OUT: 0xFFF711D4:loc_FFF711D4
  FFF711CC  F15C04            bclr    #4, 4[r5].b
loc_FFF711CF:
  ; XREF IN: 0xFFF711D2(Code_Near_Jump)
  FFF711CF  F55404            btst    #4, 4[r5].b
  FFF711D2  21FD              bne.b   loc_FFF711CF  ; XREF OUT: 0xFFF711CF:loc_FFF711CF
loc_FFF711D4:
  ; XREF IN: 0xFFF711CB(Code_Near_Jump)
  FFF711D4  F55304            btst    #3, 4[r5].b
  FFF711D7  11                beq.s   loc_FFF711E0  ; XREF OUT: 0xFFF711E0:loc_FFF711E0
  FFF711D8  F15B04            bclr    #3, 4[r5].b
loc_FFF711DB:
  ; XREF IN: 0xFFF711DE(Code_Near_Jump)
  FFF711DB  F55304            btst    #3, 4[r5].b
  FFF711DE  21FD              bne.b   loc_FFF711DB  ; XREF OUT: 0xFFF711DB:loc_FFF711DB
loc_FFF711E0:
  ; XREF IN: 0xFFF711D7(Code_Near_Jump)
  FFF711E0  3C5700            mov.b   #0, 7[r5]
  FFF711E3  3C5100            mov.b   #0, 1[r5]
  FFF711E6  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF711EB  F15B20            bclr    #3, 20h[r5].b
  FFF711EE  FB42EA880000      mov.l   #byte_88EA, r4  ; XREF OUT: 0x000088EA:byte_88EA
  FFF711F4  5B11              movu.b  r1, r1
  FFF711F6  FED145            movu.w  [r1, r4], r5
  FFF711F9  754680            mov.l   #-80h, r6
  FFF711FC  4F52              mul     r5, r2
  FFF711FE  EF27              mov.l   r2, r7
loc_FFF71200:
  ; XREF IN: 0xFFF7122D(Code_Near_Jump)
  FFF71200  EF71              mov.l   r7, r1
  FFF71202  0571F7FF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF71206  6614              mov.l   #1, r4
  FFF71208  EF12              mov.l   r1, r2
  FFF7120A  EF43              mov.l   r4, r3
  FFF7120C  754152            mov.l   #52h, r1 ; 'R'
  FFF7120F  05DDF1FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF71213  FBF2AB2B0100      mov.l   #byte_12BAB, r15  ; XREF OUT: 0x00012BAB:byte_12BAB
  FFF71219  58F5              movu.b  [r15], r5
  FFF7121B  6145              cmp     #4, r5
  FFF7121D  2022              beq.b   loc_FFF7123F  ; XREF OUT: 0xFFF7123F:loc_FFF7123F
  FFF7121F  6101              cmp     #0, r1
  FFF71221  2907              blt.b   loc_FFF71228  ; XREF OUT: 0xFFF71228:loc_FFF71228
  FFF71223  6601              mov.l   #0, r1
  FFF71225  3F6702            rtsd    #8, r6-r7
loc_FFF71228:
  ; XREF IN: 0xFFF71221(Code_Near_Jump)
  FFF71228  393CFF            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF7122B  6016              sub     #1, r6
  FFF7122D  21D3              bne.b   loc_FFF71200  ; XREF OUT: 0xFFF71200:loc_FFF71200
  FFF7122F  FB12006242C0      mov.l   #-3FBD9E00h, r1
  FFF71235  0510F0FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71239  FB16FE            mov.l   #-2, r1
  FFF7123C  3F6702            rtsd    #8, r6-r7
loc_FFF7123F:
  ; XREF IN: 0xFFF7121D(Code_Near_Jump)
  FFF7123F  FB16FB            mov.l   #-5, r1
  FFF71242  3F6702            rtsd    #8, r6-r7
