; ============================================================================
; Function: sub_FFF449E7
; Address:  0xFFF449E7 - 0xFFF44A15 (size=46 bytes, chunks=1)
; ============================================================================

sub_FFF449E7:
  FFF449E7  6603              mov.l   #0, r3
  FFF449E9  EF34              mov.l   r3, r4
  FFF449EB  2E23              bra.b   loc_FFF44A0E  ; XREF OUT: 0xFFF44A0E:loc_FFF44A0E
loc_FFF449ED:
  ; XREF IN: 0xFFF44A10(Code_Near_Jump)
  FFF449ED  FD3815            movu.b  [r1+], r5
  FFF449F0  755520            cmp     #20h, r5 ; ' '
  FFF449F3  2019              beq.b   loc_FFF44A0C  ; XREF OUT: 0xFFF44A0C:loc_FFF44A0C
  FFF449F5  75552F            cmp     #2Fh, r5 ; '/'
  FFF449F8  2907              blt.b   loc_FFF449FF  ; XREF OUT: 0xFFF449FF:loc_FFF449FF
  FFF449FA  755539            cmp     #39h, r5 ; '9'
  FFF449FD  2B0F              ble.b   loc_FFF44A0C  ; XREF OUT: 0xFFF44A0C:loc_FFF44A0C
loc_FFF449FF:
  ; XREF IN: 0xFFF449F8(Code_Near_Jump)
  FFF449FF  755541            cmp     #41h, r5 ; 'A'
  FFF44A02  2907              blt.b   loc_FFF44A09  ; XREF OUT: 0xFFF44A09:loc_FFF44A09
  FFF44A04  75555A            cmp     #5Ah, r5 ; 'Z'
  FFF44A07  2B05              ble.b   loc_FFF44A0C  ; XREF OUT: 0xFFF44A0C:loc_FFF44A0C
loc_FFF44A09:
  ; XREF IN: 0xFFF44A02(Code_Near_Jump)
  FFF44A09  6613              mov.l   #1, r3
  FFF44A0B  0F                bra.s   loc_FFF44A12  ; XREF OUT: 0xFFF44A12:loc_FFF44A12
loc_FFF44A0C:
  ; XREF IN: 0xFFF449F3(Code_Near_Jump), 0xFFF449FD(Code_Near_Jump), 0xFFF44A07(Code_Near_Jump)
  FFF44A0C  6214              add     #1, r4
loc_FFF44A0E:
  ; XREF IN: 0xFFF449EB(Code_Near_Jump)
  FFF44A0E  4724              cmp     r2, r4
  FFF44A10  29DD              blt.b   loc_FFF449ED  ; XREF OUT: 0xFFF449ED:loc_FFF449ED
loc_FFF44A12:
  ; XREF IN: 0xFFF44A0B(Code_Near_Jump)
  FFF44A12  EF31              mov.l   r3, r1
  FFF44A14  02                rts
