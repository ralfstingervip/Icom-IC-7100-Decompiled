; ============================================================================
; Function: sub_FFF5BB70
; Address:  0xFFF5BB70 - 0xFFF5BBBF (size=79 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF30E4B (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF55002 (sub_FFF54FF6) [Code_Near_Call]
;   <- 0xFFF551FF (sub_FFF55150) [Code_Near_Call]
;   <- 0xFFF55281 (sub_FFF55246) [Code_Near_Call]
;   <- 0xFFF55289 (sub_FFF55246) [Code_Near_Call]
;   <- 0xFFF552AD (sub_FFF552A5) [Code_Near_Call]
;   <- 0xFFF55303 (sub_FFF552EC) [Code_Near_Call]
;   <- 0xFFF5531A (sub_FFF552EC) [Code_Near_Call]
;   <- 0xFFF5568E (sub_FFF5566A) [Code_Near_Call]
;   <- 0xFFF556F8 (sub_FFF556B8) [Code_Near_Call]
;   <- 0xFFF55CB9 (sub_FFF55CB0) [Code_Near_Call]
;   <- 0xFFF5B11A (sub_FFF5B00E) [Code_Near_Call]
;   <- 0xFFF5B5A5 (sub_FFF5B56C) [Code_Near_Call]
;   <- 0xFFF5B62C (sub_FFF5B624) [Code_Near_Call]
;   <- 0xFFF5B657 (sub_FFF5B651) [Code_Near_Call]
;   <- 0xFFF5BB5C (sub_FFF5BB46) [Code_Near_Call]
;   <- 0xFFF5C2AA (sub_FFF5C271) [Code_Near_Call]
;   <- 0xFFF5C536 (sub_FFF5C4C1) [Code_Near_Call]
;   <- 0xFFF5C5CD (sub_FFF5C4C1) [Code_Near_Call]
; ============================================================================

sub_FFF5BB70:
  ; XREF IN: 0xFFF30E4B(Code_Near_Call), 0xFFF55002(Code_Near_Call), 0xFFF551FF(Code_Near_Call), 0xFFF55281(Code_Near_Call), 0xFFF55289(Code_Near_Call), 0xFFF552AD(Code_Near_Call), 0xFFF55303(Code_Near_Call), 0xFFF5531A(Code_Near_Call), ... (+11)
  FFF5BB70  FB521EFF0000      mov.l   #byte_FF1E, r5  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BB76  595F0D            movu.b  0Dh[r5], r15
  FFF5BB79  5B11              movu.b  r1, r1
  FFF5BB7B  6603              mov.l   #0, r3
  FFF5BB7D  610F              cmp     #0, r15
  FFF5BB7F  203D              beq.b   loc_FFF5BBBC  ; XREF OUT: 0xFFF5BBBC:loc_FFF5BBBC
  FFF5BB81  75511B            cmp     #1Bh, r1
  FFF5BB84  2238              bgeu.b  loc_FFF5BBBC  ; XREF OUT: 0xFFF5BBBC:loc_FFF5BBBC
  FFF5BB86  FB2260D10000      mov.l   #byte_D160, r2  ; XREF OUT: 0x0000D160:byte_D160
  FFF5BB8C  FEC125            movu.b  [r1, r2], r5
  FFF5BB8F  755564            cmp     #64h, r5 ; 'd'
  FFF5BB92  222A              bgeu.b  loc_FFF5BBBC  ; XREF OUT: 0xFFF5BBBC:loc_FFF5BBBC
  FFF5BB94  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF5BB9A  4B15              add     r1, r5
  FFF5BB9C  5A54C909          movu.b  9C9h[r5], r4
loc_FFF5BBA0:
  ; XREF IN: 0xFFF5BBAF(Code_Near_Jump)
  FFF5BBA0  75511A            cmp     #1Ah, r1
  FFF5BBA3  2211              bgeu.b  loc_FFF5BBB4  ; XREF OUT: 0xFFF5BBB4:loc_FFF5BBB4
  FFF5BBA5  6211              add     #1, r1
  FFF5BBA7  5B11              movu.b  r1, r1
  FFF5BBA9  FEC125            movu.b  [r1, r2], r5
  FFF5BBAC  755564            cmp     #64h, r5 ; 'd'
  FFF5BBAF  22F1              bgeu.b  loc_FFF5BBA0  ; XREF OUT: 0xFFF5BBA0:loc_FFF5BBA0
  FFF5BBB1  FF0345            sub     r4, r5, r3
loc_FFF5BBB4:
  ; XREF IN: 0xFFF5BBA3(Code_Near_Jump)
  FFF5BBB4  5B33              movu.b  r3, r3
  FFF5BBB6  6103              cmp     #0, r3
  FFF5BBB8  1C                bne.s   loc_FFF5BBBC  ; XREF OUT: 0xFFF5BBBC:loc_FFF5BBBC
  FFF5BBB9  FF034F            sub     r4, r15, r3
loc_FFF5BBBC:
  ; XREF IN: 0xFFF5BB7F(Code_Near_Jump), 0xFFF5BB84(Code_Near_Jump), 0xFFF5BB92(Code_Near_Jump), 0xFFF5BBB8(Code_Near_Jump)
  FFF5BBBC  5B31              movu.b  r3, r1
  FFF5BBBE  02                rts
