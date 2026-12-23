; ============================================================================
; Function: sub_FFF21FFB
; Address:  0xFFF21FFB - 0xFFF2201E (size=35 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF66250 (sub_FFF66250) [Code_Near_Call]
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF21FFB:
  ; XREF IN: 0xFFF2203C(Data_Offset)
  FFF21FFB  7EA6              push.l  r6
  FFF21FFD  EF16              mov.l   r1, r6
  FFF21FFF  05514204          bsr.a   sub_FFF66250  ; XREF OUT: 0xFFF66250:sub_FFF66250
  FFF22003  6602              mov.l   #0, r2
  FFF22005  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2200B  CB423001          mov.b   r2, 130h[r4]
  FFF2200F  754115            mov.l   #15h, r1
  FFF22012  0513F0FE          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF22016  F86404            mov.b   #4, [r6]
  FFF22019  6641              mov.l   #4, r1
  FFF2201B  3F6601            rtsd    #4, r6-r6
