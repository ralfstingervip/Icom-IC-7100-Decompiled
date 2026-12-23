; ============================================================================
; Function: sub_FFF3EA31
; Address:  0xFFF3EA31 - 0xFFF3EAB4 (size=131 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF3EDE0 (sub_FFF3EDC7) [Code_Near_Call]
;   <- 0xFFF3EDF3 (sub_FFF3EDC7) [Code_Near_Jump]
;   <- 0xFFF3EE48 (sub_FFF3EDF6) [Code_Near_Call]
;   <- 0xFFF3EEC1 (sub_FFF3EDF6) [Code_Near_Jump]
;   <- 0xFFF3EEF8 (sub_FFF3EEF8) [Code_Near_Call]
;   <- 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Jump]
;   <- 0xFFF3EF02 (sub_FFF3EFC1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
;   -> 0xFFF2997A (sub_FFF2997A) [Code_Near_Call]
;   -> 0xFFF3FD54 (sub_FFF3FD54) [Code_Near_Call]
;   -> 0xFFF3EFF7 (sub_FFF3EFF7) [Code_Near_Call]
;   -> 0xFFF3EADF (sub_FFF3EADF) [Code_Near_Call]
; ============================================================================

sub_FFF3EA31:
  ; XREF IN: 0xFFF3EDE0(Code_Near_Call), 0xFFF3EDF3(Code_Near_Jump), 0xFFF3EE48(Code_Near_Call), 0xFFF3EEC1(Code_Near_Jump), 0xFFF3EEF8(Code_Near_Call), 0xFFF3EEFF(Code_Near_Jump), 0xFFF3EF02(Code_Near_Call)
  FFF3EA31  6E67              pushm   r6-r7
  FFF3EA33  FB72AED50000      mov.l   #byte_D5AE, r7  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EA39  5871              movu.b  [r7], r1
  FFF3EA3B  FB62A3BD0000      mov.l   #byte_BDA3, r6  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3EA41  EF14              mov.l   r1, r4
  FFF3EA43  6334              mul     #3, r4
  FFF3EA45  FE6465            mov.l   [r4, r6], r5
  FFF3EA48  7505FF            cmp     #-1, r5
  FFF3EA4B  2125              bne.b   loc_FFF3EA70  ; XREF OUT: 0xFFF3EA70:loc_FFF3EA70
  FFF3EA4D  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3EA53  EC51              mov.l   [r5], r1
  FFF3EA55  39800A            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3EA58  05ABB1FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3EA5C  5875              movu.b  [r7], r5
  FFF3EA5E  FB42CBD50000      mov.l   #byte_D5CB, r4  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF3EA64  63C5              mul     #0Ch, r5
  FFF3EA66  E341              mov.l   r1, [r4]
  FFF3EA68  FF2165            add     r6, r5, r1
  FFF3EA6B  050FAFFE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3EA6F  0C                bra.s   loc_FFF3EA73  ; XREF OUT: 0xFFF3EA73:loc_FFF3EA73
loc_FFF3EA70:
  ; XREF IN: 0xFFF3EA4B(Code_Near_Jump)
  FFF3EA70  39E412            bsr.w   sub_FFF3FD54  ; XREF OUT: 0xFFF3FD54:sub_FFF3FD54
loc_FFF3EA73:
  ; XREF IN: 0xFFF3EA6F(Code_Near_Jump)
  FFF3EA73  5875              movu.b  [r7], r5
  FFF3EA75  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3EA7B  751524            mul     #24h, r5 ; '$'
  FFF3EA7E  4B51              add     r5, r1
  FFF3EA80  FB22C1D50000      mov.l   #byte_D5C1, r2  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3EA86  754324            mov.l   #24h, r3 ; '$'
  FFF3EA89  7F8F              smovf
  FFF3EA8B  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3EA91  5A45B105          movu.b  5B1h[r4], r5
  FFF3EA95  6105              cmp     #0, r5
  FFF3EA97  17                beq.s   loc_FFF3EA9E  ; XREF OUT: 0xFFF3EA9E:loc_FFF3EA9E
  FFF3EA98  395F05            bsr.w   sub_FFF3EFF7  ; XREF OUT: 0xFFF3EFF7:sub_FFF3EFF7
  FFF3EA9B  3F6702            rtsd    #8, r6-r7
loc_FFF3EA9E:
  ; XREF IN: 0xFFF3EA97(Code_Near_Jump)
  FFF3EA9E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EAA4  F5574A            btst    #7, 4Ah[r5].b
  FFF3EAA7  1A                bne.s   loc_FFF3EAB1  ; XREF OUT: 0xFFF3EAB1:loc_FFF3EAB1
  FFF3EAA8  F5564A            btst    #6, 4Ah[r5].b
  FFF3EAAB  1E                bne.s   loc_FFF3EAB1  ; XREF OUT: 0xFFF3EAB1:loc_FFF3EAB1
  FFF3EAAC  6611              mov.l   #1, r1
  FFF3EAAE  393100            bsr.w   sub_FFF3EADF  ; XREF OUT: 0xFFF3EADF:sub_FFF3EADF
loc_FFF3EAB1:
  ; XREF IN: 0xFFF3EAA7(Code_Near_Jump), 0xFFF3EAAB(Code_Near_Jump)
  FFF3EAB1  3F6702            rtsd    #8, r6-r7
