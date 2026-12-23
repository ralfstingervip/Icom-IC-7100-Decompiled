; ============================================================================
; Function: sub_FFF56FA5
; Address:  0xFFF56FA5 - 0xFFF56FB6 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F5F0 (sub_FFF1F5EE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF56FA5:
  ; XREF IN: 0xFFF1F5F0(Code_Near_Call)
  FFF56FA5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF56FAB  B94D              movu.w  0Ah[r4], r5
  FFF56FAD  75558D            cmp     #-73h, r5
  FFF56FB0  1D                bne.s   loc_FFF56FB5  ; XREF OUT: 0xFFF56FB5:loc_FFF56FB5
  FFF56FB1  04BE4FFE          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF56FB5:
  ; XREF IN: 0xFFF56FB0(Code_Near_Jump)
  FFF56FB5  02                rts
