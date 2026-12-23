; ============================================================================
; Function: sub_FFF3AFB9
; Address:  0xFFF3AFB9 - 0xFFF3AFD2 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF3AFB1 (sub_FFF3AFB1) [Code_Near_Call]
; ============================================================================

sub_FFF3AFB9:
  ; XREF IN: 0xFFF85F50(Data_Offset)
  FFF3AFB9  052427FE          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF3AFBD  FB4277C10000      mov.l   #byte_C177, r4  ; XREF OUT: 0x0000C177:byte_C177
  FFF3AFC3  FEC141            movu.b  [r1, r4], r1
  FFF3AFC6  39EBFF            bsr.w   sub_FFF3AFB1  ; XREF OUT: 0xFFF3AFB1:sub_FFF3AFB1
  FFF3AFC9  FB5220D90000      mov.l   #byte_D920, r5  ; XREF OUT: 0x0000D920:byte_D920
  FFF3AFCF  C351              mov.b   r1, [r5]
  FFF3AFD1  02                rts
