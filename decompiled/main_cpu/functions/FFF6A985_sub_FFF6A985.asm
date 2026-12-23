; ============================================================================
; Function: sub_FFF6A985
; Address:  0xFFF6A985 - 0xFFF6A9A6 (size=33 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11025 (sub_FFF11025) [Code_Near_Call]
; ============================================================================

sub_FFF6A985:
  ; XREF IN: 0xFFF6A9C9(Data_Offset)
  FFF6A985  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6A98B  F84432            mov.b   #32h, [r4] ; '2'
  FFF6A98E  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF6A994  F84401            mov.b   #1, [r4]
  FFF6A997  F81401            mov.b   #1, [r1]
  FFF6A99A  6602              mov.l   #0, r2
  FFF6A99C  754159            mov.l   #59h, r1 ; 'Y'
  FFF6A99F  058666FA          bsr.a   sub_FFF11025  ; XREF OUT: 0xFFF11025:sub_FFF11025
  FFF6A9A3  6641              mov.l   #4, r1
  FFF6A9A5  02                rts
