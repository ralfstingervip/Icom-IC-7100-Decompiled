; ============================================================================
; Function: sub_FFF0C1E9
; Address:  0xFFF0C1E9 - 0xFFF0C1FC (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34A31 (sub_FFF34A29) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C249 (sub_FFF0C249) [Code_Near_Call]
;   -> 0xFFF0C1C0 (sub_FFF0C1C0) [Code_Near_Call]
;   -> 0xFFF1C75C (sub_FFF1C75C) [Code_Near_Jump]
; ============================================================================

sub_FFF0C1E9:
  ; XREF IN: 0xFFF34A31(Code_Near_Call)
  FFF0C1E9  396000            bsr.w   sub_FFF0C249  ; XREF OUT: 0xFFF0C249:sub_FFF0C249
  FFF0C1EC  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C1F2  F15211            bset    #2, 11h[r5].b
  FFF0C1F5  39CBFF            bsr.w   sub_FFF0C1C0  ; XREF OUT: 0xFFF0C1C0:sub_FFF0C1C0
  FFF0C1F8  04640501          bra.a   sub_FFF1C75C  ; XREF OUT: 0xFFF1C75C:sub_FFF1C75C
