; ============================================================================
; Function: sub_FFF4BD5A
; Address:  0xFFF4BD5A - 0xFFF4BD5F (size=58 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF2BC37 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF4C14C (sub_FFF4C0BF) [Code_Near_Call]
;   <- 0xFFF4C325 (sub_FFF4C291) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4BF8A (sub_FFF4BD49) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF4BD5A..0xFFF4BD5F ---
sub_FFF4BD5A:
  ; XREF IN: 0xFFF2BC37(Code_Near_Call), 0xFFF4C14C(Code_Near_Call), 0xFFF4C325(Code_Near_Call)
  FFF4BD5A  5F11              movu.w  r1, r1
  FFF4BD5C  382E02            bra.w   loc_FFF4BF8A  ; XREF OUT: 0xFFF4BF8A:loc_FFF4BF8A
; --- Chunk 0xFFF4BF8A..0xFFF4BFBF ---
loc_FFF4BF8A:
  ; XREF IN: 0xFFF4BD57(Code_Near_Jump), 0xFFF4BD5C(Code_Near_Jump)
  FFF4BF8A  6E69              pushm   r6-r9
  FFF4BF8C  EF18              mov.l   r1, r8
  FFF4BF8E  6649              mov.l   #4, r9
  FFF4BF90  FB72FC080000      mov.l   #byte_8FC, r7  ; XREF OUT: 0x000008FC:byte_8FC
  FFF4BF96  FB6204090000      mov.l   #byte_904, r6  ; XREF OUT: 0x00000904:byte_904
loc_FFF4BF9C:
  ; XREF IN: 0xFFF4BFBA(Code_Near_Jump)
  FFF4BF9C  5F88              movu.w  r8, r8
  FFF4BF9E  6168              cmp     #6, r8
  FFF4BFA0  2308              bltu.b  loc_FFF4BFA8  ; XREF OUT: 0xFFF4BFA8:loc_FFF4BFA8
  FFF4BFA2  F879FFFF          mov.w   #-1, [r7]
  FFF4BFA6  2E0C              bra.b   loc_FFF4BFB2  ; XREF OUT: 0xFFF4BFB2:loc_FFF4BFB2
loc_FFF4BFA8:
  ; XREF IN: 0xFFF4BFA0(Code_Near_Jump)
  FFF4BFA8  D378              mov.w   r8, [r7]
  FFF4BFAA  EF61              mov.l   r6, r1
  FFF4BFAC  5B82              movu.b  r8, r2
  FFF4BFAE  05DA2400          bsr.a   sub_FFF4E488  ; XREF OUT: 0xFFF4E488:sub_FFF4E488
loc_FFF4BFB2:
  ; XREF IN: 0xFFF4BFA6(Code_Near_Jump)
  FFF4BFB2  6218              add     #1, r8
  FFF4BFB4  6227              add     #2, r7
  FFF4BFB6  62C6              add     #0Ch, r6
  FFF4BFB8  6019              sub     #1, r9
  FFF4BFBA  21E2              bne.b   loc_FFF4BF9C  ; XREF OUT: 0xFFF4BF9C:loc_FFF4BF9C
  FFF4BFBC  3F6904            rtsd    #10h, r6-r9
