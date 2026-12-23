; ============================================================================
; Function: sub_FFF3C4DD
; Address:  0xFFF3C4DD - 0xFFF3C4ED (size=16 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF07DA9 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E90 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07F29 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF08009 (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF08A9A (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF3EF21 (sub_FFF3EF15) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C4DD:
  ; XREF IN: 0xFFF07DA9(Code_Near_Call), 0xFFF07E90(Code_Near_Call), 0xFFF07F29(Code_Near_Call), 0xFFF08009(Code_Near_Call), 0xFFF08A9A(Code_Near_Call), 0xFFF3EF21(Code_Near_Call)
  FFF3C4DD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C4E3  B94D              movu.w  0Ah[r4], r5
  FFF3C4E5  7555CB            cmp     #-35h, r5
  FFF3C4E8  1C                bne.s   loc_FFF3C4EC  ; XREF OUT: 0xFFF3C4EC:loc_FFF3C4EC
  FFF3C4E9  3886FA            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C4EC:
  ; XREF IN: 0xFFF3C4E8(Code_Near_Jump)
  FFF3C4EC  02                rts
