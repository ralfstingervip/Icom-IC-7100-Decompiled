; ============================================================================
; Function: sub_FFF3CF8C
; Address:  0xFFF3CF8C - 0xFFF3CFAF (size=35 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3B03B (sub_FFF3B037) [Code_Near_Call]
;   <- 0xFFF3CDBB (sub_FFF3CDAA) [Code_Near_Call]
;   <- 0xFFF3CEED (sub_FFF3F511) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AC8D (sub_FFF1AC8D) [Code_Near_Call]
; ============================================================================

sub_FFF3CF8C:
  ; XREF IN: 0xFFF3B03B(Code_Near_Call), 0xFFF3CDBB(Code_Near_Call), 0xFFF3CEED(Code_Near_Call)
  FFF3CF8C  FB5223D90000      mov.l   #byte_D923, r5  ; XREF OUT: 0x0000D923:byte_D923
  FFF3CF92  5852              movu.b  [r5], r2
  FFF3CF94  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3CF9A  B151              movu.b  4[r5], r1
  FFF3CF9C  FB324ECAF9FF      mov.l   #unk_FFF9CA4E, r3  ; XREF OUT: 0xFFF9CA4E:unk_FFF9CA4E
  FFF3CFA2  05EBDCFD          bsr.a   sub_FFF1AC8D  ; XREF OUT: 0xFFF1AC8D:sub_FFF1AC8D
  FFF3CFA6  FB5228D90000      mov.l   #byte_D928, r5  ; XREF OUT: 0x0000D928:byte_D928
  FFF3CFAC  C351              mov.b   r1, [r5]
  FFF3CFAE  02                rts
