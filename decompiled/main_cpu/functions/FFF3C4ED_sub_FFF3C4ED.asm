; ============================================================================
; Function: sub_FFF3C4ED
; Address:  0xFFF3C4ED - 0xFFF3C4FD (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF08BB0 (sub_FFF08AFC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF3C4ED:
  ; XREF IN: 0xFFF08BB0(Code_Near_Call)
  FFF3C4ED  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C4F3  B94D              movu.w  0Ah[r4], r5
  FFF3C4F5  7555CC            cmp     #-34h, r5
  FFF3C4F8  1C                bne.s   loc_FFF3C4FC  ; XREF OUT: 0xFFF3C4FC:loc_FFF3C4FC
  FFF3C4F9  3876FA            bra.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C4FC:
  ; XREF IN: 0xFFF3C4F8(Code_Near_Jump)
  FFF3C4FC  02                rts
