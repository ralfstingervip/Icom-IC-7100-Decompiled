; ============================================================================
; Function: sub_FFF0FCB8
; Address:  0xFFF0FCB8 - 0xFFF0FD07 (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F62A (sub_FFF0F487) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF0FD07 (sub_FFF0FD07) [Code_Near_Call]
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF2C025 (sub_FFF2C025) [Code_Near_Call]
;   -> 0xFFF2BEFF (sub_FFF2BEFF) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FCB8:
  ; XREF IN: 0xFFF0F62A(Code_Near_Call)
  FFF0FCB8  7EA6              push.l  r6
  FFF0FCBA  5B16              movu.b  r1, r6
  FFF0FCBC  6146              cmp     #4, r6
  FFF0FCBE  1F                bne.s   loc_FFF0FCC5  ; XREF OUT: 0xFFF0FCC5:loc_FFF0FCC5
  FFF0FCBF  394800            bsr.w   sub_FFF0FD07  ; XREF OUT: 0xFFF0FD07:sub_FFF0FD07
  FFF0FCC2  3F6601            rtsd    #4, r6-r6
loc_FFF0FCC5:
  ; XREF IN: 0xFFF0FCBE(Code_Near_Jump)
  FFF0FCC5  66E1              mov.l   #0Eh, r1
  FFF0FCC7  39EF10            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FCCA  39EF10            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FCCD  392111            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FCD0  6101              cmp     #0, r1
  FFF0FCD2  2032              beq.b   loc_FFF0FD04  ; XREF OUT: 0xFFF0FD04:loc_FFF0FD04
  FFF0FCD4  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FCDA  F457              btst    #7, [r5].b
  FFF0FCDC  FCDB52            scgeu.l r5
  FFF0FCDF  6116              cmp     #1, r6
  FFF0FCE1  210D              bne.b   loc_FFF0FCEE  ; XREF OUT: 0xFFF0FCEE:loc_FFF0FCEE
  FFF0FCE3  6603              mov.l   #0, r3
  FFF0FCE5  EF31              mov.l   r3, r1
  FFF0FCE7  EF52              mov.l   r5, r2
  FFF0FCE9  053CC301          bsr.a   sub_FFF2C025  ; XREF OUT: 0xFFF2C025:sub_FFF2C025
  FFF0FCED  09                bra.s   loc_FFF0FCF6  ; XREF OUT: 0xFFF0FCF6:loc_FFF0FCF6
loc_FFF0FCEE:
  ; XREF IN: 0xFFF0FCE1(Code_Near_Jump)
  FFF0FCEE  6612              mov.l   #1, r2
  FFF0FCF0  EF51              mov.l   r5, r1
  FFF0FCF2  050DC201          bsr.a   sub_FFF2BEFF  ; XREF OUT: 0xFFF2BEFF:sub_FFF2BEFF
loc_FFF0FCF6:
  ; XREF IN: 0xFFF0FCED(Code_Near_Jump)
  FFF0FCF6  6101              cmp     #0, r1
  FFF0FCF8  1C                bne.s   loc_FFF0FCFC  ; XREF OUT: 0xFFF0FCFC:loc_FFF0FCFC
  FFF0FCF9  39ECF6            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FCFC:
  ; XREF IN: 0xFFF0FCF8(Code_Near_Jump)
  FFF0FCFC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FD02  F054              bset    #4, [r5].b
loc_FFF0FD04:
  ; XREF IN: 0xFFF0FCD2(Code_Near_Jump)
  FFF0FD04  3F6601            rtsd    #4, r6-r6
