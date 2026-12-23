; ============================================================================
; Function: sub_FFF365A3
; Address:  0xFFF365A3 - 0xFFF365D4 (size=49 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF189BE (sub_FFF1892A) [Code_Near_Call]
;   <- 0xFFF189CA (sub_FFF1892A) [Code_Near_Call]
;   <- 0xFFF189D6 (sub_FFF1892A) [Code_Near_Call]
;   <- 0xFFF189E2 (sub_FFF1892A) [Code_Near_Call]
;   <- 0xFFF19224 (sub_FFF190F0) [Code_Near_Call]
;   <- 0xFFF19487 (sub_FFF193E0) [Code_Near_Jump]
;   <- 0xFFF1982B (sub_FFF19816) [Code_Near_Jump]
;   <- 0xFFF19848 (sub_FFF19830) [Code_Near_Call]
;   <- 0xFFF1985A (sub_FFF19830) [Code_Near_Call]
;   <- 0xFFF360BA (sub_FFF3609B) [Code_Near_Jump]
;   <- 0xFFF36282 (sub_FFF35D6D) [Code_Near_Call]
;   <- 0xFFF3628F (sub_FFF35D6D) [Code_Near_Call]
;   <- 0xFFF36367 (sub_FFF36356) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF02753 (sub_FFF02753) [Code_Near_Call]
;   -> 0xFFF025EC (sub_FFF025EC) [Code_Near_Call]
; ============================================================================

sub_FFF365A3:
  ; XREF IN: 0xFFF189BE(Code_Near_Call), 0xFFF189CA(Code_Near_Call), 0xFFF189D6(Code_Near_Call), 0xFFF189E2(Code_Near_Call), 0xFFF19224(Code_Near_Call), 0xFFF19487(Code_Near_Jump), 0xFFF1982B(Code_Near_Jump), 0xFFF19848(Code_Near_Call), ... (+5)
  FFF365A3  7EA6              push.l  r6
  FFF365A5  5B15              movu.b  r1, r5
  FFF365A7  FB4250340000      mov.l   #byte_3450, r4  ; XREF OUT: 0x00003450:byte_3450
  FFF365AD  FE0542            mov.b   r2, [r5, r4]
  FFF365B0  6215              add     #1, r5
  FFF365B2  EF26              mov.l   r2, r6
  FFF365B4  5B51              movu.b  r5, r1
  FFF365B6  059DC1FC          bsr.a   sub_FFF02753  ; XREF OUT: 0xFFF02753:sub_FFF02753
  FFF365BA  5B61              movu.b  r6, r1
  FFF365BC  0530C0FC          bsr.a   sub_FFF025EC  ; XREF OUT: 0xFFF025EC:sub_FFF025EC
  FFF365C0  FB5E10C008        mov.l   #byte_8C010, r5  ; XREF OUT: 0x0008C010:byte_8C010
  FFF365C5  F15520            bset    #5, 20h[r5].b
  FFF365C8  03                nop
  FFF365C9  03                nop
  FFF365CA  03                nop
  FFF365CB  03                nop
  FFF365CC  03                nop
  FFF365CD  03                nop
  FFF365CE  F15D20            bclr    #5, 20h[r5].b
  FFF365D1  3F6601            rtsd    #4, r6-r6
