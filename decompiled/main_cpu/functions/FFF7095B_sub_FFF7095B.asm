; ============================================================================
; Function: sub_FFF7095B
; Address:  0xFFF7095B - 0xFFF70970 (size=21 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF70785 (sub_FFF706E6) [Code_Near_Call]
;   <- 0xFFF7087A (sub_FFF70822) [Code_Near_Call]
;   <- 0xFFF70907 (sub_FFF708E5) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF70267 (sub_FFF70267) [Code_Near_Call]
; ============================================================================

sub_FFF7095B:
  ; XREF IN: 0xFFF70785(Code_Near_Call), 0xFFF7087A(Code_Near_Call), 0xFFF70907(Code_Near_Jump)
  FFF7095B  6040              sub     #4, sp
  FFF7095D  FB5E808208        mov.l   #byte_88280, r5  ; XREF OUT: 0x00088280:byte_88280
  FFF70962  B85A              movu.w  2[r5], r2
  FFF70964  EF01              mov.l   sp, r1
  FFF70966  D302              mov.w   r2, 4+var_4[sp]
  FFF70968  05FFF8FF          bsr.a   sub_FFF70267  ; XREF OUT: 0xFFF70267:sub_FFF70267
  FFF7096C  5C01              movu.w  4+var_4[sp], r1
  FFF7096E  6701              rtsd    #1
