; ============================================================================
; Function: sub_FFF36059
; Address:  0xFFF36059 - 0xFFF36083 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D85 (sub_FFF35D6D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43A3F (sub_FFF43A3F) [Code_Near_Call]
; ============================================================================

sub_FFF36059:
  ; XREF IN: 0xFFF35D85(Code_Near_Call)
  FFF36059  7EA6              push.l  r6
  FFF3605B  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF36061  A83E              mov.l   4[r3], r6
  FFF36063  05DCD900          bsr.a   sub_FFF43A3F  ; XREF OUT: 0xFFF43A3F:sub_FFF43A3F
  FFF36067  6C41              shll    #4, r1
  FFF36069  FB42D673F8FF      mov.l   #unk_FFF873D6, r4  ; XREF OUT: 0xFFF873D6:unk_FFF873D6
  FFF3606F  762600FE          and     #-200h, r6
  FFF36073  4B14              add     r1, r4
  FFF36075  06D446            or      [r4].uw, r6
  FFF36078  FB3284070000      mov.l   #byte_784, r3  ; XREF OUT: 0x00000784:byte_784
  FFF3607E  A03E              mov.l   r6, 4[r3]
  FFF36080  3F6601            rtsd    #4, r6-r6
