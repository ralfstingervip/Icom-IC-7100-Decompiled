; ============================================================================
; Function: sub_FFF03484
; Address:  0xFFF03484 - 0xFFF034B5 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C01C (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF03484:
  ; XREF IN: 0xFFF1C01C(Code_Near_Call)
  FFF03484  6605              mov.l   #0, r5
  FFF03486  FB42F1880000      mov.l   #byte_88F1, r4  ; XREF OUT: 0x000088F1:byte_88F1
  FFF0348C  C345              mov.b   r5, [r4]
  FFF0348E  FB42F2880000      mov.l   #byte_88F2, r4  ; XREF OUT: 0x000088F2:byte_88F2
  FFF03494  C345              mov.b   r5, [r4]
  FFF03496  FB42F3880000      mov.l   #byte_88F3, r4  ; XREF OUT: 0x000088F3:byte_88F3
  FFF0349C  FB32102C0000      mov.l   #byte_2C10, r3  ; XREF OUT: 0x00002C10:byte_2C10
  FFF034A2  C345              mov.b   r5, [r4]
  FFF034A4  FB42F9880000      mov.l   #byte_88F9, r4  ; XREF OUT: 0x000088F9:byte_88F9
  FFF034AA  C335              mov.b   r5, [r3]
  FFF034AC  81B5              mov.b   r5, 6[r3]
  FFF034AE  833D              mov.b   r5, 0Dh[r3]
  FFF034B0  83B5              mov.b   r5, 0Eh[r3]
  FFF034B2  C345              mov.b   r5, [r4]
  FFF034B4  02                rts
