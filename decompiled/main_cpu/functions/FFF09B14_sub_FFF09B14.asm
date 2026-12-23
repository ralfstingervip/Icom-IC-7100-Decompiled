; ============================================================================
; Function: sub_FFF09B14
; Address:  0xFFF09B14 - 0xFFF09B4C (size=56 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2149F (sub_FFF2149F) [Code_Near_Call]
;   -> 0xFFF214CF (sub_FFF214CF) [Code_Near_Call]
; ============================================================================

sub_FFF09B14:
  ; XREF IN: 0xFFF7DA84(Data_Offset)
  FFF09B14  6E68              pushm   r6-r8
  FFF09B16  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09B1C  595803            movu.b  3[r5], r8
  FFF09B1F  6627              mov.l   #2, r7
  FFF09B21  6138              cmp     #3, r8
  FFF09B23  2824              bge.b   loc_FFF09B47  ; XREF OUT: 0xFFF09B47:loc_FFF09B47
  FFF09B25  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF09B2B  B251              movu.b  8[r5], r1
  FFF09B2D  64F1              and     #0Fh, r1
  FFF09B2F  054A4900          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF09B33  EF16              mov.l   r1, r6
  FFF09B35  056A7901          bsr.a   sub_FFF2149F  ; XREF OUT: 0xFFF2149F:sub_FFF2149F
  FFF09B39  6101              cmp     #0, r1
  FFF09B3B  200C              beq.b   loc_FFF09B47  ; XREF OUT: 0xFFF09B47:loc_FFF09B47
  FFF09B3D  EF81              mov.l   r8, r1
  FFF09B3F  EF62              mov.l   r6, r2
  FFF09B41  058E7901          bsr.a   sub_FFF214CF  ; XREF OUT: 0xFFF214CF:sub_FFF214CF
  FFF09B45  6607              mov.l   #0, r7
loc_FFF09B47:
  ; XREF IN: 0xFFF09B23(Code_Near_Jump), 0xFFF09B3B(Code_Near_Jump)
  FFF09B47  EF71              mov.l   r7, r1
  FFF09B49  3F6803            rtsd    #0Ch, r6-r8
