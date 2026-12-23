; ============================================================================
; Function: sub_FFF146B0
; Address:  0xFFF146B0 - 0xFFF14717 (size=103 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1636B (sub_FFF1632A) [Code_Near_Call]
;   <- 0xFFF16566 (sub_FFF1653F) [Code_Near_Call]
;   <- 0xFFF165D9 (sub_FFF16573) [Code_Near_Call]
; ============================================================================

sub_FFF146B0:
  ; XREF IN: 0xFFF1636B(Code_Near_Call), 0xFFF16566(Code_Near_Call), 0xFFF165D9(Code_Near_Call)
  FFF146B0  FB1250050000      mov.l   #byte_550, r1  ; XREF OUT: 0x00000550:byte_550
  FFF146B6  591399            movu.b  99h[r1], r3
  FFF146B9  6605              mov.l   #0, r5
  FFF146BB  EF32              mov.l   r3, r2
  FFF146BD  75535D            cmp     #5Dh, r3 ; ']'
  FFF146C0  2A2D              bgt.b   loc_FFF146ED  ; XREF OUT: 0xFFF146ED:loc_FFF146ED
  FFF146C2  FB5224E5F7FF      mov.l   #unk_FFF7E524, r5  ; XREF OUT: 0xFFF7E524:unk_FFF7E524
  FFF146C8  6C43              shll    #4, r3
  FFF146CA  4B35              add     r3, r5
  FFF146CC  5C54              movu.w  [r5], r4
  FFF146CE  6254              add     #5, r4
  FFF146D0  EF43              mov.l   r4, r3
  FFF146D2  FD749314          divu    #14h, r3
  FFF146D6  EF45              mov.l   r4, r5
  FFF146D8  751314            mul     #14h, r3
  FFF146DB  FD749514          divu    #14h, r5
  FFF146DF  4334              sub     r3, r4
  FFF146E1  5B44              movu.b  r4, r4
  FFF146E3  6015              sub     #1, r5
  FFF146E5  6104              cmp     #0, r4
  FFF146E7  2012              beq.b   loc_FFF146F9  ; XREF OUT: 0xFFF146F9:loc_FFF146F9
  FFF146E9  6215              add     #1, r5
  FFF146EB  2E0E              bra.b   loc_FFF146F9  ; XREF OUT: 0xFFF146F9:loc_FFF146F9
loc_FFF146ED:
  ; XREF IN: 0xFFF146C0(Code_Near_Jump)
  FFF146ED  75525F            cmp     #5Fh, r2 ; '_'
  FFF146F0  19                bne.s   loc_FFF146F9  ; XREF OUT: 0xFFF146F9:loc_FFF146F9
  FFF146F1  F9194F0302        mov.w   #203h, 9Eh[r1]
  FFF146F6  754515            mov.l   #15h, r5
loc_FFF146F9:
  ; XREF IN: 0xFFF146E7(Code_Near_Jump), 0xFFF146EB(Code_Near_Jump), 0xFFF146F0(Code_Near_Jump)
  FFF146F9  75525E            cmp     #5Eh, r2 ; '^'
  FFF146FC  1D                bne.s   loc_FFF14701  ; XREF OUT: 0xFFF14701:loc_FFF14701
  FFF146FD  6625              mov.l   #2, r5
  FFF146FF  2E14              bra.b   loc_FFF14713  ; XREF OUT: 0xFFF14713:loc_FFF14713
loc_FFF14701:
  ; XREF IN: 0xFFF146FC(Code_Near_Jump)
  FFF14701  755260            cmp     #60h, r2 ; '`'
  FFF14704  1D                bne.s   loc_FFF14709  ; XREF OUT: 0xFFF14709:loc_FFF14709
  FFF14705  6615              mov.l   #1, r5
  FFF14707  2E0C              bra.b   loc_FFF14713  ; XREF OUT: 0xFFF14713:loc_FFF14713
loc_FFF14709:
  ; XREF IN: 0xFFF14704(Code_Near_Jump)
  FFF14709  755262            cmp     #62h, r2 ; 'b'
  FFF1470C  15                beq.s   loc_FFF14711  ; XREF OUT: 0xFFF14711:loc_FFF14711
  FFF1470D  755261            cmp     #61h, r2 ; 'a'
  FFF14710  1B                bne.s   loc_FFF14713  ; XREF OUT: 0xFFF14713:loc_FFF14713
loc_FFF14711:
  ; XREF IN: 0xFFF1470C(Code_Near_Jump)
  FFF14711  6605              mov.l   #0, r5
loc_FFF14713:
  ; XREF IN: 0xFFF146FF(Code_Near_Jump), 0xFFF14707(Code_Near_Jump), 0xFFF14710(Code_Near_Jump)
  FFF14713  C7159D            mov.b   r5, 9Dh[r1]
  FFF14716  02                rts
