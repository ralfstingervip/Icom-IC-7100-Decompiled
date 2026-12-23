; ============================================================================
; Function: sub_FFF39CD5
; Address:  0xFFF39CD5 - 0xFFF39CF7 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Call]
; ============================================================================

sub_FFF39CD5:
  ; XREF IN: 0xFFF39C59(Data_Offset)
  FFF39CD5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39CDB  B94D              movu.w  0Ah[r4], r5
  FFF39CDD  755517            cmp     #17h, r5
  FFF39CE0  1D                bne.s   loc_FFF39CE5  ; XREF OUT: 0xFFF39CE5:loc_FFF39CE5
  FFF39CE1  058E2200          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF39CE5:
  ; XREF IN: 0xFFF39CE0(Code_Near_Jump)
  FFF39CE5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39CEB  594135            movu.b  35h[r4], r1
  FFF39CEE  39AF00            bsr.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D
  FFF39CF1  6111              cmp     #1, r1
  FFF39CF3  1B                bne.s   loc_FFF39CF6  ; XREF OUT: 0xFFF39CF6:loc_FFF39CF6
  FFF39CF4  6601              mov.l   #0, r1
loc_FFF39CF6:
  ; XREF IN: 0xFFF39CF3(Code_Near_Jump)
  FFF39CF6  02                rts
