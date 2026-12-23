; ============================================================================
; Function: sub_FFF52E75
; Address:  0xFFF52E75 - 0xFFF52E7D (size=31 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF5012D (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF52E15 (sub_FFF52E06) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF52E56 (sub_FFF52E6D) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF52E75..0xFFF52E7D ---
sub_FFF52E75:
  ; XREF IN: 0xFFF5012D(Code_Near_Call), 0xFFF52E15(Code_Near_Call)
  FFF52E75  FB120C0F0000      mov.l   #byte_F0C, r1  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF52E7B  2EDB              bra.b   loc_FFF52E56  ; XREF OUT: 0xFFF52E56:loc_FFF52E56
; --- Chunk 0xFFF52E56..0xFFF52E6D ---
loc_FFF52E56:
  ; XREF IN: 0xFFF52E73(Code_Near_Jump), 0xFFF52E7B(Code_Near_Jump)
  FFF52E56  B61D              movu.b  19h[r1], r5
  FFF52E58  6603              mov.l   #0, r3
  FFF52E5A  6105              cmp     #0, r5
  FFF52E5C  200E              beq.b   loc_FFF52E6A  ; XREF OUT: 0xFFF52E6A:loc_FFF52E6A
  FFF52E5E  A91C              mov.l   14h[r1], r4
  FFF52E60  6104              cmp     #0, r4
  FFF52E62  10                beq.s   loc_FFF52E6A  ; XREF OUT: 0xFFF52E6A:loc_FFF52E6A
  FFF52E63  EC45              mov.l   [r4], r5
  FFF52E65  6105              cmp     #0, r5
  FFF52E67  13                beq.s   loc_FFF52E6A  ; XREF OUT: 0xFFF52E6A:loc_FFF52E6A
  FFF52E68  6613              mov.l   #1, r3
loc_FFF52E6A:
  ; XREF IN: 0xFFF52E5C(Code_Near_Jump), 0xFFF52E62(Code_Near_Jump), 0xFFF52E67(Code_Near_Jump)
  FFF52E6A  EF31              mov.l   r3, r1
  FFF52E6C  02                rts
