; ============================================================================
; Function: sub_FFF6A929
; Address:  0xFFF6A929 - 0xFFF6A94B (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5D62F (sub_FFF5D62F) [Code_Near_Call]
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF6A929:
  ; XREF IN: 0xFFF6AD0F(Data_Offset)
  FFF6A929  7EA6              push.l  r6
  FFF6A92B  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6A931  EF16              mov.l   r1, r6
  FFF6A933  F84433            mov.b   #33h, [r4] ; '3'
  FFF6A936  05F92CFF          bsr.a   sub_FFF5D62F  ; XREF OUT: 0xFFF5D62F:sub_FFF5D62F
  FFF6A93A  F86401            mov.b   #1, [r6]
  FFF6A93D  6602              mov.l   #0, r2
  FFF6A93F  754156            mov.l   #56h, r1 ; 'V'
  FFF6A942  05E366FA          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF6A946  6641              mov.l   #4, r1
  FFF6A948  3F6601            rtsd    #4, r6-r6
