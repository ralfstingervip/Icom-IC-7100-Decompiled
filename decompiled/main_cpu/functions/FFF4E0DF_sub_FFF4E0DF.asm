; ============================================================================
; Function: sub_FFF4E0DF
; Address:  0xFFF4E0DF - 0xFFF4E101 (size=34 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF120FA (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF121A2 (sub_FFF12159) [Code_Near_Call]
;   <- 0xFFF28ADA (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF28B4A (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF28B8A (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF58213 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF58231 (sub_FFF57EA9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
; ============================================================================

sub_FFF4E0DF:
  ; XREF IN: 0xFFF120FA(Code_Near_Call), 0xFFF121A2(Code_Near_Call), 0xFFF28ADA(Code_Near_Call), 0xFFF28B4A(Code_Near_Call), 0xFFF28B8A(Code_Near_Call), 0xFFF58213(Code_Near_Call), 0xFFF58231(Code_Near_Call)
  FFF4E0DF  6E67              pushm   r6-r7
  FFF4E0E1  EF26              mov.l   r2, r6
  FFF4E0E3  EF17              mov.l   r1, r7
  FFF4E0E5  053CDDFD          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF4E0E9  6026              sub     #2, r6
  FFF4E0EB  EF13              mov.l   r1, r3
  FFF4E0ED  EF71              mov.l   r7, r1
  FFF4E0EF  5B62              movu.b  r6, r2
  FFF4E0F1  0596D2FC          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF4E0F5  6101              cmp     #0, r1
  FFF4E0F7  17                beq.s   loc_FFF4E0FE  ; XREF OUT: 0xFFF4E0FE:loc_FFF4E0FE
  FFF4E0F8  4B17              add     r1, r7
  FFF4E0FA  F8794720          mov.w   #2047h, [r7]
loc_FFF4E0FE:
  ; XREF IN: 0xFFF4E0F7(Code_Near_Jump)
  FFF4E0FE  3F6702            rtsd    #8, r6-r7
