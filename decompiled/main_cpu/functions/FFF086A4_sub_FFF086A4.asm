; ============================================================================
; Function: sub_FFF086A4
; Address:  0xFFF086A4 - 0xFFF086D5 (size=49 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3F6A2 (sub_FFF3F6A2) [Code_Near_Call]
;   -> 0xFFF366FC (sub_FFF366FC) [Code_Near_Call]
;   -> 0xFFF366B6 (sub_FFF366B6) [Code_Near_Call]
; ============================================================================

sub_FFF086A4:
  ; XREF IN: 0xFFF7D974(Data_Offset)
  FFF086A4  6E67              pushm   r6-r7
  FFF086A6  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF086AC  B0DF              movu.b  3[r5], r7
  FFF086AE  05F46F03          bsr.a   sub_FFF3F6A2  ; XREF OUT: 0xFFF3F6A2:sub_FFF3F6A2
  FFF086B2  6626              mov.l   #2, r6
  FFF086B4  6101              cmp     #0, r1
  FFF086B6  211A              bne.b   loc_FFF086D0  ; XREF OUT: 0xFFF086D0:loc_FFF086D0
  FFF086B8  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF086BE  5851              movu.b  [r5], r1
  FFF086C0  053CE002          bsr.a   sub_FFF366FC  ; XREF OUT: 0xFFF366FC:sub_FFF366FC
  FFF086C4  4717              cmp     r1, r7
  FFF086C6  2A0A              bgt.b   loc_FFF086D0  ; XREF OUT: 0xFFF086D0:loc_FFF086D0
  FFF086C8  EF71              mov.l   r7, r1
  FFF086CA  05ECDF02          bsr.a   sub_FFF366B6  ; XREF OUT: 0xFFF366B6:sub_FFF366B6
  FFF086CE  6606              mov.l   #0, r6
loc_FFF086D0:
  ; XREF IN: 0xFFF086B6(Code_Near_Jump), 0xFFF086C6(Code_Near_Jump)
  FFF086D0  EF61              mov.l   r6, r1
  FFF086D2  3F6702            rtsd    #8, r6-r7
