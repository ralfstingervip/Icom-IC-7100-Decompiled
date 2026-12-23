; ============================================================================
; Function: sub_FFF3C4FD
; Address:  0xFFF3C4FD - 0xFFF3C50C (size=15 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF07B2B (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07C03 (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07CA5 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF07DE8 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07DFF (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07ECF (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07EE8 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07F2D (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF07F9D (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF0800D (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF3E90D (sub_FFF3E8D8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C4FD:
  ; XREF IN: 0xFFF07B2B(Code_Near_Call), 0xFFF07C03(Code_Near_Call), 0xFFF07CA5(Code_Near_Call), 0xFFF07DE8(Code_Near_Call), 0xFFF07DFF(Code_Near_Call), 0xFFF07ECF(Code_Near_Call), 0xFFF07EE8(Code_Near_Call), 0xFFF07F2D(Code_Near_Call), ... (+3)
  FFF3C4FD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C503  B94D              movu.w  0Ah[r4], r5
  FFF3C505  61B5              cmp     #0Bh, r5
  FFF3C507  1C                bne.s   loc_FFF3C50B  ; XREF OUT: 0xFFF3C50B:loc_FFF3C50B
  FFF3C508  3867FA            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C50B:
  ; XREF IN: 0xFFF3C507(Code_Near_Jump)
  FFF3C50B  02                rts
