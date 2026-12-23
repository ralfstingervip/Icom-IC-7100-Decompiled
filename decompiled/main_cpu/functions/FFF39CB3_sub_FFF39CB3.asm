; ============================================================================
; Function: sub_FFF39CB3
; Address:  0xFFF39CB3 - 0xFFF39CD5 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Call]
; ============================================================================

sub_FFF39CB3:
  ; XREF IN: 0xFFF39C66(Data_Offset)
  FFF39CB3  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39CB9  B94D              movu.w  0Ah[r4], r5
  FFF39CBB  755517            cmp     #17h, r5
  FFF39CBE  1D                bne.s   loc_FFF39CC3  ; XREF OUT: 0xFFF39CC3:loc_FFF39CC3
  FFF39CBF  05B02200          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF39CC3:
  ; XREF IN: 0xFFF39CBE(Code_Near_Jump)
  FFF39CC3  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39CC9  594135            movu.b  35h[r4], r1
  FFF39CCC  39D100            bsr.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D
  FFF39CCF  6111              cmp     #1, r1
  FFF39CD1  1B                bne.s   loc_FFF39CD4  ; XREF OUT: 0xFFF39CD4:loc_FFF39CD4
  FFF39CD2  6601              mov.l   #0, r1
loc_FFF39CD4:
  ; XREF IN: 0xFFF39CD1(Code_Near_Jump)
  FFF39CD4  02                rts
