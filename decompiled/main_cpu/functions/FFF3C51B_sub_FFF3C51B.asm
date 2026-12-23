; ============================================================================
; Function: sub_FFF3C51B
; Address:  0xFFF3C51B - 0xFFF3C52B (size=16 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF07F35 (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF0A3A7 (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF21AAF (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF223C7 (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF3E915 (sub_FFF3E8D8) [Code_Near_Call]
;   <- 0xFFF3EBB6 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EF25 (sub_FFF3EF15) [Code_Near_Call]
;   <- 0xFFF41BC2 (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C51B:
  ; XREF IN: 0xFFF07F35(Code_Near_Call), 0xFFF0A3A7(Code_Near_Call), 0xFFF21AAF(Code_Near_Call), 0xFFF223C7(Code_Near_Call), 0xFFF3E915(Code_Near_Call), 0xFFF3EBB6(Code_Near_Call), 0xFFF3EF25(Code_Near_Call), 0xFFF41BC2(Code_Near_Call)
  FFF3C51B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C521  B94D              movu.w  0Ah[r4], r5
  FFF3C523  755524            cmp     #24h, r5 ; '$'
  FFF3C526  1C                bne.s   loc_FFF3C52A  ; XREF OUT: 0xFFF3C52A:loc_FFF3C52A
  FFF3C527  3848FA            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C52A:
  ; XREF IN: 0xFFF3C526(Code_Near_Jump)
  FFF3C52A  02                rts
