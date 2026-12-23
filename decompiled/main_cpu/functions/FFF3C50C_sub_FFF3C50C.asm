; ============================================================================
; Function: sub_FFF3C50C
; Address:  0xFFF3C50C - 0xFFF3C51B (size=15 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF07B2F (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07C07 (sub_FFF07B3A) [Code_Near_Call]
;   <- 0xFFF07CA9 (sub_FFF07C70) [Code_Near_Call]
;   <- 0xFFF07DEC (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07E03 (sub_FFF07CB4) [Code_Near_Call]
;   <- 0xFFF07ED3 (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07EEC (sub_FFF07E0E) [Code_Near_Call]
;   <- 0xFFF07F31 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF07FA1 (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF08011 (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF3E911 (sub_FFF3E8D8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C50C:
  ; XREF IN: 0xFFF07B2F(Code_Near_Call), 0xFFF07C07(Code_Near_Call), 0xFFF07CA9(Code_Near_Call), 0xFFF07DEC(Code_Near_Call), 0xFFF07E03(Code_Near_Call), 0xFFF07ED3(Code_Near_Call), 0xFFF07EEC(Code_Near_Call), 0xFFF07F31(Code_Near_Call), ... (+3)
  FFF3C50C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C512  B94D              movu.w  0Ah[r4], r5
  FFF3C514  61C5              cmp     #0Ch, r5
  FFF3C516  1C                bne.s   loc_FFF3C51A  ; XREF OUT: 0xFFF3C51A:loc_FFF3C51A
  FFF3C517  3858FA            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C51A:
  ; XREF IN: 0xFFF3C516(Code_Near_Jump)
  FFF3C51A  02                rts
