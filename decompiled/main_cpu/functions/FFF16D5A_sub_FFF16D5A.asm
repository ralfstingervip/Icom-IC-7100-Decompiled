; ============================================================================
; Function: sub_FFF16D5A
; Address:  0xFFF16D5A - 0xFFF16D86 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF172BC (sub_FFF17286) [Code_Near_Call]
;   <- 0xFFF2C74A (sub_FFF2E4F0) [Code_Near_Jump]
; ============================================================================

sub_FFF16D5A:
  ; XREF IN: 0xFFF172BC(Code_Near_Call), 0xFFF2C74A(Code_Near_Jump)
  FFF16D5A  FB124C060000      mov.l   #byte_64C, r1  ; XREF OUT: 0x0000064C:byte_64C
  FFF16D60  B11D              movu.b  5[r1], r5
  FFF16D62  6185              cmp     #8, r5
  FFF16D64  211E              bne.b   loc_FFF16D82  ; XREF OUT: 0xFFF16D82:loc_FFF16D82
  FFF16D66  6604              mov.l   #0, r4
  FFF16D68  809C              mov.b   r4, 3[r1]
  FFF16D6A  5813              movu.b  [r1], r3
  FFF16D6C  FB520C060000      mov.l   #byte_60C, r5  ; XREF OUT: 0x0000060C:byte_60C
  FFF16D72  75422D            mov.l   #2Dh, r2 ; '-'
  FFF16D75  0E                bra.s   loc_FFF16D7B  ; XREF OUT: 0xFFF16D7B:loc_FFF16D7B
loc_FFF16D76:
  ; XREF IN: 0xFFF16D7D(Code_Near_Jump)
  FFF16D76  FD2052            mov.b   r2, [r5+]
  FFF16D79  6214              add     #1, r4
loc_FFF16D7B:
  ; XREF IN: 0xFFF16D75(Code_Near_Jump)
  FFF16D7B  4734              cmp     r3, r4
  FFF16D7D  29F9              blt.b   loc_FFF16D76  ; XREF OUT: 0xFFF16D76:loc_FFF16D76
  FFF16D7F  3C1100            mov.b   #0, 1[r1]
loc_FFF16D82:
  ; XREF IN: 0xFFF16D64(Code_Near_Jump)
  FFF16D82  3C1201            mov.b   #1, 2[r1]
  FFF16D85  02                rts
