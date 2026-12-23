; ============================================================================
; Function: sub_FFF0C1FC
; Address:  0xFFF0C1FC - 0xFFF0C20F (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34A0C (sub_FFF34A04) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0C249 (sub_FFF0C249) [Code_Near_Call]
;   -> 0xFFF0C1C0 (sub_FFF0C1C0) [Code_Near_Call]
;   -> 0xFFF1C75C (sub_FFF1C75C) [Code_Near_Jump]
; ============================================================================

sub_FFF0C1FC:
  ; XREF IN: 0xFFF34A0C(Code_Near_Call)
  FFF0C1FC  394D00            bsr.w   sub_FFF0C249  ; XREF OUT: 0xFFF0C249:sub_FFF0C249
  FFF0C1FF  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C205  F15A11            bclr    #2, 11h[r5].b
  FFF0C208  39B8FF            bsr.w   sub_FFF0C1C0  ; XREF OUT: 0xFFF0C1C0:sub_FFF0C1C0
  FFF0C20B  04510501          bra.a   sub_FFF1C75C  ; XREF OUT: 0xFFF1C75C:sub_FFF1C75C
