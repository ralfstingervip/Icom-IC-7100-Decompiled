; ============================================================================
; Function: sub_FFF3CFAF
; Address:  0xFFF3CFAF - 0xFFF3CFD6 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CDB8 (sub_FFF3CDAA) [Code_Near_Call]
; ============================================================================

sub_FFF3CFAF:
  ; XREF IN: 0xFFF3CDB8(Code_Near_Call)
  FFF3CFAF  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3CFB5  B153              movu.b  4[r5], r3
  FFF3CFB7  FB4268C40000      mov.l   #byte_C468, r4  ; XREF OUT: 0x0000C468:byte_C468
  FFF3CFBD  6C23              shll    #2, r3
  FFF3CFBF  4B34              add     r3, r4
  FFF3CFC1  FB3223D90000      mov.l   #byte_D923, r3  ; XREF OUT: 0x0000D923:byte_D923
  FFF3CFC7  5835              movu.b  [r3], r5
  FFF3CFC9  FB3224D90000      mov.l   #byte_D924, r3  ; XREF OUT: 0x0000D924:byte_D924
  FFF3CFCF  D345              mov.w   r5, [r4]
  FFF3CFD1  5835              movu.b  [r3], r5
  FFF3CFD3  904D              mov.w   r5, 2[r4]
  FFF3CFD5  02                rts
