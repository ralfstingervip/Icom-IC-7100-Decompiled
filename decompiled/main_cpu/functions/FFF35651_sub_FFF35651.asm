; ============================================================================
; Function: sub_FFF35651
; Address:  0xFFF35651 - 0xFFF35666 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF351E8 (sub_FFF351D8) [Code_Near_Call]
;   <- 0xFFF35831 (sub_FFF357DF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF356EF (sub_FFF356EF) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF35651:
  ; XREF IN: 0xFFF351E8(Code_Near_Call), 0xFFF35831(Code_Near_Call)
  FFF35651  399E00            bsr.w   sub_FFF356EF  ; XREF OUT: 0xFFF356EF:sub_FFF356EF
  FFF35654  FB32A0CAF8FF      mov.l   #unk_FFF8CAA0, r3  ; XREF OUT: 0xFFF8CAA0:unk_FFF8CAA0
  FFF3565A  FB2298CAF8FF      mov.l   #unk_FFF8CA98, r2  ; XREF OUT: 0xFFF8CA98:unk_FFF8CA98
  FFF35660  6644              mov.l   #4, r4
  FFF35662  043855FE          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
