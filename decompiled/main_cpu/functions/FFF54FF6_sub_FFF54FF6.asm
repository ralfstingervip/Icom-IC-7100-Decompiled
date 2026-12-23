; ============================================================================
; Function: sub_FFF54FF6
; Address:  0xFFF54FF6 - 0xFFF55051 (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B2D7 (sub_FFF3B2CC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF55CC7 (sub_FFF55CC7) [Code_Near_Jump]
; ============================================================================

sub_FFF54FF6:
  ; XREF IN: 0xFFF3B2D7(Code_Near_Call)
  FFF54FF6  6E68              pushm   r6-r8
  FFF54FF8  FB321AF20000      mov.l   #byte_F21A, r3  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF54FFE  B039              movu.b  1[r3], r1
  FFF55000  6608              mov.l   #0, r8
  FFF55002  056E6B00          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF55006  FB321AF20000      mov.l   #byte_F21A, r3  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5500C  5835              movu.b  [r3], r5
  FFF5500E  EF86              mov.l   r8, r6
  FFF55010  EF87              mov.l   r8, r7
  FFF55012  8131              mov.b   r1, 4[r3]
  FFF55014  6145              cmp     #4, r5
  FFF55016  210E              bne.b   loc_FFF55024  ; XREF OUT: 0xFFF55024:loc_FFF55024
  FFF55018  FB4287D10000      mov.l   #byte_D187, r4  ; XREF OUT: 0x0000D187:byte_D187
  FFF5501E  5846              movu.b  [r4], r6
  FFF55020  B04F              movu.b  1[r4], r7
  FFF55022  2E10              bra.b   loc_FFF55032  ; XREF OUT: 0xFFF55032:loc_FFF55032
loc_FFF55024:
  ; XREF IN: 0xFFF55016(Code_Near_Jump)
  FFF55024  6125              cmp     #2, r5
  FFF55026  210C              bne.b   loc_FFF55032  ; XREF OUT: 0xFFF55032:loc_FFF55032
  FFF55028  FB4287D10000      mov.l   #byte_D187, r4  ; XREF OUT: 0x0000D187:byte_D187
  FFF5502E  B0CE              movu.b  3[r4], r6
  FFF55030  B147              movu.b  4[r4], r7
loc_FFF55032:
  ; XREF IN: 0xFFF55022(Code_Near_Jump), 0xFFF55026(Code_Near_Jump)
  FFF55032  5B65              movu.b  r6, r5
  FFF55034  453501            cmp     1[r3], r5
  FFF55037  1A                bne.s   loc_FFF55041  ; XREF OUT: 0xFFF55041:loc_FFF55041
  FFF55038  5B77              movu.b  r7, r7
  FFF5503A  755764            cmp     #64h, r7 ; 'd'
  FFF5503D  2204              bgeu.b  loc_FFF55041  ; XREF OUT: 0xFFF55041:loc_FFF55041
  FFF5503F  EF78              mov.l   r7, r8
loc_FFF55041:
  ; XREF IN: 0xFFF55037(Code_Near_Jump), 0xFFF5503D(Code_Near_Jump)
  FFF55041  C73802            mov.b   r8, 2[r3]
  FFF55044  FB127CF20000      mov.l   #byte_F27C, r1  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF5504A  5B82              movu.b  r8, r2
  FFF5504C  6F68              popm    r6-r8
  FFF5504E  38790C            bra.w   sub_FFF55CC7  ; XREF OUT: 0xFFF55CC7:sub_FFF55CC7
