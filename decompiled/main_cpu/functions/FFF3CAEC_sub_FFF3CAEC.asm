; ============================================================================
; Function: sub_FFF3CAEC
; Address:  0xFFF3CAEC - 0xFFF3CB0A (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Jump]
; ============================================================================

sub_FFF3CAEC:
  ; XREF IN: 0xFFF81FD0(Data_Offset)
  FFF3CAEC  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3CAF2  B5C5              movu.b  16h[r4], r5
  FFF3CAF4  FB4229D90000      mov.l   #byte_D929, r4  ; XREF OUT: 0x0000D929:byte_D929
  FFF3CAFA  6105              cmp     #0, r5
  FFF3CAFC  1D                bne.s   loc_FFF3CB01  ; XREF OUT: 0xFFF3CB01:loc_FFF3CB01
  FFF3CAFD  F84400            mov.b   #0, [r4]
  FFF3CB00  02                rts
loc_FFF3CB01:
  ; XREF IN: 0xFFF3CAFC(Code_Near_Jump)
  FFF3CB01  F84401            mov.b   #1, [r4]
  FFF3CB04  6601              mov.l   #0, r1
  FFF3CB06  04627AFD          bra.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
