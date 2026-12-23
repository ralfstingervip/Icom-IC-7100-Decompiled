; ============================================================================
; Function: sub_FFF3AD03
; Address:  0xFFF3AD03 - 0xFFF3AD28 (size=37 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3ACE7 (sub_FFF3ACD7) [Code_Near_Call]
;   <- 0xFFF3AD9D (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF3ADEE (sub_FFF3AD60) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Call]
; ============================================================================

sub_FFF3AD03:
  ; XREF IN: 0xFFF3ACE7(Code_Near_Call), 0xFFF3AD9D(Code_Near_Call), 0xFFF3ADEE(Code_Near_Call)
  FFF3AD03  5B11              movu.b  r1, r1
  FFF3AD05  FB32AC080000      mov.l   #byte_8AC, r3  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AD0B  45314D            cmp     4Dh[r3], r1
  FFF3AD0E  2019              beq.b   loc_FFF3AD27  ; XREF OUT: 0xFFF3AD27:loc_FFF3AD27
  FFF3AD10  C7314D            mov.b   r1, 4Dh[r3]
  FFF3AD13  6101              cmp     #0, r1
  FFF3AD15  14                beq.s   loc_FFF3AD19  ; XREF OUT: 0xFFF3AD19:loc_FFF3AD19
  FFF3AD16  3C3201            mov.b   #1, 2[r3]
loc_FFF3AD19:
  ; XREF IN: 0xFFF3AD15(Code_Near_Jump)
  FFF3AD19  0582FAFD          bsr.a   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
  FFF3AD1D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3AD23  F056              bset    #6, [r5].b
  FFF3AD25  F054              bset    #4, [r5].b
loc_FFF3AD27:
  ; XREF IN: 0xFFF3AD0E(Code_Near_Jump)
  FFF3AD27  02                rts
