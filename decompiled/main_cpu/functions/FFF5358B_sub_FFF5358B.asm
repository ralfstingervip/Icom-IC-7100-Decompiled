; ============================================================================
; Function: sub_FFF5358B
; Address:  0xFFF5358B - 0xFFF535BD (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF371DA (sub_FFF37194) [Code_Near_Call]
; ============================================================================

sub_FFF5358B:
  ; XREF IN: 0xFFF371DA(Code_Near_Call)
  FFF5358B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF53591  B94D              movu.w  0Ah[r4], r5
  FFF53593  75558A            cmp     #-76h, r5
  FFF53596  12                beq.s   loc_FFF535A0  ; XREF OUT: 0xFFF535A0:loc_FFF535A0
  FFF53597  75559B            cmp     #-65h, r5
  FFF5359A  16                beq.s   loc_FFF535A0  ; XREF OUT: 0xFFF535A0:loc_FFF535A0
  FFF5359B  75559F            cmp     #-61h, r5
  FFF5359E  211E              bne.b   loc_FFF535BC  ; XREF OUT: 0xFFF535BC:loc_FFF535BC
loc_FFF535A0:
  ; XREF IN: 0xFFF53596(Code_Near_Jump), 0xFFF5359A(Code_Near_Jump)
  FFF535A0  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF535A6  5C53              movu.w  [r5], r3
  FFF535A8  FB4263EB0000      mov.l   #byte_EB63, r4  ; XREF OUT: 0x0000EB63:byte_EB63
  FFF535AE  6433              and     #3, r3
  FFF535B0  FEC343            movu.b  [r3, r4], r3
  FFF535B3  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF535B9  C75385            mov.b   r3, 85h[r5]
loc_FFF535BC:
  ; XREF IN: 0xFFF5359E(Code_Near_Jump)
  FFF535BC  02                rts
