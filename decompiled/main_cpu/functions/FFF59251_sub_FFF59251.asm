; ============================================================================
; Function: sub_FFF59251
; Address:  0xFFF59251 - 0xFFF5926D (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59A2B (sub_FFF599DD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59206 (sub_FFF59206) [Code_Near_Jump]
; ============================================================================

sub_FFF59251:
  ; XREF IN: 0xFFF59A2B(Code_Near_Call)
  FFF59251  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF59257  5C45              movu.w  [r4], r5
  FFF59259  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF5925E  76058403          cmp     #384h, r5
  FFF59262  220A              bgeu.b  loc_FFF5926C  ; XREF OUT: 0xFFF5926C:loc_FFF5926C
  FFF59264  FB1212630000      mov.l   #byte_6312, r1  ; XREF OUT: 0x00006312:byte_6312
  FFF5926A  2E9C              bra.b   sub_FFF59206  ; XREF OUT: 0xFFF59206:sub_FFF59206
loc_FFF5926C:
  ; XREF IN: 0xFFF59262(Code_Near_Jump)
  FFF5926C  02                rts
