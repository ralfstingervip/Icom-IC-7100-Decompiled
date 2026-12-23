; ============================================================================
; Function: sub_FFF56685
; Address:  0xFFF56685 - 0xFFF566B6 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E37 (sub_FFF28C7C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4F96C (sub_FFF4F96C) [Code_Near_Call]
; ============================================================================

sub_FFF56685:
  ; XREF IN: 0xFFF28E37(Code_Near_Call)
  FFF56685  7EA6              push.l  r6
  FFF56687  6040              sub     #4, sp
  FFF56689  FB62C4420000      mov.l   #byte_42C4, r6  ; XREF OUT: 0x000042C4:byte_42C4
  FFF5668F  596571            movu.b  71h[r6], r5
  FFF56692  6105              cmp     #0, r5
  FFF56694  201F              beq.b   loc_FFF566B3  ; XREF OUT: 0xFFF566B3:loc_FFF566B3
  FFF56696  05D692FF          bsr.a   sub_FFF4F96C  ; XREF OUT: 0xFFF4F96C:sub_FFF4F96C
  FFF5669A  E301              mov.l   r1, 4+var_4[sp]
  FFF5669C  5805              movu.b  4+var_4[sp], r5
  FFF5669E  6105              cmp     #0, r5
  FFF566A0  2013              beq.b   loc_FFF566B3  ; XREF OUT: 0xFFF566B3:loc_FFF566B3
  FFF566A2  6125              cmp     #2, r5
  FFF566A4  1E                bne.s   loc_FFF566AA  ; XREF OUT: 0xFFF566AA:loc_FFF566AA
  FFF566A5  D5060139          mov.w   4+var_2[sp], 72h[r6]
  FFF566A9  0E                bra.s   loc_FFF566AF  ; XREF OUT: 0xFFF566AF:loc_FFF566AF
loc_FFF566AA:
  ; XREF IN: 0xFFF566A4(Code_Near_Jump)
  FFF566AA  F96939FFFF        mov.w   #-1, 72h[r6]
loc_FFF566AF:
  ; XREF IN: 0xFFF566A9(Code_Near_Jump)
  FFF566AF  F9647100          mov.b   #0, 71h[r6]
loc_FFF566B3:
  ; XREF IN: 0xFFF56694(Code_Near_Jump), 0xFFF566A0(Code_Near_Jump)
  FFF566B3  3F6602            rtsd    #8, r6-r6
