; ============================================================================
; Function: sub_FFF55329
; Address:  0xFFF55329 - 0xFFF5534F (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF55355 (sub_FFF5534F) [Code_Near_Call]
;   <- 0xFFF5537F (sub_FFF5537F) [Code_Near_Call]
; ============================================================================

sub_FFF55329:
  ; XREF IN: 0xFFF55355(Code_Near_Call), 0xFFF5537F(Code_Near_Call)
  FFF55329  6601              mov.l   #0, r1
  FFF5532B  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55331  EF13              mov.l   r1, r3
  FFF55333  B05A              movu.b  1[r5], r2
  FFF55335  FB427CF20000      mov.l   #byte_F27C, r4  ; XREF OUT: 0x0000F27C:byte_F27C
loc_FFF5533B:
  ; XREF IN: 0xFFF5534A(Code_Near_Jump)
  FFF5533B  4442              cmp     [r4], r2
  FFF5533D  1D                bne.s   loc_FFF55342  ; XREF OUT: 0xFFF55342:loc_FFF55342
  FFF5533E  EF31              mov.l   r3, r1
  FFF55340  2E0C              bra.b   loc_FFF5534C  ; XREF OUT: 0xFFF5534C:loc_FFF5534C
loc_FFF55342:
  ; XREF IN: 0xFFF5533D(Code_Near_Jump)
  FFF55342  6213              add     #1, r3
  FFF55344  5B33              movu.b  r3, r3
  FFF55346  6214              add     #1, r4
  FFF55348  6143              cmp     #4, r3
  FFF5534A  29F1              blt.b   loc_FFF5533B  ; XREF OUT: 0xFFF5533B:loc_FFF5533B
loc_FFF5534C:
  ; XREF IN: 0xFFF55340(Code_Near_Jump)
  FFF5534C  5B11              movu.b  r1, r1
  FFF5534E  02                rts
